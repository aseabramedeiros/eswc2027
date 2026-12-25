% FKM – Contrato OCS 341/2024 – Semantic Onboarding + Ontological Unpacking
% Fonte contratual única: Contrato_OCS_341_2024.pdf; SHA-256 42ef901f153e8ed16bec633cd8df043fb201e16dc2e82e003b6cfe4664d89000
% TBox congelada: KOA_Service_Contract_TBox.pl; SHA-256 e2db51bbfa979f503f3566069a1d5c7614b84c4bb88cb116a30b46b8550f9e21
% ABox independente; fontes, unidades e posições jurídicas do próprio documento.
% Escopo: rhel7_extended_lifecycle_support. Texto nativo e, quando indicado, OCR.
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
onboarding_source('doc_ocs_341_2024','Contrato_OCS_341_2024.pdf','42ef901f153e8ed16bec633cd8df043fb201e16dc2e82e003b6cfe4664d89000',46).
fkm_document_for_contract('doc_ocs_341_2024','contrato_ocs_341_2024').
source_page('doc_ocs_341_2024',1,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CONTRATO OCS Nº 341/2024 CONTRATO SAP Nº 4400006128 CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E SYSTEM MANAGER TECNOLOGIA E INFORMÁTICA LTDA, NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e SYSTEM MANAGER TECNOLOGIA E INFORMÁTICA LTDA, com sede na Rua Pamplona, 145 Sala – 507 – Jardim Paulista – São Paulo/SP – CEP: 01405-000, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 10.858.890/0001-20, doravante denominada simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 023/2024 - BNDES, autorizado em 10/09/2024, por intermédio da IP ATI/DESET nº 13/2024, de 06/09/2024, conforme previsão orçamentária sob rubrica n° 3101700020, código SAP nº 3010501, centro de custo nº BN00004000 – CCTI1, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes: 1').
source_page('doc_ocs_341_2024',2,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto a prestação de serviços de atualização e suporte técnico estendido para o sistema operacional Red Hat Enterprise Linux 7, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 023/2024 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA SEGUNDA – VIGÊNCIA O presente Contrato terá duração de 12 (doze) meses, a contar da data de sua assinatura, podendo ser prorrogado, mediante aditivo, por até 36 (trinta e seis) meses. Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato. Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual. Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando- se a assinatura do CONTRATADO Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato. 2').
source_page('doc_ocs_341_2024',3,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA QUARTA – RECEBIMENTO DO OBJETO O BNDES efetuará o recebimento do objeto, através do Gestor do Contrato e/ou da Comissão de Recebimento, mencionado(s) na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato. CLÁUSULA QUINTA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 183.940,00 (cento e oitenta e três mil, novecentos e quarenta reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento. Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato. Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis. Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO. Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso 3').
source_page('doc_ocs_341_2024',4,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato. CLÁUSULA SEXTA – PAGAMENTO O BNDES efetuará o pagamento referente ao objeto deste Contrato, em parcela única, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), observado o disposto no Anexo I (Termo de Referência) deste Instrumento. Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem. Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso. Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento. Parágrafo Quarto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante 4').
source_page('doc_ocs_341_2024',5,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento. Parágrafo Quinto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações: I. número da Ordem de Compra/Serviço – OCS; II. número SAP do Contrato; III. número do pedido SAP, a ser informado pelo Gestor do Contrato; IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato; V. descrição detalhada do objeto executado e dos respectivos valores; VI. período de referência da execução do objeto; VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso; VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal; IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores; X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES; XI. CNPJ do tomador do serviço: 33.657.248/0001-89; XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso; XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF; XIV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF. Parágrafo Sexto Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios. 5').
source_page('doc_ocs_341_2024',6,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Sétimo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável. Parágrafo Oitavo O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento. Parágrafo Nono Ao documento fiscal ou equivalente legal deverão ser anexados: I. certidões de regularidade fiscal exigidas na fase de habilitação; II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso; III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado; Parágrafo Décimo Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES. 6').
source_page('doc_ocs_341_2024',7,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Décimo Primeiro Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO. Parágrafo Décimo Segundo Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação. Parágrafo Décimo Terceiro No caso de inadimplemento total ou parcial do presente Contrato, o BNDES enviará e- mail ao CONTRATADO, solicitando, conforme o caso, a devolução total ou proporcional dos valores antecipados, que deverá ocorrer no prazo de até 10 (dez) dias corridos, contados da data da solicitação, sob pena de pagamento de multa de 1 % (um por cento) sobre os valores antecipados, por dia de atraso, até o limite de 30 % (trinta por cento). Parágrafo Décimo Quarto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade. CLÁUSULA SÉTIMA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços. Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 01/10/2024, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice Custo da Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica 7').
source_page('doc_ocs_341_2024',8,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Aplicada – IPEA, acumulado, sobre o preço referido na Cláusula de Preço deste Instrumento. Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte: I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador; II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado. Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES. Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que: I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a 8').
source_page('doc_ocs_341_2024',9,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços; II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços; III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão. Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico- financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este: I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior. Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo. CLÁUSULA OITAVA – MATRIZ DE RISCOS O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e 9').
source_page('doc_ocs_341_2024',10,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo IV deste Contrato. Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato. Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO. CLÁUSULA NONA – GARANTIA CONTRATUAL O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 9.197,00 (nove mil, cento e noventa e sete reais), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais. I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação; II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes. III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. 10').
source_page('doc_ocs_341_2024',11,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes. Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES. Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES. Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES. 11').
source_page('doc_ocs_341_2024',12,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Quinto A garantia contratual deverá cobrir: I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento; II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral; III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes; IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato; V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO; VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva. Parágrafo Sexto Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual. Parágrafo Sétimo Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber. CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO: I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES; 12').
source_page('doc_ocs_341_2024',13,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação; III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução; IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato; V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade; VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável; VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006; VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato; IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato; X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento; XI. fornecer informações para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climático, relacionados ao objeto do contrato; XII. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal. 13').
source_page('doc_ocs_341_2024',14,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 XIII. garantir que o objeto do Contrato não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo o CONTRATADO ser instado a intervir no processo; XIV. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES; XV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato. CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental. Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a: I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo; II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato; III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau; IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa 14').
source_page('doc_ocs_341_2024',15,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes; V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição; VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato. Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção. Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé. Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato. Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através 15').
source_page('doc_ocs_341_2024',16,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307). CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços: I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações; II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito; III. sempre que tiver acesso às informações mencionadas no inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação; IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato; V. apresentar, caso solicitado pelo Gestor do Contrato, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e 16').
source_page('doc_ocs_341_2024',17,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato. CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que: I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular; II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO; V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; 17').
source_page('doc_ocs_341_2024',18,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação; VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados; IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais; X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais; XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas; XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais; XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada; XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal. 18').
source_page('doc_ocs_341_2024',19,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados. Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato. Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato. Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal. 19').
source_page('doc_ocs_341_2024',20,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação). Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima. CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES: I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato; II. designar, como Gestor do Contrato, o Coordenador de Serviços da ATI/DESET/GPRO, função atualmente exercida pelo funcionário Alexandre Britto Goulart, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas; III. designar o substituto do Gestor do Contrato, para atuar em sua eventual ausência; IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO; V. designar, se for o caso, a Comissão de Recebimento, que poderá realizar o recebimento do objeto, em conjunto com o Gestor do Contrato; VI. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES; VII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e VIII. comunicar ao CONTRATADO, por escrito: 20').
source_page('doc_ocs_341_2024',21,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato. CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente. Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso. Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação. 21').
source_page('doc_ocs_341_2024',22,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo. Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos: I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e II. manutenção de todas as condições contratuais e requisitos de habilitação originais. Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes. Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato. CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades: I. advertência; II. multa, de acordo com o Anexo I (Termo de Referência); e III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. 22').
source_page('doc_ocs_341_2024',23,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato. Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades. Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos. Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013. Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência). Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que: I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos; 23').
source_page('doc_ocs_341_2024',24,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação; III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados. CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que: I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato). Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar. Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente. Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar. CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda: 24').
source_page('doc_ocs_341_2024',25,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão; II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos; III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais; IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo; V. quando for decretada a falência do CONTRATADO; VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação; VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação; VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal; IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES; X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual; XI. em razão da dissolução do CONTRATADO; XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato. Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias. Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial. 25').
source_page('doc_ocs_341_2024',26,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto. Parágrafo Primeiro Integram o presente Contrato: Anexo I – Termo de Referência Anexo II – Proposta Anexo III – Matriz de Risco Anexo IV – Termo de Confidencialidade para Representante Legal Anexo V – Minuta de Termo de Confidencialidade para Profissionais Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo. CLÁUSULA VIGÉSIMA PRIMEIRA – FORO É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento. As folhas deste contrato foram conferidas por Juliane Fonseca e Silva, advogada do BNDES, OAB/RJ n.º 195.994, por autorização do representante legal que o assina. _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES _____________________________________________________________________ SYSTEM MANAGER TECNOLOGIA E INFORMÁTICA LTDA Testemunhas: __________________________________ __________________________________ 26').
source_page('doc_ocs_341_2024',27,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO I - TERMO DE REFERÊNCIA (“ESPECIFICAÇÕES TÉCNICAS”) 1. OBJETO 1.1. Contratação de serviço de suporte estendido de ciclo de vida do sistema operacional Red Hat Enterprise Linux (RHEL) versão 7, nas quantidades e especificações descritas na tabela a seguir: Item Código Tipo de Subscrição Qtd 1.1.1. RH00271 RHEL Extended Lifecycle Support – (Unlimited 17 Guests) 1.1.2. RH00270 RHEL Extended Lifecycle Support – 17 (Physical/virtual Nodes) 2. DESCRIÇÃO DO OBJETO 2.1. O serviço de suporte estendido ao ciclo de vida deve prover suporte ao sistema operacional RHEL versão 7 para as licenças do tipo Virtual Datacenter (Unlimited Guests) e Physical/virtual Nodes nas modalidades Standard e Premium instalados em arquitetura x86 (64 bit). 2.2. O serviço também inclui suporte ao RHEL for SAP Solutions, aos Add-ons High Availability e Resilient Storage. 2.3. O serviço contempla correções de segurança (CVEs) críticas e importantes, correção de erros urgentes (bug fixes) minimamente para os pacotes: bind, bash, chrony, grub2, grubby, glibc, gnutls, httpd, kernel, libgcrypt, libvirt, nss, openssh, openssl, python 2.7, qemu-kvm, rpm, sudo, systemd, wget, yum. 2.4. O serviço de suporte estendido ao ciclo de vida é um add-on, ou seja, adiciona as funcionalidades descritas anteriormente às subscrições de RHEL já contratadas pelo BNDES. 2.5. Caso as condições do serviço sejam alteradas, o escopo e os produtos por ele contemplados definidos na tabela do subitem 1.1 não deverão ser prejudicados, devendo a CONTRATADA comunicar ao BNDES, preservando os direitos decorrentes da relação contratual firmada com base na presente Especificação Técnica. 3. VIGÊNCIA E PRAZOS E CONDIÇÕES DE ENTREGA 3.1. A vigência do Contrato será de 12 (doze) meses a contar da data de sua assinatura, prorrogável até o limite de 36 (trinta e seis) meses. 27').
source_page('doc_ocs_341_2024',28,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 3.2. A CONTRATADA deve ativar o serviço junto à Red Hat em até 10 dias corridos, contados da solicitação do BNDES. 3.3. Após a comprovação da ativação do serviço de suporte estendido a Comissão de Recebimento emitirá o Termo de Recebimento Provisório referente às quantidades ativadas. A Comissão de Recebimento terá o prazo de até 10 (dez) dias corridos após emissão do Termo de Recebimento Provisório, para verificação da adequação da solução aos critérios definidos nestas Especificações Técnicas, podendo solicitar à CONTRATADA as correções que se fizerem necessárias. Após a verificação da conformidade do serviço, será emitido o Termo de Recebimento Definitivo referente as quantidades ativadas. 3.3.1. Em caso de prorrogação contratual, esta comprovação deverá ser emitida a cada período de renovação anual do serviço de suporte estendido ao ciclo de vida do sistema operacional RHEL. 4. CONDIÇÕES DE PAGAMENTO 4.1. O BNDES efetuará o pagamento referente aos serviços de suporte estendido ao ciclo de vida do sistema operacional RHEL em uma parcela anual, mediante comprovação de que a CONTRATADA firmou o serviço junto à fabricante em favor do BNDES para prestação dos 12 meses de contrato, após emissão de Termo de Recebimento Definitivo emitido pelo BNDES. 4.2. O pagamento a ser efetuado em favor da CONTRATADA estará sujeito, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pela CONTRATADA. 4.3. Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pela CONTRATADA. 5. PENALIDADES 5.1. Em descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer obrigações contratuais e/ou legais, sem motivo justificado, a CONTRATADA ficará sujeita às seguintes penalidades: 5.1.1. Advertência; 28').
source_page('doc_ocs_341_2024',29,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 5.1.2. Multa de até 0,1% por dia corrido de atraso na ativação do serviço de extensão de ciclo de vida do suporte ao sistema operacional RHEL, aplicada sobre o valor da parcela contratual descumprida, limitada a 10% do valor global do contrato. 5.1.3. Multa de até 10%, apurada de acordo com a gravidade da infração, incidente sobre o valor global do Contrato; e 5.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a dois anos, apurado em razão da natureza e gravidade da infração cometida. 5.2. O valor da multa poderá ser descontado da Nota Fiscal/fatura ou de crédito existente em favor do BNDES em relação à CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei. 5.3. Em qualquer hipótese de aplicação de sanções serão assegurados à CONTRATADA o contraditório e a ampla defesa. 5.4. O total das multas aplicadas não poderá exceder a 30% do valor global do contrato. 5.5. A aplicação das sanções previstas não impede a extinção do Contrato pelo BNDES nas hipóteses legalmente previstas e conforme estabelecido naquele instrumento. 6. REAJUSTE 6.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo. 7. DOCUMENTAÇÃO PARA ACEITAÇÃO DA PROPOSTA DE PREÇO Item Código Tipo de Subscrição Qtd Valor Valor Total Anual Unitário Anual RHEL Extended RH0027 1 Lifecycle Support – 17 1 Unlimited Guests (A0) (A = 52 x A0) 29').
source_page('doc_ocs_341_2024',30,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 RHEL Extended RH0027 2 Lifecycle Support – 17 0 Physical/virtual Nodes (B0) (B = 17 x B0) Valor Global (12 meses) (T = A+B) 8. DOCUMENTAÇÃO PARA ACEITAÇÃO DA PROPOSTA DE PREÇO 8.1. Os Licitantes deverão apresentar Planilha de Preços, observando o modelo a seguir, contendo valores unitários anuais e totais. 8.2. Nos preços cotados devem estar incluídas todas as despesas com encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis, necessários ao integral cumprimento do objeto contratado. 8.3. Deverá ser apresentada declaração da LICITANTE VENCEDORA de que está autorizada pelo fabricante para comercializar as subscrições da solução integrante do objeto destas Especificações Técnicas, e de que não obteve vantagens comerciais junto ao fabricante (registro de oportunidade). 9. VALOR ESTIMADO DA LICITAÇÃO 9.1. O valor global máximo estimado para a contratação é de até R$ 186.319,32 (cento e oitenta e seis mil, trezentos e dezenove reais e trinta e dois centavos conforme tabela a seguir: Tipo de VALOR UNITÁRIO Código QTE. VALOR TOTAL ANUAL Subscrição ANUAL RHEL Extended Lifecycle RH00270 Support - R$ 2.769,82 17 R$ 47.086,94 Physical/virtual Nodes RHEL Extended Lifecycle RH00271 Support - R$ 8.190,14 17 R$ 139.232,38 Unlimited Guests 30').
source_page('doc_ocs_341_2024',31,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 R$ 186.319,32 10. GARANTIA CONTRATUAL 10.1. A LICITANTE vencedora deverá prestar garantia contratual no valor equivalente a 5% (cinco por cento) sobre o valor do Contrato, na modalidade que vier a escolher, dentre as previstas no parágrafo primeiro do artigo 70, da Lei nº 13.303/2016, no prazo máximo de até 10 (dez) dias úteis, prorrogável por igual período, a critério do BNDES, contado a partir da convocação do BNDES. 31').
source_page('doc_ocs_341_2024',32,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO II – PROPOSTA 32').
source_page('doc_ocs_341_2024',33,'& SMANAGER 2 DRIVING BUSINESS INNOVATION PROPOSTA PREGAO ELETRONICO N° 023/2024 - BNDES LICITANTE: System Manager Tecnologia e Informatica Ltda, CNPJ: 10.858.890/0001-20 ENDERECO: Rua Pamplona, 145-Sala-507-Jardim Paulista-Sao Paulo-SP-Cep:n°01405-000 TELE MAIL: SE Osmanacer@tec.br RE seNTANTE LEGAL: Leandro Jacinto da Silva NACIONALIDADE: Brasileiro ESTADO CIVIL: P mpresario FUNCAO NA SOCIEDADE: Diretor Comercial R CP aT a . i ESTABELECIMENTOS VINCULADOS A EXECUCAO CONTRATUAL (MATRIZI/FILIAL): RAZAO SOCIAL: System Manager Tecnologia em Informatica Itda CNPJ: 10.858.890/0001-20 ENDERECO: rua Pamplona, 145 — Sala 507 Descri¢ao do objeto ofertado: Contratagao de servico de suporte estendido de ciclo de vida do sistema operacional Red Hat Enterprise Linux (RHEL) versao 7. versao 7. A System Manager Tecnologia em informatica Itda, declara ter ciéncia e aceitar todas as exigéncias do Edital do Pregao em referéncia, bem como todas as condi¢ées de execucao do objeto, propondo sua execucao pelo valor global de R$ 183.940,00 (Cento e Oitenta e Trés Mil, Novecentos e Quarenta Reais) Valor Cédigo tipo de Subscrigao unitario |Valor Total Anual Anual RHEL Extended Lifecycle Support Pos fm] Pees [ir| ree oa reso] RHEL Extend Lifecycle Support - Declara ainda, conforme disposto no Anexo | da Instruc¢ao Normativa SGD/ME n° 01/2019, ba seada no Acérdao n° 2.569/2018 do Plenario do TCU, a nao ocorréncia de registro de oportu nidade, em atenc¢4o a garantia dos principios da isonomia e da sele¢do da proposta mais van tajosa.').
source_page('doc_ocs_341_2024',34,'& SMANAGER : DRIVING BUSINESS INNOVATION Declara, outrossim, que o valor proposto inclui todas as despesas e custos, diretos e indiretos (tias como tributos, encargos sociais e trabalhistas, contribuicdes, transporte, viagens, seguro e insumos), necessarios ao cumprimento integral do objeto. Por fim, 0 licitante System Manager Tecnologia em Informatica Itda informa que a validade da presente proposta é de 60 (sessenta) dias. LEANDRO__ Assinado de forma digital JACINTO DA jxtnnooa Ce | SILVA Dados: 2024.10.01 | | 16:40:31 -03''00° Leandro Jacinto da Silva Le RC: CF a Tel:').
source_page('doc_ocs_341_2024',35,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO III – MATRIZ DE RISCOS A. Riscos atinentes ao tempo da execução Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Atraso na execução do objeto Período sem cobertura dos 01. Diligência da Contratada contratual por culpa da serviços de suporte e na execução contratual. Contratada. orientação técnica e 02. O pagamento referente aplicação de penalidades. ao período de 1 ano só é efetuado após a comprovação da ativação do serviço de atualização e suporte técnico no sistema de licenciamento do fabricante. Fatos retardadores ou Período sem cobertura dos 01. Planejamento impeditivos da execução do serviços de suporte e empresarial. Contrato próprios do risco orientação técnica. ordinário da atividade empresarial ou da execução. Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Atraso na execução do objeto Período sem cobertura dos 01. Cumprimento pelo contratual por culpa do serviços de suporte e BNDES das atividades BNDES. orientação técnica. necessárias a regular execução contratual. 02. O pagamento só é iniciado após o início da comprovação da prestação do serviço. Fatos retardadores ou Aumento do custo do produto 01. Revisão de preço. impeditivos da execução do e/ou do serviço. 35').
source_page('doc_ocs_341_2024',36,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Descrição Consequência Medidas Mitigadoras Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. B. Riscos da Atividade Empresarial Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Alteração de enquadramento Aumento ou diminuição do 01. Planejamento tributário. tributário, em razão do lucro da Contratada. resultado ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária. Variação da inflação. Aumento do custo do produto 01. Reajuste pelo ICTI. e/ou do serviço. Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Perda da condição de Período sem cobertura dos 01. Negociação com parceira comercial do serviços de suporte e fabricante para manter a fabricante por parte da orientação técnica. prestação do serviço. Contratada. 02. Convocação do segundo colocado no certame. 36').
source_page('doc_ocs_341_2024',37,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Descrição Consequência Medidas Mitigadoras Alterações no modelo de Possível redução no número 01. Negociação com comercialização e prestação de incidentes que podem ser fabricante para se adequar do serviço pela fabricante. abertos e eventual aumento ao novo modelo. do custo para prestação do serviço. C. Riscos Técnicos e Operacionais Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Impossibilidade de instalação Problemas na operação do 01. Mapeamento de de atualização e/ou correção software. customizações e fornecida nos termos dos planejamento na serviços de suporte, em implementação de melhorias decorrência de customização do software. realizada pelo BNDES e/ou terceiro a seu serviço. D. Riscos Tributários e Fiscais Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Responsabilização do Débito ou crédito tributário ou 01. Ressarcimento, pela BNDES por recolhimento fiscal (não tributário). Contratada, ou retenção de indevido em valor menor ou pagamento e compensação maior que o necessário, ou com valores a esta devidos, ainda de ausência de da quantia despendida pelo recolhimento, quando devido, BNDES. sem que haja culpa do BNDES. 37').
source_page('doc_ocs_341_2024',38,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO IV – TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS PARA CONTRATOS ADMINISTRATIVOS SYSTEM MANAGER TECNOLOGIA E INFORMÁTICA LTDA, com sede na Rua Pamplona, 145 Sala – 507 – Jardim Paulista – São Paulo/SP – CEP: 01405-000, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 10.858.890/0001-20, por intermédio de seu representante legal Leandro Jacinto da Silva, RG: 23.001.329-6 CPF:163.233.068-75, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 341/2024, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; 38').
source_page('doc_ocs_341_2024',39,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do Contrato OCS nº 341/2024. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 341/2024, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 341/2024, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não 39').
source_page('doc_ocs_341_2024',40,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 utilizar qualquer informação sigilosa ou confidencial, dado pessoal a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 341/2024, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais que tiver acesso em razão de seu relacionamento com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e 40').
source_page('doc_ocs_341_2024',41,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA NONA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 341/2024. DE ACORDO, RESPONSÁVEL 41').
source_page('doc_ocs_341_2024',42,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO V - MINUTA DE TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS PARA PROFISSIONAIS (identificação – Nome e CPF) , doravante designado simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 341/2024, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO SISTEMA BNDES; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; 42').
source_page('doc_ocs_341_2024',43,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 341/2024. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 341/2024, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 341/2024, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial e dados pessoais a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. 43').
source_page('doc_ocs_341_2024',44,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais a que tiver acesso em razão do Contrato OCS nº 341/2024, com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, as EMPRESAS DO SISTEMA BNDES, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. 44').
source_page('doc_ocs_341_2024',45,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº 341/2024, e abrangem as informações presentes e futuras. DE ACORDO, Rio de Janeiro, de de 2024 RESPONSÁVEL 45').
source_page('doc_ocs_341_2024',46,'Lista de Assinaturas Sistema SMD / Trâmite: 152069').
% Página PDF 33: texto transcrito por OCR; conferir no original.
% Página PDF 34: texto transcrito por OCR; conferir no original.
instance_of('contrato_ocs_341_2024','legal_service_agreement').
contract('contrato_ocs_341_2024').
instance_of('c341_2024_provider','agent').
plays_role('c341_2024_provider','hired_service_provider_role','contrato_ocs_341_2024').
instance_of('c341_2024_customer','agent').
plays_role('c341_2024_customer','service_customer_role','contrato_ocs_341_2024').
contract_metadata('contrato_ocs_341_2024','numero_ocs','341/2024').
contract_metadata_source('contrato_ocs_341_2024','numero_ocs','doc_ocs_341_2024',1).
contract_metadata('contrato_ocs_341_2024','numero_sap','4400006128').
contract_metadata_source('contrato_ocs_341_2024','numero_sap','doc_ocs_341_2024',1).
contract_metadata('contrato_ocs_341_2024','contratante','BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
contract_metadata_source('contrato_ocs_341_2024','contratante','doc_ocs_341_2024',1).
contract_metadata('contrato_ocs_341_2024','contratado','SYSTEM MANAGER TECNOLOGIA E INFORMÁTICA LTDA').
contract_metadata_source('contrato_ocs_341_2024','contratado','doc_ocs_341_2024',1).
contract_metadata('contrato_ocs_341_2024','tipo_contrato','CONTRATO DE PRESTAÇÃO DE SERVIÇOS').
contract_metadata_source('contrato_ocs_341_2024','tipo_contrato','doc_ocs_341_2024',1).
contract_metadata('contrato_ocs_341_2024','escopo','rhel7_extended_lifecycle_support').
contract_metadata_source('contrato_ocs_341_2024','escopo','doc_ocs_341_2024',1).
contract_metadata('contrato_ocs_341_2024','valor_maximo_centavos_brl',18394000).
contract_metadata_source('contrato_ocs_341_2024','valor_maximo_centavos_brl','doc_ocs_341_2024',3).
onboarding_scope('doc_ocs_341_2024',pages(1,26),'contract_body').
onboarding_scope('doc_ocs_341_2024',pages(27,31),'technical_specification').
et_document('et_ocs_341_2024','Contrato_OCS_341_2024.pdf','42ef901f153e8ed16bec633cd8df043fb201e16dc2e82e003b6cfe4664d89000').
et_document_title('et_ocs_341_2024','Anexo I – Termo de Referência / Especificações Técnicas').
et_document_origin('et_ocs_341_2024','user_supplied_contract_pdf_annex').
et_document_for_contract('et_ocs_341_2024','contrato_ocs_341_2024').
et_document_pdf_pages('et_ocs_341_2024',[27,28,29,30,31]).
contract_source_unit('doc_ocs_341_2024',1,'preamble','CONTRATO OCS Nº 341/2024 CONTRATO SAP Nº 4400006128 CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E SYSTEM MANAGER TECNOLOGIA E INFORMÁTICA LTDA, NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e SYSTEM MANAGER TECNOLOGIA E INFORMÁTICA LTDA, com sede na Rua Pamplona, 145 Sala – 507 – Jardim Paulista – São Paulo/SP – CEP: 01405-000, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 10.858.890/0001-20, doravante denominada simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 023/2024 - BNDES, autorizado em 10/09/2024, por intermédio da IP ATI/DESET nº 13/2024, de 06/09/2024, conforme previsão orçamentária sob rubrica n° 3101700020, código SAP nº 3010501, centro de custo nº BN00004000 – CCTI1, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
contract_source_location('doc_ocs_341_2024',1,[1]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0001','Preâmbulo','CONTRATO OCS Nº 341/2024 CONTRATO SAP Nº 4400006128 CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E SYSTEM MANAGER TECNOLOGIA E INFORMÁTICA LTDA, NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e SYSTEM MANAGER TECNOLOGIA E INFORMÁTICA LTDA, com sede na Rua Pamplona, 145 Sala – 507 – Jardim Paulista – São Paulo/SP – CEP: 01405-000, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 10.858.890/0001-20, doravante denominada simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 023/2024 - BNDES, autorizado em 10/09/2024, por intermédio da IP ATI/DESET nº 13/2024, de 06/09/2024, conforme previsão orçamentária sob rubrica n° 3101700020, código SAP nº 3010501, centro de custo nº BN00004000 – CCTI1, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
clause_of('c341_2024_body_0001','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0001','doc_ocs_341_2024',paragraphs([1])).
contract_provenance_page('c341_2024_body_0001','doc_ocs_341_2024',pages([1])).
contract_source_unit('doc_ocs_341_2024',2,'1.cap','CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto a prestação de serviços de atualização e suporte técnico estendido para o sistema operacional Red Hat Enterprise Linux 7, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 023/2024 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_341_2024',2,[2]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0002','CLÁUSULA PRIMEIRA – OBJETO','CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto a prestação de serviços de atualização e suporte técnico estendido para o sistema operacional Red Hat Enterprise Linux 7, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 023/2024 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c341_2024_body_0002','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0002','doc_ocs_341_2024',paragraphs([2])).
contract_provenance_page('c341_2024_body_0002','doc_ocs_341_2024',pages([2])).
contract_clause('contrato_ocs_341_2024','c341_2024_norm_0001','CLÁUSULA PRIMEIRA – OBJETO','CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto a prestação de serviços de atualização e suporte técnico estendido para o sistema operacional Red Hat Enterprise Linux 7, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 023/2024 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c341_2024_norm_0001','contrato_ocs_341_2024').
contract_provenance('c341_2024_norm_0001','doc_ocs_341_2024',paragraphs([2])).
contract_provenance_page('c341_2024_norm_0001','doc_ocs_341_2024',pages([2])).
document_unit_parent('c341_2024_norm_0001','c341_2024_body_0002').
action_type('provide_technical_support').
action_label('provide_technical_support','provide technical support').
contract_legal_relation('c341_2024_norm_0001','duty_to_act','c341_2024_provider','provide_technical_support','none','general').
contract_action_target('c341_2024_norm_0001','provide_technical_support','customer_systems').
instance_of('c341_2024_lm_0001','duty_to_act').
instance_of('c341_2024_lm_0001','hsp_burden_or_lack').
legal_moment_source('c341_2024_lm_0001','c341_2024_norm_0001').
legal_moment_bearer('c341_2024_lm_0001','c341_2024_provider').
legal_moment_action('c341_2024_lm_0001','provide_technical_support').
legal_moment_condition('c341_2024_lm_0001','none').
legal_moment_part_of_agreement('c341_2024_lm_0001','contrato_ocs_341_2024').
legal_relation_instance('c341_2024_norm_0001','duty_to_act','c341_2024_provider','provide_technical_support').
contract_source_unit('doc_ocs_341_2024',3,'2.cap','CLÁUSULA SEGUNDA – VIGÊNCIA O presente Contrato terá duração de 12 (doze) meses, a contar da data de sua assinatura, podendo ser prorrogado, mediante aditivo, por até 36 (trinta e seis) meses.').
contract_source_location('doc_ocs_341_2024',3,[2]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0003','CLÁUSULA SEGUNDA – VIGÊNCIA','CLÁUSULA SEGUNDA – VIGÊNCIA O presente Contrato terá duração de 12 (doze) meses, a contar da data de sua assinatura, podendo ser prorrogado, mediante aditivo, por até 36 (trinta e seis) meses.').
clause_of('c341_2024_body_0003','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0003','doc_ocs_341_2024',paragraphs([3])).
contract_provenance_page('c341_2024_body_0003','doc_ocs_341_2024',pages([2])).
contract_source_unit('doc_ocs_341_2024',4,'2.Parágrafo Primeiro','Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato.').
contract_source_location('doc_ocs_341_2024',4,[2]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0004','CLÁUSULA SEGUNDA – VIGÊNCIA – Parágrafo Primeiro','Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato.').
clause_of('c341_2024_body_0004','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0004','doc_ocs_341_2024',paragraphs([4])).
contract_provenance_page('c341_2024_body_0004','doc_ocs_341_2024',pages([2])).
contract_source_unit('doc_ocs_341_2024',5,'2.Parágrafo Segundo','Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual.').
contract_source_location('doc_ocs_341_2024',5,[2]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0005','CLÁUSULA SEGUNDA – VIGÊNCIA – Parágrafo Segundo','Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual.').
clause_of('c341_2024_body_0005','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0005','doc_ocs_341_2024',paragraphs([5])).
contract_provenance_page('c341_2024_body_0005','doc_ocs_341_2024',pages([2])).
contract_source_unit('doc_ocs_341_2024',6,'2.Parágrafo Terceiro','Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando- se a assinatura do CONTRATADO').
contract_source_location('doc_ocs_341_2024',6,[2]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0006','CLÁUSULA SEGUNDA – VIGÊNCIA – Parágrafo Terceiro','Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando- se a assinatura do CONTRATADO').
clause_of('c341_2024_body_0006','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0006','doc_ocs_341_2024',paragraphs([6])).
contract_provenance_page('c341_2024_body_0006','doc_ocs_341_2024',pages([2])).
contract_source_unit('doc_ocs_341_2024',7,'2.Parágrafo Quarto','Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato.').
contract_source_location('doc_ocs_341_2024',7,[2]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0007','CLÁUSULA SEGUNDA – VIGÊNCIA – Parágrafo Quarto','Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato.').
clause_of('c341_2024_body_0007','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0007','doc_ocs_341_2024',paragraphs([7])).
contract_provenance_page('c341_2024_body_0007','doc_ocs_341_2024',pages([2])).
contract_source_unit('doc_ocs_341_2024',8,'3.cap','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_341_2024',8,[3]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0008','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c341_2024_body_0008','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0008','doc_ocs_341_2024',paragraphs([8])).
contract_provenance_page('c341_2024_body_0008','doc_ocs_341_2024',pages([3])).
contract_source_unit('doc_ocs_341_2024',9,'4.cap','CLÁUSULA QUARTA – RECEBIMENTO DO OBJETO O BNDES efetuará o recebimento do objeto, através do Gestor do Contrato e/ou da Comissão de Recebimento, mencionado(s) na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_341_2024',9,[3]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0009','CLÁUSULA QUARTA – RECEBIMENTO DO OBJETO','CLÁUSULA QUARTA – RECEBIMENTO DO OBJETO O BNDES efetuará o recebimento do objeto, através do Gestor do Contrato e/ou da Comissão de Recebimento, mencionado(s) na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c341_2024_body_0009','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0009','doc_ocs_341_2024',paragraphs([9])).
contract_provenance_page('c341_2024_body_0009','doc_ocs_341_2024',pages([3])).
contract_source_unit('doc_ocs_341_2024',10,'5.cap','CLÁUSULA QUINTA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 183.940,00 (cento e oitenta e três mil, novecentos e quarenta reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
contract_source_location('doc_ocs_341_2024',10,[3]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0010','CLÁUSULA QUINTA – PREÇO','CLÁUSULA QUINTA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 183.940,00 (cento e oitenta e três mil, novecentos e quarenta reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
clause_of('c341_2024_body_0010','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0010','doc_ocs_341_2024',paragraphs([10])).
contract_provenance_page('c341_2024_body_0010','doc_ocs_341_2024',pages([3])).
contract_clause('contrato_ocs_341_2024','c341_2024_norm_0002','CLÁUSULA QUINTA – PREÇO','CLÁUSULA QUINTA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 183.940,00 (cento e oitenta e três mil, novecentos e quarenta reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
clause_of('c341_2024_norm_0002','contrato_ocs_341_2024').
contract_provenance('c341_2024_norm_0002','doc_ocs_341_2024',paragraphs([10])).
contract_provenance_page('c341_2024_norm_0002','doc_ocs_341_2024',pages([3])).
document_unit_parent('c341_2024_norm_0002','c341_2024_body_0010').
action_type('pay_contract_price').
action_label('pay_contract_price','pay contract price').
contract_legal_relation('c341_2024_norm_0002','duty_to_act','c341_2024_customer','pay_contract_price','after_contract_performance','general').
contract_action_target('c341_2024_norm_0002','pay_contract_price','contract_price').
instance_of('c341_2024_lm_0002','duty_to_act').
instance_of('c341_2024_lm_0002','sc_burden_or_lack').
legal_moment_source('c341_2024_lm_0002','c341_2024_norm_0002').
legal_moment_bearer('c341_2024_lm_0002','c341_2024_customer').
legal_moment_action('c341_2024_lm_0002','pay_contract_price').
legal_moment_condition('c341_2024_lm_0002','after_contract_performance').
legal_moment_part_of_agreement('c341_2024_lm_0002','contrato_ocs_341_2024').
contract_source_unit('doc_ocs_341_2024',11,'5.Parágrafo Primeiro','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
contract_source_location('doc_ocs_341_2024',11,[3]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0011','CLÁUSULA QUINTA – PREÇO – Parágrafo Primeiro','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
clause_of('c341_2024_body_0011','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0011','doc_ocs_341_2024',paragraphs([11])).
contract_provenance_page('c341_2024_body_0011','doc_ocs_341_2024',pages([3])).
contract_source_unit('doc_ocs_341_2024',12,'5.Parágrafo Segundo','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
contract_source_location('doc_ocs_341_2024',12,[3]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0012','CLÁUSULA QUINTA – PREÇO – Parágrafo Segundo','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
clause_of('c341_2024_body_0012','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0012','doc_ocs_341_2024',paragraphs([12])).
contract_provenance_page('c341_2024_body_0012','doc_ocs_341_2024',pages([3])).
contract_source_unit('doc_ocs_341_2024',13,'5.Parágrafo Terceiro','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
contract_source_location('doc_ocs_341_2024',13,[3]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0013','CLÁUSULA QUINTA – PREÇO – Parágrafo Terceiro','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
clause_of('c341_2024_body_0013','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0013','doc_ocs_341_2024',paragraphs([13])).
contract_provenance_page('c341_2024_body_0013','doc_ocs_341_2024',pages([3])).
contract_source_unit('doc_ocs_341_2024',14,'5.Parágrafo Quarto','Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
contract_source_location('doc_ocs_341_2024',14,[3,4]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0014','CLÁUSULA QUINTA – PREÇO – Parágrafo Quarto','Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
clause_of('c341_2024_body_0014','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0014','doc_ocs_341_2024',paragraphs([14])).
contract_provenance_page('c341_2024_body_0014','doc_ocs_341_2024',pages([3,4])).
contract_source_unit('doc_ocs_341_2024',15,'6.cap','CLÁUSULA SEXTA – PAGAMENTO O BNDES efetuará o pagamento referente ao objeto deste Contrato, em parcela única, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
contract_source_location('doc_ocs_341_2024',15,[4]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0015','CLÁUSULA SEXTA – PAGAMENTO','CLÁUSULA SEXTA – PAGAMENTO O BNDES efetuará o pagamento referente ao objeto deste Contrato, em parcela única, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
clause_of('c341_2024_body_0015','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0015','doc_ocs_341_2024',paragraphs([15])).
contract_provenance_page('c341_2024_body_0015','doc_ocs_341_2024',pages([4])).
contract_source_unit('doc_ocs_341_2024',16,'6.Parágrafo Primeiro','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
contract_source_location('doc_ocs_341_2024',16,[4]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0016','CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Primeiro','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
clause_of('c341_2024_body_0016','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0016','doc_ocs_341_2024',paragraphs([16])).
contract_provenance_page('c341_2024_body_0016','doc_ocs_341_2024',pages([4])).
contract_source_unit('doc_ocs_341_2024',17,'6.Parágrafo Segundo','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
contract_source_location('doc_ocs_341_2024',17,[4]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0017','CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Segundo','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
clause_of('c341_2024_body_0017','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0017','doc_ocs_341_2024',paragraphs([17])).
contract_provenance_page('c341_2024_body_0017','doc_ocs_341_2024',pages([4])).
contract_source_unit('doc_ocs_341_2024',18,'6.Parágrafo Terceiro','Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
contract_source_location('doc_ocs_341_2024',18,[4]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0018','CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Terceiro','Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
clause_of('c341_2024_body_0018','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0018','doc_ocs_341_2024',paragraphs([18])).
contract_provenance_page('c341_2024_body_0018','doc_ocs_341_2024',pages([4])).
contract_source_unit('doc_ocs_341_2024',19,'6.Parágrafo Quarto','Parágrafo Quarto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
contract_source_location('doc_ocs_341_2024',19,[4,5]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0019','CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Quarto','Parágrafo Quarto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
clause_of('c341_2024_body_0019','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0019','doc_ocs_341_2024',paragraphs([19])).
contract_provenance_page('c341_2024_body_0019','doc_ocs_341_2024',pages([4,5])).
contract_source_unit('doc_ocs_341_2024',20,'6.Parágrafo Quinto','Parágrafo Quinto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
contract_source_location('doc_ocs_341_2024',20,[5]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0020','CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Quinto','Parágrafo Quinto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
clause_of('c341_2024_body_0020','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0020','doc_ocs_341_2024',paragraphs([20])).
contract_provenance_page('c341_2024_body_0020','doc_ocs_341_2024',pages([5])).
contract_source_unit('doc_ocs_341_2024',21,'6.Parágrafo Quinto.I','I. número da Ordem de Compra/Serviço – OCS;').
contract_source_location('doc_ocs_341_2024',21,[5]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0021','CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Quinto – I','I. número da Ordem de Compra/Serviço – OCS;').
clause_of('c341_2024_body_0021','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0021','doc_ocs_341_2024',paragraphs([21])).
contract_provenance_page('c341_2024_body_0021','doc_ocs_341_2024',pages([5])).
contract_source_unit('doc_ocs_341_2024',22,'6.Parágrafo Quinto.II','II. número SAP do Contrato;').
contract_source_location('doc_ocs_341_2024',22,[5]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0022','CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Quinto – II','II. número SAP do Contrato;').
clause_of('c341_2024_body_0022','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0022','doc_ocs_341_2024',paragraphs([22])).
contract_provenance_page('c341_2024_body_0022','doc_ocs_341_2024',pages([5])).
contract_source_unit('doc_ocs_341_2024',23,'6.Parágrafo Quinto.III','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_341_2024',23,[5]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0023','CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Quinto – III','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
clause_of('c341_2024_body_0023','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0023','doc_ocs_341_2024',paragraphs([23])).
contract_provenance_page('c341_2024_body_0023','doc_ocs_341_2024',pages([5])).
contract_source_unit('doc_ocs_341_2024',24,'6.Parágrafo Quinto.IV','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_341_2024',24,[5]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0024','CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Quinto – IV','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
clause_of('c341_2024_body_0024','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0024','doc_ocs_341_2024',paragraphs([24])).
contract_provenance_page('c341_2024_body_0024','doc_ocs_341_2024',pages([5])).
contract_source_unit('doc_ocs_341_2024',25,'6.Parágrafo Quinto.V','V. descrição detalhada do objeto executado e dos respectivos valores;').
contract_source_location('doc_ocs_341_2024',25,[5]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0025','CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Quinto – V','V. descrição detalhada do objeto executado e dos respectivos valores;').
clause_of('c341_2024_body_0025','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0025','doc_ocs_341_2024',paragraphs([25])).
contract_provenance_page('c341_2024_body_0025','doc_ocs_341_2024',pages([5])).
contract_source_unit('doc_ocs_341_2024',26,'6.Parágrafo Quinto.VI','VI. período de referência da execução do objeto;').
contract_source_location('doc_ocs_341_2024',26,[5]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0026','CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Quinto – VI','VI. período de referência da execução do objeto;').
clause_of('c341_2024_body_0026','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0026','doc_ocs_341_2024',paragraphs([26])).
contract_provenance_page('c341_2024_body_0026','doc_ocs_341_2024',pages([5])).
contract_source_unit('doc_ocs_341_2024',27,'6.Parágrafo Quinto.VII','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
contract_source_location('doc_ocs_341_2024',27,[5]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0027','CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Quinto – VII','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
clause_of('c341_2024_body_0027','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0027','doc_ocs_341_2024',paragraphs([27])).
contract_provenance_page('c341_2024_body_0027','doc_ocs_341_2024',pages([5])).
contract_source_unit('doc_ocs_341_2024',28,'6.Parágrafo Quinto.VIII','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_341_2024',28,[5]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0028','CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Quinto – VIII','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
clause_of('c341_2024_body_0028','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0028','doc_ocs_341_2024',paragraphs([28])).
contract_provenance_page('c341_2024_body_0028','doc_ocs_341_2024',pages([5])).
contract_source_unit('doc_ocs_341_2024',29,'6.Parágrafo Quinto.IX','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
contract_source_location('doc_ocs_341_2024',29,[5]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0029','CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Quinto – IX','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
clause_of('c341_2024_body_0029','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0029','doc_ocs_341_2024',paragraphs([29])).
contract_provenance_page('c341_2024_body_0029','doc_ocs_341_2024',pages([5])).
contract_source_unit('doc_ocs_341_2024',30,'6.Parágrafo Quinto.X','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
contract_source_location('doc_ocs_341_2024',30,[5]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0030','CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Quinto – X','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
clause_of('c341_2024_body_0030','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0030','doc_ocs_341_2024',paragraphs([30])).
contract_provenance_page('c341_2024_body_0030','doc_ocs_341_2024',pages([5])).
contract_source_unit('doc_ocs_341_2024',31,'6.Parágrafo Quinto.XI','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
contract_source_location('doc_ocs_341_2024',31,[5]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0031','CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Quinto – XI','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
clause_of('c341_2024_body_0031','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0031','doc_ocs_341_2024',paragraphs([31])).
contract_provenance_page('c341_2024_body_0031','doc_ocs_341_2024',pages([5])).
contract_source_unit('doc_ocs_341_2024',32,'6.Parágrafo Quinto.XII','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
contract_source_location('doc_ocs_341_2024',32,[5]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0032','CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Quinto – XII','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
clause_of('c341_2024_body_0032','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0032','doc_ocs_341_2024',paragraphs([32])).
contract_provenance_page('c341_2024_body_0032','doc_ocs_341_2024',pages([5])).
contract_source_unit('doc_ocs_341_2024',33,'6.Parágrafo Quinto.XIII','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
contract_source_location('doc_ocs_341_2024',33,[5]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0033','CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Quinto – XIII','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
clause_of('c341_2024_body_0033','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0033','doc_ocs_341_2024',paragraphs([33])).
contract_provenance_page('c341_2024_body_0033','doc_ocs_341_2024',pages([5])).
contract_source_unit('doc_ocs_341_2024',34,'6.Parágrafo Quinto.XIV','XIV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
contract_source_location('doc_ocs_341_2024',34,[5]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0034','CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Quinto – XIV','XIV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
clause_of('c341_2024_body_0034','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0034','doc_ocs_341_2024',paragraphs([34])).
contract_provenance_page('c341_2024_body_0034','doc_ocs_341_2024',pages([5])).
contract_source_unit('doc_ocs_341_2024',35,'6.Parágrafo Sexto','Parágrafo Sexto Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
contract_source_location('doc_ocs_341_2024',35,[5]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0035','CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Sexto','Parágrafo Sexto Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
clause_of('c341_2024_body_0035','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0035','doc_ocs_341_2024',paragraphs([35])).
contract_provenance_page('c341_2024_body_0035','doc_ocs_341_2024',pages([5])).
contract_source_unit('doc_ocs_341_2024',36,'6.Parágrafo Sétimo','Parágrafo Sétimo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
contract_source_location('doc_ocs_341_2024',36,[6]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0036','CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Sétimo','Parágrafo Sétimo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
clause_of('c341_2024_body_0036','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0036','doc_ocs_341_2024',paragraphs([36])).
contract_provenance_page('c341_2024_body_0036','doc_ocs_341_2024',pages([6])).
contract_source_unit('doc_ocs_341_2024',37,'6.Parágrafo Oitavo','Parágrafo Oitavo O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
contract_source_location('doc_ocs_341_2024',37,[6]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0037','CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Oitavo','Parágrafo Oitavo O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
clause_of('c341_2024_body_0037','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0037','doc_ocs_341_2024',paragraphs([37])).
contract_provenance_page('c341_2024_body_0037','doc_ocs_341_2024',pages([6])).
contract_source_unit('doc_ocs_341_2024',38,'6.Parágrafo Nono','Parágrafo Nono Ao documento fiscal ou equivalente legal deverão ser anexados:').
contract_source_location('doc_ocs_341_2024',38,[6]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0038','CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Nono','Parágrafo Nono Ao documento fiscal ou equivalente legal deverão ser anexados:').
clause_of('c341_2024_body_0038','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0038','doc_ocs_341_2024',paragraphs([38])).
contract_provenance_page('c341_2024_body_0038','doc_ocs_341_2024',pages([6])).
contract_source_unit('doc_ocs_341_2024',39,'6.Parágrafo Nono.I','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
contract_source_location('doc_ocs_341_2024',39,[6]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0039','CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Nono – I','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
clause_of('c341_2024_body_0039','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0039','doc_ocs_341_2024',paragraphs([39])).
contract_provenance_page('c341_2024_body_0039','doc_ocs_341_2024',pages([6])).
contract_source_unit('doc_ocs_341_2024',40,'6.Parágrafo Nono.II','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
contract_source_location('doc_ocs_341_2024',40,[6]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0040','CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Nono – II','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
clause_of('c341_2024_body_0040','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0040','doc_ocs_341_2024',paragraphs([40])).
contract_provenance_page('c341_2024_body_0040','doc_ocs_341_2024',pages([6])).
contract_source_unit('doc_ocs_341_2024',41,'6.Parágrafo Nono.III','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
contract_source_location('doc_ocs_341_2024',41,[6]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0041','CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Nono – III','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
clause_of('c341_2024_body_0041','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0041','doc_ocs_341_2024',paragraphs([41])).
contract_provenance_page('c341_2024_body_0041','doc_ocs_341_2024',pages([6])).
contract_source_unit('doc_ocs_341_2024',42,'6.Parágrafo Nono.IV','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado;').
contract_source_location('doc_ocs_341_2024',42,[6]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0042','CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Nono – IV','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado;').
clause_of('c341_2024_body_0042','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0042','doc_ocs_341_2024',paragraphs([42])).
contract_provenance_page('c341_2024_body_0042','doc_ocs_341_2024',pages([6])).
contract_source_unit('doc_ocs_341_2024',43,'6.Parágrafo Décimo','Parágrafo Décimo Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
contract_source_location('doc_ocs_341_2024',43,[6]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0043','CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Décimo','Parágrafo Décimo Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
clause_of('c341_2024_body_0043','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0043','doc_ocs_341_2024',paragraphs([43])).
contract_provenance_page('c341_2024_body_0043','doc_ocs_341_2024',pages([6])).
contract_source_unit('doc_ocs_341_2024',44,'6.Parágrafo Décimo Primeiro','Parágrafo Décimo Primeiro Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
contract_source_location('doc_ocs_341_2024',44,[7]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0044','CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Décimo Primeiro','Parágrafo Décimo Primeiro Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
clause_of('c341_2024_body_0044','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0044','doc_ocs_341_2024',paragraphs([44])).
contract_provenance_page('c341_2024_body_0044','doc_ocs_341_2024',pages([7])).
contract_source_unit('doc_ocs_341_2024',45,'6.Parágrafo Décimo Segundo','Parágrafo Décimo Segundo Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
contract_source_location('doc_ocs_341_2024',45,[7]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0045','CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Décimo Segundo','Parágrafo Décimo Segundo Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
clause_of('c341_2024_body_0045','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0045','doc_ocs_341_2024',paragraphs([45])).
contract_provenance_page('c341_2024_body_0045','doc_ocs_341_2024',pages([7])).
contract_source_unit('doc_ocs_341_2024',46,'6.Parágrafo Décimo Terceiro','Parágrafo Décimo Terceiro No caso de inadimplemento total ou parcial do presente Contrato, o BNDES enviará e- mail ao CONTRATADO, solicitando, conforme o caso, a devolução total ou proporcional dos valores antecipados, que deverá ocorrer no prazo de até 10 (dez) dias corridos, contados da data da solicitação, sob pena de pagamento de multa de 1 % (um por cento) sobre os valores antecipados, por dia de atraso, até o limite de 30 % (trinta por cento).').
contract_source_location('doc_ocs_341_2024',46,[7]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0046','CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Décimo Terceiro','Parágrafo Décimo Terceiro No caso de inadimplemento total ou parcial do presente Contrato, o BNDES enviará e- mail ao CONTRATADO, solicitando, conforme o caso, a devolução total ou proporcional dos valores antecipados, que deverá ocorrer no prazo de até 10 (dez) dias corridos, contados da data da solicitação, sob pena de pagamento de multa de 1 % (um por cento) sobre os valores antecipados, por dia de atraso, até o limite de 30 % (trinta por cento).').
clause_of('c341_2024_body_0046','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0046','doc_ocs_341_2024',paragraphs([46])).
contract_provenance_page('c341_2024_body_0046','doc_ocs_341_2024',pages([7])).
contract_source_unit('doc_ocs_341_2024',47,'6.Parágrafo Décimo Quarto','Parágrafo Décimo Quarto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
contract_source_location('doc_ocs_341_2024',47,[7]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0047','CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Décimo Quarto','Parágrafo Décimo Quarto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
clause_of('c341_2024_body_0047','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0047','doc_ocs_341_2024',paragraphs([47])).
contract_provenance_page('c341_2024_body_0047','doc_ocs_341_2024',pages([7])).
contract_source_unit('doc_ocs_341_2024',48,'7.cap','CLÁUSULA SÉTIMA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
contract_source_location('doc_ocs_341_2024',48,[7]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0048','CLÁUSULA SÉTIMA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','CLÁUSULA SÉTIMA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
clause_of('c341_2024_body_0048','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0048','doc_ocs_341_2024',paragraphs([48])).
contract_provenance_page('c341_2024_body_0048','doc_ocs_341_2024',pages([7])).
contract_source_unit('doc_ocs_341_2024',49,'7.Parágrafo Primeiro','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 01/10/2024, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice Custo da Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, acumulado, sobre o preço referido na Cláusula de Preço deste Instrumento.').
contract_source_location('doc_ocs_341_2024',49,[7,8]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0049','CLÁUSULA SÉTIMA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Primeiro','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 01/10/2024, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice Custo da Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, acumulado, sobre o preço referido na Cláusula de Preço deste Instrumento.').
clause_of('c341_2024_body_0049','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0049','doc_ocs_341_2024',paragraphs([49])).
contract_provenance_page('c341_2024_body_0049','doc_ocs_341_2024',pages([7,8])).
contract_source_unit('doc_ocs_341_2024',50,'7.Parágrafo Segundo','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
contract_source_location('doc_ocs_341_2024',50,[8]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0050','CLÁUSULA SÉTIMA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Segundo','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
clause_of('c341_2024_body_0050','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0050','doc_ocs_341_2024',paragraphs([50])).
contract_provenance_page('c341_2024_body_0050','doc_ocs_341_2024',pages([8])).
contract_source_unit('doc_ocs_341_2024',51,'7.Parágrafo Segundo.I','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
contract_source_location('doc_ocs_341_2024',51,[8]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0051','CLÁUSULA SÉTIMA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Segundo – I','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
clause_of('c341_2024_body_0051','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0051','doc_ocs_341_2024',paragraphs([51])).
contract_provenance_page('c341_2024_body_0051','doc_ocs_341_2024',pages([8])).
contract_source_unit('doc_ocs_341_2024',52,'7.Parágrafo Segundo.II','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
contract_source_location('doc_ocs_341_2024',52,[8]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0052','CLÁUSULA SÉTIMA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Segundo – II','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
clause_of('c341_2024_body_0052','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0052','doc_ocs_341_2024',paragraphs([52])).
contract_provenance_page('c341_2024_body_0052','doc_ocs_341_2024',pages([8])).
contract_source_unit('doc_ocs_341_2024',53,'7.Parágrafo Segundo.III','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
contract_source_location('doc_ocs_341_2024',53,[8]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0053','CLÁUSULA SÉTIMA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Segundo – III','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
clause_of('c341_2024_body_0053','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0053','doc_ocs_341_2024',paragraphs([53])).
contract_provenance_page('c341_2024_body_0053','doc_ocs_341_2024',pages([8])).
contract_source_unit('doc_ocs_341_2024',54,'7.Parágrafo Terceiro','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
contract_source_location('doc_ocs_341_2024',54,[8]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0054','CLÁUSULA SÉTIMA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Terceiro','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
clause_of('c341_2024_body_0054','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0054','doc_ocs_341_2024',paragraphs([54])).
contract_provenance_page('c341_2024_body_0054','doc_ocs_341_2024',pages([8])).
contract_source_unit('doc_ocs_341_2024',55,'7.Parágrafo Quarto','Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
contract_source_location('doc_ocs_341_2024',55,[8]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0055','CLÁUSULA SÉTIMA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Quarto','Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
clause_of('c341_2024_body_0055','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0055','doc_ocs_341_2024',paragraphs([55])).
contract_provenance_page('c341_2024_body_0055','doc_ocs_341_2024',pages([8])).
contract_source_unit('doc_ocs_341_2024',56,'7.Parágrafo Quarto.I','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
contract_source_location('doc_ocs_341_2024',56,[8,9]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0056','CLÁUSULA SÉTIMA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Quarto – I','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
clause_of('c341_2024_body_0056','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0056','doc_ocs_341_2024',paragraphs([56])).
contract_provenance_page('c341_2024_body_0056','doc_ocs_341_2024',pages([8,9])).
contract_source_unit('doc_ocs_341_2024',57,'7.Parágrafo Quarto.II','II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
contract_source_location('doc_ocs_341_2024',57,[9]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0057','CLÁUSULA SÉTIMA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Quarto – II','II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
clause_of('c341_2024_body_0057','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0057','doc_ocs_341_2024',paragraphs([57])).
contract_provenance_page('c341_2024_body_0057','doc_ocs_341_2024',pages([9])).
contract_source_unit('doc_ocs_341_2024',58,'7.Parágrafo Quarto.III','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
contract_source_location('doc_ocs_341_2024',58,[9]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0058','CLÁUSULA SÉTIMA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Quarto – III','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
clause_of('c341_2024_body_0058','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0058','doc_ocs_341_2024',paragraphs([58])).
contract_provenance_page('c341_2024_body_0058','doc_ocs_341_2024',pages([9])).
contract_source_unit('doc_ocs_341_2024',59,'7.Parágrafo Quarto.IV','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
contract_source_location('doc_ocs_341_2024',59,[9]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0059','CLÁUSULA SÉTIMA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Quarto – IV','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
clause_of('c341_2024_body_0059','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0059','doc_ocs_341_2024',paragraphs([59])).
contract_provenance_page('c341_2024_body_0059','doc_ocs_341_2024',pages([9])).
contract_source_unit('doc_ocs_341_2024',60,'7.Parágrafo Quinto','Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico- financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este:').
contract_source_location('doc_ocs_341_2024',60,[9]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0060','CLÁUSULA SÉTIMA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Quinto','Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico- financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este:').
clause_of('c341_2024_body_0060','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0060','doc_ocs_341_2024',paragraphs([60])).
contract_provenance_page('c341_2024_body_0060','doc_ocs_341_2024',pages([9])).
contract_source_unit('doc_ocs_341_2024',61,'7.Parágrafo Quinto.I','I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou').
contract_source_location('doc_ocs_341_2024',61,[9]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0061','CLÁUSULA SÉTIMA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Quinto – I','I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou').
clause_of('c341_2024_body_0061','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0061','doc_ocs_341_2024',paragraphs([61])).
contract_provenance_page('c341_2024_body_0061','doc_ocs_341_2024',pages([9])).
contract_source_unit('doc_ocs_341_2024',62,'7.Parágrafo Quinto.II','II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior.').
contract_source_location('doc_ocs_341_2024',62,[9]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0062','CLÁUSULA SÉTIMA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Quinto – II','II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior.').
clause_of('c341_2024_body_0062','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0062','doc_ocs_341_2024',paragraphs([62])).
contract_provenance_page('c341_2024_body_0062','doc_ocs_341_2024',pages([9])).
contract_source_unit('doc_ocs_341_2024',63,'7.Parágrafo Sexto','Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo.').
contract_source_location('doc_ocs_341_2024',63,[9]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0063','CLÁUSULA SÉTIMA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Sexto','Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo.').
clause_of('c341_2024_body_0063','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0063','doc_ocs_341_2024',paragraphs([63])).
contract_provenance_page('c341_2024_body_0063','doc_ocs_341_2024',pages([9])).
contract_source_unit('doc_ocs_341_2024',64,'8.cap','CLÁUSULA OITAVA – MATRIZ DE RISCOS O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo IV deste Contrato.').
contract_source_location('doc_ocs_341_2024',64,[9,10]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0064','CLÁUSULA OITAVA – MATRIZ DE RISCOS','CLÁUSULA OITAVA – MATRIZ DE RISCOS O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo IV deste Contrato.').
clause_of('c341_2024_body_0064','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0064','doc_ocs_341_2024',paragraphs([64])).
contract_provenance_page('c341_2024_body_0064','doc_ocs_341_2024',pages([9,10])).
contract_source_unit('doc_ocs_341_2024',65,'8.Parágrafo Primeiro','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
contract_source_location('doc_ocs_341_2024',65,[10]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0065','CLÁUSULA OITAVA – MATRIZ DE RISCOS – Parágrafo Primeiro','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
clause_of('c341_2024_body_0065','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0065','doc_ocs_341_2024',paragraphs([65])).
contract_provenance_page('c341_2024_body_0065','doc_ocs_341_2024',pages([10])).
contract_source_unit('doc_ocs_341_2024',66,'8.Parágrafo Segundo','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
contract_source_location('doc_ocs_341_2024',66,[10]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0066','CLÁUSULA OITAVA – MATRIZ DE RISCOS – Parágrafo Segundo','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
clause_of('c341_2024_body_0066','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0066','doc_ocs_341_2024',paragraphs([66])).
contract_provenance_page('c341_2024_body_0066','doc_ocs_341_2024',pages([10])).
contract_source_unit('doc_ocs_341_2024',67,'9.cap','CLÁUSULA NONA – GARANTIA CONTRATUAL O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 9.197,00 (nove mil, cento e noventa e sete reais), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
contract_source_location('doc_ocs_341_2024',67,[10]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0067','CLÁUSULA NONA – GARANTIA CONTRATUAL','CLÁUSULA NONA – GARANTIA CONTRATUAL O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 9.197,00 (nove mil, cento e noventa e sete reais), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
clause_of('c341_2024_body_0067','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0067','doc_ocs_341_2024',paragraphs([67])).
contract_provenance_page('c341_2024_body_0067','doc_ocs_341_2024',pages([10])).
contract_source_unit('doc_ocs_341_2024',68,'9.cap.I','I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação;').
contract_source_location('doc_ocs_341_2024',68,[10]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0068','CLÁUSULA NONA – GARANTIA CONTRATUAL – cap – I','I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação;').
clause_of('c341_2024_body_0068','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0068','doc_ocs_341_2024',paragraphs([68])).
contract_provenance_page('c341_2024_body_0068','doc_ocs_341_2024',pages([10])).
contract_source_unit('doc_ocs_341_2024',69,'9.cap.II','II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP;').
contract_source_location('doc_ocs_341_2024',69,[10]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0069','CLÁUSULA NONA – GARANTIA CONTRATUAL – cap – II','II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP;').
clause_of('c341_2024_body_0069','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0069','doc_ocs_341_2024',paragraphs([69])).
contract_provenance_page('c341_2024_body_0069','doc_ocs_341_2024',pages([10])).
contract_source_unit('doc_ocs_341_2024',70,'9.cap.a)','a) O Instrumento de Apólice de Seguro deve prever expressamente:').
contract_source_location('doc_ocs_341_2024',70,[10]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0070','CLÁUSULA NONA – GARANTIA CONTRATUAL – cap – a)','a) O Instrumento de Apólice de Seguro deve prever expressamente:').
clause_of('c341_2024_body_0070','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0070','doc_ocs_341_2024',paragraphs([70])).
contract_provenance_page('c341_2024_body_0070','doc_ocs_341_2024',pages([10])).
contract_source_unit('doc_ocs_341_2024',71,'9.cap.a.1)','a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO;').
contract_source_location('doc_ocs_341_2024',71,[10]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0071','CLÁUSULA NONA – GARANTIA CONTRATUAL – cap – a.1)','a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO;').
clause_of('c341_2024_body_0071','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0071','doc_ocs_341_2024',paragraphs([71])).
contract_provenance_page('c341_2024_body_0071','doc_ocs_341_2024',pages([10])).
contract_source_unit('doc_ocs_341_2024',72,'9.cap.a.2)','a.2) vigência pelo prazo contratual;').
contract_source_location('doc_ocs_341_2024',72,[10]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0072','CLÁUSULA NONA – GARANTIA CONTRATUAL – cap – a.2)','a.2) vigência pelo prazo contratual;').
clause_of('c341_2024_body_0072','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0072','doc_ocs_341_2024',paragraphs([72])).
contract_provenance_page('c341_2024_body_0072','doc_ocs_341_2024',pages([10])).
contract_source_unit('doc_ocs_341_2024',73,'9.cap.a.3)','a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes.').
contract_source_location('doc_ocs_341_2024',73,[10]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0073','CLÁUSULA NONA – GARANTIA CONTRATUAL – cap – a.3)','a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes.').
clause_of('c341_2024_body_0073','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0073','doc_ocs_341_2024',paragraphs([73])).
contract_provenance_page('c341_2024_body_0073','doc_ocs_341_2024',pages([10])).
contract_source_unit('doc_ocs_341_2024',74,'9.cap.III','III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN.').
contract_source_location('doc_ocs_341_2024',74,[10]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0074','CLÁUSULA NONA – GARANTIA CONTRATUAL – cap – III','III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN.').
clause_of('c341_2024_body_0074','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0074','doc_ocs_341_2024',paragraphs([74])).
contract_provenance_page('c341_2024_body_0074','doc_ocs_341_2024',pages([10])).
contract_source_unit('doc_ocs_341_2024',75,'9.cap.a)','a) O Instrumento de Fiança deve prever expressamente:').
contract_source_location('doc_ocs_341_2024',75,[11]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0075','CLÁUSULA NONA – GARANTIA CONTRATUAL – cap – a)','a) O Instrumento de Fiança deve prever expressamente:').
clause_of('c341_2024_body_0075','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0075','doc_ocs_341_2024',paragraphs([75])).
contract_provenance_page('c341_2024_body_0075','doc_ocs_341_2024',pages([11])).
contract_source_unit('doc_ocs_341_2024',76,'9.cap.a.1)','a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil;').
contract_source_location('doc_ocs_341_2024',76,[11]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0076','CLÁUSULA NONA – GARANTIA CONTRATUAL – cap – a.1)','a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil;').
clause_of('c341_2024_body_0076','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0076','doc_ocs_341_2024',paragraphs([76])).
contract_provenance_page('c341_2024_body_0076','doc_ocs_341_2024',pages([11])).
contract_source_unit('doc_ocs_341_2024',77,'9.cap.a.2)','a.2) vigência pelo prazo contratual;').
contract_source_location('doc_ocs_341_2024',77,[11]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0077','CLÁUSULA NONA – GARANTIA CONTRATUAL – cap – a.2)','a.2) vigência pelo prazo contratual;').
clause_of('c341_2024_body_0077','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0077','doc_ocs_341_2024',paragraphs([77])).
contract_provenance_page('c341_2024_body_0077','doc_ocs_341_2024',pages([11])).
contract_source_unit('doc_ocs_341_2024',78,'9.cap.a.3)','a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
contract_source_location('doc_ocs_341_2024',78,[11]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0078','CLÁUSULA NONA – GARANTIA CONTRATUAL – cap – a.3)','a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
clause_of('c341_2024_body_0078','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0078','doc_ocs_341_2024',paragraphs([78])).
contract_provenance_page('c341_2024_body_0078','doc_ocs_341_2024',pages([11])).
contract_source_unit('doc_ocs_341_2024',79,'9.Parágrafo Primeiro','Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
contract_source_location('doc_ocs_341_2024',79,[11]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0079','CLÁUSULA NONA – GARANTIA CONTRATUAL – Parágrafo Primeiro','Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
clause_of('c341_2024_body_0079','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0079','doc_ocs_341_2024',paragraphs([79])).
contract_provenance_page('c341_2024_body_0079','doc_ocs_341_2024',pages([11])).
contract_source_unit('doc_ocs_341_2024',80,'9.Parágrafo Segundo','Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_341_2024',80,[11]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0080','CLÁUSULA NONA – GARANTIA CONTRATUAL – Parágrafo Segundo','Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c341_2024_body_0080','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0080','doc_ocs_341_2024',paragraphs([80])).
contract_provenance_page('c341_2024_body_0080','doc_ocs_341_2024',pages([11])).
contract_source_unit('doc_ocs_341_2024',81,'9.Parágrafo Terceiro','Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES.').
contract_source_location('doc_ocs_341_2024',81,[11]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0081','CLÁUSULA NONA – GARANTIA CONTRATUAL – Parágrafo Terceiro','Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES.').
clause_of('c341_2024_body_0081','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0081','doc_ocs_341_2024',paragraphs([81])).
contract_provenance_page('c341_2024_body_0081','doc_ocs_341_2024',pages([11])).
contract_source_unit('doc_ocs_341_2024',82,'9.Parágrafo Quarto','Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.').
contract_source_location('doc_ocs_341_2024',82,[11]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0082','CLÁUSULA NONA – GARANTIA CONTRATUAL – Parágrafo Quarto','Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.').
clause_of('c341_2024_body_0082','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0082','doc_ocs_341_2024',paragraphs([82])).
contract_provenance_page('c341_2024_body_0082','doc_ocs_341_2024',pages([11])).
contract_source_unit('doc_ocs_341_2024',83,'9.Parágrafo Quinto','Parágrafo Quinto A garantia contratual deverá cobrir:').
contract_source_location('doc_ocs_341_2024',83,[12]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0083','CLÁUSULA NONA – GARANTIA CONTRATUAL – Parágrafo Quinto','Parágrafo Quinto A garantia contratual deverá cobrir:').
clause_of('c341_2024_body_0083','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0083','doc_ocs_341_2024',paragraphs([83])).
contract_provenance_page('c341_2024_body_0083','doc_ocs_341_2024',pages([12])).
contract_source_unit('doc_ocs_341_2024',84,'9.Parágrafo Quinto.I','I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento;').
contract_source_location('doc_ocs_341_2024',84,[12]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0084','CLÁUSULA NONA – GARANTIA CONTRATUAL – Parágrafo Quinto – I','I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento;').
clause_of('c341_2024_body_0084','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0084','doc_ocs_341_2024',paragraphs([84])).
contract_provenance_page('c341_2024_body_0084','doc_ocs_341_2024',pages([12])).
contract_source_unit('doc_ocs_341_2024',85,'9.Parágrafo Quinto.II','II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral;').
contract_source_location('doc_ocs_341_2024',85,[12]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0085','CLÁUSULA NONA – GARANTIA CONTRATUAL – Parágrafo Quinto – II','II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral;').
clause_of('c341_2024_body_0085','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0085','doc_ocs_341_2024',paragraphs([85])).
contract_provenance_page('c341_2024_body_0085','doc_ocs_341_2024',pages([12])).
contract_source_unit('doc_ocs_341_2024',86,'9.Parágrafo Quinto.III','III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes;').
contract_source_location('doc_ocs_341_2024',86,[12]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0086','CLÁUSULA NONA – GARANTIA CONTRATUAL – Parágrafo Quinto – III','III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes;').
clause_of('c341_2024_body_0086','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0086','doc_ocs_341_2024',paragraphs([86])).
contract_provenance_page('c341_2024_body_0086','doc_ocs_341_2024',pages([12])).
contract_source_unit('doc_ocs_341_2024',87,'9.Parágrafo Quinto.IV','IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato;').
contract_source_location('doc_ocs_341_2024',87,[12]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0087','CLÁUSULA NONA – GARANTIA CONTRATUAL – Parágrafo Quinto – IV','IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato;').
clause_of('c341_2024_body_0087','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0087','doc_ocs_341_2024',paragraphs([87])).
contract_provenance_page('c341_2024_body_0087','doc_ocs_341_2024',pages([12])).
contract_source_unit('doc_ocs_341_2024',88,'9.Parágrafo Quinto.V','V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO;').
contract_source_location('doc_ocs_341_2024',88,[12]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0088','CLÁUSULA NONA – GARANTIA CONTRATUAL – Parágrafo Quinto – V','V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO;').
clause_of('c341_2024_body_0088','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0088','doc_ocs_341_2024',paragraphs([88])).
contract_provenance_page('c341_2024_body_0088','doc_ocs_341_2024',pages([12])).
contract_source_unit('doc_ocs_341_2024',89,'9.Parágrafo Quinto.VI','VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva.').
contract_source_location('doc_ocs_341_2024',89,[12]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0089','CLÁUSULA NONA – GARANTIA CONTRATUAL – Parágrafo Quinto – VI','VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva.').
clause_of('c341_2024_body_0089','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0089','doc_ocs_341_2024',paragraphs([89])).
contract_provenance_page('c341_2024_body_0089','doc_ocs_341_2024',pages([12])).
contract_source_unit('doc_ocs_341_2024',90,'9.Parágrafo Sexto','Parágrafo Sexto Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual.').
contract_source_location('doc_ocs_341_2024',90,[12]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0090','CLÁUSULA NONA – GARANTIA CONTRATUAL – Parágrafo Sexto','Parágrafo Sexto Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual.').
clause_of('c341_2024_body_0090','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0090','doc_ocs_341_2024',paragraphs([90])).
contract_provenance_page('c341_2024_body_0090','doc_ocs_341_2024',pages([12])).
contract_source_unit('doc_ocs_341_2024',91,'9.Parágrafo Sétimo','Parágrafo Sétimo Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber.').
contract_source_location('doc_ocs_341_2024',91,[12]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0091','CLÁUSULA NONA – GARANTIA CONTRATUAL – Parágrafo Sétimo','Parágrafo Sétimo Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber.').
clause_of('c341_2024_body_0091','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0091','doc_ocs_341_2024',paragraphs([91])).
contract_provenance_page('c341_2024_body_0091','doc_ocs_341_2024',pages([12])).
contract_source_unit('doc_ocs_341_2024',92,'10.cap','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
contract_source_location('doc_ocs_341_2024',92,[12]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0092','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
clause_of('c341_2024_body_0092','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0092','doc_ocs_341_2024',paragraphs([92])).
contract_provenance_page('c341_2024_body_0092','doc_ocs_341_2024',pages([12])).
contract_source_unit('doc_ocs_341_2024',93,'10.cap.I','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
contract_source_location('doc_ocs_341_2024',93,[12]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0093','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO – cap – I','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of('c341_2024_body_0093','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0093','doc_ocs_341_2024',paragraphs([93])).
contract_provenance_page('c341_2024_body_0093','doc_ocs_341_2024',pages([12])).
contract_clause('contrato_ocs_341_2024','c341_2024_norm_0003','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO – cap – I','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of('c341_2024_norm_0003','contrato_ocs_341_2024').
contract_provenance('c341_2024_norm_0003','doc_ocs_341_2024',paragraphs([93])).
contract_provenance_page('c341_2024_norm_0003','doc_ocs_341_2024',pages([12])).
document_unit_parent('c341_2024_norm_0003','c341_2024_body_0093').
action_type('maintain_qualification_requirements').
action_label('maintain_qualification_requirements','maintain qualification requirements').
contract_legal_relation('c341_2024_norm_0003','duty_to_act','c341_2024_provider','maintain_qualification_requirements','none','general').
contract_action_target('c341_2024_norm_0003','maintain_qualification_requirements','contract_qualification').
instance_of('c341_2024_lm_0003','duty_to_act').
instance_of('c341_2024_lm_0003','hsp_burden_or_lack').
legal_moment_source('c341_2024_lm_0003','c341_2024_norm_0003').
legal_moment_bearer('c341_2024_lm_0003','c341_2024_provider').
legal_moment_action('c341_2024_lm_0003','maintain_qualification_requirements').
legal_moment_condition('c341_2024_lm_0003','none').
legal_moment_part_of_agreement('c341_2024_lm_0003','contrato_ocs_341_2024').
legal_relation_instance('c341_2024_norm_0003','duty_to_act','c341_2024_provider','maintain_qualification_requirements').
contract_source_unit('doc_ocs_341_2024',94,'10.cap.II','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
contract_source_location('doc_ocs_341_2024',94,[13]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0094','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO – cap – II','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
clause_of('c341_2024_body_0094','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0094','doc_ocs_341_2024',paragraphs([94])).
contract_provenance_page('c341_2024_body_0094','doc_ocs_341_2024',pages([13])).
contract_source_unit('doc_ocs_341_2024',95,'10.cap.III','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução;').
contract_source_location('doc_ocs_341_2024',95,[13]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0095','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO – cap – III','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução;').
clause_of('c341_2024_body_0095','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0095','doc_ocs_341_2024',paragraphs([95])).
contract_provenance_page('c341_2024_body_0095','doc_ocs_341_2024',pages([13])).
contract_clause('contrato_ocs_341_2024','c341_2024_norm_0004','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO – cap – III','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução;').
clause_of('c341_2024_norm_0004','contrato_ocs_341_2024').
contract_provenance('c341_2024_norm_0004','doc_ocs_341_2024',paragraphs([95])).
contract_provenance_page('c341_2024_norm_0004','doc_ocs_341_2024',pages([13])).
document_unit_parent('c341_2024_norm_0004','c341_2024_body_0095').
action_type('remedy_defective_contract_object').
action_label('remedy_defective_contract_object','remedy defective contract object').
contract_legal_relation('c341_2024_norm_0004','duty_to_act','c341_2024_provider','remedy_defective_contract_object','if_defect_found','general').
contract_action_target('c341_2024_norm_0004','remedy_defective_contract_object','contracted_scope').
instance_of('c341_2024_lm_0004','duty_to_act').
instance_of('c341_2024_lm_0004','hsp_burden_or_lack').
legal_moment_source('c341_2024_lm_0004','c341_2024_norm_0004').
legal_moment_bearer('c341_2024_lm_0004','c341_2024_provider').
legal_moment_action('c341_2024_lm_0004','remedy_defective_contract_object').
legal_moment_condition('c341_2024_lm_0004','if_defect_found').
legal_moment_part_of_agreement('c341_2024_lm_0004','contrato_ocs_341_2024').
contract_source_unit('doc_ocs_341_2024',96,'10.cap.IV','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
contract_source_location('doc_ocs_341_2024',96,[13]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0096','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO – cap – IV','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
clause_of('c341_2024_body_0096','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0096','doc_ocs_341_2024',paragraphs([96])).
contract_provenance_page('c341_2024_body_0096','doc_ocs_341_2024',pages([13])).
contract_clause('contrato_ocs_341_2024','c341_2024_norm_0005','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO – cap – IV','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
clause_of('c341_2024_norm_0005','contrato_ocs_341_2024').
contract_provenance('c341_2024_norm_0005','doc_ocs_341_2024',paragraphs([96])).
contract_provenance_page('c341_2024_norm_0005','doc_ocs_341_2024',pages([13])).
document_unit_parent('c341_2024_norm_0005','c341_2024_body_0096').
action_type('repair_damage_to_customer_or_third_parties').
action_label('repair_damage_to_customer_or_third_parties','repair damage to customer or third parties').
contract_legal_relation('c341_2024_norm_0005','duty_to_act','c341_2024_provider','repair_damage_to_customer_or_third_parties','if_damage_caused','general').
contract_action_target('c341_2024_norm_0005','repair_damage_to_customer_or_third_parties','customer_or_third_party_assets').
instance_of('c341_2024_lm_0005','duty_to_act').
instance_of('c341_2024_lm_0005','hsp_burden_or_lack').
legal_moment_source('c341_2024_lm_0005','c341_2024_norm_0005').
legal_moment_bearer('c341_2024_lm_0005','c341_2024_provider').
legal_moment_action('c341_2024_lm_0005','repair_damage_to_customer_or_third_parties').
legal_moment_condition('c341_2024_lm_0005','if_damage_caused').
legal_moment_part_of_agreement('c341_2024_lm_0005','contrato_ocs_341_2024').
contract_source_unit('doc_ocs_341_2024',97,'10.cap.V','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
contract_source_location('doc_ocs_341_2024',97,[13]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0097','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO – cap – V','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
clause_of('c341_2024_body_0097','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0097','doc_ocs_341_2024',paragraphs([97])).
contract_provenance_page('c341_2024_body_0097','doc_ocs_341_2024',pages([13])).
contract_clause('contrato_ocs_341_2024','c341_2024_norm_0006','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO – cap – V','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
clause_of('c341_2024_norm_0006','contrato_ocs_341_2024').
contract_provenance('c341_2024_norm_0006','doc_ocs_341_2024',paragraphs([97])).
contract_provenance_page('c341_2024_norm_0006','doc_ocs_341_2024',pages([13])).
document_unit_parent('c341_2024_norm_0006','c341_2024_body_0097').
action_type('pay_applicable_taxes_and_charges').
action_label('pay_applicable_taxes_and_charges','pay applicable taxes and charges').
contract_legal_relation('c341_2024_norm_0006','duty_to_act','c341_2024_provider','pay_applicable_taxes_and_charges','none','general').
contract_action_target('c341_2024_norm_0006','pay_applicable_taxes_and_charges','contracted_scope').
instance_of('c341_2024_lm_0006','duty_to_act').
instance_of('c341_2024_lm_0006','hsp_burden_or_lack').
legal_moment_source('c341_2024_lm_0006','c341_2024_norm_0006').
legal_moment_bearer('c341_2024_lm_0006','c341_2024_provider').
legal_moment_action('c341_2024_lm_0006','pay_applicable_taxes_and_charges').
legal_moment_condition('c341_2024_lm_0006','none').
legal_moment_part_of_agreement('c341_2024_lm_0006','contrato_ocs_341_2024').
legal_relation_instance('c341_2024_norm_0006','duty_to_act','c341_2024_provider','pay_applicable_taxes_and_charges').
contract_source_unit('doc_ocs_341_2024',98,'10.cap.VI','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
contract_source_location('doc_ocs_341_2024',98,[13]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0098','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO – cap – VI','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
clause_of('c341_2024_body_0098','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0098','doc_ocs_341_2024',paragraphs([98])).
contract_provenance_page('c341_2024_body_0098','doc_ocs_341_2024',pages([13])).
contract_source_unit('doc_ocs_341_2024',99,'10.cap.VII','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante:').
contract_source_location('doc_ocs_341_2024',99,[13]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0099','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO – cap – VII','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante:').
clause_of('c341_2024_body_0099','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0099','doc_ocs_341_2024',paragraphs([99])).
contract_provenance_page('c341_2024_body_0099','doc_ocs_341_2024',pages([13])).
contract_source_unit('doc_ocs_341_2024',100,'10.cap.a)','a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou').
contract_source_location('doc_ocs_341_2024',100,[13]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0100','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO – cap – a)','a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou').
clause_of('c341_2024_body_0100','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0100','doc_ocs_341_2024',paragraphs([100])).
contract_provenance_page('c341_2024_body_0100','doc_ocs_341_2024',pages([13])).
contract_source_unit('doc_ocs_341_2024',101,'10.cap.b)','b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
contract_source_location('doc_ocs_341_2024',101,[13]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0101','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO – cap – b)','b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
clause_of('c341_2024_body_0101','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0101','doc_ocs_341_2024',paragraphs([101])).
contract_provenance_page('c341_2024_body_0101','doc_ocs_341_2024',pages([13])).
contract_source_unit('doc_ocs_341_2024',102,'10.cap.VIII','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
contract_source_location('doc_ocs_341_2024',102,[13]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0102','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO – cap – VIII','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
clause_of('c341_2024_body_0102','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0102','doc_ocs_341_2024',paragraphs([102])).
contract_provenance_page('c341_2024_body_0102','doc_ocs_341_2024',pages([13])).
contract_clause('contrato_ocs_341_2024','c341_2024_norm_0007','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO – cap – VIII','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
clause_of('c341_2024_norm_0007','contrato_ocs_341_2024').
contract_provenance('c341_2024_norm_0007','doc_ocs_341_2024',paragraphs([102])).
contract_provenance_page('c341_2024_norm_0007','doc_ocs_341_2024',pages([13])).
document_unit_parent('c341_2024_norm_0007','c341_2024_body_0102').
action_type('allow_customer_inspection').
action_label('allow_customer_inspection','allow customer inspection').
contract_legal_relation('c341_2024_norm_0007','duty_to_act','c341_2024_provider','allow_customer_inspection','none','general').
contract_action_target('c341_2024_norm_0007','allow_customer_inspection','contract_execution').
instance_of('c341_2024_lm_0007','duty_to_act').
instance_of('c341_2024_lm_0007','hsp_burden_or_lack').
legal_moment_source('c341_2024_lm_0007','c341_2024_norm_0007').
legal_moment_bearer('c341_2024_lm_0007','c341_2024_provider').
legal_moment_action('c341_2024_lm_0007','allow_customer_inspection').
legal_moment_condition('c341_2024_lm_0007','none').
legal_moment_part_of_agreement('c341_2024_lm_0007','contrato_ocs_341_2024').
legal_relation_instance('c341_2024_norm_0007','duty_to_act','c341_2024_provider','allow_customer_inspection').
contract_clause('contrato_ocs_341_2024','c341_2024_norm_0008','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO – cap – VIII','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
clause_of('c341_2024_norm_0008','contrato_ocs_341_2024').
contract_provenance('c341_2024_norm_0008','doc_ocs_341_2024',paragraphs([102])).
contract_provenance_page('c341_2024_norm_0008','doc_ocs_341_2024',pages([13])).
document_unit_parent('c341_2024_norm_0008','c341_2024_body_0102').
action_type('audit_contract_execution').
action_label('audit_contract_execution','audit contract execution').
contract_legal_relation('c341_2024_norm_0008','right_to_action','c341_2024_customer','audit_contract_execution','none','general').
contract_action_target('c341_2024_norm_0008','audit_contract_execution','contract_execution').
instance_of('c341_2024_lm_0008','right_to_action').
instance_of('c341_2024_lm_0008','sc_entitlement').
legal_moment_source('c341_2024_lm_0008','c341_2024_norm_0008').
legal_moment_bearer('c341_2024_lm_0008','c341_2024_customer').
legal_moment_action('c341_2024_lm_0008','audit_contract_execution').
legal_moment_condition('c341_2024_lm_0008','none').
legal_moment_part_of_agreement('c341_2024_lm_0008','contrato_ocs_341_2024').
legal_relation_instance('c341_2024_norm_0008','right_to_action','c341_2024_customer','audit_contract_execution').
contract_source_unit('doc_ocs_341_2024',103,'10.cap.IX','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
contract_source_location('doc_ocs_341_2024',103,[13]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0103','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO – cap – IX','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
clause_of('c341_2024_body_0103','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0103','doc_ocs_341_2024',paragraphs([103])).
contract_provenance_page('c341_2024_body_0103','doc_ocs_341_2024',pages([13])).
contract_source_unit('doc_ocs_341_2024',104,'10.cap.X','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
contract_source_location('doc_ocs_341_2024',104,[13]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0104','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO – cap – X','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
clause_of('c341_2024_body_0104','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0104','doc_ocs_341_2024',paragraphs([104])).
contract_provenance_page('c341_2024_body_0104','doc_ocs_341_2024',pages([13])).
contract_clause('contrato_ocs_341_2024','c341_2024_norm_0009','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO – cap – X','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
clause_of('c341_2024_norm_0009','contrato_ocs_341_2024').
contract_provenance('c341_2024_norm_0009','doc_ocs_341_2024',paragraphs([104])).
contract_provenance_page('c341_2024_norm_0009','doc_ocs_341_2024',pages([13])).
document_unit_parent('c341_2024_norm_0009','c341_2024_body_0104').
action_type('appoint_contract_representative').
action_label('appoint_contract_representative','appoint contract representative').
contract_legal_relation('c341_2024_norm_0009','duty_to_act','c341_2024_provider','appoint_contract_representative','none','general').
contract_action_target('c341_2024_norm_0009','appoint_contract_representative','contract_management').
instance_of('c341_2024_lm_0009','duty_to_act').
instance_of('c341_2024_lm_0009','hsp_burden_or_lack').
legal_moment_source('c341_2024_lm_0009','c341_2024_norm_0009').
legal_moment_bearer('c341_2024_lm_0009','c341_2024_provider').
legal_moment_action('c341_2024_lm_0009','appoint_contract_representative').
legal_moment_condition('c341_2024_lm_0009','none').
legal_moment_part_of_agreement('c341_2024_lm_0009','contrato_ocs_341_2024').
legal_relation_instance('c341_2024_norm_0009','duty_to_act','c341_2024_provider','appoint_contract_representative').
contract_source_unit('doc_ocs_341_2024',105,'10.cap.XI','XI. fornecer informações para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climático, relacionados ao objeto do contrato;').
contract_source_location('doc_ocs_341_2024',105,[13]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0105','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO – cap – XI','XI. fornecer informações para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climático, relacionados ao objeto do contrato;').
clause_of('c341_2024_body_0105','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0105','doc_ocs_341_2024',paragraphs([105])).
contract_provenance_page('c341_2024_body_0105','doc_ocs_341_2024',pages([13])).
contract_source_unit('doc_ocs_341_2024',106,'10.cap.XII','XII. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada;').
contract_source_location('doc_ocs_341_2024',106,[13]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0106','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO – cap – XII','XII. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada;').
clause_of('c341_2024_body_0106','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0106','doc_ocs_341_2024',paragraphs([106])).
contract_provenance_page('c341_2024_body_0106','doc_ocs_341_2024',pages([13])).
contract_source_unit('doc_ocs_341_2024',107,'10.cap.a)','a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal.').
contract_source_location('doc_ocs_341_2024',107,[13]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0107','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO – cap – a)','a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal.').
clause_of('c341_2024_body_0107','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0107','doc_ocs_341_2024',paragraphs([107])).
contract_provenance_page('c341_2024_body_0107','doc_ocs_341_2024',pages([13])).
contract_source_unit('doc_ocs_341_2024',108,'10.cap.XIII','XIII. garantir que o objeto do Contrato não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo o CONTRATADO ser instado a intervir no processo;').
contract_source_location('doc_ocs_341_2024',108,[14]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0108','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO – cap – XIII','XIII. garantir que o objeto do Contrato não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo o CONTRATADO ser instado a intervir no processo;').
clause_of('c341_2024_body_0108','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0108','doc_ocs_341_2024',paragraphs([108])).
contract_provenance_page('c341_2024_body_0108','doc_ocs_341_2024',pages([14])).
contract_source_unit('doc_ocs_341_2024',109,'10.cap.XIV','XIV. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES;').
contract_source_location('doc_ocs_341_2024',109,[14]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0109','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO – cap – XIV','XIV. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES;').
clause_of('c341_2024_body_0109','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0109','doc_ocs_341_2024',paragraphs([109])).
contract_provenance_page('c341_2024_body_0109','doc_ocs_341_2024',pages([14])).
contract_clause('contrato_ocs_341_2024','c341_2024_norm_0010','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO – cap – XIV','XIV. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES;').
clause_of('c341_2024_norm_0010','contrato_ocs_341_2024').
contract_provenance('c341_2024_norm_0010','doc_ocs_341_2024',paragraphs([109])).
contract_provenance_page('c341_2024_norm_0010','doc_ocs_341_2024',pages([14])).
document_unit_parent('c341_2024_norm_0010','c341_2024_body_0109').
action_type('ensure_staff_compliance_with_facility_security_rules').
action_label('ensure_staff_compliance_with_facility_security_rules','ensure staff compliance with facility security rules').
contract_legal_relation('c341_2024_norm_0010','duty_to_act','c341_2024_provider','ensure_staff_compliance_with_facility_security_rules','none','general').
contract_action_target('c341_2024_norm_0010','ensure_staff_compliance_with_facility_security_rules','bndes_facilities').
instance_of('c341_2024_lm_0010','duty_to_act').
instance_of('c341_2024_lm_0010','hsp_burden_or_lack').
legal_moment_source('c341_2024_lm_0010','c341_2024_norm_0010').
legal_moment_bearer('c341_2024_lm_0010','c341_2024_provider').
legal_moment_action('c341_2024_lm_0010','ensure_staff_compliance_with_facility_security_rules').
legal_moment_condition('c341_2024_lm_0010','none').
legal_moment_part_of_agreement('c341_2024_lm_0010','contrato_ocs_341_2024').
legal_relation_instance('c341_2024_norm_0010','duty_to_act','c341_2024_provider','ensure_staff_compliance_with_facility_security_rules').
contract_source_unit('doc_ocs_341_2024',110,'10.cap.XV','XV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato.').
contract_source_location('doc_ocs_341_2024',110,[14]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0110','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO – cap – XV','XV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato.').
clause_of('c341_2024_body_0110','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0110','doc_ocs_341_2024',paragraphs([110])).
contract_provenance_page('c341_2024_body_0110','doc_ocs_341_2024',pages([14])).
contract_clause('contrato_ocs_341_2024','c341_2024_norm_0011','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO – cap – XV','XV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato.').
clause_of('c341_2024_norm_0011','contrato_ocs_341_2024').
contract_provenance('c341_2024_norm_0011','doc_ocs_341_2024',paragraphs([110])).
contract_provenance_page('c341_2024_norm_0011','doc_ocs_341_2024',pages([14])).
document_unit_parent('c341_2024_norm_0011','c341_2024_body_0110').
action_type('return_customer_resources').
action_label('return_customer_resources','return customer resources').
contract_legal_relation('c341_2024_norm_0011','duty_to_act','c341_2024_provider','return_customer_resources','at_contract_end_if_provided','general').
contract_action_target('c341_2024_norm_0011','return_customer_resources','customer_resources').
instance_of('c341_2024_lm_0011','duty_to_act').
instance_of('c341_2024_lm_0011','hsp_burden_or_lack').
legal_moment_source('c341_2024_lm_0011','c341_2024_norm_0011').
legal_moment_bearer('c341_2024_lm_0011','c341_2024_provider').
legal_moment_action('c341_2024_lm_0011','return_customer_resources').
legal_moment_condition('c341_2024_lm_0011','at_contract_end_if_provided').
legal_moment_part_of_agreement('c341_2024_lm_0011','contrato_ocs_341_2024').
contract_clause('contrato_ocs_341_2024','c341_2024_norm_0012','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO – cap – XV','XV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato.').
clause_of('c341_2024_norm_0012','contrato_ocs_341_2024').
contract_provenance('c341_2024_norm_0012','doc_ocs_341_2024',paragraphs([110])).
contract_provenance_page('c341_2024_norm_0012','doc_ocs_341_2024',pages([14])).
document_unit_parent('c341_2024_norm_0012','c341_2024_body_0110').
action_type('revoke_professional_access_profiles').
action_label('revoke_professional_access_profiles','revoke professional access profiles').
contract_legal_relation('c341_2024_norm_0012','duty_to_act','c341_2024_provider','revoke_professional_access_profiles','at_contract_end_if_existing','general').
contract_action_target('c341_2024_norm_0012','revoke_professional_access_profiles','provider_staff_access_profiles').
instance_of('c341_2024_lm_0012','duty_to_act').
instance_of('c341_2024_lm_0012','hsp_burden_or_lack').
legal_moment_source('c341_2024_lm_0012','c341_2024_norm_0012').
legal_moment_bearer('c341_2024_lm_0012','c341_2024_provider').
legal_moment_action('c341_2024_lm_0012','revoke_professional_access_profiles').
legal_moment_condition('c341_2024_lm_0012','at_contract_end_if_existing').
legal_moment_part_of_agreement('c341_2024_lm_0012','contrato_ocs_341_2024').
contract_clause('contrato_ocs_341_2024','c341_2024_norm_0013','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO – cap – XV','XV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato.').
clause_of('c341_2024_norm_0013','contrato_ocs_341_2024').
contract_provenance('c341_2024_norm_0013','doc_ocs_341_2024',paragraphs([110])).
contract_provenance_page('c341_2024_norm_0013','doc_ocs_341_2024',pages([14])).
document_unit_parent('c341_2024_norm_0013','c341_2024_body_0110').
action_type('delete_professional_mailboxes').
action_label('delete_professional_mailboxes','delete professional mailboxes').
contract_legal_relation('c341_2024_norm_0013','duty_to_act','c341_2024_provider','delete_professional_mailboxes','at_contract_end_if_existing','general').
contract_action_target('c341_2024_norm_0013','delete_professional_mailboxes','provider_staff_mailboxes').
instance_of('c341_2024_lm_0013','duty_to_act').
instance_of('c341_2024_lm_0013','hsp_burden_or_lack').
legal_moment_source('c341_2024_lm_0013','c341_2024_norm_0013').
legal_moment_bearer('c341_2024_lm_0013','c341_2024_provider').
legal_moment_action('c341_2024_lm_0013','delete_professional_mailboxes').
legal_moment_condition('c341_2024_lm_0013','at_contract_end_if_existing').
legal_moment_part_of_agreement('c341_2024_lm_0013','contrato_ocs_341_2024').
contract_source_unit('doc_ocs_341_2024',111,'11.cap','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
contract_source_location('doc_ocs_341_2024',111,[14]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0111','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
clause_of('c341_2024_body_0111','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0111','doc_ocs_341_2024',paragraphs([111])).
contract_provenance_page('c341_2024_body_0111','doc_ocs_341_2024',pages([14])).
contract_source_unit('doc_ocs_341_2024',112,'11.Parágrafo Primeiro','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
contract_source_location('doc_ocs_341_2024',112,[14]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0112','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
clause_of('c341_2024_body_0112','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0112','doc_ocs_341_2024',paragraphs([112])).
contract_provenance_page('c341_2024_body_0112','doc_ocs_341_2024',pages([14])).
contract_source_unit('doc_ocs_341_2024',113,'11.Parágrafo Primeiro.I','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
contract_source_location('doc_ocs_341_2024',113,[14]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0113','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro – I','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
clause_of('c341_2024_body_0113','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0113','doc_ocs_341_2024',paragraphs([113])).
contract_provenance_page('c341_2024_body_0113','doc_ocs_341_2024',pages([14])).
contract_source_unit('doc_ocs_341_2024',114,'11.Parágrafo Primeiro.II','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
contract_source_location('doc_ocs_341_2024',114,[14]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0114','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro – II','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
clause_of('c341_2024_body_0114','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0114','doc_ocs_341_2024',paragraphs([114])).
contract_provenance_page('c341_2024_body_0114','doc_ocs_341_2024',pages([14])).
contract_source_unit('doc_ocs_341_2024',115,'11.Parágrafo Primeiro.III','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
contract_source_location('doc_ocs_341_2024',115,[14]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0115','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro – III','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
clause_of('c341_2024_body_0115','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0115','doc_ocs_341_2024',paragraphs([115])).
contract_provenance_page('c341_2024_body_0115','doc_ocs_341_2024',pages([14])).
contract_source_unit('doc_ocs_341_2024',116,'11.Parágrafo Primeiro.IV','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes;').
contract_source_location('doc_ocs_341_2024',116,[14,15]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0116','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro – IV','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes;').
clause_of('c341_2024_body_0116','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0116','doc_ocs_341_2024',paragraphs([116])).
contract_provenance_page('c341_2024_body_0116','doc_ocs_341_2024',pages([14,15])).
contract_source_unit('doc_ocs_341_2024',117,'11.Parágrafo Primeiro.V','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição;').
contract_source_location('doc_ocs_341_2024',117,[15]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0117','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro – V','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição;').
clause_of('c341_2024_body_0117','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0117','doc_ocs_341_2024',paragraphs([117])).
contract_provenance_page('c341_2024_body_0117','doc_ocs_341_2024',pages([15])).
contract_source_unit('doc_ocs_341_2024',118,'11.Parágrafo Primeiro.VI','VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e').
contract_source_location('doc_ocs_341_2024',118,[15]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0118','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro – VI','VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e').
clause_of('c341_2024_body_0118','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0118','doc_ocs_341_2024',paragraphs([118])).
contract_provenance_page('c341_2024_body_0118','doc_ocs_341_2024',pages([15])).
contract_source_unit('doc_ocs_341_2024',119,'11.Parágrafo Primeiro.VII','VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato.').
contract_source_location('doc_ocs_341_2024',119,[15]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0119','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro – VII','VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato.').
clause_of('c341_2024_body_0119','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0119','doc_ocs_341_2024',paragraphs([119])).
contract_provenance_page('c341_2024_body_0119','doc_ocs_341_2024',pages([15])).
contract_source_unit('doc_ocs_341_2024',120,'11.Parágrafo Segundo','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
contract_source_location('doc_ocs_341_2024',120,[15]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0120','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Segundo','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
clause_of('c341_2024_body_0120','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0120','doc_ocs_341_2024',paragraphs([120])).
contract_provenance_page('c341_2024_body_0120','doc_ocs_341_2024',pages([15])).
contract_source_unit('doc_ocs_341_2024',121,'11.Parágrafo Terceiro','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
contract_source_location('doc_ocs_341_2024',121,[15]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0121','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Terceiro','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
clause_of('c341_2024_body_0121','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0121','doc_ocs_341_2024',paragraphs([121])).
contract_provenance_page('c341_2024_body_0121','doc_ocs_341_2024',pages([15])).
contract_source_unit('doc_ocs_341_2024',122,'11.Parágrafo Quarto','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
contract_source_location('doc_ocs_341_2024',122,[15]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0122','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Quarto','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
clause_of('c341_2024_body_0122','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0122','doc_ocs_341_2024',paragraphs([122])).
contract_provenance_page('c341_2024_body_0122','doc_ocs_341_2024',pages([15])).
contract_source_unit('doc_ocs_341_2024',123,'11.Parágrafo Quinto','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
contract_source_location('doc_ocs_341_2024',123,[15,16]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0123','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Quinto','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
clause_of('c341_2024_body_0123','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0123','doc_ocs_341_2024',paragraphs([123])).
contract_provenance_page('c341_2024_body_0123','doc_ocs_341_2024',pages([15,16])).
contract_source_unit('doc_ocs_341_2024',124,'12.cap','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
contract_source_location('doc_ocs_341_2024',124,[16]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0124','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
clause_of('c341_2024_body_0124','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0124','doc_ocs_341_2024',paragraphs([124])).
contract_provenance_page('c341_2024_body_0124','doc_ocs_341_2024',pages([16])).
contract_source_unit('doc_ocs_341_2024',125,'12.cap.I','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
contract_source_location('doc_ocs_341_2024',125,[16]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0125','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES – cap – I','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
clause_of('c341_2024_body_0125','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0125','doc_ocs_341_2024',paragraphs([125])).
contract_provenance_page('c341_2024_body_0125','doc_ocs_341_2024',pages([16])).
contract_clause('contrato_ocs_341_2024','c341_2024_norm_0014','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES – cap – I','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
clause_of('c341_2024_norm_0014','contrato_ocs_341_2024').
contract_provenance('c341_2024_norm_0014','doc_ocs_341_2024',paragraphs([125])).
contract_provenance_page('c341_2024_norm_0014','doc_ocs_341_2024',pages([16])).
document_unit_parent('c341_2024_norm_0014','c341_2024_body_0125').
action_type('comply_with_customer_information_security_policy').
action_label('comply_with_customer_information_security_policy','comply with customer information security policy').
contract_legal_relation('c341_2024_norm_0014','duty_to_act','c341_2024_provider','comply_with_customer_information_security_policy','none','general').
contract_action_target('c341_2024_norm_0014','comply_with_customer_information_security_policy','customer_information_security_policy').
instance_of('c341_2024_lm_0014','duty_to_act').
instance_of('c341_2024_lm_0014','hsp_burden_or_lack').
legal_moment_source('c341_2024_lm_0014','c341_2024_norm_0014').
legal_moment_bearer('c341_2024_lm_0014','c341_2024_provider').
legal_moment_action('c341_2024_lm_0014','comply_with_customer_information_security_policy').
legal_moment_condition('c341_2024_lm_0014','none').
legal_moment_part_of_agreement('c341_2024_lm_0014','contrato_ocs_341_2024').
legal_relation_instance('c341_2024_norm_0014','duty_to_act','c341_2024_provider','comply_with_customer_information_security_policy').
contract_source_unit('doc_ocs_341_2024',126,'12.cap.II','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
contract_source_location('doc_ocs_341_2024',126,[16]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0126','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES – cap – II','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
clause_of('c341_2024_body_0126','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0126','doc_ocs_341_2024',paragraphs([126])).
contract_provenance_page('c341_2024_body_0126','doc_ocs_341_2024',pages([16])).
contract_clause('contrato_ocs_341_2024','c341_2024_norm_0015','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES – cap – II','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
clause_of('c341_2024_norm_0015','contrato_ocs_341_2024').
contract_provenance('c341_2024_norm_0015','doc_ocs_341_2024',paragraphs([126])).
contract_provenance_page('c341_2024_norm_0015','doc_ocs_341_2024',pages([16])).
document_unit_parent('c341_2024_norm_0015','c341_2024_body_0126').
action_type('access_confidential_information_without_written_authorization').
action_label('access_confidential_information_without_written_authorization','access confidential information without written authorization').
contract_legal_relation('c341_2024_norm_0015','duty_to_omit','c341_2024_provider','access_confidential_information_without_written_authorization','none','general').
contract_action_target('c341_2024_norm_0015','access_confidential_information_without_written_authorization','customer_confidential_data').
instance_of('c341_2024_lm_0015','duty_to_omit').
instance_of('c341_2024_lm_0015','hsp_burden_or_lack').
legal_moment_source('c341_2024_lm_0015','c341_2024_norm_0015').
legal_moment_bearer('c341_2024_lm_0015','c341_2024_provider').
legal_moment_action('c341_2024_lm_0015','access_confidential_information_without_written_authorization').
legal_moment_condition('c341_2024_lm_0015','none').
legal_moment_part_of_agreement('c341_2024_lm_0015','contrato_ocs_341_2024').
legal_relation_instance('c341_2024_norm_0015','duty_to_omit','c341_2024_provider','access_confidential_information_without_written_authorization').
contract_clause('contrato_ocs_341_2024','c341_2024_norm_0016','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES – cap – II','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
clause_of('c341_2024_norm_0016','contrato_ocs_341_2024').
contract_provenance('c341_2024_norm_0016','doc_ocs_341_2024',paragraphs([126])).
contract_provenance_page('c341_2024_norm_0016','doc_ocs_341_2024',pages([16])).
document_unit_parent('c341_2024_norm_0016','c341_2024_body_0126').
action_type('access_confidential_information').
action_label('access_confidential_information','access confidential information').
contract_legal_relation('c341_2024_norm_0016','permission_to_act','c341_2024_provider','access_confidential_information','subject_to_customer_approval','general').
contract_action_target('c341_2024_norm_0016','access_confidential_information','customer_confidential_data').
instance_of('c341_2024_lm_0016','permission_to_act').
instance_of('c341_2024_lm_0016','hsp_entitlement').
legal_moment_source('c341_2024_lm_0016','c341_2024_norm_0016').
legal_moment_bearer('c341_2024_lm_0016','c341_2024_provider').
legal_moment_action('c341_2024_lm_0016','access_confidential_information').
legal_moment_condition('c341_2024_lm_0016','subject_to_customer_approval').
legal_moment_part_of_agreement('c341_2024_lm_0016','contrato_ocs_341_2024').
contract_source_unit('doc_ocs_341_2024',127,'12.cap.III','III. sempre que tiver acesso às informações mencionadas no inciso anterior:').
contract_source_location('doc_ocs_341_2024',127,[16]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0127','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES – cap – III','III. sempre que tiver acesso às informações mencionadas no inciso anterior:').
clause_of('c341_2024_body_0127','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0127','doc_ocs_341_2024',paragraphs([127])).
contract_provenance_page('c341_2024_body_0127','doc_ocs_341_2024',pages([16])).
contract_source_unit('doc_ocs_341_2024',128,'12.cap.a)','a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato;').
contract_source_location('doc_ocs_341_2024',128,[16]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0128','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES – cap – a)','a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato;').
clause_of('c341_2024_body_0128','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0128','doc_ocs_341_2024',paragraphs([128])).
contract_provenance_page('c341_2024_body_0128','doc_ocs_341_2024',pages([16])).
contract_clause('contrato_ocs_341_2024','c341_2024_norm_0017','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES – cap – a)','a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato;').
clause_of('c341_2024_norm_0017','contrato_ocs_341_2024').
contract_provenance('c341_2024_norm_0017','doc_ocs_341_2024',paragraphs([128])).
contract_provenance_page('c341_2024_norm_0017','doc_ocs_341_2024',pages([16])).
document_unit_parent('c341_2024_norm_0017','c341_2024_body_0128').
action_type('maintain_confidentiality').
action_label('maintain_confidentiality','maintain confidentiality').
contract_legal_relation('c341_2024_norm_0017','duty_to_act','c341_2024_provider','maintain_confidentiality','if_accessed','general').
contract_action_target('c341_2024_norm_0017','maintain_confidentiality','customer_confidential_data').
instance_of('c341_2024_lm_0017','duty_to_act').
instance_of('c341_2024_lm_0017','hsp_burden_or_lack').
legal_moment_source('c341_2024_lm_0017','c341_2024_norm_0017').
legal_moment_bearer('c341_2024_lm_0017','c341_2024_provider').
legal_moment_action('c341_2024_lm_0017','maintain_confidentiality').
legal_moment_condition('c341_2024_lm_0017','if_accessed').
legal_moment_part_of_agreement('c341_2024_lm_0017','contrato_ocs_341_2024').
contract_source_unit('doc_ocs_341_2024',129,'12.cap.b)','b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e').
contract_source_location('doc_ocs_341_2024',129,[16]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0129','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES – cap – b)','b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e').
clause_of('c341_2024_body_0129','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0129','doc_ocs_341_2024',paragraphs([129])).
contract_provenance_page('c341_2024_body_0129','doc_ocs_341_2024',pages([16])).
contract_clause('contrato_ocs_341_2024','c341_2024_norm_0018','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES – cap – b)','b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e').
clause_of('c341_2024_norm_0018','contrato_ocs_341_2024').
contract_provenance('c341_2024_norm_0018','doc_ocs_341_2024',paragraphs([129])).
contract_provenance_page('c341_2024_norm_0018','doc_ocs_341_2024',pages([16])).
document_unit_parent('c341_2024_norm_0018','c341_2024_body_0129').
action_type('restrict_confidential_information_access_to_assigned_staff').
action_label('restrict_confidential_information_access_to_assigned_staff','restrict confidential information access to assigned staff').
contract_legal_relation('c341_2024_norm_0018','duty_to_act','c341_2024_provider','restrict_confidential_information_access_to_assigned_staff','if_accessed','general').
contract_action_target('c341_2024_norm_0018','restrict_confidential_information_access_to_assigned_staff','customer_confidential_data').
instance_of('c341_2024_lm_0018','duty_to_act').
instance_of('c341_2024_lm_0018','hsp_burden_or_lack').
legal_moment_source('c341_2024_lm_0018','c341_2024_norm_0018').
legal_moment_bearer('c341_2024_lm_0018','c341_2024_provider').
legal_moment_action('c341_2024_lm_0018','restrict_confidential_information_access_to_assigned_staff').
legal_moment_condition('c341_2024_lm_0018','if_accessed').
legal_moment_part_of_agreement('c341_2024_lm_0018','contrato_ocs_341_2024').
contract_source_unit('doc_ocs_341_2024',130,'12.cap.c)','c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
contract_source_location('doc_ocs_341_2024',130,[16]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0130','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES – cap – c)','c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
clause_of('c341_2024_body_0130','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0130','doc_ocs_341_2024',paragraphs([130])).
contract_provenance_page('c341_2024_body_0130','doc_ocs_341_2024',pages([16])).
contract_clause('contrato_ocs_341_2024','c341_2024_norm_0019','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES – cap – c)','c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
clause_of('c341_2024_norm_0019','contrato_ocs_341_2024').
contract_provenance('c341_2024_norm_0019','doc_ocs_341_2024',paragraphs([130])).
contract_provenance_page('c341_2024_norm_0019','doc_ocs_341_2024',pages([16])).
document_unit_parent('c341_2024_norm_0019','c341_2024_body_0130').
action_type('report_confidentiality_violation').
action_label('report_confidentiality_violation','report confidentiality violation').
contract_legal_relation('c341_2024_norm_0019','duty_to_act','c341_2024_provider','report_confidentiality_violation','if_violation_occurs','general').
contract_action_target('c341_2024_norm_0019','report_confidentiality_violation','customer_confidential_data').
instance_of('c341_2024_lm_0019','duty_to_act').
instance_of('c341_2024_lm_0019','hsp_burden_or_lack').
legal_moment_source('c341_2024_lm_0019','c341_2024_norm_0019').
legal_moment_bearer('c341_2024_lm_0019','c341_2024_provider').
legal_moment_action('c341_2024_lm_0019','report_confidentiality_violation').
legal_moment_condition('c341_2024_lm_0019','if_violation_occurs').
legal_moment_part_of_agreement('c341_2024_lm_0019','contrato_ocs_341_2024').
contract_source_unit('doc_ocs_341_2024',131,'12.cap.IV','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
contract_source_location('doc_ocs_341_2024',131,[16]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0131','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES – cap – IV','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
clause_of('c341_2024_body_0131','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0131','doc_ocs_341_2024',paragraphs([131])).
contract_provenance_page('c341_2024_body_0131','doc_ocs_341_2024',pages([16])).
contract_clause('contrato_ocs_341_2024','c341_2024_norm_0020','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES – cap – IV','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
clause_of('c341_2024_norm_0020','contrato_ocs_341_2024').
contract_provenance('c341_2024_norm_0020','doc_ocs_341_2024',paragraphs([131])).
contract_provenance_page('c341_2024_norm_0020','doc_ocs_341_2024',pages([16])).
document_unit_parent('c341_2024_norm_0020','c341_2024_body_0131').
action_type('return_customer_materials').
action_label('return_customer_materials','return customer materials').
contract_legal_relation('c341_2024_norm_0020','duty_to_act','c341_2024_provider','return_customer_materials','at_contract_end','general').
contract_action_target('c341_2024_norm_0020','return_customer_materials','customer_materials').
instance_of('c341_2024_lm_0020','duty_to_act').
instance_of('c341_2024_lm_0020','hsp_burden_or_lack').
legal_moment_source('c341_2024_lm_0020','c341_2024_norm_0020').
legal_moment_bearer('c341_2024_lm_0020','c341_2024_provider').
legal_moment_action('c341_2024_lm_0020','return_customer_materials').
legal_moment_condition('c341_2024_lm_0020','at_contract_end').
legal_moment_part_of_agreement('c341_2024_lm_0020','contrato_ocs_341_2024').
contract_source_unit('doc_ocs_341_2024',132,'12.cap.V','V. apresentar, caso solicitado pelo Gestor do Contrato, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
contract_source_location('doc_ocs_341_2024',132,[16]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0132','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES – cap – V','V. apresentar, caso solicitado pelo Gestor do Contrato, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
clause_of('c341_2024_body_0132','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0132','doc_ocs_341_2024',paragraphs([132])).
contract_provenance_page('c341_2024_body_0132','doc_ocs_341_2024',pages([16])).
contract_source_unit('doc_ocs_341_2024',133,'12.cap.VI','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
contract_source_location('doc_ocs_341_2024',133,[17]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0133','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES – cap – VI','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c341_2024_body_0133','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0133','doc_ocs_341_2024',paragraphs([133])).
contract_provenance_page('c341_2024_body_0133','doc_ocs_341_2024',pages([17])).
contract_clause('contrato_ocs_341_2024','c341_2024_norm_0021','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES – cap – VI','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c341_2024_norm_0021','contrato_ocs_341_2024').
contract_provenance('c341_2024_norm_0021','doc_ocs_341_2024',paragraphs([133])).
contract_provenance_page('c341_2024_norm_0021','doc_ocs_341_2024',pages([17])).
document_unit_parent('c341_2024_norm_0021','c341_2024_body_0133').
action_type('comply_with_signed_representative_confidentiality_term').
action_label('comply_with_signed_representative_confidentiality_term','comply with signed representative confidentiality term').
contract_legal_relation('c341_2024_norm_0021','duty_to_act','c341_2024_provider','comply_with_signed_representative_confidentiality_term','none','general').
contract_action_target('c341_2024_norm_0021','comply_with_signed_representative_confidentiality_term','representative_confidentiality_term').
instance_of('c341_2024_lm_0021','duty_to_act').
instance_of('c341_2024_lm_0021','hsp_burden_or_lack').
legal_moment_source('c341_2024_lm_0021','c341_2024_norm_0021').
legal_moment_bearer('c341_2024_lm_0021','c341_2024_provider').
legal_moment_action('c341_2024_lm_0021','comply_with_signed_representative_confidentiality_term').
legal_moment_condition('c341_2024_lm_0021','none').
legal_moment_part_of_agreement('c341_2024_lm_0021','contrato_ocs_341_2024').
legal_relation_instance('c341_2024_norm_0021','duty_to_act','c341_2024_provider','comply_with_signed_representative_confidentiality_term').
contract_source_unit('doc_ocs_341_2024',134,'13.cap','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que:').
contract_source_location('doc_ocs_341_2024',134,[17]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0134','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que:').
clause_of('c341_2024_body_0134','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0134','doc_ocs_341_2024',paragraphs([134])).
contract_provenance_page('c341_2024_body_0134','doc_ocs_341_2024',pages([17])).
contract_source_unit('doc_ocs_341_2024',135,'13.cap.I','I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
contract_source_location('doc_ocs_341_2024',135,[17]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0135','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – cap – I','I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
clause_of('c341_2024_body_0135','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0135','doc_ocs_341_2024',paragraphs([135])).
contract_provenance_page('c341_2024_body_0135','doc_ocs_341_2024',pages([17])).
contract_source_unit('doc_ocs_341_2024',136,'13.cap.II','II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida;').
contract_source_location('doc_ocs_341_2024',136,[17]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0136','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – cap – II','II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida;').
clause_of('c341_2024_body_0136','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0136','doc_ocs_341_2024',paragraphs([136])).
contract_provenance_page('c341_2024_body_0136','doc_ocs_341_2024',pages([17])).
contract_source_unit('doc_ocs_341_2024',137,'13.cap.III','III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais;').
contract_source_location('doc_ocs_341_2024',137,[17]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0137','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – cap – III','III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais;').
clause_of('c341_2024_body_0137','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0137','doc_ocs_341_2024',paragraphs([137])).
contract_provenance_page('c341_2024_body_0137','doc_ocs_341_2024',pages([17])).
contract_source_unit('doc_ocs_341_2024',138,'13.cap.IV','IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO;').
contract_source_location('doc_ocs_341_2024',138,[17]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0138','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – cap – IV','IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO;').
clause_of('c341_2024_body_0138','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0138','doc_ocs_341_2024',paragraphs([138])).
contract_provenance_page('c341_2024_body_0138','doc_ocs_341_2024',pages([17])).
contract_source_unit('doc_ocs_341_2024',139,'13.cap.V','V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto;').
contract_source_location('doc_ocs_341_2024',139,[17]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0139','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – cap – V','V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto;').
clause_of('c341_2024_body_0139','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0139','doc_ocs_341_2024',paragraphs([139])).
contract_provenance_page('c341_2024_body_0139','doc_ocs_341_2024',pages([17])).
contract_source_unit('doc_ocs_341_2024',140,'13.cap.VI','VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos;').
contract_source_location('doc_ocs_341_2024',140,[17]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0140','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – cap – VI','VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos;').
clause_of('c341_2024_body_0140','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0140','doc_ocs_341_2024',paragraphs([140])).
contract_provenance_page('c341_2024_body_0140','doc_ocs_341_2024',pages([17])).
contract_source_unit('doc_ocs_341_2024',141,'13.cap.VII','VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação;').
contract_source_location('doc_ocs_341_2024',141,[18]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0141','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – cap – VII','VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação;').
clause_of('c341_2024_body_0141','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0141','doc_ocs_341_2024',paragraphs([141])).
contract_provenance_page('c341_2024_body_0141','doc_ocs_341_2024',pages([18])).
contract_source_unit('doc_ocs_341_2024',142,'13.cap.VIII','VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados;').
contract_source_location('doc_ocs_341_2024',142,[18]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0142','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – cap – VIII','VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados;').
clause_of('c341_2024_body_0142','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0142','doc_ocs_341_2024',paragraphs([142])).
contract_provenance_page('c341_2024_body_0142','doc_ocs_341_2024',pages([18])).
contract_source_unit('doc_ocs_341_2024',143,'13.cap.IX','IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais;').
contract_source_location('doc_ocs_341_2024',143,[18]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0143','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – cap – IX','IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais;').
clause_of('c341_2024_body_0143','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0143','doc_ocs_341_2024',paragraphs([143])).
contract_provenance_page('c341_2024_body_0143','doc_ocs_341_2024',pages([18])).
contract_source_unit('doc_ocs_341_2024',144,'13.cap.X','X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais;').
contract_source_location('doc_ocs_341_2024',144,[18]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0144','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – cap – X','X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais;').
clause_of('c341_2024_body_0144','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0144','doc_ocs_341_2024',paragraphs([144])).
contract_provenance_page('c341_2024_body_0144','doc_ocs_341_2024',pages([18])).
contract_source_unit('doc_ocs_341_2024',145,'13.cap.XI','XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas;').
contract_source_location('doc_ocs_341_2024',145,[18]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0145','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – cap – XI','XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas;').
clause_of('c341_2024_body_0145','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0145','doc_ocs_341_2024',paragraphs([145])).
contract_provenance_page('c341_2024_body_0145','doc_ocs_341_2024',pages([18])).
contract_source_unit('doc_ocs_341_2024',146,'13.cap.XII','XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais;').
contract_source_location('doc_ocs_341_2024',146,[18]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0146','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – cap – XII','XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais;').
clause_of('c341_2024_body_0146','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0146','doc_ocs_341_2024',paragraphs([146])).
contract_provenance_page('c341_2024_body_0146','doc_ocs_341_2024',pages([18])).
contract_source_unit('doc_ocs_341_2024',147,'13.cap.XIII','XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada;').
contract_source_location('doc_ocs_341_2024',147,[18]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0147','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – cap – XIII','XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada;').
clause_of('c341_2024_body_0147','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0147','doc_ocs_341_2024',paragraphs([147])).
contract_provenance_page('c341_2024_body_0147','doc_ocs_341_2024',pages([18])).
contract_source_unit('doc_ocs_341_2024',148,'13.cap.XIV','XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_341_2024',148,[18]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0148','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – cap – XIV','XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
clause_of('c341_2024_body_0148','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0148','doc_ocs_341_2024',paragraphs([148])).
contract_provenance_page('c341_2024_body_0148','doc_ocs_341_2024',pages([18])).
contract_source_unit('doc_ocs_341_2024',149,'13.Parágrafo Primeiro','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
contract_source_location('doc_ocs_341_2024',149,[19]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0149','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Primeiro','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
clause_of('c341_2024_body_0149','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0149','doc_ocs_341_2024',paragraphs([149])).
contract_provenance_page('c341_2024_body_0149','doc_ocs_341_2024',pages([19])).
contract_clause('contrato_ocs_341_2024','c341_2024_norm_0022','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Primeiro','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
clause_of('c341_2024_norm_0022','contrato_ocs_341_2024').
contract_provenance('c341_2024_norm_0022','doc_ocs_341_2024',paragraphs([149])).
contract_provenance_page('c341_2024_norm_0022','doc_ocs_341_2024',pages([19])).
document_unit_parent('c341_2024_norm_0022','c341_2024_body_0149').
action_type('comply_with_processor_obligations').
action_label('comply_with_processor_obligations','comply with processor obligations').
contract_legal_relation('c341_2024_norm_0022','duty_to_act','c341_2024_provider','comply_with_processor_obligations','if_processing_occurs','general').
contract_action_target('c341_2024_norm_0022','comply_with_processor_obligations','personal_data').
instance_of('c341_2024_lm_0022','duty_to_act').
instance_of('c341_2024_lm_0022','hsp_burden_or_lack').
legal_moment_source('c341_2024_lm_0022','c341_2024_norm_0022').
legal_moment_bearer('c341_2024_lm_0022','c341_2024_provider').
legal_moment_action('c341_2024_lm_0022','comply_with_processor_obligations').
legal_moment_condition('c341_2024_lm_0022','if_processing_occurs').
legal_moment_part_of_agreement('c341_2024_lm_0022','contrato_ocs_341_2024').
contract_source_unit('doc_ocs_341_2024',150,'13.Parágrafo Segundo','Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato.').
contract_source_location('doc_ocs_341_2024',150,[19]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0150','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Segundo','Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato.').
clause_of('c341_2024_body_0150','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0150','doc_ocs_341_2024',paragraphs([150])).
contract_provenance_page('c341_2024_body_0150','doc_ocs_341_2024',pages([19])).
contract_source_unit('doc_ocs_341_2024',151,'13.Parágrafo Terceiro','Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato.').
contract_source_location('doc_ocs_341_2024',151,[19]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0151','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Terceiro','Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato.').
clause_of('c341_2024_body_0151','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0151','doc_ocs_341_2024',paragraphs([151])).
contract_provenance_page('c341_2024_body_0151','doc_ocs_341_2024',pages([19])).
contract_source_unit('doc_ocs_341_2024',152,'13.Parágrafo Quarto','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_341_2024',152,[19]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0152','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Quarto','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
clause_of('c341_2024_body_0152','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0152','doc_ocs_341_2024',paragraphs([152])).
contract_provenance_page('c341_2024_body_0152','doc_ocs_341_2024',pages([19])).
contract_source_unit('doc_ocs_341_2024',153,'13.Parágrafo Quinto','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
contract_source_location('doc_ocs_341_2024',153,[20]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0153','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Quinto','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
clause_of('c341_2024_body_0153','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0153','doc_ocs_341_2024',paragraphs([153])).
contract_provenance_page('c341_2024_body_0153','doc_ocs_341_2024',pages([20])).
contract_source_unit('doc_ocs_341_2024',154,'13.Parágrafo Sexto','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
contract_source_location('doc_ocs_341_2024',154,[20]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0154','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Sexto','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
clause_of('c341_2024_body_0154','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0154','doc_ocs_341_2024',paragraphs([154])).
contract_provenance_page('c341_2024_body_0154','doc_ocs_341_2024',pages([20])).
contract_source_unit('doc_ocs_341_2024',155,'14.cap','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
contract_source_location('doc_ocs_341_2024',155,[20]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0155','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
clause_of('c341_2024_body_0155','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0155','doc_ocs_341_2024',paragraphs([155])).
contract_provenance_page('c341_2024_body_0155','doc_ocs_341_2024',pages([20])).
contract_source_unit('doc_ocs_341_2024',156,'14.cap.I','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
contract_source_location('doc_ocs_341_2024',156,[20]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0156','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES – cap – I','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
clause_of('c341_2024_body_0156','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0156','doc_ocs_341_2024',paragraphs([156])).
contract_provenance_page('c341_2024_body_0156','doc_ocs_341_2024',pages([20])).
contract_source_unit('doc_ocs_341_2024',157,'14.cap.II','II. designar, como Gestor do Contrato, o Coordenador de Serviços da Goulart, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
contract_source_location('doc_ocs_341_2024',157,[20]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0157','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES – cap – II','II. designar, como Gestor do Contrato, o Coordenador de Serviços da Goulart, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c341_2024_body_0157','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0157','doc_ocs_341_2024',paragraphs([157])).
contract_provenance_page('c341_2024_body_0157','doc_ocs_341_2024',pages([20])).
contract_source_unit('doc_ocs_341_2024',158,'14.cap.III','III. designar o substituto do Gestor do Contrato, para atuar em sua eventual ausência;').
contract_source_location('doc_ocs_341_2024',158,[20]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0158','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES – cap – III','III. designar o substituto do Gestor do Contrato, para atuar em sua eventual ausência;').
clause_of('c341_2024_body_0158','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0158','doc_ocs_341_2024',paragraphs([158])).
contract_provenance_page('c341_2024_body_0158','doc_ocs_341_2024',pages([20])).
contract_source_unit('doc_ocs_341_2024',159,'14.cap.IV','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
contract_source_location('doc_ocs_341_2024',159,[20]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0159','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES – cap – IV','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
clause_of('c341_2024_body_0159','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0159','doc_ocs_341_2024',paragraphs([159])).
contract_provenance_page('c341_2024_body_0159','doc_ocs_341_2024',pages([20])).
contract_source_unit('doc_ocs_341_2024',160,'14.cap.V','V. designar, se for o caso, a Comissão de Recebimento, que poderá realizar o recebimento do objeto, em conjunto com o Gestor do Contrato;').
contract_source_location('doc_ocs_341_2024',160,[20]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0160','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES – cap – V','V. designar, se for o caso, a Comissão de Recebimento, que poderá realizar o recebimento do objeto, em conjunto com o Gestor do Contrato;').
clause_of('c341_2024_body_0160','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0160','doc_ocs_341_2024',paragraphs([160])).
contract_provenance_page('c341_2024_body_0160','doc_ocs_341_2024',pages([20])).
contract_source_unit('doc_ocs_341_2024',161,'14.cap.VI','VI. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
contract_source_location('doc_ocs_341_2024',161,[20]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0161','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES – cap – VI','VI. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
clause_of('c341_2024_body_0161','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0161','doc_ocs_341_2024',paragraphs([161])).
contract_provenance_page('c341_2024_body_0161','doc_ocs_341_2024',pages([20])).
contract_source_unit('doc_ocs_341_2024',162,'14.cap.VII','VII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
contract_source_location('doc_ocs_341_2024',162,[20]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0162','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES – cap – VII','VII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
clause_of('c341_2024_body_0162','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0162','doc_ocs_341_2024',paragraphs([162])).
contract_provenance_page('c341_2024_body_0162','doc_ocs_341_2024',pages([20])).
contract_source_unit('doc_ocs_341_2024',163,'14.cap.VIII','VIII. comunicar ao CONTRATADO, por escrito:').
contract_source_location('doc_ocs_341_2024',163,[20]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0163','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES – cap – VIII','VIII. comunicar ao CONTRATADO, por escrito:').
clause_of('c341_2024_body_0163','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0163','doc_ocs_341_2024',paragraphs([163])).
contract_provenance_page('c341_2024_body_0163','doc_ocs_341_2024',pages([20])).
contract_source_unit('doc_ocs_341_2024',164,'14.cap.a)','a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato;').
contract_source_location('doc_ocs_341_2024',164,[21]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0164','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES – cap – a)','a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato;').
clause_of('c341_2024_body_0164','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0164','doc_ocs_341_2024',paragraphs([164])).
contract_provenance_page('c341_2024_body_0164','doc_ocs_341_2024',pages([21])).
contract_source_unit('doc_ocs_341_2024',165,'14.cap.b)','b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e').
contract_source_location('doc_ocs_341_2024',165,[21]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0165','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES – cap – b)','b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e').
clause_of('c341_2024_body_0165','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0165','doc_ocs_341_2024',paragraphs([165])).
contract_provenance_page('c341_2024_body_0165','doc_ocs_341_2024',pages([21])).
contract_source_unit('doc_ocs_341_2024',166,'14.cap.c)','c) a aplicação de eventual penalidade, nos termos deste Contrato.').
contract_source_location('doc_ocs_341_2024',166,[21]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0166','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES – cap – c)','c) a aplicação de eventual penalidade, nos termos deste Contrato.').
clause_of('c341_2024_body_0166','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0166','doc_ocs_341_2024',paragraphs([166])).
contract_provenance_page('c341_2024_body_0166','doc_ocs_341_2024',pages([21])).
contract_source_unit('doc_ocs_341_2024',167,'15.cap','CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
contract_source_location('doc_ocs_341_2024',167,[21]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0167','CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
clause_of('c341_2024_body_0167','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0167','doc_ocs_341_2024',paragraphs([167])).
contract_provenance_page('c341_2024_body_0167','doc_ocs_341_2024',pages([21])).
contract_source_unit('doc_ocs_341_2024',168,'15.Parágrafo Primeiro','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
contract_source_location('doc_ocs_341_2024',168,[21]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0168','CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA – Parágrafo Primeiro','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
clause_of('c341_2024_body_0168','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0168','doc_ocs_341_2024',paragraphs([168])).
contract_provenance_page('c341_2024_body_0168','doc_ocs_341_2024',pages([21])).
contract_source_unit('doc_ocs_341_2024',169,'15.Parágrafo Segundo','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
contract_source_location('doc_ocs_341_2024',169,[21]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0169','CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA – Parágrafo Segundo','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
clause_of('c341_2024_body_0169','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0169','doc_ocs_341_2024',paragraphs([169])).
contract_provenance_page('c341_2024_body_0169','doc_ocs_341_2024',pages([21])).
contract_source_unit('doc_ocs_341_2024',170,'16.cap','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
contract_source_location('doc_ocs_341_2024',170,[22]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0170','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
clause_of('c341_2024_body_0170','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0170','doc_ocs_341_2024',paragraphs([170])).
contract_provenance_page('c341_2024_body_0170','doc_ocs_341_2024',pages([22])).
contract_source_unit('doc_ocs_341_2024',171,'16.Parágrafo Primeiro','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
contract_source_location('doc_ocs_341_2024',171,[22]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0171','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, – Parágrafo Primeiro','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
clause_of('c341_2024_body_0171','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0171','doc_ocs_341_2024',paragraphs([171])).
contract_provenance_page('c341_2024_body_0171','doc_ocs_341_2024',pages([22])).
contract_source_unit('doc_ocs_341_2024',172,'16.Parágrafo Primeiro.I','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
contract_source_location('doc_ocs_341_2024',172,[22]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0172','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, – Parágrafo Primeiro – I','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
clause_of('c341_2024_body_0172','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0172','doc_ocs_341_2024',paragraphs([172])).
contract_provenance_page('c341_2024_body_0172','doc_ocs_341_2024',pages([22])).
contract_source_unit('doc_ocs_341_2024',173,'16.Parágrafo Primeiro.II','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
contract_source_location('doc_ocs_341_2024',173,[22]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0173','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, – Parágrafo Primeiro – II','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
clause_of('c341_2024_body_0173','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0173','doc_ocs_341_2024',paragraphs([173])).
contract_provenance_page('c341_2024_body_0173','doc_ocs_341_2024',pages([22])).
contract_source_unit('doc_ocs_341_2024',174,'16.Parágrafo Segundo','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
contract_source_location('doc_ocs_341_2024',174,[22]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0174','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, – Parágrafo Segundo','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
clause_of('c341_2024_body_0174','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0174','doc_ocs_341_2024',paragraphs([174])).
contract_provenance_page('c341_2024_body_0174','doc_ocs_341_2024',pages([22])).
contract_source_unit('doc_ocs_341_2024',175,'16.Parágrafo Terceiro','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
contract_source_location('doc_ocs_341_2024',175,[22]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0175','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, – Parágrafo Terceiro','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
clause_of('c341_2024_body_0175','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0175','doc_ocs_341_2024',paragraphs([175])).
contract_provenance_page('c341_2024_body_0175','doc_ocs_341_2024',pages([22])).
contract_clause('contrato_ocs_341_2024','c341_2024_norm_0023','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, – Parágrafo Terceiro','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
clause_of('c341_2024_norm_0023','contrato_ocs_341_2024').
contract_provenance('c341_2024_norm_0023','doc_ocs_341_2024',paragraphs([175])).
contract_provenance_page('c341_2024_norm_0023','doc_ocs_341_2024',pages([22])).
document_unit_parent('c341_2024_norm_0023','c341_2024_body_0175').
action_type('subcontract_contract_execution').
action_label('subcontract_contract_execution','subcontract contract execution').
contract_legal_relation('c341_2024_norm_0023','duty_to_omit','c341_2024_provider','subcontract_contract_execution','none','general').
contract_action_target('c341_2024_norm_0023','subcontract_contract_execution','contracted_scope').
instance_of('c341_2024_lm_0023','duty_to_omit').
instance_of('c341_2024_lm_0023','hsp_burden_or_lack').
legal_moment_source('c341_2024_lm_0023','c341_2024_norm_0023').
legal_moment_bearer('c341_2024_lm_0023','c341_2024_provider').
legal_moment_action('c341_2024_lm_0023','subcontract_contract_execution').
legal_moment_condition('c341_2024_lm_0023','none').
legal_moment_part_of_agreement('c341_2024_lm_0023','contrato_ocs_341_2024').
legal_relation_instance('c341_2024_norm_0023','duty_to_omit','c341_2024_provider','subcontract_contract_execution').
contract_source_unit('doc_ocs_341_2024',176,'17.cap','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
contract_source_location('doc_ocs_341_2024',176,[22]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0176','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
clause_of('c341_2024_body_0176','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0176','doc_ocs_341_2024',paragraphs([176])).
contract_provenance_page('c341_2024_body_0176','doc_ocs_341_2024',pages([22])).
contract_source_unit('doc_ocs_341_2024',177,'17.cap.I','I. advertência;').
contract_source_location('doc_ocs_341_2024',177,[22]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0177','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES – cap – I','I. advertência;').
clause_of('c341_2024_body_0177','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0177','doc_ocs_341_2024',paragraphs([177])).
contract_provenance_page('c341_2024_body_0177','doc_ocs_341_2024',pages([22])).
contract_source_unit('doc_ocs_341_2024',178,'17.cap.II','II. multa, de acordo com o Anexo I (Termo de Referência); e').
contract_source_location('doc_ocs_341_2024',178,[22]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0178','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES – cap – II','II. multa, de acordo com o Anexo I (Termo de Referência); e').
clause_of('c341_2024_body_0178','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0178','doc_ocs_341_2024',paragraphs([178])).
contract_provenance_page('c341_2024_body_0178','doc_ocs_341_2024',pages([22])).
contract_source_unit('doc_ocs_341_2024',179,'17.cap.III','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
contract_source_location('doc_ocs_341_2024',179,[22]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0179','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES – cap – III','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
clause_of('c341_2024_body_0179','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0179','doc_ocs_341_2024',paragraphs([179])).
contract_provenance_page('c341_2024_body_0179','doc_ocs_341_2024',pages([22])).
contract_source_unit('doc_ocs_341_2024',180,'17.Parágrafo Primeiro','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_341_2024',180,[23]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0180','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES – Parágrafo Primeiro','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c341_2024_body_0180','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0180','doc_ocs_341_2024',paragraphs([180])).
contract_provenance_page('c341_2024_body_0180','doc_ocs_341_2024',pages([23])).
contract_source_unit('doc_ocs_341_2024',181,'17.Parágrafo Segundo','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_341_2024',181,[23]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0181','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES – Parágrafo Segundo','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c341_2024_body_0181','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0181','doc_ocs_341_2024',paragraphs([181])).
contract_provenance_page('c341_2024_body_0181','doc_ocs_341_2024',pages([23])).
contract_source_unit('doc_ocs_341_2024',182,'17.Parágrafo Terceiro','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
contract_source_location('doc_ocs_341_2024',182,[23]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0182','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES – Parágrafo Terceiro','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
clause_of('c341_2024_body_0182','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0182','doc_ocs_341_2024',paragraphs([182])).
contract_provenance_page('c341_2024_body_0182','doc_ocs_341_2024',pages([23])).
contract_source_unit('doc_ocs_341_2024',183,'17.Parágrafo Quarto','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
contract_source_location('doc_ocs_341_2024',183,[23]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0183','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES – Parágrafo Quarto','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
clause_of('c341_2024_body_0183','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0183','doc_ocs_341_2024',paragraphs([183])).
contract_provenance_page('c341_2024_body_0183','doc_ocs_341_2024',pages([23])).
contract_source_unit('doc_ocs_341_2024',184,'17.Parágrafo Quinto','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
contract_source_location('doc_ocs_341_2024',184,[23]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0184','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES – Parágrafo Quinto','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
clause_of('c341_2024_body_0184','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0184','doc_ocs_341_2024',paragraphs([184])).
contract_provenance_page('c341_2024_body_0184','doc_ocs_341_2024',pages([23])).
contract_source_unit('doc_ocs_341_2024',185,'17.Parágrafo Sexto','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013.').
contract_source_location('doc_ocs_341_2024',185,[23]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0185','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES – Parágrafo Sexto','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013.').
clause_of('c341_2024_body_0185','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0185','doc_ocs_341_2024',paragraphs([185])).
contract_provenance_page('c341_2024_body_0185','doc_ocs_341_2024',pages([23])).
contract_source_unit('doc_ocs_341_2024',186,'17.Parágrafo Sétimo','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
contract_source_location('doc_ocs_341_2024',186,[23]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0186','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES – Parágrafo Sétimo','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
clause_of('c341_2024_body_0186','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0186','doc_ocs_341_2024',paragraphs([186])).
contract_provenance_page('c341_2024_body_0186','doc_ocs_341_2024',pages([23])).
contract_source_unit('doc_ocs_341_2024',187,'17.Parágrafo Oitavo','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
contract_source_location('doc_ocs_341_2024',187,[23]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0187','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES – Parágrafo Oitavo','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
clause_of('c341_2024_body_0187','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0187','doc_ocs_341_2024',paragraphs([187])).
contract_provenance_page('c341_2024_body_0187','doc_ocs_341_2024',pages([23])).
contract_source_unit('doc_ocs_341_2024',188,'17.Parágrafo Oitavo.I','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
contract_source_location('doc_ocs_341_2024',188,[23]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0188','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES – Parágrafo Oitavo – I','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
clause_of('c341_2024_body_0188','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0188','doc_ocs_341_2024',paragraphs([188])).
contract_provenance_page('c341_2024_body_0188','doc_ocs_341_2024',pages([23])).
contract_source_unit('doc_ocs_341_2024',189,'17.Parágrafo Oitavo.II','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
contract_source_location('doc_ocs_341_2024',189,[24]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0189','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES – Parágrafo Oitavo – II','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
clause_of('c341_2024_body_0189','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0189','doc_ocs_341_2024',paragraphs([189])).
contract_provenance_page('c341_2024_body_0189','doc_ocs_341_2024',pages([24])).
contract_source_unit('doc_ocs_341_2024',190,'17.Parágrafo Oitavo.III','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
contract_source_location('doc_ocs_341_2024',190,[24]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0190','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES – Parágrafo Oitavo – III','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
clause_of('c341_2024_body_0190','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0190','doc_ocs_341_2024',paragraphs([190])).
contract_provenance_page('c341_2024_body_0190','doc_ocs_341_2024',pages([24])).
contract_source_unit('doc_ocs_341_2024',191,'18.cap','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
contract_source_location('doc_ocs_341_2024',191,[24]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0191','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
clause_of('c341_2024_body_0191','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0191','doc_ocs_341_2024',paragraphs([191])).
contract_provenance_page('c341_2024_body_0191','doc_ocs_341_2024',pages([24])).
contract_source_unit('doc_ocs_341_2024',192,'18.cap.I','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
contract_source_location('doc_ocs_341_2024',192,[24]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0192','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS – cap – I','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
clause_of('c341_2024_body_0192','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0192','doc_ocs_341_2024',paragraphs([192])).
contract_provenance_page('c341_2024_body_0192','doc_ocs_341_2024',pages([24])).
contract_source_unit('doc_ocs_341_2024',193,'18.cap.II','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
contract_source_location('doc_ocs_341_2024',193,[24]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0193','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS – cap – II','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
clause_of('c341_2024_body_0193','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0193','doc_ocs_341_2024',paragraphs([193])).
contract_provenance_page('c341_2024_body_0193','doc_ocs_341_2024',pages([24])).
contract_source_unit('doc_ocs_341_2024',194,'18.Parágrafo Primeiro','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
contract_source_location('doc_ocs_341_2024',194,[24]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0194','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS – Parágrafo Primeiro','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
clause_of('c341_2024_body_0194','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0194','doc_ocs_341_2024',paragraphs([194])).
contract_provenance_page('c341_2024_body_0194','doc_ocs_341_2024',pages([24])).
contract_source_unit('doc_ocs_341_2024',195,'18.Parágrafo Segundo','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
contract_source_location('doc_ocs_341_2024',195,[24]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0195','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS – Parágrafo Segundo','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
clause_of('c341_2024_body_0195','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0195','doc_ocs_341_2024',paragraphs([195])).
contract_provenance_page('c341_2024_body_0195','doc_ocs_341_2024',pages([24])).
contract_source_unit('doc_ocs_341_2024',196,'18.Parágrafo Terceiro','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
contract_source_location('doc_ocs_341_2024',196,[24]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0196','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS – Parágrafo Terceiro','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
clause_of('c341_2024_body_0196','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0196','doc_ocs_341_2024',paragraphs([196])).
contract_provenance_page('c341_2024_body_0196','doc_ocs_341_2024',pages([24])).
contract_source_unit('doc_ocs_341_2024',197,'19.cap','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
contract_source_location('doc_ocs_341_2024',197,[24]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0197','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
clause_of('c341_2024_body_0197','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0197','doc_ocs_341_2024',paragraphs([197])).
contract_provenance_page('c341_2024_body_0197','doc_ocs_341_2024',pages([24])).
contract_source_unit('doc_ocs_341_2024',198,'19.cap.I','I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
contract_source_location('doc_ocs_341_2024',198,[25]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0198','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO – cap – I','I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
clause_of('c341_2024_body_0198','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0198','doc_ocs_341_2024',paragraphs([198])).
contract_provenance_page('c341_2024_body_0198','doc_ocs_341_2024',pages([25])).
contract_source_unit('doc_ocs_341_2024',199,'19.cap.II','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
contract_source_location('doc_ocs_341_2024',199,[25]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0199','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO – cap – II','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
clause_of('c341_2024_body_0199','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0199','doc_ocs_341_2024',paragraphs([199])).
contract_provenance_page('c341_2024_body_0199','doc_ocs_341_2024',pages([25])).
contract_source_unit('doc_ocs_341_2024',200,'19.cap.III','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
contract_source_location('doc_ocs_341_2024',200,[25]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0200','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO – cap – III','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
clause_of('c341_2024_body_0200','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0200','doc_ocs_341_2024',paragraphs([200])).
contract_provenance_page('c341_2024_body_0200','doc_ocs_341_2024',pages([25])).
contract_source_unit('doc_ocs_341_2024',201,'19.cap.IV','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
contract_source_location('doc_ocs_341_2024',201,[25]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0201','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO – cap – IV','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
clause_of('c341_2024_body_0201','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0201','doc_ocs_341_2024',paragraphs([201])).
contract_provenance_page('c341_2024_body_0201','doc_ocs_341_2024',pages([25])).
contract_source_unit('doc_ocs_341_2024',202,'19.cap.V','V. quando for decretada a falência do CONTRATADO;').
contract_source_location('doc_ocs_341_2024',202,[25]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0202','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO – cap – V','V. quando for decretada a falência do CONTRATADO;').
clause_of('c341_2024_body_0202','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0202','doc_ocs_341_2024',paragraphs([202])).
contract_provenance_page('c341_2024_body_0202','doc_ocs_341_2024',pages([25])).
contract_source_unit('doc_ocs_341_2024',203,'19.cap.VI','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
contract_source_location('doc_ocs_341_2024',203,[25]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0203','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO – cap – VI','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
clause_of('c341_2024_body_0203','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0203','doc_ocs_341_2024',paragraphs([203])).
contract_provenance_page('c341_2024_body_0203','doc_ocs_341_2024',pages([25])).
contract_source_unit('doc_ocs_341_2024',204,'19.cap.VII','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
contract_source_location('doc_ocs_341_2024',204,[25]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0204','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO – cap – VII','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
clause_of('c341_2024_body_0204','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0204','doc_ocs_341_2024',paragraphs([204])).
contract_provenance_page('c341_2024_body_0204','doc_ocs_341_2024',pages([25])).
contract_source_unit('doc_ocs_341_2024',205,'19.cap.VIII','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
contract_source_location('doc_ocs_341_2024',205,[25]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0205','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO – cap – VIII','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
clause_of('c341_2024_body_0205','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0205','doc_ocs_341_2024',paragraphs([205])).
contract_provenance_page('c341_2024_body_0205','doc_ocs_341_2024',pages([25])).
contract_source_unit('doc_ocs_341_2024',206,'19.cap.IX','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
contract_source_location('doc_ocs_341_2024',206,[25]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0206','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO – cap – IX','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
clause_of('c341_2024_body_0206','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0206','doc_ocs_341_2024',paragraphs([206])).
contract_provenance_page('c341_2024_body_0206','doc_ocs_341_2024',pages([25])).
contract_source_unit('doc_ocs_341_2024',207,'19.cap.X','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
contract_source_location('doc_ocs_341_2024',207,[25]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0207','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO – cap – X','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
clause_of('c341_2024_body_0207','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0207','doc_ocs_341_2024',paragraphs([207])).
contract_provenance_page('c341_2024_body_0207','doc_ocs_341_2024',pages([25])).
contract_source_unit('doc_ocs_341_2024',208,'19.cap.XI','XI. em razão da dissolução do CONTRATADO;').
contract_source_location('doc_ocs_341_2024',208,[25]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0208','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO – cap – XI','XI. em razão da dissolução do CONTRATADO;').
clause_of('c341_2024_body_0208','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0208','doc_ocs_341_2024',paragraphs([208])).
contract_provenance_page('c341_2024_body_0208','doc_ocs_341_2024',pages([25])).
contract_source_unit('doc_ocs_341_2024',209,'19.cap.XII','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
contract_source_location('doc_ocs_341_2024',209,[25]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0209','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO – cap – XII','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
clause_of('c341_2024_body_0209','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0209','doc_ocs_341_2024',paragraphs([209])).
contract_provenance_page('c341_2024_body_0209','doc_ocs_341_2024',pages([25])).
contract_source_unit('doc_ocs_341_2024',210,'19.Parágrafo Primeiro','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
contract_source_location('doc_ocs_341_2024',210,[25]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0210','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO – Parágrafo Primeiro','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
clause_of('c341_2024_body_0210','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0210','doc_ocs_341_2024',paragraphs([210])).
contract_provenance_page('c341_2024_body_0210','doc_ocs_341_2024',pages([25])).
contract_source_unit('doc_ocs_341_2024',211,'19.Parágrafo Segundo','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
contract_source_location('doc_ocs_341_2024',211,[25]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0211','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO – Parágrafo Segundo','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
clause_of('c341_2024_body_0211','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0211','doc_ocs_341_2024',paragraphs([211])).
contract_provenance_page('c341_2024_body_0211','doc_ocs_341_2024',pages([25])).
contract_source_unit('doc_ocs_341_2024',212,'20.cap','CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
contract_source_location('doc_ocs_341_2024',212,[26]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0212','CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
clause_of('c341_2024_body_0212','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0212','doc_ocs_341_2024',paragraphs([212])).
contract_provenance_page('c341_2024_body_0212','doc_ocs_341_2024',pages([26])).
contract_source_unit('doc_ocs_341_2024',213,'20.Parágrafo Primeiro','Parágrafo Primeiro Integram o presente Contrato: Anexo I – Termo de Referência Anexo II – Proposta Anexo III – Matriz de Risco Anexo IV – Termo de Confidencialidade para Representante Legal Anexo V – Minuta de Termo de Confidencialidade para Profissionais').
contract_source_location('doc_ocs_341_2024',213,[26]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0213','CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS – Parágrafo Primeiro','Parágrafo Primeiro Integram o presente Contrato: Anexo I – Termo de Referência Anexo II – Proposta Anexo III – Matriz de Risco Anexo IV – Termo de Confidencialidade para Representante Legal Anexo V – Minuta de Termo de Confidencialidade para Profissionais').
clause_of('c341_2024_body_0213','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0213','doc_ocs_341_2024',paragraphs([213])).
contract_provenance_page('c341_2024_body_0213','doc_ocs_341_2024',pages([26])).
contract_source_unit('doc_ocs_341_2024',214,'20.Parágrafo Segundo','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
contract_source_location('doc_ocs_341_2024',214,[26]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0214','CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS – Parágrafo Segundo','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
clause_of('c341_2024_body_0214','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0214','doc_ocs_341_2024',paragraphs([214])).
contract_provenance_page('c341_2024_body_0214','doc_ocs_341_2024',pages([26])).
contract_source_unit('doc_ocs_341_2024',215,'21.cap','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento. As folhas deste contrato foram conferidas por Juliane Fonseca e Silva, advogada do BNDES, OAB/RJ n.º 195.994, por autorização do representante legal que o assina. _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES _____________________________________________________________________ SYSTEM MANAGER TECNOLOGIA E INFORMÁTICA LTDA Testemunhas: __________________________________ __________________________________').
contract_source_location('doc_ocs_341_2024',215,[26]).
contract_clause('contrato_ocs_341_2024','c341_2024_body_0215','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento. As folhas deste contrato foram conferidas por Juliane Fonseca e Silva, advogada do BNDES, OAB/RJ n.º 195.994, por autorização do representante legal que o assina. _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES _____________________________________________________________________ SYSTEM MANAGER TECNOLOGIA E INFORMÁTICA LTDA Testemunhas: __________________________________ __________________________________').
clause_of('c341_2024_body_0215','contrato_ocs_341_2024').
contract_provenance('c341_2024_body_0215','doc_ocs_341_2024',paragraphs([215])).
contract_provenance_page('c341_2024_body_0215','doc_ocs_341_2024',pages([26])).
et_document_link('et_ocs_341_2024','contrato_ocs_341_2024','c341_2024_body_0002').
et_source_paragraph('et_ocs_341_2024',1,'ANEXO I - TERMO DE REFERÊNCIA (“ESPECIFICAÇÕES TÉCNICAS”)').
et_source_item('et_ocs_341_2024',1,'preamble').
et_source_location('et_ocs_341_2024',1,pages([27])).
contract_clause('contrato_ocs_341_2024','c341_2024_et_0001','Anexo I – título','ANEXO I - TERMO DE REFERÊNCIA (“ESPECIFICAÇÕES TÉCNICAS”)').
clause_of('c341_2024_et_0001','contrato_ocs_341_2024').
et_provenance('c341_2024_et_0001','et_ocs_341_2024',paragraphs([1])).
et_provenance_page('c341_2024_et_0001','et_ocs_341_2024',pages([27])).
et_specification('et_ocs_341_2024',1,'rhel7_extended_lifecycle_support','documented_item','ANEXO I - TERMO DE REFERÊNCIA (“ESPECIFICAÇÕES TÉCNICAS”)').
et_source_paragraph('et_ocs_341_2024',2,'1. OBJETO').
et_source_item('et_ocs_341_2024',2,'1').
et_source_location('et_ocs_341_2024',2,pages([27])).
contract_clause('contrato_ocs_341_2024','c341_2024_et_0002','Anexo I – item 1','1. OBJETO').
clause_of('c341_2024_et_0002','contrato_ocs_341_2024').
et_provenance('c341_2024_et_0002','et_ocs_341_2024',paragraphs([2])).
et_provenance_page('c341_2024_et_0002','et_ocs_341_2024',pages([27])).
et_specification('et_ocs_341_2024',2,'rhel7_extended_lifecycle_support','documented_item','1. OBJETO').
et_source_paragraph('et_ocs_341_2024',3,'1.1. Contratação de serviço de suporte estendido de ciclo de vida do sistema operacional Red Hat Enterprise Linux (RHEL) versão 7, nas quantidades e especificações descritas na tabela a seguir: Item Código Tipo de Subscrição Qtd').
et_source_item('et_ocs_341_2024',3,'1.1').
et_source_location('et_ocs_341_2024',3,pages([27])).
contract_clause('contrato_ocs_341_2024','c341_2024_et_0003','Anexo I – item 1.1','1.1. Contratação de serviço de suporte estendido de ciclo de vida do sistema operacional Red Hat Enterprise Linux (RHEL) versão 7, nas quantidades e especificações descritas na tabela a seguir: Item Código Tipo de Subscrição Qtd').
clause_of('c341_2024_et_0003','contrato_ocs_341_2024').
et_provenance('c341_2024_et_0003','et_ocs_341_2024',paragraphs([3])).
et_provenance_page('c341_2024_et_0003','et_ocs_341_2024',pages([27])).
et_specification('et_ocs_341_2024',3,'rhel7_extended_lifecycle_support','documented_item','1.1. Contratação de serviço de suporte estendido de ciclo de vida do sistema operacional Red Hat Enterprise Linux (RHEL) versão 7, nas quantidades e especificações descritas na tabela a seguir: Item Código Tipo de Subscrição Qtd').
contract_clause('contrato_ocs_341_2024','c341_2024_norm_0024','Anexo I – item 1.1','1.1. Contratação de serviço de suporte estendido de ciclo de vida do sistema operacional Red Hat Enterprise Linux (RHEL) versão 7, nas quantidades e especificações descritas na tabela a seguir: Item Código Tipo de Subscrição Qtd').
clause_of('c341_2024_norm_0024','contrato_ocs_341_2024').
et_provenance('c341_2024_norm_0024','et_ocs_341_2024',paragraphs([3])).
et_provenance_page('c341_2024_norm_0024','et_ocs_341_2024',pages([27])).
document_unit_parent('c341_2024_norm_0024','c341_2024_et_0003').
et_legal_relation('c341_2024_norm_0024','duty_to_act','c341_2024_provider','provide_technical_support','none','general').
et_action_target('c341_2024_norm_0024','provide_technical_support','customer_systems').
et_clause_scope('c341_2024_norm_0024','general').
instance_of('c341_2024_lm_0024','duty_to_act').
instance_of('c341_2024_lm_0024','hsp_burden_or_lack').
legal_moment_source('c341_2024_lm_0024','c341_2024_norm_0024').
legal_moment_bearer('c341_2024_lm_0024','c341_2024_provider').
legal_moment_action('c341_2024_lm_0024','provide_technical_support').
legal_moment_condition('c341_2024_lm_0024','none').
legal_moment_part_of_agreement('c341_2024_lm_0024','contrato_ocs_341_2024').
legal_relation_instance('c341_2024_norm_0024','duty_to_act','c341_2024_provider','provide_technical_support').
et_source_paragraph('et_ocs_341_2024',4,'1.1.1. RH00271 RHEL Extended Lifecycle Support – (Unlimited Guests)').
et_source_item('et_ocs_341_2024',4,'1.1.1').
et_source_location('et_ocs_341_2024',4,pages([27])).
contract_clause('contrato_ocs_341_2024','c341_2024_et_0004','Anexo I – item 1.1.1','1.1.1. RH00271 RHEL Extended Lifecycle Support – (Unlimited Guests)').
clause_of('c341_2024_et_0004','contrato_ocs_341_2024').
et_provenance('c341_2024_et_0004','et_ocs_341_2024',paragraphs([4])).
et_provenance_page('c341_2024_et_0004','et_ocs_341_2024',pages([27])).
et_specification('et_ocs_341_2024',4,'rhel7_extended_lifecycle_support','documented_item','1.1.1. RH00271 RHEL Extended Lifecycle Support – (Unlimited Guests)').
et_source_paragraph('et_ocs_341_2024',5,'1.1.2. RH00270 RHEL Extended Lifecycle Support – (Physical/virtual Nodes)').
et_source_item('et_ocs_341_2024',5,'1.1.2').
et_source_location('et_ocs_341_2024',5,pages([27])).
contract_clause('contrato_ocs_341_2024','c341_2024_et_0005','Anexo I – item 1.1.2','1.1.2. RH00270 RHEL Extended Lifecycle Support – (Physical/virtual Nodes)').
clause_of('c341_2024_et_0005','contrato_ocs_341_2024').
et_provenance('c341_2024_et_0005','et_ocs_341_2024',paragraphs([5])).
et_provenance_page('c341_2024_et_0005','et_ocs_341_2024',pages([27])).
et_specification('et_ocs_341_2024',5,'rhel7_extended_lifecycle_support','documented_item','1.1.2. RH00270 RHEL Extended Lifecycle Support – (Physical/virtual Nodes)').
et_source_paragraph('et_ocs_341_2024',6,'2. DESCRIÇÃO DO OBJETO').
et_source_item('et_ocs_341_2024',6,'2').
et_source_location('et_ocs_341_2024',6,pages([27])).
contract_clause('contrato_ocs_341_2024','c341_2024_et_0006','Anexo I – item 2','2. DESCRIÇÃO DO OBJETO').
clause_of('c341_2024_et_0006','contrato_ocs_341_2024').
et_provenance('c341_2024_et_0006','et_ocs_341_2024',paragraphs([6])).
et_provenance_page('c341_2024_et_0006','et_ocs_341_2024',pages([27])).
et_specification('et_ocs_341_2024',6,'rhel7_extended_lifecycle_support','documented_item','2. DESCRIÇÃO DO OBJETO').
et_source_paragraph('et_ocs_341_2024',7,'2.1. O serviço de suporte estendido ao ciclo de vida deve prover suporte ao sistema operacional RHEL versão 7 para as licenças do tipo Virtual Datacenter (Unlimited Guests) e Physical/virtual Nodes nas modalidades Standard e Premium instalados em arquitetura x86 (64 bit).').
et_source_item('et_ocs_341_2024',7,'2.1').
et_source_location('et_ocs_341_2024',7,pages([27])).
contract_clause('contrato_ocs_341_2024','c341_2024_et_0007','Anexo I – item 2.1','2.1. O serviço de suporte estendido ao ciclo de vida deve prover suporte ao sistema operacional RHEL versão 7 para as licenças do tipo Virtual Datacenter (Unlimited Guests) e Physical/virtual Nodes nas modalidades Standard e Premium instalados em arquitetura x86 (64 bit).').
clause_of('c341_2024_et_0007','contrato_ocs_341_2024').
et_provenance('c341_2024_et_0007','et_ocs_341_2024',paragraphs([7])).
et_provenance_page('c341_2024_et_0007','et_ocs_341_2024',pages([27])).
et_specification('et_ocs_341_2024',7,'rhel7_extended_lifecycle_support','documented_item','2.1. O serviço de suporte estendido ao ciclo de vida deve prover suporte ao sistema operacional RHEL versão 7 para as licenças do tipo Virtual Datacenter (Unlimited Guests) e Physical/virtual Nodes nas modalidades Standard e Premium instalados em arquitetura x86 (64 bit).').
contract_clause('contrato_ocs_341_2024','c341_2024_norm_0025','Anexo I – item 2.1','2.1. O serviço de suporte estendido ao ciclo de vida deve prover suporte ao sistema operacional RHEL versão 7 para as licenças do tipo Virtual Datacenter (Unlimited Guests) e Physical/virtual Nodes nas modalidades Standard e Premium instalados em arquitetura x86 (64 bit).').
clause_of('c341_2024_norm_0025','contrato_ocs_341_2024').
et_provenance('c341_2024_norm_0025','et_ocs_341_2024',paragraphs([7])).
et_provenance_page('c341_2024_norm_0025','et_ocs_341_2024',pages([27])).
document_unit_parent('c341_2024_norm_0025','c341_2024_et_0007').
action_type('provide_extended_lifecycle_support').
action_label('provide_extended_lifecycle_support','provide extended lifecycle support').
et_legal_relation('c341_2024_norm_0025','duty_to_act','c341_2024_provider','provide_extended_lifecycle_support','none','general').
et_action_target('c341_2024_norm_0025','provide_extended_lifecycle_support','customer_rhel7_operating_system').
et_clause_scope('c341_2024_norm_0025','general').
instance_of('c341_2024_lm_0025','duty_to_act').
instance_of('c341_2024_lm_0025','hsp_burden_or_lack').
legal_moment_source('c341_2024_lm_0025','c341_2024_norm_0025').
legal_moment_bearer('c341_2024_lm_0025','c341_2024_provider').
legal_moment_action('c341_2024_lm_0025','provide_extended_lifecycle_support').
legal_moment_condition('c341_2024_lm_0025','none').
legal_moment_part_of_agreement('c341_2024_lm_0025','contrato_ocs_341_2024').
legal_relation_instance('c341_2024_norm_0025','duty_to_act','c341_2024_provider','provide_extended_lifecycle_support').
et_source_paragraph('et_ocs_341_2024',8,'2.2. O serviço também inclui suporte ao RHEL for SAP Solutions, aos Add-ons High Availability e Resilient Storage.').
et_source_item('et_ocs_341_2024',8,'2.2').
et_source_location('et_ocs_341_2024',8,pages([27])).
contract_clause('contrato_ocs_341_2024','c341_2024_et_0008','Anexo I – item 2.2','2.2. O serviço também inclui suporte ao RHEL for SAP Solutions, aos Add-ons High Availability e Resilient Storage.').
clause_of('c341_2024_et_0008','contrato_ocs_341_2024').
et_provenance('c341_2024_et_0008','et_ocs_341_2024',paragraphs([8])).
et_provenance_page('c341_2024_et_0008','et_ocs_341_2024',pages([27])).
et_specification('et_ocs_341_2024',8,'rhel7_extended_lifecycle_support','documented_item','2.2. O serviço também inclui suporte ao RHEL for SAP Solutions, aos Add-ons High Availability e Resilient Storage.').
contract_clause('contrato_ocs_341_2024','c341_2024_norm_0026','Anexo I – item 2.2','2.2. O serviço também inclui suporte ao RHEL for SAP Solutions, aos Add-ons High Availability e Resilient Storage.').
clause_of('c341_2024_norm_0026','contrato_ocs_341_2024').
et_provenance('c341_2024_norm_0026','et_ocs_341_2024',paragraphs([8])).
et_provenance_page('c341_2024_norm_0026','et_ocs_341_2024',pages([27])).
document_unit_parent('c341_2024_norm_0026','c341_2024_et_0008').
action_type('provide_support_for_rhel_sap_high_availability_and_resilient_storage').
action_label('provide_support_for_rhel_sap_high_availability_and_resilient_storage','provide support for rhel sap high availability and resilient storage').
et_legal_relation('c341_2024_norm_0026','duty_to_act','c341_2024_provider','provide_support_for_rhel_sap_high_availability_and_resilient_storage','none','general').
et_action_target('c341_2024_norm_0026','provide_support_for_rhel_sap_high_availability_and_resilient_storage','customer_rhel7_operating_system').
et_clause_scope('c341_2024_norm_0026','general').
instance_of('c341_2024_lm_0026','duty_to_act').
instance_of('c341_2024_lm_0026','hsp_burden_or_lack').
legal_moment_source('c341_2024_lm_0026','c341_2024_norm_0026').
legal_moment_bearer('c341_2024_lm_0026','c341_2024_provider').
legal_moment_action('c341_2024_lm_0026','provide_support_for_rhel_sap_high_availability_and_resilient_storage').
legal_moment_condition('c341_2024_lm_0026','none').
legal_moment_part_of_agreement('c341_2024_lm_0026','contrato_ocs_341_2024').
legal_relation_instance('c341_2024_norm_0026','duty_to_act','c341_2024_provider','provide_support_for_rhel_sap_high_availability_and_resilient_storage').
et_source_paragraph('et_ocs_341_2024',9,'2.3. O serviço contempla correções de segurança (CVEs) críticas e importantes, correção de erros urgentes (bug fixes) minimamente para os pacotes: bind, bash, chrony, grub2, grubby, glibc, gnutls, httpd, kernel, libgcrypt, libvirt, nss, openssh, openssl, python 2.7, qemu-kvm, rpm, sudo, systemd, wget, yum.').
et_source_item('et_ocs_341_2024',9,'2.3').
et_source_location('et_ocs_341_2024',9,pages([27])).
contract_clause('contrato_ocs_341_2024','c341_2024_et_0009','Anexo I – item 2.3','2.3. O serviço contempla correções de segurança (CVEs) críticas e importantes, correção de erros urgentes (bug fixes) minimamente para os pacotes: bind, bash, chrony, grub2, grubby, glibc, gnutls, httpd, kernel, libgcrypt, libvirt, nss, openssh, openssl, python 2.7, qemu-kvm, rpm, sudo, systemd, wget, yum.').
clause_of('c341_2024_et_0009','contrato_ocs_341_2024').
et_provenance('c341_2024_et_0009','et_ocs_341_2024',paragraphs([9])).
et_provenance_page('c341_2024_et_0009','et_ocs_341_2024',pages([27])).
et_specification('et_ocs_341_2024',9,'rhel7_extended_lifecycle_support','documented_item','2.3. O serviço contempla correções de segurança (CVEs) críticas e importantes, correção de erros urgentes (bug fixes) minimamente para os pacotes: bind, bash, chrony, grub2, grubby, glibc, gnutls, httpd, kernel, libgcrypt, libvirt, nss, openssh, openssl, python 2.7, qemu-kvm, rpm, sudo, systemd, wget, yum.').
contract_clause('contrato_ocs_341_2024','c341_2024_norm_0027','Anexo I – item 2.3','2.3. O serviço contempla correções de segurança (CVEs) críticas e importantes, correção de erros urgentes (bug fixes) minimamente para os pacotes: bind, bash, chrony, grub2, grubby, glibc, gnutls, httpd, kernel, libgcrypt, libvirt, nss, openssh, openssl, python 2.7, qemu-kvm, rpm, sudo, systemd, wget, yum.').
clause_of('c341_2024_norm_0027','contrato_ocs_341_2024').
et_provenance('c341_2024_norm_0027','et_ocs_341_2024',paragraphs([9])).
et_provenance_page('c341_2024_norm_0027','et_ocs_341_2024',pages([27])).
document_unit_parent('c341_2024_norm_0027','c341_2024_et_0009').
action_type('provide_critical_and_important_security_fixes_and_urgent_bug_fixes').
action_label('provide_critical_and_important_security_fixes_and_urgent_bug_fixes','provide critical and important security fixes and urgent bug fixes').
et_legal_relation('c341_2024_norm_0027','duty_to_act','c341_2024_provider','provide_critical_and_important_security_fixes_and_urgent_bug_fixes','none','general').
et_action_target('c341_2024_norm_0027','provide_critical_and_important_security_fixes_and_urgent_bug_fixes','customer_rhel7_software').
et_clause_scope('c341_2024_norm_0027','general').
instance_of('c341_2024_lm_0027','duty_to_act').
instance_of('c341_2024_lm_0027','hsp_burden_or_lack').
legal_moment_source('c341_2024_lm_0027','c341_2024_norm_0027').
legal_moment_bearer('c341_2024_lm_0027','c341_2024_provider').
legal_moment_action('c341_2024_lm_0027','provide_critical_and_important_security_fixes_and_urgent_bug_fixes').
legal_moment_condition('c341_2024_lm_0027','none').
legal_moment_part_of_agreement('c341_2024_lm_0027','contrato_ocs_341_2024').
legal_relation_instance('c341_2024_norm_0027','duty_to_act','c341_2024_provider','provide_critical_and_important_security_fixes_and_urgent_bug_fixes').
et_source_paragraph('et_ocs_341_2024',10,'2.4. O serviço de suporte estendido ao ciclo de vida é um add-on, ou seja, adiciona as funcionalidades descritas anteriormente às subscrições de RHEL já contratadas pelo BNDES.').
et_source_item('et_ocs_341_2024',10,'2.4').
et_source_location('et_ocs_341_2024',10,pages([27])).
contract_clause('contrato_ocs_341_2024','c341_2024_et_0010','Anexo I – item 2.4','2.4. O serviço de suporte estendido ao ciclo de vida é um add-on, ou seja, adiciona as funcionalidades descritas anteriormente às subscrições de RHEL já contratadas pelo BNDES.').
clause_of('c341_2024_et_0010','contrato_ocs_341_2024').
et_provenance('c341_2024_et_0010','et_ocs_341_2024',paragraphs([10])).
et_provenance_page('c341_2024_et_0010','et_ocs_341_2024',pages([27])).
et_specification('et_ocs_341_2024',10,'rhel7_extended_lifecycle_support','documented_item','2.4. O serviço de suporte estendido ao ciclo de vida é um add-on, ou seja, adiciona as funcionalidades descritas anteriormente às subscrições de RHEL já contratadas pelo BNDES.').
et_source_paragraph('et_ocs_341_2024',11,'2.5. Caso as condições do serviço sejam alteradas, o escopo e os produtos por ele contemplados definidos na tabela do subitem 1.1 não deverão ser prejudicados, devendo a CONTRATADA comunicar ao BNDES, preservando os direitos decorrentes da relação contratual firmada com base na presente Especificação Técnica.').
et_source_item('et_ocs_341_2024',11,'2.5').
et_source_location('et_ocs_341_2024',11,pages([27])).
contract_clause('contrato_ocs_341_2024','c341_2024_et_0011','Anexo I – item 2.5','2.5. Caso as condições do serviço sejam alteradas, o escopo e os produtos por ele contemplados definidos na tabela do subitem 1.1 não deverão ser prejudicados, devendo a CONTRATADA comunicar ao BNDES, preservando os direitos decorrentes da relação contratual firmada com base na presente Especificação Técnica.').
clause_of('c341_2024_et_0011','contrato_ocs_341_2024').
et_provenance('c341_2024_et_0011','et_ocs_341_2024',paragraphs([11])).
et_provenance_page('c341_2024_et_0011','et_ocs_341_2024',pages([27])).
et_specification('et_ocs_341_2024',11,'rhel7_extended_lifecycle_support','documented_item','2.5. Caso as condições do serviço sejam alteradas, o escopo e os produtos por ele contemplados definidos na tabela do subitem 1.1 não deverão ser prejudicados, devendo a CONTRATADA comunicar ao BNDES, preservando os direitos decorrentes da relação contratual firmada com base na presente Especificação Técnica.').
contract_clause('contrato_ocs_341_2024','c341_2024_norm_0028','Anexo I – item 2.5','2.5. Caso as condições do serviço sejam alteradas, o escopo e os produtos por ele contemplados definidos na tabela do subitem 1.1 não deverão ser prejudicados, devendo a CONTRATADA comunicar ao BNDES, preservando os direitos decorrentes da relação contratual firmada com base na presente Especificação Técnica.').
clause_of('c341_2024_norm_0028','contrato_ocs_341_2024').
et_provenance('c341_2024_norm_0028','et_ocs_341_2024',paragraphs([11])).
et_provenance_page('c341_2024_norm_0028','et_ocs_341_2024',pages([27])).
document_unit_parent('c341_2024_norm_0028','c341_2024_et_0011').
action_type('notify_customer_of_service_changes_and_preserve_contracted_scope').
action_label('notify_customer_of_service_changes_and_preserve_contracted_scope','notify customer of service changes and preserve contracted scope').
et_legal_relation('c341_2024_norm_0028','duty_to_act','c341_2024_provider','notify_customer_of_service_changes_and_preserve_contracted_scope','if_service_conditions_change','general').
et_action_target('c341_2024_norm_0028','notify_customer_of_service_changes_and_preserve_contracted_scope','customer_rhel7_operating_system').
et_clause_scope('c341_2024_norm_0028','general').
instance_of('c341_2024_lm_0028','duty_to_act').
instance_of('c341_2024_lm_0028','hsp_burden_or_lack').
legal_moment_source('c341_2024_lm_0028','c341_2024_norm_0028').
legal_moment_bearer('c341_2024_lm_0028','c341_2024_provider').
legal_moment_action('c341_2024_lm_0028','notify_customer_of_service_changes_and_preserve_contracted_scope').
legal_moment_condition('c341_2024_lm_0028','if_service_conditions_change').
legal_moment_part_of_agreement('c341_2024_lm_0028','contrato_ocs_341_2024').
et_source_paragraph('et_ocs_341_2024',12,'3. VIGÊNCIA E PRAZOS E CONDIÇÕES DE ENTREGA').
et_source_item('et_ocs_341_2024',12,'3').
et_source_location('et_ocs_341_2024',12,pages([27])).
contract_clause('contrato_ocs_341_2024','c341_2024_et_0012','Anexo I – item 3','3. VIGÊNCIA E PRAZOS E CONDIÇÕES DE ENTREGA').
clause_of('c341_2024_et_0012','contrato_ocs_341_2024').
et_provenance('c341_2024_et_0012','et_ocs_341_2024',paragraphs([12])).
et_provenance_page('c341_2024_et_0012','et_ocs_341_2024',pages([27])).
et_specification('et_ocs_341_2024',12,'rhel7_extended_lifecycle_support','documented_item','3. VIGÊNCIA E PRAZOS E CONDIÇÕES DE ENTREGA').
et_source_paragraph('et_ocs_341_2024',13,'3.1. A vigência do Contrato será de 12 (doze) meses a contar da data de sua assinatura, prorrogável até o limite de 36 (trinta e seis) meses.').
et_source_item('et_ocs_341_2024',13,'3.1').
et_source_location('et_ocs_341_2024',13,pages([27])).
contract_clause('contrato_ocs_341_2024','c341_2024_et_0013','Anexo I – item 3.1','3.1. A vigência do Contrato será de 12 (doze) meses a contar da data de sua assinatura, prorrogável até o limite de 36 (trinta e seis) meses.').
clause_of('c341_2024_et_0013','contrato_ocs_341_2024').
et_provenance('c341_2024_et_0013','et_ocs_341_2024',paragraphs([13])).
et_provenance_page('c341_2024_et_0013','et_ocs_341_2024',pages([27])).
et_specification('et_ocs_341_2024',13,'rhel7_extended_lifecycle_support','documented_item','3.1. A vigência do Contrato será de 12 (doze) meses a contar da data de sua assinatura, prorrogável até o limite de 36 (trinta e seis) meses.').
et_source_paragraph('et_ocs_341_2024',14,'3.2. A CONTRATADA deve ativar o serviço junto à Red Hat em até 10 dias corridos, contados da solicitação do BNDES.').
et_source_item('et_ocs_341_2024',14,'3.2').
et_source_location('et_ocs_341_2024',14,pages([28])).
contract_clause('contrato_ocs_341_2024','c341_2024_et_0014','Anexo I – item 3.2','3.2. A CONTRATADA deve ativar o serviço junto à Red Hat em até 10 dias corridos, contados da solicitação do BNDES.').
clause_of('c341_2024_et_0014','contrato_ocs_341_2024').
et_provenance('c341_2024_et_0014','et_ocs_341_2024',paragraphs([14])).
et_provenance_page('c341_2024_et_0014','et_ocs_341_2024',pages([28])).
et_specification('et_ocs_341_2024',14,'rhel7_extended_lifecycle_support','documented_item','3.2. A CONTRATADA deve ativar o serviço junto à Red Hat em até 10 dias corridos, contados da solicitação do BNDES.').
contract_clause('contrato_ocs_341_2024','c341_2024_norm_0029','Anexo I – item 3.2','3.2. A CONTRATADA deve ativar o serviço junto à Red Hat em até 10 dias corridos, contados da solicitação do BNDES.').
clause_of('c341_2024_norm_0029','contrato_ocs_341_2024').
et_provenance('c341_2024_norm_0029','et_ocs_341_2024',paragraphs([14])).
et_provenance_page('c341_2024_norm_0029','et_ocs_341_2024',pages([28])).
document_unit_parent('c341_2024_norm_0029','c341_2024_et_0014').
action_type('activate_extended_support_with_manufacturer').
action_label('activate_extended_support_with_manufacturer','activate extended support with manufacturer').
et_legal_relation('c341_2024_norm_0029','duty_to_act','c341_2024_provider','activate_extended_support_with_manufacturer','upon_customer_request','general').
et_action_target('c341_2024_norm_0029','activate_extended_support_with_manufacturer','customer_rhel7_support_subscription').
et_clause_scope('c341_2024_norm_0029','general').
instance_of('c341_2024_lm_0029','duty_to_act').
instance_of('c341_2024_lm_0029','hsp_burden_or_lack').
legal_moment_source('c341_2024_lm_0029','c341_2024_norm_0029').
legal_moment_bearer('c341_2024_lm_0029','c341_2024_provider').
legal_moment_action('c341_2024_lm_0029','activate_extended_support_with_manufacturer').
legal_moment_condition('c341_2024_lm_0029','upon_customer_request').
legal_moment_part_of_agreement('c341_2024_lm_0029','contrato_ocs_341_2024').
et_source_paragraph('et_ocs_341_2024',15,'3.3. Após a comprovação da ativação do serviço de suporte estendido a Comissão de Recebimento emitirá o Termo de Recebimento Provisório referente às quantidades ativadas. A Comissão de Recebimento terá o prazo de até 10 (dez) dias corridos após emissão do Termo de Recebimento Provisório, para verificação da adequação da solução aos critérios definidos nestas Especificações Técnicas, podendo solicitar à CONTRATADA as correções que se fizerem necessárias. Após a verificação da conformidade do serviço, será emitido o Termo de Recebimento Definitivo referente as quantidades ativadas.').
et_source_item('et_ocs_341_2024',15,'3.3').
et_source_location('et_ocs_341_2024',15,pages([28])).
contract_clause('contrato_ocs_341_2024','c341_2024_et_0015','Anexo I – item 3.3','3.3. Após a comprovação da ativação do serviço de suporte estendido a Comissão de Recebimento emitirá o Termo de Recebimento Provisório referente às quantidades ativadas. A Comissão de Recebimento terá o prazo de até 10 (dez) dias corridos após emissão do Termo de Recebimento Provisório, para verificação da adequação da solução aos critérios definidos nestas Especificações Técnicas, podendo solicitar à CONTRATADA as correções que se fizerem necessárias. Após a verificação da conformidade do serviço, será emitido o Termo de Recebimento Definitivo referente as quantidades ativadas.').
clause_of('c341_2024_et_0015','contrato_ocs_341_2024').
et_provenance('c341_2024_et_0015','et_ocs_341_2024',paragraphs([15])).
et_provenance_page('c341_2024_et_0015','et_ocs_341_2024',pages([28])).
et_specification('et_ocs_341_2024',15,'rhel7_extended_lifecycle_support','documented_item','3.3. Após a comprovação da ativação do serviço de suporte estendido a Comissão de Recebimento emitirá o Termo de Recebimento Provisório referente às quantidades ativadas. A Comissão de Recebimento terá o prazo de até 10 (dez) dias corridos após emissão do Termo de Recebimento Provisório, para verificação da adequação da solução aos critérios definidos nestas Especificações Técnicas, podendo solicitar à CONTRATADA as correções que se fizerem necessárias. Após a verificação da conformidade do serviço, será emitido o Termo de Recebimento Definitivo referente as quantidades ativadas.').
contract_clause('contrato_ocs_341_2024','c341_2024_norm_0030','Anexo I – item 3.3','3.3. Após a comprovação da ativação do serviço de suporte estendido a Comissão de Recebimento emitirá o Termo de Recebimento Provisório referente às quantidades ativadas. A Comissão de Recebimento terá o prazo de até 10 (dez) dias corridos após emissão do Termo de Recebimento Provisório, para verificação da adequação da solução aos critérios definidos nestas Especificações Técnicas, podendo solicitar à CONTRATADA as correções que se fizerem necessárias. Após a verificação da conformidade do serviço, será emitido o Termo de Recebimento Definitivo referente as quantidades ativadas.').
clause_of('c341_2024_norm_0030','contrato_ocs_341_2024').
et_provenance('c341_2024_norm_0030','et_ocs_341_2024',paragraphs([15])).
et_provenance_page('c341_2024_norm_0030','et_ocs_341_2024',pages([28])).
document_unit_parent('c341_2024_norm_0030','c341_2024_et_0015').
action_type('issue_provisional_acceptance_after_activation_proof').
action_label('issue_provisional_acceptance_after_activation_proof','issue provisional acceptance after activation proof').
et_legal_relation('c341_2024_norm_0030','duty_to_act','c341_2024_customer','issue_provisional_acceptance_after_activation_proof','after_activation_proof','general').
et_action_target('c341_2024_norm_0030','issue_provisional_acceptance_after_activation_proof','contracted_scope').
et_clause_scope('c341_2024_norm_0030','general').
instance_of('c341_2024_lm_0030','duty_to_act').
instance_of('c341_2024_lm_0030','sc_burden_or_lack').
legal_moment_source('c341_2024_lm_0030','c341_2024_norm_0030').
legal_moment_bearer('c341_2024_lm_0030','c341_2024_customer').
legal_moment_action('c341_2024_lm_0030','issue_provisional_acceptance_after_activation_proof').
legal_moment_condition('c341_2024_lm_0030','after_activation_proof').
legal_moment_part_of_agreement('c341_2024_lm_0030','contrato_ocs_341_2024').
contract_clause('contrato_ocs_341_2024','c341_2024_norm_0031','Anexo I – item 3.3','3.3. Após a comprovação da ativação do serviço de suporte estendido a Comissão de Recebimento emitirá o Termo de Recebimento Provisório referente às quantidades ativadas. A Comissão de Recebimento terá o prazo de até 10 (dez) dias corridos após emissão do Termo de Recebimento Provisório, para verificação da adequação da solução aos critérios definidos nestas Especificações Técnicas, podendo solicitar à CONTRATADA as correções que se fizerem necessárias. Após a verificação da conformidade do serviço, será emitido o Termo de Recebimento Definitivo referente as quantidades ativadas.').
clause_of('c341_2024_norm_0031','contrato_ocs_341_2024').
et_provenance('c341_2024_norm_0031','et_ocs_341_2024',paragraphs([15])).
et_provenance_page('c341_2024_norm_0031','et_ocs_341_2024',pages([28])).
document_unit_parent('c341_2024_norm_0031','c341_2024_et_0015').
action_type('verify_conformity').
action_label('verify_conformity','verify conformity').
et_legal_relation('c341_2024_norm_0031','duty_to_act','c341_2024_customer','verify_conformity','after_provisional_acceptance','general').
et_action_target('c341_2024_norm_0031','verify_conformity','contracted_scope').
et_clause_scope('c341_2024_norm_0031','general').
instance_of('c341_2024_lm_0031','duty_to_act').
instance_of('c341_2024_lm_0031','sc_burden_or_lack').
legal_moment_source('c341_2024_lm_0031','c341_2024_norm_0031').
legal_moment_bearer('c341_2024_lm_0031','c341_2024_customer').
legal_moment_action('c341_2024_lm_0031','verify_conformity').
legal_moment_condition('c341_2024_lm_0031','after_provisional_acceptance').
legal_moment_part_of_agreement('c341_2024_lm_0031','contrato_ocs_341_2024').
contract_clause('contrato_ocs_341_2024','c341_2024_norm_0032','Anexo I – item 3.3','3.3. Após a comprovação da ativação do serviço de suporte estendido a Comissão de Recebimento emitirá o Termo de Recebimento Provisório referente às quantidades ativadas. A Comissão de Recebimento terá o prazo de até 10 (dez) dias corridos após emissão do Termo de Recebimento Provisório, para verificação da adequação da solução aos critérios definidos nestas Especificações Técnicas, podendo solicitar à CONTRATADA as correções que se fizerem necessárias. Após a verificação da conformidade do serviço, será emitido o Termo de Recebimento Definitivo referente as quantidades ativadas.').
clause_of('c341_2024_norm_0032','contrato_ocs_341_2024').
et_provenance('c341_2024_norm_0032','et_ocs_341_2024',paragraphs([15])).
et_provenance_page('c341_2024_norm_0032','et_ocs_341_2024',pages([28])).
document_unit_parent('c341_2024_norm_0032','c341_2024_et_0015').
action_type('request_corrections').
action_label('request_corrections','request corrections').
et_legal_relation('c341_2024_norm_0032','permission_to_act','c341_2024_customer','request_corrections','if_nonconformity_found','general').
et_action_target('c341_2024_norm_0032','request_corrections','contracted_scope').
et_clause_scope('c341_2024_norm_0032','general').
instance_of('c341_2024_lm_0032','permission_to_act').
instance_of('c341_2024_lm_0032','sc_entitlement').
legal_moment_source('c341_2024_lm_0032','c341_2024_norm_0032').
legal_moment_bearer('c341_2024_lm_0032','c341_2024_customer').
legal_moment_action('c341_2024_lm_0032','request_corrections').
legal_moment_condition('c341_2024_lm_0032','if_nonconformity_found').
legal_moment_part_of_agreement('c341_2024_lm_0032','contrato_ocs_341_2024').
et_source_paragraph('et_ocs_341_2024',16,'3.3.1. Em caso de prorrogação contratual, esta comprovação deverá ser emitida a cada período de renovação anual do serviço de suporte estendido ao ciclo de vida do sistema operacional RHEL.').
et_source_item('et_ocs_341_2024',16,'3.3.1').
et_source_location('et_ocs_341_2024',16,pages([28])).
contract_clause('contrato_ocs_341_2024','c341_2024_et_0016','Anexo I – item 3.3.1','3.3.1. Em caso de prorrogação contratual, esta comprovação deverá ser emitida a cada período de renovação anual do serviço de suporte estendido ao ciclo de vida do sistema operacional RHEL.').
clause_of('c341_2024_et_0016','contrato_ocs_341_2024').
et_provenance('c341_2024_et_0016','et_ocs_341_2024',paragraphs([16])).
et_provenance_page('c341_2024_et_0016','et_ocs_341_2024',pages([28])).
et_specification('et_ocs_341_2024',16,'rhel7_extended_lifecycle_support','documented_item','3.3.1. Em caso de prorrogação contratual, esta comprovação deverá ser emitida a cada período de renovação anual do serviço de suporte estendido ao ciclo de vida do sistema operacional RHEL.').
contract_clause('contrato_ocs_341_2024','c341_2024_norm_0033','Anexo I – item 3.3.1','3.3.1. Em caso de prorrogação contratual, esta comprovação deverá ser emitida a cada período de renovação anual do serviço de suporte estendido ao ciclo de vida do sistema operacional RHEL.').
clause_of('c341_2024_norm_0033','contrato_ocs_341_2024').
et_provenance('c341_2024_norm_0033','et_ocs_341_2024',paragraphs([16])).
et_provenance_page('c341_2024_norm_0033','et_ocs_341_2024',pages([28])).
document_unit_parent('c341_2024_norm_0033','c341_2024_et_0016').
action_type('provide_service_activation_proof').
action_label('provide_service_activation_proof','provide service activation proof').
et_legal_relation('c341_2024_norm_0033','duty_to_act','c341_2024_provider','provide_service_activation_proof','if_contract_renewed','general').
et_action_target('c341_2024_norm_0033','provide_service_activation_proof','customer_rhel7_support_subscription').
et_clause_scope('c341_2024_norm_0033','general').
instance_of('c341_2024_lm_0033','duty_to_act').
instance_of('c341_2024_lm_0033','hsp_burden_or_lack').
legal_moment_source('c341_2024_lm_0033','c341_2024_norm_0033').
legal_moment_bearer('c341_2024_lm_0033','c341_2024_provider').
legal_moment_action('c341_2024_lm_0033','provide_service_activation_proof').
legal_moment_condition('c341_2024_lm_0033','if_contract_renewed').
legal_moment_part_of_agreement('c341_2024_lm_0033','contrato_ocs_341_2024').
et_source_paragraph('et_ocs_341_2024',17,'4. CONDIÇÕES DE PAGAMENTO').
et_source_item('et_ocs_341_2024',17,'4').
et_source_location('et_ocs_341_2024',17,pages([28])).
contract_clause('contrato_ocs_341_2024','c341_2024_et_0017','Anexo I – item 4','4. CONDIÇÕES DE PAGAMENTO').
clause_of('c341_2024_et_0017','contrato_ocs_341_2024').
et_provenance('c341_2024_et_0017','et_ocs_341_2024',paragraphs([17])).
et_provenance_page('c341_2024_et_0017','et_ocs_341_2024',pages([28])).
et_specification('et_ocs_341_2024',17,'rhel7_extended_lifecycle_support','documented_item','4. CONDIÇÕES DE PAGAMENTO').
et_source_paragraph('et_ocs_341_2024',18,'4.1. O BNDES efetuará o pagamento referente aos serviços de suporte estendido ao ciclo de vida do sistema operacional RHEL em uma parcela anual, mediante comprovação de que a CONTRATADA firmou o serviço junto à fabricante em favor do BNDES para prestação dos 12 meses de contrato, após emissão de Termo de Recebimento Definitivo emitido pelo BNDES.').
et_source_item('et_ocs_341_2024',18,'4.1').
et_source_location('et_ocs_341_2024',18,pages([28])).
contract_clause('contrato_ocs_341_2024','c341_2024_et_0018','Anexo I – item 4.1','4.1. O BNDES efetuará o pagamento referente aos serviços de suporte estendido ao ciclo de vida do sistema operacional RHEL em uma parcela anual, mediante comprovação de que a CONTRATADA firmou o serviço junto à fabricante em favor do BNDES para prestação dos 12 meses de contrato, após emissão de Termo de Recebimento Definitivo emitido pelo BNDES.').
clause_of('c341_2024_et_0018','contrato_ocs_341_2024').
et_provenance('c341_2024_et_0018','et_ocs_341_2024',paragraphs([18])).
et_provenance_page('c341_2024_et_0018','et_ocs_341_2024',pages([28])).
et_specification('et_ocs_341_2024',18,'rhel7_extended_lifecycle_support','documented_item','4.1. O BNDES efetuará o pagamento referente aos serviços de suporte estendido ao ciclo de vida do sistema operacional RHEL em uma parcela anual, mediante comprovação de que a CONTRATADA firmou o serviço junto à fabricante em favor do BNDES para prestação dos 12 meses de contrato, após emissão de Termo de Recebimento Definitivo emitido pelo BNDES.').
contract_clause('contrato_ocs_341_2024','c341_2024_norm_0034','Anexo I – item 4.1','4.1. O BNDES efetuará o pagamento referente aos serviços de suporte estendido ao ciclo de vida do sistema operacional RHEL em uma parcela anual, mediante comprovação de que a CONTRATADA firmou o serviço junto à fabricante em favor do BNDES para prestação dos 12 meses de contrato, após emissão de Termo de Recebimento Definitivo emitido pelo BNDES.').
clause_of('c341_2024_norm_0034','contrato_ocs_341_2024').
et_provenance('c341_2024_norm_0034','et_ocs_341_2024',paragraphs([18])).
et_provenance_page('c341_2024_norm_0034','et_ocs_341_2024',pages([28])).
document_unit_parent('c341_2024_norm_0034','c341_2024_et_0018').
action_type('pay_annual_installment').
action_label('pay_annual_installment','pay annual installment').
et_legal_relation('c341_2024_norm_0034','duty_to_act','c341_2024_customer','pay_annual_installment','after_support_proof_and_definitive_acceptance','general').
et_action_target('c341_2024_norm_0034','pay_annual_installment','contract_price').
et_clause_scope('c341_2024_norm_0034','general').
instance_of('c341_2024_lm_0034','duty_to_act').
instance_of('c341_2024_lm_0034','sc_burden_or_lack').
legal_moment_source('c341_2024_lm_0034','c341_2024_norm_0034').
legal_moment_bearer('c341_2024_lm_0034','c341_2024_customer').
legal_moment_action('c341_2024_lm_0034','pay_annual_installment').
legal_moment_condition('c341_2024_lm_0034','after_support_proof_and_definitive_acceptance').
legal_moment_part_of_agreement('c341_2024_lm_0034','contrato_ocs_341_2024').
et_source_paragraph('et_ocs_341_2024',19,'4.2. O pagamento a ser efetuado em favor da CONTRATADA estará sujeito, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pela CONTRATADA.').
et_source_item('et_ocs_341_2024',19,'4.2').
et_source_location('et_ocs_341_2024',19,pages([28])).
contract_clause('contrato_ocs_341_2024','c341_2024_et_0019','Anexo I – item 4.2','4.2. O pagamento a ser efetuado em favor da CONTRATADA estará sujeito, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pela CONTRATADA.').
clause_of('c341_2024_et_0019','contrato_ocs_341_2024').
et_provenance('c341_2024_et_0019','et_ocs_341_2024',paragraphs([19])).
et_provenance_page('c341_2024_et_0019','et_ocs_341_2024',pages([28])).
et_specification('et_ocs_341_2024',19,'rhel7_extended_lifecycle_support','documented_item','4.2. O pagamento a ser efetuado em favor da CONTRATADA estará sujeito, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pela CONTRATADA.').
et_source_paragraph('et_ocs_341_2024',20,'4.3. Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pela CONTRATADA.').
et_source_item('et_ocs_341_2024',20,'4.3').
et_source_location('et_ocs_341_2024',20,pages([28])).
contract_clause('contrato_ocs_341_2024','c341_2024_et_0020','Anexo I – item 4.3','4.3. Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pela CONTRATADA.').
clause_of('c341_2024_et_0020','contrato_ocs_341_2024').
et_provenance('c341_2024_et_0020','et_ocs_341_2024',paragraphs([20])).
et_provenance_page('c341_2024_et_0020','et_ocs_341_2024',pages([28])).
et_specification('et_ocs_341_2024',20,'rhel7_extended_lifecycle_support','documented_item','4.3. Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pela CONTRATADA.').
contract_clause('contrato_ocs_341_2024','c341_2024_norm_0035','Anexo I – item 4.3','4.3. Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pela CONTRATADA.').
clause_of('c341_2024_norm_0035','contrato_ocs_341_2024').
et_provenance('c341_2024_norm_0035','et_ocs_341_2024',paragraphs([20])).
et_provenance_page('c341_2024_norm_0035','et_ocs_341_2024',pages([28])).
document_unit_parent('c341_2024_norm_0035','c341_2024_et_0020').
action_type('deduct_fines_and_indemnification_from_payment').
action_label('deduct_fines_and_indemnification_from_payment','deduct fines and indemnification from payment').
et_legal_relation('c341_2024_norm_0035','permission_to_act','c341_2024_customer','deduct_fines_and_indemnification_from_payment','if_applicable','general').
et_action_target('c341_2024_norm_0035','deduct_fines_and_indemnification_from_payment','contract_price').
et_clause_scope('c341_2024_norm_0035','general').
instance_of('c341_2024_lm_0035','permission_to_act').
instance_of('c341_2024_lm_0035','sc_entitlement').
legal_moment_source('c341_2024_lm_0035','c341_2024_norm_0035').
legal_moment_bearer('c341_2024_lm_0035','c341_2024_customer').
legal_moment_action('c341_2024_lm_0035','deduct_fines_and_indemnification_from_payment').
legal_moment_condition('c341_2024_lm_0035','if_applicable').
legal_moment_part_of_agreement('c341_2024_lm_0035','contrato_ocs_341_2024').
et_source_paragraph('et_ocs_341_2024',21,'5. PENALIDADES').
et_source_item('et_ocs_341_2024',21,'5').
et_source_location('et_ocs_341_2024',21,pages([28])).
contract_clause('contrato_ocs_341_2024','c341_2024_et_0021','Anexo I – item 5','5. PENALIDADES').
clause_of('c341_2024_et_0021','contrato_ocs_341_2024').
et_provenance('c341_2024_et_0021','et_ocs_341_2024',paragraphs([21])).
et_provenance_page('c341_2024_et_0021','et_ocs_341_2024',pages([28])).
et_specification('et_ocs_341_2024',21,'rhel7_extended_lifecycle_support','documented_item','5. PENALIDADES').
et_source_paragraph('et_ocs_341_2024',22,'5.1. Em descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer obrigações contratuais e/ou legais, sem motivo justificado, a CONTRATADA ficará sujeita às seguintes penalidades:').
et_source_item('et_ocs_341_2024',22,'5.1').
et_source_location('et_ocs_341_2024',22,pages([28])).
contract_clause('contrato_ocs_341_2024','c341_2024_et_0022','Anexo I – item 5.1','5.1. Em descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer obrigações contratuais e/ou legais, sem motivo justificado, a CONTRATADA ficará sujeita às seguintes penalidades:').
clause_of('c341_2024_et_0022','contrato_ocs_341_2024').
et_provenance('c341_2024_et_0022','et_ocs_341_2024',paragraphs([22])).
et_provenance_page('c341_2024_et_0022','et_ocs_341_2024',pages([28])).
et_specification('et_ocs_341_2024',22,'rhel7_extended_lifecycle_support','documented_item','5.1. Em descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer obrigações contratuais e/ou legais, sem motivo justificado, a CONTRATADA ficará sujeita às seguintes penalidades:').
et_source_paragraph('et_ocs_341_2024',23,'5.1.1. Advertência;').
et_source_item('et_ocs_341_2024',23,'5.1.1').
et_source_location('et_ocs_341_2024',23,pages([28])).
contract_clause('contrato_ocs_341_2024','c341_2024_et_0023','Anexo I – item 5.1.1','5.1.1. Advertência;').
clause_of('c341_2024_et_0023','contrato_ocs_341_2024').
et_provenance('c341_2024_et_0023','et_ocs_341_2024',paragraphs([23])).
et_provenance_page('c341_2024_et_0023','et_ocs_341_2024',pages([28])).
et_specification('et_ocs_341_2024',23,'rhel7_extended_lifecycle_support','documented_item','5.1.1. Advertência;').
et_source_paragraph('et_ocs_341_2024',24,'5.1.2. Multa de até 0,1% por dia corrido de atraso na ativação do serviço de extensão de ciclo de vida do suporte ao sistema operacional RHEL, aplicada sobre o valor da parcela contratual descumprida, limitada a 10% do valor global do contrato.').
et_source_item('et_ocs_341_2024',24,'5.1.2').
et_source_location('et_ocs_341_2024',24,pages([29])).
contract_clause('contrato_ocs_341_2024','c341_2024_et_0024','Anexo I – item 5.1.2','5.1.2. Multa de até 0,1% por dia corrido de atraso na ativação do serviço de extensão de ciclo de vida do suporte ao sistema operacional RHEL, aplicada sobre o valor da parcela contratual descumprida, limitada a 10% do valor global do contrato.').
clause_of('c341_2024_et_0024','contrato_ocs_341_2024').
et_provenance('c341_2024_et_0024','et_ocs_341_2024',paragraphs([24])).
et_provenance_page('c341_2024_et_0024','et_ocs_341_2024',pages([29])).
et_specification('et_ocs_341_2024',24,'rhel7_extended_lifecycle_support','documented_item','5.1.2. Multa de até 0,1% por dia corrido de atraso na ativação do serviço de extensão de ciclo de vida do suporte ao sistema operacional RHEL, aplicada sobre o valor da parcela contratual descumprida, limitada a 10% do valor global do contrato.').
et_source_paragraph('et_ocs_341_2024',25,'5.1.3. Multa de até 10%, apurada de acordo com a gravidade da infração, incidente sobre o valor global do Contrato; e').
et_source_item('et_ocs_341_2024',25,'5.1.3').
et_source_location('et_ocs_341_2024',25,pages([29])).
contract_clause('contrato_ocs_341_2024','c341_2024_et_0025','Anexo I – item 5.1.3','5.1.3. Multa de até 10%, apurada de acordo com a gravidade da infração, incidente sobre o valor global do Contrato; e').
clause_of('c341_2024_et_0025','contrato_ocs_341_2024').
et_provenance('c341_2024_et_0025','et_ocs_341_2024',paragraphs([25])).
et_provenance_page('c341_2024_et_0025','et_ocs_341_2024',pages([29])).
et_specification('et_ocs_341_2024',25,'rhel7_extended_lifecycle_support','documented_item','5.1.3. Multa de até 10%, apurada de acordo com a gravidade da infração, incidente sobre o valor global do Contrato; e').
et_source_paragraph('et_ocs_341_2024',26,'5.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a dois anos, apurado em razão da natureza e gravidade da infração cometida.').
et_source_item('et_ocs_341_2024',26,'5.1.4').
et_source_location('et_ocs_341_2024',26,pages([29])).
contract_clause('contrato_ocs_341_2024','c341_2024_et_0026','Anexo I – item 5.1.4','5.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a dois anos, apurado em razão da natureza e gravidade da infração cometida.').
clause_of('c341_2024_et_0026','contrato_ocs_341_2024').
et_provenance('c341_2024_et_0026','et_ocs_341_2024',paragraphs([26])).
et_provenance_page('c341_2024_et_0026','et_ocs_341_2024',pages([29])).
et_specification('et_ocs_341_2024',26,'rhel7_extended_lifecycle_support','documented_item','5.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a dois anos, apurado em razão da natureza e gravidade da infração cometida.').
et_source_paragraph('et_ocs_341_2024',27,'5.2. O valor da multa poderá ser descontado da Nota Fiscal/fatura ou de crédito existente em favor do BNDES em relação à CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei.').
et_source_item('et_ocs_341_2024',27,'5.2').
et_source_location('et_ocs_341_2024',27,pages([29])).
contract_clause('contrato_ocs_341_2024','c341_2024_et_0027','Anexo I – item 5.2','5.2. O valor da multa poderá ser descontado da Nota Fiscal/fatura ou de crédito existente em favor do BNDES em relação à CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei.').
clause_of('c341_2024_et_0027','contrato_ocs_341_2024').
et_provenance('c341_2024_et_0027','et_ocs_341_2024',paragraphs([27])).
et_provenance_page('c341_2024_et_0027','et_ocs_341_2024',pages([29])).
et_specification('et_ocs_341_2024',27,'rhel7_extended_lifecycle_support','documented_item','5.2. O valor da multa poderá ser descontado da Nota Fiscal/fatura ou de crédito existente em favor do BNDES em relação à CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei.').
et_source_paragraph('et_ocs_341_2024',28,'5.3. Em qualquer hipótese de aplicação de sanções serão assegurados à CONTRATADA o contraditório e a ampla defesa.').
et_source_item('et_ocs_341_2024',28,'5.3').
et_source_location('et_ocs_341_2024',28,pages([29])).
contract_clause('contrato_ocs_341_2024','c341_2024_et_0028','Anexo I – item 5.3','5.3. Em qualquer hipótese de aplicação de sanções serão assegurados à CONTRATADA o contraditório e a ampla defesa.').
clause_of('c341_2024_et_0028','contrato_ocs_341_2024').
et_provenance('c341_2024_et_0028','et_ocs_341_2024',paragraphs([28])).
et_provenance_page('c341_2024_et_0028','et_ocs_341_2024',pages([29])).
et_specification('et_ocs_341_2024',28,'rhel7_extended_lifecycle_support','documented_item','5.3. Em qualquer hipótese de aplicação de sanções serão assegurados à CONTRATADA o contraditório e a ampla defesa.').
contract_clause('contrato_ocs_341_2024','c341_2024_norm_0036','Anexo I – item 5.3','5.3. Em qualquer hipótese de aplicação de sanções serão assegurados à CONTRATADA o contraditório e a ampla defesa.').
clause_of('c341_2024_norm_0036','contrato_ocs_341_2024').
et_provenance('c341_2024_norm_0036','et_ocs_341_2024',paragraphs([28])).
et_provenance_page('c341_2024_norm_0036','et_ocs_341_2024',pages([29])).
document_unit_parent('c341_2024_norm_0036','c341_2024_et_0028').
action_type('ensure_adversarial_proceeding_and_full_defense').
action_label('ensure_adversarial_proceeding_and_full_defense','ensure adversarial proceeding and full defense').
et_legal_relation('c341_2024_norm_0036','duty_to_act','c341_2024_customer','ensure_adversarial_proceeding_and_full_defense','if_sanction_applied','general').
et_action_target('c341_2024_norm_0036','ensure_adversarial_proceeding_and_full_defense','sanctions_proceeding').
et_clause_scope('c341_2024_norm_0036','general').
instance_of('c341_2024_lm_0036','duty_to_act').
instance_of('c341_2024_lm_0036','sc_burden_or_lack').
legal_moment_source('c341_2024_lm_0036','c341_2024_norm_0036').
legal_moment_bearer('c341_2024_lm_0036','c341_2024_customer').
legal_moment_action('c341_2024_lm_0036','ensure_adversarial_proceeding_and_full_defense').
legal_moment_condition('c341_2024_lm_0036','if_sanction_applied').
legal_moment_part_of_agreement('c341_2024_lm_0036','contrato_ocs_341_2024').
et_source_paragraph('et_ocs_341_2024',29,'5.4. O total das multas aplicadas não poderá exceder a 30% do valor global do contrato.').
et_source_item('et_ocs_341_2024',29,'5.4').
et_source_location('et_ocs_341_2024',29,pages([29])).
contract_clause('contrato_ocs_341_2024','c341_2024_et_0029','Anexo I – item 5.4','5.4. O total das multas aplicadas não poderá exceder a 30% do valor global do contrato.').
clause_of('c341_2024_et_0029','contrato_ocs_341_2024').
et_provenance('c341_2024_et_0029','et_ocs_341_2024',paragraphs([29])).
et_provenance_page('c341_2024_et_0029','et_ocs_341_2024',pages([29])).
et_specification('et_ocs_341_2024',29,'rhel7_extended_lifecycle_support','documented_item','5.4. O total das multas aplicadas não poderá exceder a 30% do valor global do contrato.').
et_source_paragraph('et_ocs_341_2024',30,'5.5. A aplicação das sanções previstas não impede a extinção do Contrato pelo BNDES nas hipóteses legalmente previstas e conforme estabelecido naquele instrumento.').
et_source_item('et_ocs_341_2024',30,'5.5').
et_source_location('et_ocs_341_2024',30,pages([29])).
contract_clause('contrato_ocs_341_2024','c341_2024_et_0030','Anexo I – item 5.5','5.5. A aplicação das sanções previstas não impede a extinção do Contrato pelo BNDES nas hipóteses legalmente previstas e conforme estabelecido naquele instrumento.').
clause_of('c341_2024_et_0030','contrato_ocs_341_2024').
et_provenance('c341_2024_et_0030','et_ocs_341_2024',paragraphs([30])).
et_provenance_page('c341_2024_et_0030','et_ocs_341_2024',pages([29])).
et_specification('et_ocs_341_2024',30,'rhel7_extended_lifecycle_support','documented_item','5.5. A aplicação das sanções previstas não impede a extinção do Contrato pelo BNDES nas hipóteses legalmente previstas e conforme estabelecido naquele instrumento.').
et_source_paragraph('et_ocs_341_2024',31,'6. REAJUSTE').
et_source_item('et_ocs_341_2024',31,'6').
et_source_location('et_ocs_341_2024',31,pages([29])).
contract_clause('contrato_ocs_341_2024','c341_2024_et_0031','Anexo I – item 6','6. REAJUSTE').
clause_of('c341_2024_et_0031','contrato_ocs_341_2024').
et_provenance('c341_2024_et_0031','et_ocs_341_2024',paragraphs([31])).
et_provenance_page('c341_2024_et_0031','et_ocs_341_2024',pages([29])).
et_specification('et_ocs_341_2024',31,'rhel7_extended_lifecycle_support','documented_item','6. REAJUSTE').
et_source_paragraph('et_ocs_341_2024',32,'6.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo.').
et_source_item('et_ocs_341_2024',32,'6.1').
et_source_location('et_ocs_341_2024',32,pages([29])).
contract_clause('contrato_ocs_341_2024','c341_2024_et_0032','Anexo I – item 6.1','6.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo.').
clause_of('c341_2024_et_0032','contrato_ocs_341_2024').
et_provenance('c341_2024_et_0032','et_ocs_341_2024',paragraphs([32])).
et_provenance_page('c341_2024_et_0032','et_ocs_341_2024',pages([29])).
et_specification('et_ocs_341_2024',32,'rhel7_extended_lifecycle_support','documented_item','6.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo.').
et_source_paragraph('et_ocs_341_2024',33,'7. DOCUMENTAÇÃO PARA ACEITAÇÃO DA PROPOSTA DE PREÇO Item Código Tipo de Subscrição Qtd Valor Valor Total Anual Unitário Anual RHEL Extended RH0027 1 Lifecycle Support – 17 Unlimited Guests (A0) (A = 52 x A0) RHEL Extended RH0027 2 Lifecycle Support – 17 Physical/virtual Nodes (B0) (B = 17 x B0) Valor Global (12 meses) (T = A+B)').
et_source_item('et_ocs_341_2024',33,'7').
et_source_location('et_ocs_341_2024',33,pages([29,30])).
et_tender_requirement('et_ocs_341_2024',33,'7. DOCUMENTAÇÃO PARA ACEITAÇÃO DA PROPOSTA DE PREÇO Item Código Tipo de Subscrição Qtd Valor Valor Total Anual Unitário Anual RHEL Extended RH0027 1 Lifecycle Support – 17 Unlimited Guests (A0) (A = 52 x A0) RHEL Extended RH0027 2 Lifecycle Support – 17 Physical/virtual Nodes (B0) (B = 17 x B0) Valor Global (12 meses) (T = A+B)').
et_source_paragraph('et_ocs_341_2024',34,'8. DOCUMENTAÇÃO PARA ACEITAÇÃO DA PROPOSTA DE PREÇO').
et_source_item('et_ocs_341_2024',34,'8').
et_source_location('et_ocs_341_2024',34,pages([30])).
et_tender_requirement('et_ocs_341_2024',34,'8. DOCUMENTAÇÃO PARA ACEITAÇÃO DA PROPOSTA DE PREÇO').
et_source_paragraph('et_ocs_341_2024',35,'8.1. Os Licitantes deverão apresentar Planilha de Preços, observando o modelo a seguir, contendo valores unitários anuais e totais.').
et_source_item('et_ocs_341_2024',35,'8.1').
et_source_location('et_ocs_341_2024',35,pages([30])).
et_tender_requirement('et_ocs_341_2024',35,'8.1. Os Licitantes deverão apresentar Planilha de Preços, observando o modelo a seguir, contendo valores unitários anuais e totais.').
et_source_paragraph('et_ocs_341_2024',36,'8.2. Nos preços cotados devem estar incluídas todas as despesas com encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis, necessários ao integral cumprimento do objeto contratado.').
et_source_item('et_ocs_341_2024',36,'8.2').
et_source_location('et_ocs_341_2024',36,pages([30])).
et_tender_requirement('et_ocs_341_2024',36,'8.2. Nos preços cotados devem estar incluídas todas as despesas com encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis, necessários ao integral cumprimento do objeto contratado.').
et_source_paragraph('et_ocs_341_2024',37,'8.3. Deverá ser apresentada declaração da LICITANTE VENCEDORA de que está autorizada pelo fabricante para comercializar as subscrições da solução integrante do objeto destas Especificações Técnicas, e de que não obteve vantagens comerciais junto ao fabricante (registro de oportunidade).').
et_source_item('et_ocs_341_2024',37,'8.3').
et_source_location('et_ocs_341_2024',37,pages([30])).
et_tender_requirement('et_ocs_341_2024',37,'8.3. Deverá ser apresentada declaração da LICITANTE VENCEDORA de que está autorizada pelo fabricante para comercializar as subscrições da solução integrante do objeto destas Especificações Técnicas, e de que não obteve vantagens comerciais junto ao fabricante (registro de oportunidade).').
et_source_paragraph('et_ocs_341_2024',38,'9. VALOR ESTIMADO DA LICITAÇÃO').
et_source_item('et_ocs_341_2024',38,'9').
et_source_location('et_ocs_341_2024',38,pages([30])).
et_tender_requirement('et_ocs_341_2024',38,'9. VALOR ESTIMADO DA LICITAÇÃO').
et_source_paragraph('et_ocs_341_2024',39,'9.1. O valor global máximo estimado para a contratação é de até R$ 186.319,32 (cento e oitenta e seis mil, trezentos e dezenove reais e trinta e dois centavos conforme tabela a seguir: Tipo de VALOR UNITÁRIO Código QTE. VALOR TOTAL ANUAL Subscrição ANUAL RHEL Extended Lifecycle RH00270 Support - R$ 2.769,82 17 R$ 47.086,94 Physical/virtual Nodes RHEL Extended Lifecycle RH00271 Support - R$ 8.190,14 17 R$ 139.232,38 Unlimited Guests R$ 186.319,32').
et_source_item('et_ocs_341_2024',39,'9.1').
et_source_location('et_ocs_341_2024',39,pages([30,31])).
et_tender_requirement('et_ocs_341_2024',39,'9.1. O valor global máximo estimado para a contratação é de até R$ 186.319,32 (cento e oitenta e seis mil, trezentos e dezenove reais e trinta e dois centavos conforme tabela a seguir: Tipo de VALOR UNITÁRIO Código QTE. VALOR TOTAL ANUAL Subscrição ANUAL RHEL Extended Lifecycle RH00270 Support - R$ 2.769,82 17 R$ 47.086,94 Physical/virtual Nodes RHEL Extended Lifecycle RH00271 Support - R$ 8.190,14 17 R$ 139.232,38 Unlimited Guests R$ 186.319,32').
et_source_paragraph('et_ocs_341_2024',40,'10. GARANTIA CONTRATUAL').
et_source_item('et_ocs_341_2024',40,'10').
et_source_location('et_ocs_341_2024',40,pages([31])).
contract_clause('contrato_ocs_341_2024','c341_2024_et_0040','Anexo I – item 10','10. GARANTIA CONTRATUAL').
clause_of('c341_2024_et_0040','contrato_ocs_341_2024').
et_provenance('c341_2024_et_0040','et_ocs_341_2024',paragraphs([40])).
et_provenance_page('c341_2024_et_0040','et_ocs_341_2024',pages([31])).
et_specification('et_ocs_341_2024',40,'rhel7_extended_lifecycle_support','documented_item','10. GARANTIA CONTRATUAL').
et_source_paragraph('et_ocs_341_2024',41,'10.1. A LICITANTE vencedora deverá prestar garantia contratual no valor equivalente a 5% (cinco por cento) sobre o valor do Contrato, na modalidade que vier a escolher, dentre as previstas no parágrafo primeiro do artigo 70, da Lei nº 13.303/2016, no prazo máximo de até 10 (dez) dias úteis, prorrogável por igual período, a critério do BNDES, contado a partir da convocação do BNDES.').
et_source_item('et_ocs_341_2024',41,'10.1').
et_source_location('et_ocs_341_2024',41,pages([31])).
contract_clause('contrato_ocs_341_2024','c341_2024_et_0041','Anexo I – item 10.1','10.1. A LICITANTE vencedora deverá prestar garantia contratual no valor equivalente a 5% (cinco por cento) sobre o valor do Contrato, na modalidade que vier a escolher, dentre as previstas no parágrafo primeiro do artigo 70, da Lei nº 13.303/2016, no prazo máximo de até 10 (dez) dias úteis, prorrogável por igual período, a critério do BNDES, contado a partir da convocação do BNDES.').
clause_of('c341_2024_et_0041','contrato_ocs_341_2024').
et_provenance('c341_2024_et_0041','et_ocs_341_2024',paragraphs([41])).
et_provenance_page('c341_2024_et_0041','et_ocs_341_2024',pages([31])).
et_specification('et_ocs_341_2024',41,'rhel7_extended_lifecycle_support','documented_item','10.1. A LICITANTE vencedora deverá prestar garantia contratual no valor equivalente a 5% (cinco por cento) sobre o valor do Contrato, na modalidade que vier a escolher, dentre as previstas no parágrafo primeiro do artigo 70, da Lei nº 13.303/2016, no prazo máximo de até 10 (dez) dias úteis, prorrogável por igual período, a critério do BNDES, contado a partir da convocação do BNDES.').
contract_clause('contrato_ocs_341_2024','c341_2024_norm_0037','Anexo I – item 10.1','10.1. A LICITANTE vencedora deverá prestar garantia contratual no valor equivalente a 5% (cinco por cento) sobre o valor do Contrato, na modalidade que vier a escolher, dentre as previstas no parágrafo primeiro do artigo 70, da Lei nº 13.303/2016, no prazo máximo de até 10 (dez) dias úteis, prorrogável por igual período, a critério do BNDES, contado a partir da convocação do BNDES.').
clause_of('c341_2024_norm_0037','contrato_ocs_341_2024').
et_provenance('c341_2024_norm_0037','et_ocs_341_2024',paragraphs([41])).
et_provenance_page('c341_2024_norm_0037','et_ocs_341_2024',pages([31])).
document_unit_parent('c341_2024_norm_0037','c341_2024_et_0041').
action_type('provide_contract_performance_guarantee').
action_label('provide_contract_performance_guarantee','provide contract performance guarantee').
et_legal_relation('c341_2024_norm_0037','duty_to_act','c341_2024_provider','provide_contract_performance_guarantee','following_convocation','general').
et_action_target('c341_2024_norm_0037','provide_contract_performance_guarantee','contract_performance_guarantee').
et_clause_scope('c341_2024_norm_0037','general').
instance_of('c341_2024_lm_0037','duty_to_act').
instance_of('c341_2024_lm_0037','hsp_burden_or_lack').
legal_moment_source('c341_2024_lm_0037','c341_2024_norm_0037').
legal_moment_bearer('c341_2024_lm_0037','c341_2024_provider').
legal_moment_action('c341_2024_lm_0037','provide_contract_performance_guarantee').
legal_moment_condition('c341_2024_lm_0037','following_convocation').
legal_moment_part_of_agreement('c341_2024_lm_0037','contrato_ocs_341_2024').
contract_annex('contrato_ocs_341_2024',1,'Termo de Referência / Especificações Técnicas',pages(27,31),'onboarded').
contract_annex('contrato_ocs_341_2024',2,'Proposta',pages(32,34),'supplementary_onboarding').
onboarding_scope('doc_ocs_341_2024',pages(32,34),'commercial_proposal').
annex_document_status('contrato_ocs_341_2024',2,'executed_contract_annex').
annex_source_unit('doc_ocs_341_2024',2,'pagina_32',[32],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO II – PROPOSTA 32').
annex_source_unit('doc_ocs_341_2024',2,'pagina_33',[33],'& SMANAGER 2 DRIVING BUSINESS INNOVATION PROPOSTA PREGAO ELETRONICO N° 023/2024 - BNDES LICITANTE: System Manager Tecnologia e Informatica Ltda, CNPJ: 10.858.890/0001-20 ENDERECO: Rua Pamplona, 145-Sala-507-Jardim Paulista-Sao Paulo-SP-Cep:n°01405-000 TELE MAIL: SE Osmanacer@tec.br RE seNTANTE LEGAL: Leandro Jacinto da Silva NACIONALIDADE: Brasileiro ESTADO CIVIL: P mpresario FUNCAO NA SOCIEDADE: Diretor Comercial R CP aT a . i ESTABELECIMENTOS VINCULADOS A EXECUCAO CONTRATUAL (MATRIZI/FILIAL): RAZAO SOCIAL: System Manager Tecnologia em Informatica Itda CNPJ: 10.858.890/0001-20 ENDERECO: rua Pamplona, 145 — Sala 507 Descri¢ao do objeto ofertado: Contratagao de servico de suporte estendido de ciclo de vida do sistema operacional Red Hat Enterprise Linux (RHEL) versao 7. versao 7. A System Manager Tecnologia em informatica Itda, declara ter ciéncia e aceitar todas as exigéncias do Edital do Pregao em referéncia, bem como todas as condi¢ées de execucao do objeto, propondo sua execucao pelo valor global de R$ 183.940,00 (Cento e Oitenta e Trés Mil, Novecentos e Quarenta Reais) Valor Cédigo tipo de Subscrigao unitario |Valor Total Anual Anual RHEL Extended Lifecycle Support Pos fm] Pees [ir| ree oa reso] RHEL Extend Lifecycle Support - Declara ainda, conforme disposto no Anexo | da Instruc¢ao Normativa SGD/ME n° 01/2019, ba seada no Acérdao n° 2.569/2018 do Plenario do TCU, a nao ocorréncia de registro de oportu nidade, em atenc¢4o a garantia dos principios da isonomia e da sele¢do da proposta mais van tajosa.').
annex_source_unit('doc_ocs_341_2024',2,'pagina_34',[34],'& SMANAGER : DRIVING BUSINESS INNOVATION Declara, outrossim, que o valor proposto inclui todas as despesas e custos, diretos e indiretos (tias como tributos, encargos sociais e trabalhistas, contribuicdes, transporte, viagens, seguro e insumos), necessarios ao cumprimento integral do objeto. Por fim, 0 licitante System Manager Tecnologia em Informatica Itda informa que a validade da presente proposta é de 60 (sessenta) dias. LEANDRO__ Assinado de forma digital JACINTO DA jxtnnooa Ce | SILVA Dados: 2024.10.01 | | 16:40:31 -03''00° Leandro Jacinto da Silva Le RC: CF a Tel:').
contract_annex('contrato_ocs_341_2024',3,'Matriz de Riscos',pages(35,37),'supplementary_onboarding').
onboarding_scope('doc_ocs_341_2024',pages(35,37),'risk_matrix').
annex_document_status('contrato_ocs_341_2024',3,'executed_contract_annex').
annex_source_unit('doc_ocs_341_2024',3,'pagina_35',[35],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO III – MATRIZ DE RISCOS A. Riscos atinentes ao tempo da execução Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Atraso na execução do objeto Período sem cobertura dos 01. Diligência da Contratada contratual por culpa da serviços de suporte e na execução contratual. Contratada. orientação técnica e 02. O pagamento referente aplicação de penalidades. ao período de 1 ano só é efetuado após a comprovação da ativação do serviço de atualização e suporte técnico no sistema de licenciamento do fabricante. Fatos retardadores ou Período sem cobertura dos 01. Planejamento impeditivos da execução do serviços de suporte e empresarial. Contrato próprios do risco orientação técnica. ordinário da atividade empresarial ou da execução. Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Atraso na execução do objeto Período sem cobertura dos 01. Cumprimento pelo contratual por culpa do serviços de suporte e BNDES das atividades BNDES. orientação técnica. necessárias a regular execução contratual. 02. O pagamento só é iniciado após o início da comprovação da prestação do serviço. Fatos retardadores ou Aumento do custo do produto 01. Revisão de preço. impeditivos da execução do e/ou do serviço. 35').
annex_source_unit('doc_ocs_341_2024',3,'pagina_36',[36],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Descrição Consequência Medidas Mitigadoras Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. B. Riscos da Atividade Empresarial Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Alteração de enquadramento Aumento ou diminuição do 01. Planejamento tributário. tributário, em razão do lucro da Contratada. resultado ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária. Variação da inflação. Aumento do custo do produto 01. Reajuste pelo ICTI. e/ou do serviço. Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Perda da condição de Período sem cobertura dos 01. Negociação com parceira comercial do serviços de suporte e fabricante para manter a fabricante por parte da orientação técnica. prestação do serviço. Contratada. 02. Convocação do segundo colocado no certame. 36').
annex_source_unit('doc_ocs_341_2024',3,'pagina_37',[37],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Descrição Consequência Medidas Mitigadoras Alterações no modelo de Possível redução no número 01. Negociação com comercialização e prestação de incidentes que podem ser fabricante para se adequar do serviço pela fabricante. abertos e eventual aumento ao novo modelo. do custo para prestação do serviço. C. Riscos Técnicos e Operacionais Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Impossibilidade de instalação Problemas na operação do 01. Mapeamento de de atualização e/ou correção software. customizações e fornecida nos termos dos planejamento na serviços de suporte, em implementação de melhorias decorrência de customização do software. realizada pelo BNDES e/ou terceiro a seu serviço. D. Riscos Tributários e Fiscais Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Responsabilização do Débito ou crédito tributário ou 01. Ressarcimento, pela BNDES por recolhimento fiscal (não tributário). Contratada, ou retenção de indevido em valor menor ou pagamento e compensação maior que o necessário, ou com valores a esta devidos, ainda de ausência de da quantia despendida pelo recolhimento, quando devido, BNDES. sem que haja culpa do BNDES. 37').
contract_annex('contrato_ocs_341_2024',4,'Termo de Confidencialidade para Representante Legal',pages(38,41),'supplementary_onboarding').
onboarding_scope('doc_ocs_341_2024',pages(38,41),'representative_confidentiality_term').
annex_source_unit('doc_ocs_341_2024',4,'pagina_38',[38],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO IV – TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS PARA CONTRATOS ADMINISTRATIVOS SYSTEM MANAGER TECNOLOGIA E INFORMÁTICA LTDA, com sede na Rua Pamplona, 145 Sala – 507 – Jardim Paulista – São Paulo/SP – CEP: 01405-000, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 10.858.890/0001-20, por intermédio de seu representante legal Leandro Jacinto da Silva, RG: 23.001.329-6 CPF:163.233.068-75, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 341/2024, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; 38').
annex_source_unit('doc_ocs_341_2024',4,'pagina_39',[39],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do Contrato OCS nº 341/2024. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 341/2024, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 341/2024, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não 39').
annex_source_unit('doc_ocs_341_2024',4,'pagina_40',[40],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 utilizar qualquer informação sigilosa ou confidencial, dado pessoal a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 341/2024, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais que tiver acesso em razão de seu relacionamento com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e 40').
annex_source_unit('doc_ocs_341_2024',4,'pagina_41',[41],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA NONA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 341/2024. DE ACORDO, RESPONSÁVEL 41').
contract_annex('contrato_ocs_341_2024',5,'Minuta de Termo de Confidencialidade para Profissionais',pages(42,45),'supplementary_onboarding').
onboarding_scope('doc_ocs_341_2024',pages(42,45),'professional_confidentiality_template').
annex_source_unit('doc_ocs_341_2024',5,'pagina_42',[42],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO V - MINUTA DE TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS PARA PROFISSIONAIS (identificação – Nome e CPF) , doravante designado simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 341/2024, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO SISTEMA BNDES; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; 42').
annex_source_unit('doc_ocs_341_2024',5,'pagina_43',[43],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 341/2024. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 341/2024, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 341/2024, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial e dados pessoais a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. 43').
annex_source_unit('doc_ocs_341_2024',5,'pagina_44',[44],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais a que tiver acesso em razão do Contrato OCS nº 341/2024, com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, as EMPRESAS DO SISTEMA BNDES, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. 44').
annex_source_unit('doc_ocs_341_2024',5,'pagina_45',[45],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº 341/2024, e abrangem as informações presentes e futuras. DE ACORDO, Rio de Janeiro, de de 2024 RESPONSÁVEL 45').
contract_risk_allocation('contrato_ocs_341_2024','c341_2024_risk_35_102','Risco atinente ao tempo da execução','Atraso na execução do objeto contratual por culpa da Contratada.','Período sem cobertura dos serviços de suporte e orientação técnica e aplicação de penalidades.','01. Diligência da Contratada na execução contratual. 02. O pagamento referente ao período de 1 ano só é efetuado após a comprovação da ativação do serviço de atualização e suporte técnico no sistema de licenciamento do fabricante.','Contratada').
contract_risk_allocation_source('c341_2024_risk_35_102','doc_ocs_341_2024',35,102).
contract_risk_allocation('contrato_ocs_341_2024','c341_2024_risk_35_103','Risco atinente ao tempo da execução','Fatos retardadores ou impeditivos da execução do Contrato próprios do risco ordinário da atividade empresarial ou da execução.','Período sem cobertura dos serviços de suporte e orientação técnica.','01. Planejamento empresarial.','Contratada').
contract_risk_allocation_source('c341_2024_risk_35_103','doc_ocs_341_2024',35,103).
contract_risk_allocation('contrato_ocs_341_2024','c341_2024_risk_35_202','Risco atinente ao tempo da execução','Atraso na execução do objeto contratual por culpa do BNDES.','Período sem cobertura dos serviços de suporte e orientação técnica.','01. Cumprimento pelo BNDES das atividades necessárias a regular execução contratual. 02. O pagamento só é iniciado após o início da comprovação da prestação do serviço.','BNDES').
contract_risk_allocation_source('c341_2024_risk_35_202','doc_ocs_341_2024',35,202).
contract_risk_allocation('contrato_ocs_341_2024','c341_2024_risk_36_202','Risco da atividade empresarial','Alteração de enquadramento tributário, em razão do resultado ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária.','Aumento ou diminuição do lucro da Contratada.','01. Planejamento tributário.','Contratada').
contract_risk_allocation_source('c341_2024_risk_36_202','doc_ocs_341_2024',36,202).
contract_risk_allocation('contrato_ocs_341_2024','c341_2024_risk_36_203','Risco da atividade empresarial','Variação da inflação.','Aumento do custo do produto e/ou do serviço.','01. Reajuste pelo ICTI.','Contratada').
contract_risk_allocation_source('c341_2024_risk_36_203','doc_ocs_341_2024',36,203).
contract_risk_allocation('contrato_ocs_341_2024','c341_2024_risk_36_302','Risco da atividade empresarial','Perda da condição de parceira comercial do fabricante por parte da Contratada.','Período sem cobertura dos serviços de suporte e orientação técnica.','01. Negociação com fabricante para manter a prestação do serviço. 02. Convocação do segundo colocado no certame.','BNDES').
contract_risk_allocation_source('c341_2024_risk_36_302','doc_ocs_341_2024',36,302).
contract_risk_allocation('contrato_ocs_341_2024','c341_2024_risk_37_102','Risco da atividade empresarial','Alterações no modelo de comercialização e prestação do serviço pela fabricante.','Possível redução no número de incidentes que podem ser abertos e eventual aumento do custo para prestação do serviço.','01. Negociação com fabricante para se adequar ao novo modelo.','BNDES').
contract_risk_allocation_source('c341_2024_risk_37_102','doc_ocs_341_2024',37,102).
contract_risk_allocation('contrato_ocs_341_2024','c341_2024_risk_37_202','Riscos técnicos e operacionais','Impossibilidade de instalação de atualização e/ou correção fornecida nos termos dos serviços de suporte, em decorrência de customização realizada pelo BNDES e/ou terceiro a seu serviço.','Problemas na operação do software.','01. Mapeamento de customizações e planejamento na implementação de melhorias do software.','BNDES').
contract_risk_allocation_source('c341_2024_risk_37_202','doc_ocs_341_2024',37,202).
contract_risk_allocation('contrato_ocs_341_2024','c341_2024_risk_37_302','Riscos tributários e fiscais','Responsabilização do BNDES por recolhimento indevido em valor menor ou maior que o necessário, ou ainda de ausência de recolhimento, quando devido, sem que haja culpa do BNDES.','Débito ou crédito tributário ou fiscal (não tributário).','01. Ressarcimento, pela Contratada, ou retenção de pagamento e compensação com valores a esta devidos, da quantia despendida pelo BNDES.','Contratada').
contract_risk_allocation_source('c341_2024_risk_37_302','doc_ocs_341_2024',37,302).
annex_document_status('contrato_ocs_341_2024',4,'signed_representative_term_as_indicated_in_pdf').
annex_source_unit('doc_ocs_341_2024',4,'clausula_primeira',[38],'O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 341/2024, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
annex_documentary_assertion('contrato_ocs_341_2024',4,'clausula_primeira','c341_2024_provider','acknowledges_contact_with_bndes_system_private_information').
contract_clause('contrato_ocs_341_2024','c341_2024_annex_iv_clause_1','Anexo IV – Cláusula Primeira','O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 341/2024, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
clause_of('c341_2024_annex_iv_clause_1','contrato_ocs_341_2024').
annex_provenance('c341_2024_annex_iv_clause_1','doc_ocs_341_2024',4,'clausula_primeira',[38]).
contract_clause('contrato_ocs_341_2024','c341_2024_norm_0038','Anexo IV – Cláusula Primeira','O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 341/2024, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
clause_of('c341_2024_norm_0038','contrato_ocs_341_2024').
annex_provenance('c341_2024_norm_0038','doc_ocs_341_2024',4,'clausula_primeira',[38]).
document_unit_parent('c341_2024_norm_0038','c341_2024_annex_iv_clause_1').
action_type('maintain_confidentiality_of_private_bndes_system_information').
action_label('maintain_confidentiality_of_private_bndes_system_information','maintain confidentiality of private bndes system information').
annex_legal_relation('c341_2024_norm_0038','duty_to_act','c341_2024_provider','maintain_confidentiality_of_private_bndes_system_information','none','general').
annex_action_target('c341_2024_norm_0038','maintain_confidentiality_of_private_bndes_system_information','bndes_system_private_information').
instance_of('c341_2024_lm_0038','duty_to_act').
instance_of('c341_2024_lm_0038','hsp_burden_or_lack').
legal_moment_source('c341_2024_lm_0038','c341_2024_norm_0038').
legal_moment_bearer('c341_2024_lm_0038','c341_2024_provider').
legal_moment_action('c341_2024_lm_0038','maintain_confidentiality_of_private_bndes_system_information').
legal_moment_condition('c341_2024_lm_0038','none').
legal_moment_part_of_agreement('c341_2024_lm_0038','contrato_ocs_341_2024').
legal_relation_instance('c341_2024_norm_0038','duty_to_act','c341_2024_provider','maintain_confidentiality_of_private_bndes_system_information').
% Não se afirma execução de obrigações, incidência de risco ou acesso efetivo.
% Matriz de riscos: cenários legíveis selecionados; demais linhas preservadas nas páginas documentais.
