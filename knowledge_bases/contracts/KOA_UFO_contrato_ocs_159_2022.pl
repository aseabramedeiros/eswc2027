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

% === ABox: OCS 159/2022 ===
% Fonte exclusiva: documento contratual e seus anexos; TBox congelada.
% Transcrição normalizada; OCR identificado por página. Posições reificadas selecionadas, não exaustivas.
onboarding_ontology('KOA_Service_Contract_TBox.pl','e2db51bbfa979f503f3566069a1d5c7614b84c4bb88cb116a30b46b8550f9e21').
onboarding_source('doc_ocs_159_2022','Contrato_OCS_159_2022.pdf','14c42c864c8e21adb0544a45ac75d1ec4f8943159fd37feeadc8f3cf22ab47f1',54).
fkm_document_for_contract('doc_ocs_159_2022','contrato_ocs_159_2022').
source_page('doc_ocs_159_2022',1,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CONTRATO OCS Nº 159/2022 CONTRATO SAP Nº 4400005079 CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E HARDLINK INFORMÁTICA E SISTEMAS LTDA., NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e HARDLINK INFORMÁTICA E SISTEMAS LTDA., com sede na Rua Dr. Mario Totta, nº 838, Tristeza, CEP 91.920-130, Porto Alegre, Rio Grande do Sul inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 04.958.321/0001-54 doravante denominada simplesmente CONTRATADA, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 023/2022 - BNDES, autorizado em 06/06/2022, por intermédio da IP ATI/DESET nº 013/2022, de 31/05/2022, conforme previsão orçamentária sob rubrica n° 3101700021, centro de custo nº BN00004000 – CC TI, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes: 1 Contrato OCS nº 159/2022 Contratante: BNDES Contratado: HARDLINK INFORMÁTICA E SISTEMAS LTDA.').
source_page('doc_ocs_159_2022',2,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto a prestação de serviços de suporte técnico para 3 (três) equipamentos de Armazenamento de Dados (Direct Attached Storages), conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 023/2022 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA SEGUNDA – VIGÊNCIA O presente Contrato terá duração de 24 (vinte e quatro) meses, contados a partir de 28/08/2022 ou da data de sua assinatura, o que ocorrer por último, podendo ser prorrogado, mediante aditivo, até o limite total de 60 (sessenta) meses. Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato. Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual. Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando-se a assinatura do CONTRATADO Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato. 2 Contrato OCS nº 159/2022 Contratante: BNDES Contratado: HARDLINK INFORMÁTICA E SISTEMAS LTDA.').
source_page('doc_ocs_159_2022',3,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato. Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis. CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO O BNDES efetuará o recebimento do objeto, através do Gestor, mencionado na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato. CLÁUSULA SEXTA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 34.747,20 (trinta e quatro mil, setecentos e quarenta e sete reais e vinte centavos), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento. Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato. 3 Contrato OCS nº 159/2022 Contratante: BNDES Contratado: HARDLINK INFORMÁTICA E SISTEMAS LTDA.').
source_page('doc_ocs_159_2022',4,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis. Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO. Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato. CLÁUSULA SÉTIMA – PAGAMENTO O BNDES efetuará o pagamento referente ao objeto deste Contrato, mensalmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento. Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem. 4 Contrato OCS nº 159/2022 Contratante: BNDES Contratado: HARDLINK INFORMÁTICA E SISTEMAS LTDA.').
source_page('doc_ocs_159_2022',5,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso. Parágrafo Terceiro O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior. Parágrafo Quarto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento. Parágrafo Quinto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações: I. número da Ordem de Compra/Serviço – OCS; II. número SAP do Contrato; III. número do pedido SAP, a ser informado pelo Gestor do Contrato; IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato; V. descrição detalhada do objeto executado e dos respectivos valores; VI. período de referência da execução do objeto; 5 Contrato OCS nº 159/2022 Contratante: BNDES Contratado: HARDLINK INFORMÁTICA E SISTEMAS LTDA.').
source_page('doc_ocs_159_2022',6,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso; VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal; IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores; X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES; XI. CNPJ do tomador do serviço: 33.657.248/0001-89; XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso; XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF; XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF. Parágrafo Sexto Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios. Parágrafo Sétimo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a 6 Contrato OCS nº 159/2022 Contratante: BNDES Contratado: HARDLINK INFORMÁTICA E SISTEMAS LTDA.').
source_page('doc_ocs_159_2022',7,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável. Parágrafo Oitavo O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento. Parágrafo Nono Ao documento fiscal ou equivalente legal deverão ser anexados: I. certidões de regularidade fiscal exigidas na fase de habilitação; II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso; III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado; Parágrafo Décimo Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES. Parágrafo Décimo Primeiro Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO. Parágrafo Décimo Segundo Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão 7 Contrato OCS nº 159/2022 Contratante: BNDES Contratado: HARDLINK INFORMÁTICA E SISTEMAS LTDA.').
source_page('doc_ocs_159_2022',8,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação. Parágrafo Décimo Terceiro Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade. CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços. Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 22/06/2022, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação – ICTI acumulado, sobre o preço referido na Cláusula de Preço deste Instrumento. Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte: I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador; II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição 8 Contrato OCS nº 159/2022 Contratante: BNDES Contratado: HARDLINK INFORMÁTICA E SISTEMAS LTDA.').
source_page('doc_ocs_159_2022',9,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado. Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES. Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que: I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços; II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços; III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e 9 Contrato OCS nº 159/2022 Contratante: BNDES Contratado: HARDLINK INFORMÁTICA E SISTEMAS LTDA.').
source_page('doc_ocs_159_2022',10,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão. Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico- financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este: I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior. Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo. CLÁUSULA NONA – MATRIZ DE RISCOS O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo IV deste Contrato. Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato. Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO. 10 Contrato OCS nº 159/2022 Contratante: BNDES Contratado: HARDLINK INFORMÁTICA E SISTEMAS LTDA.').
source_page('doc_ocs_159_2022',11,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO: I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES; II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação; III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados; IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato; V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade; VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável; VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006; VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato; IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato; 11 Contrato OCS nº 159/2022 Contratante: BNDES Contratado: HARDLINK INFORMÁTICA E SISTEMAS LTDA.').
source_page('doc_ocs_159_2022',12,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento; XI. apresentar, em até 10 dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal; XII. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES; XIII. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato; CLÁUSULA DÉCIMA PRIMEIRA– CONDUTA ÉTICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental. Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a: I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo; 12 Contrato OCS nº 159/2022 Contratante: BNDES Contratado: HARDLINK INFORMÁTICA E SISTEMAS LTDA.').
source_page('doc_ocs_159_2022',13,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato; III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau; IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e a Política Corporativa Anticorrupção do Sistema BNDES, assegurando-se de que seus representantes, administradores e todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios neles constantes; e V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição. Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção. Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé. Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e da Política Corporativa Anticorrupção do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato. 13 Contrato OCS nº 159/2022 Contratante: BNDES Contratado: HARDLINK INFORMÁTICA E SISTEMAS LTDA.').
source_page('doc_ocs_159_2022',14,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307). CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços: I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações; II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito; III. sempre que tiver acesso às informações mencionadas no inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação; IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato; V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais 14 Contrato OCS nº 159/2022 Contratante: BNDES Contratado: HARDLINK INFORMÁTICA E SISTEMAS LTDA.').
source_page('doc_ocs_159_2022',15,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato. CLÁUSULA DÉCIMA TERCEIRA– ACESSO E PROTEÇÃO DE DADOS PESSOAIS As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas corretas de segurança sob o aspecto técnico, jurídico e administrativo, e observar que: I. Eventual tratamento de dados em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular; II. O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; III. O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV. O CONTRATADO se responsabilizará como “Controlador de dados” no caso do tratamento de dados para o cumprimento de suas obrigações legais ou regulatórias, devendo obedecer aos parâmetros previstos na legislação; V. Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; VI. O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, 15 Contrato OCS nº 159/2022 Contratante: BNDES Contratado: HARDLINK INFORMÁTICA E SISTEMAS LTDA.').
source_page('doc_ocs_159_2022',16,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VII. Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação. VIII. O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados. IX. O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais; X. O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais. XI. O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas. XII. O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais. XIII. Qualquer incidente que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada. XIV. Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da 16 Contrato OCS nº 159/2022 Contratante: BNDES Contratado: HARDLINK INFORMÁTICA E SISTEMAS LTDA.').
source_page('doc_ocs_159_2022',17,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal. Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados. Parágrafo Segundo Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste contrato. Parágrafo Terceiro A transferência internacional de dados deve se dar em caráter excepcional e na estrita observância da legislação, especialmente, dos artigos 33 a 36 da Lei n° 13.709/2018 e nos normativos do Banco Central do Brasil relativos ao processamento e armazenamento de dados das instituições financeiras, e dependerá de autorização prévia do BNDES ao CONTRATADO. Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo 17 Contrato OCS nº 159/2022 Contratante: BNDES Contratado: HARDLINK INFORMÁTICA E SISTEMAS LTDA.').
source_page('doc_ocs_159_2022',18,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal. Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação). Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei no 13.709/2018 (Lei Geral de Proteção de Dados-LGPD), bem como informar os titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima. CLÁUSULA DÉCIMA QUARTA– OBRIGAÇÕES DO BNDES Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES: I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato; II. designar, como Gestor do Contrato, Eduardo Carneiro da Cunha, que atualmente exerce a função de Coordenador de Serviços da ATI/DESET/GINF, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas; III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, Gedir Fabiano de Moraes Gonçalves, que atualmente exerce a função de Analista de Sistemas da ATI/DESET/GINF; IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO; V. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, cópia do Código de Ética do Sistema BNDES, da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES, da Política Corporativa 18 Contrato OCS nº 159/2022 Contratante: BNDES Contratado: HARDLINK INFORMÁTICA E SISTEMAS LTDA.').
source_page('doc_ocs_159_2022',19,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Anticorrupção do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES; VI. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e VII. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato. CLÁUSULA DÉCIMA QUINTA– EQUIDADE DE GÊNERO E VALORIZAÇÃO DA DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, trabalho infantil ou trabalho escravo, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente. Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso. Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação. 19 Contrato OCS nº 159/2022 Contratante: BNDES Contratado: HARDLINK INFORMÁTICA E SISTEMAS LTDA.').
source_page('doc_ocs_159_2022',20,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo. Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos: I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e II. manutenção de todas as condições contratuais e requisitos de habilitação originais. Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes. Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato. CLÁUSULA DÉCIMA SÉTIMA– PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades: I. advertência; II. multa, de acordo com o Anexo I (Termo de Referência); e III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. 20 Contrato OCS nº 159/2022 Contratante: BNDES Contratado: HARDLINK INFORMÁTICA E SISTEMAS LTDA.').
source_page('doc_ocs_159_2022',21,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato. Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades. Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos. Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar- se-ão os termos da Lei nº 12.846/2013. Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência). Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que: I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude 21 Contrato OCS nº 159/2022 Contratante: BNDES Contratado: HARDLINK INFORMÁTICA E SISTEMAS LTDA.').
source_page('doc_ocs_159_2022',22,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 fiscal no recolhimento de quaisquer tributos; II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação; III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados. CLÁUSULA DÉCIMA OITAVA– ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que: I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato). Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar. Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente. Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar. 22 Contrato OCS nº 159/2022 Contratante: BNDES Contratado: HARDLINK INFORMÁTICA E SISTEMAS LTDA.').
source_page('doc_ocs_159_2022',23,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda: I. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão; II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos; II. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais; III. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo; IV. quando for decretada a falência do CONTRATADO; V. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação; VI. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação; VII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal; VIII. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES; IX. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual; X. em razão da dissolução do CONTRATADO; XI. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato. Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias. 23 Contrato OCS nº 159/2022 Contratante: BNDES Contratado: HARDLINK INFORMÁTICA E SISTEMAS LTDA.').
source_page('doc_ocs_159_2022',24,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial. CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto. Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo. CLÁUSULA VIGÉSIMA PRIMEIRA– FORO É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. As folhas deste contrato foram conferidas por Necesio Antonio Krapp Tavares, advogado do BNDES, por autorização do representante legal que o assina. As partes consideram, para todos os efeitos, a data da última assinatura digital como a da formalização jurídica deste instrumento. 24 Contrato OCS nº 159/2022 Contratante: BNDES Contratado: HARDLINK INFORMÁTICA E SISTEMAS LTDA.').
source_page('doc_ocs_159_2022',25,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 E, por estarem assim justos e contratados, firmam o presente Instrumento, juntamente com as testemunhas abaixo Assinado de forma digital FERNANDO PASSERI por FERNANDO PASSERI DIOGO MORENO Assinado de forma LAVRADO:00486757 LAVRADO:00486757765 PEREIRA digital por DIOGO MORENO PEREIRA Dados: 2022.07.11 18:36:27 765 -03''00'' GOMES:0927844 GOMES:09278449741 Dados: 2022.07.08 9741 16:11:54 -03''00'' _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES ANDREA Assinado de forma digital por ANDREA FERREIRA FERREIRA FOSSATI:96082 FOSSATI:96082305000 Dados: 2022.07.07 305000 18:18:48 -03''00'' _____________________________________________________________________ HARDLINK INFORMÁTICA E SISTEMAS LTDA. Testemunhas: MARIO Assinado de forma digital por MARIO MOKICHI MOKICHI Assinado digitalmente por 2022.07.05 HASHIBA:10471 HASHIBA:10471533866 Dados: 2022.07.07 Bruno Calvão de Abreu 12:52:29 -03''00'' 533866 18:27:43 -03''00'' _________________________________ _________________________________ 25 Contrato OCS nº 159/2022 Contratante: BNDES Contratado: HARDLINK INFORMÁTICA E SISTEMAS LTDA.').
source_page('doc_ocs_159_2022',26,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO I – TERMO DE REFERÊNCIA 1. OBJETO 1.1. Contratação de serviço de suporte técnico para 3 (três) equipamentos de Armazenamento de Dados (Direct-Attached Storages), IBM modelo Storwize v3700, pelo prazo de 24 meses, de acordo com as especificações constantes deste documento. 1.1.1. Storwize V3700 MTM: 6099024C S/N: 78D0028, S/N: 78C9895 e S/N: 78B0318. 1.2. O serviço de suporte técnico deverá ser prestado nos 3 (três) escritórios Regionais do BNDES, onde os equipamentos encontram-se instalados, e englobará questões de hardware. Não é obrigatória a contratação do serviço de suporte técnico do fabricante do equipamento. 1.3. Detalhes de configurações dos equipamentos podem ser obtidos nesse documento, por meio de consulta ao site do fabricante utilizando a tag ou modelo do equipamento e através de agendamento de vistoria. 2. UNIDADES FUNCIONAIS DO BNDES 2.1. Os escritórios regionais do BNDES listados na tabela abaixo serão denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto). Unidades Funcionais A. São Paulo DESUL – Departamento Regional Sul Av. Presidente Juscelino Kubitsheck 510, 5º andar Vila Nova Conceição, - CEP: 04543-906 – São Paulo – SP B. Brasília DEREG – Departamento de Relações com o Governo Centro Empresarial Parque Cidade, Torre C, 12° andar Setor Comercial Sul - SCS B, Quadra 09, Lote C - CEP: 70308-200 – Brasília – DF C. Recife DENOR – Departamento Regional Nordeste Rua Padre Carapuceiro 858, Boa Viagem Centro Empresarial Queiroz Galvão, Torre Cícero Dias, 18º e 19º andar CEP: 51020-280 – Recife – PE 2.2. Durante a vigência do CONTRATO o BNDES poderá trocar de endereço de suas unidades funcionais, dentro da mesma cidade, e/ou mover os componentes da solução entre as suas unidades sem prejuízo ao Serviço de Suporte Técnico prestado pela CONTRATADA. 26 Contrato OCS nº 159/2022 Contratante: BNDES Contratado: HARDLINK INFORMÁTICA E SISTEMAS LTDA.').
source_page('doc_ocs_159_2022',27,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 3. CONDIÇÕES GERAIS 3.1. Todos os equipamentos e/ou componentes substituídos poderão ser novos ou recondicionados. 3.2. As características técnicas descritas para todos os equipamentos, dispositivos, materiais e serviços solicitados neste documento são as características mínimas que devem ser atendidas pelas LICITANTES. Assim sendo, podem ser oferecidos quaisquer outros de desempenho equivalentes ou superiores, desde que compatíveis com os requisitos destas especificações e com o correto funcionamento dos equipamentos ora em uso. 3.2.1. Na eventualidade da inexistência no mercado de peças iguais as dos equipamentos, a CONTRATADA, com a anuência do BNDES, deverá efetuar a troca por uma peça similar disponível no mercado, garantindo a capacidade e desempenho verificados com as peças originais. Por exemplo, não se limitando a esse, na eventualidade de não existir pente de memória igual ao dispositivo em uso, para o correto funcionamento do equipamento, a CONTRATADA deverá trocar todos os pentes de memória de um DAS para garantir o seu correto funcionamento, garantindo minimamente a quantidade e velocidade da memória original do equipamento. 3.2.2. Não serão permitidas a combinação de peças diferentes para um mesmo recurso, como memória, processador, placa de rede, HBA, disco, fonte no mesmo equipamento. 3.3. A coleta de discos removidos das soluções de armazenamento para localidades externas às dependências do BNDES somente poderá ser realizada mediante procedimento prévio de eliminação definitiva dos dados armazenados por parte do BNDES. 3.3.1. Caso não seja possível remover os dados que estejam no disco, o mesmo será destruído pelo BNDES e não poderá ser levado pela CONTRATADA. 3.4. A equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar consultas ao site do fabricante na Internet, com o objetivo de esclarecer dúvidas quanto ao atendimento dos requisitos técnicos mínimos exigidos. 4. VISTORIA 4.1. As empresas LICITANTES terão direito, a seu critério, de visitar as dependências do BNDES para fins de vistoria, com o objetivo de avaliar as condições dos serviços a serem realizados, em dias e horários previamente acordados. 4.2. A LICITANTE que não realizar a vistoria não poderá alegar qualquer desconhecimento das condições para a perfeita compreensão do objeto e integral execução contratual nos termos previstos nas Especificações Técnicas. 4.3. A vistoria deverá ser marcada previamente, no horário de 10 às 18 horas em dias úteis e com uma antecedência mínima de 1 (um) dia útil observando-se a data limite para 27 Contrato OCS nº 159/2022 Contratante: BNDES Contratado: HARDLINK INFORMÁTICA E SISTEMAS LTDA.').
source_page('doc_ocs_159_2022',28,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 sua realização conforme previsto no Edital do Pregão, por mensagem de correio eletrônico enviada e entregue para o endereço licitacoes.infra@bndes.gov.br no servidor de correio eletrônico do BNDES. 4.4. Todas as vistorias deverão ocorrer em até 1 (um) dia útil antes da data da sessão pública. 4.5. Durante a vistoria, as empresas interessadas serão acompanhadas por um representante do BNDES. 4.6. A vistoria deverá ser utilizada pelas LICITANTES para aferir as condições gerais dos serviços a serem executados, tais como: 4.6.1. As condições gerais dos equipamentos. 4.6.2. Informações dos equipamentos. 4.6.3. Durante a vistoria, nas dependências do CPD, não será permitido o porte de imãs, de aparelhos que gerem campos eletromagnéticos, de aparelhos de comunicação de voz e de dados de qualquer tipo, de câmeras fotográficas e de vídeo, de alimentos, de líquidos ou de quaisquer outros elementos estranhos às atividades realizadas no CPD, a menos que seja autorizado formalmente pelo BNDES 4.7. Na vistoria as empresas interessadas podem verificar as condições e o grau de dificuldade para realização dos serviços, podendo ser efetuados os exames e as medições necessárias, não se admitindo, posteriormente, qualquer alegação de desconhecimento destes; 4.8. Por se tratarem que equipamentos que estão em produção não poderão ser aferidas informações de BIOS ou do processo de boot, apenas informações constantes em logs e na ferramenta de administração da solução. 4.9. A vistoria poderá ser realizada quantas vezes a empresa interessada julgar necessário para a elaboração de sua proposta, sendo de sua exclusiva responsabilidade o levantamento dos dados quantitativos e qualitativos necessários para o total conhecimento de todas as particularidades dos serviços, não sendo aceitas, para efeitos legais, posteriores alegações de desconhecimento dos mesmos, decorrente de erros ou imperícias no levantamento executado. 4.10. O porte e a utilização de qualquer equipamento eventualmente necessário para as análises dos quesitos técnicos durante a vistoria devem ser previamente autorizados pelo BNDES ou por profissional por ele designado; 5. REQUISITOS DA PROPOSTA 5.1. Cada LICITANTE deverá cotar, em valores unitários e globais, os serviços do objeto da licitação, de acordo com as exigências do edital e seus anexos. 5.2. A Proposta de Preços deverá conter obrigatoriamente os seguintes itens abaixo relacionados: 5.2.1. Descrição do OBJETO. 28 Contrato OCS nº 159/2022 Contratante: BNDES Contratado: HARDLINK INFORMÁTICA E SISTEMAS LTDA.').
source_page('doc_ocs_159_2022',29,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 5.2.2. Identificação da LICITANTE: nome, endereço completo, CEP e CNPJ. 5.2.3. Identificação do responsável, com seu CPF e e-mail. 5.2.4. Data e assinatura do responsável. 5.2.5. Prazo de validade da proposta. 5.2.6. Planilhas com as cotações, conforme modelo em formato Excel disponibilizado junto ao edital. 5.3. Os preços deverão ser preenchidos obrigatoriamente conforme o respectivo modelo de planilha disponibilizado, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela LICITANTE. 5.4. As descrições constantes nos modelos de planilhas de preços, estão apresentadas sob forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste documento, para a correta definição do material, equipamentos e serviços a serem fornecidos. 5.5. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis. 5.6. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$). 5.7. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos, a partir da data de abertura das propostas. 5.8. O valor global da proposta comercial corresponderá ao somatório dos preços globais dos serviços de suporte técnico, conforme a Planilha de Formação de Preços disponibilizada em arquivo digital no formato Excel. 5.9. As LICITANTES não poderão alterar a estrutura das planilhas de formação de preços sem anuência do BNDES. 5.10. Serão exigidos, para aceitação da proposta, os seguintes requisitos: 5.10.1. Planilha de preços, conforme modelo de planilha fornecido por arquivo digital em formato Excel junto ao Edital; 5.10.2. Declaração de que a proposta comercial atende a todos os prazos, requisitos e especificações técnicas, conforme modelo definido no Edital. 5.11. Como condição para aceitação da proposta, a equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar diligência com vistas à comprovação das características técnicas exigidas. 6. REQUISITOS PARA HABILITAÇÃO 29 Contrato OCS nº 159/2022 Contratante: BNDES Contratado: HARDLINK INFORMÁTICA E SISTEMAS LTDA.').
source_page('doc_ocs_159_2022',30,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 6.1. Deverá ser apresentado atestado de capacidade técnica, expedido por pessoa jurídica de direito público ou privado, que comprove que o LICITANTE executou ou executa de maneira satisfatória objeto da mesma natureza ou similar ao da presente licitação. 6.1.1. Consideram-se objetos da mesma natureza ou similares ao da presente licitação a prestação de serviço de suporte técnico por, pelo menos, 12 (doze) meses consecutivos, para no mínimo 1 dispositivo de armazenamento de dados tipo DAS (Direct Attached Storage), NAS (Network Attached Storage) ou SAN (Storage Area Network). 6.2. O atestado deverá conter as seguintes informações mínimas: 6.2.1. CNPJ, nome comercial, endereço e telefone da sociedade atestante; 6.2.2. Nome, cargo/função, endereço, telefone e e-mail do representante da sociedade atestante que vier a assinar o atestado, a fim de que o BNDES possa com ele manter contato; 6.2.3. O período de execução do serviço; 6.2.4. Descrição do objeto atestado, contendo dados que permitam a aferição de sua similaridade com o objeto licitado; 6.2.5. Data da emissão do atestado; e 6.2.6. Assinatura do(s) representante(s) da(s) sociedade(s) atestante(s). 6.3. Considerando a relevância dos serviços para o BNDES, serão exigidos os índices econômico-financeiros usualmente adotados no âmbito das contratações públicas, quais sejam: Liquidez Geral (LG), Liquidez Corrente (LC) e Solvência Geral (SG), observando-se que, caso os índices apresentem resultado inferior a 1, o Licitante deverá comprovar que possui patrimônio líquido ou capital social de, no mínimo, 10% (dez por cento) do valor da contratação. 7. ESPECIFICAÇÕES TÉCNICAS - EQUIPAMENTO DE ARMAZENAMENTO DE DADOS 7.1. O BNDES possui 3 (três) equipamentos IBM Storwize V3700 (Part Number 6099- S2C), 1 (um) em cada Unidade Funcional do BNDES, listadas no item 2, contendo: 7.1.1. 2 (duas) fontes de alimentação redundantes 735W; 7.1.2. 2 (duas) controladoras (Canisters) com 2 (dois) conectores RJ45 em cada (Gerenciamento e iSCSI) e 4 (quatro) Interfaces Sas de 6Gb (sendo a quarta porta para expansão); 7.1.3. 13 (treze) Hard Drive SAS de 278,9 GiB 2.5 / 15k Hot Swap (Part number 00MJ141). Capacidade total de 3,54TiB; 7.1.4. IBM modelo Storwize v3700 atualmente está na liberação 7.5.0.12; 7.1.5. 4 (quatro) GB de memória. 30 Contrato OCS nº 159/2022 Contratante: BNDES Contratado: HARDLINK INFORMÁTICA E SISTEMAS LTDA.').
source_page('doc_ocs_159_2022',31,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 7.2. O BNDES não planeja realizar a atualização de memória nesses equipamentos e nem atualizar a versão do software (liberação 7.5.0.12) atualmente em uso. 8. SERVIÇO DE SUPORTE TÉCNICO 8.1. A prestação do serviço de suporte técnico abrangerá todos os componentes de hardware. Não é obrigatória a contratação do suporte do fabricante do equipamento. 8.2. São obrigações do serviço de suporte técnico: 8.2.1. responder a dúvidas e esclarecimentos relativos à utilização e configuração das funcionalidades, tanto dos hardwares quanto dos softwares envolvidos na administração dos equipamentos; 8.2.2. comunicar ao BNDES a descoberta de problemas, bugs, ou limitações em qualquer componente do equipamento; 8.2.3. resolver quaisquer problemas de hardware que limitem ou impeçam o funcionamento; 8.2.4. instalar, atualizar e substituir peças e componentes quando da constatação de falhas ou defeitos nestes itens; 8.2.5. solucionar os chamados automáticos efetuados pelo equipamento, propondo a substituição de peças, componentes e equipamentos que estejam defeituosos ou que apresentem risco de falha; 8.2.6. orientar e acompanhar a execução de procedimentos de atualização de software e firmware do item ofertado; 8.2.7. instalar atualizações de versões ou releases dos componentes da solução, incluindo seus softwares e firmwares, já disponibilizados publicamente pelo fabricante da solução. 8.2.8. caso seja necessária a substituição do equipamento ou de algum de seus componentes, a CONTRATADA poderá utilizar elementos de reposição novos ou recondicionados, com características iguais ou superiores, dentro do tempo de resposta estabelecido. 8.3. O serviço de suporte técnico deverá funcionar em regime de 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana (24 x 7) para chamadas de manutenção, inclusive em feriados e fins de semana. 8.4. O serviço de suporte técnico deverá ser on site, ou seja, deve ser possível que um técnico da CONTRATADA seja deslocado às dependências do BNDES descritas no item 2 a fim de resolver o problema dentro do máximo prazo estipulado no nível mínimo de serviço na seção 9, a qualquer hora do dia. 8.5. O BNDES poderá, durante a vigência do contrato, realizar a movimentação dos equipamentos, parcialmente ou em sua totalidade, para outra localidade conforme previsto no item 2 e seus subitens, sem que com isso haja qualquer descontinuidade dos serviços de suporte técnico. 31 Contrato OCS nº 159/2022 Contratante: BNDES Contratado: HARDLINK INFORMÁTICA E SISTEMAS LTDA.').
source_page('doc_ocs_159_2022',32,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 8.5.1. O procedimento de movimentação dos equipamentos entre localidades não está abrangido pelo objeto desta licitação. 8.5.2. O BNDES irá comunicar a movimentação em questão à CONTRATADA com antecedência mínima de 48 (quarenta e oito) horas, a qual deverá executar uma lista de verificação das condições do equipamento antes e após a movimentação, de acordo com as recomendações do fabricante, de forma a certificar sua integridade. 8.5.3. Eventuais falhas apuradas na lista de verificação, decorrentes da movimentação do equipamento, serão tratadas pela empresa responsável pelo processo de movimentação. 8.6. A CONTRATADA deverá fornecer lista de todos os dados necessários para abertura de chamados técnicos, assim como um número telefônico tipo “0800” (tarifação reversa), ou outro que permita ligação local a partir do Rio de Janeiro, para a abertura dos chamados de suporte técnico. 8.7. Todos os chamados abertos como parte desse serviço deverão ser registrados pela CONTRATADA e enviados mensalmente ao BNDES em uma planilha onde conste no mínimo: 8.7.1. data e hora em que ocorreu o problema; 8.7.2. data e hora da abertura do chamado; 8.7.3. classificação da gravidade do problema; 8.7.4. descrição do problema; 8.7.5. componentes afetados (quantidade e descrição); 8.7.6. custo estimado da substituição (peças e mão de obra); 8.7.7. componentes trocados, se houver (quantidade e descrição); 8.7.8. data e hora da resolução do problema (fechamento do chamado). 8.8. Essa planilha será validada pelo BNDES. Caso haja divergências, o BNDES irá notificar a CONTRATADA para retificar a planilha. 8.9. Essa planilha será utilizada para o acompanhamento dos níveis mínimos de serviço. 8.10. Serviço automático de suporte técnico - CALL HOME 8.10.1. O serviço de acionamento automático de suporte técnico (call home) se aplica ao objeto desta especificação. 8.10.2. O software Storwize é utilizado para implementar o Serviço de Acionamento Automático de suporte técnico. 8.10.3. O software de Administração dos DAS deve permitir monitorar os dispositivos, possibilitando prevenção de falhas e permitindo envio de alertas a um console remoto de administração de rede, como também a endereços de e-mail previamente especificados. 32 Contrato OCS nº 159/2022 Contratante: BNDES Contratado: HARDLINK INFORMÁTICA E SISTEMAS LTDA.').
source_page('doc_ocs_159_2022',33,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 8.10.4. O software de Administração deve ser configurado para que o Serviço de Acionamento Automático de suporte técnico (call home) seja direcionado para a CONTRADA. 8.10.5. O Serviço de Acionamento Automático de suporte técnico (call home) deve ser capaz de abrir chamados de suporte técnico de forma automática quando forem detectadas falhas ou condição de pré-falha em componentes dos equipamentos de armazenamento, através de conexão com a Internet disponibilizada através da rede do BNDES. 8.10.6. Os chamados técnicos oriundos de acionamento automático de suporte técnico estão sujeitos aos mesmos prazos e demais obrigações relativas aos chamados técnicos abertos pela equipe do BNDES, especificados no item 8 e seus subitens. 8.10.7. O serviço de Acionamento Automático de suporte técnico (call home) deve ser prestado durante toda a vigência do CONTRATO. Este serviço deve ser prestado em regime de 24 horas por 7 dias (24 x 7), inclusive em feriados e finais de semana. 8.10.8. A CONTRATADA será responsável pelo call home, durante o prazo de vigência do contrato. 8.10.9. O BNDES deverá ser imediatamente comunicado sobre a descoberta de erros (bugs) nos softwares componentes da solução de call home durante toda a vigência do contrato. A descrição destes erros e seus possíveis impactos devem ser divulgados para o BNDES. 8.10.10. A funcionalidade de acionamento automático via call home deverá ser prestada exclusivamente na modalidade via Internet. 8.10.11. A CONTRATADA deverá fornecer ao BNDES um mecanismo de monitoração remoto do funcionamento do sistema de call home. 9. ACORDO DE NÍVEIS DE SERVIÇO E AJUSTES DE PAGAMENTO 9.1. O Serviço de suporte técnico deve observar os seguintes critérios de níveis de serviço: 9.1.1. Manutenção corretiva dos equipamentos, com tempo de início de atendimento de até 4 (quatro) horas corridas e tempo de resolução de até 24 (vinte e quatro) horas corridas após a comunicação formal do BNDES, por meio de telefone ou e-mail; 9.1.2. Atendimento, para a resolução de problemas de operação e configuração dos equipamentos, com tempo de início de atendimento de até 4 (quatro) horas corridas e tempo de resolução de até 48 (quarenta e oito) horas corridas após a requisição formal do BNDES, por meio de telefone ou e-mail; 9.1.3. Manutenção preventiva dos equipamentos, com tempo de início de atendimento de até 5 (cinco) dias úteis após a comunicação formal do BNDES, por meio de telefone ou e-mail; 9.1.4. Tempos de atendimento (SLA service level agreement): 33 Contrato OCS nº 159/2022 Contratante: BNDES Contratado: HARDLINK INFORMÁTICA E SISTEMAS LTDA.').
source_page('doc_ocs_159_2022',34,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Início de atendimento Tempo de resolução Manutenção Corretiva Até 4 (quatro) horas corridas Até 24 (vinte e quatro) horas corridas Problemas de operação e Até 4 (quatro) horas corridas Até 48 (quarenta e oito) horas configuração dos equipamentos corridas Manutenção preventiva Até 5 (cinco) dias úteis Até 20 (vinte) dias úteis 9.2. O descumprimento dos prazos estabelecidos no item 9.1.4 sujeitará a CONTRATADA à redução de 2% do valor da fatura mensal do serviço de suporte técnico por hora corrida que exceda os prazos especificados, limitada ao valor máximo de 15 (quinze) horas corridas por chamado. Ultrapassado esse limite máximo de 15 (quinze) horas corridas, a CONTRATADA estará sujeita, além do ajuste de pagamento referente a esse limite, à aplicação das penalidades previstas no item 10.1. Início de atendimento Ajuste de pagamento Manutenção Corretiva Até 4 (quatro) horas corridas Redução de 2% do valor da Problemas de operação e Até 4 (quatro) horas corridas fatura mensal do serviço de configuração dos equipamentos suporte técnico por hora corrida Manutenção preventiva Até 5 (cinco) dias úteis de atraso. Tempo de resolução Ajuste de pagamento Manutenção Corretiva Até 24 (vinte e quatro) horas Redução de 2% do valor da corridas a partir do início do fatura mensal do serviço de atendimento suporte técnico por hora corrida Problemas de operação e Até 48 (quarenta e oito) horas de atraso. configuração dos equipamentos corridas a partir do início do atendimento Manutenção preventiva Até 20(vinte) dias úteis a partir do início do atendimento 9.3. Os ajustes estabelecidos no item 9.2 serão comunicados à CONTRATADA pelo BNDES, antes da emissão da respectiva fatura. 9.4. Os prazos máximos estipulados no item 9.1.4 poderão ser estendidos pelo Gestor do Contrato, desde que motivadamente e sendo devidamente registrado nos documentos de acompanhamento do contrato. 9.5. A contagem do tempo de atendimento/resolução do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES. 9.6. A extensão do tempo de atendimento do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA. 9.7. O Gestor do Contrato também poderá alterar o nível de prioridade do chamado ou suspender a contagem dos prazos, nos casos em que entender que o serviço não se encontra degradado ou prejudicando as atividades do BNDES. 9.7.1. Os descontos poderão ser efetuados na fatura mensal que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último mês de vigência do 34 Contrato OCS nº 159/2022 Contratante: BNDES Contratado: HARDLINK INFORMÁTICA E SISTEMAS LTDA.').
source_page('doc_ocs_159_2022',35,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Contrato de prestação do serviço, quando o desconto deverá ser aplicado à fatura do mês de ocorrência da violação. 10. PENALIDADES 10.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais e / ou legais, sem motivo justificado, a(s) CONTRATADA(S) ficarão sujeitas às seguintes penalidades: 10.1.1. Advertência; 10.1.2. Multa de até 10% (dez por cento) sobre o valor global do Contrato, a critério da autoridade competente do BNDES, em razão de qualquer descumprimento das demais obrigações contratuais, não previstas nos itens acima; e 10.1.3. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto na legislação, apurado em razão da natureza e gravidade da infração cometida. 10.2. O valor da multa poderá ser descontado da nota fiscal ou de crédito existente no BNDES em relação à respectiva CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei. 10.3. Em qualquer hipótese de aplicação de penalidades, serão assegurados à CONTRATADA em questão o contraditório e a ampla defesa. 10.4. O somatório de todas as penalidades aplicadas em razão do item 10.1 acima estará limitado a 30% (trinta por cento) do valor global do Contrato durante toda a vigência contratual. 10.5. A aplicação das sanções previstas não impede a rescisão unilateral do CONTRATO pelo BNDES, nas hipóteses legalmente previstas e conforme estabelecido no mesmo. 11. PRAZO DE VIGÊNCIA DO CONTRATO 11.1. A vigência do Contrato será de 24 (vinte e quatro) meses, contados a partir de 28/08/2022 ou da data de assinatura do contrato, o que ocorrer por último, com possibilidade de prorrogação até o limite legal de 60 meses. 12. REAJUSTE 12.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI 35 Contrato OCS nº 159/2022 Contratante: BNDES Contratado: HARDLINK INFORMÁTICA E SISTEMAS LTDA.').
source_page('doc_ocs_159_2022',36,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 13. MATRIZ DE RISCO Categoria do Medidas Alocação Descrição Consequência Risco Mitigadoras do Risco Período sem Diligência da Atraso na execução do cobertura dos Contratada na objeto contratual por culpa serviços de suporte Contratada execução da Contratada. e aplicação de contratual. penalidades. Fatos retardadores ou impeditivos da execução Período sem do Contrato próprios do cobertura dos Planejamento Contratada risco ordinário da atividade serviços de empresarial. empresarial ou da suporte. execução. Cumprimento Período sem pelo BNDES das Atraso na execução do cobertura dos atividades Risco Atinente objeto contratual por culpa BNDES serviços de necessárias a Ao Tempo da do BNDES suporte. regular execução Execução contratual. Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito Aumento do custo ou de força maior, bem do produto e/ou Revisão de preço. BNDES como o retardamento do serviço. determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. Alteração de enquadramento tributário, em razão do resultado ou Aumento ou de mudança da atividade diminuição do Planejamento Contratada empresarial, bem como lucro da tributário. por erro da Contratada na Contratada. avaliação da hipótese de incidência tributária. Risco da Instrumentos Atividade Aumento do custo Variação da taxa de financeiros Empresarial do produto e/ou Contratada câmbio de proteção do serviço. cambial (hedge). Elevação dos custos operacionais para o Aumento do custo Reajuste anual de desenvolvimento da do produto e/ou BNDES preço. atividade empresarial em do serviço. geral e para a execução do objeto em particular, tais 36 Contrato OCS nº 159/2022 Contratante: BNDES Contratado: HARDLINK INFORMÁTICA E SISTEMAS LTDA.').
source_page('doc_ocs_159_2022',37,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 como aumento de preço de insumos, prestadores de serviço e mão de obra. Elevação dos custos operacionais definidos na linha anterior, quando superior ao índice de Planejamento Aumento do custo Contratado reajuste previsto na empresarial. do produto e/ou Cláusula de Equilíbrio do serviço. Econômico- Financeiro do Contrato. Ressarcimento, Geração de custos pela Contratada, Responsabilização do trabalhistas e/ou ou retenção de BNDES por verbas previdenciários pagamento e Riscos trabalhistas e para o BNDES, compensação Trabalhista e previdenciárias dos além de eventuais Contratada com valores a Previdenciário profissionais da Contratada honorários esta devidos, da alocados na execução do advocatícios, quantia objeto contratual. multas e verbas despendida pelo sucumbenciais. BNDES. Ressarcimento, Responsabilização do pela Contratada, BNDES por recolhimento ou retenção de indevido em valor menor Débito ou pagamento e Risco Tributário ou maior que o necessário, crédito tributário compensação e Fiscal (não Contratada ou ainda de ausência de ou fiscal (não com valores a tributário). recolhimento, quando tributário). esta devidos, da devido, sem que haja culpa quantia do BNDES. despendida pelo BNDES. 14. OBRIGAÇÕES ESPECIAIS DA CONTRATADA 14.1. Além das demais obrigações estipuladas no Contrato ou estabelecidas em lei, constituem, ainda, obrigações da Contratada: 14.1.1. Informar, em até 10 (dez) dias úteis após a convocação do BNDES, o número de telefone com tarifação reversa (tipo 0800) para abertura de chamados referentes ao suporte técnico e atualização. 14.1.2. Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, não podendo, em qualquer hipótese, transferir a outras empresas a responsabilidade por problemas ocorridos na execução do serviço. 14.1.3. Indicar um profissional para a função de preposto da CONTRATADA, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais, e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES. 37 Contrato OCS nº 159/2022 Contratante: BNDES Contratado: HARDLINK INFORMÁTICA E SISTEMAS LTDA.').
source_page('doc_ocs_159_2022',38,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 14.1.4. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, sendo vedada a divulgação das informações obtidas a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados; 14.1.5. Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade – Modelo A (Representante), cuja minuta é apresentada no Edital, assinado por seus representantes legais; 14.1.6. Apresentar, antes do início da prestação dos serviços e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade – Modelo B (Profissionais), cuja minuta é apresentada no Edital, assinado pelos profissionais; 14.1.7. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior desta Cláusula; 14.1.8. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES; 14.1.9. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado; 14.1.10. Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto contratado. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da CONTRATADA. 15. VALOR ESTIMADO DA LICITAÇÃO 15.1. O valor global máximo estimado para a contratação é o de até R$ 155.440,80 (cento e cinquenta e cinco mil, quatrocentos e quarenta reais e oitenta centavos), pelo prazo de 24 (vinte e quatro) meses, contados a partir de 28/08/2022 ou da sua data de assinatura, o que ocorrer por último, com possibilidade de renovação até no máximo 60 (sessenta) meses, conforme detalhado na tabela a seguir: Equipamentos de Armazenamento de Dados (Direct-Attached Storages), IBM modelo Valores Storwize v3700 Valor Unitário mensal (A1) R$ 2.158,90 Quantidade de servidores DAS (A2) 3 Quantidade de meses (A3) 24 Valor Global R$ 155.440,80 38 Contrato OCS nº 159/2022 Contratante: BNDES Contratado: HARDLINK INFORMÁTICA E SISTEMAS LTDA.').
source_page('doc_ocs_159_2022',39,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 15.2. O valor unitário estimado detalhado acima será o máximo admitido no certame. 39 Contrato OCS nº 159/2022 Contratante: BNDES Contratado: HARDLINK INFORMÁTICA E SISTEMAS LTDA.').
source_page('doc_ocs_159_2022',40,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO II – PROPOSTA 40 Contrato OCS nº 159/2022 Contratante: BNDES Contratado: HARDLINK INFORMÁTICA E SISTEMAS LTDA.').
source_page('doc_ocs_159_2022',41,'PREGÃO ELETRÔNICO Nº 23/2022 BNDES - RJ PRESTAÇÃO DE SERVIÇO DE MANUTENÇÃO E SUPORTE EQUIPAMENTOS IBM DATA: 22/06/2022 HARDLINK INFORMÁTICA E SISTEMAS LTDA. Rua Dr. Mario Totta, nº 838 – Porto Alegre/RS Rua da Praça, nº 241, sl 512/513 – Palhoça/SC Rua Fortunato Ferraz, nº 862, São Paulo/SP www.hardlink.com.br - (51) 3017-6000').
source_page('doc_ocs_159_2022',42,'SOBRE A HARDLINK 1. QUEM SOMOS A Hardlink é uma provedora de soluções de TI e serviços, reconhecida em todo o Brasil como especialista e maior fornecedora na venda de equipamentos novos e para upgrades. 15 anos de história +4000 clientes +700 revendas +80 colaboradores atendidos MERCADOS DE ATUAÇÃO Atuamos em mercados de extrema exigência em COMEX SAÚDE projetos de TI. EDUCAÇÃO DATACENTERS E SETOR PRIVADO GOVERN Nossa equipe é altamente certificada, capaz de INDÚSTRIAS oferecer as melhores soluções, dimensionamento de projetos, suporte e manutenção. HARDLINK INFORMÁTICA E SISTEMAS LTDA. Rua Dr. Mario Totta, nº 838 – Porto Alegre/RS Rua da Praça, nº 241, sl 512/513 – Palhoça/SC Rua Fortunato Ferraz, nº 862, São Paulo/SP www.hardlink.com.br - (51) 3017-6000').
source_page('doc_ocs_159_2022',43,'2. PRODUTOS FABRICANTES E LINHAS DE PRODUTOS OFERTADOS Servidores, storage, unidades de backup e rede, parts e peças. Equipamentos novos ou descontinuados dos maiores fabricantes mundiais. SEMINOVOS COM GARANTIA Produtos seminovos e descontinuados com garantia de procedência e manutenção oferecidos pela Hardlink. ITENS PARA UPGRADE PROCESSADORES MEMÓRIAS UPGRADES TAPES HARDLINK HD E CONTROLADORAS GAVETAS FONTES HARDLINK INFORMÁTICA E SISTEMAS LTDA. Rua Dr. Mario Totta, nº 838 – Porto Alegre/RS Rua da Praça, nº 241, sl 512/513 – Palhoça/SC Rua Fortunato Ferraz, nº 862, São Paulo/SP www.hardlink.com.br - (51) 3017-6000').
source_page('doc_ocs_159_2022',44,'3. HARDLINK SOLUTION CENTER – HSC Há 15 anos a Hardlink tem uma importante participação no mercado enterprise de parts e peças de TI. O Hardlink Solution Center (HSC) foi lançado em 2015, com o desafio ser uma nova unidade de negócios, com foco na prestação de serviços e soluções de TI. Baseado no legado que a Hardlink possui na área técnica, o HSC está altamente capacitado para fornecer soluções “end-to-end” para empresas dos mais diferentes cenários em seus ambientes de tecnologia da informação. SERVIÇOS E SOLUÇÕES Monitoramento Suporte Técnico GESTÃO DE SERVIÇOS OutSourcing Treinamento Garantias CERTIFICAÇÕES TÉCNICAS DA EQUIPE HARDLINK INFORMÁTICA E SISTEMAS LTDA. Rua Dr. Mario Totta, nº 838 – Porto Alegre/RS Rua da Praça, nº 241, sl 512/513 – Palhoça/SC Rua Fortunato Ferraz, nº 862, São Paulo/SP www.hardlink.com.br - (51) 3017-6000').
source_page('doc_ocs_159_2022',45,'PROPOSTA COMERCIAL PREGÃO ELETRÔNICO Nº 023/2022 – BNDES Empresa: Hardlink Informática e Sistemas Ltda. CNPJ: 04.958.321/0001-54 Rua Dr. Mário Totta 838, Tristeza. Cep 91.920-130. Porto Alegre/RS Dados bancários: Banco do Brasil (001) – Agência 00010-8 – C/C 24669-7 Representante Legal: Andrea Ferreira Fossati RG: 5077964756 CPF: 96082305000 E-mail: andrea.fossati@hardlink.com.br Telefone: 51. 3017- 6020 - 991154580 DESCRIÇÃO DO OBJETO OFERTADO: Contratação de serviço de suporte técnico para 3 (três) equipamentos de Armazenamento de Dados (Direct Attached Storages), IBM modelo Storwize v3700. ITEM II - Suporte Técnico aos servidores da fabricante DELL. O Licitante Hardlink Informática e Sistemas Ltda declara ter ciência e aceitar todas as exigências do Edital do Pregão em referência, bem como todas as condições de execução do objeto, propondo sua execução pelo valor global de R$ 34.747,20 (Trinta e quatro mil, setecentos e quarenta e sete reais e vinte centavos), observado(s) o(s) valor(es) unitário(s) cotado(s) na(s) planilha(s) acima. HARDLINK INFORMÁTICA E SISTEMAS LTDA. Rua Dr. Mario Totta, nº 838 – Porto Alegre/RS Rua da Praça, nº 241, sl 512/513 – Palhoça/SC Rua Fortunato Ferraz, nº 862, São Paulo/SP www.hardlink.com.br - (51) 3017-6000').
source_page('doc_ocs_159_2022',46,'Declara, outrossim, que o valor proposto inclui todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhistas, contribuições, transporte, viagens, seguro e insumos), necessários ao cumprimento integral do objeto. Por fim, o Licitante Hardlink Informática e Sistemas Ltda informa que a validade da presente proposta é de 60 (sessenta) dias. Ficamos à disposição para esclarecimentos. Porto Alegre, 22 de junho de 2022 ANDREA Assinado de forma digital por FERREIRA ANDREA FERREIRA FOSSATI:96082305 FOSSATI:96 000 082305000 Dados: 2022.06.22 15:48:16 -03''00'' Andrea Fossati Representante Legal HARDLINK INFORMÁTICA E SISTEMAS LTDA. Rua Dr. Mario Totta, nº 838 – Porto Alegre/RS Rua da Praça, nº 241, sl 512/513 – Palhoça/SC Rua Fortunato Ferraz, nº 862, São Paulo/SP www.hardlink.com.br - (51) 3017-6000').
source_page('doc_ocs_159_2022',47,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO III – MATRIZ DE RISCO Categoria do Medidas Alocação Descrição Consequência Risco Mitigadoras do Risco Período sem Diligência da Atraso na execução do cobertura dos Contratada na objeto contratual por culpa serviços de suporte Contratada execução da Contratada. e aplicação de contratual. penalidades. Fatos retardadores ou impeditivos da execução Período sem do Contrato próprios do cobertura dos Planejamento Contratada risco ordinário da atividade serviços de empresarial. empresarial ou da suporte. execução. Cumprimento Período sem pelo BNDES das Atraso na execução do cobertura dos atividades Risco Atinente objeto contratual por culpa BNDES serviços de necessárias a Ao Tempo da do BNDES suporte. regular execução Execução contratual. Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito Aumento do custo ou de força maior, bem do produto e/ou Revisão de preço. BNDES como o retardamento do serviço. determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. Alteração de enquadramento tributário, em razão do resultado ou Aumento ou de mudança da atividade diminuição do Planejamento Contratada empresarial, bem como lucro da tributário. por erro da Contratada na Contratada. avaliação da hipótese de incidência tributária. Risco da Instrumentos Aumento do custo Atividade Variação da taxa de financeiros do produto e/ou Contratada Empresarial câmbio de proteção do serviço. cambial (hedge). Elevação dos custos operacionais para o Aumento do custo desenvolvimento da Reajuste anual de do produto e/ou BNDES atividade empresarial em preço. do serviço. geral e para a execução do objeto em particular, tais como aumento de preço 47 Contrato OCS nº 159/2022 Contratante: BNDES Contratado: HARDLINK INFORMÁTICA E SISTEMAS LTDA.').
source_page('doc_ocs_159_2022',48,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 de insumos, prestadores de serviço e mão de obra. Elevação dos custos operacionais definidos na linha anterior, quando superior ao índice de Planejamento Aumento do custo Contratado reajuste previsto na empresarial. do produto e/ou Cláusula de Equilíbrio do serviço. Econômico- Financeiro do Contrato. Ressarcimento, Geração de custos pela Contratada, Responsabilização do trabalhistas e/ou ou retenção de BNDES por verbas previdenciários pagamento e Riscos trabalhistas e para o BNDES, compensação Trabalhista e previdenciárias dos além de eventuais Contratada com valores a Previdenciário profissionais da Contratada honorários esta devidos, da alocados na execução do advocatícios, quantia objeto contratual. multas e verbas despendida pelo sucumbenciais. BNDES. Ressarcimento, Responsabilização do pela Contratada, BNDES por recolhimento ou retenção de indevido em valor menor Débito ou pagamento e Risco Tributário ou maior que o necessário, crédito tributário compensação e Fiscal (não Contratada ou ainda de ausência de ou fiscal (não com valores a tributário). recolhimento, quando tributário). esta devidos, da devido, sem que haja culpa quantia do BNDES. despendida pelo BNDES. 48 Contrato OCS nº 159/2022 Contratante: BNDES Contratado: HARDLINK INFORMÁTICA E SISTEMAS LTDA.').
source_page('doc_ocs_159_2022',49,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO IV - TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL HARDLINK INFORMÁTICA E SISTEMAS LTDA., com sede na Rua Dr. Mario Totta, nº 838, Tristeza, CEP 91.920-130, Porto Alegre, Rio Grande do Sul inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 04.958.321/0001-54, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 159/2022, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; 49 Contrato OCS nº 159/2022 Contratante: BNDES Contratado: HARDLINK INFORMÁTICA E SISTEMAS LTDA.').
source_page('doc_ocs_159_2022',50,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Dados pessoais, especialmente de pessoa natural, independentemente do objeto do contrato envolver ou não o processamento de tais dados nos termos da Lei Geral de Proteção de Dados; VI. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 159/2022. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 159/2022, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 159/2022, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. 50 Contrato OCS nº 159/2022 Contratante: BNDES Contratado: HARDLINK INFORMÁTICA E SISTEMAS LTDA.').
source_page('doc_ocs_159_2022',51,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 159/2022, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA OITAVA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 159/2022. ANDREA Assinado de forma digital por ANDREA FERREIRA FERREIRA FOSSATI:9608230500 DE ACORDO, FOSSATI:960 0 Dados: 2022.07.07 82305000 18:20:10 -03''00'' _______________________________________ RESPONSÁVEL 51 Contrato OCS nº 159/2022 Contratante: BNDES Contratado: HARDLINK INFORMÁTICA E SISTEMAS LTDA.').
source_page('doc_ocs_159_2022',52,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO V - TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS (identificação – Nome e CPF) , doravante designado simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 159/2022, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO SISTEMA BNDES; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; 52 Contrato OCS nº 159/2022 Contratante: BNDES Contratado: HARDLINK INFORMÁTICA E SISTEMAS LTDA.').
source_page('doc_ocs_159_2022',53,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Dados pessoais, especialmente de pessoa natural identificada ou identificável; VI. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 159/2022. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 159/2022, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 159/2022, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. 53 Contrato OCS nº 159/2022 Contratante: BNDES Contratado: HARDLINK INFORMÁTICA E SISTEMAS LTDA.').
source_page('doc_ocs_159_2022',54,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº 159/2022, e abrangem as informações presentes e futuras. DE ACORDO, Rio de Janeiro, de de 2022. RESPONSÁVEL 54 Contrato OCS nº 159/2022 Contratante: BNDES Contratado: HARDLINK INFORMÁTICA E SISTEMAS LTDA.').
instance_of('contrato_ocs_159_2022','legal_service_agreement').
instance_of('c159_2022_provider','agent').
instance_of('c159_2022_customer','agent').
contract('contrato_ocs_159_2022').
plays_role('c159_2022_provider','hired_service_provider_role','contrato_ocs_159_2022').
plays_role('c159_2022_customer','service_customer_role','contrato_ocs_159_2022').
contract_metadata('contrato_ocs_159_2022','numero_ocs','159/2022').
contract_metadata_source('contrato_ocs_159_2022','numero_ocs','doc_ocs_159_2022',1).
contract_metadata('contrato_ocs_159_2022','numero_sap','4400005079').
contract_metadata_source('contrato_ocs_159_2022','numero_sap','doc_ocs_159_2022',1).
contract_metadata('contrato_ocs_159_2022','contratado','HARDLINK INFORMÁTICA E SISTEMAS LTDA.').
contract_metadata_source('contrato_ocs_159_2022','contratado','doc_ocs_159_2022',1).
contract_metadata('contrato_ocs_159_2022','contratante','BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES').
contract_metadata_source('contrato_ocs_159_2022','contratante','doc_ocs_159_2022',1).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00001','Preambulo','CONTRATO SAP Nº 4400005079').
clause_of('c159_2022_main_00001','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',1,'Preambulo','CONTRATO SAP Nº 4400005079').
contract_source_location('doc_ocs_159_2022',1,pages([1])).
contract_provenance('c159_2022_main_00001','doc_ocs_159_2022',paragraphs([1])).
contract_provenance_page('c159_2022_main_00001','doc_ocs_159_2022',pages([1])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00002','Preambulo','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E HARDLINK INFORMÁTICA E SISTEMAS LTDA., NA FORMA ABAIXO:').
clause_of('c159_2022_main_00002','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',2,'Preambulo','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E HARDLINK INFORMÁTICA E SISTEMAS LTDA., NA FORMA ABAIXO:').
contract_source_location('doc_ocs_159_2022',2,pages([1])).
contract_provenance('c159_2022_main_00002','doc_ocs_159_2022',paragraphs([2])).
contract_provenance_page('c159_2022_main_00002','doc_ocs_159_2022',pages([1])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00003','Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e HARDLINK INFORMÁTICA E SISTEMAS LTDA., com sede na Rua Dr. Mario Totta, nº 838, Tristeza, CEP 91.920-130, Porto Alegre, Rio Grande do Sul inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 04.958.321/0001-54 doravante denominada simplesmente CONTRATADA, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 023/2022 - BNDES, autorizado em 06/06/2022, por intermédio da IP ATI/DESET nº 013/2022, de 31/05/2022, conforme previsão orçamentária sob rubrica n° 3101700021, centro de custo nº BN00004000 – CC TI, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
clause_of('c159_2022_main_00003','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',3,'Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e HARDLINK INFORMÁTICA E SISTEMAS LTDA., com sede na Rua Dr. Mario Totta, nº 838, Tristeza, CEP 91.920-130, Porto Alegre, Rio Grande do Sul inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 04.958.321/0001-54 doravante denominada simplesmente CONTRATADA, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 023/2022 - BNDES, autorizado em 06/06/2022, por intermédio da IP ATI/DESET nº 013/2022, de 31/05/2022, conforme previsão orçamentária sob rubrica n° 3101700021, centro de custo nº BN00004000 – CC TI, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
contract_source_location('doc_ocs_159_2022',3,pages([1])).
contract_provenance('c159_2022_main_00003','doc_ocs_159_2022',paragraphs([3])).
contract_provenance_page('c159_2022_main_00003','doc_ocs_159_2022',pages([1])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00004','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação de serviços de suporte técnico para 3 (três) equipamentos de Armazenamento de Dados (Direct Attached Storages), conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 023/2022 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c159_2022_main_00004','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',4,'CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação de serviços de suporte técnico para 3 (três) equipamentos de Armazenamento de Dados (Direct Attached Storages), conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 023/2022 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_159_2022',4,pages([2])).
contract_provenance('c159_2022_main_00004','doc_ocs_159_2022',paragraphs([4])).
contract_provenance_page('c159_2022_main_00004','doc_ocs_159_2022',pages([2])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00005','CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração de 24 (vinte e quatro) meses, contados a partir de 28/08/2022 ou da data de sua assinatura, o que ocorrer por último, podendo ser prorrogado, mediante aditivo, até o limite total de 60 (sessenta) meses.').
clause_of('c159_2022_main_00005','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',5,'CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração de 24 (vinte e quatro) meses, contados a partir de 28/08/2022 ou da data de sua assinatura, o que ocorrer por último, podendo ser prorrogado, mediante aditivo, até o limite total de 60 (sessenta) meses.').
contract_source_location('doc_ocs_159_2022',5,pages([2])).
contract_provenance('c159_2022_main_00005','doc_ocs_159_2022',paragraphs([5])).
contract_provenance_page('c159_2022_main_00005','doc_ocs_159_2022',pages([2])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00006','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato.').
clause_of('c159_2022_main_00006','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',6,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato.').
contract_source_location('doc_ocs_159_2022',6,pages([2])).
contract_provenance('c159_2022_main_00006','doc_ocs_159_2022',paragraphs([6])).
contract_provenance_page('c159_2022_main_00006','doc_ocs_159_2022',pages([2])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00007','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual.').
clause_of('c159_2022_main_00007','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',7,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual.').
contract_source_location('doc_ocs_159_2022',7,pages([2])).
contract_provenance('c159_2022_main_00007','doc_ocs_159_2022',paragraphs([7])).
contract_provenance_page('c159_2022_main_00007','doc_ocs_159_2022',pages([2])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00008','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando-se a assinatura do CONTRATADO').
clause_of('c159_2022_main_00008','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',8,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando-se a assinatura do CONTRATADO').
contract_source_location('doc_ocs_159_2022',8,pages([2])).
contract_provenance('c159_2022_main_00008','doc_ocs_159_2022',paragraphs([8])).
contract_provenance_page('c159_2022_main_00008','doc_ocs_159_2022',pages([2])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00009','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato.').
clause_of('c159_2022_main_00009','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',9,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato.').
contract_source_location('doc_ocs_159_2022',9,pages([2])).
contract_provenance('c159_2022_main_00009','doc_ocs_159_2022',paragraphs([9])).
contract_provenance_page('c159_2022_main_00009','doc_ocs_159_2022',pages([2])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00010','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c159_2022_main_00010','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',10,'CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_159_2022',10,pages([3])).
contract_provenance('c159_2022_main_00010','doc_ocs_159_2022',paragraphs([10])).
contract_provenance_page('c159_2022_main_00010','doc_ocs_159_2022',pages([3])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00011','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c159_2022_main_00011','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',11,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_159_2022',11,pages([3])).
contract_provenance('c159_2022_main_00011','doc_ocs_159_2022',paragraphs([11])).
contract_provenance_page('c159_2022_main_00011','doc_ocs_159_2022',pages([3])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00012','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
clause_of('c159_2022_main_00012','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',12,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
contract_source_location('doc_ocs_159_2022',12,pages([3])).
contract_provenance('c159_2022_main_00012','doc_ocs_159_2022',paragraphs([12])).
contract_provenance_page('c159_2022_main_00012','doc_ocs_159_2022',pages([3])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00013','CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através do Gestor, mencionado na').
clause_of('c159_2022_main_00013','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',13,'CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através do Gestor, mencionado na').
contract_source_location('doc_ocs_159_2022',13,pages([3])).
contract_provenance('c159_2022_main_00013','doc_ocs_159_2022',paragraphs([13])).
contract_provenance_page('c159_2022_main_00013','doc_ocs_159_2022',pages([3])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00014','Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I','(Termo de Referência) deste Contrato.').
clause_of('c159_2022_main_00014','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',14,'Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I','(Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_159_2022',14,pages([3])).
contract_provenance('c159_2022_main_00014','doc_ocs_159_2022',paragraphs([14])).
contract_provenance_page('c159_2022_main_00014','doc_ocs_159_2022',pages([3])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00015','CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 34.747,20 (trinta e quatro mil, setecentos e quarenta e sete reais e vinte centavos), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
clause_of('c159_2022_main_00015','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',15,'CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 34.747,20 (trinta e quatro mil, setecentos e quarenta e sete reais e vinte centavos), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
contract_source_location('doc_ocs_159_2022',15,pages([3])).
contract_provenance('c159_2022_main_00015','doc_ocs_159_2022',paragraphs([15])).
contract_provenance_page('c159_2022_main_00015','doc_ocs_159_2022',pages([3])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00016','CLÁUSULA SEXTA – PREÇO','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
clause_of('c159_2022_main_00016','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',16,'CLÁUSULA SEXTA – PREÇO','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
contract_source_location('doc_ocs_159_2022',16,pages([3])).
contract_provenance('c159_2022_main_00016','doc_ocs_159_2022',paragraphs([16])).
contract_provenance_page('c159_2022_main_00016','doc_ocs_159_2022',pages([3])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00017','CLÁUSULA SEXTA – PREÇO','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
clause_of('c159_2022_main_00017','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',17,'CLÁUSULA SEXTA – PREÇO','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
contract_source_location('doc_ocs_159_2022',17,pages([4])).
contract_provenance('c159_2022_main_00017','doc_ocs_159_2022',paragraphs([17])).
contract_provenance_page('c159_2022_main_00017','doc_ocs_159_2022',pages([4])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00018','CLÁUSULA SEXTA – PREÇO','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
clause_of('c159_2022_main_00018','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',18,'CLÁUSULA SEXTA – PREÇO','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
contract_source_location('doc_ocs_159_2022',18,pages([4])).
contract_provenance('c159_2022_main_00018','doc_ocs_159_2022',paragraphs([18])).
contract_provenance_page('c159_2022_main_00018','doc_ocs_159_2022',pages([4])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00019','CLÁUSULA SEXTA – PREÇO','Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
clause_of('c159_2022_main_00019','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',19,'CLÁUSULA SEXTA – PREÇO','Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
contract_source_location('doc_ocs_159_2022',19,pages([4])).
contract_provenance('c159_2022_main_00019','doc_ocs_159_2022',paragraphs([19])).
contract_provenance_page('c159_2022_main_00019','doc_ocs_159_2022',pages([4])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00020','CLÁUSULA SÉTIMA – PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, mensalmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
clause_of('c159_2022_main_00020','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',20,'CLÁUSULA SÉTIMA – PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, mensalmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
contract_source_location('doc_ocs_159_2022',20,pages([4])).
contract_provenance('c159_2022_main_00020','doc_ocs_159_2022',paragraphs([20])).
contract_provenance_page('c159_2022_main_00020','doc_ocs_159_2022',pages([4])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00021','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
clause_of('c159_2022_main_00021','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',21,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
contract_source_location('doc_ocs_159_2022',21,pages([4])).
contract_provenance('c159_2022_main_00021','doc_ocs_159_2022',paragraphs([21])).
contract_provenance_page('c159_2022_main_00021','doc_ocs_159_2022',pages([4])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00022','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
clause_of('c159_2022_main_00022','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',22,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
contract_source_location('doc_ocs_159_2022',22,pages([5])).
contract_provenance('c159_2022_main_00022','doc_ocs_159_2022',paragraphs([22])).
contract_provenance_page('c159_2022_main_00022','doc_ocs_159_2022',pages([5])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00023','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Terceiro O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior.').
clause_of('c159_2022_main_00023','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',23,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Terceiro O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior.').
contract_source_location('doc_ocs_159_2022',23,pages([5])).
contract_provenance('c159_2022_main_00023','doc_ocs_159_2022',paragraphs([23])).
contract_provenance_page('c159_2022_main_00023','doc_ocs_159_2022',pages([5])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00024','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quarto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
clause_of('c159_2022_main_00024','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',24,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quarto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
contract_source_location('doc_ocs_159_2022',24,pages([5])).
contract_provenance('c159_2022_main_00024','doc_ocs_159_2022',paragraphs([24])).
contract_provenance_page('c159_2022_main_00024','doc_ocs_159_2022',pages([5])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00025','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quinto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
clause_of('c159_2022_main_00025','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',25,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quinto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
contract_source_location('doc_ocs_159_2022',25,pages([5])).
contract_provenance('c159_2022_main_00025','doc_ocs_159_2022',paragraphs([25])).
contract_provenance_page('c159_2022_main_00025','doc_ocs_159_2022',pages([5])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00026','CLÁUSULA SÉTIMA – PAGAMENTO','I. número da Ordem de Compra/Serviço – OCS;').
clause_of('c159_2022_main_00026','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',26,'CLÁUSULA SÉTIMA – PAGAMENTO','I. número da Ordem de Compra/Serviço – OCS;').
contract_source_location('doc_ocs_159_2022',26,pages([5])).
contract_provenance('c159_2022_main_00026','doc_ocs_159_2022',paragraphs([26])).
contract_provenance_page('c159_2022_main_00026','doc_ocs_159_2022',pages([5])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00027','CLÁUSULA SÉTIMA – PAGAMENTO','II. número SAP do Contrato;').
clause_of('c159_2022_main_00027','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',27,'CLÁUSULA SÉTIMA – PAGAMENTO','II. número SAP do Contrato;').
contract_source_location('doc_ocs_159_2022',27,pages([5])).
contract_provenance('c159_2022_main_00027','doc_ocs_159_2022',paragraphs([27])).
contract_provenance_page('c159_2022_main_00027','doc_ocs_159_2022',pages([5])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00028','CLÁUSULA SÉTIMA – PAGAMENTO','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
clause_of('c159_2022_main_00028','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',28,'CLÁUSULA SÉTIMA – PAGAMENTO','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_159_2022',28,pages([5])).
contract_provenance('c159_2022_main_00028','doc_ocs_159_2022',paragraphs([28])).
contract_provenance_page('c159_2022_main_00028','doc_ocs_159_2022',pages([5])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00029','CLÁUSULA SÉTIMA – PAGAMENTO','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
clause_of('c159_2022_main_00029','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',29,'CLÁUSULA SÉTIMA – PAGAMENTO','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_159_2022',29,pages([5])).
contract_provenance('c159_2022_main_00029','doc_ocs_159_2022',paragraphs([29])).
contract_provenance_page('c159_2022_main_00029','doc_ocs_159_2022',pages([5])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00030','CLÁUSULA SÉTIMA – PAGAMENTO','V. descrição detalhada do objeto executado e dos respectivos valores;').
clause_of('c159_2022_main_00030','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',30,'CLÁUSULA SÉTIMA – PAGAMENTO','V. descrição detalhada do objeto executado e dos respectivos valores;').
contract_source_location('doc_ocs_159_2022',30,pages([5])).
contract_provenance('c159_2022_main_00030','doc_ocs_159_2022',paragraphs([30])).
contract_provenance_page('c159_2022_main_00030','doc_ocs_159_2022',pages([5])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00031','CLÁUSULA SÉTIMA – PAGAMENTO','VI. período de referência da execução do objeto;').
clause_of('c159_2022_main_00031','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',31,'CLÁUSULA SÉTIMA – PAGAMENTO','VI. período de referência da execução do objeto;').
contract_source_location('doc_ocs_159_2022',31,pages([5])).
contract_provenance('c159_2022_main_00031','doc_ocs_159_2022',paragraphs([31])).
contract_provenance_page('c159_2022_main_00031','doc_ocs_159_2022',pages([5])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00032','CLÁUSULA SÉTIMA – PAGAMENTO','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
clause_of('c159_2022_main_00032','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',32,'CLÁUSULA SÉTIMA – PAGAMENTO','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
contract_source_location('doc_ocs_159_2022',32,pages([6])).
contract_provenance('c159_2022_main_00032','doc_ocs_159_2022',paragraphs([32])).
contract_provenance_page('c159_2022_main_00032','doc_ocs_159_2022',pages([6])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00033','CLÁUSULA SÉTIMA – PAGAMENTO','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
clause_of('c159_2022_main_00033','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',33,'CLÁUSULA SÉTIMA – PAGAMENTO','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_159_2022',33,pages([6])).
contract_provenance('c159_2022_main_00033','doc_ocs_159_2022',paragraphs([33])).
contract_provenance_page('c159_2022_main_00033','doc_ocs_159_2022',pages([6])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00034','CLÁUSULA SÉTIMA – PAGAMENTO','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
clause_of('c159_2022_main_00034','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',34,'CLÁUSULA SÉTIMA – PAGAMENTO','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
contract_source_location('doc_ocs_159_2022',34,pages([6])).
contract_provenance('c159_2022_main_00034','doc_ocs_159_2022',paragraphs([34])).
contract_provenance_page('c159_2022_main_00034','doc_ocs_159_2022',pages([6])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00035','CLÁUSULA SÉTIMA – PAGAMENTO','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
clause_of('c159_2022_main_00035','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',35,'CLÁUSULA SÉTIMA – PAGAMENTO','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
contract_source_location('doc_ocs_159_2022',35,pages([6])).
contract_provenance('c159_2022_main_00035','doc_ocs_159_2022',paragraphs([35])).
contract_provenance_page('c159_2022_main_00035','doc_ocs_159_2022',pages([6])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00036','CLÁUSULA SÉTIMA – PAGAMENTO','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
clause_of('c159_2022_main_00036','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',36,'CLÁUSULA SÉTIMA – PAGAMENTO','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
contract_source_location('doc_ocs_159_2022',36,pages([6])).
contract_provenance('c159_2022_main_00036','doc_ocs_159_2022',paragraphs([36])).
contract_provenance_page('c159_2022_main_00036','doc_ocs_159_2022',pages([6])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00037','CLÁUSULA SÉTIMA – PAGAMENTO','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
clause_of('c159_2022_main_00037','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',37,'CLÁUSULA SÉTIMA – PAGAMENTO','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
contract_source_location('doc_ocs_159_2022',37,pages([6])).
contract_provenance('c159_2022_main_00037','doc_ocs_159_2022',paragraphs([37])).
contract_provenance_page('c159_2022_main_00037','doc_ocs_159_2022',pages([6])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00038','CLÁUSULA SÉTIMA – PAGAMENTO','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
clause_of('c159_2022_main_00038','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',38,'CLÁUSULA SÉTIMA – PAGAMENTO','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
contract_source_location('doc_ocs_159_2022',38,pages([6])).
contract_provenance('c159_2022_main_00038','doc_ocs_159_2022',paragraphs([38])).
contract_provenance_page('c159_2022_main_00038','doc_ocs_159_2022',pages([6])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00039','CLÁUSULA SÉTIMA – PAGAMENTO','XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
clause_of('c159_2022_main_00039','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',39,'CLÁUSULA SÉTIMA – PAGAMENTO','XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
contract_source_location('doc_ocs_159_2022',39,pages([6])).
contract_provenance('c159_2022_main_00039','doc_ocs_159_2022',paragraphs([39])).
contract_provenance_page('c159_2022_main_00039','doc_ocs_159_2022',pages([6])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00040','CLÁUSULA SÉTIMA – PAGAMENTO','XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
clause_of('c159_2022_main_00040','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',40,'CLÁUSULA SÉTIMA – PAGAMENTO','XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
contract_source_location('doc_ocs_159_2022',40,pages([6])).
contract_provenance('c159_2022_main_00040','doc_ocs_159_2022',paragraphs([40])).
contract_provenance_page('c159_2022_main_00040','doc_ocs_159_2022',pages([6])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00041','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sexto Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
clause_of('c159_2022_main_00041','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',41,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sexto Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
contract_source_location('doc_ocs_159_2022',41,pages([6])).
contract_provenance('c159_2022_main_00041','doc_ocs_159_2022',paragraphs([41])).
contract_provenance_page('c159_2022_main_00041','doc_ocs_159_2022',pages([6])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00042','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sétimo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a').
clause_of('c159_2022_main_00042','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',42,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sétimo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a').
contract_source_location('doc_ocs_159_2022',42,pages([6])).
contract_provenance('c159_2022_main_00042','doc_ocs_159_2022',paragraphs([42])).
contract_provenance_page('c159_2022_main_00042','doc_ocs_159_2022',pages([6])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00043','CLÁUSULA SÉTIMA – PAGAMENTO','reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
clause_of('c159_2022_main_00043','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',43,'CLÁUSULA SÉTIMA – PAGAMENTO','reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
contract_source_location('doc_ocs_159_2022',43,pages([7])).
contract_provenance('c159_2022_main_00043','doc_ocs_159_2022',paragraphs([43])).
contract_provenance_page('c159_2022_main_00043','doc_ocs_159_2022',pages([7])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00044','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Oitavo O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
clause_of('c159_2022_main_00044','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',44,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Oitavo O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
contract_source_location('doc_ocs_159_2022',44,pages([7])).
contract_provenance('c159_2022_main_00044','doc_ocs_159_2022',paragraphs([44])).
contract_provenance_page('c159_2022_main_00044','doc_ocs_159_2022',pages([7])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00045','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Nono Ao documento fiscal ou equivalente legal deverão ser anexados:').
clause_of('c159_2022_main_00045','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',45,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Nono Ao documento fiscal ou equivalente legal deverão ser anexados:').
contract_source_location('doc_ocs_159_2022',45,pages([7])).
contract_provenance('c159_2022_main_00045','doc_ocs_159_2022',paragraphs([45])).
contract_provenance_page('c159_2022_main_00045','doc_ocs_159_2022',pages([7])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00046','CLÁUSULA SÉTIMA – PAGAMENTO','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
clause_of('c159_2022_main_00046','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',46,'CLÁUSULA SÉTIMA – PAGAMENTO','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
contract_source_location('doc_ocs_159_2022',46,pages([7])).
contract_provenance('c159_2022_main_00046','doc_ocs_159_2022',paragraphs([46])).
contract_provenance_page('c159_2022_main_00046','doc_ocs_159_2022',pages([7])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00047','CLÁUSULA SÉTIMA – PAGAMENTO','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
clause_of('c159_2022_main_00047','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',47,'CLÁUSULA SÉTIMA – PAGAMENTO','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
contract_source_location('doc_ocs_159_2022',47,pages([7])).
contract_provenance('c159_2022_main_00047','doc_ocs_159_2022',paragraphs([47])).
contract_provenance_page('c159_2022_main_00047','doc_ocs_159_2022',pages([7])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00048','CLÁUSULA SÉTIMA – PAGAMENTO','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
clause_of('c159_2022_main_00048','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',48,'CLÁUSULA SÉTIMA – PAGAMENTO','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
contract_source_location('doc_ocs_159_2022',48,pages([7])).
contract_provenance('c159_2022_main_00048','doc_ocs_159_2022',paragraphs([48])).
contract_provenance_page('c159_2022_main_00048','doc_ocs_159_2022',pages([7])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00049','CLÁUSULA SÉTIMA – PAGAMENTO','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado;').
clause_of('c159_2022_main_00049','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',49,'CLÁUSULA SÉTIMA – PAGAMENTO','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado;').
contract_source_location('doc_ocs_159_2022',49,pages([7])).
contract_provenance('c159_2022_main_00049','doc_ocs_159_2022',paragraphs([49])).
contract_provenance_page('c159_2022_main_00049','doc_ocs_159_2022',pages([7])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00050','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
clause_of('c159_2022_main_00050','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',50,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
contract_source_location('doc_ocs_159_2022',50,pages([7])).
contract_provenance('c159_2022_main_00050','doc_ocs_159_2022',paragraphs([50])).
contract_provenance_page('c159_2022_main_00050','doc_ocs_159_2022',pages([7])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00051','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Primeiro Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
clause_of('c159_2022_main_00051','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',51,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Primeiro Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
contract_source_location('doc_ocs_159_2022',51,pages([7])).
contract_provenance('c159_2022_main_00051','doc_ocs_159_2022',paragraphs([51])).
contract_provenance_page('c159_2022_main_00051','doc_ocs_159_2022',pages([7])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00052','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Segundo Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão').
clause_of('c159_2022_main_00052','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',52,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Segundo Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão').
contract_source_location('doc_ocs_159_2022',52,pages([7])).
contract_provenance('c159_2022_main_00052','doc_ocs_159_2022',paragraphs([52])).
contract_provenance_page('c159_2022_main_00052','doc_ocs_159_2022',pages([7])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00053','CLÁUSULA SÉTIMA – PAGAMENTO','acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
clause_of('c159_2022_main_00053','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',53,'CLÁUSULA SÉTIMA – PAGAMENTO','acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
contract_source_location('doc_ocs_159_2022',53,pages([8])).
contract_provenance('c159_2022_main_00053','doc_ocs_159_2022',paragraphs([53])).
contract_provenance_page('c159_2022_main_00053','doc_ocs_159_2022',pages([8])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00054','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Terceiro Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
clause_of('c159_2022_main_00054','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',54,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Terceiro Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
contract_source_location('doc_ocs_159_2022',54,pages([8])).
contract_provenance('c159_2022_main_00054','doc_ocs_159_2022',paragraphs([54])).
contract_provenance_page('c159_2022_main_00054','doc_ocs_159_2022',pages([8])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00055','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
clause_of('c159_2022_main_00055','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',55,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
contract_source_location('doc_ocs_159_2022',55,pages([8])).
contract_provenance('c159_2022_main_00055','doc_ocs_159_2022',paragraphs([55])).
contract_provenance_page('c159_2022_main_00055','doc_ocs_159_2022',pages([8])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00056','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 22/06/2022, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação – ICTI acumulado, sobre o preço referido na').
clause_of('c159_2022_main_00056','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',56,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 22/06/2022, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação – ICTI acumulado, sobre o preço referido na').
contract_source_location('doc_ocs_159_2022',56,pages([8])).
contract_provenance('c159_2022_main_00056','doc_ocs_159_2022',paragraphs([56])).
contract_provenance_page('c159_2022_main_00056','doc_ocs_159_2022',pages([8])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00057','Cláusula de Preço deste Instrumento.','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
clause_of('c159_2022_main_00057','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',57,'Cláusula de Preço deste Instrumento.','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
contract_source_location('doc_ocs_159_2022',57,pages([8])).
contract_provenance('c159_2022_main_00057','doc_ocs_159_2022',paragraphs([57])).
contract_provenance_page('c159_2022_main_00057','doc_ocs_159_2022',pages([8])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00058','Cláusula de Preço deste Instrumento.','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
clause_of('c159_2022_main_00058','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',58,'Cláusula de Preço deste Instrumento.','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
contract_source_location('doc_ocs_159_2022',58,pages([8])).
contract_provenance('c159_2022_main_00058','doc_ocs_159_2022',paragraphs([58])).
contract_provenance_page('c159_2022_main_00058','doc_ocs_159_2022',pages([8])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00059','Cláusula de Preço deste Instrumento.','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição').
clause_of('c159_2022_main_00059','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',59,'Cláusula de Preço deste Instrumento.','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição').
contract_source_location('doc_ocs_159_2022',59,pages([8])).
contract_provenance('c159_2022_main_00059','doc_ocs_159_2022',paragraphs([59])).
contract_provenance_page('c159_2022_main_00059','doc_ocs_159_2022',pages([8])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00060','Cláusula de Preço deste Instrumento.','de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
clause_of('c159_2022_main_00060','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',60,'Cláusula de Preço deste Instrumento.','de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
contract_source_location('doc_ocs_159_2022',60,pages([9])).
contract_provenance('c159_2022_main_00060','doc_ocs_159_2022',paragraphs([60])).
contract_provenance_page('c159_2022_main_00060','doc_ocs_159_2022',pages([9])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00061','Cláusula de Preço deste Instrumento.','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
clause_of('c159_2022_main_00061','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',61,'Cláusula de Preço deste Instrumento.','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
contract_source_location('doc_ocs_159_2022',61,pages([9])).
contract_provenance('c159_2022_main_00061','doc_ocs_159_2022',paragraphs([61])).
contract_provenance_page('c159_2022_main_00061','doc_ocs_159_2022',pages([9])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00062','Cláusula de Preço deste Instrumento.','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
clause_of('c159_2022_main_00062','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',62,'Cláusula de Preço deste Instrumento.','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
contract_source_location('doc_ocs_159_2022',62,pages([9])).
contract_provenance('c159_2022_main_00062','doc_ocs_159_2022',paragraphs([62])).
contract_provenance_page('c159_2022_main_00062','doc_ocs_159_2022',pages([9])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00063','Cláusula de Preço deste Instrumento.','Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
clause_of('c159_2022_main_00063','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',63,'Cláusula de Preço deste Instrumento.','Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
contract_source_location('doc_ocs_159_2022',63,pages([9])).
contract_provenance('c159_2022_main_00063','doc_ocs_159_2022',paragraphs([63])).
contract_provenance_page('c159_2022_main_00063','doc_ocs_159_2022',pages([9])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00064','Cláusula de Preço deste Instrumento.','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
clause_of('c159_2022_main_00064','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',64,'Cláusula de Preço deste Instrumento.','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
contract_source_location('doc_ocs_159_2022',64,pages([9])).
contract_provenance('c159_2022_main_00064','doc_ocs_159_2022',paragraphs([64])).
contract_provenance_page('c159_2022_main_00064','doc_ocs_159_2022',pages([9])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00065','Cláusula de Preço deste Instrumento.','II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
clause_of('c159_2022_main_00065','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',65,'Cláusula de Preço deste Instrumento.','II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
contract_source_location('doc_ocs_159_2022',65,pages([9])).
contract_provenance('c159_2022_main_00065','doc_ocs_159_2022',paragraphs([65])).
contract_provenance_page('c159_2022_main_00065','doc_ocs_159_2022',pages([9])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00066','Cláusula de Preço deste Instrumento.','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
clause_of('c159_2022_main_00066','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',66,'Cláusula de Preço deste Instrumento.','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
contract_source_location('doc_ocs_159_2022',66,pages([9])).
contract_provenance('c159_2022_main_00066','doc_ocs_159_2022',paragraphs([66])).
contract_provenance_page('c159_2022_main_00066','doc_ocs_159_2022',pages([9])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00067','Cláusula de Preço deste Instrumento.','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
clause_of('c159_2022_main_00067','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',67,'Cláusula de Preço deste Instrumento.','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
contract_source_location('doc_ocs_159_2022',67,pages([10])).
contract_provenance('c159_2022_main_00067','doc_ocs_159_2022',paragraphs([67])).
contract_provenance_page('c159_2022_main_00067','doc_ocs_159_2022',pages([10])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00068','Cláusula de Preço deste Instrumento.','Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico- financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este:').
clause_of('c159_2022_main_00068','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',68,'Cláusula de Preço deste Instrumento.','Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico- financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este:').
contract_source_location('doc_ocs_159_2022',68,pages([10])).
contract_provenance('c159_2022_main_00068','doc_ocs_159_2022',paragraphs([68])).
contract_provenance_page('c159_2022_main_00068','doc_ocs_159_2022',pages([10])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00069','Cláusula de Preço deste Instrumento.','I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou').
clause_of('c159_2022_main_00069','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',69,'Cláusula de Preço deste Instrumento.','I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou').
contract_source_location('doc_ocs_159_2022',69,pages([10])).
contract_provenance('c159_2022_main_00069','doc_ocs_159_2022',paragraphs([69])).
contract_provenance_page('c159_2022_main_00069','doc_ocs_159_2022',pages([10])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00070','Cláusula de Preço deste Instrumento.','II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior.').
clause_of('c159_2022_main_00070','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',70,'Cláusula de Preço deste Instrumento.','II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior.').
contract_source_location('doc_ocs_159_2022',70,pages([10])).
contract_provenance('c159_2022_main_00070','doc_ocs_159_2022',paragraphs([70])).
contract_provenance_page('c159_2022_main_00070','doc_ocs_159_2022',pages([10])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00071','Cláusula de Preço deste Instrumento.','Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo.').
clause_of('c159_2022_main_00071','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',71,'Cláusula de Preço deste Instrumento.','Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo.').
contract_source_location('doc_ocs_159_2022',71,pages([10])).
contract_provenance('c159_2022_main_00071','doc_ocs_159_2022',paragraphs([71])).
contract_provenance_page('c159_2022_main_00071','doc_ocs_159_2022',pages([10])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00072','CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo IV deste Contrato.').
clause_of('c159_2022_main_00072','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',72,'CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo IV deste Contrato.').
contract_source_location('doc_ocs_159_2022',72,pages([10])).
contract_provenance('c159_2022_main_00072','doc_ocs_159_2022',paragraphs([72])).
contract_provenance_page('c159_2022_main_00072','doc_ocs_159_2022',pages([10])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00073','CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
clause_of('c159_2022_main_00073','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',73,'CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
contract_source_location('doc_ocs_159_2022',73,pages([10])).
contract_provenance('c159_2022_main_00073','doc_ocs_159_2022',paragraphs([73])).
contract_provenance_page('c159_2022_main_00073','doc_ocs_159_2022',pages([10])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00074','CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
clause_of('c159_2022_main_00074','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',74,'CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
contract_source_location('doc_ocs_159_2022',74,pages([10])).
contract_provenance('c159_2022_main_00074','doc_ocs_159_2022',paragraphs([74])).
contract_provenance_page('c159_2022_main_00074','doc_ocs_159_2022',pages([10])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00075','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
clause_of('c159_2022_main_00075','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',75,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
contract_source_location('doc_ocs_159_2022',75,pages([11])).
contract_provenance('c159_2022_main_00075','doc_ocs_159_2022',paragraphs([75])).
contract_provenance_page('c159_2022_main_00075','doc_ocs_159_2022',pages([11])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00076','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of('c159_2022_main_00076','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',76,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
contract_source_location('doc_ocs_159_2022',76,pages([11])).
contract_provenance('c159_2022_main_00076','doc_ocs_159_2022',paragraphs([76])).
contract_provenance_page('c159_2022_main_00076','doc_ocs_159_2022',pages([11])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00077','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
clause_of('c159_2022_main_00077','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',77,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
contract_source_location('doc_ocs_159_2022',77,pages([11])).
contract_provenance('c159_2022_main_00077','doc_ocs_159_2022',paragraphs([77])).
contract_provenance_page('c159_2022_main_00077','doc_ocs_159_2022',pages([11])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00078','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
clause_of('c159_2022_main_00078','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',78,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
contract_source_location('doc_ocs_159_2022',78,pages([11])).
contract_provenance('c159_2022_main_00078','doc_ocs_159_2022',paragraphs([78])).
contract_provenance_page('c159_2022_main_00078','doc_ocs_159_2022',pages([11])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00079','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
clause_of('c159_2022_main_00079','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',79,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
contract_source_location('doc_ocs_159_2022',79,pages([11])).
contract_provenance('c159_2022_main_00079','doc_ocs_159_2022',paragraphs([79])).
contract_provenance_page('c159_2022_main_00079','doc_ocs_159_2022',pages([11])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00080','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
clause_of('c159_2022_main_00080','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',80,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
contract_source_location('doc_ocs_159_2022',80,pages([11])).
contract_provenance('c159_2022_main_00080','doc_ocs_159_2022',paragraphs([80])).
contract_provenance_page('c159_2022_main_00080','doc_ocs_159_2022',pages([11])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00081','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
clause_of('c159_2022_main_00081','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',81,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
contract_source_location('doc_ocs_159_2022',81,pages([11])).
contract_provenance('c159_2022_main_00081','doc_ocs_159_2022',paragraphs([81])).
contract_provenance_page('c159_2022_main_00081','doc_ocs_159_2022',pages([11])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00082','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
clause_of('c159_2022_main_00082','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',82,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
contract_source_location('doc_ocs_159_2022',82,pages([11])).
contract_provenance('c159_2022_main_00082','doc_ocs_159_2022',paragraphs([82])).
contract_provenance_page('c159_2022_main_00082','doc_ocs_159_2022',pages([11])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00083','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
clause_of('c159_2022_main_00083','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',83,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
contract_source_location('doc_ocs_159_2022',83,pages([11])).
contract_provenance('c159_2022_main_00083','doc_ocs_159_2022',paragraphs([83])).
contract_provenance_page('c159_2022_main_00083','doc_ocs_159_2022',pages([11])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00084','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
clause_of('c159_2022_main_00084','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',84,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
contract_source_location('doc_ocs_159_2022',84,pages([11])).
contract_provenance('c159_2022_main_00084','doc_ocs_159_2022',paragraphs([84])).
contract_provenance_page('c159_2022_main_00084','doc_ocs_159_2022',pages([11])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00085','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
clause_of('c159_2022_main_00085','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',85,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
contract_source_location('doc_ocs_159_2022',85,pages([12])).
contract_provenance('c159_2022_main_00085','doc_ocs_159_2022',paragraphs([85])).
contract_provenance_page('c159_2022_main_00085','doc_ocs_159_2022',pages([12])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00086','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XI. apresentar, em até 10 dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
clause_of('c159_2022_main_00086','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',86,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XI. apresentar, em até 10 dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_159_2022',86,pages([12])).
contract_provenance('c159_2022_main_00086','doc_ocs_159_2022',paragraphs([86])).
contract_provenance_page('c159_2022_main_00086','doc_ocs_159_2022',pages([12])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00087','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XII. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES;').
clause_of('c159_2022_main_00087','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',87,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XII. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES;').
contract_source_location('doc_ocs_159_2022',87,pages([12])).
contract_provenance('c159_2022_main_00087','doc_ocs_159_2022',paragraphs([87])).
contract_provenance_page('c159_2022_main_00087','doc_ocs_159_2022',pages([12])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00088','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XIII. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
clause_of('c159_2022_main_00088','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',88,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XIII. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
contract_source_location('doc_ocs_159_2022',88,pages([12])).
contract_provenance('c159_2022_main_00088','doc_ocs_159_2022',paragraphs([88])).
contract_provenance_page('c159_2022_main_00088','doc_ocs_159_2022',pages([12])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00089','CLÁUSULA DÉCIMA PRIMEIRA– CONDUTA ÉTICA DO CONTRATADO E DO','BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
clause_of('c159_2022_main_00089','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',89,'CLÁUSULA DÉCIMA PRIMEIRA– CONDUTA ÉTICA DO CONTRATADO E DO','BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
contract_source_location('doc_ocs_159_2022',89,pages([12])).
contract_provenance('c159_2022_main_00089','doc_ocs_159_2022',paragraphs([89])).
contract_provenance_page('c159_2022_main_00089','doc_ocs_159_2022',pages([12])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00090','CLÁUSULA DÉCIMA PRIMEIRA– CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
clause_of('c159_2022_main_00090','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',90,'CLÁUSULA DÉCIMA PRIMEIRA– CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
contract_source_location('doc_ocs_159_2022',90,pages([12])).
contract_provenance('c159_2022_main_00090','doc_ocs_159_2022',paragraphs([90])).
contract_provenance_page('c159_2022_main_00090','doc_ocs_159_2022',pages([12])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00091','CLÁUSULA DÉCIMA PRIMEIRA– CONDUTA ÉTICA DO CONTRATADO E DO','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
clause_of('c159_2022_main_00091','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',91,'CLÁUSULA DÉCIMA PRIMEIRA– CONDUTA ÉTICA DO CONTRATADO E DO','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
contract_source_location('doc_ocs_159_2022',91,pages([12])).
contract_provenance('c159_2022_main_00091','doc_ocs_159_2022',paragraphs([91])).
contract_provenance_page('c159_2022_main_00091','doc_ocs_159_2022',pages([12])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00092','CLÁUSULA DÉCIMA PRIMEIRA– CONDUTA ÉTICA DO CONTRATADO E DO','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
clause_of('c159_2022_main_00092','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',92,'CLÁUSULA DÉCIMA PRIMEIRA– CONDUTA ÉTICA DO CONTRATADO E DO','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
contract_source_location('doc_ocs_159_2022',92,pages([13])).
contract_provenance('c159_2022_main_00092','doc_ocs_159_2022',paragraphs([92])).
contract_provenance_page('c159_2022_main_00092','doc_ocs_159_2022',pages([13])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00093','CLÁUSULA DÉCIMA PRIMEIRA– CONDUTA ÉTICA DO CONTRATADO E DO','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
clause_of('c159_2022_main_00093','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',93,'CLÁUSULA DÉCIMA PRIMEIRA– CONDUTA ÉTICA DO CONTRATADO E DO','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
contract_source_location('doc_ocs_159_2022',93,pages([13])).
contract_provenance('c159_2022_main_00093','doc_ocs_159_2022',paragraphs([93])).
contract_provenance_page('c159_2022_main_00093','doc_ocs_159_2022',pages([13])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00094','CLÁUSULA DÉCIMA PRIMEIRA– CONDUTA ÉTICA DO CONTRATADO E DO','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e a Política Corporativa Anticorrupção do Sistema BNDES, assegurando-se de que seus representantes, administradores e todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios neles constantes; e').
clause_of('c159_2022_main_00094','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',94,'CLÁUSULA DÉCIMA PRIMEIRA– CONDUTA ÉTICA DO CONTRATADO E DO','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e a Política Corporativa Anticorrupção do Sistema BNDES, assegurando-se de que seus representantes, administradores e todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios neles constantes; e').
contract_source_location('doc_ocs_159_2022',94,pages([13])).
contract_provenance('c159_2022_main_00094','doc_ocs_159_2022',paragraphs([94])).
contract_provenance_page('c159_2022_main_00094','doc_ocs_159_2022',pages([13])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00095','CLÁUSULA DÉCIMA PRIMEIRA– CONDUTA ÉTICA DO CONTRATADO E DO','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição.').
clause_of('c159_2022_main_00095','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',95,'CLÁUSULA DÉCIMA PRIMEIRA– CONDUTA ÉTICA DO CONTRATADO E DO','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição.').
contract_source_location('doc_ocs_159_2022',95,pages([13])).
contract_provenance('c159_2022_main_00095','doc_ocs_159_2022',paragraphs([95])).
contract_provenance_page('c159_2022_main_00095','doc_ocs_159_2022',pages([13])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00096','CLÁUSULA DÉCIMA PRIMEIRA– CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
clause_of('c159_2022_main_00096','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',96,'CLÁUSULA DÉCIMA PRIMEIRA– CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
contract_source_location('doc_ocs_159_2022',96,pages([13])).
contract_provenance('c159_2022_main_00096','doc_ocs_159_2022',paragraphs([96])).
contract_provenance_page('c159_2022_main_00096','doc_ocs_159_2022',pages([13])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00097','CLÁUSULA DÉCIMA PRIMEIRA– CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
clause_of('c159_2022_main_00097','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',97,'CLÁUSULA DÉCIMA PRIMEIRA– CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
contract_source_location('doc_ocs_159_2022',97,pages([13])).
contract_provenance('c159_2022_main_00097','doc_ocs_159_2022',paragraphs([97])).
contract_provenance_page('c159_2022_main_00097','doc_ocs_159_2022',pages([13])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00098','CLÁUSULA DÉCIMA PRIMEIRA– CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e da Política Corporativa Anticorrupção do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
clause_of('c159_2022_main_00098','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',98,'CLÁUSULA DÉCIMA PRIMEIRA– CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e da Política Corporativa Anticorrupção do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
contract_source_location('doc_ocs_159_2022',98,pages([13])).
contract_provenance('c159_2022_main_00098','doc_ocs_159_2022',paragraphs([98])).
contract_provenance_page('c159_2022_main_00098','doc_ocs_159_2022',pages([13])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00099','CLÁUSULA DÉCIMA PRIMEIRA– CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
clause_of('c159_2022_main_00099','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',99,'CLÁUSULA DÉCIMA PRIMEIRA– CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
contract_source_location('doc_ocs_159_2022',99,pages([14])).
contract_provenance('c159_2022_main_00099','doc_ocs_159_2022',paragraphs([99])).
contract_provenance_page('c159_2022_main_00099','doc_ocs_159_2022',pages([14])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00100','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
clause_of('c159_2022_main_00100','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',100,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
contract_source_location('doc_ocs_159_2022',100,pages([14])).
contract_provenance('c159_2022_main_00100','doc_ocs_159_2022',paragraphs([100])).
contract_provenance_page('c159_2022_main_00100','doc_ocs_159_2022',pages([14])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00101','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
clause_of('c159_2022_main_00101','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',101,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
contract_source_location('doc_ocs_159_2022',101,pages([14])).
contract_provenance('c159_2022_main_00101','doc_ocs_159_2022',paragraphs([101])).
contract_provenance_page('c159_2022_main_00101','doc_ocs_159_2022',pages([14])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00102','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
clause_of('c159_2022_main_00102','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',102,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
contract_source_location('doc_ocs_159_2022',102,pages([14])).
contract_provenance('c159_2022_main_00102','doc_ocs_159_2022',paragraphs([102])).
contract_provenance_page('c159_2022_main_00102','doc_ocs_159_2022',pages([14])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00103','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','III. sempre que tiver acesso às informações mencionadas no inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
clause_of('c159_2022_main_00103','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',103,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','III. sempre que tiver acesso às informações mencionadas no inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
contract_source_location('doc_ocs_159_2022',103,pages([14])).
contract_provenance('c159_2022_main_00103','doc_ocs_159_2022',paragraphs([103])).
contract_provenance_page('c159_2022_main_00103','doc_ocs_159_2022',pages([14])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00104','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
clause_of('c159_2022_main_00104','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',104,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
contract_source_location('doc_ocs_159_2022',104,pages([14])).
contract_provenance('c159_2022_main_00104','doc_ocs_159_2022',paragraphs([104])).
contract_provenance_page('c159_2022_main_00104','doc_ocs_159_2022',pages([14])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00105','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais').
clause_of('c159_2022_main_00105','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',105,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais').
contract_source_location('doc_ocs_159_2022',105,pages([14])).
contract_provenance('c159_2022_main_00105','doc_ocs_159_2022',paragraphs([105])).
contract_provenance_page('c159_2022_main_00105','doc_ocs_159_2022',pages([14])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00106','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
clause_of('c159_2022_main_00106','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',106,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
contract_source_location('doc_ocs_159_2022',106,pages([15])).
contract_provenance('c159_2022_main_00106','doc_ocs_159_2022',paragraphs([106])).
contract_provenance_page('c159_2022_main_00106','doc_ocs_159_2022',pages([15])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00107','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c159_2022_main_00107','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',107,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
contract_source_location('doc_ocs_159_2022',107,pages([15])).
contract_provenance('c159_2022_main_00107','doc_ocs_159_2022',paragraphs([107])).
contract_provenance_page('c159_2022_main_00107','doc_ocs_159_2022',pages([15])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00108','CLÁUSULA DÉCIMA TERCEIRA– ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas corretas de segurança sob o aspecto técnico, jurídico e administrativo, e observar que:').
clause_of('c159_2022_main_00108','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',108,'CLÁUSULA DÉCIMA TERCEIRA– ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas corretas de segurança sob o aspecto técnico, jurídico e administrativo, e observar que:').
contract_source_location('doc_ocs_159_2022',108,pages([15])).
contract_provenance('c159_2022_main_00108','doc_ocs_159_2022',paragraphs([108])).
contract_provenance_page('c159_2022_main_00108','doc_ocs_159_2022',pages([15])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00109','CLÁUSULA DÉCIMA TERCEIRA– ACESSO E PROTEÇÃO DE DADOS PESSOAIS','I. Eventual tratamento de dados em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
clause_of('c159_2022_main_00109','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',109,'CLÁUSULA DÉCIMA TERCEIRA– ACESSO E PROTEÇÃO DE DADOS PESSOAIS','I. Eventual tratamento de dados em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
contract_source_location('doc_ocs_159_2022',109,pages([15])).
contract_provenance('c159_2022_main_00109','doc_ocs_159_2022',paragraphs([109])).
contract_provenance_page('c159_2022_main_00109','doc_ocs_159_2022',pages([15])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00110','CLÁUSULA DÉCIMA TERCEIRA– ACESSO E PROTEÇÃO DE DADOS PESSOAIS','II. O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida;').
clause_of('c159_2022_main_00110','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',110,'CLÁUSULA DÉCIMA TERCEIRA– ACESSO E PROTEÇÃO DE DADOS PESSOAIS','II. O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida;').
contract_source_location('doc_ocs_159_2022',110,pages([15])).
contract_provenance('c159_2022_main_00110','doc_ocs_159_2022',paragraphs([110])).
contract_provenance_page('c159_2022_main_00110','doc_ocs_159_2022',pages([15])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00111','CLÁUSULA DÉCIMA TERCEIRA– ACESSO E PROTEÇÃO DE DADOS PESSOAIS','III. O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais;').
clause_of('c159_2022_main_00111','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',111,'CLÁUSULA DÉCIMA TERCEIRA– ACESSO E PROTEÇÃO DE DADOS PESSOAIS','III. O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais;').
contract_source_location('doc_ocs_159_2022',111,pages([15])).
contract_provenance('c159_2022_main_00111','doc_ocs_159_2022',paragraphs([111])).
contract_provenance_page('c159_2022_main_00111','doc_ocs_159_2022',pages([15])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00112','CLÁUSULA DÉCIMA TERCEIRA– ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IV. O CONTRATADO se responsabilizará como “Controlador de dados” no caso do tratamento de dados para o cumprimento de suas obrigações legais ou regulatórias, devendo obedecer aos parâmetros previstos na legislação;').
clause_of('c159_2022_main_00112','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',112,'CLÁUSULA DÉCIMA TERCEIRA– ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IV. O CONTRATADO se responsabilizará como “Controlador de dados” no caso do tratamento de dados para o cumprimento de suas obrigações legais ou regulatórias, devendo obedecer aos parâmetros previstos na legislação;').
contract_source_location('doc_ocs_159_2022',112,pages([15])).
contract_provenance('c159_2022_main_00112','doc_ocs_159_2022',paragraphs([112])).
contract_provenance_page('c159_2022_main_00112','doc_ocs_159_2022',pages([15])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00113','CLÁUSULA DÉCIMA TERCEIRA– ACESSO E PROTEÇÃO DE DADOS PESSOAIS','V. Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto;').
clause_of('c159_2022_main_00113','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',113,'CLÁUSULA DÉCIMA TERCEIRA– ACESSO E PROTEÇÃO DE DADOS PESSOAIS','V. Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto;').
contract_source_location('doc_ocs_159_2022',113,pages([15])).
contract_provenance('c159_2022_main_00113','doc_ocs_159_2022',paragraphs([113])).
contract_provenance_page('c159_2022_main_00113','doc_ocs_159_2022',pages([15])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00114','CLÁUSULA DÉCIMA TERCEIRA– ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VI. O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados,').
clause_of('c159_2022_main_00114','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',114,'CLÁUSULA DÉCIMA TERCEIRA– ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VI. O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados,').
contract_source_location('doc_ocs_159_2022',114,pages([15])).
contract_provenance('c159_2022_main_00114','doc_ocs_159_2022',paragraphs([114])).
contract_provenance_page('c159_2022_main_00114','doc_ocs_159_2022',pages([15])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00115','CLÁUSULA DÉCIMA TERCEIRA– ACESSO E PROTEÇÃO DE DADOS PESSOAIS','nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos;').
clause_of('c159_2022_main_00115','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',115,'CLÁUSULA DÉCIMA TERCEIRA– ACESSO E PROTEÇÃO DE DADOS PESSOAIS','nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos;').
contract_source_location('doc_ocs_159_2022',115,pages([16])).
contract_provenance('c159_2022_main_00115','doc_ocs_159_2022',paragraphs([115])).
contract_provenance_page('c159_2022_main_00115','doc_ocs_159_2022',pages([16])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00116','CLÁUSULA DÉCIMA TERCEIRA– ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VII. Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação.').
clause_of('c159_2022_main_00116','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',116,'CLÁUSULA DÉCIMA TERCEIRA– ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VII. Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação.').
contract_source_location('doc_ocs_159_2022',116,pages([16])).
contract_provenance('c159_2022_main_00116','doc_ocs_159_2022',paragraphs([116])).
contract_provenance_page('c159_2022_main_00116','doc_ocs_159_2022',pages([16])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00117','CLÁUSULA DÉCIMA TERCEIRA– ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VIII. O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na').
clause_of('c159_2022_main_00117','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',117,'CLÁUSULA DÉCIMA TERCEIRA– ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VIII. O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na').
contract_source_location('doc_ocs_159_2022',117,pages([16])).
contract_provenance('c159_2022_main_00117','doc_ocs_159_2022',paragraphs([117])).
contract_provenance_page('c159_2022_main_00117','doc_ocs_159_2022',pages([16])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00118','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados.').
clause_of('c159_2022_main_00118','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',118,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados.').
contract_source_location('doc_ocs_159_2022',118,pages([16])).
contract_provenance('c159_2022_main_00118','doc_ocs_159_2022',paragraphs([118])).
contract_provenance_page('c159_2022_main_00118','doc_ocs_159_2022',pages([16])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00119','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','IX. O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais;').
clause_of('c159_2022_main_00119','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',119,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','IX. O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais;').
contract_source_location('doc_ocs_159_2022',119,pages([16])).
contract_provenance('c159_2022_main_00119','doc_ocs_159_2022',paragraphs([119])).
contract_provenance_page('c159_2022_main_00119','doc_ocs_159_2022',pages([16])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00120','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','X. O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais.').
clause_of('c159_2022_main_00120','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',120,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','X. O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais.').
contract_source_location('doc_ocs_159_2022',120,pages([16])).
contract_provenance('c159_2022_main_00120','doc_ocs_159_2022',paragraphs([120])).
contract_provenance_page('c159_2022_main_00120','doc_ocs_159_2022',pages([16])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00121','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','XI. O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas.').
clause_of('c159_2022_main_00121','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',121,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','XI. O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas.').
contract_source_location('doc_ocs_159_2022',121,pages([16])).
contract_provenance('c159_2022_main_00121','doc_ocs_159_2022',paragraphs([121])).
contract_provenance_page('c159_2022_main_00121','doc_ocs_159_2022',pages([16])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00122','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','XII. O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais.').
clause_of('c159_2022_main_00122','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',122,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','XII. O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais.').
contract_source_location('doc_ocs_159_2022',122,pages([16])).
contract_provenance('c159_2022_main_00122','doc_ocs_159_2022',paragraphs([122])).
contract_provenance_page('c159_2022_main_00122','doc_ocs_159_2022',pages([16])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00123','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','XIII. Qualquer incidente que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada.').
clause_of('c159_2022_main_00123','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',123,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','XIII. Qualquer incidente que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada.').
contract_source_location('doc_ocs_159_2022',123,pages([16])).
contract_provenance('c159_2022_main_00123','doc_ocs_159_2022',paragraphs([123])).
contract_provenance_page('c159_2022_main_00123','doc_ocs_159_2022',pages([16])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00124','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','XIV. Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da').
clause_of('c159_2022_main_00124','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',124,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','XIV. Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da').
contract_source_location('doc_ocs_159_2022',124,pages([16])).
contract_provenance('c159_2022_main_00124','doc_ocs_159_2022',paragraphs([124])).
contract_provenance_page('c159_2022_main_00124','doc_ocs_159_2022',pages([16])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00125','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
clause_of('c159_2022_main_00125','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',125,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_159_2022',125,pages([17])).
contract_provenance('c159_2022_main_00125','doc_ocs_159_2022',paragraphs([125])).
contract_provenance_page('c159_2022_main_00125','doc_ocs_159_2022',pages([17])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00126','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
clause_of('c159_2022_main_00126','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',126,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
contract_source_location('doc_ocs_159_2022',126,pages([17])).
contract_provenance('c159_2022_main_00126','doc_ocs_159_2022',paragraphs([126])).
contract_provenance_page('c159_2022_main_00126','doc_ocs_159_2022',pages([17])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00127','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Segundo Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste contrato.').
clause_of('c159_2022_main_00127','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',127,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Segundo Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste contrato.').
contract_source_location('doc_ocs_159_2022',127,pages([17])).
contract_provenance('c159_2022_main_00127','doc_ocs_159_2022',paragraphs([127])).
contract_provenance_page('c159_2022_main_00127','doc_ocs_159_2022',pages([17])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00128','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Terceiro A transferência internacional de dados deve se dar em caráter excepcional e na estrita observância da legislação, especialmente, dos artigos 33 a 36 da Lei n° 13.709/2018 e nos normativos do Banco Central do Brasil relativos ao processamento e armazenamento de dados das instituições financeiras, e dependerá de autorização prévia do BNDES ao CONTRATADO.').
clause_of('c159_2022_main_00128','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',128,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Terceiro A transferência internacional de dados deve se dar em caráter excepcional e na estrita observância da legislação, especialmente, dos artigos 33 a 36 da Lei n° 13.709/2018 e nos normativos do Banco Central do Brasil relativos ao processamento e armazenamento de dados das instituições financeiras, e dependerá de autorização prévia do BNDES ao CONTRATADO.').
contract_source_location('doc_ocs_159_2022',128,pages([17])).
contract_provenance('c159_2022_main_00128','doc_ocs_159_2022',paragraphs([128])).
contract_provenance_page('c159_2022_main_00128','doc_ocs_159_2022',pages([17])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00129','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo').
clause_of('c159_2022_main_00129','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',129,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo').
contract_source_location('doc_ocs_159_2022',129,pages([17])).
contract_provenance('c159_2022_main_00129','doc_ocs_159_2022',paragraphs([129])).
contract_provenance_page('c159_2022_main_00129','doc_ocs_159_2022',pages([17])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00130','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
clause_of('c159_2022_main_00130','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',130,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_159_2022',130,pages([18])).
contract_provenance('c159_2022_main_00130','doc_ocs_159_2022',paragraphs([130])).
contract_provenance_page('c159_2022_main_00130','doc_ocs_159_2022',pages([18])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00131','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
clause_of('c159_2022_main_00131','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',131,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
contract_source_location('doc_ocs_159_2022',131,pages([18])).
contract_provenance('c159_2022_main_00131','doc_ocs_159_2022',paragraphs([131])).
contract_provenance_page('c159_2022_main_00131','doc_ocs_159_2022',pages([18])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00132','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei no 13.709/2018 (Lei Geral de Proteção de Dados-LGPD), bem como informar os titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
clause_of('c159_2022_main_00132','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',132,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei no 13.709/2018 (Lei Geral de Proteção de Dados-LGPD), bem como informar os titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
contract_source_location('doc_ocs_159_2022',132,pages([18])).
contract_provenance('c159_2022_main_00132','doc_ocs_159_2022',paragraphs([132])).
contract_provenance_page('c159_2022_main_00132','doc_ocs_159_2022',pages([18])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00133','CLÁUSULA DÉCIMA QUARTA– OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
clause_of('c159_2022_main_00133','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',133,'CLÁUSULA DÉCIMA QUARTA– OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
contract_source_location('doc_ocs_159_2022',133,pages([18])).
contract_provenance('c159_2022_main_00133','doc_ocs_159_2022',paragraphs([133])).
contract_provenance_page('c159_2022_main_00133','doc_ocs_159_2022',pages([18])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00134','CLÁUSULA DÉCIMA QUARTA– OBRIGAÇÕES DO BNDES','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
clause_of('c159_2022_main_00134','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',134,'CLÁUSULA DÉCIMA QUARTA– OBRIGAÇÕES DO BNDES','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
contract_source_location('doc_ocs_159_2022',134,pages([18])).
contract_provenance('c159_2022_main_00134','doc_ocs_159_2022',paragraphs([134])).
contract_provenance_page('c159_2022_main_00134','doc_ocs_159_2022',pages([18])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00135','CLÁUSULA DÉCIMA QUARTA– OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, Eduardo Carneiro da Cunha, que atualmente exerce a função de Coordenador de Serviços da ATI/DESET/GINF, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c159_2022_main_00135','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',135,'CLÁUSULA DÉCIMA QUARTA– OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, Eduardo Carneiro da Cunha, que atualmente exerce a função de Coordenador de Serviços da ATI/DESET/GINF, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
contract_source_location('doc_ocs_159_2022',135,pages([18])).
contract_provenance('c159_2022_main_00135','doc_ocs_159_2022',paragraphs([135])).
contract_provenance_page('c159_2022_main_00135','doc_ocs_159_2022',pages([18])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00136','CLÁUSULA DÉCIMA QUARTA– OBRIGAÇÕES DO BNDES','III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, Gedir Fabiano de Moraes Gonçalves, que atualmente exerce a função de Analista de Sistemas da ATI/DESET/GINF;').
clause_of('c159_2022_main_00136','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',136,'CLÁUSULA DÉCIMA QUARTA– OBRIGAÇÕES DO BNDES','III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, Gedir Fabiano de Moraes Gonçalves, que atualmente exerce a função de Analista de Sistemas da ATI/DESET/GINF;').
contract_source_location('doc_ocs_159_2022',136,pages([18])).
contract_provenance('c159_2022_main_00136','doc_ocs_159_2022',paragraphs([136])).
contract_provenance_page('c159_2022_main_00136','doc_ocs_159_2022',pages([18])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00137','CLÁUSULA DÉCIMA QUARTA– OBRIGAÇÕES DO BNDES','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
clause_of('c159_2022_main_00137','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',137,'CLÁUSULA DÉCIMA QUARTA– OBRIGAÇÕES DO BNDES','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
contract_source_location('doc_ocs_159_2022',137,pages([18])).
contract_provenance('c159_2022_main_00137','doc_ocs_159_2022',paragraphs([137])).
contract_provenance_page('c159_2022_main_00137','doc_ocs_159_2022',pages([18])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00138','CLÁUSULA DÉCIMA QUARTA– OBRIGAÇÕES DO BNDES','V. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, cópia do Código de Ética do Sistema BNDES, da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES, da Política Corporativa').
clause_of('c159_2022_main_00138','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',138,'CLÁUSULA DÉCIMA QUARTA– OBRIGAÇÕES DO BNDES','V. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, cópia do Código de Ética do Sistema BNDES, da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES, da Política Corporativa').
contract_source_location('doc_ocs_159_2022',138,pages([18])).
contract_provenance('c159_2022_main_00138','doc_ocs_159_2022',paragraphs([138])).
contract_provenance_page('c159_2022_main_00138','doc_ocs_159_2022',pages([18])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00139','CLÁUSULA DÉCIMA QUARTA– OBRIGAÇÕES DO BNDES','Anticorrupção do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
clause_of('c159_2022_main_00139','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',139,'CLÁUSULA DÉCIMA QUARTA– OBRIGAÇÕES DO BNDES','Anticorrupção do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
contract_source_location('doc_ocs_159_2022',139,pages([19])).
contract_provenance('c159_2022_main_00139','doc_ocs_159_2022',paragraphs([139])).
contract_provenance_page('c159_2022_main_00139','doc_ocs_159_2022',pages([19])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00140','CLÁUSULA DÉCIMA QUARTA– OBRIGAÇÕES DO BNDES','VI. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
clause_of('c159_2022_main_00140','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',140,'CLÁUSULA DÉCIMA QUARTA– OBRIGAÇÕES DO BNDES','VI. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
contract_source_location('doc_ocs_159_2022',140,pages([19])).
contract_provenance('c159_2022_main_00140','doc_ocs_159_2022',paragraphs([140])).
contract_provenance_page('c159_2022_main_00140','doc_ocs_159_2022',pages([19])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00141','CLÁUSULA DÉCIMA QUARTA– OBRIGAÇÕES DO BNDES','VII. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato.').
clause_of('c159_2022_main_00141','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',141,'CLÁUSULA DÉCIMA QUARTA– OBRIGAÇÕES DO BNDES','VII. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato.').
contract_source_location('doc_ocs_159_2022',141,pages([19])).
contract_provenance('c159_2022_main_00141','doc_ocs_159_2022',paragraphs([141])).
contract_provenance_page('c159_2022_main_00141','doc_ocs_159_2022',pages([19])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00142','CLÁUSULA DÉCIMA QUINTA– EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, trabalho infantil ou trabalho escravo, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
clause_of('c159_2022_main_00142','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',142,'CLÁUSULA DÉCIMA QUINTA– EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, trabalho infantil ou trabalho escravo, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
contract_source_location('doc_ocs_159_2022',142,pages([19])).
contract_provenance('c159_2022_main_00142','doc_ocs_159_2022',paragraphs([142])).
contract_provenance_page('c159_2022_main_00142','doc_ocs_159_2022',pages([19])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00143','CLÁUSULA DÉCIMA QUINTA– EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
clause_of('c159_2022_main_00143','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',143,'CLÁUSULA DÉCIMA QUINTA– EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
contract_source_location('doc_ocs_159_2022',143,pages([19])).
contract_provenance('c159_2022_main_00143','doc_ocs_159_2022',paragraphs([143])).
contract_provenance_page('c159_2022_main_00143','doc_ocs_159_2022',pages([19])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00144','CLÁUSULA DÉCIMA QUINTA– EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
clause_of('c159_2022_main_00144','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',144,'CLÁUSULA DÉCIMA QUINTA– EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
contract_source_location('doc_ocs_159_2022',144,pages([19])).
contract_provenance('c159_2022_main_00144','doc_ocs_159_2022',paragraphs([144])).
contract_provenance_page('c159_2022_main_00144','doc_ocs_159_2022',pages([19])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00145','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
clause_of('c159_2022_main_00145','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',145,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
contract_source_location('doc_ocs_159_2022',145,pages([20])).
contract_provenance('c159_2022_main_00145','doc_ocs_159_2022',paragraphs([145])).
contract_provenance_page('c159_2022_main_00145','doc_ocs_159_2022',pages([20])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00146','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
clause_of('c159_2022_main_00146','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',146,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
contract_source_location('doc_ocs_159_2022',146,pages([20])).
contract_provenance('c159_2022_main_00146','doc_ocs_159_2022',paragraphs([146])).
contract_provenance_page('c159_2022_main_00146','doc_ocs_159_2022',pages([20])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00147','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
clause_of('c159_2022_main_00147','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',147,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
contract_source_location('doc_ocs_159_2022',147,pages([20])).
contract_provenance('c159_2022_main_00147','doc_ocs_159_2022',paragraphs([147])).
contract_provenance_page('c159_2022_main_00147','doc_ocs_159_2022',pages([20])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00148','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
clause_of('c159_2022_main_00148','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',148,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
contract_source_location('doc_ocs_159_2022',148,pages([20])).
contract_provenance('c159_2022_main_00148','doc_ocs_159_2022',paragraphs([148])).
contract_provenance_page('c159_2022_main_00148','doc_ocs_159_2022',pages([20])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00149','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
clause_of('c159_2022_main_00149','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',149,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
contract_source_location('doc_ocs_159_2022',149,pages([20])).
contract_provenance('c159_2022_main_00149','doc_ocs_159_2022',paragraphs([149])).
contract_provenance_page('c159_2022_main_00149','doc_ocs_159_2022',pages([20])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00150','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
clause_of('c159_2022_main_00150','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',150,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
contract_source_location('doc_ocs_159_2022',150,pages([20])).
contract_provenance('c159_2022_main_00150','doc_ocs_159_2022',paragraphs([150])).
contract_provenance_page('c159_2022_main_00150','doc_ocs_159_2022',pages([20])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00151','CLÁUSULA DÉCIMA SÉTIMA– PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
clause_of('c159_2022_main_00151','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',151,'CLÁUSULA DÉCIMA SÉTIMA– PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
contract_source_location('doc_ocs_159_2022',151,pages([20])).
contract_provenance('c159_2022_main_00151','doc_ocs_159_2022',paragraphs([151])).
contract_provenance_page('c159_2022_main_00151','doc_ocs_159_2022',pages([20])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00152','CLÁUSULA DÉCIMA SÉTIMA– PENALIDADES','I. advertência;').
clause_of('c159_2022_main_00152','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',152,'CLÁUSULA DÉCIMA SÉTIMA– PENALIDADES','I. advertência;').
contract_source_location('doc_ocs_159_2022',152,pages([20])).
contract_provenance('c159_2022_main_00152','doc_ocs_159_2022',paragraphs([152])).
contract_provenance_page('c159_2022_main_00152','doc_ocs_159_2022',pages([20])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00153','CLÁUSULA DÉCIMA SÉTIMA– PENALIDADES','II. multa, de acordo com o Anexo I (Termo de Referência); e').
clause_of('c159_2022_main_00153','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',153,'CLÁUSULA DÉCIMA SÉTIMA– PENALIDADES','II. multa, de acordo com o Anexo I (Termo de Referência); e').
contract_source_location('doc_ocs_159_2022',153,pages([20])).
contract_provenance('c159_2022_main_00153','doc_ocs_159_2022',paragraphs([153])).
contract_provenance_page('c159_2022_main_00153','doc_ocs_159_2022',pages([20])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00154','CLÁUSULA DÉCIMA SÉTIMA– PENALIDADES','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
clause_of('c159_2022_main_00154','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',154,'CLÁUSULA DÉCIMA SÉTIMA– PENALIDADES','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
contract_source_location('doc_ocs_159_2022',154,pages([20])).
contract_provenance('c159_2022_main_00154','doc_ocs_159_2022',paragraphs([154])).
contract_provenance_page('c159_2022_main_00154','doc_ocs_159_2022',pages([20])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00155','CLÁUSULA DÉCIMA SÉTIMA– PENALIDADES','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c159_2022_main_00155','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',155,'CLÁUSULA DÉCIMA SÉTIMA– PENALIDADES','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_159_2022',155,pages([21])).
contract_provenance('c159_2022_main_00155','doc_ocs_159_2022',paragraphs([155])).
contract_provenance_page('c159_2022_main_00155','doc_ocs_159_2022',pages([21])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00156','CLÁUSULA DÉCIMA SÉTIMA– PENALIDADES','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c159_2022_main_00156','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',156,'CLÁUSULA DÉCIMA SÉTIMA– PENALIDADES','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_159_2022',156,pages([21])).
contract_provenance('c159_2022_main_00156','doc_ocs_159_2022',paragraphs([156])).
contract_provenance_page('c159_2022_main_00156','doc_ocs_159_2022',pages([21])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00157','CLÁUSULA DÉCIMA SÉTIMA– PENALIDADES','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
clause_of('c159_2022_main_00157','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',157,'CLÁUSULA DÉCIMA SÉTIMA– PENALIDADES','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
contract_source_location('doc_ocs_159_2022',157,pages([21])).
contract_provenance('c159_2022_main_00157','doc_ocs_159_2022',paragraphs([157])).
contract_provenance_page('c159_2022_main_00157','doc_ocs_159_2022',pages([21])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00158','CLÁUSULA DÉCIMA SÉTIMA– PENALIDADES','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
clause_of('c159_2022_main_00158','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',158,'CLÁUSULA DÉCIMA SÉTIMA– PENALIDADES','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
contract_source_location('doc_ocs_159_2022',158,pages([21])).
contract_provenance('c159_2022_main_00158','doc_ocs_159_2022',paragraphs([158])).
contract_provenance_page('c159_2022_main_00158','doc_ocs_159_2022',pages([21])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00159','CLÁUSULA DÉCIMA SÉTIMA– PENALIDADES','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
clause_of('c159_2022_main_00159','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',159,'CLÁUSULA DÉCIMA SÉTIMA– PENALIDADES','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
contract_source_location('doc_ocs_159_2022',159,pages([21])).
contract_provenance('c159_2022_main_00159','doc_ocs_159_2022',paragraphs([159])).
contract_provenance_page('c159_2022_main_00159','doc_ocs_159_2022',pages([21])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00160','CLÁUSULA DÉCIMA SÉTIMA– PENALIDADES','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar- se-ão os termos da Lei nº 12.846/2013.').
clause_of('c159_2022_main_00160','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',160,'CLÁUSULA DÉCIMA SÉTIMA– PENALIDADES','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar- se-ão os termos da Lei nº 12.846/2013.').
contract_source_location('doc_ocs_159_2022',160,pages([21])).
contract_provenance('c159_2022_main_00160','doc_ocs_159_2022',paragraphs([160])).
contract_provenance_page('c159_2022_main_00160','doc_ocs_159_2022',pages([21])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00161','CLÁUSULA DÉCIMA SÉTIMA– PENALIDADES','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
clause_of('c159_2022_main_00161','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',161,'CLÁUSULA DÉCIMA SÉTIMA– PENALIDADES','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
contract_source_location('doc_ocs_159_2022',161,pages([21])).
contract_provenance('c159_2022_main_00161','doc_ocs_159_2022',paragraphs([161])).
contract_provenance_page('c159_2022_main_00161','doc_ocs_159_2022',pages([21])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00162','CLÁUSULA DÉCIMA SÉTIMA– PENALIDADES','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
clause_of('c159_2022_main_00162','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',162,'CLÁUSULA DÉCIMA SÉTIMA– PENALIDADES','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
contract_source_location('doc_ocs_159_2022',162,pages([21])).
contract_provenance('c159_2022_main_00162','doc_ocs_159_2022',paragraphs([162])).
contract_provenance_page('c159_2022_main_00162','doc_ocs_159_2022',pages([21])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00163','CLÁUSULA DÉCIMA SÉTIMA– PENALIDADES','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude').
clause_of('c159_2022_main_00163','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',163,'CLÁUSULA DÉCIMA SÉTIMA– PENALIDADES','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude').
contract_source_location('doc_ocs_159_2022',163,pages([21])).
contract_provenance('c159_2022_main_00163','doc_ocs_159_2022',paragraphs([163])).
contract_provenance_page('c159_2022_main_00163','doc_ocs_159_2022',pages([21])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00164','CLÁUSULA DÉCIMA SÉTIMA– PENALIDADES','fiscal no recolhimento de quaisquer tributos;').
clause_of('c159_2022_main_00164','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',164,'CLÁUSULA DÉCIMA SÉTIMA– PENALIDADES','fiscal no recolhimento de quaisquer tributos;').
contract_source_location('doc_ocs_159_2022',164,pages([22])).
contract_provenance('c159_2022_main_00164','doc_ocs_159_2022',paragraphs([164])).
contract_provenance_page('c159_2022_main_00164','doc_ocs_159_2022',pages([22])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00165','CLÁUSULA DÉCIMA SÉTIMA– PENALIDADES','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
clause_of('c159_2022_main_00165','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',165,'CLÁUSULA DÉCIMA SÉTIMA– PENALIDADES','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
contract_source_location('doc_ocs_159_2022',165,pages([22])).
contract_provenance('c159_2022_main_00165','doc_ocs_159_2022',paragraphs([165])).
contract_provenance_page('c159_2022_main_00165','doc_ocs_159_2022',pages([22])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00166','CLÁUSULA DÉCIMA SÉTIMA– PENALIDADES','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
clause_of('c159_2022_main_00166','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',166,'CLÁUSULA DÉCIMA SÉTIMA– PENALIDADES','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
contract_source_location('doc_ocs_159_2022',166,pages([22])).
contract_provenance('c159_2022_main_00166','doc_ocs_159_2022',paragraphs([166])).
contract_provenance_page('c159_2022_main_00166','doc_ocs_159_2022',pages([22])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00167','CLÁUSULA DÉCIMA OITAVA– ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
clause_of('c159_2022_main_00167','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',167,'CLÁUSULA DÉCIMA OITAVA– ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
contract_source_location('doc_ocs_159_2022',167,pages([22])).
contract_provenance('c159_2022_main_00167','doc_ocs_159_2022',paragraphs([167])).
contract_provenance_page('c159_2022_main_00167','doc_ocs_159_2022',pages([22])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00168','CLÁUSULA DÉCIMA OITAVA– ALTERAÇÕES CONTRATUAIS','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
clause_of('c159_2022_main_00168','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',168,'CLÁUSULA DÉCIMA OITAVA– ALTERAÇÕES CONTRATUAIS','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
contract_source_location('doc_ocs_159_2022',168,pages([22])).
contract_provenance('c159_2022_main_00168','doc_ocs_159_2022',paragraphs([168])).
contract_provenance_page('c159_2022_main_00168','doc_ocs_159_2022',pages([22])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00169','CLÁUSULA DÉCIMA OITAVA– ALTERAÇÕES CONTRATUAIS','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
clause_of('c159_2022_main_00169','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',169,'CLÁUSULA DÉCIMA OITAVA– ALTERAÇÕES CONTRATUAIS','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
contract_source_location('doc_ocs_159_2022',169,pages([22])).
contract_provenance('c159_2022_main_00169','doc_ocs_159_2022',paragraphs([169])).
contract_provenance_page('c159_2022_main_00169','doc_ocs_159_2022',pages([22])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00170','CLÁUSULA DÉCIMA OITAVA– ALTERAÇÕES CONTRATUAIS','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
clause_of('c159_2022_main_00170','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',170,'CLÁUSULA DÉCIMA OITAVA– ALTERAÇÕES CONTRATUAIS','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
contract_source_location('doc_ocs_159_2022',170,pages([22])).
contract_provenance('c159_2022_main_00170','doc_ocs_159_2022',paragraphs([170])).
contract_provenance_page('c159_2022_main_00170','doc_ocs_159_2022',pages([22])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00171','CLÁUSULA DÉCIMA OITAVA– ALTERAÇÕES CONTRATUAIS','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
clause_of('c159_2022_main_00171','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',171,'CLÁUSULA DÉCIMA OITAVA– ALTERAÇÕES CONTRATUAIS','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
contract_source_location('doc_ocs_159_2022',171,pages([22])).
contract_provenance('c159_2022_main_00171','doc_ocs_159_2022',paragraphs([171])).
contract_provenance_page('c159_2022_main_00171','doc_ocs_159_2022',pages([22])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00172','CLÁUSULA DÉCIMA OITAVA– ALTERAÇÕES CONTRATUAIS','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
clause_of('c159_2022_main_00172','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',172,'CLÁUSULA DÉCIMA OITAVA– ALTERAÇÕES CONTRATUAIS','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
contract_source_location('doc_ocs_159_2022',172,pages([22])).
contract_provenance('c159_2022_main_00172','doc_ocs_159_2022',paragraphs([172])).
contract_provenance_page('c159_2022_main_00172','doc_ocs_159_2022',pages([22])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00173','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
clause_of('c159_2022_main_00173','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',173,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
contract_source_location('doc_ocs_159_2022',173,pages([23])).
contract_provenance('c159_2022_main_00173','doc_ocs_159_2022',paragraphs([173])).
contract_provenance_page('c159_2022_main_00173','doc_ocs_159_2022',pages([23])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00174','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','I. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
clause_of('c159_2022_main_00174','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',174,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','I. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
contract_source_location('doc_ocs_159_2022',174,pages([23])).
contract_provenance('c159_2022_main_00174','doc_ocs_159_2022',paragraphs([174])).
contract_provenance_page('c159_2022_main_00174','doc_ocs_159_2022',pages([23])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00175','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
clause_of('c159_2022_main_00175','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',175,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
contract_source_location('doc_ocs_159_2022',175,pages([23])).
contract_provenance('c159_2022_main_00175','doc_ocs_159_2022',paragraphs([175])).
contract_provenance_page('c159_2022_main_00175','doc_ocs_159_2022',pages([23])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00176','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','II. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
clause_of('c159_2022_main_00176','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',176,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','II. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
contract_source_location('doc_ocs_159_2022',176,pages([23])).
contract_provenance('c159_2022_main_00176','doc_ocs_159_2022',paragraphs([176])).
contract_provenance_page('c159_2022_main_00176','doc_ocs_159_2022',pages([23])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00177','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','III. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
clause_of('c159_2022_main_00177','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',177,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','III. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
contract_source_location('doc_ocs_159_2022',177,pages([23])).
contract_provenance('c159_2022_main_00177','doc_ocs_159_2022',paragraphs([177])).
contract_provenance_page('c159_2022_main_00177','doc_ocs_159_2022',pages([23])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00178','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','IV. quando for decretada a falência do CONTRATADO;').
clause_of('c159_2022_main_00178','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',178,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','IV. quando for decretada a falência do CONTRATADO;').
contract_source_location('doc_ocs_159_2022',178,pages([23])).
contract_provenance('c159_2022_main_00178','doc_ocs_159_2022',paragraphs([178])).
contract_provenance_page('c159_2022_main_00178','doc_ocs_159_2022',pages([23])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00179','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','V. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
clause_of('c159_2022_main_00179','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',179,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','V. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
contract_source_location('doc_ocs_159_2022',179,pages([23])).
contract_provenance('c159_2022_main_00179','doc_ocs_159_2022',paragraphs([179])).
contract_provenance_page('c159_2022_main_00179','doc_ocs_159_2022',pages([23])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00180','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VI. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
clause_of('c159_2022_main_00180','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',180,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VI. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
contract_source_location('doc_ocs_159_2022',180,pages([23])).
contract_provenance('c159_2022_main_00180','doc_ocs_159_2022',paragraphs([180])).
contract_provenance_page('c159_2022_main_00180','doc_ocs_159_2022',pages([23])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00181','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
clause_of('c159_2022_main_00181','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',181,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
contract_source_location('doc_ocs_159_2022',181,pages([23])).
contract_provenance('c159_2022_main_00181','doc_ocs_159_2022',paragraphs([181])).
contract_provenance_page('c159_2022_main_00181','doc_ocs_159_2022',pages([23])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00182','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VIII. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
clause_of('c159_2022_main_00182','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',182,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VIII. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
contract_source_location('doc_ocs_159_2022',182,pages([23])).
contract_provenance('c159_2022_main_00182','doc_ocs_159_2022',paragraphs([182])).
contract_provenance_page('c159_2022_main_00182','doc_ocs_159_2022',pages([23])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00183','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','IX. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
clause_of('c159_2022_main_00183','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',183,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','IX. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
contract_source_location('doc_ocs_159_2022',183,pages([23])).
contract_provenance('c159_2022_main_00183','doc_ocs_159_2022',paragraphs([183])).
contract_provenance_page('c159_2022_main_00183','doc_ocs_159_2022',pages([23])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00184','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','X. em razão da dissolução do CONTRATADO;').
clause_of('c159_2022_main_00184','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',184,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','X. em razão da dissolução do CONTRATADO;').
contract_source_location('doc_ocs_159_2022',184,pages([23])).
contract_provenance('c159_2022_main_00184','doc_ocs_159_2022',paragraphs([184])).
contract_provenance_page('c159_2022_main_00184','doc_ocs_159_2022',pages([23])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00185','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','XI. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
clause_of('c159_2022_main_00185','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',185,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','XI. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
contract_source_location('doc_ocs_159_2022',185,pages([23])).
contract_provenance('c159_2022_main_00185','doc_ocs_159_2022',paragraphs([185])).
contract_provenance_page('c159_2022_main_00185','doc_ocs_159_2022',pages([23])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00186','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
clause_of('c159_2022_main_00186','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',186,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
contract_source_location('doc_ocs_159_2022',186,pages([23])).
contract_provenance('c159_2022_main_00186','doc_ocs_159_2022',paragraphs([186])).
contract_provenance_page('c159_2022_main_00186','doc_ocs_159_2022',pages([23])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00187','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
clause_of('c159_2022_main_00187','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',187,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
contract_source_location('doc_ocs_159_2022',187,pages([24])).
contract_provenance('c159_2022_main_00187','doc_ocs_159_2022',paragraphs([187])).
contract_provenance_page('c159_2022_main_00187','doc_ocs_159_2022',pages([24])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00188','CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
clause_of('c159_2022_main_00188','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',188,'CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
contract_source_location('doc_ocs_159_2022',188,pages([24])).
contract_provenance('c159_2022_main_00188','doc_ocs_159_2022',paragraphs([188])).
contract_provenance_page('c159_2022_main_00188','doc_ocs_159_2022',pages([24])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00189','CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais').
clause_of('c159_2022_main_00189','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',189,'CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais').
contract_source_location('doc_ocs_159_2022',189,pages([24])).
contract_provenance('c159_2022_main_00189','doc_ocs_159_2022',paragraphs([189])).
contract_provenance_page('c159_2022_main_00189','doc_ocs_159_2022',pages([24])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00190','CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
clause_of('c159_2022_main_00190','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',190,'CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
contract_source_location('doc_ocs_159_2022',190,pages([24])).
contract_provenance('c159_2022_main_00190','doc_ocs_159_2022',paragraphs([190])).
contract_provenance_page('c159_2022_main_00190','doc_ocs_159_2022',pages([24])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00191','CLÁUSULA VIGÉSIMA PRIMEIRA– FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
clause_of('c159_2022_main_00191','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',191,'CLÁUSULA VIGÉSIMA PRIMEIRA– FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
contract_source_location('doc_ocs_159_2022',191,pages([24])).
contract_provenance('c159_2022_main_00191','doc_ocs_159_2022',paragraphs([191])).
contract_provenance_page('c159_2022_main_00191','doc_ocs_159_2022',pages([24])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00192','CLÁUSULA VIGÉSIMA PRIMEIRA– FORO','As folhas deste contrato foram conferidas por Necesio Antonio Krapp Tavares, advogado do BNDES, por autorização do representante legal que o assina.').
clause_of('c159_2022_main_00192','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',192,'CLÁUSULA VIGÉSIMA PRIMEIRA– FORO','As folhas deste contrato foram conferidas por Necesio Antonio Krapp Tavares, advogado do BNDES, por autorização do representante legal que o assina.').
contract_source_location('doc_ocs_159_2022',192,pages([24])).
contract_provenance('c159_2022_main_00192','doc_ocs_159_2022',paragraphs([192])).
contract_provenance_page('c159_2022_main_00192','doc_ocs_159_2022',pages([24])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00193','CLÁUSULA VIGÉSIMA PRIMEIRA– FORO','As partes consideram, para todos os efeitos, a data da última assinatura digital como a da formalização jurídica deste instrumento.').
clause_of('c159_2022_main_00193','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',193,'CLÁUSULA VIGÉSIMA PRIMEIRA– FORO','As partes consideram, para todos os efeitos, a data da última assinatura digital como a da formalização jurídica deste instrumento.').
contract_source_location('doc_ocs_159_2022',193,pages([24])).
contract_provenance('c159_2022_main_00193','doc_ocs_159_2022',paragraphs([193])).
contract_provenance_page('c159_2022_main_00193','doc_ocs_159_2022',pages([24])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00194','CLÁUSULA VIGÉSIMA PRIMEIRA– FORO','E, por estarem assim justos e contratados, firmam o presente Instrumento, juntamente com as testemunhas abaixo').
clause_of('c159_2022_main_00194','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',194,'CLÁUSULA VIGÉSIMA PRIMEIRA– FORO','E, por estarem assim justos e contratados, firmam o presente Instrumento, juntamente com as testemunhas abaixo').
contract_source_location('doc_ocs_159_2022',194,pages([25])).
contract_provenance('c159_2022_main_00194','doc_ocs_159_2022',paragraphs([194])).
contract_provenance_page('c159_2022_main_00194','doc_ocs_159_2022',pages([25])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00195','CLÁUSULA VIGÉSIMA PRIMEIRA– FORO','Assinado de forma digital FERNANDO PASSERI por FERNANDO PASSERI DIOGO MORENO Assinado de forma LAVRADO:00486757 LAVRADO:00486757765 PEREIRA digital por DIOGO MORENO PEREIRA Dados: 2022.07.11 18:36:27 765 -03''00'' GOMES:0927844 GOMES:09278449741 Dados: 2022.07.08 9741 16:11:54 -03''00'' _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
clause_of('c159_2022_main_00195','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',195,'CLÁUSULA VIGÉSIMA PRIMEIRA– FORO','Assinado de forma digital FERNANDO PASSERI por FERNANDO PASSERI DIOGO MORENO Assinado de forma LAVRADO:00486757 LAVRADO:00486757765 PEREIRA digital por DIOGO MORENO PEREIRA Dados: 2022.07.11 18:36:27 765 -03''00'' GOMES:0927844 GOMES:09278449741 Dados: 2022.07.08 9741 16:11:54 -03''00'' _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
contract_source_location('doc_ocs_159_2022',195,pages([25])).
contract_provenance('c159_2022_main_00195','doc_ocs_159_2022',paragraphs([195])).
contract_provenance_page('c159_2022_main_00195','doc_ocs_159_2022',pages([25])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00196','CLÁUSULA VIGÉSIMA PRIMEIRA– FORO','ANDREA Assinado de forma digital por ANDREA FERREIRA FERREIRA FOSSATI:96082 FOSSATI:96082305000 Dados: 2022.07.07 305000 18:18:48 -03''00'' _____________________________________________________________________ HARDLINK INFORMÁTICA E SISTEMAS LTDA.').
clause_of('c159_2022_main_00196','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',196,'CLÁUSULA VIGÉSIMA PRIMEIRA– FORO','ANDREA Assinado de forma digital por ANDREA FERREIRA FERREIRA FOSSATI:96082 FOSSATI:96082305000 Dados: 2022.07.07 305000 18:18:48 -03''00'' _____________________________________________________________________ HARDLINK INFORMÁTICA E SISTEMAS LTDA.').
contract_source_location('doc_ocs_159_2022',196,pages([25])).
contract_provenance('c159_2022_main_00196','doc_ocs_159_2022',paragraphs([196])).
contract_provenance_page('c159_2022_main_00196','doc_ocs_159_2022',pages([25])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00197','CLÁUSULA VIGÉSIMA PRIMEIRA– FORO','Testemunhas:').
clause_of('c159_2022_main_00197','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',197,'CLÁUSULA VIGÉSIMA PRIMEIRA– FORO','Testemunhas:').
contract_source_location('doc_ocs_159_2022',197,pages([25])).
contract_provenance('c159_2022_main_00197','doc_ocs_159_2022',paragraphs([197])).
contract_provenance_page('c159_2022_main_00197','doc_ocs_159_2022',pages([25])).
contract_clause('contrato_ocs_159_2022','c159_2022_main_00198','CLÁUSULA VIGÉSIMA PRIMEIRA– FORO','MARIO Assinado de forma digital por MARIO MOKICHI MOKICHI Assinado digitalmente por 2022.07.05 HASHIBA:10471 HASHIBA:10471533866 Dados: 2022.07.07 Bruno Calvão de Abreu 12:52:29 -03''00'' 533866 18:27:43 -03''00'' _________________________________ _________________________________').
clause_of('c159_2022_main_00198','contrato_ocs_159_2022').
contract_source_unit('doc_ocs_159_2022',198,'CLÁUSULA VIGÉSIMA PRIMEIRA– FORO','MARIO Assinado de forma digital por MARIO MOKICHI MOKICHI Assinado digitalmente por 2022.07.05 HASHIBA:10471 HASHIBA:10471533866 Dados: 2022.07.07 Bruno Calvão de Abreu 12:52:29 -03''00'' 533866 18:27:43 -03''00'' _________________________________ _________________________________').
contract_source_location('doc_ocs_159_2022',198,pages([25])).
contract_provenance('c159_2022_main_00198','doc_ocs_159_2022',paragraphs([198])).
contract_provenance_page('c159_2022_main_00198','doc_ocs_159_2022',pages([25])).
contract_clause('contrato_ocs_159_2022','c159_2022_et_00001','Preambulo','ANEXO I – TERMO DE REFERÊNCIA').
clause_of('c159_2022_et_00001','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',1,'ANEXO I – TERMO DE REFERÊNCIA').
et_source_item('et_ocs_159_2022',1,'pagina_26').
et_source_location('et_ocs_159_2022',1,pages([26])).
et_specification('et_ocs_159_2022',1,'storage_hardware_support','documented_item','ANEXO I – TERMO DE REFERÊNCIA').
et_provenance('c159_2022_et_00001','et_ocs_159_2022',paragraphs([1])).
et_provenance_page('c159_2022_et_00001','et_ocs_159_2022',pages([26])).
et_clause_scope('c159_2022_et_00001','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00002','ET 1','1. OBJETO').
clause_of('c159_2022_et_00002','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',2,'1. OBJETO').
et_source_item('et_ocs_159_2022',2,'1').
et_source_location('et_ocs_159_2022',2,pages([26])).
et_specification('et_ocs_159_2022',2,'storage_hardware_support','documented_item','1. OBJETO').
et_provenance('c159_2022_et_00002','et_ocs_159_2022',paragraphs([2])).
et_provenance_page('c159_2022_et_00002','et_ocs_159_2022',pages([26])).
et_clause_scope('c159_2022_et_00002','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00003','ET 1.1','1.1. Contratação de serviço de suporte técnico para 3 (três) equipamentos de Armazenamento de Dados (Direct-Attached Storages), IBM modelo Storwize v3700, pelo prazo de 24 meses, de acordo com as especificações constantes deste documento.').
clause_of('c159_2022_et_00003','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',3,'1.1. Contratação de serviço de suporte técnico para 3 (três) equipamentos de Armazenamento de Dados (Direct-Attached Storages), IBM modelo Storwize v3700, pelo prazo de 24 meses, de acordo com as especificações constantes deste documento.').
et_source_item('et_ocs_159_2022',3,'1.1').
et_source_location('et_ocs_159_2022',3,pages([26])).
et_specification('et_ocs_159_2022',3,'storage_hardware_support','documented_item','1.1. Contratação de serviço de suporte técnico para 3 (três) equipamentos de Armazenamento de Dados (Direct-Attached Storages), IBM modelo Storwize v3700, pelo prazo de 24 meses, de acordo com as especificações constantes deste documento.').
et_provenance('c159_2022_et_00003','et_ocs_159_2022',paragraphs([3])).
et_provenance_page('c159_2022_et_00003','et_ocs_159_2022',pages([26])).
et_clause_scope('c159_2022_et_00003','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00004','ET 1.1.1','1.1.1. Storwize V3700 MTM: 6099024C S/N: 78D0028, S/N: 78C9895 e S/N: 78B0318.').
clause_of('c159_2022_et_00004','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',4,'1.1.1. Storwize V3700 MTM: 6099024C S/N: 78D0028, S/N: 78C9895 e S/N: 78B0318.').
et_source_item('et_ocs_159_2022',4,'1.1.1').
et_source_location('et_ocs_159_2022',4,pages([26])).
et_specification('et_ocs_159_2022',4,'storage_hardware_support','documented_item','1.1.1. Storwize V3700 MTM: 6099024C S/N: 78D0028, S/N: 78C9895 e S/N: 78B0318.').
et_provenance('c159_2022_et_00004','et_ocs_159_2022',paragraphs([4])).
et_provenance_page('c159_2022_et_00004','et_ocs_159_2022',pages([26])).
et_clause_scope('c159_2022_et_00004','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00005','ET 1.2','1.2. O serviço de suporte técnico deverá ser prestado nos 3 (três) escritórios Regionais do BNDES, onde os equipamentos encontram-se instalados, e englobará questões de hardware. Não é obrigatória a contratação do serviço de suporte técnico do fabricante do equipamento.').
clause_of('c159_2022_et_00005','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',5,'1.2. O serviço de suporte técnico deverá ser prestado nos 3 (três) escritórios Regionais do BNDES, onde os equipamentos encontram-se instalados, e englobará questões de hardware. Não é obrigatória a contratação do serviço de suporte técnico do fabricante do equipamento.').
et_source_item('et_ocs_159_2022',5,'1.2').
et_source_location('et_ocs_159_2022',5,pages([26])).
et_specification('et_ocs_159_2022',5,'storage_hardware_support','documented_item','1.2. O serviço de suporte técnico deverá ser prestado nos 3 (três) escritórios Regionais do BNDES, onde os equipamentos encontram-se instalados, e englobará questões de hardware. Não é obrigatória a contratação do serviço de suporte técnico do fabricante do equipamento.').
et_provenance('c159_2022_et_00005','et_ocs_159_2022',paragraphs([5])).
et_provenance_page('c159_2022_et_00005','et_ocs_159_2022',pages([26])).
et_clause_scope('c159_2022_et_00005','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00006','ET 1.3','1.3. Detalhes de configurações dos equipamentos podem ser obtidos nesse documento, por meio de consulta ao site do fabricante utilizando a tag ou modelo do equipamento e através de agendamento de vistoria.').
clause_of('c159_2022_et_00006','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',6,'1.3. Detalhes de configurações dos equipamentos podem ser obtidos nesse documento, por meio de consulta ao site do fabricante utilizando a tag ou modelo do equipamento e através de agendamento de vistoria.').
et_source_item('et_ocs_159_2022',6,'1.3').
et_source_location('et_ocs_159_2022',6,pages([26])).
et_specification('et_ocs_159_2022',6,'storage_hardware_support','documented_item','1.3. Detalhes de configurações dos equipamentos podem ser obtidos nesse documento, por meio de consulta ao site do fabricante utilizando a tag ou modelo do equipamento e através de agendamento de vistoria.').
et_provenance('c159_2022_et_00006','et_ocs_159_2022',paragraphs([6])).
et_provenance_page('c159_2022_et_00006','et_ocs_159_2022',pages([26])).
et_clause_scope('c159_2022_et_00006','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00007','ET 2','2. UNIDADES FUNCIONAIS DO BNDES').
clause_of('c159_2022_et_00007','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',7,'2. UNIDADES FUNCIONAIS DO BNDES').
et_source_item('et_ocs_159_2022',7,'2').
et_source_location('et_ocs_159_2022',7,pages([26])).
et_specification('et_ocs_159_2022',7,'storage_hardware_support','documented_item','2. UNIDADES FUNCIONAIS DO BNDES').
et_provenance('c159_2022_et_00007','et_ocs_159_2022',paragraphs([7])).
et_provenance_page('c159_2022_et_00007','et_ocs_159_2022',pages([26])).
et_clause_scope('c159_2022_et_00007','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00008','ET 2.1','2.1. Os escritórios regionais do BNDES listados na tabela abaixo serão denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto). Unidades Funcionais A. São Paulo DESUL – Departamento Regional Sul Av. Presidente Juscelino Kubitsheck 510, 5º andar Vila Nova Conceição, - CEP: 04543-906 – São Paulo – SP B. Brasília DEREG – Departamento de Relações com o Governo Centro Empresarial Parque Cidade, Torre C, 12° andar Setor Comercial Sul - SCS B, Quadra 09, Lote C - CEP: 70308-200 – Brasília – DF C. Recife DENOR – Departamento Regional Nordeste Rua Padre Carapuceiro 858, Boa Viagem Centro Empresarial Queiroz Galvão, Torre Cícero Dias, 18º e 19º andar CEP: 51020-280 – Recife – PE').
clause_of('c159_2022_et_00008','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',8,'2.1. Os escritórios regionais do BNDES listados na tabela abaixo serão denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto). Unidades Funcionais A. São Paulo DESUL – Departamento Regional Sul Av. Presidente Juscelino Kubitsheck 510, 5º andar Vila Nova Conceição, - CEP: 04543-906 – São Paulo – SP B. Brasília DEREG – Departamento de Relações com o Governo Centro Empresarial Parque Cidade, Torre C, 12° andar Setor Comercial Sul - SCS B, Quadra 09, Lote C - CEP: 70308-200 – Brasília – DF C. Recife DENOR – Departamento Regional Nordeste Rua Padre Carapuceiro 858, Boa Viagem Centro Empresarial Queiroz Galvão, Torre Cícero Dias, 18º e 19º andar CEP: 51020-280 – Recife – PE').
et_source_item('et_ocs_159_2022',8,'2.1').
et_source_location('et_ocs_159_2022',8,pages([26])).
et_specification('et_ocs_159_2022',8,'storage_hardware_support','documented_item','2.1. Os escritórios regionais do BNDES listados na tabela abaixo serão denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto). Unidades Funcionais A. São Paulo DESUL – Departamento Regional Sul Av. Presidente Juscelino Kubitsheck 510, 5º andar Vila Nova Conceição, - CEP: 04543-906 – São Paulo – SP B. Brasília DEREG – Departamento de Relações com o Governo Centro Empresarial Parque Cidade, Torre C, 12° andar Setor Comercial Sul - SCS B, Quadra 09, Lote C - CEP: 70308-200 – Brasília – DF C. Recife DENOR – Departamento Regional Nordeste Rua Padre Carapuceiro 858, Boa Viagem Centro Empresarial Queiroz Galvão, Torre Cícero Dias, 18º e 19º andar CEP: 51020-280 – Recife – PE').
et_provenance('c159_2022_et_00008','et_ocs_159_2022',paragraphs([8])).
et_provenance_page('c159_2022_et_00008','et_ocs_159_2022',pages([26])).
et_clause_scope('c159_2022_et_00008','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00009','ET 2.2','2.2. Durante a vigência do CONTRATO o BNDES poderá trocar de endereço de suas unidades funcionais, dentro da mesma cidade, e/ou mover os componentes da solução entre as suas unidades sem prejuízo ao Serviço de Suporte Técnico prestado pela CONTRATADA.').
clause_of('c159_2022_et_00009','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',9,'2.2. Durante a vigência do CONTRATO o BNDES poderá trocar de endereço de suas unidades funcionais, dentro da mesma cidade, e/ou mover os componentes da solução entre as suas unidades sem prejuízo ao Serviço de Suporte Técnico prestado pela CONTRATADA.').
et_source_item('et_ocs_159_2022',9,'2.2').
et_source_location('et_ocs_159_2022',9,pages([26])).
et_specification('et_ocs_159_2022',9,'storage_hardware_support','documented_item','2.2. Durante a vigência do CONTRATO o BNDES poderá trocar de endereço de suas unidades funcionais, dentro da mesma cidade, e/ou mover os componentes da solução entre as suas unidades sem prejuízo ao Serviço de Suporte Técnico prestado pela CONTRATADA.').
et_provenance('c159_2022_et_00009','et_ocs_159_2022',paragraphs([9])).
et_provenance_page('c159_2022_et_00009','et_ocs_159_2022',pages([26])).
et_clause_scope('c159_2022_et_00009','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00010','ET 3','3. CONDIÇÕES GERAIS').
clause_of('c159_2022_et_00010','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',10,'3. CONDIÇÕES GERAIS').
et_source_item('et_ocs_159_2022',10,'3').
et_source_location('et_ocs_159_2022',10,pages([27])).
et_specification('et_ocs_159_2022',10,'storage_hardware_support','documented_item','3. CONDIÇÕES GERAIS').
et_provenance('c159_2022_et_00010','et_ocs_159_2022',paragraphs([10])).
et_provenance_page('c159_2022_et_00010','et_ocs_159_2022',pages([27])).
et_clause_scope('c159_2022_et_00010','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00011','ET 3.1','3.1. Todos os equipamentos e/ou componentes substituídos poderão ser novos ou recondicionados.').
clause_of('c159_2022_et_00011','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',11,'3.1. Todos os equipamentos e/ou componentes substituídos poderão ser novos ou recondicionados.').
et_source_item('et_ocs_159_2022',11,'3.1').
et_source_location('et_ocs_159_2022',11,pages([27])).
et_specification('et_ocs_159_2022',11,'storage_hardware_support','documented_item','3.1. Todos os equipamentos e/ou componentes substituídos poderão ser novos ou recondicionados.').
et_provenance('c159_2022_et_00011','et_ocs_159_2022',paragraphs([11])).
et_provenance_page('c159_2022_et_00011','et_ocs_159_2022',pages([27])).
et_clause_scope('c159_2022_et_00011','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00012','ET 3.2','3.2. As características técnicas descritas para todos os equipamentos, dispositivos, materiais e serviços solicitados neste documento são as características mínimas que devem ser atendidas pelas LICITANTES. Assim sendo, podem ser oferecidos quaisquer outros de desempenho equivalentes ou superiores, desde que compatíveis com os requisitos destas especificações e com o correto funcionamento dos equipamentos ora em uso.').
clause_of('c159_2022_et_00012','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',12,'3.2. As características técnicas descritas para todos os equipamentos, dispositivos, materiais e serviços solicitados neste documento são as características mínimas que devem ser atendidas pelas LICITANTES. Assim sendo, podem ser oferecidos quaisquer outros de desempenho equivalentes ou superiores, desde que compatíveis com os requisitos destas especificações e com o correto funcionamento dos equipamentos ora em uso.').
et_source_item('et_ocs_159_2022',12,'3.2').
et_source_location('et_ocs_159_2022',12,pages([27])).
et_specification('et_ocs_159_2022',12,'storage_hardware_support','documented_item','3.2. As características técnicas descritas para todos os equipamentos, dispositivos, materiais e serviços solicitados neste documento são as características mínimas que devem ser atendidas pelas LICITANTES. Assim sendo, podem ser oferecidos quaisquer outros de desempenho equivalentes ou superiores, desde que compatíveis com os requisitos destas especificações e com o correto funcionamento dos equipamentos ora em uso.').
et_provenance('c159_2022_et_00012','et_ocs_159_2022',paragraphs([12])).
et_provenance_page('c159_2022_et_00012','et_ocs_159_2022',pages([27])).
et_clause_scope('c159_2022_et_00012','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00013','ET 3.2.1','3.2.1. Na eventualidade da inexistência no mercado de peças iguais as dos equipamentos, a CONTRATADA, com a anuência do BNDES, deverá efetuar a troca por uma peça similar disponível no mercado, garantindo a capacidade e desempenho verificados com as peças originais. Por exemplo, não se limitando a esse, na eventualidade de não existir pente de memória igual ao dispositivo em uso, para o correto funcionamento do equipamento, a CONTRATADA deverá trocar todos os pentes de memória de um DAS para garantir o seu correto funcionamento, garantindo minimamente a quantidade e velocidade da memória original do equipamento.').
clause_of('c159_2022_et_00013','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',13,'3.2.1. Na eventualidade da inexistência no mercado de peças iguais as dos equipamentos, a CONTRATADA, com a anuência do BNDES, deverá efetuar a troca por uma peça similar disponível no mercado, garantindo a capacidade e desempenho verificados com as peças originais. Por exemplo, não se limitando a esse, na eventualidade de não existir pente de memória igual ao dispositivo em uso, para o correto funcionamento do equipamento, a CONTRATADA deverá trocar todos os pentes de memória de um DAS para garantir o seu correto funcionamento, garantindo minimamente a quantidade e velocidade da memória original do equipamento.').
et_source_item('et_ocs_159_2022',13,'3.2.1').
et_source_location('et_ocs_159_2022',13,pages([27])).
et_specification('et_ocs_159_2022',13,'storage_hardware_support','documented_item','3.2.1. Na eventualidade da inexistência no mercado de peças iguais as dos equipamentos, a CONTRATADA, com a anuência do BNDES, deverá efetuar a troca por uma peça similar disponível no mercado, garantindo a capacidade e desempenho verificados com as peças originais. Por exemplo, não se limitando a esse, na eventualidade de não existir pente de memória igual ao dispositivo em uso, para o correto funcionamento do equipamento, a CONTRATADA deverá trocar todos os pentes de memória de um DAS para garantir o seu correto funcionamento, garantindo minimamente a quantidade e velocidade da memória original do equipamento.').
et_provenance('c159_2022_et_00013','et_ocs_159_2022',paragraphs([13])).
et_provenance_page('c159_2022_et_00013','et_ocs_159_2022',pages([27])).
et_clause_scope('c159_2022_et_00013','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00014','ET 3.2.2','3.2.2. Não serão permitidas a combinação de peças diferentes para um mesmo recurso, como memória, processador, placa de rede, HBA, disco, fonte no mesmo equipamento.').
clause_of('c159_2022_et_00014','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',14,'3.2.2. Não serão permitidas a combinação de peças diferentes para um mesmo recurso, como memória, processador, placa de rede, HBA, disco, fonte no mesmo equipamento.').
et_source_item('et_ocs_159_2022',14,'3.2.2').
et_source_location('et_ocs_159_2022',14,pages([27])).
et_specification('et_ocs_159_2022',14,'storage_hardware_support','documented_item','3.2.2. Não serão permitidas a combinação de peças diferentes para um mesmo recurso, como memória, processador, placa de rede, HBA, disco, fonte no mesmo equipamento.').
et_provenance('c159_2022_et_00014','et_ocs_159_2022',paragraphs([14])).
et_provenance_page('c159_2022_et_00014','et_ocs_159_2022',pages([27])).
et_clause_scope('c159_2022_et_00014','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00015','ET 3.3','3.3. A coleta de discos removidos das soluções de armazenamento para localidades externas às dependências do BNDES somente poderá ser realizada mediante procedimento prévio de eliminação definitiva dos dados armazenados por parte do BNDES.').
clause_of('c159_2022_et_00015','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',15,'3.3. A coleta de discos removidos das soluções de armazenamento para localidades externas às dependências do BNDES somente poderá ser realizada mediante procedimento prévio de eliminação definitiva dos dados armazenados por parte do BNDES.').
et_source_item('et_ocs_159_2022',15,'3.3').
et_source_location('et_ocs_159_2022',15,pages([27])).
et_specification('et_ocs_159_2022',15,'storage_hardware_support','documented_item','3.3. A coleta de discos removidos das soluções de armazenamento para localidades externas às dependências do BNDES somente poderá ser realizada mediante procedimento prévio de eliminação definitiva dos dados armazenados por parte do BNDES.').
et_provenance('c159_2022_et_00015','et_ocs_159_2022',paragraphs([15])).
et_provenance_page('c159_2022_et_00015','et_ocs_159_2022',pages([27])).
et_clause_scope('c159_2022_et_00015','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00016','ET 3.3.1','3.3.1. Caso não seja possível remover os dados que estejam no disco, o mesmo será destruído pelo BNDES e não poderá ser levado pela CONTRATADA.').
clause_of('c159_2022_et_00016','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',16,'3.3.1. Caso não seja possível remover os dados que estejam no disco, o mesmo será destruído pelo BNDES e não poderá ser levado pela CONTRATADA.').
et_source_item('et_ocs_159_2022',16,'3.3.1').
et_source_location('et_ocs_159_2022',16,pages([27])).
et_specification('et_ocs_159_2022',16,'storage_hardware_support','documented_item','3.3.1. Caso não seja possível remover os dados que estejam no disco, o mesmo será destruído pelo BNDES e não poderá ser levado pela CONTRATADA.').
et_provenance('c159_2022_et_00016','et_ocs_159_2022',paragraphs([16])).
et_provenance_page('c159_2022_et_00016','et_ocs_159_2022',pages([27])).
et_clause_scope('c159_2022_et_00016','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00017','ET 3.4','3.4. A equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar consultas ao site do fabricante na Internet, com o objetivo de esclarecer dúvidas quanto ao atendimento dos requisitos técnicos mínimos exigidos.').
clause_of('c159_2022_et_00017','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',17,'3.4. A equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar consultas ao site do fabricante na Internet, com o objetivo de esclarecer dúvidas quanto ao atendimento dos requisitos técnicos mínimos exigidos.').
et_source_item('et_ocs_159_2022',17,'3.4').
et_source_location('et_ocs_159_2022',17,pages([27])).
et_specification('et_ocs_159_2022',17,'storage_hardware_support','documented_item','3.4. A equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar consultas ao site do fabricante na Internet, com o objetivo de esclarecer dúvidas quanto ao atendimento dos requisitos técnicos mínimos exigidos.').
et_provenance('c159_2022_et_00017','et_ocs_159_2022',paragraphs([17])).
et_provenance_page('c159_2022_et_00017','et_ocs_159_2022',pages([27])).
et_clause_scope('c159_2022_et_00017','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00018','ET 4','4. VISTORIA').
clause_of('c159_2022_et_00018','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',18,'4. VISTORIA').
et_source_item('et_ocs_159_2022',18,'4').
et_source_location('et_ocs_159_2022',18,pages([27])).
et_specification('et_ocs_159_2022',18,'storage_hardware_support','documented_item','4. VISTORIA').
et_provenance('c159_2022_et_00018','et_ocs_159_2022',paragraphs([18])).
et_provenance_page('c159_2022_et_00018','et_ocs_159_2022',pages([27])).
et_clause_scope('c159_2022_et_00018','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00019','ET 4.1','4.1. As empresas LICITANTES terão direito, a seu critério, de visitar as dependências do BNDES para fins de vistoria, com o objetivo de avaliar as condições dos serviços a serem realizados, em dias e horários previamente acordados.').
clause_of('c159_2022_et_00019','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',19,'4.1. As empresas LICITANTES terão direito, a seu critério, de visitar as dependências do BNDES para fins de vistoria, com o objetivo de avaliar as condições dos serviços a serem realizados, em dias e horários previamente acordados.').
et_source_item('et_ocs_159_2022',19,'4.1').
et_source_location('et_ocs_159_2022',19,pages([27])).
et_specification('et_ocs_159_2022',19,'storage_hardware_support','documented_item','4.1. As empresas LICITANTES terão direito, a seu critério, de visitar as dependências do BNDES para fins de vistoria, com o objetivo de avaliar as condições dos serviços a serem realizados, em dias e horários previamente acordados.').
et_provenance('c159_2022_et_00019','et_ocs_159_2022',paragraphs([19])).
et_provenance_page('c159_2022_et_00019','et_ocs_159_2022',pages([27])).
et_clause_scope('c159_2022_et_00019','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00020','ET 4.2','4.2. A LICITANTE que não realizar a vistoria não poderá alegar qualquer desconhecimento das condições para a perfeita compreensão do objeto e integral execução contratual nos termos previstos nas Especificações Técnicas.').
clause_of('c159_2022_et_00020','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',20,'4.2. A LICITANTE que não realizar a vistoria não poderá alegar qualquer desconhecimento das condições para a perfeita compreensão do objeto e integral execução contratual nos termos previstos nas Especificações Técnicas.').
et_source_item('et_ocs_159_2022',20,'4.2').
et_source_location('et_ocs_159_2022',20,pages([27])).
et_specification('et_ocs_159_2022',20,'storage_hardware_support','documented_item','4.2. A LICITANTE que não realizar a vistoria não poderá alegar qualquer desconhecimento das condições para a perfeita compreensão do objeto e integral execução contratual nos termos previstos nas Especificações Técnicas.').
et_provenance('c159_2022_et_00020','et_ocs_159_2022',paragraphs([20])).
et_provenance_page('c159_2022_et_00020','et_ocs_159_2022',pages([27])).
et_clause_scope('c159_2022_et_00020','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00021','ET 4.3','4.3. A vistoria deverá ser marcada previamente, no horário de 10 às 18 horas em dias úteis e com uma antecedência mínima de 1 (um) dia útil observando-se a data limite para').
clause_of('c159_2022_et_00021','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',21,'4.3. A vistoria deverá ser marcada previamente, no horário de 10 às 18 horas em dias úteis e com uma antecedência mínima de 1 (um) dia útil observando-se a data limite para').
et_source_item('et_ocs_159_2022',21,'4.3').
et_source_location('et_ocs_159_2022',21,pages([27])).
et_specification('et_ocs_159_2022',21,'storage_hardware_support','documented_item','4.3. A vistoria deverá ser marcada previamente, no horário de 10 às 18 horas em dias úteis e com uma antecedência mínima de 1 (um) dia útil observando-se a data limite para').
et_provenance('c159_2022_et_00021','et_ocs_159_2022',paragraphs([21])).
et_provenance_page('c159_2022_et_00021','et_ocs_159_2022',pages([27])).
et_clause_scope('c159_2022_et_00021','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00022','ET 4.3','sua realização conforme previsto no Edital do Pregão, por mensagem de correio eletrônico enviada e entregue para o endereço licitacoes.infra@bndes.gov.br no servidor de correio eletrônico do BNDES.').
clause_of('c159_2022_et_00022','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',22,'sua realização conforme previsto no Edital do Pregão, por mensagem de correio eletrônico enviada e entregue para o endereço licitacoes.infra@bndes.gov.br no servidor de correio eletrônico do BNDES.').
et_source_item('et_ocs_159_2022',22,'pagina_28').
et_source_location('et_ocs_159_2022',22,pages([28])).
et_specification('et_ocs_159_2022',22,'storage_hardware_support','documented_item','sua realização conforme previsto no Edital do Pregão, por mensagem de correio eletrônico enviada e entregue para o endereço licitacoes.infra@bndes.gov.br no servidor de correio eletrônico do BNDES.').
et_provenance('c159_2022_et_00022','et_ocs_159_2022',paragraphs([22])).
et_provenance_page('c159_2022_et_00022','et_ocs_159_2022',pages([28])).
et_clause_scope('c159_2022_et_00022','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00023','ET 4.4','4.4. Todas as vistorias deverão ocorrer em até 1 (um) dia útil antes da data da sessão pública.').
clause_of('c159_2022_et_00023','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',23,'4.4. Todas as vistorias deverão ocorrer em até 1 (um) dia útil antes da data da sessão pública.').
et_source_item('et_ocs_159_2022',23,'4.4').
et_source_location('et_ocs_159_2022',23,pages([28])).
et_specification('et_ocs_159_2022',23,'storage_hardware_support','documented_item','4.4. Todas as vistorias deverão ocorrer em até 1 (um) dia útil antes da data da sessão pública.').
et_provenance('c159_2022_et_00023','et_ocs_159_2022',paragraphs([23])).
et_provenance_page('c159_2022_et_00023','et_ocs_159_2022',pages([28])).
et_clause_scope('c159_2022_et_00023','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00024','ET 4.5','4.5. Durante a vistoria, as empresas interessadas serão acompanhadas por um representante do BNDES.').
clause_of('c159_2022_et_00024','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',24,'4.5. Durante a vistoria, as empresas interessadas serão acompanhadas por um representante do BNDES.').
et_source_item('et_ocs_159_2022',24,'4.5').
et_source_location('et_ocs_159_2022',24,pages([28])).
et_specification('et_ocs_159_2022',24,'storage_hardware_support','documented_item','4.5. Durante a vistoria, as empresas interessadas serão acompanhadas por um representante do BNDES.').
et_provenance('c159_2022_et_00024','et_ocs_159_2022',paragraphs([24])).
et_provenance_page('c159_2022_et_00024','et_ocs_159_2022',pages([28])).
et_clause_scope('c159_2022_et_00024','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00025','ET 4.6','4.6. A vistoria deverá ser utilizada pelas LICITANTES para aferir as condições gerais dos serviços a serem executados, tais como:').
clause_of('c159_2022_et_00025','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',25,'4.6. A vistoria deverá ser utilizada pelas LICITANTES para aferir as condições gerais dos serviços a serem executados, tais como:').
et_source_item('et_ocs_159_2022',25,'4.6').
et_source_location('et_ocs_159_2022',25,pages([28])).
et_specification('et_ocs_159_2022',25,'storage_hardware_support','documented_item','4.6. A vistoria deverá ser utilizada pelas LICITANTES para aferir as condições gerais dos serviços a serem executados, tais como:').
et_provenance('c159_2022_et_00025','et_ocs_159_2022',paragraphs([25])).
et_provenance_page('c159_2022_et_00025','et_ocs_159_2022',pages([28])).
et_clause_scope('c159_2022_et_00025','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00026','ET 4.6.1','4.6.1. As condições gerais dos equipamentos.').
clause_of('c159_2022_et_00026','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',26,'4.6.1. As condições gerais dos equipamentos.').
et_source_item('et_ocs_159_2022',26,'4.6.1').
et_source_location('et_ocs_159_2022',26,pages([28])).
et_specification('et_ocs_159_2022',26,'storage_hardware_support','documented_item','4.6.1. As condições gerais dos equipamentos.').
et_provenance('c159_2022_et_00026','et_ocs_159_2022',paragraphs([26])).
et_provenance_page('c159_2022_et_00026','et_ocs_159_2022',pages([28])).
et_clause_scope('c159_2022_et_00026','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00027','ET 4.6.2','4.6.2. Informações dos equipamentos.').
clause_of('c159_2022_et_00027','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',27,'4.6.2. Informações dos equipamentos.').
et_source_item('et_ocs_159_2022',27,'4.6.2').
et_source_location('et_ocs_159_2022',27,pages([28])).
et_specification('et_ocs_159_2022',27,'storage_hardware_support','documented_item','4.6.2. Informações dos equipamentos.').
et_provenance('c159_2022_et_00027','et_ocs_159_2022',paragraphs([27])).
et_provenance_page('c159_2022_et_00027','et_ocs_159_2022',pages([28])).
et_clause_scope('c159_2022_et_00027','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00028','ET 4.6.3','4.6.3. Durante a vistoria, nas dependências do CPD, não será permitido o porte de imãs, de aparelhos que gerem campos eletromagnéticos, de aparelhos de comunicação de voz e de dados de qualquer tipo, de câmeras fotográficas e de vídeo, de alimentos, de líquidos ou de quaisquer outros elementos estranhos às atividades realizadas no CPD, a menos que seja autorizado formalmente pelo BNDES').
clause_of('c159_2022_et_00028','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',28,'4.6.3. Durante a vistoria, nas dependências do CPD, não será permitido o porte de imãs, de aparelhos que gerem campos eletromagnéticos, de aparelhos de comunicação de voz e de dados de qualquer tipo, de câmeras fotográficas e de vídeo, de alimentos, de líquidos ou de quaisquer outros elementos estranhos às atividades realizadas no CPD, a menos que seja autorizado formalmente pelo BNDES').
et_source_item('et_ocs_159_2022',28,'4.6.3').
et_source_location('et_ocs_159_2022',28,pages([28])).
et_specification('et_ocs_159_2022',28,'storage_hardware_support','documented_item','4.6.3. Durante a vistoria, nas dependências do CPD, não será permitido o porte de imãs, de aparelhos que gerem campos eletromagnéticos, de aparelhos de comunicação de voz e de dados de qualquer tipo, de câmeras fotográficas e de vídeo, de alimentos, de líquidos ou de quaisquer outros elementos estranhos às atividades realizadas no CPD, a menos que seja autorizado formalmente pelo BNDES').
et_provenance('c159_2022_et_00028','et_ocs_159_2022',paragraphs([28])).
et_provenance_page('c159_2022_et_00028','et_ocs_159_2022',pages([28])).
et_clause_scope('c159_2022_et_00028','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00029','ET 4.7','4.7. Na vistoria as empresas interessadas podem verificar as condições e o grau de dificuldade para realização dos serviços, podendo ser efetuados os exames e as medições necessárias, não se admitindo, posteriormente, qualquer alegação de desconhecimento destes;').
clause_of('c159_2022_et_00029','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',29,'4.7. Na vistoria as empresas interessadas podem verificar as condições e o grau de dificuldade para realização dos serviços, podendo ser efetuados os exames e as medições necessárias, não se admitindo, posteriormente, qualquer alegação de desconhecimento destes;').
et_source_item('et_ocs_159_2022',29,'4.7').
et_source_location('et_ocs_159_2022',29,pages([28])).
et_specification('et_ocs_159_2022',29,'storage_hardware_support','documented_item','4.7. Na vistoria as empresas interessadas podem verificar as condições e o grau de dificuldade para realização dos serviços, podendo ser efetuados os exames e as medições necessárias, não se admitindo, posteriormente, qualquer alegação de desconhecimento destes;').
et_provenance('c159_2022_et_00029','et_ocs_159_2022',paragraphs([29])).
et_provenance_page('c159_2022_et_00029','et_ocs_159_2022',pages([28])).
et_clause_scope('c159_2022_et_00029','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00030','ET 4.8','4.8. Por se tratarem que equipamentos que estão em produção não poderão ser aferidas informações de BIOS ou do processo de boot, apenas informações constantes em logs e na ferramenta de administração da solução.').
clause_of('c159_2022_et_00030','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',30,'4.8. Por se tratarem que equipamentos que estão em produção não poderão ser aferidas informações de BIOS ou do processo de boot, apenas informações constantes em logs e na ferramenta de administração da solução.').
et_source_item('et_ocs_159_2022',30,'4.8').
et_source_location('et_ocs_159_2022',30,pages([28])).
et_specification('et_ocs_159_2022',30,'storage_hardware_support','documented_item','4.8. Por se tratarem que equipamentos que estão em produção não poderão ser aferidas informações de BIOS ou do processo de boot, apenas informações constantes em logs e na ferramenta de administração da solução.').
et_provenance('c159_2022_et_00030','et_ocs_159_2022',paragraphs([30])).
et_provenance_page('c159_2022_et_00030','et_ocs_159_2022',pages([28])).
et_clause_scope('c159_2022_et_00030','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00031','ET 4.9','4.9. A vistoria poderá ser realizada quantas vezes a empresa interessada julgar necessário para a elaboração de sua proposta, sendo de sua exclusiva responsabilidade o levantamento dos dados quantitativos e qualitativos necessários para o total conhecimento de todas as particularidades dos serviços, não sendo aceitas, para efeitos legais, posteriores alegações de desconhecimento dos mesmos, decorrente de erros ou imperícias no levantamento executado.').
clause_of('c159_2022_et_00031','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',31,'4.9. A vistoria poderá ser realizada quantas vezes a empresa interessada julgar necessário para a elaboração de sua proposta, sendo de sua exclusiva responsabilidade o levantamento dos dados quantitativos e qualitativos necessários para o total conhecimento de todas as particularidades dos serviços, não sendo aceitas, para efeitos legais, posteriores alegações de desconhecimento dos mesmos, decorrente de erros ou imperícias no levantamento executado.').
et_source_item('et_ocs_159_2022',31,'4.9').
et_source_location('et_ocs_159_2022',31,pages([28])).
et_specification('et_ocs_159_2022',31,'storage_hardware_support','documented_item','4.9. A vistoria poderá ser realizada quantas vezes a empresa interessada julgar necessário para a elaboração de sua proposta, sendo de sua exclusiva responsabilidade o levantamento dos dados quantitativos e qualitativos necessários para o total conhecimento de todas as particularidades dos serviços, não sendo aceitas, para efeitos legais, posteriores alegações de desconhecimento dos mesmos, decorrente de erros ou imperícias no levantamento executado.').
et_provenance('c159_2022_et_00031','et_ocs_159_2022',paragraphs([31])).
et_provenance_page('c159_2022_et_00031','et_ocs_159_2022',pages([28])).
et_clause_scope('c159_2022_et_00031','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00032','ET 4.10','4.10. O porte e a utilização de qualquer equipamento eventualmente necessário para as análises dos quesitos técnicos durante a vistoria devem ser previamente autorizados pelo BNDES ou por profissional por ele designado;').
clause_of('c159_2022_et_00032','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',32,'4.10. O porte e a utilização de qualquer equipamento eventualmente necessário para as análises dos quesitos técnicos durante a vistoria devem ser previamente autorizados pelo BNDES ou por profissional por ele designado;').
et_source_item('et_ocs_159_2022',32,'4.10').
et_source_location('et_ocs_159_2022',32,pages([28])).
et_specification('et_ocs_159_2022',32,'storage_hardware_support','documented_item','4.10. O porte e a utilização de qualquer equipamento eventualmente necessário para as análises dos quesitos técnicos durante a vistoria devem ser previamente autorizados pelo BNDES ou por profissional por ele designado;').
et_provenance('c159_2022_et_00032','et_ocs_159_2022',paragraphs([32])).
et_provenance_page('c159_2022_et_00032','et_ocs_159_2022',pages([28])).
et_clause_scope('c159_2022_et_00032','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00033','ET 5','5. REQUISITOS DA PROPOSTA').
clause_of('c159_2022_et_00033','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',33,'5. REQUISITOS DA PROPOSTA').
et_source_item('et_ocs_159_2022',33,'5').
et_source_location('et_ocs_159_2022',33,pages([28])).
et_specification('et_ocs_159_2022',33,'storage_hardware_support','documented_item','5. REQUISITOS DA PROPOSTA').
et_provenance('c159_2022_et_00033','et_ocs_159_2022',paragraphs([33])).
et_provenance_page('c159_2022_et_00033','et_ocs_159_2022',pages([28])).
et_clause_scope('c159_2022_et_00033','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00034','ET 5.1','5.1. Cada LICITANTE deverá cotar, em valores unitários e globais, os serviços do objeto da licitação, de acordo com as exigências do edital e seus anexos.').
clause_of('c159_2022_et_00034','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',34,'5.1. Cada LICITANTE deverá cotar, em valores unitários e globais, os serviços do objeto da licitação, de acordo com as exigências do edital e seus anexos.').
et_source_item('et_ocs_159_2022',34,'5.1').
et_source_location('et_ocs_159_2022',34,pages([28])).
et_specification('et_ocs_159_2022',34,'storage_hardware_support','documented_item','5.1. Cada LICITANTE deverá cotar, em valores unitários e globais, os serviços do objeto da licitação, de acordo com as exigências do edital e seus anexos.').
et_provenance('c159_2022_et_00034','et_ocs_159_2022',paragraphs([34])).
et_provenance_page('c159_2022_et_00034','et_ocs_159_2022',pages([28])).
et_clause_scope('c159_2022_et_00034','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00035','ET 5.2','5.2. A Proposta de Preços deverá conter obrigatoriamente os seguintes itens abaixo relacionados:').
clause_of('c159_2022_et_00035','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',35,'5.2. A Proposta de Preços deverá conter obrigatoriamente os seguintes itens abaixo relacionados:').
et_source_item('et_ocs_159_2022',35,'5.2').
et_source_location('et_ocs_159_2022',35,pages([28])).
et_specification('et_ocs_159_2022',35,'storage_hardware_support','documented_item','5.2. A Proposta de Preços deverá conter obrigatoriamente os seguintes itens abaixo relacionados:').
et_provenance('c159_2022_et_00035','et_ocs_159_2022',paragraphs([35])).
et_provenance_page('c159_2022_et_00035','et_ocs_159_2022',pages([28])).
et_clause_scope('c159_2022_et_00035','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00036','ET 5.2.1','5.2.1. Descrição do OBJETO.').
clause_of('c159_2022_et_00036','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',36,'5.2.1. Descrição do OBJETO.').
et_source_item('et_ocs_159_2022',36,'5.2.1').
et_source_location('et_ocs_159_2022',36,pages([28])).
et_specification('et_ocs_159_2022',36,'storage_hardware_support','documented_item','5.2.1. Descrição do OBJETO.').
et_provenance('c159_2022_et_00036','et_ocs_159_2022',paragraphs([36])).
et_provenance_page('c159_2022_et_00036','et_ocs_159_2022',pages([28])).
et_clause_scope('c159_2022_et_00036','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00037','ET 5.2.2','5.2.2. Identificação da LICITANTE: nome, endereço completo, CEP e CNPJ.').
clause_of('c159_2022_et_00037','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',37,'5.2.2. Identificação da LICITANTE: nome, endereço completo, CEP e CNPJ.').
et_source_item('et_ocs_159_2022',37,'5.2.2').
et_source_location('et_ocs_159_2022',37,pages([29])).
et_specification('et_ocs_159_2022',37,'storage_hardware_support','documented_item','5.2.2. Identificação da LICITANTE: nome, endereço completo, CEP e CNPJ.').
et_provenance('c159_2022_et_00037','et_ocs_159_2022',paragraphs([37])).
et_provenance_page('c159_2022_et_00037','et_ocs_159_2022',pages([29])).
et_clause_scope('c159_2022_et_00037','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00038','ET 5.2.3','5.2.3. Identificação do responsável, com seu CPF e e-mail.').
clause_of('c159_2022_et_00038','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',38,'5.2.3. Identificação do responsável, com seu CPF e e-mail.').
et_source_item('et_ocs_159_2022',38,'5.2.3').
et_source_location('et_ocs_159_2022',38,pages([29])).
et_specification('et_ocs_159_2022',38,'storage_hardware_support','documented_item','5.2.3. Identificação do responsável, com seu CPF e e-mail.').
et_provenance('c159_2022_et_00038','et_ocs_159_2022',paragraphs([38])).
et_provenance_page('c159_2022_et_00038','et_ocs_159_2022',pages([29])).
et_clause_scope('c159_2022_et_00038','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00039','ET 5.2.4','5.2.4. Data e assinatura do responsável.').
clause_of('c159_2022_et_00039','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',39,'5.2.4. Data e assinatura do responsável.').
et_source_item('et_ocs_159_2022',39,'5.2.4').
et_source_location('et_ocs_159_2022',39,pages([29])).
et_specification('et_ocs_159_2022',39,'storage_hardware_support','documented_item','5.2.4. Data e assinatura do responsável.').
et_provenance('c159_2022_et_00039','et_ocs_159_2022',paragraphs([39])).
et_provenance_page('c159_2022_et_00039','et_ocs_159_2022',pages([29])).
et_clause_scope('c159_2022_et_00039','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00040','ET 5.2.5','5.2.5. Prazo de validade da proposta.').
clause_of('c159_2022_et_00040','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',40,'5.2.5. Prazo de validade da proposta.').
et_source_item('et_ocs_159_2022',40,'5.2.5').
et_source_location('et_ocs_159_2022',40,pages([29])).
et_specification('et_ocs_159_2022',40,'storage_hardware_support','documented_item','5.2.5. Prazo de validade da proposta.').
et_provenance('c159_2022_et_00040','et_ocs_159_2022',paragraphs([40])).
et_provenance_page('c159_2022_et_00040','et_ocs_159_2022',pages([29])).
et_clause_scope('c159_2022_et_00040','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00041','ET 5.2.6','5.2.6. Planilhas com as cotações, conforme modelo em formato Excel disponibilizado junto ao edital.').
clause_of('c159_2022_et_00041','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',41,'5.2.6. Planilhas com as cotações, conforme modelo em formato Excel disponibilizado junto ao edital.').
et_source_item('et_ocs_159_2022',41,'5.2.6').
et_source_location('et_ocs_159_2022',41,pages([29])).
et_specification('et_ocs_159_2022',41,'storage_hardware_support','documented_item','5.2.6. Planilhas com as cotações, conforme modelo em formato Excel disponibilizado junto ao edital.').
et_provenance('c159_2022_et_00041','et_ocs_159_2022',paragraphs([41])).
et_provenance_page('c159_2022_et_00041','et_ocs_159_2022',pages([29])).
et_clause_scope('c159_2022_et_00041','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00042','ET 5.3','5.3. Os preços deverão ser preenchidos obrigatoriamente conforme o respectivo modelo de planilha disponibilizado, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela LICITANTE.').
clause_of('c159_2022_et_00042','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',42,'5.3. Os preços deverão ser preenchidos obrigatoriamente conforme o respectivo modelo de planilha disponibilizado, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela LICITANTE.').
et_source_item('et_ocs_159_2022',42,'5.3').
et_source_location('et_ocs_159_2022',42,pages([29])).
et_specification('et_ocs_159_2022',42,'storage_hardware_support','documented_item','5.3. Os preços deverão ser preenchidos obrigatoriamente conforme o respectivo modelo de planilha disponibilizado, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela LICITANTE.').
et_provenance('c159_2022_et_00042','et_ocs_159_2022',paragraphs([42])).
et_provenance_page('c159_2022_et_00042','et_ocs_159_2022',pages([29])).
et_clause_scope('c159_2022_et_00042','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00043','ET 5.4','5.4. As descrições constantes nos modelos de planilhas de preços, estão apresentadas sob forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste documento, para a correta definição do material, equipamentos e serviços a serem fornecidos.').
clause_of('c159_2022_et_00043','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',43,'5.4. As descrições constantes nos modelos de planilhas de preços, estão apresentadas sob forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste documento, para a correta definição do material, equipamentos e serviços a serem fornecidos.').
et_source_item('et_ocs_159_2022',43,'5.4').
et_source_location('et_ocs_159_2022',43,pages([29])).
et_specification('et_ocs_159_2022',43,'storage_hardware_support','documented_item','5.4. As descrições constantes nos modelos de planilhas de preços, estão apresentadas sob forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste documento, para a correta definição do material, equipamentos e serviços a serem fornecidos.').
et_provenance('c159_2022_et_00043','et_ocs_159_2022',paragraphs([43])).
et_provenance_page('c159_2022_et_00043','et_ocs_159_2022',pages([29])).
et_clause_scope('c159_2022_et_00043','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00044','ET 5.5','5.5. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis.').
clause_of('c159_2022_et_00044','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',44,'5.5. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis.').
et_source_item('et_ocs_159_2022',44,'5.5').
et_source_location('et_ocs_159_2022',44,pages([29])).
et_specification('et_ocs_159_2022',44,'storage_hardware_support','documented_item','5.5. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis.').
et_provenance('c159_2022_et_00044','et_ocs_159_2022',paragraphs([44])).
et_provenance_page('c159_2022_et_00044','et_ocs_159_2022',pages([29])).
et_clause_scope('c159_2022_et_00044','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00045','ET 5.6','5.6. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$).').
clause_of('c159_2022_et_00045','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',45,'5.6. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$).').
et_source_item('et_ocs_159_2022',45,'5.6').
et_source_location('et_ocs_159_2022',45,pages([29])).
et_specification('et_ocs_159_2022',45,'storage_hardware_support','documented_item','5.6. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$).').
et_provenance('c159_2022_et_00045','et_ocs_159_2022',paragraphs([45])).
et_provenance_page('c159_2022_et_00045','et_ocs_159_2022',pages([29])).
et_clause_scope('c159_2022_et_00045','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00046','ET 5.7','5.7. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos, a partir da data de abertura das propostas.').
clause_of('c159_2022_et_00046','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',46,'5.7. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos, a partir da data de abertura das propostas.').
et_source_item('et_ocs_159_2022',46,'5.7').
et_source_location('et_ocs_159_2022',46,pages([29])).
et_specification('et_ocs_159_2022',46,'storage_hardware_support','documented_item','5.7. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos, a partir da data de abertura das propostas.').
et_provenance('c159_2022_et_00046','et_ocs_159_2022',paragraphs([46])).
et_provenance_page('c159_2022_et_00046','et_ocs_159_2022',pages([29])).
et_clause_scope('c159_2022_et_00046','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00047','ET 5.8','5.8. O valor global da proposta comercial corresponderá ao somatório dos preços globais dos serviços de suporte técnico, conforme a Planilha de Formação de Preços disponibilizada em arquivo digital no formato Excel.').
clause_of('c159_2022_et_00047','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',47,'5.8. O valor global da proposta comercial corresponderá ao somatório dos preços globais dos serviços de suporte técnico, conforme a Planilha de Formação de Preços disponibilizada em arquivo digital no formato Excel.').
et_source_item('et_ocs_159_2022',47,'5.8').
et_source_location('et_ocs_159_2022',47,pages([29])).
et_specification('et_ocs_159_2022',47,'storage_hardware_support','documented_item','5.8. O valor global da proposta comercial corresponderá ao somatório dos preços globais dos serviços de suporte técnico, conforme a Planilha de Formação de Preços disponibilizada em arquivo digital no formato Excel.').
et_provenance('c159_2022_et_00047','et_ocs_159_2022',paragraphs([47])).
et_provenance_page('c159_2022_et_00047','et_ocs_159_2022',pages([29])).
et_clause_scope('c159_2022_et_00047','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00048','ET 5.9','5.9. As LICITANTES não poderão alterar a estrutura das planilhas de formação de preços sem anuência do BNDES.').
clause_of('c159_2022_et_00048','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',48,'5.9. As LICITANTES não poderão alterar a estrutura das planilhas de formação de preços sem anuência do BNDES.').
et_source_item('et_ocs_159_2022',48,'5.9').
et_source_location('et_ocs_159_2022',48,pages([29])).
et_specification('et_ocs_159_2022',48,'storage_hardware_support','documented_item','5.9. As LICITANTES não poderão alterar a estrutura das planilhas de formação de preços sem anuência do BNDES.').
et_provenance('c159_2022_et_00048','et_ocs_159_2022',paragraphs([48])).
et_provenance_page('c159_2022_et_00048','et_ocs_159_2022',pages([29])).
et_clause_scope('c159_2022_et_00048','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00049','ET 5.10','5.10. Serão exigidos, para aceitação da proposta, os seguintes requisitos:').
clause_of('c159_2022_et_00049','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',49,'5.10. Serão exigidos, para aceitação da proposta, os seguintes requisitos:').
et_source_item('et_ocs_159_2022',49,'5.10').
et_source_location('et_ocs_159_2022',49,pages([29])).
et_specification('et_ocs_159_2022',49,'storage_hardware_support','documented_item','5.10. Serão exigidos, para aceitação da proposta, os seguintes requisitos:').
et_provenance('c159_2022_et_00049','et_ocs_159_2022',paragraphs([49])).
et_provenance_page('c159_2022_et_00049','et_ocs_159_2022',pages([29])).
et_clause_scope('c159_2022_et_00049','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00050','ET 5.10.1','5.10.1. Planilha de preços, conforme modelo de planilha fornecido por arquivo digital em formato Excel junto ao Edital;').
clause_of('c159_2022_et_00050','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',50,'5.10.1. Planilha de preços, conforme modelo de planilha fornecido por arquivo digital em formato Excel junto ao Edital;').
et_source_item('et_ocs_159_2022',50,'5.10.1').
et_source_location('et_ocs_159_2022',50,pages([29])).
et_specification('et_ocs_159_2022',50,'storage_hardware_support','documented_item','5.10.1. Planilha de preços, conforme modelo de planilha fornecido por arquivo digital em formato Excel junto ao Edital;').
et_provenance('c159_2022_et_00050','et_ocs_159_2022',paragraphs([50])).
et_provenance_page('c159_2022_et_00050','et_ocs_159_2022',pages([29])).
et_clause_scope('c159_2022_et_00050','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00051','ET 5.10.2','5.10.2. Declaração de que a proposta comercial atende a todos os prazos, requisitos e especificações técnicas, conforme modelo definido no Edital.').
clause_of('c159_2022_et_00051','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',51,'5.10.2. Declaração de que a proposta comercial atende a todos os prazos, requisitos e especificações técnicas, conforme modelo definido no Edital.').
et_source_item('et_ocs_159_2022',51,'5.10.2').
et_source_location('et_ocs_159_2022',51,pages([29])).
et_specification('et_ocs_159_2022',51,'storage_hardware_support','documented_item','5.10.2. Declaração de que a proposta comercial atende a todos os prazos, requisitos e especificações técnicas, conforme modelo definido no Edital.').
et_provenance('c159_2022_et_00051','et_ocs_159_2022',paragraphs([51])).
et_provenance_page('c159_2022_et_00051','et_ocs_159_2022',pages([29])).
et_clause_scope('c159_2022_et_00051','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00052','ET 5.11','5.11. Como condição para aceitação da proposta, a equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar diligência com vistas à comprovação das características técnicas exigidas.').
clause_of('c159_2022_et_00052','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',52,'5.11. Como condição para aceitação da proposta, a equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar diligência com vistas à comprovação das características técnicas exigidas.').
et_source_item('et_ocs_159_2022',52,'5.11').
et_source_location('et_ocs_159_2022',52,pages([29])).
et_specification('et_ocs_159_2022',52,'storage_hardware_support','documented_item','5.11. Como condição para aceitação da proposta, a equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar diligência com vistas à comprovação das características técnicas exigidas.').
et_provenance('c159_2022_et_00052','et_ocs_159_2022',paragraphs([52])).
et_provenance_page('c159_2022_et_00052','et_ocs_159_2022',pages([29])).
et_clause_scope('c159_2022_et_00052','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00053','ET 6','6. REQUISITOS PARA HABILITAÇÃO').
clause_of('c159_2022_et_00053','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',53,'6. REQUISITOS PARA HABILITAÇÃO').
et_source_item('et_ocs_159_2022',53,'6').
et_source_location('et_ocs_159_2022',53,pages([29])).
et_specification('et_ocs_159_2022',53,'storage_hardware_support','documented_item','6. REQUISITOS PARA HABILITAÇÃO').
et_provenance('c159_2022_et_00053','et_ocs_159_2022',paragraphs([53])).
et_provenance_page('c159_2022_et_00053','et_ocs_159_2022',pages([29])).
et_clause_scope('c159_2022_et_00053','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00054','ET 6.1','6.1. Deverá ser apresentado atestado de capacidade técnica, expedido por pessoa jurídica de direito público ou privado, que comprove que o LICITANTE executou ou executa de maneira satisfatória objeto da mesma natureza ou similar ao da presente licitação.').
clause_of('c159_2022_et_00054','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',54,'6.1. Deverá ser apresentado atestado de capacidade técnica, expedido por pessoa jurídica de direito público ou privado, que comprove que o LICITANTE executou ou executa de maneira satisfatória objeto da mesma natureza ou similar ao da presente licitação.').
et_source_item('et_ocs_159_2022',54,'6.1').
et_source_location('et_ocs_159_2022',54,pages([30])).
et_specification('et_ocs_159_2022',54,'storage_hardware_support','documented_item','6.1. Deverá ser apresentado atestado de capacidade técnica, expedido por pessoa jurídica de direito público ou privado, que comprove que o LICITANTE executou ou executa de maneira satisfatória objeto da mesma natureza ou similar ao da presente licitação.').
et_provenance('c159_2022_et_00054','et_ocs_159_2022',paragraphs([54])).
et_provenance_page('c159_2022_et_00054','et_ocs_159_2022',pages([30])).
et_clause_scope('c159_2022_et_00054','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00055','ET 6.1.1','6.1.1. Consideram-se objetos da mesma natureza ou similares ao da presente licitação a prestação de serviço de suporte técnico por, pelo menos, 12 (doze) meses consecutivos, para no mínimo 1 dispositivo de armazenamento de dados tipo DAS (Direct Attached Storage), NAS (Network Attached Storage) ou SAN (Storage Area Network).').
clause_of('c159_2022_et_00055','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',55,'6.1.1. Consideram-se objetos da mesma natureza ou similares ao da presente licitação a prestação de serviço de suporte técnico por, pelo menos, 12 (doze) meses consecutivos, para no mínimo 1 dispositivo de armazenamento de dados tipo DAS (Direct Attached Storage), NAS (Network Attached Storage) ou SAN (Storage Area Network).').
et_source_item('et_ocs_159_2022',55,'6.1.1').
et_source_location('et_ocs_159_2022',55,pages([30])).
et_specification('et_ocs_159_2022',55,'storage_hardware_support','documented_item','6.1.1. Consideram-se objetos da mesma natureza ou similares ao da presente licitação a prestação de serviço de suporte técnico por, pelo menos, 12 (doze) meses consecutivos, para no mínimo 1 dispositivo de armazenamento de dados tipo DAS (Direct Attached Storage), NAS (Network Attached Storage) ou SAN (Storage Area Network).').
et_provenance('c159_2022_et_00055','et_ocs_159_2022',paragraphs([55])).
et_provenance_page('c159_2022_et_00055','et_ocs_159_2022',pages([30])).
et_clause_scope('c159_2022_et_00055','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00056','ET 6.2','6.2. O atestado deverá conter as seguintes informações mínimas:').
clause_of('c159_2022_et_00056','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',56,'6.2. O atestado deverá conter as seguintes informações mínimas:').
et_source_item('et_ocs_159_2022',56,'6.2').
et_source_location('et_ocs_159_2022',56,pages([30])).
et_specification('et_ocs_159_2022',56,'storage_hardware_support','documented_item','6.2. O atestado deverá conter as seguintes informações mínimas:').
et_provenance('c159_2022_et_00056','et_ocs_159_2022',paragraphs([56])).
et_provenance_page('c159_2022_et_00056','et_ocs_159_2022',pages([30])).
et_clause_scope('c159_2022_et_00056','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00057','ET 6.2.1','6.2.1. CNPJ, nome comercial, endereço e telefone da sociedade atestante;').
clause_of('c159_2022_et_00057','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',57,'6.2.1. CNPJ, nome comercial, endereço e telefone da sociedade atestante;').
et_source_item('et_ocs_159_2022',57,'6.2.1').
et_source_location('et_ocs_159_2022',57,pages([30])).
et_specification('et_ocs_159_2022',57,'storage_hardware_support','documented_item','6.2.1. CNPJ, nome comercial, endereço e telefone da sociedade atestante;').
et_provenance('c159_2022_et_00057','et_ocs_159_2022',paragraphs([57])).
et_provenance_page('c159_2022_et_00057','et_ocs_159_2022',pages([30])).
et_clause_scope('c159_2022_et_00057','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00058','ET 6.2.2','6.2.2. Nome, cargo/função, endereço, telefone e e-mail do representante da sociedade atestante que vier a assinar o atestado, a fim de que o BNDES possa com ele manter contato;').
clause_of('c159_2022_et_00058','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',58,'6.2.2. Nome, cargo/função, endereço, telefone e e-mail do representante da sociedade atestante que vier a assinar o atestado, a fim de que o BNDES possa com ele manter contato;').
et_source_item('et_ocs_159_2022',58,'6.2.2').
et_source_location('et_ocs_159_2022',58,pages([30])).
et_specification('et_ocs_159_2022',58,'storage_hardware_support','documented_item','6.2.2. Nome, cargo/função, endereço, telefone e e-mail do representante da sociedade atestante que vier a assinar o atestado, a fim de que o BNDES possa com ele manter contato;').
et_provenance('c159_2022_et_00058','et_ocs_159_2022',paragraphs([58])).
et_provenance_page('c159_2022_et_00058','et_ocs_159_2022',pages([30])).
et_clause_scope('c159_2022_et_00058','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00059','ET 6.2.3','6.2.3. O período de execução do serviço;').
clause_of('c159_2022_et_00059','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',59,'6.2.3. O período de execução do serviço;').
et_source_item('et_ocs_159_2022',59,'6.2.3').
et_source_location('et_ocs_159_2022',59,pages([30])).
et_specification('et_ocs_159_2022',59,'storage_hardware_support','documented_item','6.2.3. O período de execução do serviço;').
et_provenance('c159_2022_et_00059','et_ocs_159_2022',paragraphs([59])).
et_provenance_page('c159_2022_et_00059','et_ocs_159_2022',pages([30])).
et_clause_scope('c159_2022_et_00059','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00060','ET 6.2.4','6.2.4. Descrição do objeto atestado, contendo dados que permitam a aferição de sua similaridade com o objeto licitado;').
clause_of('c159_2022_et_00060','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',60,'6.2.4. Descrição do objeto atestado, contendo dados que permitam a aferição de sua similaridade com o objeto licitado;').
et_source_item('et_ocs_159_2022',60,'6.2.4').
et_source_location('et_ocs_159_2022',60,pages([30])).
et_specification('et_ocs_159_2022',60,'storage_hardware_support','documented_item','6.2.4. Descrição do objeto atestado, contendo dados que permitam a aferição de sua similaridade com o objeto licitado;').
et_provenance('c159_2022_et_00060','et_ocs_159_2022',paragraphs([60])).
et_provenance_page('c159_2022_et_00060','et_ocs_159_2022',pages([30])).
et_clause_scope('c159_2022_et_00060','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00061','ET 6.2.5','6.2.5. Data da emissão do atestado; e').
clause_of('c159_2022_et_00061','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',61,'6.2.5. Data da emissão do atestado; e').
et_source_item('et_ocs_159_2022',61,'6.2.5').
et_source_location('et_ocs_159_2022',61,pages([30])).
et_specification('et_ocs_159_2022',61,'storage_hardware_support','documented_item','6.2.5. Data da emissão do atestado; e').
et_provenance('c159_2022_et_00061','et_ocs_159_2022',paragraphs([61])).
et_provenance_page('c159_2022_et_00061','et_ocs_159_2022',pages([30])).
et_clause_scope('c159_2022_et_00061','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00062','ET 6.2.6','6.2.6. Assinatura do(s) representante(s) da(s) sociedade(s) atestante(s).').
clause_of('c159_2022_et_00062','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',62,'6.2.6. Assinatura do(s) representante(s) da(s) sociedade(s) atestante(s).').
et_source_item('et_ocs_159_2022',62,'6.2.6').
et_source_location('et_ocs_159_2022',62,pages([30])).
et_specification('et_ocs_159_2022',62,'storage_hardware_support','documented_item','6.2.6. Assinatura do(s) representante(s) da(s) sociedade(s) atestante(s).').
et_provenance('c159_2022_et_00062','et_ocs_159_2022',paragraphs([62])).
et_provenance_page('c159_2022_et_00062','et_ocs_159_2022',pages([30])).
et_clause_scope('c159_2022_et_00062','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00063','ET 6.3','6.3. Considerando a relevância dos serviços para o BNDES, serão exigidos os índices econômico-financeiros usualmente adotados no âmbito das contratações públicas, quais sejam: Liquidez Geral (LG), Liquidez Corrente (LC) e Solvência Geral (SG), observando-se que, caso os índices apresentem resultado inferior a 1, o Licitante deverá comprovar que possui patrimônio líquido ou capital social de, no mínimo, 10% (dez por cento) do valor da contratação.').
clause_of('c159_2022_et_00063','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',63,'6.3. Considerando a relevância dos serviços para o BNDES, serão exigidos os índices econômico-financeiros usualmente adotados no âmbito das contratações públicas, quais sejam: Liquidez Geral (LG), Liquidez Corrente (LC) e Solvência Geral (SG), observando-se que, caso os índices apresentem resultado inferior a 1, o Licitante deverá comprovar que possui patrimônio líquido ou capital social de, no mínimo, 10% (dez por cento) do valor da contratação.').
et_source_item('et_ocs_159_2022',63,'6.3').
et_source_location('et_ocs_159_2022',63,pages([30])).
et_specification('et_ocs_159_2022',63,'storage_hardware_support','documented_item','6.3. Considerando a relevância dos serviços para o BNDES, serão exigidos os índices econômico-financeiros usualmente adotados no âmbito das contratações públicas, quais sejam: Liquidez Geral (LG), Liquidez Corrente (LC) e Solvência Geral (SG), observando-se que, caso os índices apresentem resultado inferior a 1, o Licitante deverá comprovar que possui patrimônio líquido ou capital social de, no mínimo, 10% (dez por cento) do valor da contratação.').
et_provenance('c159_2022_et_00063','et_ocs_159_2022',paragraphs([63])).
et_provenance_page('c159_2022_et_00063','et_ocs_159_2022',pages([30])).
et_clause_scope('c159_2022_et_00063','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00064','ET 7','7. ESPECIFICAÇÕES TÉCNICAS - EQUIPAMENTO DE ARMAZENAMENTO DE DADOS').
clause_of('c159_2022_et_00064','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',64,'7. ESPECIFICAÇÕES TÉCNICAS - EQUIPAMENTO DE ARMAZENAMENTO DE DADOS').
et_source_item('et_ocs_159_2022',64,'7').
et_source_location('et_ocs_159_2022',64,pages([30])).
et_specification('et_ocs_159_2022',64,'storage_hardware_support','documented_item','7. ESPECIFICAÇÕES TÉCNICAS - EQUIPAMENTO DE ARMAZENAMENTO DE DADOS').
et_provenance('c159_2022_et_00064','et_ocs_159_2022',paragraphs([64])).
et_provenance_page('c159_2022_et_00064','et_ocs_159_2022',pages([30])).
et_clause_scope('c159_2022_et_00064','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00065','ET 7.1','7.1. O BNDES possui 3 (três) equipamentos IBM Storwize V3700 (Part Number 6099- S2C), 1 (um) em cada Unidade Funcional do BNDES, listadas no item 2, contendo:').
clause_of('c159_2022_et_00065','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',65,'7.1. O BNDES possui 3 (três) equipamentos IBM Storwize V3700 (Part Number 6099- S2C), 1 (um) em cada Unidade Funcional do BNDES, listadas no item 2, contendo:').
et_source_item('et_ocs_159_2022',65,'7.1').
et_source_location('et_ocs_159_2022',65,pages([30])).
et_specification('et_ocs_159_2022',65,'storage_hardware_support','documented_item','7.1. O BNDES possui 3 (três) equipamentos IBM Storwize V3700 (Part Number 6099- S2C), 1 (um) em cada Unidade Funcional do BNDES, listadas no item 2, contendo:').
et_provenance('c159_2022_et_00065','et_ocs_159_2022',paragraphs([65])).
et_provenance_page('c159_2022_et_00065','et_ocs_159_2022',pages([30])).
et_clause_scope('c159_2022_et_00065','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00066','ET 7.1.1','7.1.1. 2 (duas) fontes de alimentação redundantes 735W;').
clause_of('c159_2022_et_00066','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',66,'7.1.1. 2 (duas) fontes de alimentação redundantes 735W;').
et_source_item('et_ocs_159_2022',66,'7.1.1').
et_source_location('et_ocs_159_2022',66,pages([30])).
et_specification('et_ocs_159_2022',66,'storage_hardware_support','documented_item','7.1.1. 2 (duas) fontes de alimentação redundantes 735W;').
et_provenance('c159_2022_et_00066','et_ocs_159_2022',paragraphs([66])).
et_provenance_page('c159_2022_et_00066','et_ocs_159_2022',pages([30])).
et_clause_scope('c159_2022_et_00066','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00067','ET 7.1.2','7.1.2. 2 (duas) controladoras (Canisters) com 2 (dois) conectores RJ45 em cada (Gerenciamento e iSCSI) e 4 (quatro) Interfaces Sas de 6Gb (sendo a quarta porta para expansão);').
clause_of('c159_2022_et_00067','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',67,'7.1.2. 2 (duas) controladoras (Canisters) com 2 (dois) conectores RJ45 em cada (Gerenciamento e iSCSI) e 4 (quatro) Interfaces Sas de 6Gb (sendo a quarta porta para expansão);').
et_source_item('et_ocs_159_2022',67,'7.1.2').
et_source_location('et_ocs_159_2022',67,pages([30])).
et_specification('et_ocs_159_2022',67,'storage_hardware_support','documented_item','7.1.2. 2 (duas) controladoras (Canisters) com 2 (dois) conectores RJ45 em cada (Gerenciamento e iSCSI) e 4 (quatro) Interfaces Sas de 6Gb (sendo a quarta porta para expansão);').
et_provenance('c159_2022_et_00067','et_ocs_159_2022',paragraphs([67])).
et_provenance_page('c159_2022_et_00067','et_ocs_159_2022',pages([30])).
et_clause_scope('c159_2022_et_00067','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00068','ET 7.1.3','7.1.3. 13 (treze) Hard Drive SAS de 278,9 GiB 2.5 / 15k Hot Swap (Part number 00MJ141). Capacidade total de 3,54TiB;').
clause_of('c159_2022_et_00068','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',68,'7.1.3. 13 (treze) Hard Drive SAS de 278,9 GiB 2.5 / 15k Hot Swap (Part number 00MJ141). Capacidade total de 3,54TiB;').
et_source_item('et_ocs_159_2022',68,'7.1.3').
et_source_location('et_ocs_159_2022',68,pages([30])).
et_specification('et_ocs_159_2022',68,'storage_hardware_support','documented_item','7.1.3. 13 (treze) Hard Drive SAS de 278,9 GiB 2.5 / 15k Hot Swap (Part number 00MJ141). Capacidade total de 3,54TiB;').
et_provenance('c159_2022_et_00068','et_ocs_159_2022',paragraphs([68])).
et_provenance_page('c159_2022_et_00068','et_ocs_159_2022',pages([30])).
et_clause_scope('c159_2022_et_00068','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00069','ET 7.1.4','7.1.4. IBM modelo Storwize v3700 atualmente está na liberação 7.5.0.12;').
clause_of('c159_2022_et_00069','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',69,'7.1.4. IBM modelo Storwize v3700 atualmente está na liberação 7.5.0.12;').
et_source_item('et_ocs_159_2022',69,'7.1.4').
et_source_location('et_ocs_159_2022',69,pages([30])).
et_specification('et_ocs_159_2022',69,'storage_hardware_support','documented_item','7.1.4. IBM modelo Storwize v3700 atualmente está na liberação 7.5.0.12;').
et_provenance('c159_2022_et_00069','et_ocs_159_2022',paragraphs([69])).
et_provenance_page('c159_2022_et_00069','et_ocs_159_2022',pages([30])).
et_clause_scope('c159_2022_et_00069','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00070','ET 7.1.5','7.1.5. 4 (quatro) GB de memória.').
clause_of('c159_2022_et_00070','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',70,'7.1.5. 4 (quatro) GB de memória.').
et_source_item('et_ocs_159_2022',70,'7.1.5').
et_source_location('et_ocs_159_2022',70,pages([30])).
et_specification('et_ocs_159_2022',70,'storage_hardware_support','documented_item','7.1.5. 4 (quatro) GB de memória.').
et_provenance('c159_2022_et_00070','et_ocs_159_2022',paragraphs([70])).
et_provenance_page('c159_2022_et_00070','et_ocs_159_2022',pages([30])).
et_clause_scope('c159_2022_et_00070','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00071','ET 7.2','7.2. O BNDES não planeja realizar a atualização de memória nesses equipamentos e nem atualizar a versão do software (liberação 7.5.0.12) atualmente em uso.').
clause_of('c159_2022_et_00071','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',71,'7.2. O BNDES não planeja realizar a atualização de memória nesses equipamentos e nem atualizar a versão do software (liberação 7.5.0.12) atualmente em uso.').
et_source_item('et_ocs_159_2022',71,'7.2').
et_source_location('et_ocs_159_2022',71,pages([31])).
et_specification('et_ocs_159_2022',71,'storage_hardware_support','documented_item','7.2. O BNDES não planeja realizar a atualização de memória nesses equipamentos e nem atualizar a versão do software (liberação 7.5.0.12) atualmente em uso.').
et_provenance('c159_2022_et_00071','et_ocs_159_2022',paragraphs([71])).
et_provenance_page('c159_2022_et_00071','et_ocs_159_2022',pages([31])).
et_clause_scope('c159_2022_et_00071','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00072','ET 8','8. SERVIÇO DE SUPORTE TÉCNICO').
clause_of('c159_2022_et_00072','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',72,'8. SERVIÇO DE SUPORTE TÉCNICO').
et_source_item('et_ocs_159_2022',72,'8').
et_source_location('et_ocs_159_2022',72,pages([31])).
et_specification('et_ocs_159_2022',72,'storage_hardware_support','documented_item','8. SERVIÇO DE SUPORTE TÉCNICO').
et_provenance('c159_2022_et_00072','et_ocs_159_2022',paragraphs([72])).
et_provenance_page('c159_2022_et_00072','et_ocs_159_2022',pages([31])).
et_clause_scope('c159_2022_et_00072','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00073','ET 8.1','8.1. A prestação do serviço de suporte técnico abrangerá todos os componentes de hardware. Não é obrigatória a contratação do suporte do fabricante do equipamento.').
clause_of('c159_2022_et_00073','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',73,'8.1. A prestação do serviço de suporte técnico abrangerá todos os componentes de hardware. Não é obrigatória a contratação do suporte do fabricante do equipamento.').
et_source_item('et_ocs_159_2022',73,'8.1').
et_source_location('et_ocs_159_2022',73,pages([31])).
et_specification('et_ocs_159_2022',73,'storage_hardware_support','documented_item','8.1. A prestação do serviço de suporte técnico abrangerá todos os componentes de hardware. Não é obrigatória a contratação do suporte do fabricante do equipamento.').
et_provenance('c159_2022_et_00073','et_ocs_159_2022',paragraphs([73])).
et_provenance_page('c159_2022_et_00073','et_ocs_159_2022',pages([31])).
et_clause_scope('c159_2022_et_00073','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00074','ET 8.2','8.2. São obrigações do serviço de suporte técnico:').
clause_of('c159_2022_et_00074','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',74,'8.2. São obrigações do serviço de suporte técnico:').
et_source_item('et_ocs_159_2022',74,'8.2').
et_source_location('et_ocs_159_2022',74,pages([31])).
et_specification('et_ocs_159_2022',74,'storage_hardware_support','documented_item','8.2. São obrigações do serviço de suporte técnico:').
et_provenance('c159_2022_et_00074','et_ocs_159_2022',paragraphs([74])).
et_provenance_page('c159_2022_et_00074','et_ocs_159_2022',pages([31])).
et_clause_scope('c159_2022_et_00074','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00075','ET 8.2.1','8.2.1. responder a dúvidas e esclarecimentos relativos à utilização e configuração das funcionalidades, tanto dos hardwares quanto dos softwares envolvidos na administração dos equipamentos;').
clause_of('c159_2022_et_00075','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',75,'8.2.1. responder a dúvidas e esclarecimentos relativos à utilização e configuração das funcionalidades, tanto dos hardwares quanto dos softwares envolvidos na administração dos equipamentos;').
et_source_item('et_ocs_159_2022',75,'8.2.1').
et_source_location('et_ocs_159_2022',75,pages([31])).
et_specification('et_ocs_159_2022',75,'storage_hardware_support','documented_item','8.2.1. responder a dúvidas e esclarecimentos relativos à utilização e configuração das funcionalidades, tanto dos hardwares quanto dos softwares envolvidos na administração dos equipamentos;').
et_provenance('c159_2022_et_00075','et_ocs_159_2022',paragraphs([75])).
et_provenance_page('c159_2022_et_00075','et_ocs_159_2022',pages([31])).
et_clause_scope('c159_2022_et_00075','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00076','ET 8.2.2','8.2.2. comunicar ao BNDES a descoberta de problemas, bugs, ou limitações em qualquer componente do equipamento;').
clause_of('c159_2022_et_00076','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',76,'8.2.2. comunicar ao BNDES a descoberta de problemas, bugs, ou limitações em qualquer componente do equipamento;').
et_source_item('et_ocs_159_2022',76,'8.2.2').
et_source_location('et_ocs_159_2022',76,pages([31])).
et_specification('et_ocs_159_2022',76,'storage_hardware_support','documented_item','8.2.2. comunicar ao BNDES a descoberta de problemas, bugs, ou limitações em qualquer componente do equipamento;').
et_provenance('c159_2022_et_00076','et_ocs_159_2022',paragraphs([76])).
et_provenance_page('c159_2022_et_00076','et_ocs_159_2022',pages([31])).
et_clause_scope('c159_2022_et_00076','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00077','ET 8.2.3','8.2.3. resolver quaisquer problemas de hardware que limitem ou impeçam o funcionamento;').
clause_of('c159_2022_et_00077','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',77,'8.2.3. resolver quaisquer problemas de hardware que limitem ou impeçam o funcionamento;').
et_source_item('et_ocs_159_2022',77,'8.2.3').
et_source_location('et_ocs_159_2022',77,pages([31])).
et_specification('et_ocs_159_2022',77,'storage_hardware_support','documented_item','8.2.3. resolver quaisquer problemas de hardware que limitem ou impeçam o funcionamento;').
et_provenance('c159_2022_et_00077','et_ocs_159_2022',paragraphs([77])).
et_provenance_page('c159_2022_et_00077','et_ocs_159_2022',pages([31])).
et_clause_scope('c159_2022_et_00077','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00078','ET 8.2.4','8.2.4. instalar, atualizar e substituir peças e componentes quando da constatação de falhas ou defeitos nestes itens;').
clause_of('c159_2022_et_00078','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',78,'8.2.4. instalar, atualizar e substituir peças e componentes quando da constatação de falhas ou defeitos nestes itens;').
et_source_item('et_ocs_159_2022',78,'8.2.4').
et_source_location('et_ocs_159_2022',78,pages([31])).
et_specification('et_ocs_159_2022',78,'storage_hardware_support','documented_item','8.2.4. instalar, atualizar e substituir peças e componentes quando da constatação de falhas ou defeitos nestes itens;').
et_provenance('c159_2022_et_00078','et_ocs_159_2022',paragraphs([78])).
et_provenance_page('c159_2022_et_00078','et_ocs_159_2022',pages([31])).
et_clause_scope('c159_2022_et_00078','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00079','ET 8.2.5','8.2.5. solucionar os chamados automáticos efetuados pelo equipamento, propondo a substituição de peças, componentes e equipamentos que estejam defeituosos ou que apresentem risco de falha;').
clause_of('c159_2022_et_00079','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',79,'8.2.5. solucionar os chamados automáticos efetuados pelo equipamento, propondo a substituição de peças, componentes e equipamentos que estejam defeituosos ou que apresentem risco de falha;').
et_source_item('et_ocs_159_2022',79,'8.2.5').
et_source_location('et_ocs_159_2022',79,pages([31])).
et_specification('et_ocs_159_2022',79,'storage_hardware_support','documented_item','8.2.5. solucionar os chamados automáticos efetuados pelo equipamento, propondo a substituição de peças, componentes e equipamentos que estejam defeituosos ou que apresentem risco de falha;').
et_provenance('c159_2022_et_00079','et_ocs_159_2022',paragraphs([79])).
et_provenance_page('c159_2022_et_00079','et_ocs_159_2022',pages([31])).
et_clause_scope('c159_2022_et_00079','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00080','ET 8.2.6','8.2.6. orientar e acompanhar a execução de procedimentos de atualização de software e firmware do item ofertado;').
clause_of('c159_2022_et_00080','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',80,'8.2.6. orientar e acompanhar a execução de procedimentos de atualização de software e firmware do item ofertado;').
et_source_item('et_ocs_159_2022',80,'8.2.6').
et_source_location('et_ocs_159_2022',80,pages([31])).
et_specification('et_ocs_159_2022',80,'storage_hardware_support','documented_item','8.2.6. orientar e acompanhar a execução de procedimentos de atualização de software e firmware do item ofertado;').
et_provenance('c159_2022_et_00080','et_ocs_159_2022',paragraphs([80])).
et_provenance_page('c159_2022_et_00080','et_ocs_159_2022',pages([31])).
et_clause_scope('c159_2022_et_00080','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00081','ET 8.2.7','8.2.7. instalar atualizações de versões ou releases dos componentes da solução, incluindo seus softwares e firmwares, já disponibilizados publicamente pelo fabricante da solução.').
clause_of('c159_2022_et_00081','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',81,'8.2.7. instalar atualizações de versões ou releases dos componentes da solução, incluindo seus softwares e firmwares, já disponibilizados publicamente pelo fabricante da solução.').
et_source_item('et_ocs_159_2022',81,'8.2.7').
et_source_location('et_ocs_159_2022',81,pages([31])).
et_specification('et_ocs_159_2022',81,'storage_hardware_support','documented_item','8.2.7. instalar atualizações de versões ou releases dos componentes da solução, incluindo seus softwares e firmwares, já disponibilizados publicamente pelo fabricante da solução.').
et_provenance('c159_2022_et_00081','et_ocs_159_2022',paragraphs([81])).
et_provenance_page('c159_2022_et_00081','et_ocs_159_2022',pages([31])).
et_clause_scope('c159_2022_et_00081','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00082','ET 8.2.8','8.2.8. caso seja necessária a substituição do equipamento ou de algum de seus componentes, a CONTRATADA poderá utilizar elementos de reposição novos ou recondicionados, com características iguais ou superiores, dentro do tempo de resposta estabelecido.').
clause_of('c159_2022_et_00082','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',82,'8.2.8. caso seja necessária a substituição do equipamento ou de algum de seus componentes, a CONTRATADA poderá utilizar elementos de reposição novos ou recondicionados, com características iguais ou superiores, dentro do tempo de resposta estabelecido.').
et_source_item('et_ocs_159_2022',82,'8.2.8').
et_source_location('et_ocs_159_2022',82,pages([31])).
et_specification('et_ocs_159_2022',82,'storage_hardware_support','documented_item','8.2.8. caso seja necessária a substituição do equipamento ou de algum de seus componentes, a CONTRATADA poderá utilizar elementos de reposição novos ou recondicionados, com características iguais ou superiores, dentro do tempo de resposta estabelecido.').
et_provenance('c159_2022_et_00082','et_ocs_159_2022',paragraphs([82])).
et_provenance_page('c159_2022_et_00082','et_ocs_159_2022',pages([31])).
et_clause_scope('c159_2022_et_00082','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00083','ET 8.3','8.3. O serviço de suporte técnico deverá funcionar em regime de 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana (24 x 7) para chamadas de manutenção, inclusive em feriados e fins de semana.').
clause_of('c159_2022_et_00083','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',83,'8.3. O serviço de suporte técnico deverá funcionar em regime de 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana (24 x 7) para chamadas de manutenção, inclusive em feriados e fins de semana.').
et_source_item('et_ocs_159_2022',83,'8.3').
et_source_location('et_ocs_159_2022',83,pages([31])).
et_specification('et_ocs_159_2022',83,'storage_hardware_support','documented_item','8.3. O serviço de suporte técnico deverá funcionar em regime de 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana (24 x 7) para chamadas de manutenção, inclusive em feriados e fins de semana.').
et_provenance('c159_2022_et_00083','et_ocs_159_2022',paragraphs([83])).
et_provenance_page('c159_2022_et_00083','et_ocs_159_2022',pages([31])).
et_clause_scope('c159_2022_et_00083','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00084','ET 8.4','8.4. O serviço de suporte técnico deverá ser on site, ou seja, deve ser possível que um técnico da CONTRATADA seja deslocado às dependências do BNDES descritas no item 2 a fim de resolver o problema dentro do máximo prazo estipulado no nível mínimo de serviço na seção 9, a qualquer hora do dia.').
clause_of('c159_2022_et_00084','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',84,'8.4. O serviço de suporte técnico deverá ser on site, ou seja, deve ser possível que um técnico da CONTRATADA seja deslocado às dependências do BNDES descritas no item 2 a fim de resolver o problema dentro do máximo prazo estipulado no nível mínimo de serviço na seção 9, a qualquer hora do dia.').
et_source_item('et_ocs_159_2022',84,'8.4').
et_source_location('et_ocs_159_2022',84,pages([31])).
et_specification('et_ocs_159_2022',84,'storage_hardware_support','documented_item','8.4. O serviço de suporte técnico deverá ser on site, ou seja, deve ser possível que um técnico da CONTRATADA seja deslocado às dependências do BNDES descritas no item 2 a fim de resolver o problema dentro do máximo prazo estipulado no nível mínimo de serviço na seção 9, a qualquer hora do dia.').
et_provenance('c159_2022_et_00084','et_ocs_159_2022',paragraphs([84])).
et_provenance_page('c159_2022_et_00084','et_ocs_159_2022',pages([31])).
et_clause_scope('c159_2022_et_00084','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00085','ET 8.5','8.5. O BNDES poderá, durante a vigência do contrato, realizar a movimentação dos equipamentos, parcialmente ou em sua totalidade, para outra localidade conforme previsto no item 2 e seus subitens, sem que com isso haja qualquer descontinuidade dos serviços de suporte técnico.').
clause_of('c159_2022_et_00085','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',85,'8.5. O BNDES poderá, durante a vigência do contrato, realizar a movimentação dos equipamentos, parcialmente ou em sua totalidade, para outra localidade conforme previsto no item 2 e seus subitens, sem que com isso haja qualquer descontinuidade dos serviços de suporte técnico.').
et_source_item('et_ocs_159_2022',85,'8.5').
et_source_location('et_ocs_159_2022',85,pages([31])).
et_specification('et_ocs_159_2022',85,'storage_hardware_support','documented_item','8.5. O BNDES poderá, durante a vigência do contrato, realizar a movimentação dos equipamentos, parcialmente ou em sua totalidade, para outra localidade conforme previsto no item 2 e seus subitens, sem que com isso haja qualquer descontinuidade dos serviços de suporte técnico.').
et_provenance('c159_2022_et_00085','et_ocs_159_2022',paragraphs([85])).
et_provenance_page('c159_2022_et_00085','et_ocs_159_2022',pages([31])).
et_clause_scope('c159_2022_et_00085','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00086','ET 8.5.1','8.5.1. O procedimento de movimentação dos equipamentos entre localidades não está abrangido pelo objeto desta licitação.').
clause_of('c159_2022_et_00086','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',86,'8.5.1. O procedimento de movimentação dos equipamentos entre localidades não está abrangido pelo objeto desta licitação.').
et_source_item('et_ocs_159_2022',86,'8.5.1').
et_source_location('et_ocs_159_2022',86,pages([32])).
et_specification('et_ocs_159_2022',86,'storage_hardware_support','documented_item','8.5.1. O procedimento de movimentação dos equipamentos entre localidades não está abrangido pelo objeto desta licitação.').
et_provenance('c159_2022_et_00086','et_ocs_159_2022',paragraphs([86])).
et_provenance_page('c159_2022_et_00086','et_ocs_159_2022',pages([32])).
et_clause_scope('c159_2022_et_00086','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00087','ET 8.5.2','8.5.2. O BNDES irá comunicar a movimentação em questão à CONTRATADA com antecedência mínima de 48 (quarenta e oito) horas, a qual deverá executar uma lista de verificação das condições do equipamento antes e após a movimentação, de acordo com as recomendações do fabricante, de forma a certificar sua integridade.').
clause_of('c159_2022_et_00087','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',87,'8.5.2. O BNDES irá comunicar a movimentação em questão à CONTRATADA com antecedência mínima de 48 (quarenta e oito) horas, a qual deverá executar uma lista de verificação das condições do equipamento antes e após a movimentação, de acordo com as recomendações do fabricante, de forma a certificar sua integridade.').
et_source_item('et_ocs_159_2022',87,'8.5.2').
et_source_location('et_ocs_159_2022',87,pages([32])).
et_specification('et_ocs_159_2022',87,'storage_hardware_support','documented_item','8.5.2. O BNDES irá comunicar a movimentação em questão à CONTRATADA com antecedência mínima de 48 (quarenta e oito) horas, a qual deverá executar uma lista de verificação das condições do equipamento antes e após a movimentação, de acordo com as recomendações do fabricante, de forma a certificar sua integridade.').
et_provenance('c159_2022_et_00087','et_ocs_159_2022',paragraphs([87])).
et_provenance_page('c159_2022_et_00087','et_ocs_159_2022',pages([32])).
et_clause_scope('c159_2022_et_00087','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00088','ET 8.5.3','8.5.3. Eventuais falhas apuradas na lista de verificação, decorrentes da movimentação do equipamento, serão tratadas pela empresa responsável pelo processo de movimentação.').
clause_of('c159_2022_et_00088','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',88,'8.5.3. Eventuais falhas apuradas na lista de verificação, decorrentes da movimentação do equipamento, serão tratadas pela empresa responsável pelo processo de movimentação.').
et_source_item('et_ocs_159_2022',88,'8.5.3').
et_source_location('et_ocs_159_2022',88,pages([32])).
et_specification('et_ocs_159_2022',88,'storage_hardware_support','documented_item','8.5.3. Eventuais falhas apuradas na lista de verificação, decorrentes da movimentação do equipamento, serão tratadas pela empresa responsável pelo processo de movimentação.').
et_provenance('c159_2022_et_00088','et_ocs_159_2022',paragraphs([88])).
et_provenance_page('c159_2022_et_00088','et_ocs_159_2022',pages([32])).
et_clause_scope('c159_2022_et_00088','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00089','ET 8.6','8.6. A CONTRATADA deverá fornecer lista de todos os dados necessários para abertura de chamados técnicos, assim como um número telefônico tipo “0800” (tarifação reversa), ou outro que permita ligação local a partir do Rio de Janeiro, para a abertura dos chamados de suporte técnico.').
clause_of('c159_2022_et_00089','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',89,'8.6. A CONTRATADA deverá fornecer lista de todos os dados necessários para abertura de chamados técnicos, assim como um número telefônico tipo “0800” (tarifação reversa), ou outro que permita ligação local a partir do Rio de Janeiro, para a abertura dos chamados de suporte técnico.').
et_source_item('et_ocs_159_2022',89,'8.6').
et_source_location('et_ocs_159_2022',89,pages([32])).
et_specification('et_ocs_159_2022',89,'storage_hardware_support','documented_item','8.6. A CONTRATADA deverá fornecer lista de todos os dados necessários para abertura de chamados técnicos, assim como um número telefônico tipo “0800” (tarifação reversa), ou outro que permita ligação local a partir do Rio de Janeiro, para a abertura dos chamados de suporte técnico.').
et_provenance('c159_2022_et_00089','et_ocs_159_2022',paragraphs([89])).
et_provenance_page('c159_2022_et_00089','et_ocs_159_2022',pages([32])).
et_clause_scope('c159_2022_et_00089','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00090','ET 8.7','8.7. Todos os chamados abertos como parte desse serviço deverão ser registrados pela CONTRATADA e enviados mensalmente ao BNDES em uma planilha onde conste no mínimo:').
clause_of('c159_2022_et_00090','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',90,'8.7. Todos os chamados abertos como parte desse serviço deverão ser registrados pela CONTRATADA e enviados mensalmente ao BNDES em uma planilha onde conste no mínimo:').
et_source_item('et_ocs_159_2022',90,'8.7').
et_source_location('et_ocs_159_2022',90,pages([32])).
et_specification('et_ocs_159_2022',90,'storage_hardware_support','documented_item','8.7. Todos os chamados abertos como parte desse serviço deverão ser registrados pela CONTRATADA e enviados mensalmente ao BNDES em uma planilha onde conste no mínimo:').
et_provenance('c159_2022_et_00090','et_ocs_159_2022',paragraphs([90])).
et_provenance_page('c159_2022_et_00090','et_ocs_159_2022',pages([32])).
et_clause_scope('c159_2022_et_00090','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00091','ET 8.7.1','8.7.1. data e hora em que ocorreu o problema;').
clause_of('c159_2022_et_00091','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',91,'8.7.1. data e hora em que ocorreu o problema;').
et_source_item('et_ocs_159_2022',91,'8.7.1').
et_source_location('et_ocs_159_2022',91,pages([32])).
et_specification('et_ocs_159_2022',91,'storage_hardware_support','documented_item','8.7.1. data e hora em que ocorreu o problema;').
et_provenance('c159_2022_et_00091','et_ocs_159_2022',paragraphs([91])).
et_provenance_page('c159_2022_et_00091','et_ocs_159_2022',pages([32])).
et_clause_scope('c159_2022_et_00091','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00092','ET 8.7.2','8.7.2. data e hora da abertura do chamado;').
clause_of('c159_2022_et_00092','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',92,'8.7.2. data e hora da abertura do chamado;').
et_source_item('et_ocs_159_2022',92,'8.7.2').
et_source_location('et_ocs_159_2022',92,pages([32])).
et_specification('et_ocs_159_2022',92,'storage_hardware_support','documented_item','8.7.2. data e hora da abertura do chamado;').
et_provenance('c159_2022_et_00092','et_ocs_159_2022',paragraphs([92])).
et_provenance_page('c159_2022_et_00092','et_ocs_159_2022',pages([32])).
et_clause_scope('c159_2022_et_00092','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00093','ET 8.7.3','8.7.3. classificação da gravidade do problema;').
clause_of('c159_2022_et_00093','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',93,'8.7.3. classificação da gravidade do problema;').
et_source_item('et_ocs_159_2022',93,'8.7.3').
et_source_location('et_ocs_159_2022',93,pages([32])).
et_specification('et_ocs_159_2022',93,'storage_hardware_support','documented_item','8.7.3. classificação da gravidade do problema;').
et_provenance('c159_2022_et_00093','et_ocs_159_2022',paragraphs([93])).
et_provenance_page('c159_2022_et_00093','et_ocs_159_2022',pages([32])).
et_clause_scope('c159_2022_et_00093','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00094','ET 8.7.4','8.7.4. descrição do problema;').
clause_of('c159_2022_et_00094','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',94,'8.7.4. descrição do problema;').
et_source_item('et_ocs_159_2022',94,'8.7.4').
et_source_location('et_ocs_159_2022',94,pages([32])).
et_specification('et_ocs_159_2022',94,'storage_hardware_support','documented_item','8.7.4. descrição do problema;').
et_provenance('c159_2022_et_00094','et_ocs_159_2022',paragraphs([94])).
et_provenance_page('c159_2022_et_00094','et_ocs_159_2022',pages([32])).
et_clause_scope('c159_2022_et_00094','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00095','ET 8.7.5','8.7.5. componentes afetados (quantidade e descrição);').
clause_of('c159_2022_et_00095','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',95,'8.7.5. componentes afetados (quantidade e descrição);').
et_source_item('et_ocs_159_2022',95,'8.7.5').
et_source_location('et_ocs_159_2022',95,pages([32])).
et_specification('et_ocs_159_2022',95,'storage_hardware_support','documented_item','8.7.5. componentes afetados (quantidade e descrição);').
et_provenance('c159_2022_et_00095','et_ocs_159_2022',paragraphs([95])).
et_provenance_page('c159_2022_et_00095','et_ocs_159_2022',pages([32])).
et_clause_scope('c159_2022_et_00095','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00096','ET 8.7.6','8.7.6. custo estimado da substituição (peças e mão de obra);').
clause_of('c159_2022_et_00096','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',96,'8.7.6. custo estimado da substituição (peças e mão de obra);').
et_source_item('et_ocs_159_2022',96,'8.7.6').
et_source_location('et_ocs_159_2022',96,pages([32])).
et_specification('et_ocs_159_2022',96,'storage_hardware_support','documented_item','8.7.6. custo estimado da substituição (peças e mão de obra);').
et_provenance('c159_2022_et_00096','et_ocs_159_2022',paragraphs([96])).
et_provenance_page('c159_2022_et_00096','et_ocs_159_2022',pages([32])).
et_clause_scope('c159_2022_et_00096','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00097','ET 8.7.7','8.7.7. componentes trocados, se houver (quantidade e descrição);').
clause_of('c159_2022_et_00097','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',97,'8.7.7. componentes trocados, se houver (quantidade e descrição);').
et_source_item('et_ocs_159_2022',97,'8.7.7').
et_source_location('et_ocs_159_2022',97,pages([32])).
et_specification('et_ocs_159_2022',97,'storage_hardware_support','documented_item','8.7.7. componentes trocados, se houver (quantidade e descrição);').
et_provenance('c159_2022_et_00097','et_ocs_159_2022',paragraphs([97])).
et_provenance_page('c159_2022_et_00097','et_ocs_159_2022',pages([32])).
et_clause_scope('c159_2022_et_00097','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00098','ET 8.7.8','8.7.8. data e hora da resolução do problema (fechamento do chamado).').
clause_of('c159_2022_et_00098','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',98,'8.7.8. data e hora da resolução do problema (fechamento do chamado).').
et_source_item('et_ocs_159_2022',98,'8.7.8').
et_source_location('et_ocs_159_2022',98,pages([32])).
et_specification('et_ocs_159_2022',98,'storage_hardware_support','documented_item','8.7.8. data e hora da resolução do problema (fechamento do chamado).').
et_provenance('c159_2022_et_00098','et_ocs_159_2022',paragraphs([98])).
et_provenance_page('c159_2022_et_00098','et_ocs_159_2022',pages([32])).
et_clause_scope('c159_2022_et_00098','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00099','ET 8.8','8.8. Essa planilha será validada pelo BNDES. Caso haja divergências, o BNDES irá notificar a CONTRATADA para retificar a planilha.').
clause_of('c159_2022_et_00099','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',99,'8.8. Essa planilha será validada pelo BNDES. Caso haja divergências, o BNDES irá notificar a CONTRATADA para retificar a planilha.').
et_source_item('et_ocs_159_2022',99,'8.8').
et_source_location('et_ocs_159_2022',99,pages([32])).
et_specification('et_ocs_159_2022',99,'storage_hardware_support','documented_item','8.8. Essa planilha será validada pelo BNDES. Caso haja divergências, o BNDES irá notificar a CONTRATADA para retificar a planilha.').
et_provenance('c159_2022_et_00099','et_ocs_159_2022',paragraphs([99])).
et_provenance_page('c159_2022_et_00099','et_ocs_159_2022',pages([32])).
et_clause_scope('c159_2022_et_00099','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00100','ET 8.9','8.9. Essa planilha será utilizada para o acompanhamento dos níveis mínimos de serviço.').
clause_of('c159_2022_et_00100','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',100,'8.9. Essa planilha será utilizada para o acompanhamento dos níveis mínimos de serviço.').
et_source_item('et_ocs_159_2022',100,'8.9').
et_source_location('et_ocs_159_2022',100,pages([32])).
et_specification('et_ocs_159_2022',100,'storage_hardware_support','documented_item','8.9. Essa planilha será utilizada para o acompanhamento dos níveis mínimos de serviço.').
et_provenance('c159_2022_et_00100','et_ocs_159_2022',paragraphs([100])).
et_provenance_page('c159_2022_et_00100','et_ocs_159_2022',pages([32])).
et_clause_scope('c159_2022_et_00100','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00101','ET 8.10','8.10. Serviço automático de suporte técnico - CALL HOME').
clause_of('c159_2022_et_00101','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',101,'8.10. Serviço automático de suporte técnico - CALL HOME').
et_source_item('et_ocs_159_2022',101,'8.10').
et_source_location('et_ocs_159_2022',101,pages([32])).
et_specification('et_ocs_159_2022',101,'storage_hardware_support','documented_item','8.10. Serviço automático de suporte técnico - CALL HOME').
et_provenance('c159_2022_et_00101','et_ocs_159_2022',paragraphs([101])).
et_provenance_page('c159_2022_et_00101','et_ocs_159_2022',pages([32])).
et_clause_scope('c159_2022_et_00101','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00102','ET 8.10.1','8.10.1. O serviço de acionamento automático de suporte técnico (call home) se aplica ao objeto desta especificação.').
clause_of('c159_2022_et_00102','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',102,'8.10.1. O serviço de acionamento automático de suporte técnico (call home) se aplica ao objeto desta especificação.').
et_source_item('et_ocs_159_2022',102,'8.10.1').
et_source_location('et_ocs_159_2022',102,pages([32])).
et_specification('et_ocs_159_2022',102,'storage_hardware_support','documented_item','8.10.1. O serviço de acionamento automático de suporte técnico (call home) se aplica ao objeto desta especificação.').
et_provenance('c159_2022_et_00102','et_ocs_159_2022',paragraphs([102])).
et_provenance_page('c159_2022_et_00102','et_ocs_159_2022',pages([32])).
et_clause_scope('c159_2022_et_00102','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00103','ET 8.10.2','8.10.2. O software Storwize é utilizado para implementar o Serviço de Acionamento Automático de suporte técnico.').
clause_of('c159_2022_et_00103','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',103,'8.10.2. O software Storwize é utilizado para implementar o Serviço de Acionamento Automático de suporte técnico.').
et_source_item('et_ocs_159_2022',103,'8.10.2').
et_source_location('et_ocs_159_2022',103,pages([32])).
et_specification('et_ocs_159_2022',103,'storage_hardware_support','documented_item','8.10.2. O software Storwize é utilizado para implementar o Serviço de Acionamento Automático de suporte técnico.').
et_provenance('c159_2022_et_00103','et_ocs_159_2022',paragraphs([103])).
et_provenance_page('c159_2022_et_00103','et_ocs_159_2022',pages([32])).
et_clause_scope('c159_2022_et_00103','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00104','ET 8.10.3','8.10.3. O software de Administração dos DAS deve permitir monitorar os dispositivos, possibilitando prevenção de falhas e permitindo envio de alertas a um console remoto de administração de rede, como também a endereços de e-mail previamente especificados.').
clause_of('c159_2022_et_00104','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',104,'8.10.3. O software de Administração dos DAS deve permitir monitorar os dispositivos, possibilitando prevenção de falhas e permitindo envio de alertas a um console remoto de administração de rede, como também a endereços de e-mail previamente especificados.').
et_source_item('et_ocs_159_2022',104,'8.10.3').
et_source_location('et_ocs_159_2022',104,pages([32])).
et_specification('et_ocs_159_2022',104,'storage_hardware_support','documented_item','8.10.3. O software de Administração dos DAS deve permitir monitorar os dispositivos, possibilitando prevenção de falhas e permitindo envio de alertas a um console remoto de administração de rede, como também a endereços de e-mail previamente especificados.').
et_provenance('c159_2022_et_00104','et_ocs_159_2022',paragraphs([104])).
et_provenance_page('c159_2022_et_00104','et_ocs_159_2022',pages([32])).
et_clause_scope('c159_2022_et_00104','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00105','ET 8.10.4','8.10.4. O software de Administração deve ser configurado para que o Serviço de Acionamento Automático de suporte técnico (call home) seja direcionado para a CONTRADA.').
clause_of('c159_2022_et_00105','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',105,'8.10.4. O software de Administração deve ser configurado para que o Serviço de Acionamento Automático de suporte técnico (call home) seja direcionado para a CONTRADA.').
et_source_item('et_ocs_159_2022',105,'8.10.4').
et_source_location('et_ocs_159_2022',105,pages([33])).
et_specification('et_ocs_159_2022',105,'storage_hardware_support','documented_item','8.10.4. O software de Administração deve ser configurado para que o Serviço de Acionamento Automático de suporte técnico (call home) seja direcionado para a CONTRADA.').
et_provenance('c159_2022_et_00105','et_ocs_159_2022',paragraphs([105])).
et_provenance_page('c159_2022_et_00105','et_ocs_159_2022',pages([33])).
et_clause_scope('c159_2022_et_00105','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00106','ET 8.10.5','8.10.5. O Serviço de Acionamento Automático de suporte técnico (call home) deve ser capaz de abrir chamados de suporte técnico de forma automática quando forem detectadas falhas ou condição de pré-falha em componentes dos equipamentos de armazenamento, através de conexão com a Internet disponibilizada através da rede do BNDES.').
clause_of('c159_2022_et_00106','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',106,'8.10.5. O Serviço de Acionamento Automático de suporte técnico (call home) deve ser capaz de abrir chamados de suporte técnico de forma automática quando forem detectadas falhas ou condição de pré-falha em componentes dos equipamentos de armazenamento, através de conexão com a Internet disponibilizada através da rede do BNDES.').
et_source_item('et_ocs_159_2022',106,'8.10.5').
et_source_location('et_ocs_159_2022',106,pages([33])).
et_specification('et_ocs_159_2022',106,'storage_hardware_support','documented_item','8.10.5. O Serviço de Acionamento Automático de suporte técnico (call home) deve ser capaz de abrir chamados de suporte técnico de forma automática quando forem detectadas falhas ou condição de pré-falha em componentes dos equipamentos de armazenamento, através de conexão com a Internet disponibilizada através da rede do BNDES.').
et_provenance('c159_2022_et_00106','et_ocs_159_2022',paragraphs([106])).
et_provenance_page('c159_2022_et_00106','et_ocs_159_2022',pages([33])).
et_clause_scope('c159_2022_et_00106','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00107','ET 8.10.6','8.10.6. Os chamados técnicos oriundos de acionamento automático de suporte técnico estão sujeitos aos mesmos prazos e demais obrigações relativas aos chamados técnicos abertos pela equipe do BNDES, especificados no item 8 e seus subitens.').
clause_of('c159_2022_et_00107','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',107,'8.10.6. Os chamados técnicos oriundos de acionamento automático de suporte técnico estão sujeitos aos mesmos prazos e demais obrigações relativas aos chamados técnicos abertos pela equipe do BNDES, especificados no item 8 e seus subitens.').
et_source_item('et_ocs_159_2022',107,'8.10.6').
et_source_location('et_ocs_159_2022',107,pages([33])).
et_specification('et_ocs_159_2022',107,'storage_hardware_support','documented_item','8.10.6. Os chamados técnicos oriundos de acionamento automático de suporte técnico estão sujeitos aos mesmos prazos e demais obrigações relativas aos chamados técnicos abertos pela equipe do BNDES, especificados no item 8 e seus subitens.').
et_provenance('c159_2022_et_00107','et_ocs_159_2022',paragraphs([107])).
et_provenance_page('c159_2022_et_00107','et_ocs_159_2022',pages([33])).
et_clause_scope('c159_2022_et_00107','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00108','ET 8.10.7','8.10.7. O serviço de Acionamento Automático de suporte técnico (call home) deve ser prestado durante toda a vigência do CONTRATO. Este serviço deve ser prestado em regime de 24 horas por 7 dias (24 x 7), inclusive em feriados e finais de semana.').
clause_of('c159_2022_et_00108','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',108,'8.10.7. O serviço de Acionamento Automático de suporte técnico (call home) deve ser prestado durante toda a vigência do CONTRATO. Este serviço deve ser prestado em regime de 24 horas por 7 dias (24 x 7), inclusive em feriados e finais de semana.').
et_source_item('et_ocs_159_2022',108,'8.10.7').
et_source_location('et_ocs_159_2022',108,pages([33])).
et_specification('et_ocs_159_2022',108,'storage_hardware_support','documented_item','8.10.7. O serviço de Acionamento Automático de suporte técnico (call home) deve ser prestado durante toda a vigência do CONTRATO. Este serviço deve ser prestado em regime de 24 horas por 7 dias (24 x 7), inclusive em feriados e finais de semana.').
et_provenance('c159_2022_et_00108','et_ocs_159_2022',paragraphs([108])).
et_provenance_page('c159_2022_et_00108','et_ocs_159_2022',pages([33])).
et_clause_scope('c159_2022_et_00108','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00109','ET 8.10.8','8.10.8. A CONTRATADA será responsável pelo call home, durante o prazo de vigência do contrato.').
clause_of('c159_2022_et_00109','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',109,'8.10.8. A CONTRATADA será responsável pelo call home, durante o prazo de vigência do contrato.').
et_source_item('et_ocs_159_2022',109,'8.10.8').
et_source_location('et_ocs_159_2022',109,pages([33])).
et_specification('et_ocs_159_2022',109,'storage_hardware_support','documented_item','8.10.8. A CONTRATADA será responsável pelo call home, durante o prazo de vigência do contrato.').
et_provenance('c159_2022_et_00109','et_ocs_159_2022',paragraphs([109])).
et_provenance_page('c159_2022_et_00109','et_ocs_159_2022',pages([33])).
et_clause_scope('c159_2022_et_00109','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00110','ET 8.10.9','8.10.9. O BNDES deverá ser imediatamente comunicado sobre a descoberta de erros (bugs) nos softwares componentes da solução de call home durante toda a vigência do contrato. A descrição destes erros e seus possíveis impactos devem ser divulgados para o BNDES.').
clause_of('c159_2022_et_00110','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',110,'8.10.9. O BNDES deverá ser imediatamente comunicado sobre a descoberta de erros (bugs) nos softwares componentes da solução de call home durante toda a vigência do contrato. A descrição destes erros e seus possíveis impactos devem ser divulgados para o BNDES.').
et_source_item('et_ocs_159_2022',110,'8.10.9').
et_source_location('et_ocs_159_2022',110,pages([33])).
et_specification('et_ocs_159_2022',110,'storage_hardware_support','documented_item','8.10.9. O BNDES deverá ser imediatamente comunicado sobre a descoberta de erros (bugs) nos softwares componentes da solução de call home durante toda a vigência do contrato. A descrição destes erros e seus possíveis impactos devem ser divulgados para o BNDES.').
et_provenance('c159_2022_et_00110','et_ocs_159_2022',paragraphs([110])).
et_provenance_page('c159_2022_et_00110','et_ocs_159_2022',pages([33])).
et_clause_scope('c159_2022_et_00110','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00111','ET 8.10.10','8.10.10. A funcionalidade de acionamento automático via call home deverá ser prestada exclusivamente na modalidade via Internet.').
clause_of('c159_2022_et_00111','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',111,'8.10.10. A funcionalidade de acionamento automático via call home deverá ser prestada exclusivamente na modalidade via Internet.').
et_source_item('et_ocs_159_2022',111,'8.10.10').
et_source_location('et_ocs_159_2022',111,pages([33])).
et_specification('et_ocs_159_2022',111,'storage_hardware_support','documented_item','8.10.10. A funcionalidade de acionamento automático via call home deverá ser prestada exclusivamente na modalidade via Internet.').
et_provenance('c159_2022_et_00111','et_ocs_159_2022',paragraphs([111])).
et_provenance_page('c159_2022_et_00111','et_ocs_159_2022',pages([33])).
et_clause_scope('c159_2022_et_00111','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00112','ET 8.10.11','8.10.11. A CONTRATADA deverá fornecer ao BNDES um mecanismo de monitoração remoto do funcionamento do sistema de call home.').
clause_of('c159_2022_et_00112','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',112,'8.10.11. A CONTRATADA deverá fornecer ao BNDES um mecanismo de monitoração remoto do funcionamento do sistema de call home.').
et_source_item('et_ocs_159_2022',112,'8.10.11').
et_source_location('et_ocs_159_2022',112,pages([33])).
et_specification('et_ocs_159_2022',112,'storage_hardware_support','documented_item','8.10.11. A CONTRATADA deverá fornecer ao BNDES um mecanismo de monitoração remoto do funcionamento do sistema de call home.').
et_provenance('c159_2022_et_00112','et_ocs_159_2022',paragraphs([112])).
et_provenance_page('c159_2022_et_00112','et_ocs_159_2022',pages([33])).
et_clause_scope('c159_2022_et_00112','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00113','ET 9','9. ACORDO DE NÍVEIS DE SERVIÇO E AJUSTES DE PAGAMENTO').
clause_of('c159_2022_et_00113','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',113,'9. ACORDO DE NÍVEIS DE SERVIÇO E AJUSTES DE PAGAMENTO').
et_source_item('et_ocs_159_2022',113,'9').
et_source_location('et_ocs_159_2022',113,pages([33])).
et_specification('et_ocs_159_2022',113,'storage_hardware_support','documented_item','9. ACORDO DE NÍVEIS DE SERVIÇO E AJUSTES DE PAGAMENTO').
et_provenance('c159_2022_et_00113','et_ocs_159_2022',paragraphs([113])).
et_provenance_page('c159_2022_et_00113','et_ocs_159_2022',pages([33])).
et_clause_scope('c159_2022_et_00113','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00114','ET 9.1','9.1. O Serviço de suporte técnico deve observar os seguintes critérios de níveis de serviço:').
clause_of('c159_2022_et_00114','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',114,'9.1. O Serviço de suporte técnico deve observar os seguintes critérios de níveis de serviço:').
et_source_item('et_ocs_159_2022',114,'9.1').
et_source_location('et_ocs_159_2022',114,pages([33])).
et_specification('et_ocs_159_2022',114,'storage_hardware_support','documented_item','9.1. O Serviço de suporte técnico deve observar os seguintes critérios de níveis de serviço:').
et_provenance('c159_2022_et_00114','et_ocs_159_2022',paragraphs([114])).
et_provenance_page('c159_2022_et_00114','et_ocs_159_2022',pages([33])).
et_clause_scope('c159_2022_et_00114','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00115','ET 9.1.1','9.1.1. Manutenção corretiva dos equipamentos, com tempo de início de atendimento de até 4 (quatro) horas corridas e tempo de resolução de até 24 (vinte e quatro) horas corridas após a comunicação formal do BNDES, por meio de telefone ou e-mail;').
clause_of('c159_2022_et_00115','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',115,'9.1.1. Manutenção corretiva dos equipamentos, com tempo de início de atendimento de até 4 (quatro) horas corridas e tempo de resolução de até 24 (vinte e quatro) horas corridas após a comunicação formal do BNDES, por meio de telefone ou e-mail;').
et_source_item('et_ocs_159_2022',115,'9.1.1').
et_source_location('et_ocs_159_2022',115,pages([33])).
et_specification('et_ocs_159_2022',115,'storage_hardware_support','documented_item','9.1.1. Manutenção corretiva dos equipamentos, com tempo de início de atendimento de até 4 (quatro) horas corridas e tempo de resolução de até 24 (vinte e quatro) horas corridas após a comunicação formal do BNDES, por meio de telefone ou e-mail;').
et_provenance('c159_2022_et_00115','et_ocs_159_2022',paragraphs([115])).
et_provenance_page('c159_2022_et_00115','et_ocs_159_2022',pages([33])).
et_clause_scope('c159_2022_et_00115','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00116','ET 9.1.2','9.1.2. Atendimento, para a resolução de problemas de operação e configuração dos equipamentos, com tempo de início de atendimento de até 4 (quatro) horas corridas e tempo de resolução de até 48 (quarenta e oito) horas corridas após a requisição formal do BNDES, por meio de telefone ou e-mail;').
clause_of('c159_2022_et_00116','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',116,'9.1.2. Atendimento, para a resolução de problemas de operação e configuração dos equipamentos, com tempo de início de atendimento de até 4 (quatro) horas corridas e tempo de resolução de até 48 (quarenta e oito) horas corridas após a requisição formal do BNDES, por meio de telefone ou e-mail;').
et_source_item('et_ocs_159_2022',116,'9.1.2').
et_source_location('et_ocs_159_2022',116,pages([33])).
et_specification('et_ocs_159_2022',116,'storage_hardware_support','documented_item','9.1.2. Atendimento, para a resolução de problemas de operação e configuração dos equipamentos, com tempo de início de atendimento de até 4 (quatro) horas corridas e tempo de resolução de até 48 (quarenta e oito) horas corridas após a requisição formal do BNDES, por meio de telefone ou e-mail;').
et_provenance('c159_2022_et_00116','et_ocs_159_2022',paragraphs([116])).
et_provenance_page('c159_2022_et_00116','et_ocs_159_2022',pages([33])).
et_clause_scope('c159_2022_et_00116','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00117','ET 9.1.3','9.1.3. Manutenção preventiva dos equipamentos, com tempo de início de atendimento de até 5 (cinco) dias úteis após a comunicação formal do BNDES, por meio de telefone ou e-mail;').
clause_of('c159_2022_et_00117','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',117,'9.1.3. Manutenção preventiva dos equipamentos, com tempo de início de atendimento de até 5 (cinco) dias úteis após a comunicação formal do BNDES, por meio de telefone ou e-mail;').
et_source_item('et_ocs_159_2022',117,'9.1.3').
et_source_location('et_ocs_159_2022',117,pages([33])).
et_specification('et_ocs_159_2022',117,'storage_hardware_support','documented_item','9.1.3. Manutenção preventiva dos equipamentos, com tempo de início de atendimento de até 5 (cinco) dias úteis após a comunicação formal do BNDES, por meio de telefone ou e-mail;').
et_provenance('c159_2022_et_00117','et_ocs_159_2022',paragraphs([117])).
et_provenance_page('c159_2022_et_00117','et_ocs_159_2022',pages([33])).
et_clause_scope('c159_2022_et_00117','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00118','ET 9.1.4','9.1.4. Tempos de atendimento (SLA service level agreement):').
clause_of('c159_2022_et_00118','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',118,'9.1.4. Tempos de atendimento (SLA service level agreement):').
et_source_item('et_ocs_159_2022',118,'9.1.4').
et_source_location('et_ocs_159_2022',118,pages([33])).
et_specification('et_ocs_159_2022',118,'storage_hardware_support','documented_item','9.1.4. Tempos de atendimento (SLA service level agreement):').
et_provenance('c159_2022_et_00118','et_ocs_159_2022',paragraphs([118])).
et_provenance_page('c159_2022_et_00118','et_ocs_159_2022',pages([33])).
et_clause_scope('c159_2022_et_00118','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00119','ET 9.1.4','Início de atendimento Tempo de resolução Manutenção Corretiva Até 4 (quatro) horas corridas Até 24 (vinte e quatro) horas corridas Problemas de operação e Até 4 (quatro) horas corridas Até 48 (quarenta e oito) horas configuração dos equipamentos corridas Manutenção preventiva Até 5 (cinco) dias úteis Até 20 (vinte) dias úteis').
clause_of('c159_2022_et_00119','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',119,'Início de atendimento Tempo de resolução Manutenção Corretiva Até 4 (quatro) horas corridas Até 24 (vinte e quatro) horas corridas Problemas de operação e Até 4 (quatro) horas corridas Até 48 (quarenta e oito) horas configuração dos equipamentos corridas Manutenção preventiva Até 5 (cinco) dias úteis Até 20 (vinte) dias úteis').
et_source_item('et_ocs_159_2022',119,'pagina_34').
et_source_location('et_ocs_159_2022',119,pages([34])).
et_specification('et_ocs_159_2022',119,'storage_hardware_support','documented_item','Início de atendimento Tempo de resolução Manutenção Corretiva Até 4 (quatro) horas corridas Até 24 (vinte e quatro) horas corridas Problemas de operação e Até 4 (quatro) horas corridas Até 48 (quarenta e oito) horas configuração dos equipamentos corridas Manutenção preventiva Até 5 (cinco) dias úteis Até 20 (vinte) dias úteis').
et_provenance('c159_2022_et_00119','et_ocs_159_2022',paragraphs([119])).
et_provenance_page('c159_2022_et_00119','et_ocs_159_2022',pages([34])).
et_clause_scope('c159_2022_et_00119','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00120','ET 9.2','9.2. O descumprimento dos prazos estabelecidos no item 9.1.4 sujeitará a CONTRATADA à redução de 2% do valor da fatura mensal do serviço de suporte técnico por hora corrida que exceda os prazos especificados, limitada ao valor máximo de 15 (quinze) horas corridas por chamado. Ultrapassado esse limite máximo de 15 (quinze) horas corridas, a CONTRATADA estará sujeita, além do ajuste de pagamento referente a esse limite, à aplicação das penalidades previstas no item 10.1. Início de atendimento Ajuste de pagamento Manutenção Corretiva Até 4 (quatro) horas corridas Redução de 2% do valor da Problemas de operação e Até 4 (quatro) horas corridas fatura mensal do serviço de configuração dos equipamentos suporte técnico por hora corrida Manutenção preventiva Até 5 (cinco) dias úteis de atraso. Tempo de resolução Ajuste de pagamento Manutenção Corretiva Até 24 (vinte e quatro) horas Redução de 2% do valor da corridas a partir do início do fatura mensal do serviço de atendimento suporte técnico por hora corrida Problemas de operação e Até 48 (quarenta e oito) horas de atraso. configuração dos equipamentos corridas a partir do início do atendimento Manutenção preventiva Até 20(vinte) dias úteis a partir do início do atendimento').
clause_of('c159_2022_et_00120','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',120,'9.2. O descumprimento dos prazos estabelecidos no item 9.1.4 sujeitará a CONTRATADA à redução de 2% do valor da fatura mensal do serviço de suporte técnico por hora corrida que exceda os prazos especificados, limitada ao valor máximo de 15 (quinze) horas corridas por chamado. Ultrapassado esse limite máximo de 15 (quinze) horas corridas, a CONTRATADA estará sujeita, além do ajuste de pagamento referente a esse limite, à aplicação das penalidades previstas no item 10.1. Início de atendimento Ajuste de pagamento Manutenção Corretiva Até 4 (quatro) horas corridas Redução de 2% do valor da Problemas de operação e Até 4 (quatro) horas corridas fatura mensal do serviço de configuração dos equipamentos suporte técnico por hora corrida Manutenção preventiva Até 5 (cinco) dias úteis de atraso. Tempo de resolução Ajuste de pagamento Manutenção Corretiva Até 24 (vinte e quatro) horas Redução de 2% do valor da corridas a partir do início do fatura mensal do serviço de atendimento suporte técnico por hora corrida Problemas de operação e Até 48 (quarenta e oito) horas de atraso. configuração dos equipamentos corridas a partir do início do atendimento Manutenção preventiva Até 20(vinte) dias úteis a partir do início do atendimento').
et_source_item('et_ocs_159_2022',120,'9.2').
et_source_location('et_ocs_159_2022',120,pages([34])).
et_specification('et_ocs_159_2022',120,'storage_hardware_support','documented_item','9.2. O descumprimento dos prazos estabelecidos no item 9.1.4 sujeitará a CONTRATADA à redução de 2% do valor da fatura mensal do serviço de suporte técnico por hora corrida que exceda os prazos especificados, limitada ao valor máximo de 15 (quinze) horas corridas por chamado. Ultrapassado esse limite máximo de 15 (quinze) horas corridas, a CONTRATADA estará sujeita, além do ajuste de pagamento referente a esse limite, à aplicação das penalidades previstas no item 10.1. Início de atendimento Ajuste de pagamento Manutenção Corretiva Até 4 (quatro) horas corridas Redução de 2% do valor da Problemas de operação e Até 4 (quatro) horas corridas fatura mensal do serviço de configuração dos equipamentos suporte técnico por hora corrida Manutenção preventiva Até 5 (cinco) dias úteis de atraso. Tempo de resolução Ajuste de pagamento Manutenção Corretiva Até 24 (vinte e quatro) horas Redução de 2% do valor da corridas a partir do início do fatura mensal do serviço de atendimento suporte técnico por hora corrida Problemas de operação e Até 48 (quarenta e oito) horas de atraso. configuração dos equipamentos corridas a partir do início do atendimento Manutenção preventiva Até 20(vinte) dias úteis a partir do início do atendimento').
et_provenance('c159_2022_et_00120','et_ocs_159_2022',paragraphs([120])).
et_provenance_page('c159_2022_et_00120','et_ocs_159_2022',pages([34])).
et_clause_scope('c159_2022_et_00120','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00121','ET 9.3','9.3. Os ajustes estabelecidos no item 9.2 serão comunicados à CONTRATADA pelo BNDES, antes da emissão da respectiva fatura.').
clause_of('c159_2022_et_00121','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',121,'9.3. Os ajustes estabelecidos no item 9.2 serão comunicados à CONTRATADA pelo BNDES, antes da emissão da respectiva fatura.').
et_source_item('et_ocs_159_2022',121,'9.3').
et_source_location('et_ocs_159_2022',121,pages([34])).
et_specification('et_ocs_159_2022',121,'storage_hardware_support','documented_item','9.3. Os ajustes estabelecidos no item 9.2 serão comunicados à CONTRATADA pelo BNDES, antes da emissão da respectiva fatura.').
et_provenance('c159_2022_et_00121','et_ocs_159_2022',paragraphs([121])).
et_provenance_page('c159_2022_et_00121','et_ocs_159_2022',pages([34])).
et_clause_scope('c159_2022_et_00121','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00122','ET 9.4','9.4. Os prazos máximos estipulados no item 9.1.4 poderão ser estendidos pelo Gestor do Contrato, desde que motivadamente e sendo devidamente registrado nos documentos de acompanhamento do contrato.').
clause_of('c159_2022_et_00122','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',122,'9.4. Os prazos máximos estipulados no item 9.1.4 poderão ser estendidos pelo Gestor do Contrato, desde que motivadamente e sendo devidamente registrado nos documentos de acompanhamento do contrato.').
et_source_item('et_ocs_159_2022',122,'9.4').
et_source_location('et_ocs_159_2022',122,pages([34])).
et_specification('et_ocs_159_2022',122,'storage_hardware_support','documented_item','9.4. Os prazos máximos estipulados no item 9.1.4 poderão ser estendidos pelo Gestor do Contrato, desde que motivadamente e sendo devidamente registrado nos documentos de acompanhamento do contrato.').
et_provenance('c159_2022_et_00122','et_ocs_159_2022',paragraphs([122])).
et_provenance_page('c159_2022_et_00122','et_ocs_159_2022',pages([34])).
et_clause_scope('c159_2022_et_00122','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00123','ET 9.5','9.5. A contagem do tempo de atendimento/resolução do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES.').
clause_of('c159_2022_et_00123','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',123,'9.5. A contagem do tempo de atendimento/resolução do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES.').
et_source_item('et_ocs_159_2022',123,'9.5').
et_source_location('et_ocs_159_2022',123,pages([34])).
et_specification('et_ocs_159_2022',123,'storage_hardware_support','documented_item','9.5. A contagem do tempo de atendimento/resolução do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES.').
et_provenance('c159_2022_et_00123','et_ocs_159_2022',paragraphs([123])).
et_provenance_page('c159_2022_et_00123','et_ocs_159_2022',pages([34])).
et_clause_scope('c159_2022_et_00123','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00124','ET 9.6','9.6. A extensão do tempo de atendimento do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA.').
clause_of('c159_2022_et_00124','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',124,'9.6. A extensão do tempo de atendimento do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA.').
et_source_item('et_ocs_159_2022',124,'9.6').
et_source_location('et_ocs_159_2022',124,pages([34])).
et_specification('et_ocs_159_2022',124,'storage_hardware_support','documented_item','9.6. A extensão do tempo de atendimento do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA.').
et_provenance('c159_2022_et_00124','et_ocs_159_2022',paragraphs([124])).
et_provenance_page('c159_2022_et_00124','et_ocs_159_2022',pages([34])).
et_clause_scope('c159_2022_et_00124','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00125','ET 9.7','9.7. O Gestor do Contrato também poderá alterar o nível de prioridade do chamado ou suspender a contagem dos prazos, nos casos em que entender que o serviço não se encontra degradado ou prejudicando as atividades do BNDES.').
clause_of('c159_2022_et_00125','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',125,'9.7. O Gestor do Contrato também poderá alterar o nível de prioridade do chamado ou suspender a contagem dos prazos, nos casos em que entender que o serviço não se encontra degradado ou prejudicando as atividades do BNDES.').
et_source_item('et_ocs_159_2022',125,'9.7').
et_source_location('et_ocs_159_2022',125,pages([34])).
et_specification('et_ocs_159_2022',125,'storage_hardware_support','documented_item','9.7. O Gestor do Contrato também poderá alterar o nível de prioridade do chamado ou suspender a contagem dos prazos, nos casos em que entender que o serviço não se encontra degradado ou prejudicando as atividades do BNDES.').
et_provenance('c159_2022_et_00125','et_ocs_159_2022',paragraphs([125])).
et_provenance_page('c159_2022_et_00125','et_ocs_159_2022',pages([34])).
et_clause_scope('c159_2022_et_00125','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00126','ET 9.7.1','9.7.1. Os descontos poderão ser efetuados na fatura mensal que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último mês de vigência do').
clause_of('c159_2022_et_00126','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',126,'9.7.1. Os descontos poderão ser efetuados na fatura mensal que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último mês de vigência do').
et_source_item('et_ocs_159_2022',126,'9.7.1').
et_source_location('et_ocs_159_2022',126,pages([34])).
et_specification('et_ocs_159_2022',126,'storage_hardware_support','documented_item','9.7.1. Os descontos poderão ser efetuados na fatura mensal que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último mês de vigência do').
et_provenance('c159_2022_et_00126','et_ocs_159_2022',paragraphs([126])).
et_provenance_page('c159_2022_et_00126','et_ocs_159_2022',pages([34])).
et_clause_scope('c159_2022_et_00126','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00127','ET 9.7.1','Contrato de prestação do serviço, quando o desconto deverá ser aplicado à fatura do mês de ocorrência da violação.').
clause_of('c159_2022_et_00127','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',127,'Contrato de prestação do serviço, quando o desconto deverá ser aplicado à fatura do mês de ocorrência da violação.').
et_source_item('et_ocs_159_2022',127,'pagina_35').
et_source_location('et_ocs_159_2022',127,pages([35])).
et_specification('et_ocs_159_2022',127,'storage_hardware_support','documented_item','Contrato de prestação do serviço, quando o desconto deverá ser aplicado à fatura do mês de ocorrência da violação.').
et_provenance('c159_2022_et_00127','et_ocs_159_2022',paragraphs([127])).
et_provenance_page('c159_2022_et_00127','et_ocs_159_2022',pages([35])).
et_clause_scope('c159_2022_et_00127','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00128','ET 10','10. PENALIDADES').
clause_of('c159_2022_et_00128','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',128,'10. PENALIDADES').
et_source_item('et_ocs_159_2022',128,'10').
et_source_location('et_ocs_159_2022',128,pages([35])).
et_specification('et_ocs_159_2022',128,'storage_hardware_support','documented_item','10. PENALIDADES').
et_provenance('c159_2022_et_00128','et_ocs_159_2022',paragraphs([128])).
et_provenance_page('c159_2022_et_00128','et_ocs_159_2022',pages([35])).
et_clause_scope('c159_2022_et_00128','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00129','ET 10.1','10.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais e / ou legais, sem motivo justificado, a(s) CONTRATADA(S) ficarão sujeitas às seguintes penalidades:').
clause_of('c159_2022_et_00129','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',129,'10.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais e / ou legais, sem motivo justificado, a(s) CONTRATADA(S) ficarão sujeitas às seguintes penalidades:').
et_source_item('et_ocs_159_2022',129,'10.1').
et_source_location('et_ocs_159_2022',129,pages([35])).
et_specification('et_ocs_159_2022',129,'storage_hardware_support','documented_item','10.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais e / ou legais, sem motivo justificado, a(s) CONTRATADA(S) ficarão sujeitas às seguintes penalidades:').
et_provenance('c159_2022_et_00129','et_ocs_159_2022',paragraphs([129])).
et_provenance_page('c159_2022_et_00129','et_ocs_159_2022',pages([35])).
et_clause_scope('c159_2022_et_00129','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00130','ET 10.1.1','10.1.1. Advertência;').
clause_of('c159_2022_et_00130','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',130,'10.1.1. Advertência;').
et_source_item('et_ocs_159_2022',130,'10.1.1').
et_source_location('et_ocs_159_2022',130,pages([35])).
et_specification('et_ocs_159_2022',130,'storage_hardware_support','documented_item','10.1.1. Advertência;').
et_provenance('c159_2022_et_00130','et_ocs_159_2022',paragraphs([130])).
et_provenance_page('c159_2022_et_00130','et_ocs_159_2022',pages([35])).
et_clause_scope('c159_2022_et_00130','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00131','ET 10.1.2','10.1.2. Multa de até 10% (dez por cento) sobre o valor global do Contrato, a critério da autoridade competente do BNDES, em razão de qualquer descumprimento das demais obrigações contratuais, não previstas nos itens acima; e').
clause_of('c159_2022_et_00131','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',131,'10.1.2. Multa de até 10% (dez por cento) sobre o valor global do Contrato, a critério da autoridade competente do BNDES, em razão de qualquer descumprimento das demais obrigações contratuais, não previstas nos itens acima; e').
et_source_item('et_ocs_159_2022',131,'10.1.2').
et_source_location('et_ocs_159_2022',131,pages([35])).
et_specification('et_ocs_159_2022',131,'storage_hardware_support','documented_item','10.1.2. Multa de até 10% (dez por cento) sobre o valor global do Contrato, a critério da autoridade competente do BNDES, em razão de qualquer descumprimento das demais obrigações contratuais, não previstas nos itens acima; e').
et_provenance('c159_2022_et_00131','et_ocs_159_2022',paragraphs([131])).
et_provenance_page('c159_2022_et_00131','et_ocs_159_2022',pages([35])).
et_clause_scope('c159_2022_et_00131','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00132','ET 10.1.3','10.1.3. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto na legislação, apurado em razão da natureza e gravidade da infração cometida.').
clause_of('c159_2022_et_00132','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',132,'10.1.3. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto na legislação, apurado em razão da natureza e gravidade da infração cometida.').
et_source_item('et_ocs_159_2022',132,'10.1.3').
et_source_location('et_ocs_159_2022',132,pages([35])).
et_specification('et_ocs_159_2022',132,'storage_hardware_support','documented_item','10.1.3. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto na legislação, apurado em razão da natureza e gravidade da infração cometida.').
et_provenance('c159_2022_et_00132','et_ocs_159_2022',paragraphs([132])).
et_provenance_page('c159_2022_et_00132','et_ocs_159_2022',pages([35])).
et_clause_scope('c159_2022_et_00132','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00133','ET 10.2','10.2. O valor da multa poderá ser descontado da nota fiscal ou de crédito existente no BNDES em relação à respectiva CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei.').
clause_of('c159_2022_et_00133','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',133,'10.2. O valor da multa poderá ser descontado da nota fiscal ou de crédito existente no BNDES em relação à respectiva CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei.').
et_source_item('et_ocs_159_2022',133,'10.2').
et_source_location('et_ocs_159_2022',133,pages([35])).
et_specification('et_ocs_159_2022',133,'storage_hardware_support','documented_item','10.2. O valor da multa poderá ser descontado da nota fiscal ou de crédito existente no BNDES em relação à respectiva CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei.').
et_provenance('c159_2022_et_00133','et_ocs_159_2022',paragraphs([133])).
et_provenance_page('c159_2022_et_00133','et_ocs_159_2022',pages([35])).
et_clause_scope('c159_2022_et_00133','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00134','ET 10.3','10.3. Em qualquer hipótese de aplicação de penalidades, serão assegurados à CONTRATADA em questão o contraditório e a ampla defesa.').
clause_of('c159_2022_et_00134','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',134,'10.3. Em qualquer hipótese de aplicação de penalidades, serão assegurados à CONTRATADA em questão o contraditório e a ampla defesa.').
et_source_item('et_ocs_159_2022',134,'10.3').
et_source_location('et_ocs_159_2022',134,pages([35])).
et_specification('et_ocs_159_2022',134,'storage_hardware_support','documented_item','10.3. Em qualquer hipótese de aplicação de penalidades, serão assegurados à CONTRATADA em questão o contraditório e a ampla defesa.').
et_provenance('c159_2022_et_00134','et_ocs_159_2022',paragraphs([134])).
et_provenance_page('c159_2022_et_00134','et_ocs_159_2022',pages([35])).
et_clause_scope('c159_2022_et_00134','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00135','ET 10.4','10.4. O somatório de todas as penalidades aplicadas em razão do item 10.1 acima estará limitado a 30% (trinta por cento) do valor global do Contrato durante toda a vigência contratual.').
clause_of('c159_2022_et_00135','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',135,'10.4. O somatório de todas as penalidades aplicadas em razão do item 10.1 acima estará limitado a 30% (trinta por cento) do valor global do Contrato durante toda a vigência contratual.').
et_source_item('et_ocs_159_2022',135,'10.4').
et_source_location('et_ocs_159_2022',135,pages([35])).
et_specification('et_ocs_159_2022',135,'storage_hardware_support','documented_item','10.4. O somatório de todas as penalidades aplicadas em razão do item 10.1 acima estará limitado a 30% (trinta por cento) do valor global do Contrato durante toda a vigência contratual.').
et_provenance('c159_2022_et_00135','et_ocs_159_2022',paragraphs([135])).
et_provenance_page('c159_2022_et_00135','et_ocs_159_2022',pages([35])).
et_clause_scope('c159_2022_et_00135','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00136','ET 10.5','10.5. A aplicação das sanções previstas não impede a rescisão unilateral do CONTRATO pelo BNDES, nas hipóteses legalmente previstas e conforme estabelecido no mesmo.').
clause_of('c159_2022_et_00136','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',136,'10.5. A aplicação das sanções previstas não impede a rescisão unilateral do CONTRATO pelo BNDES, nas hipóteses legalmente previstas e conforme estabelecido no mesmo.').
et_source_item('et_ocs_159_2022',136,'10.5').
et_source_location('et_ocs_159_2022',136,pages([35])).
et_specification('et_ocs_159_2022',136,'storage_hardware_support','documented_item','10.5. A aplicação das sanções previstas não impede a rescisão unilateral do CONTRATO pelo BNDES, nas hipóteses legalmente previstas e conforme estabelecido no mesmo.').
et_provenance('c159_2022_et_00136','et_ocs_159_2022',paragraphs([136])).
et_provenance_page('c159_2022_et_00136','et_ocs_159_2022',pages([35])).
et_clause_scope('c159_2022_et_00136','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00137','ET 11','11. PRAZO DE VIGÊNCIA DO CONTRATO').
clause_of('c159_2022_et_00137','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',137,'11. PRAZO DE VIGÊNCIA DO CONTRATO').
et_source_item('et_ocs_159_2022',137,'11').
et_source_location('et_ocs_159_2022',137,pages([35])).
et_specification('et_ocs_159_2022',137,'storage_hardware_support','documented_item','11. PRAZO DE VIGÊNCIA DO CONTRATO').
et_provenance('c159_2022_et_00137','et_ocs_159_2022',paragraphs([137])).
et_provenance_page('c159_2022_et_00137','et_ocs_159_2022',pages([35])).
et_clause_scope('c159_2022_et_00137','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00138','ET 11.1','11.1. A vigência do Contrato será de 24 (vinte e quatro) meses, contados a partir de 28/08/2022 ou da data de assinatura do contrato, o que ocorrer por último, com possibilidade de prorrogação até o limite legal de 60 meses.').
clause_of('c159_2022_et_00138','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',138,'11.1. A vigência do Contrato será de 24 (vinte e quatro) meses, contados a partir de 28/08/2022 ou da data de assinatura do contrato, o que ocorrer por último, com possibilidade de prorrogação até o limite legal de 60 meses.').
et_source_item('et_ocs_159_2022',138,'11.1').
et_source_location('et_ocs_159_2022',138,pages([35])).
et_specification('et_ocs_159_2022',138,'storage_hardware_support','documented_item','11.1. A vigência do Contrato será de 24 (vinte e quatro) meses, contados a partir de 28/08/2022 ou da data de assinatura do contrato, o que ocorrer por último, com possibilidade de prorrogação até o limite legal de 60 meses.').
et_provenance('c159_2022_et_00138','et_ocs_159_2022',paragraphs([138])).
et_provenance_page('c159_2022_et_00138','et_ocs_159_2022',pages([35])).
et_clause_scope('c159_2022_et_00138','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00139','ET 12','12. REAJUSTE').
clause_of('c159_2022_et_00139','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',139,'12. REAJUSTE').
et_source_item('et_ocs_159_2022',139,'12').
et_source_location('et_ocs_159_2022',139,pages([35])).
et_specification('et_ocs_159_2022',139,'storage_hardware_support','documented_item','12. REAJUSTE').
et_provenance('c159_2022_et_00139','et_ocs_159_2022',paragraphs([139])).
et_provenance_page('c159_2022_et_00139','et_ocs_159_2022',pages([35])).
et_clause_scope('c159_2022_et_00139','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00140','ET 12.1','12.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI').
clause_of('c159_2022_et_00140','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',140,'12.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI').
et_source_item('et_ocs_159_2022',140,'12.1').
et_source_location('et_ocs_159_2022',140,pages([35])).
et_specification('et_ocs_159_2022',140,'storage_hardware_support','documented_item','12.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI').
et_provenance('c159_2022_et_00140','et_ocs_159_2022',paragraphs([140])).
et_provenance_page('c159_2022_et_00140','et_ocs_159_2022',pages([35])).
et_clause_scope('c159_2022_et_00140','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00141','ET 13','13. MATRIZ DE RISCO Categoria do Medidas Alocação Descrição Consequência Risco Mitigadoras do Risco Período sem Diligência da Atraso na execução do cobertura dos Contratada na objeto contratual por culpa serviços de suporte Contratada execução da Contratada. e aplicação de contratual. penalidades. Fatos retardadores ou impeditivos da execução Período sem do Contrato próprios do cobertura dos Planejamento Contratada risco ordinário da atividade serviços de empresarial. empresarial ou da suporte. execução. Cumprimento Período sem pelo BNDES das Atraso na execução do cobertura dos atividades Risco Atinente objeto contratual por culpa BNDES serviços de necessárias a Ao Tempo da do BNDES suporte. regular execução Execução contratual. Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito Aumento do custo ou de força maior, bem do produto e/ou Revisão de preço. BNDES como o retardamento do serviço. determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. Alteração de enquadramento tributário, em razão do resultado ou Aumento ou de mudança da atividade diminuição do Planejamento Contratada empresarial, bem como lucro da tributário. por erro da Contratada na Contratada. avaliação da hipótese de incidência tributária. Risco da Instrumentos Atividade Aumento do custo Variação da taxa de financeiros Empresarial do produto e/ou Contratada câmbio de proteção do serviço. cambial (hedge). Elevação dos custos operacionais para o Aumento do custo Reajuste anual de desenvolvimento da do produto e/ou BNDES preço. atividade empresarial em do serviço. geral e para a execução do objeto em particular, tais').
clause_of('c159_2022_et_00141','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',141,'13. MATRIZ DE RISCO Categoria do Medidas Alocação Descrição Consequência Risco Mitigadoras do Risco Período sem Diligência da Atraso na execução do cobertura dos Contratada na objeto contratual por culpa serviços de suporte Contratada execução da Contratada. e aplicação de contratual. penalidades. Fatos retardadores ou impeditivos da execução Período sem do Contrato próprios do cobertura dos Planejamento Contratada risco ordinário da atividade serviços de empresarial. empresarial ou da suporte. execução. Cumprimento Período sem pelo BNDES das Atraso na execução do cobertura dos atividades Risco Atinente objeto contratual por culpa BNDES serviços de necessárias a Ao Tempo da do BNDES suporte. regular execução Execução contratual. Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito Aumento do custo ou de força maior, bem do produto e/ou Revisão de preço. BNDES como o retardamento do serviço. determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. Alteração de enquadramento tributário, em razão do resultado ou Aumento ou de mudança da atividade diminuição do Planejamento Contratada empresarial, bem como lucro da tributário. por erro da Contratada na Contratada. avaliação da hipótese de incidência tributária. Risco da Instrumentos Atividade Aumento do custo Variação da taxa de financeiros Empresarial do produto e/ou Contratada câmbio de proteção do serviço. cambial (hedge). Elevação dos custos operacionais para o Aumento do custo Reajuste anual de desenvolvimento da do produto e/ou BNDES preço. atividade empresarial em do serviço. geral e para a execução do objeto em particular, tais').
et_source_item('et_ocs_159_2022',141,'13').
et_source_location('et_ocs_159_2022',141,pages([36])).
et_specification('et_ocs_159_2022',141,'storage_hardware_support','documented_item','13. MATRIZ DE RISCO Categoria do Medidas Alocação Descrição Consequência Risco Mitigadoras do Risco Período sem Diligência da Atraso na execução do cobertura dos Contratada na objeto contratual por culpa serviços de suporte Contratada execução da Contratada. e aplicação de contratual. penalidades. Fatos retardadores ou impeditivos da execução Período sem do Contrato próprios do cobertura dos Planejamento Contratada risco ordinário da atividade serviços de empresarial. empresarial ou da suporte. execução. Cumprimento Período sem pelo BNDES das Atraso na execução do cobertura dos atividades Risco Atinente objeto contratual por culpa BNDES serviços de necessárias a Ao Tempo da do BNDES suporte. regular execução Execução contratual. Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito Aumento do custo ou de força maior, bem do produto e/ou Revisão de preço. BNDES como o retardamento do serviço. determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. Alteração de enquadramento tributário, em razão do resultado ou Aumento ou de mudança da atividade diminuição do Planejamento Contratada empresarial, bem como lucro da tributário. por erro da Contratada na Contratada. avaliação da hipótese de incidência tributária. Risco da Instrumentos Atividade Aumento do custo Variação da taxa de financeiros Empresarial do produto e/ou Contratada câmbio de proteção do serviço. cambial (hedge). Elevação dos custos operacionais para o Aumento do custo Reajuste anual de desenvolvimento da do produto e/ou BNDES preço. atividade empresarial em do serviço. geral e para a execução do objeto em particular, tais').
et_provenance('c159_2022_et_00141','et_ocs_159_2022',paragraphs([141])).
et_provenance_page('c159_2022_et_00141','et_ocs_159_2022',pages([36])).
et_clause_scope('c159_2022_et_00141','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00142','ET 13','como aumento de preço de insumos, prestadores de serviço e mão de obra.').
clause_of('c159_2022_et_00142','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',142,'como aumento de preço de insumos, prestadores de serviço e mão de obra.').
et_source_item('et_ocs_159_2022',142,'pagina_37').
et_source_location('et_ocs_159_2022',142,pages([37])).
et_specification('et_ocs_159_2022',142,'storage_hardware_support','documented_item','como aumento de preço de insumos, prestadores de serviço e mão de obra.').
et_provenance('c159_2022_et_00142','et_ocs_159_2022',paragraphs([142])).
et_provenance_page('c159_2022_et_00142','et_ocs_159_2022',pages([37])).
et_clause_scope('c159_2022_et_00142','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00143','ET 13','Elevação dos custos operacionais definidos na linha anterior, quando superior ao índice de Planejamento Aumento do custo Contratado reajuste previsto na empresarial. do produto e/ou Cláusula de Equilíbrio do serviço. Econômico- Financeiro do Contrato.').
clause_of('c159_2022_et_00143','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',143,'Elevação dos custos operacionais definidos na linha anterior, quando superior ao índice de Planejamento Aumento do custo Contratado reajuste previsto na empresarial. do produto e/ou Cláusula de Equilíbrio do serviço. Econômico- Financeiro do Contrato.').
et_source_item('et_ocs_159_2022',143,'pagina_37').
et_source_location('et_ocs_159_2022',143,pages([37])).
et_specification('et_ocs_159_2022',143,'storage_hardware_support','documented_item','Elevação dos custos operacionais definidos na linha anterior, quando superior ao índice de Planejamento Aumento do custo Contratado reajuste previsto na empresarial. do produto e/ou Cláusula de Equilíbrio do serviço. Econômico- Financeiro do Contrato.').
et_provenance('c159_2022_et_00143','et_ocs_159_2022',paragraphs([143])).
et_provenance_page('c159_2022_et_00143','et_ocs_159_2022',pages([37])).
et_clause_scope('c159_2022_et_00143','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00144','ET 13','Ressarcimento, Geração de custos pela Contratada, Responsabilização do trabalhistas e/ou ou retenção de BNDES por verbas previdenciários pagamento e Riscos trabalhistas e para o BNDES, compensação Trabalhista e previdenciárias dos além de eventuais Contratada com valores a Previdenciário profissionais da Contratada honorários esta devidos, da alocados na execução do advocatícios, quantia objeto contratual. multas e verbas despendida pelo sucumbenciais. BNDES. Ressarcimento, Responsabilização do pela Contratada, BNDES por recolhimento ou retenção de indevido em valor menor Débito ou pagamento e Risco Tributário ou maior que o necessário, crédito tributário compensação e Fiscal (não Contratada ou ainda de ausência de ou fiscal (não com valores a tributário). recolhimento, quando tributário). esta devidos, da devido, sem que haja culpa quantia do BNDES. despendida pelo BNDES.').
clause_of('c159_2022_et_00144','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',144,'Ressarcimento, Geração de custos pela Contratada, Responsabilização do trabalhistas e/ou ou retenção de BNDES por verbas previdenciários pagamento e Riscos trabalhistas e para o BNDES, compensação Trabalhista e previdenciárias dos além de eventuais Contratada com valores a Previdenciário profissionais da Contratada honorários esta devidos, da alocados na execução do advocatícios, quantia objeto contratual. multas e verbas despendida pelo sucumbenciais. BNDES. Ressarcimento, Responsabilização do pela Contratada, BNDES por recolhimento ou retenção de indevido em valor menor Débito ou pagamento e Risco Tributário ou maior que o necessário, crédito tributário compensação e Fiscal (não Contratada ou ainda de ausência de ou fiscal (não com valores a tributário). recolhimento, quando tributário). esta devidos, da devido, sem que haja culpa quantia do BNDES. despendida pelo BNDES.').
et_source_item('et_ocs_159_2022',144,'pagina_37').
et_source_location('et_ocs_159_2022',144,pages([37])).
et_specification('et_ocs_159_2022',144,'storage_hardware_support','documented_item','Ressarcimento, Geração de custos pela Contratada, Responsabilização do trabalhistas e/ou ou retenção de BNDES por verbas previdenciários pagamento e Riscos trabalhistas e para o BNDES, compensação Trabalhista e previdenciárias dos além de eventuais Contratada com valores a Previdenciário profissionais da Contratada honorários esta devidos, da alocados na execução do advocatícios, quantia objeto contratual. multas e verbas despendida pelo sucumbenciais. BNDES. Ressarcimento, Responsabilização do pela Contratada, BNDES por recolhimento ou retenção de indevido em valor menor Débito ou pagamento e Risco Tributário ou maior que o necessário, crédito tributário compensação e Fiscal (não Contratada ou ainda de ausência de ou fiscal (não com valores a tributário). recolhimento, quando tributário). esta devidos, da devido, sem que haja culpa quantia do BNDES. despendida pelo BNDES.').
et_provenance('c159_2022_et_00144','et_ocs_159_2022',paragraphs([144])).
et_provenance_page('c159_2022_et_00144','et_ocs_159_2022',pages([37])).
et_clause_scope('c159_2022_et_00144','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00145','ET 14','14. OBRIGAÇÕES ESPECIAIS DA CONTRATADA').
clause_of('c159_2022_et_00145','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',145,'14. OBRIGAÇÕES ESPECIAIS DA CONTRATADA').
et_source_item('et_ocs_159_2022',145,'14').
et_source_location('et_ocs_159_2022',145,pages([37])).
et_specification('et_ocs_159_2022',145,'storage_hardware_support','documented_item','14. OBRIGAÇÕES ESPECIAIS DA CONTRATADA').
et_provenance('c159_2022_et_00145','et_ocs_159_2022',paragraphs([145])).
et_provenance_page('c159_2022_et_00145','et_ocs_159_2022',pages([37])).
et_clause_scope('c159_2022_et_00145','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00146','ET 14.1','14.1. Além das demais obrigações estipuladas no Contrato ou estabelecidas em lei, constituem, ainda, obrigações da Contratada:').
clause_of('c159_2022_et_00146','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',146,'14.1. Além das demais obrigações estipuladas no Contrato ou estabelecidas em lei, constituem, ainda, obrigações da Contratada:').
et_source_item('et_ocs_159_2022',146,'14.1').
et_source_location('et_ocs_159_2022',146,pages([37])).
et_specification('et_ocs_159_2022',146,'storage_hardware_support','documented_item','14.1. Além das demais obrigações estipuladas no Contrato ou estabelecidas em lei, constituem, ainda, obrigações da Contratada:').
et_provenance('c159_2022_et_00146','et_ocs_159_2022',paragraphs([146])).
et_provenance_page('c159_2022_et_00146','et_ocs_159_2022',pages([37])).
et_clause_scope('c159_2022_et_00146','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00147','ET 14.1.1','14.1.1. Informar, em até 10 (dez) dias úteis após a convocação do BNDES, o número de telefone com tarifação reversa (tipo 0800) para abertura de chamados referentes ao suporte técnico e atualização.').
clause_of('c159_2022_et_00147','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',147,'14.1.1. Informar, em até 10 (dez) dias úteis após a convocação do BNDES, o número de telefone com tarifação reversa (tipo 0800) para abertura de chamados referentes ao suporte técnico e atualização.').
et_source_item('et_ocs_159_2022',147,'14.1.1').
et_source_location('et_ocs_159_2022',147,pages([37])).
et_specification('et_ocs_159_2022',147,'storage_hardware_support','documented_item','14.1.1. Informar, em até 10 (dez) dias úteis após a convocação do BNDES, o número de telefone com tarifação reversa (tipo 0800) para abertura de chamados referentes ao suporte técnico e atualização.').
et_provenance('c159_2022_et_00147','et_ocs_159_2022',paragraphs([147])).
et_provenance_page('c159_2022_et_00147','et_ocs_159_2022',pages([37])).
et_clause_scope('c159_2022_et_00147','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00148','ET 14.1.2','14.1.2. Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, não podendo, em qualquer hipótese, transferir a outras empresas a responsabilidade por problemas ocorridos na execução do serviço.').
clause_of('c159_2022_et_00148','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',148,'14.1.2. Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, não podendo, em qualquer hipótese, transferir a outras empresas a responsabilidade por problemas ocorridos na execução do serviço.').
et_source_item('et_ocs_159_2022',148,'14.1.2').
et_source_location('et_ocs_159_2022',148,pages([37])).
et_specification('et_ocs_159_2022',148,'storage_hardware_support','documented_item','14.1.2. Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, não podendo, em qualquer hipótese, transferir a outras empresas a responsabilidade por problemas ocorridos na execução do serviço.').
et_provenance('c159_2022_et_00148','et_ocs_159_2022',paragraphs([148])).
et_provenance_page('c159_2022_et_00148','et_ocs_159_2022',pages([37])).
et_clause_scope('c159_2022_et_00148','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00149','ET 14.1.3','14.1.3. Indicar um profissional para a função de preposto da CONTRATADA, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais, e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES.').
clause_of('c159_2022_et_00149','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',149,'14.1.3. Indicar um profissional para a função de preposto da CONTRATADA, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais, e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES.').
et_source_item('et_ocs_159_2022',149,'14.1.3').
et_source_location('et_ocs_159_2022',149,pages([37])).
et_specification('et_ocs_159_2022',149,'storage_hardware_support','documented_item','14.1.3. Indicar um profissional para a função de preposto da CONTRATADA, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais, e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES.').
et_provenance('c159_2022_et_00149','et_ocs_159_2022',paragraphs([149])).
et_provenance_page('c159_2022_et_00149','et_ocs_159_2022',pages([37])).
et_clause_scope('c159_2022_et_00149','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00150','ET 14.1.4','14.1.4. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, sendo vedada a divulgação das informações obtidas a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
clause_of('c159_2022_et_00150','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',150,'14.1.4. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, sendo vedada a divulgação das informações obtidas a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
et_source_item('et_ocs_159_2022',150,'14.1.4').
et_source_location('et_ocs_159_2022',150,pages([38])).
et_specification('et_ocs_159_2022',150,'storage_hardware_support','documented_item','14.1.4. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, sendo vedada a divulgação das informações obtidas a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
et_provenance('c159_2022_et_00150','et_ocs_159_2022',paragraphs([150])).
et_provenance_page('c159_2022_et_00150','et_ocs_159_2022',pages([38])).
et_clause_scope('c159_2022_et_00150','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00151','ET 14.1.5','14.1.5. Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade – Modelo A (Representante), cuja minuta é apresentada no Edital, assinado por seus representantes legais;').
clause_of('c159_2022_et_00151','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',151,'14.1.5. Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade – Modelo A (Representante), cuja minuta é apresentada no Edital, assinado por seus representantes legais;').
et_source_item('et_ocs_159_2022',151,'14.1.5').
et_source_location('et_ocs_159_2022',151,pages([38])).
et_specification('et_ocs_159_2022',151,'storage_hardware_support','documented_item','14.1.5. Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade – Modelo A (Representante), cuja minuta é apresentada no Edital, assinado por seus representantes legais;').
et_provenance('c159_2022_et_00151','et_ocs_159_2022',paragraphs([151])).
et_provenance_page('c159_2022_et_00151','et_ocs_159_2022',pages([38])).
et_clause_scope('c159_2022_et_00151','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00152','ET 14.1.6','14.1.6. Apresentar, antes do início da prestação dos serviços e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade – Modelo B (Profissionais), cuja minuta é apresentada no Edital, assinado pelos profissionais;').
clause_of('c159_2022_et_00152','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',152,'14.1.6. Apresentar, antes do início da prestação dos serviços e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade – Modelo B (Profissionais), cuja minuta é apresentada no Edital, assinado pelos profissionais;').
et_source_item('et_ocs_159_2022',152,'14.1.6').
et_source_location('et_ocs_159_2022',152,pages([38])).
et_specification('et_ocs_159_2022',152,'storage_hardware_support','documented_item','14.1.6. Apresentar, antes do início da prestação dos serviços e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade – Modelo B (Profissionais), cuja minuta é apresentada no Edital, assinado pelos profissionais;').
et_provenance('c159_2022_et_00152','et_ocs_159_2022',paragraphs([152])).
et_provenance_page('c159_2022_et_00152','et_ocs_159_2022',pages([38])).
et_clause_scope('c159_2022_et_00152','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00153','ET 14.1.7','14.1.7. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior desta Cláusula;').
clause_of('c159_2022_et_00153','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',153,'14.1.7. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior desta Cláusula;').
et_source_item('et_ocs_159_2022',153,'14.1.7').
et_source_location('et_ocs_159_2022',153,pages([38])).
et_specification('et_ocs_159_2022',153,'storage_hardware_support','documented_item','14.1.7. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior desta Cláusula;').
et_provenance('c159_2022_et_00153','et_ocs_159_2022',paragraphs([153])).
et_provenance_page('c159_2022_et_00153','et_ocs_159_2022',pages([38])).
et_clause_scope('c159_2022_et_00153','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00154','ET 14.1.8','14.1.8. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES;').
clause_of('c159_2022_et_00154','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',154,'14.1.8. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES;').
et_source_item('et_ocs_159_2022',154,'14.1.8').
et_source_location('et_ocs_159_2022',154,pages([38])).
et_specification('et_ocs_159_2022',154,'storage_hardware_support','documented_item','14.1.8. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES;').
et_provenance('c159_2022_et_00154','et_ocs_159_2022',paragraphs([154])).
et_provenance_page('c159_2022_et_00154','et_ocs_159_2022',pages([38])).
et_clause_scope('c159_2022_et_00154','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00155','ET 14.1.9','14.1.9. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado;').
clause_of('c159_2022_et_00155','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',155,'14.1.9. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado;').
et_source_item('et_ocs_159_2022',155,'14.1.9').
et_source_location('et_ocs_159_2022',155,pages([38])).
et_specification('et_ocs_159_2022',155,'storage_hardware_support','documented_item','14.1.9. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado;').
et_provenance('c159_2022_et_00155','et_ocs_159_2022',paragraphs([155])).
et_provenance_page('c159_2022_et_00155','et_ocs_159_2022',pages([38])).
et_clause_scope('c159_2022_et_00155','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00156','ET 14.1.10','14.1.10. Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto contratado. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da CONTRATADA.').
clause_of('c159_2022_et_00156','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',156,'14.1.10. Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto contratado. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da CONTRATADA.').
et_source_item('et_ocs_159_2022',156,'14.1.10').
et_source_location('et_ocs_159_2022',156,pages([38])).
et_specification('et_ocs_159_2022',156,'storage_hardware_support','documented_item','14.1.10. Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto contratado. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da CONTRATADA.').
et_provenance('c159_2022_et_00156','et_ocs_159_2022',paragraphs([156])).
et_provenance_page('c159_2022_et_00156','et_ocs_159_2022',pages([38])).
et_clause_scope('c159_2022_et_00156','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00157','ET 15','15. VALOR ESTIMADO DA LICITAÇÃO').
clause_of('c159_2022_et_00157','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',157,'15. VALOR ESTIMADO DA LICITAÇÃO').
et_source_item('et_ocs_159_2022',157,'15').
et_source_location('et_ocs_159_2022',157,pages([38])).
et_specification('et_ocs_159_2022',157,'storage_hardware_support','documented_item','15. VALOR ESTIMADO DA LICITAÇÃO').
et_provenance('c159_2022_et_00157','et_ocs_159_2022',paragraphs([157])).
et_provenance_page('c159_2022_et_00157','et_ocs_159_2022',pages([38])).
et_clause_scope('c159_2022_et_00157','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00158','ET 15.1','15.1. O valor global máximo estimado para a contratação é o de até R$ 155.440,80 (cento e cinquenta e cinco mil, quatrocentos e quarenta reais e oitenta centavos), pelo prazo de 24 (vinte e quatro) meses, contados a partir de 28/08/2022 ou da sua data de assinatura, o que ocorrer por último, com possibilidade de renovação até no máximo 60 (sessenta) meses, conforme detalhado na tabela a seguir: Equipamentos de Armazenamento de Dados (Direct-Attached Storages), IBM modelo Valores Storwize v3700 Valor Unitário mensal (A1) R$ 2.158,90 Quantidade de servidores DAS (A2) 3 Quantidade de meses (A3) 24 Valor Global R$ 155.440,80').
clause_of('c159_2022_et_00158','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',158,'15.1. O valor global máximo estimado para a contratação é o de até R$ 155.440,80 (cento e cinquenta e cinco mil, quatrocentos e quarenta reais e oitenta centavos), pelo prazo de 24 (vinte e quatro) meses, contados a partir de 28/08/2022 ou da sua data de assinatura, o que ocorrer por último, com possibilidade de renovação até no máximo 60 (sessenta) meses, conforme detalhado na tabela a seguir: Equipamentos de Armazenamento de Dados (Direct-Attached Storages), IBM modelo Valores Storwize v3700 Valor Unitário mensal (A1) R$ 2.158,90 Quantidade de servidores DAS (A2) 3 Quantidade de meses (A3) 24 Valor Global R$ 155.440,80').
et_source_item('et_ocs_159_2022',158,'15.1').
et_source_location('et_ocs_159_2022',158,pages([38])).
et_specification('et_ocs_159_2022',158,'storage_hardware_support','documented_item','15.1. O valor global máximo estimado para a contratação é o de até R$ 155.440,80 (cento e cinquenta e cinco mil, quatrocentos e quarenta reais e oitenta centavos), pelo prazo de 24 (vinte e quatro) meses, contados a partir de 28/08/2022 ou da sua data de assinatura, o que ocorrer por último, com possibilidade de renovação até no máximo 60 (sessenta) meses, conforme detalhado na tabela a seguir: Equipamentos de Armazenamento de Dados (Direct-Attached Storages), IBM modelo Valores Storwize v3700 Valor Unitário mensal (A1) R$ 2.158,90 Quantidade de servidores DAS (A2) 3 Quantidade de meses (A3) 24 Valor Global R$ 155.440,80').
et_provenance('c159_2022_et_00158','et_ocs_159_2022',paragraphs([158])).
et_provenance_page('c159_2022_et_00158','et_ocs_159_2022',pages([38])).
et_clause_scope('c159_2022_et_00158','general').
contract_clause('contrato_ocs_159_2022','c159_2022_et_00159','ET 15.2','15.2. O valor unitário estimado detalhado acima será o máximo admitido no certame.').
clause_of('c159_2022_et_00159','contrato_ocs_159_2022').
et_source_paragraph('et_ocs_159_2022',159,'15.2. O valor unitário estimado detalhado acima será o máximo admitido no certame.').
et_source_item('et_ocs_159_2022',159,'15.2').
et_source_location('et_ocs_159_2022',159,pages([39])).
et_specification('et_ocs_159_2022',159,'storage_hardware_support','documented_item','15.2. O valor unitário estimado detalhado acima será o máximo admitido no certame.').
et_provenance('c159_2022_et_00159','et_ocs_159_2022',paragraphs([159])).
et_provenance_page('c159_2022_et_00159','et_ocs_159_2022',pages([39])).
et_clause_scope('c159_2022_et_00159','general').
et_document('et_ocs_159_2022','Contrato_OCS_159_2022.pdf','14c42c864c8e21adb0544a45ac75d1ec4f8943159fd37feeadc8f3cf22ab47f1').
et_document_for_contract('et_ocs_159_2022','contrato_ocs_159_2022').
et_document_pdf_pages('et_ocs_159_2022',[26,27,28,29,30,31,32,33,34,35,36,37,38,39]).
et_document_link('et_ocs_159_2022','contrato_ocs_159_2022','c159_2022_main_00004').
annex_document_status('contrato_ocs_159_2022',2,'contract_annex_document').
annex_source_unit('doc_ocs_159_2022',2,'page_40',[40],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO II – PROPOSTA 40 Contrato OCS nº 159/2022 Contratante: BNDES Contratado: HARDLINK INFORMÁTICA E SISTEMAS LTDA.').
annex_source_unit('doc_ocs_159_2022',2,'page_41',[41],'PREGÃO ELETRÔNICO Nº 23/2022 BNDES - RJ PRESTAÇÃO DE SERVIÇO DE MANUTENÇÃO E SUPORTE EQUIPAMENTOS IBM DATA: 22/06/2022 HARDLINK INFORMÁTICA E SISTEMAS LTDA. Rua Dr. Mario Totta, nº 838 – Porto Alegre/RS Rua da Praça, nº 241, sl 512/513 – Palhoça/SC Rua Fortunato Ferraz, nº 862, São Paulo/SP www.hardlink.com.br - (51) 3017-6000').
annex_source_unit('doc_ocs_159_2022',2,'page_42',[42],'SOBRE A HARDLINK 1. QUEM SOMOS A Hardlink é uma provedora de soluções de TI e serviços, reconhecida em todo o Brasil como especialista e maior fornecedora na venda de equipamentos novos e para upgrades. 15 anos de história +4000 clientes +700 revendas +80 colaboradores atendidos MERCADOS DE ATUAÇÃO Atuamos em mercados de extrema exigência em COMEX SAÚDE projetos de TI. EDUCAÇÃO DATACENTERS E SETOR PRIVADO GOVERN Nossa equipe é altamente certificada, capaz de INDÚSTRIAS oferecer as melhores soluções, dimensionamento de projetos, suporte e manutenção. HARDLINK INFORMÁTICA E SISTEMAS LTDA. Rua Dr. Mario Totta, nº 838 – Porto Alegre/RS Rua da Praça, nº 241, sl 512/513 – Palhoça/SC Rua Fortunato Ferraz, nº 862, São Paulo/SP www.hardlink.com.br - (51) 3017-6000').
annex_source_unit('doc_ocs_159_2022',2,'page_43',[43],'2. PRODUTOS FABRICANTES E LINHAS DE PRODUTOS OFERTADOS Servidores, storage, unidades de backup e rede, parts e peças. Equipamentos novos ou descontinuados dos maiores fabricantes mundiais. SEMINOVOS COM GARANTIA Produtos seminovos e descontinuados com garantia de procedência e manutenção oferecidos pela Hardlink. ITENS PARA UPGRADE PROCESSADORES MEMÓRIAS UPGRADES TAPES HARDLINK HD E CONTROLADORAS GAVETAS FONTES HARDLINK INFORMÁTICA E SISTEMAS LTDA. Rua Dr. Mario Totta, nº 838 – Porto Alegre/RS Rua da Praça, nº 241, sl 512/513 – Palhoça/SC Rua Fortunato Ferraz, nº 862, São Paulo/SP www.hardlink.com.br - (51) 3017-6000').
annex_source_unit('doc_ocs_159_2022',2,'page_44',[44],'3. HARDLINK SOLUTION CENTER – HSC Há 15 anos a Hardlink tem uma importante participação no mercado enterprise de parts e peças de TI. O Hardlink Solution Center (HSC) foi lançado em 2015, com o desafio ser uma nova unidade de negócios, com foco na prestação de serviços e soluções de TI. Baseado no legado que a Hardlink possui na área técnica, o HSC está altamente capacitado para fornecer soluções “end-to-end” para empresas dos mais diferentes cenários em seus ambientes de tecnologia da informação. SERVIÇOS E SOLUÇÕES Monitoramento Suporte Técnico GESTÃO DE SERVIÇOS OutSourcing Treinamento Garantias CERTIFICAÇÕES TÉCNICAS DA EQUIPE HARDLINK INFORMÁTICA E SISTEMAS LTDA. Rua Dr. Mario Totta, nº 838 – Porto Alegre/RS Rua da Praça, nº 241, sl 512/513 – Palhoça/SC Rua Fortunato Ferraz, nº 862, São Paulo/SP www.hardlink.com.br - (51) 3017-6000').
annex_source_unit('doc_ocs_159_2022',2,'page_45',[45],'PROPOSTA COMERCIAL PREGÃO ELETRÔNICO Nº 023/2022 – BNDES Empresa: Hardlink Informática e Sistemas Ltda. CNPJ: 04.958.321/0001-54 Rua Dr. Mário Totta 838, Tristeza. Cep 91.920-130. Porto Alegre/RS Dados bancários: Banco do Brasil (001) – Agência 00010-8 – C/C 24669-7 Representante Legal: Andrea Ferreira Fossati RG: 5077964756 CPF: 96082305000 E-mail: andrea.fossati@hardlink.com.br Telefone: 51. 3017- 6020 - 991154580 DESCRIÇÃO DO OBJETO OFERTADO: Contratação de serviço de suporte técnico para 3 (três) equipamentos de Armazenamento de Dados (Direct Attached Storages), IBM modelo Storwize v3700. ITEM II - Suporte Técnico aos servidores da fabricante DELL. O Licitante Hardlink Informática e Sistemas Ltda declara ter ciência e aceitar todas as exigências do Edital do Pregão em referência, bem como todas as condições de execução do objeto, propondo sua execução pelo valor global de R$ 34.747,20 (Trinta e quatro mil, setecentos e quarenta e sete reais e vinte centavos), observado(s) o(s) valor(es) unitário(s) cotado(s) na(s) planilha(s) acima. HARDLINK INFORMÁTICA E SISTEMAS LTDA. Rua Dr. Mario Totta, nº 838 – Porto Alegre/RS Rua da Praça, nº 241, sl 512/513 – Palhoça/SC Rua Fortunato Ferraz, nº 862, São Paulo/SP www.hardlink.com.br - (51) 3017-6000').
annex_source_unit('doc_ocs_159_2022',2,'page_46',[46],'Declara, outrossim, que o valor proposto inclui todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhistas, contribuições, transporte, viagens, seguro e insumos), necessários ao cumprimento integral do objeto. Por fim, o Licitante Hardlink Informática e Sistemas Ltda informa que a validade da presente proposta é de 60 (sessenta) dias. Ficamos à disposição para esclarecimentos. Porto Alegre, 22 de junho de 2022 ANDREA Assinado de forma digital por FERREIRA ANDREA FERREIRA FOSSATI:96082305 FOSSATI:96 000 082305000 Dados: 2022.06.22 15:48:16 -03''00'' Andrea Fossati Representante Legal HARDLINK INFORMÁTICA E SISTEMAS LTDA. Rua Dr. Mario Totta, nº 838 – Porto Alegre/RS Rua da Praça, nº 241, sl 512/513 – Palhoça/SC Rua Fortunato Ferraz, nº 862, São Paulo/SP www.hardlink.com.br - (51) 3017-6000').
annex_document_status('contrato_ocs_159_2022',3,'contract_annex_document').
annex_source_unit('doc_ocs_159_2022',3,'page_47',[47],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO III – MATRIZ DE RISCO Categoria do Medidas Alocação Descrição Consequência Risco Mitigadoras do Risco Período sem Diligência da Atraso na execução do cobertura dos Contratada na objeto contratual por culpa serviços de suporte Contratada execução da Contratada. e aplicação de contratual. penalidades. Fatos retardadores ou impeditivos da execução Período sem do Contrato próprios do cobertura dos Planejamento Contratada risco ordinário da atividade serviços de empresarial. empresarial ou da suporte. execução. Cumprimento Período sem pelo BNDES das Atraso na execução do cobertura dos atividades Risco Atinente objeto contratual por culpa BNDES serviços de necessárias a Ao Tempo da do BNDES suporte. regular execução Execução contratual. Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito Aumento do custo ou de força maior, bem do produto e/ou Revisão de preço. BNDES como o retardamento do serviço. determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. Alteração de enquadramento tributário, em razão do resultado ou Aumento ou de mudança da atividade diminuição do Planejamento Contratada empresarial, bem como lucro da tributário. por erro da Contratada na Contratada. avaliação da hipótese de incidência tributária. Risco da Instrumentos Aumento do custo Atividade Variação da taxa de financeiros do produto e/ou Contratada Empresarial câmbio de proteção do serviço. cambial (hedge). Elevação dos custos operacionais para o Aumento do custo desenvolvimento da Reajuste anual de do produto e/ou BNDES atividade empresarial em preço. do serviço. geral e para a execução do objeto em particular, tais como aumento de preço 47 Contrato OCS nº 159/2022 Contratante: BNDES Contratado: HARDLINK INFORMÁTICA E SISTEMAS LTDA.').
annex_source_unit('doc_ocs_159_2022',3,'page_48',[48],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 de insumos, prestadores de serviço e mão de obra. Elevação dos custos operacionais definidos na linha anterior, quando superior ao índice de Planejamento Aumento do custo Contratado reajuste previsto na empresarial. do produto e/ou Cláusula de Equilíbrio do serviço. Econômico- Financeiro do Contrato. Ressarcimento, Geração de custos pela Contratada, Responsabilização do trabalhistas e/ou ou retenção de BNDES por verbas previdenciários pagamento e Riscos trabalhistas e para o BNDES, compensação Trabalhista e previdenciárias dos além de eventuais Contratada com valores a Previdenciário profissionais da Contratada honorários esta devidos, da alocados na execução do advocatícios, quantia objeto contratual. multas e verbas despendida pelo sucumbenciais. BNDES. Ressarcimento, Responsabilização do pela Contratada, BNDES por recolhimento ou retenção de indevido em valor menor Débito ou pagamento e Risco Tributário ou maior que o necessário, crédito tributário compensação e Fiscal (não Contratada ou ainda de ausência de ou fiscal (não com valores a tributário). recolhimento, quando tributário). esta devidos, da devido, sem que haja culpa quantia do BNDES. despendida pelo BNDES. 48 Contrato OCS nº 159/2022 Contratante: BNDES Contratado: HARDLINK INFORMÁTICA E SISTEMAS LTDA.').
annex_document_status('contrato_ocs_159_2022',4,'signed_representative_term_as_indicated_in_pdf').
annex_source_unit('doc_ocs_159_2022',4,'page_49',[49],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO IV - TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL HARDLINK INFORMÁTICA E SISTEMAS LTDA., com sede na Rua Dr. Mario Totta, nº 838, Tristeza, CEP 91.920-130, Porto Alegre, Rio Grande do Sul inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 04.958.321/0001-54, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 159/2022, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; 49 Contrato OCS nº 159/2022 Contratante: BNDES Contratado: HARDLINK INFORMÁTICA E SISTEMAS LTDA.').
annex_source_unit('doc_ocs_159_2022',4,'page_50',[50],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Dados pessoais, especialmente de pessoa natural, independentemente do objeto do contrato envolver ou não o processamento de tais dados nos termos da Lei Geral de Proteção de Dados; VI. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 159/2022. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 159/2022, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 159/2022, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. 50 Contrato OCS nº 159/2022 Contratante: BNDES Contratado: HARDLINK INFORMÁTICA E SISTEMAS LTDA.').
annex_source_unit('doc_ocs_159_2022',4,'page_51',[51],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 159/2022, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA OITAVA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 159/2022. ANDREA Assinado de forma digital por ANDREA FERREIRA FERREIRA FOSSATI:9608230500 DE ACORDO, FOSSATI:960 0 Dados: 2022.07.07 82305000 18:20:10 -03''00'' _______________________________________ RESPONSÁVEL 51 Contrato OCS nº 159/2022 Contratante: BNDES Contratado: HARDLINK INFORMÁTICA E SISTEMAS LTDA.').
annex_document_status('contrato_ocs_159_2022',5,'template_only').
annex_source_unit('doc_ocs_159_2022',5,'page_52',[52],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO V - TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS (identificação – Nome e CPF) , doravante designado simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 159/2022, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO SISTEMA BNDES; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; 52 Contrato OCS nº 159/2022 Contratante: BNDES Contratado: HARDLINK INFORMÁTICA E SISTEMAS LTDA.').
annex_source_unit('doc_ocs_159_2022',5,'page_53',[53],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Dados pessoais, especialmente de pessoa natural identificada ou identificável; VI. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 159/2022. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 159/2022, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 159/2022, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. 53 Contrato OCS nº 159/2022 Contratante: BNDES Contratado: HARDLINK INFORMÁTICA E SISTEMAS LTDA.').
annex_source_unit('doc_ocs_159_2022',5,'page_54',[54],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº 159/2022, e abrangem as informações presentes e futuras. DE ACORDO, Rio de Janeiro, de de 2022. RESPONSÁVEL 54 Contrato OCS nº 159/2022 Contratante: BNDES Contratado: HARDLINK INFORMÁTICA E SISTEMAS LTDA.').
document_unit_parent('c159_2022_norm_0001','c159_2022_main_00004').
contract_provenance('c159_2022_norm_0001','doc_ocs_159_2022',paragraphs([4])).
contract_provenance_page('c159_2022_norm_0001','doc_ocs_159_2022',pages([2])).
contract_clause('contrato_ocs_159_2022','c159_2022_norm_0001','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação de serviços de suporte técnico para 3 (três) equipamentos de Armazenamento de Dados (Direct Attached Storages), conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 023/2022 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c159_2022_norm_0001','contrato_ocs_159_2022').
contract_legal_relation('c159_2022_norm_0001','duty_to_act','c159_2022_provider','perform_contracted_service','none','general').
contract_action_target('c159_2022_norm_0001','perform_contracted_service','storage_hardware_support').
action_type('perform_contracted_service').
action_label('perform_contracted_service','perform contracted service').
instance_of('c159_2022_lm_0001','duty_to_act').
instance_of('c159_2022_lm_0001','hsp_burden_or_lack').
legal_moment_source('c159_2022_lm_0001','c159_2022_norm_0001').
legal_moment_bearer('c159_2022_lm_0001','c159_2022_provider').
legal_moment_action('c159_2022_lm_0001','perform_contracted_service').
legal_moment_condition('c159_2022_lm_0001','none').
legal_moment_part_of_agreement('c159_2022_lm_0001','contrato_ocs_159_2022').
legal_relation_instance('c159_2022_norm_0001','duty_to_act','c159_2022_provider','perform_contracted_service').
document_unit_parent('c159_2022_norm_0002','c159_2022_main_00135').
contract_provenance('c159_2022_norm_0002','doc_ocs_159_2022',paragraphs([135])).
contract_provenance_page('c159_2022_norm_0002','doc_ocs_159_2022',pages([18])).
contract_clause('contrato_ocs_159_2022','c159_2022_norm_0002','CLÁUSULA DÉCIMA QUARTA– OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, Eduardo Carneiro da Cunha, que atualmente exerce a função de Coordenador de Serviços da ATI/DESET/GINF, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c159_2022_norm_0002','contrato_ocs_159_2022').
contract_legal_relation('c159_2022_norm_0002','right_to_action','c159_2022_customer','audit_contract_execution','none','general').
contract_action_target('c159_2022_norm_0002','audit_contract_execution','contract_execution').
action_type('audit_contract_execution').
action_label('audit_contract_execution','audit contract execution').
instance_of('c159_2022_lm_0002','right_to_action').
instance_of('c159_2022_lm_0002','sc_entitlement').
legal_moment_source('c159_2022_lm_0002','c159_2022_norm_0002').
legal_moment_bearer('c159_2022_lm_0002','c159_2022_customer').
legal_moment_action('c159_2022_lm_0002','audit_contract_execution').
legal_moment_condition('c159_2022_lm_0002','none').
legal_moment_part_of_agreement('c159_2022_lm_0002','contrato_ocs_159_2022').
legal_relation_instance('c159_2022_norm_0002','right_to_action','c159_2022_customer','audit_contract_execution').
document_unit_parent('c159_2022_norm_0003','c159_2022_main_00107').
contract_provenance('c159_2022_norm_0003','doc_ocs_159_2022',paragraphs([107])).
contract_provenance_page('c159_2022_norm_0003','doc_ocs_159_2022',pages([15])).
contract_clause('contrato_ocs_159_2022','c159_2022_norm_0003','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c159_2022_norm_0003','contrato_ocs_159_2022').
contract_legal_relation('c159_2022_norm_0003','duty_to_act','c159_2022_provider','comply_with_signed_confidentiality_term','none','general').
contract_action_target('c159_2022_norm_0003','comply_with_signed_confidentiality_term','representative_confidentiality_term').
action_type('comply_with_signed_confidentiality_term').
action_label('comply_with_signed_confidentiality_term','comply with signed confidentiality term').
instance_of('c159_2022_lm_0003','duty_to_act').
instance_of('c159_2022_lm_0003','hsp_burden_or_lack').
legal_moment_source('c159_2022_lm_0003','c159_2022_norm_0003').
legal_moment_bearer('c159_2022_lm_0003','c159_2022_provider').
legal_moment_action('c159_2022_lm_0003','comply_with_signed_confidentiality_term').
legal_moment_condition('c159_2022_lm_0003','none').
legal_moment_part_of_agreement('c159_2022_lm_0003','contrato_ocs_159_2022').
legal_relation_instance('c159_2022_norm_0003','duty_to_act','c159_2022_provider','comply_with_signed_confidentiality_term').
document_unit_parent('c159_2022_norm_0004','c159_2022_main_00088').
contract_provenance('c159_2022_norm_0004','doc_ocs_159_2022',paragraphs([88])).
contract_provenance_page('c159_2022_norm_0004','doc_ocs_159_2022',pages([12])).
contract_clause('contrato_ocs_159_2022','c159_2022_norm_0004','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XIII. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
clause_of('c159_2022_norm_0004','contrato_ocs_159_2022').
contract_legal_relation('c159_2022_norm_0004','duty_to_act','c159_2022_provider','return_customer_resources','at_contract_end_if_provided','general').
contract_action_target('c159_2022_norm_0004','return_customer_resources','customer_resources').
action_type('return_customer_resources').
action_label('return_customer_resources','return customer resources').
instance_of('c159_2022_lm_0004','duty_to_act').
instance_of('c159_2022_lm_0004','hsp_burden_or_lack').
legal_moment_source('c159_2022_lm_0004','c159_2022_norm_0004').
legal_moment_bearer('c159_2022_lm_0004','c159_2022_provider').
legal_moment_action('c159_2022_lm_0004','return_customer_resources').
legal_moment_condition('c159_2022_lm_0004','at_contract_end_if_provided').
legal_moment_part_of_agreement('c159_2022_lm_0004','contrato_ocs_159_2022').
document_unit_parent('c159_2022_norm_0005','c159_2022_main_00088').
contract_provenance('c159_2022_norm_0005','doc_ocs_159_2022',paragraphs([88])).
contract_provenance_page('c159_2022_norm_0005','doc_ocs_159_2022',pages([12])).
contract_clause('contrato_ocs_159_2022','c159_2022_norm_0005','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XIII. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
clause_of('c159_2022_norm_0005','contrato_ocs_159_2022').
contract_legal_relation('c159_2022_norm_0005','duty_to_act','c159_2022_provider','revoke_professional_access_profiles','at_contract_end_if_existing','general').
contract_action_target('c159_2022_norm_0005','revoke_professional_access_profiles','provider_staff_access_profiles').
action_type('revoke_professional_access_profiles').
action_label('revoke_professional_access_profiles','revoke professional access profiles').
instance_of('c159_2022_lm_0005','duty_to_act').
instance_of('c159_2022_lm_0005','hsp_burden_or_lack').
legal_moment_source('c159_2022_lm_0005','c159_2022_norm_0005').
legal_moment_bearer('c159_2022_lm_0005','c159_2022_provider').
legal_moment_action('c159_2022_lm_0005','revoke_professional_access_profiles').
legal_moment_condition('c159_2022_lm_0005','at_contract_end_if_existing').
legal_moment_part_of_agreement('c159_2022_lm_0005','contrato_ocs_159_2022').
document_unit_parent('c159_2022_norm_0006','c159_2022_main_00088').
contract_provenance('c159_2022_norm_0006','doc_ocs_159_2022',paragraphs([88])).
contract_provenance_page('c159_2022_norm_0006','doc_ocs_159_2022',pages([12])).
contract_clause('contrato_ocs_159_2022','c159_2022_norm_0006','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XIII. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
clause_of('c159_2022_norm_0006','contrato_ocs_159_2022').
contract_legal_relation('c159_2022_norm_0006','duty_to_act','c159_2022_provider','delete_professional_mailboxes','at_contract_end_if_existing','general').
contract_action_target('c159_2022_norm_0006','delete_professional_mailboxes','provider_staff_mailboxes').
action_type('delete_professional_mailboxes').
action_label('delete_professional_mailboxes','delete professional mailboxes').
instance_of('c159_2022_lm_0006','duty_to_act').
instance_of('c159_2022_lm_0006','hsp_burden_or_lack').
legal_moment_source('c159_2022_lm_0006','c159_2022_norm_0006').
legal_moment_bearer('c159_2022_lm_0006','c159_2022_provider').
legal_moment_action('c159_2022_lm_0006','delete_professional_mailboxes').
legal_moment_condition('c159_2022_lm_0006','at_contract_end_if_existing').
legal_moment_part_of_agreement('c159_2022_lm_0006','contrato_ocs_159_2022').
annex_source_unit('doc_ocs_159_2022',4,'clausula_primeira',[49],'O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 159/2022, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
annex_documentary_assertion('contrato_ocs_159_2022',4,'clausula_primeira','c159_2022_provider','acknowledges_contact_with_bndes_system_private_information').
annex_provenance('c159_2022_norm_0007','doc_ocs_159_2022',4,'clausula_primeira',[49]).
contract_clause('contrato_ocs_159_2022','c159_2022_norm_0007','Anexo IV – Cláusula Primeira','O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 159/2022, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
clause_of('c159_2022_norm_0007','contrato_ocs_159_2022').
annex_legal_relation('c159_2022_norm_0007','duty_to_act','c159_2022_provider','maintain_confidentiality_of_private_bndes_system_information','none','general').
annex_action_target('c159_2022_norm_0007','maintain_confidentiality_of_private_bndes_system_information','bndes_system_private_information').
action_type('maintain_confidentiality_of_private_bndes_system_information').
action_label('maintain_confidentiality_of_private_bndes_system_information','maintain confidentiality of private bndes system information').
instance_of('c159_2022_lm_0007','duty_to_act').
instance_of('c159_2022_lm_0007','hsp_burden_or_lack').
legal_moment_source('c159_2022_lm_0007','c159_2022_norm_0007').
legal_moment_bearer('c159_2022_lm_0007','c159_2022_provider').
legal_moment_action('c159_2022_lm_0007','maintain_confidentiality_of_private_bndes_system_information').
legal_moment_condition('c159_2022_lm_0007','none').
legal_moment_part_of_agreement('c159_2022_lm_0007','contrato_ocs_159_2022').
legal_relation_instance('c159_2022_norm_0007','duty_to_act','c159_2022_provider','maintain_confidentiality_of_private_bndes_system_information').
document_unit_parent('c159_2022_norm_0008','c159_2022_et_00005').
et_provenance('c159_2022_norm_0008','et_ocs_159_2022',paragraphs([5])).
et_provenance_page('c159_2022_norm_0008','et_ocs_159_2022',pages([26])).
et_clause_scope('c159_2022_norm_0008','general').
contract_clause('contrato_ocs_159_2022','c159_2022_norm_0008','ET 1.2','1.2. O serviço de suporte técnico deverá ser prestado nos 3 (três) escritórios Regionais do BNDES, onde os equipamentos encontram-se instalados, e englobará questões de hardware. Não é obrigatória a contratação do serviço de suporte técnico do fabricante do equipamento.').
clause_of('c159_2022_norm_0008','contrato_ocs_159_2022').
et_legal_relation('c159_2022_norm_0008','duty_to_act','c159_2022_provider','provide_technical_support','none','general').
et_action_target('c159_2022_norm_0008','provide_technical_support','customer_it_equipment').
action_type('provide_technical_support').
action_label('provide_technical_support','provide technical support').
instance_of('c159_2022_lm_0008','duty_to_act').
instance_of('c159_2022_lm_0008','hsp_burden_or_lack').
legal_moment_source('c159_2022_lm_0008','c159_2022_norm_0008').
legal_moment_bearer('c159_2022_lm_0008','c159_2022_provider').
legal_moment_action('c159_2022_lm_0008','provide_technical_support').
legal_moment_condition('c159_2022_lm_0008','none').
legal_moment_part_of_agreement('c159_2022_lm_0008','contrato_ocs_159_2022').
legal_relation_instance('c159_2022_norm_0008','duty_to_act','c159_2022_provider','provide_technical_support').
document_unit_parent('c159_2022_norm_0009','c159_2022_et_00084').
et_provenance('c159_2022_norm_0009','et_ocs_159_2022',paragraphs([84])).
et_provenance_page('c159_2022_norm_0009','et_ocs_159_2022',pages([31])).
et_clause_scope('c159_2022_norm_0009','general').
contract_clause('contrato_ocs_159_2022','c159_2022_norm_0009','ET 8.4','8.4. O serviço de suporte técnico deverá ser on site, ou seja, deve ser possível que um técnico da CONTRATADA seja deslocado às dependências do BNDES descritas no item 2 a fim de resolver o problema dentro do máximo prazo estipulado no nível mínimo de serviço na seção 9, a qualquer hora do dia.').
clause_of('c159_2022_norm_0009','contrato_ocs_159_2022').
et_legal_relation('c159_2022_norm_0009','duty_to_act','c159_2022_provider','make_technician_available_for_on_site_support','none','general').
et_action_target('c159_2022_norm_0009','make_technician_available_for_on_site_support','customer_facilities').
action_type('make_technician_available_for_on_site_support').
action_label('make_technician_available_for_on_site_support','make technician available for on site support').
instance_of('c159_2022_lm_0009','duty_to_act').
instance_of('c159_2022_lm_0009','hsp_burden_or_lack').
legal_moment_source('c159_2022_lm_0009','c159_2022_norm_0009').
legal_moment_bearer('c159_2022_lm_0009','c159_2022_provider').
legal_moment_action('c159_2022_lm_0009','make_technician_available_for_on_site_support').
legal_moment_condition('c159_2022_lm_0009','none').
legal_moment_part_of_agreement('c159_2022_lm_0009','contrato_ocs_159_2022').
legal_relation_instance('c159_2022_norm_0009','duty_to_act','c159_2022_provider','make_technician_available_for_on_site_support').
document_unit_parent('c159_2022_norm_0010','c159_2022_et_00081').
et_provenance('c159_2022_norm_0010','et_ocs_159_2022',paragraphs([81])).
et_provenance_page('c159_2022_norm_0010','et_ocs_159_2022',pages([31])).
et_clause_scope('c159_2022_norm_0010','general').
contract_clause('contrato_ocs_159_2022','c159_2022_norm_0010','ET 8.2.7','8.2.7. instalar atualizações de versões ou releases dos componentes da solução, incluindo seus softwares e firmwares, já disponibilizados publicamente pelo fabricante da solução.').
clause_of('c159_2022_norm_0010','contrato_ocs_159_2022').
et_legal_relation('c159_2022_norm_0010','duty_to_act','c159_2022_provider','provide_software_updates_and_support','none','general').
et_action_target('c159_2022_norm_0010','provide_software_updates_and_support','customer_software_platform').
action_type('provide_software_updates_and_support').
action_label('provide_software_updates_and_support','provide software updates and support').
instance_of('c159_2022_lm_0010','duty_to_act').
instance_of('c159_2022_lm_0010','hsp_burden_or_lack').
legal_moment_source('c159_2022_lm_0010','c159_2022_norm_0010').
legal_moment_bearer('c159_2022_lm_0010','c159_2022_provider').
legal_moment_action('c159_2022_lm_0010','provide_software_updates_and_support').
legal_moment_condition('c159_2022_lm_0010','none').
legal_moment_part_of_agreement('c159_2022_lm_0010','contrato_ocs_159_2022').
legal_relation_instance('c159_2022_norm_0010','duty_to_act','c159_2022_provider','provide_software_updates_and_support').
document_unit_parent('c159_2022_norm_0011','c159_2022_et_00078').
et_provenance('c159_2022_norm_0011','et_ocs_159_2022',paragraphs([78])).
et_provenance_page('c159_2022_norm_0011','et_ocs_159_2022',pages([31])).
et_clause_scope('c159_2022_norm_0011','general').
contract_clause('contrato_ocs_159_2022','c159_2022_norm_0011','ET 8.2.4','8.2.4. instalar, atualizar e substituir peças e componentes quando da constatação de falhas ou defeitos nestes itens;').
clause_of('c159_2022_norm_0011','contrato_ocs_159_2022').
et_legal_relation('c159_2022_norm_0011','duty_to_act','c159_2022_provider','replace_defective_hardware','when_failures_or_defects_detected','general').
et_action_target('c159_2022_norm_0011','replace_defective_hardware','customer_it_equipment').
action_type('replace_defective_hardware').
action_label('replace_defective_hardware','replace defective hardware').
instance_of('c159_2022_lm_0011','duty_to_act').
instance_of('c159_2022_lm_0011','hsp_burden_or_lack').
legal_moment_source('c159_2022_lm_0011','c159_2022_norm_0011').
legal_moment_bearer('c159_2022_lm_0011','c159_2022_provider').
legal_moment_action('c159_2022_lm_0011','replace_defective_hardware').
legal_moment_condition('c159_2022_lm_0011','when_failures_or_defects_detected').
legal_moment_part_of_agreement('c159_2022_lm_0011','contrato_ocs_159_2022').
document_unit_parent('c159_2022_norm_0012','c159_2022_et_00109').
et_provenance('c159_2022_norm_0012','et_ocs_159_2022',paragraphs([109])).
et_provenance_page('c159_2022_norm_0012','et_ocs_159_2022',pages([33])).
et_clause_scope('c159_2022_norm_0012','general').
contract_clause('contrato_ocs_159_2022','c159_2022_norm_0012','ET 8.10.8','8.10.8. A CONTRATADA será responsável pelo call home, durante o prazo de vigência do contrato.').
clause_of('c159_2022_norm_0012','contrato_ocs_159_2022').
et_legal_relation('c159_2022_norm_0012','duty_to_act','c159_2022_provider','provide_call_home_support','none','general').
et_action_target('c159_2022_norm_0012','provide_call_home_support','call_home_system').
action_type('provide_call_home_support').
action_label('provide_call_home_support','provide call home support').
instance_of('c159_2022_lm_0012','duty_to_act').
instance_of('c159_2022_lm_0012','hsp_burden_or_lack').
legal_moment_source('c159_2022_lm_0012','c159_2022_norm_0012').
legal_moment_bearer('c159_2022_lm_0012','c159_2022_provider').
legal_moment_action('c159_2022_lm_0012','provide_call_home_support').
legal_moment_condition('c159_2022_lm_0012','none').
legal_moment_part_of_agreement('c159_2022_lm_0012','contrato_ocs_159_2022').
legal_relation_instance('c159_2022_norm_0012','duty_to_act','c159_2022_provider','provide_call_home_support').
document_unit_parent('c159_2022_norm_0013','c159_2022_et_00112').
et_provenance('c159_2022_norm_0013','et_ocs_159_2022',paragraphs([112])).
et_provenance_page('c159_2022_norm_0013','et_ocs_159_2022',pages([33])).
et_clause_scope('c159_2022_norm_0013','general').
contract_clause('contrato_ocs_159_2022','c159_2022_norm_0013','ET 8.10.11','8.10.11. A CONTRATADA deverá fornecer ao BNDES um mecanismo de monitoração remoto do funcionamento do sistema de call home.').
clause_of('c159_2022_norm_0013','contrato_ocs_159_2022').
et_legal_relation('c159_2022_norm_0013','duty_to_act','c159_2022_provider','provide_remote_monitoring_mechanism','none','general').
et_action_target('c159_2022_norm_0013','provide_remote_monitoring_mechanism','call_home_system').
action_type('provide_remote_monitoring_mechanism').
action_label('provide_remote_monitoring_mechanism','provide remote monitoring mechanism').
instance_of('c159_2022_lm_0013','duty_to_act').
instance_of('c159_2022_lm_0013','hsp_burden_or_lack').
legal_moment_source('c159_2022_lm_0013','c159_2022_norm_0013').
legal_moment_bearer('c159_2022_lm_0013','c159_2022_provider').
legal_moment_action('c159_2022_lm_0013','provide_remote_monitoring_mechanism').
legal_moment_condition('c159_2022_lm_0013','none').
legal_moment_part_of_agreement('c159_2022_lm_0013','contrato_ocs_159_2022').
legal_relation_instance('c159_2022_norm_0013','duty_to_act','c159_2022_provider','provide_remote_monitoring_mechanism').
document_unit_parent('c159_2022_norm_0014','c159_2022_et_00015').
et_provenance('c159_2022_norm_0014','et_ocs_159_2022',paragraphs([15])).
et_provenance_page('c159_2022_norm_0014','et_ocs_159_2022',pages([27])).
et_clause_scope('c159_2022_norm_0014','general').
contract_clause('contrato_ocs_159_2022','c159_2022_norm_0014','ET 3.3','3.3. A coleta de discos removidos das soluções de armazenamento para localidades externas às dependências do BNDES somente poderá ser realizada mediante procedimento prévio de eliminação definitiva dos dados armazenados por parte do BNDES.').
clause_of('c159_2022_norm_0014','contrato_ocs_159_2022').
et_legal_relation('c159_2022_norm_0014','duty_to_act','c159_2022_customer','erase_data_before_disk_removal','before_external_disk_removal','general').
et_action_target('c159_2022_norm_0014','erase_data_before_disk_removal','customer_disk_data').
action_type('erase_data_before_disk_removal').
action_label('erase_data_before_disk_removal','erase data before disk removal').
instance_of('c159_2022_lm_0014','duty_to_act').
instance_of('c159_2022_lm_0014','sc_burden_or_lack').
legal_moment_source('c159_2022_lm_0014','c159_2022_norm_0014').
legal_moment_bearer('c159_2022_lm_0014','c159_2022_customer').
legal_moment_action('c159_2022_lm_0014','erase_data_before_disk_removal').
legal_moment_condition('c159_2022_lm_0014','before_external_disk_removal').
legal_moment_part_of_agreement('c159_2022_lm_0014','contrato_ocs_159_2022').
document_unit_parent('c159_2022_norm_0015','c159_2022_et_00015').
et_provenance('c159_2022_norm_0015','et_ocs_159_2022',paragraphs([15])).
et_provenance_page('c159_2022_norm_0015','et_ocs_159_2022',pages([27])).
et_clause_scope('c159_2022_norm_0015','general').
contract_clause('contrato_ocs_159_2022','c159_2022_norm_0015','ET 3.3','3.3. A coleta de discos removidos das soluções de armazenamento para localidades externas às dependências do BNDES somente poderá ser realizada mediante procedimento prévio de eliminação definitiva dos dados armazenados por parte do BNDES.').
clause_of('c159_2022_norm_0015','contrato_ocs_159_2022').
et_legal_relation('c159_2022_norm_0015','permission_to_act','c159_2022_provider','remove_disks','only_after_customer_data_erasure','general').
et_action_target('c159_2022_norm_0015','remove_disks','customer_disks').
action_type('remove_disks').
action_label('remove_disks','remove disks').
instance_of('c159_2022_lm_0015','permission_to_act').
instance_of('c159_2022_lm_0015','hsp_entitlement').
legal_moment_source('c159_2022_lm_0015','c159_2022_norm_0015').
legal_moment_bearer('c159_2022_lm_0015','c159_2022_provider').
legal_moment_action('c159_2022_lm_0015','remove_disks').
legal_moment_condition('c159_2022_lm_0015','only_after_customer_data_erasure').
legal_moment_part_of_agreement('c159_2022_lm_0015','contrato_ocs_159_2022').
document_unit_parent('c159_2022_norm_0016','c159_2022_et_00016').
et_provenance('c159_2022_norm_0016','et_ocs_159_2022',paragraphs([16])).
et_provenance_page('c159_2022_norm_0016','et_ocs_159_2022',pages([27])).
et_clause_scope('c159_2022_norm_0016','general').
contract_clause('contrato_ocs_159_2022','c159_2022_norm_0016','ET 3.3.1','3.3.1. Caso não seja possível remover os dados que estejam no disco, o mesmo será destruído pelo BNDES e não poderá ser levado pela CONTRATADA.').
clause_of('c159_2022_norm_0016','contrato_ocs_159_2022').
et_legal_relation('c159_2022_norm_0016','duty_to_act','c159_2022_customer','destroy_nonerasable_disks','if_data_cannot_be_removed','general').
et_action_target('c159_2022_norm_0016','destroy_nonerasable_disks','customer_disks').
action_type('destroy_nonerasable_disks').
action_label('destroy_nonerasable_disks','destroy nonerasable disks').
instance_of('c159_2022_lm_0016','duty_to_act').
instance_of('c159_2022_lm_0016','sc_burden_or_lack').
legal_moment_source('c159_2022_lm_0016','c159_2022_norm_0016').
legal_moment_bearer('c159_2022_lm_0016','c159_2022_customer').
legal_moment_action('c159_2022_lm_0016','destroy_nonerasable_disks').
legal_moment_condition('c159_2022_lm_0016','if_data_cannot_be_removed').
legal_moment_part_of_agreement('c159_2022_lm_0016','contrato_ocs_159_2022').
document_unit_parent('c159_2022_norm_0017','c159_2022_et_00016').
et_provenance('c159_2022_norm_0017','et_ocs_159_2022',paragraphs([16])).
et_provenance_page('c159_2022_norm_0017','et_ocs_159_2022',pages([27])).
et_clause_scope('c159_2022_norm_0017','general').
contract_clause('contrato_ocs_159_2022','c159_2022_norm_0017','ET 3.3.1','3.3.1. Caso não seja possível remover os dados que estejam no disco, o mesmo será destruído pelo BNDES e não poderá ser levado pela CONTRATADA.').
clause_of('c159_2022_norm_0017','contrato_ocs_159_2022').
et_legal_relation('c159_2022_norm_0017','duty_to_omit','c159_2022_provider','remove_disks','if_data_cannot_be_removed','general').
et_action_target('c159_2022_norm_0017','remove_disks','customer_disks').
instance_of('c159_2022_lm_0017','duty_to_omit').
instance_of('c159_2022_lm_0017','hsp_burden_or_lack').
legal_moment_source('c159_2022_lm_0017','c159_2022_norm_0017').
legal_moment_bearer('c159_2022_lm_0017','c159_2022_provider').
legal_moment_action('c159_2022_lm_0017','remove_disks').
legal_moment_condition('c159_2022_lm_0017','if_data_cannot_be_removed').
legal_moment_part_of_agreement('c159_2022_lm_0017','contrato_ocs_159_2022').
contract_risk_allocation('contrato_ocs_159_2022','risk_159_2022_001','Risco Atinente ao Tempo da Execução','Atraso na execução do objeto contratual por culpa da Contratada.','Período sem cobertura dos serviços de suporte e aplicação de penalidades.','Diligência da Contratada na execução contratual.','Contratada').
contract_risk_allocation_source('risk_159_2022_001','doc_ocs_159_2022',47,107).
contract_risk_allocation('contrato_ocs_159_2022','risk_159_2022_002','Risco Atinente ao Tempo da Execução','Fatos retardadores ou impeditivos da execução do Contrato próprios do risco ordinário da atividade empresarial ou da execução.','Período sem cobertura dos serviços de suporte.','Planejamento empresarial.','Contratada').
contract_risk_allocation_source('risk_159_2022_002','doc_ocs_159_2022',47,108).
contract_risk_allocation('contrato_ocs_159_2022','risk_159_2022_003','Risco Atinente ao Tempo da Execução','Atraso na execução do objeto contratual por culpa do BNDES','Período sem cobertura dos serviços de suporte.','Cumprimento pelo BNDES das atividades necessárias a regular execução contratual.','BNDES').
contract_risk_allocation_source('risk_159_2022_003','doc_ocs_159_2022',47,109).
contract_risk_allocation('contrato_ocs_159_2022','risk_159_2022_004','Risco Atinente ao Tempo da Execução','Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual.','Aumento do custo do produto e/ou do serviço.','Revisão de preço.','BNDES').
contract_risk_allocation_source('risk_159_2022_004','doc_ocs_159_2022',47,114).
contract_risk_allocation('contrato_ocs_159_2022','risk_159_2022_005','Risco da Atividade Empresarial','Alteração de enquadramento tributário, em razão do resultado ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária.','Aumento ou diminuição do lucro da Contratada.','Planejamento tributário.','Contratada').
contract_risk_allocation_source('risk_159_2022_005','doc_ocs_159_2022',47,115).
contract_risk_allocation('contrato_ocs_159_2022','risk_159_2022_006','Risco da Atividade Empresarial','Variação da taxa de câmbio','Aumento do custo do produto e/ou do serviço.','Instrumentos financeiros de proteção cambial (hedge).','Contratada').
contract_risk_allocation_source('risk_159_2022_006','doc_ocs_159_2022',47,116).
contract_risk_allocation('contrato_ocs_159_2022','risk_159_2022_007','Risco da Atividade Empresarial','Elevação dos custos operacionais para o desenvolvimento da atividade empresarial em geral e para a execução do objeto em particular, tais como aumento de preço','Aumento do custo do produto e/ou do serviço.','Reajuste anual de preço.','BNDES').
contract_risk_allocation_source('risk_159_2022_007','doc_ocs_159_2022',47,121).
contract_risk_allocation('contrato_ocs_159_2022','risk_159_2022_008','Risco da Atividade Empresarial','Elevação dos custos operacionais definidos na linha anterior, quando superior ao índice de reajuste previsto na Cláusula de Equilíbrio Econômico- Financeiro do Contrato.','Aumento do custo do produto e/ou do serviço.','Planejamento empresarial.','Contratado').
contract_risk_allocation_source('risk_159_2022_008','doc_ocs_159_2022',48,102).
contract_risk_allocation('contrato_ocs_159_2022','risk_159_2022_009','Riscos Trabalhista e Previdenciário','Responsabilização do BNDES por verbas trabalhistas e previdenciárias dos profissionais da Contratada alocados na execução do objeto contratual.','Geração de custos trabalhistas e/ou previdenciários para o BNDES, além de eventuais honorários advocatícios, multas e verbas sucumbenciais.','Ressarcimento, pela Contratada, ou retenção de pagamento e compensação com valores a esta devidos, da quantia despendida pelo BNDES.','Contratada').
contract_risk_allocation_source('risk_159_2022_009','doc_ocs_159_2022',48,103).
contract_risk_allocation('contrato_ocs_159_2022','risk_159_2022_010','Risco Tributário e Fiscal (não tributário)','Responsabilização do BNDES por recolhimento indevido em valor menor ou maior que o necessário, ou ainda de ausência de recolhimento, quando devido, sem que haja culpa do BNDES.','Débito ou crédito tributário ou fiscal (não tributário).','Ressarcimento, pela Contratada, ou retenção de pagamento e compensação com valores a esta devidos, da quantia despendida pelo BNDES.','Contratada').
contract_risk_allocation_source('risk_159_2022_010','doc_ocs_159_2022',48,108).
