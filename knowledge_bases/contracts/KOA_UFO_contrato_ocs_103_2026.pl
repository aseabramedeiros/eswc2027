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

% === ABox: OCS 103/2026 ===
% Fonte exclusiva: documento contratual e seus anexos; TBox congelada.
% Transcrição normalizada; OCR identificado por página. Posições reificadas selecionadas, não exaustivas.
onboarding_ontology('KOA_Service_Contract_TBox.pl','e2db51bbfa979f503f3566069a1d5c7614b84c4bb88cb116a30b46b8550f9e21').
onboarding_source('doc_ocs_103_2026','Contrato_OCS_103_2026.pdf','468c6bee2d2f24ae1860dbf06d9e698a3a13c38aaeb5b3253635ce5460685772',81).
fkm_document_for_contract('doc_ocs_103_2026','contrato_ocs_103_2026').
source_page('doc_ocs_103_2026',1,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CONTRATO OCS Nº 103/2026 CONTRATO SAP Nº 4400006930 CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E VS DATA COMERCIO & DISTRIBUICAO LTDA, NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e VS DATA COMERCIO & DISTRIBUICAO LTDA, com sede na Avenida Silva Jardim, 2600, conjunto 204, condomínio New Zealand Empresarial, bairro Água Verde, Curitiba, Paraná, CEP 80.240- 020, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o nº 07.268.152/0001-19 e FILIAL na ROD. ANTONIO HEIL, 6250, KM 06 GALPAOC MODULO 38, bairro Itaipava, Itajaí, Santa Catarina, CEP 88.318-112, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o nº 07.268.152/0004-61, doravante denominado simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 008/2026 - BNDES, autorizado em 25/02/2026, por intermédio da IP ATI/DESET nº 006/2026, de 12/02/2026, conforme previsão orçamentária sob as rubricas: n° 3101700010, centro de custo nº ATI/DESET; e 3101700040, centro de custo nº CC TI1; observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes: CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto a aquisição de solução de virtualização de mídias magnéticas, Virtual Tape System (VTS), modelo IBM TS7780 (3948-VEF), para o Data Center alternativo do BNDES, contemplando a contratação dos serviços de instalação e configuração da solução, treinamento, atualização do VTS do Data Center principal, serviço 1').
source_page('doc_ocs_103_2026',2,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 de armazenamento em nuvem e assistência técnica, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 008/2026 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA SEGUNDA – VIGÊNCIA O presente Contrato terá duração de: (i) até 7 (sete) meses, a contar da data da assinatura do contrato, em relação ao Fornecimento do Hardware e Software da Solução (VTS), ao Fornecimento do Hardware e Software da Atualização do VTS do DC principal, ao Serviço de Instalação e Configuração e ao Serviço de Treinamento; e (ii) de 36 (trinta e seis) meses contados da data de emissão do Termo de Recebimento Definitivo da Instalação e Configuração, em relação aos serviços de Assistência Técnica e de Armazenamento em Nuvem, podendo ser prorrogado, mediante aditivo, por mais até 36 (trinta e seis) meses. Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato. Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual. Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando- se a assinatura do CONTRATADO Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato. 2').
source_page('doc_ocs_103_2026',3,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato. Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis. CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO O BNDES efetuará o recebimento do objeto, através do Gestor mencionado na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato. CLÁUSULA SEXTA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 3.157.800,00 (três milhões, cento e cinquenta e sete mil e oitocentos reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento. Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato. 3').
source_page('doc_ocs_103_2026',4,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis. Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO. Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato. CLÁUSULA SÉTIMA – PAGAMENTO O BNDES efetuará o pagamento referente ao objeto deste Contrato em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), observado o disposto no Anexo I (Termo de Referência) deste Instrumento. Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem. Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso. 4').
source_page('doc_ocs_103_2026',5,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento. Parágrafo Quarto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento. Parágrafo Quinto O BNDES não efetuará pagamento diretamente em favor do(s) Subcontratado(s). Parágrafo Sexto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações: I. número da Ordem de Compra/Serviço – OCS; II. número SAP do Contrato; III. número do pedido SAP, a ser informado pelo Gestor do Contrato; IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato; V. descrição detalhada do objeto executado e dos respectivos valores; VI. período de referência da execução do objeto; VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso; VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal; IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores; X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES; XI. CNPJ do tomador do serviço: 33.657.248/0001-89; 5').
source_page('doc_ocs_103_2026',6,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso; XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF; e XIV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF. Parágrafo Sétimo Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios. Parágrafo Oitavo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável. Parágrafo Nono O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento. Parágrafo Décimo Ao documento fiscal ou equivalente legal deverão ser anexados: I. certidões de regularidade fiscal exigidas na fase de habilitação; II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso; 6').
source_page('doc_ocs_103_2026',7,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado. Parágrafo Décimo Primeiro Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES. Parágrafo Décimo Segundo Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO. Parágrafo Décimo Terceiro Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação. Parágrafo Décimo Quarto No caso de inadimplemento total ou parcial do presente Contrato, o BNDES enviará e-mail ao CONTRATADO, solicitando, conforme o caso, a devolução total ou proporcional dos valores antecipados, que deverá ocorrer no prazo de até 10 (dez)dias corridos, contados da data da solicitação, sob pena de pagamento de multa de 1 % (um por cento) sobre os valores antecipados, por dia de atraso, até o limite de 30 % (trinta por cento). Parágrafo Décimo Quinto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade. 7').
source_page('doc_ocs_103_2026',8,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços. Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 17/03/2026, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento. Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte: I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador; II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado. Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, 8').
source_page('doc_ocs_103_2026',9,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES. Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que: I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços; II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços; III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar- se-á a renúncia a eventual direito ao reajuste e/ou à revisão. Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico-financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este: I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior. 9').
source_page('doc_ocs_103_2026',10,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo. CLÁUSULA NONA – MATRIZ DE RISCOS O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato. Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato. Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO. CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 157.890,00 (cento e cinquenta e sete mil e novecentos e noventa reais), equivalente a 5% (cinco por cento) sobre o valor global do contrato, que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais. I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação; II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: 10').
source_page('doc_ocs_103_2026',11,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes. III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes. Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES. Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES. 11').
source_page('doc_ocs_103_2026',12,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES. Parágrafo Quinto A garantia contratual deverá cobrir: I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento; II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral; III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes; IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato; V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO; VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva. Parágrafo Sexto Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual. Parágrafo Sétimo Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber. 12').
source_page('doc_ocs_103_2026',13,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO: I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES; II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação; III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados; IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato; V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade; VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável; VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006; VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato; IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato; X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento; XI. fornecer informações para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climático, relacionados ao objeto do contrato. 13').
source_page('doc_ocs_103_2026',14,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 XII. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal. XIII. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES; IX. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato; CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental. Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a: I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo; II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato; III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau; IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de 14').
source_page('doc_ocs_103_2026',15,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes; V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição; VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato. Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção. Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé. Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato. Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos 15').
source_page('doc_ocs_103_2026',16,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307). CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços: I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações; II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito; III. sempre que tiver acesso às informações mencionadas no inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê-las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação; IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato; V. apresentar, quando solicitado, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato. 16').
source_page('doc_ocs_103_2026',17,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que: I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular; II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO; V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, 17').
source_page('doc_ocs_103_2026',18,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação. VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados. IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais; X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais. XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas. XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais. XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e 18').
source_page('doc_ocs_103_2026',19,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada. XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal. Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados. Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato. Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato. 19').
source_page('doc_ocs_103_2026',20,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal. Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação). Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima. CLÁUSULA DÉCIMA QUINTA– OBRIGAÇÕES DO BNDES Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES: I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato; II. designar, como Gestor do Contrato, Alexandre Britto Goulart, que atualmente exerce a função de Coordenador de Serviços da ATI/DESET/GPRO, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas; III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, Daniel da Cunha Schmidt ou Douglas Magno Garcia Soares Machado; IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO; 20').
source_page('doc_ocs_103_2026',21,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto; VI. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES; VII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e VIII. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato. CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça, etnia ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e/ou de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, ou, ainda, de outros que caracterizem assédio moral ou sexual, violência contra a mulher, idoso ou pessoa com deficiência ou importem em crime contra o meio ambiente ou proveito criminoso da prostituição. Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso. Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de 21').
source_page('doc_ocs_103_2026',22,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação. CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo. Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos: I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e II. manutenção de todas as condições contratuais e requisitos de habilitação originais. Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo, por conseguinte, jus ao recebimento dos créditos dele decorrentes. Parágrafo Terceiro É admitida a subcontratação da parcela do objeto deste Contrato, conforme previsto no Anexo I - Termo de Referência, condicionada aos seguintes requisitos: I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal operação; e II. atendimento de todas as condições contratuais e requisitos para a subcontratação previstos no Edital e no Termo de Referência (Anexo I deste Contrato), cabendo ao CONTRATADO apresentar, sempre que solicitado pelo BNDES, os respectivos documentos comprobatórios. Parágrafo Quarto A subcontratação pode ser realizada com sociedades distintas e de forma simultânea, devendo, em todos os casos, ser relacionada à parcela do objeto autorizada pelo BNDES. 22').
source_page('doc_ocs_103_2026',23,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Quinto Caso o CONTRATADO opte por subcontratar o objeto deste Contrato, permanecerá como responsável perante o BNDES pela adequada execução do ajuste, sujeitando-se, inclusive, às penalidades previstas neste Contrato, na hipótese de não cumprir as obrigações ora pactuadas, ainda que por culpa da sociedade subcontratada. Parágrafo Sexto Aceita, pelo BNDES, a subcontratação, o CONTRATADO deverá apresentar os Termos de Confidencialidade, conforme minuta constante do Anexo VI (Minuta de Termo de Confidencialidade para Subcontratação) deste Contrato, assinados pelo representante legal e pelos profissionais da sociedade subcontratada envolvidos na execução dos serviços subcontratados. CLÁUSULA DÉCIMA OITAVA – PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades: I. advertência; II. multa, de acordo com o Anexo I (Termo de Referência); e III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES. 23').
source_page('doc_ocs_103_2026',24,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato. Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades. Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos. Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se-ão os termos da Lei nº 12.846/2013. Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência). Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que: I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos; II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação; III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados. CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que: I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e 24').
source_page('doc_ocs_103_2026',25,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato). Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar. Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente. Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar. CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda: I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão; II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos; III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais; IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por 25').
source_page('doc_ocs_103_2026',26,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo; V. quando for decretada a falência do CONTRATADO; VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação; VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação; VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal; IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES; X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual; XI. em razão da dissolução do CONTRATADO; e XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato. Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias. Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial. CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto. Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência do Pregão Eletrônico nº 008/2026 - BNDES Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal 26').
source_page('doc_ocs_103_2026',27,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Anexo V - Termo de Confidencialidade para Profissionais Anexo VI - Minuta de Termo de Confidencialidade para Subcontratação Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo. CLÁUSULA VIGÉSIMA SEGUNDA – FORO É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento. As folhas deste contrato foram conferidas por Márcio Oliveira da Rocha, advogado do BNDES, por autorização do representante legal que o assina. _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES _____________________________________________________________________ VS DATA COMERCIO & DISTRIBUICAO LTDA Testemunhas: _________________________________ ________________________________ 27').
source_page('doc_ocs_103_2026',28,'Classificação: Documento Controlado – Lei 12.527/11, art. 7º, 3º. Prazo da Restrição: Até a data de publicação do edital. Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET (classificação conforme OS PRESI nº 001/2015 – BNDES) ANEXO I – TERMO DE REFERÊNCIA 1. OBJETO 1.1. Aquisição de solução de virtualização de mídias magnéticas, Virtual Tape System (VTS), modelo IBM TS7780 (3948-VEF), para o Data Center alternativo do BNDES, contemplando a contratação dos serviços de instalação e configuração da solução, treinamento, atualização do VTS do Data Center principal, serviço de armazenamento em nuvem e assistência técnica, pelo prazo de 36 (trinta e seis) meses. 2. CONDIÇÕES GERAIS 2.1. A Contratada deverá atender obrigatoriamente a todo o conjunto de recursos que compõem o objeto da contratação, cujas características mínimas obrigatórias estão descritas nestas especificações técnicas. Quaisquer divergências entre as características exigidas e as ofertadas deverão ter aprovação prévia do BNDES. 2.2. O Data Center (DC) principal do BNDES fica localizada no Edifício EDSERJ, na Avenida República do Chile, no 100, Centro – Rio de Janeiro – RJ, CEP 20.031- 917. 2.3. O DC alternativo, atendido pelo serviço de colocation contratado da empresa Takoda, fica localizado na Estrada dos Bandeirantes, 10916, Vargem Pequena – Rio de Janeiro – RJ, CEP 22783-111. 2.4. Durante a vigência do CONTRATO o BNDES poderá trocar de endereço do DC alternativo dentro da Região Metropolitana do Rio de Janeiro sem prejuízo ao serviço de suporte técnico, serviço de armazenamento em nuvem, entregas, instalação ou garantia prestados pela CONTRATADA. 2.5. Caberá à CONTRATADA prover, sem ônus adicional para o BNDES, profissionais qualificados e em quantidade suficiente para realizarem todos as atividades necessárias para que todos os serviços sejam providos de forma adequada e com qualidade, zelando pela segurança deles no trabalho. 2.6. Caberá à CONTRATADA seguir todas as normas técnicas aplicáveis aos serviços prestados. 2.7. Caberá à CONTRATADA prover, sem ônus adicional para o BNDES, infraestrutura, equipamentos, ferramentas, insumos e demais materiais necessários para a prestação dos serviços, em quantidade e características Elaborado por: Revisado por: José F. Pereira / Sérgio Oddone Gedir F.M. Gonçalves Analista de Sistemas Analista de Sistemas Coordenador de Serviços ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO Matrícula 20029-2 Matrícula 10857-0 Matrícula 11816-8').
source_page('doc_ocs_103_2026',29,'Classificação: Documento Controlado – Lei 12.527/11, art. 7º, 3º. Prazo da Restrição: Até a data de publicação do edital. Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET (classificação conforme OS PRESI nº 001/2015 – BNDES) adequadas para que todos os serviços sejam providos de forma adequada e com qualidade. 2.8. Caberá à CONTRATADA fornecer, quando solicitado pelo BNDES, qualquer informação relacionada aos serviços prestados. 2.9. O BNDES poderá convocar reunião para tratar de assuntos relacionados aos serviços sempre que identificar necessidade, informando à Contratada com antecedência mínima de 1(um) dia útil: local, data, hora e pauta. A reunião poderá ser presencial ou remota, a critério do BNDES. O preposto da Contratada deverá participar da reunião. 3. DEFINIÇÕES TÉCNICAS 3.1. Capacidade Líquida de armazenamento de dados é definida como a capacidade disponível e livre para uso nas mídias consideradas, sem utilização de compressão e/ou compactação de dados. 3.1.1. Para efeito do cálculo de capacidade líquida em "bytes" deverá ser utilizada a seguinte correspondência: 1 Megabyte (MB) = 1.000.000 Bytes; 1 Gigabyte (GB) = 1.000 Megabytes; 1 Terabyte (TB) = 1.000 Gigabytes; 1 Petabyte (PB) = 1.000 Terabytes. 3.2. Host é o equipamento de processamento de dados que faz uso do subsistema de armazenamento secundário de dados, qual seja, o mainframe. 3.3. Hot Plug e hot swap são termos intercambiáveis e referem-se à característica de permitir a troca de componentes de um equipamento, com o mesmo ligado, sem a necessidade de interromper seu funcionamento normal e sem danos a sua operação ou qualquer de seus componentes. 3.4. TCP/IP é um conjunto de protocolos de comunicação em rede. 3.5. FICON (Fibre Connection) é um protocolo Fibre Channel camada 4 usado para mapear a infraestrutura e protocolo de cabeamento entre control unit e canais IBM para serviços e infraestrutura padrão de Fibre Channel. 3.6. Grid é uma rede lógica formada por dois ou mais equipamentos VTS que trabalham juntos para prover alta disponibilidade e replicação de dados entre os nós participantes. Cada equipamento VTS é um nó participante do grid. Elaborado por: Revisado por: José F. Pereira / Sérgio Oddone Gedir F.M. Gonçalves Analista de Sistemas Analista de Sistemas Coordenador de Serviços ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO Matrícula 20029-2 Matrícula 10857-0 Matrícula 11816-8').
source_page('doc_ocs_103_2026',30,'Classificação: Documento Controlado – Lei 12.527/11, art. 7º, 3º. Prazo da Restrição: Até a data de publicação do edital. Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET (classificação conforme OS PRESI nº 001/2015 – BNDES) 3.7. Nó de um grid refere-se ao papel que o VTS desempenha no grid, nó primário ou secundário. 3.8. Nó primário é onde as operações de leitura/escrita ocorrem prioritariamente, sendo o nó que o sistema operacional do mainframe (z/OS) acessa para operar o volume. 3.9. Nós secundários são os demais nós do grid que recebem copias replicadas. Servem como backup para a recuperação em caso de falha do nó primário e podem ser promovidos a nó primário em caso de falha daquele originalmente definido como tal. 3.10. Hydra é um termo usado como sinônimo de VTS. Não representa uma sigla, mas sim o codinome para arquitetura TS7700/VTS da IBM. 3.11. COS (Cloud Object Storage) é a solução de armazenamento de objetos da IBM projetada para armazenar grandes volumes de dados não estruturados (como backups, imagens, vídeos, logs, dados analíticos etc.) de forma escalável, segura e compatível com o protocolo S3 da AWS. Pode ser implantado on- premises ou em nuvem IBM Cloud. 3.12. Protocolo S3 refere-se à interface de programação de aplicações (API) utilizada para se comunicar com sistemas de armazenamento em nuvem compatíveis com o Amazon S3 (Simple Storage Service), da AWS. 3.13. On-Premises é o modelo de processamento e o armazenamento de dados onde todos os recursos de TI, incluindo hardware, software, bancos de dados e aplicações — são hospedados, operados e administrados nas dependências da própria instituição, e não em nuvem pública ou de terceiros. 4. AMBIENTE DO BNDES 4.1. Um mainframe IBM zSeries z16-A02 (3932-N03), localizado no DC principal, rodando z/OS versão 2.5 e superiores. 4.1.1. O mainframe dispõe de 6 portas FICON disponíveis, para conexão a novos equipamentos, a saber: 4.1.1.1. 4 portas FICON Express 32S LX; e 4.1.1.2. 2 portas FICON Express 32S SX; 4.1.2. O mainframe dispõe de 3 (três) portas Ethernet OSA-Express 1000BASE-T SFP disponíveis, para conexão a novos equipamentos; 4.1.3. O software utilizado para backup do mainframe é o ADRDSSU; Elaborado por: Revisado por: José F. Pereira / Sérgio Oddone Gedir F.M. Gonçalves Analista de Sistemas Analista de Sistemas Coordenador de Serviços ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO Matrícula 20029-2 Matrícula 10857-0 Matrícula 11816-8').
source_page('doc_ocs_103_2026',31,'Classificação: Documento Controlado – Lei 12.527/11, art. 7º, 3º. Prazo da Restrição: Até a data de publicação do edital. Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET (classificação conforme OS PRESI nº 001/2015 – BNDES) 4.1.4. O backup dos bancos de dados do mainframe é feito por utilitário próprio do ADABAS; 4.1.5. O software de armazenamento hierárquico no mainframe é o IBM DFHSM; 4.2. Um mainframe IBM zSeries z16-A02 (3932-A01) operando em modo CBU (Capacity Backup), localizado no DC alternativo, rodando z/OS versão 2.5 e superiores. 4.2.1. O mainframe dispõe de 6 portas FICON disponíveis, para conexão a novos equipamentos, a saber: 4.2.1.1. 4 portas FICON Express 32S LX e 4.2.1.2. 4 portas FICON Express 32S SX; 4.2.2. O software utilizado para backup do mainframe é o ADRDSSU; 4.2.3. O backup dos bancos de dados do mainframe é feito por utilitário próprio do ADABAS; 4.2.4. O software de armazenamento hierárquico no mainframe é o IBM DFHSM; 4.3. Um VTS modelo IBM TS7770 (3948-VED), instalado no DC principal, conectado ao mainframe deste Data Center via 4 conexões FICON, e conectado ao VTS do DC alternativo via 2 conexões FICON; 4.4. Um VTS modelo IBM TS7770T (3597-VED), o qual será substituído pelo objeto ora especificado, instalado do DC alternativo utilizado para replicação de todas as fitas virtuais gravadas no VTS do DC principal (operação no modo grid) e servindo como backup em caso de falha deste. Este equipamento está conectado ao mainframe do DC alternativo via 2 conexões FICON e ao mainframe do DC principal via outras 2 conexões FICON. Este equipamento está conectado à fitoteca do DC alternativo. Este equipamento pertence à Takoda sendo utilizado pelo BNDES sob contrato de hosting. 4.5. Duas unidades idênticas de armazenamento de dados Hitachi modelo VSP- 5200, sendo uma instalada no DC principal e outra instalada no DC alternativo, cada uma delas conectadas nos mainframes em seus respectivos Data Centers. 4.6. Uma fitoteca IBM modelo TS4500, com 5 de seus drives TS1150 (3592-EH8), conectados ao VTS do DC alternativo. Este equipamento pertence à Takoda sendo utilizado pelo BNDES sob contrato de hosting. 5. VISTORIA 5.1. É facultado às empresas interessadas vistoriar a instalação do DC principal ou do DC alternativo com o objetivo de avaliar as condições da execução dos Elaborado por: Revisado por: José F. Pereira / Sérgio Oddone Gedir F.M. Gonçalves Analista de Sistemas Analista de Sistemas Coordenador de Serviços ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO Matrícula 20029-2 Matrícula 10857-0 Matrícula 11816-8').
source_page('doc_ocs_103_2026',32,'Classificação: Documento Controlado – Lei 12.527/11, art. 7º, 3º. Prazo da Restrição: Até a data de publicação do edital. Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET (classificação conforme OS PRESI nº 001/2015 – BNDES) serviços no local; e esclarecer as dúvidas inerentes ao objeto deste certame, visando uma adequada formulação da proposta. 5.2. Em nenhuma hipótese a LICITANTE poderá alegar o desconhecimento das condições para a perfeita compreensão do objeto e integral execução contratual nos termos previstos nestas especificações técnicas. 5.3. A vistoria poderá ser realizada até o dia útil anterior a data da sessão pública. 5.4. A vistoria deverá ser marcada previamente, no horário de 10 às 18 horas em dias úteis e com uma antecedência mínima de 1 (um) dia útil observando-se a data limite para sua realização conforme subitem 5.3, por mensagens de correio eletrônico enviada e entregue para o endereço licitacoes.infra@bndes.gov.br no servidor de correio eletrônico do BNDES. 5.5. Durante a vistoria, as empresas interessadas serão acompanhadas por um representante do BNDES. 5.6. As empresas interessadas deverão apresentar a Declaração de Vistoria e o Termo de Confidencialidade de Vistoria, conforme modelo apresentado no Edital, devidamente preenchido e assinado pelo preposto da sociedade de sua representação. 5.7. Nesta vistoria, as empresas interessadas poderão verificar as condições e o grau de dificuldade para realização dos serviços, podendo ser efetuados os exames e as medições necessárias. 5.8. A vistoria poderá ser realizada quantas vezes a empresa interessada julgar necessário para a elaboração de sua Proposta de Preços, sendo de sua exclusiva responsabilidade o levantamento dos dados quantitativos e qualitativos necessários para o total conhecimento de todas as particularidades dos serviços, não sendo aceitas, para efeitos legais, posteriores alegações de desconhecimento das condições de execução do objeto, decorrente de erros ou imperícias no levantamento realizado. 5.9. Durante a vistoria, nas instalações do BNDES, não será permitido o porte de imãs, de aparelhos que gerem campos eletromagnéticos, de aparelhos de comunicação de voz e de dados de qualquer tipo, de câmeras fotográficas e de vídeo, de alimentos, de bebidas e de materiais para fumantes. 5.10. O porte e a utilização de qualquer equipamento eventualmente necessário para as análises dos quesitos técnicos durante a vistoria devem ser previamente autorizados pelo BNDES ou por profissional por ele designado. Elaborado por: Revisado por: José F. Pereira / Sérgio Oddone Gedir F.M. Gonçalves Analista de Sistemas Analista de Sistemas Coordenador de Serviços ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO Matrícula 20029-2 Matrícula 10857-0 Matrícula 11816-8').
source_page('doc_ocs_103_2026',33,'Classificação: Documento Controlado – Lei 12.527/11, art. 7º, 3º. Prazo da Restrição: Até a data de publicação do edital. Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET (classificação conforme OS PRESI nº 001/2015 – BNDES) 6. FORNECIMENTO DOS COMPONENTES DE HARDWARE E SOFTWARE 6.1. O modelo do VTS, TS7780 (3948-VEF), é o único subsequente ao que está instalado no DC alternativo, constituindo a única opção de aquisição para substituição do equipamento atual. 6.2. O equipamento deverá suportar as configurações para exportação dos dados das fitas virtuais para fitas físicas (utilizando fitoteca) e também para armazenamento de objetos em nuvem. 6.2.1. A solução de armazenamento virtual em fita a ser fornecida deverá operar no modo com armazenamento em nuvem (TS7780C), permitindo a extensão nativa do armazenamento em disco (fitas virtuais) para serviços de armazenamento de objeto em nuvem compatíveis com o equipamento, sem necessidade de gateways, softwares intermediários ou conversores de protocolo. 6.3. VTS TS7780 a ser fornecido em sua configuração com suporte a nuvem compatível com o protocolo S3 deverá possuir recursos integrados que possibilitem a migração automática, segura e gerenciável de dados do ambiente local (em disco) para o ambiente de nuvem pública e privada, conforme políticas de retenção, uso e acesso definidas pelo BNDES. 6.4. A CONTRATADA deverá fornecer todos os componentes de hardware originais necessários à implantação e ao funcionamento da solução, tais como rack, bastidores, cabos e interfaces de conexão para ligação com ambos os mainframes, do DC principal e do DC alternativo, conexão com a fitoteca e conectividade redundante com a nuvem. 6.5. O VTS deve ser novo e sem uso, sem reforma ou recondicionado. 6.6. O VTS não deverá estar descontinuado pelo fabricante, tampouco deve ter previsão de ser descontinuado, durante a vigência prevista para o Contrato. 6.7. Caso a operação ou a administração do VTS dependa de software a ser instalado nos mainframes do DC principal e/ou do DC alternativo, a CONTRATADA deverá fornecer todas as licenças de software necessárias e ficará responsável por prover quaisquer licenças adicionais, caso necessário, se houver expansão da capacidade ou mudança de hardware do mainframe. 6.8. O VTS deverá observar os requisitos listados a seguir: 6.8.1. Ser compatível com os mainframes do DC principal e do DC alternativo, e assegurar a compatibilidade no caso de evoluções no hardware ou no software dos mainframes; Elaborado por: Revisado por: José F. Pereira / Sérgio Oddone Gedir F.M. Gonçalves Analista de Sistemas Analista de Sistemas Coordenador de Serviços ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO Matrícula 20029-2 Matrícula 10857-0 Matrícula 11816-8').
source_page('doc_ocs_103_2026',34,'Classificação: Documento Controlado – Lei 12.527/11, art. 7º, 3º. Prazo da Restrição: Até a data de publicação do edital. Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET (classificação conforme OS PRESI nº 001/2015 – BNDES) 6.8.2. Ser compatível com o sistema operacional z/OS 2.5 e superiores, com DFSMS (Data Facility Storage Management Subsystem) e com futuras versões de software que forem adquiridas pelo BNDES e que executem sobre o z/OS; 6.8.3. Ser capaz de operar em conjunto com o outro VTS do DC principal para replicação das fitas virtuais (modo de operação grid); 6.8.4. Ter capacidade líquida de armazenamento (em disco) de, no mínimo, 80 (oitenta) TB de dados em formato nativo (sem compressão); 6.8.5. Possuir pelo menos 4 (quatro) interfaces FICON de, no mínimo, 32 Gbps tipo short wave (SX) para conexão ao mainframe; 6.8.6. Possuir pelo menos 4 (quatro) interfaces de rede padrão Gigabit Ethernet (802.3ab - 1000BASE-T) para replicação de dados; 6.8.7. Possuir conectividade com armazenamento de objetos em nuvem, pública e privada, redundantes, e com velocidade mínima de 10 GB/s; 6.8.8. Possuir capacidade de vazão (throughput) de no mínimo 600 MB/s. 6.8.9. Possuir capacidade de virtualização de, no mínimo, 256 (duzentos e cinquenta e seis) dispositivos de leitura/gravação (drives) de fita; 6.8.10. Implementar a virtualização inteiramente por hardware, sem onerar a capacidade de processamento do mainframe; 6.8.11. Implementar a migração automática para a nuvem, sem onerar a capacidade de processamento do mainframe; 6.8.12. Permitir a realização de cópias automáticas de cartuchos virtuais (cópias de segurança) entre o VTS do DC principal e o VTS do DC alternativo por meio de replicação de dados; 6.8.13. Admitir alimentação elétrica a partir de, no mínimo, 2 (duas) fontes externas independentes, com voltagens de 200-220 (duzentos a duzentos e vinte) volts, 60 Hz, de tal forma que, em caso de falha de uma das fontes ou em caso de interrupção de alimentação elétrica para uma as fontes, o subsistema continue a funcionar; 6.8.14. Ser fornecido com conector “macho” do tipo prolongador industrial com as seguintes características: 2P ou 3P, 6h, 250 VAC, IP 67. 6.8.15. Possuir funcionalidade de hot swap ou hot plug para os componentes de hardware; 6.8.16. Possuir software de gerenciamento do hardware com capacidade de detecção de falhas e geração de alertas; 6.8.17. Possuir facilidade de monitoração e gerenciamento remoto por meio de terminal 3270, SSH ou interface web (HTTP/HTTPS); Elaborado por: Revisado por: José F. Pereira / Sérgio Oddone Gedir F.M. Gonçalves Analista de Sistemas Analista de Sistemas Coordenador de Serviços ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO Matrícula 20029-2 Matrícula 10857-0 Matrícula 11816-8').
source_page('doc_ocs_103_2026',35,'Classificação: Documento Controlado – Lei 12.527/11, art. 7º, 3º. Prazo da Restrição: Até a data de publicação do edital. Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET (classificação conforme OS PRESI nº 001/2015 – BNDES) 6.8.18. Possuir monitoramento proativo que permita a detecção, o isolamento de falhas, o registro em log e a realização de chamadas de suporte remoto ("call-home") ao fabricante, automaticamente pelo equipamento, para manutenções preventivas ou corretivas; 6.8.19. Permitir a atualização de softwares e microcódigo sem a interrupção do funcionamento do subsistema e do acesso aos dados pelo mainframe; 6.8.20. Observar a restrição do peso do piso elevado do DC alternativo que suporta, no máximo, 1000 kg/m2 (mil quilogramas por metro quadrado). 6.8.21. Possuir a funcionalidade de criptografia dos dados em repouso e em trânsito; 6.8.22. Possuir a funcionalidade WORM (Write Once, Read Many), essencial para garantir a proteção contra exclusão ou alteração indevida de dados. 7. ATUALIZAÇÃO DO VTS DO DC PRINCIPAL 7.1. Em até 15 (quinze) dias corridos após a entrega dos componentes de hardware e software, a CONTRATADA deverá realizar a atualização do VTS do DC principal. 7.2. O VTS instalado no DC principal, modelo TS7770, deverá ser atualizado de modo a manter a compatibilidade com o VTS do DC alternativo. Faz parte dessa atualização: 7.2.1. Fornecer os elementos de hardware e efetuar a sua instalação e demais operações necessárias para viabilizar o aumento de capacidade de memória do VTS do DC principal de 128GB para 256GB de modo a permitir a compatibilidade das versões do firmware entre os VTS do DC principal e DC alternativo; 7.2.2. Executar todos os serviços envolvidos para a compatibilização das versões do firmware dos VTS. 7.3. A CONTRATADA deverá realizar a atualização do VTS com o acompanhamento e sob a supervisão da equipe do BNDES. 7.4. Todos os custos envolvidos na atualização do VTS deverão estar incluídos na planilha de preço. 7.5. Após a atualização do VTS será emitido o Termo de Recebimento Definitivo da Atualização do VTS do DC Principal. Elaborado por: Revisado por: José F. Pereira / Sérgio Oddone Gedir F.M. Gonçalves Analista de Sistemas Analista de Sistemas Coordenador de Serviços ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO Matrícula 20029-2 Matrícula 10857-0 Matrícula 11816-8').
source_page('doc_ocs_103_2026',36,'Classificação: Documento Controlado – Lei 12.527/11, art. 7º, 3º. Prazo da Restrição: Até a data de publicação do edital. Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET (classificação conforme OS PRESI nº 001/2015 – BNDES) 8. CONDIÇÕES DE FORNECIMENTO E ENTREGA 8.1. O equipamento VTS e o software deverão ser entregues no DC alternativo. A entrega deverá ser realizada em dias úteis, no período entre 10:00 e 18:00, em horário a combinar com o BNDES. Será responsabilidade da Contratada a movimentação do equipamento para o interior do DC alternativo. 8.2. O equipamento e o software deverão vir acompanhados dos manuais originais de instalação e operação de todos os seus componentes. 8.3. O equipamento deverá vir acompanhado dos cabos, conexões e conectores originais necessários para instalação e operação de todos os seus componentes, considerando uma distância máxima de 30 (trinta) metros entre eles. 8.4. As mídias fornecidas deverão ser entregues identificadas (etiquetadas) e pré- formatadas para utilização. 8.5. Todos os componentes da solução deverão ser entregues em até 60 (sessenta) dias corridos a contar da assinatura do Contrato. 8.6. Todos os componentes de hardware e software para a atualização do VTS do DC principal deverão ser entregues em até 60 (sessenta) dias corridos a contar da assinatura do Contrato. 8.7. Todos os componentes de hardware e software para a atualização do VTS do DC principal deverão ser entregues no DC principal. 8.8. Após a entrega do equipamento será emitido o Termo do Recebimento Provisório do Equipamento TS7780. 8.9. Após a entrega dos componentes de hardware e software da atualização do VTS do DC principal será emitido o Termo do Recebimento Provisório dos Componentes de atualização do Equipamento TS7770. 9. SERVIÇO DE INSTALAÇÃO, CONFIGURAÇÃO E DESATIVAÇÃO DOS EQUIPAMENTOS 9.1. Em até 15 (quinze) dias corridos após a entrega dos componentes de hardware e software, a CONTRATADA deverá realizar a instalação e a configuração do VTS no DC alternativo. 9.2. A CONTRATADA deverá realizar a instalação do VTS com o acompanhamento e sob a supervisão da equipe do BNDES, o que inclui: Elaborado por: Revisado por: José F. Pereira / Sérgio Oddone Gedir F.M. Gonçalves Analista de Sistemas Analista de Sistemas Coordenador de Serviços ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO Matrícula 20029-2 Matrícula 10857-0 Matrícula 11816-8').
source_page('doc_ocs_103_2026',37,'Classificação: Documento Controlado – Lei 12.527/11, art. 7º, 3º. Prazo da Restrição: Até a data de publicação do edital. Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET (classificação conforme OS PRESI nº 001/2015 – BNDES) 9.2.1. Desembalar e levar todos os componentes de hardware para o DC alternativo; 9.2.2. Montar o VTS no local designado pelo BNDES. 9.3. Durante a instalação, a CONTRATADA deverá respeitar as normas e os padrões de leiaute adotados no DC principal e no DC alternativo com vistas a evitar quaisquer impactos aos demais ativos e a preservar a homogeneidade do ambiente. 9.4. A CONTRATADA deverá configurar o novo equipamento para acesso à fitoteca (TS7780T) e seguir o método de substituição dos equipamentos denominado “Frame Replace”. Nesse método, o equipamento TS7770 atual e o novo TS7780 não operarão simultaneamente no mesmo grid durante a migração dos dados. Esse método é o padrão para a substituição de VTSs que utilizam a fitoteca para a exportação de dados. 9.5. Após a configuração deverá ser executado e validado o processo de Copy Export. 9.6. Todos os custos da configuração inicial, a que se refere o item 9.4 deverão estar incluídos no Serviço de Instalação, Customização e Desativação dos equipamentos. 9.7. Durante a vigência do contrato, e sob demanda do BNDES, poderá ser solicitada à CONTRATADA a alteração do modo de exportação de dados de fitoteca para COS ou nuvem. 9.8. O valor referente a alteração do modo de exportação de dados após a configuração inicial, a que se refere o item 9.7, somente será pago se a alteração for demandada pelo BNDES e efetivamente realizada pela CONTRATADA. 9.9. A CONTRATADA deverá realizar a configuração do VTS com o acompanhamento e sob a supervisão da equipe do BNDES, o que inclui: 9.9.1. Viabilizar e parametrizar o acesso do mainframe do DC principal e do mainframe do DC alternativo ao VTS; 9.9.2. Toda a parametrização utilizada deverá ser validada qualquer que seja o modo de exportação de dados configurado; 9.9.3. Realizar todas as configurações lógicas para adequação tecnológica, como aplicar tecnologias de proteção de dados (Logical Write Once Read Many – LWORM – e/ou imutabilidade dos dados). 9.10. Viabilizar a monitoração da nova solução. Elaborado por: Revisado por: José F. Pereira / Sérgio Oddone Gedir F.M. Gonçalves Analista de Sistemas Analista de Sistemas Coordenador de Serviços ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO Matrícula 20029-2 Matrícula 10857-0 Matrícula 11816-8').
source_page('doc_ocs_103_2026',38,'Classificação: Documento Controlado – Lei 12.527/11, art. 7º, 3º. Prazo da Restrição: Até a data de publicação do edital. Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET (classificação conforme OS PRESI nº 001/2015 – BNDES) 9.11. A Contratada deverá disponibilizar todos os recursos e todas as funcionalidades necessários ao pleno atendimento dos requisitos estabelecidos neste Anexo. 9.12. A Contratada deverá realizar a instalação e a configuração da solução em dias úteis, no horário compreendido entre 10:00 e 18:00. 9.13. A realização de quaisquer atividades relacionadas à instalação ou à configuração em dias ou horários distintos daqueles previstos no item anterior estará sujeita à anuência prévia do BNDES. 9.14. Após a conclusão da instalação e da configuração, a CONTRATADA deverá entregar documentação que descreva as características técnicas da instalação e da configuração da solução do BNDES. A documentação deve, minimamente, contemplar os pontos listados a seguir: 9.14.1. Descrição de todas as das configurações realizadas: em ambos os VTS e em ambos os mainframes (DC principal e DC alternativo); 9.14.2. Descrição dos parâmetros utilizados no processo de Copy Export e Cloud Export; 9.14.3. Descrição dos parâmetros de monitoração e acionamento remoto do suporte configurados no VTS; 9.14.4. Descrição dos principais componentes da solução e, quando aplicável, suas respectivas versões; 9.14.5. Diagrama de topologia que ilustre as ligações físicas do VTS. 9.15. O Termo de Recebimento Definitivo da Instalação e Configuração será emitido após a conclusão da instalação e da configuração do equipamento inclusive a configuração do armazenamento em nuvem. 9.16. Após a conclusão da instalação e da configuração, a CONTRATADA deverá, após anuência do BNDES, realizar a desativação do VTS atualmente instalado no DC alternativo (TS7770T) de propriedade da Takoda, conforme descrito no item 4.4, o que inclui: 9.16.1. Remover todos os dados armazenados do VTS (usando feature codes de “cleanup” e “remove from cluster”) e certificar com o fabricante que a remoção foi bem-sucedida; 9.16.2. Remover do grid e desativar o VTS TS7770T (item 4.4) atualmente conectado à fitoteca após receber a anuência do BNDES. 9.17. Após executada a desativação do VTS TS7770T, conforme item 9.16.2, diz-se que o novo VTS foi colocado em produção. Elaborado por: Revisado por: José F. Pereira / Sérgio Oddone Gedir F.M. Gonçalves Analista de Sistemas Analista de Sistemas Coordenador de Serviços ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO Matrícula 20029-2 Matrícula 10857-0 Matrícula 11816-8').
source_page('doc_ocs_103_2026',39,'Classificação: Documento Controlado – Lei 12.527/11, art. 7º, 3º. Prazo da Restrição: Até a data de publicação do edital. Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET (classificação conforme OS PRESI nº 001/2015 – BNDES) 9.18. Após o novo VTS ser colocado em produção o BNDES emitirá o Termo de Recebimento Definitivo da Solução. 10. ASSISTÊNCIA TÉCNICA 10.1. A Contratada deverá prestar serviço de assistência técnica ao VTS. 10.2. A prestação do serviço de assistência técnica se iniciará a partir da emissão do Termo de Recebimento Definitivo da Instalação e Configuração e vigerá pelo prazo de 36 (trinta e seis) meses. 10.3. Durante o prazo de prestação do serviço, todos os eventuais erros ou falhas identificados como decorrentes do funcionamento do subsistema devem ser corrigidos pela Contratada sem ônus adicionais para o BNDES. 10.4. A Contratada deverá garantir o fornecimento de novas versões e correções para os itens de software pelo período de prestação do serviço. 10.5. Os itens de software mencionados ao longo desta seção se referem aos componentes de software integrados aos componentes de hardware, como BIOS, firmwares, drivers, utilitários e afins do equipamento. 10.6. Os itens de software incluídos serão garantidos na totalidade de seu funcionamento durante o período de prestação do serviço, também em regime de 24 horas por 7 dias (24 x 7), inclusive em feriados. 10.7. Mediante solicitação do BNDES, deverão ser fornecidas e instaladas atualizações, correções e novas versões tão logo estas se tornem disponíveis. 10.8. Caberá ao BNDES a decisão por migrar ou permanecer em determinada versão (release) de software. 10.9. Não existindo manuais em português do Brasil, serão aceitos, alternativamente, manuais em inglês. 10.10. O BNDES deverá ser comunicado a cada lançamento de atualização de correção dos produtos. 10.11. Itens de software, como microcódigo, firmware, drivers e ferramentas de administração, deverão ser mantidos atualizados com correções e/ou novas versões, de modo a preservar a disponibilidade, compatibilidade e funcionalidades do equipamento. Elaborado por: Revisado por: José F. Pereira / Sérgio Oddone Gedir F.M. Gonçalves Analista de Sistemas Analista de Sistemas Coordenador de Serviços ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO Matrícula 20029-2 Matrícula 10857-0 Matrícula 11816-8').
source_page('doc_ocs_103_2026',40,'Classificação: Documento Controlado – Lei 12.527/11, art. 7º, 3º. Prazo da Restrição: Até a data de publicação do edital. Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET (classificação conforme OS PRESI nº 001/2015 – BNDES) 10.12. Ao final do período de prestação do serviço, o BNDES deverá ter as licenças de uso dos softwares por tempo indeterminado, na última versão disponível na ocasião. 10.13. A Contratada deverá designar um profissional responsável pelo acompanhamento das solicitações de assistência técnica abertas pelo BNDES. Caberá a este profissional supervisionar os técnicos enviados pela Contratada, que forem responsáveis pelo atendimento dos chamados abertos pelo BNDES, ressaltando-se que este mesmo profissional atuará como o preposto perante o BNDES para assuntos relativos à execução dos serviços contratados. 10.14. Os serviços deverão ser prestados nas instalações do BNDES (on-site), em regime de 24 horas por 7 dias (24 x 7) para chamados de manutenção, inclusive em feriados e finais de semana. 10.15. Deverá ser disponibilizado pela Contratada um serviço de acionamento automático do suporte (call-home) para todo o equipamento, de forma que sejam enviados alertas automáticos à Contratada em caso de problemas. 10.16. Esse serviço deverá ser prestado em regime de 24 horas por 7 dias (24 x 7), inclusive em feriados e finais de semana. 10.17. O custo referente ao envio de alertas será de responsabilidade da Contratada. 10.18. O acionamento automático do suporte deve ensejar a abertura de um chamado pela Contratada, que deverá observar os acordos de nível de serviço previstos no item 16. 10.19. Ao receber um alerta do serviço de acionamento automático de suporte ou um chamado aberto pelo BNDES, a Contratada deverá providenciar a solução do problema, enviando um técnico ao DC alternativo e/ou ao DC principal. 10.20. O fechamento de chamados, independentemente de serem originados do acionamento automático de suporte ou da abertura manual pelo BNDES, somente poderá ser realizado mediante aprovação do BNDES. 10.21. O Gestor do Contrato no BNDES poderá, por solicitação da Contratada ou a seu critério (caso ocorram fatos relevantes, intempestivos e supervenientes à abertura dos chamados), suspender temporariamente a apuração dos acordos de nível de serviço. 10.22. O prazo de resolução para chamados técnicos, acionados pelo call-home ou pelo BNDES, a eventos de indisponibilidade ou manutenção deverá obedecer aos acordos de nível de serviço definidos no item 16 . Elaborado por: Revisado por: José F. Pereira / Sérgio Oddone Gedir F.M. Gonçalves Analista de Sistemas Analista de Sistemas Coordenador de Serviços ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO Matrícula 20029-2 Matrícula 10857-0 Matrícula 11816-8').
source_page('doc_ocs_103_2026',41,'Classificação: Documento Controlado – Lei 12.527/11, art. 7º, 3º. Prazo da Restrição: Até a data de publicação do edital. Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET (classificação conforme OS PRESI nº 001/2015 – BNDES) 10.23. A contagem do tempo de solução será iniciada no momento da comunicação do problema através de um chamado, registrado pelo BNDES ou pelo call-home, findando-se no instante de resolução do problema. O estabelecimento do instante de resolução do problema é realizado pelo BNDES após análise do relatório do técnico que realizar a intervenção no equipamento. 10.24. O intervalo de tempo entre a chegada do técnico ao BNDES e a liberação do equipamento para manutenção não será contabilizado no tempo total de solução do chamado. 10.25. Os prazos de solução são estabelecidos de acordo com a severidade do problema. As severidades e suas descrições são estabelecidas na tabela constante do item 16. Caso o evento não seja contemplado nas descrições da referida tabela, ficará a cargo do BNDES o estabelecimento da severidade associada ao evento. 10.26. As manutenções corretiva e preventiva deverão conservar o equipamento em condições normais de funcionamento, bem como restaurar estas condições em caso de falhas, compreendendo: reparo e prevenção de quebras ou defeitos, regulagens, ajustes mecânicos e eletrônicos, lubrificações, limpeza interna, teste geral de operação, substituição de peças defeituosas, gastas ou quebradas pelo uso normal e correção/atualização de componentes de software. 10.27. Considera-se manutenção preventiva o serviço de manutenção previamente agendado com o BNDES e prestado antes que o equipamento se torne indisponível ou tenha seu desempenho significativamente reduzido. 10.28. Considera-se manutenção corretiva o serviço de manutenção prestado após abertura de chamado pelo BNDES e quando o equipamento se torna indisponível ou tem seu desempenho significativamente reduzido. 10.29. A manutenção preventiva do equipamento deverá ser realizada de acordo com os manuais técnicos e recomendações do fabricante, em dias e horários previamente agendados pelo BNDES, podendo ocorrer em fins de semana e feriados. Serviços que demandarem interrupção no funcionamento do equipamento deverão ser agendados com antecedência mínima de 72 (setenta e duas) horas. 10.30. Componentes de hardware que apresentarem defeitos, vício de origem ou de projeto deverão ser substituídos. 10.31. As peças e componentes deverão ser providenciados pela Contratada. Despesas referentes às peças de substituição, incluindo transporte, impostos, seguros e quaisquer outras, serão de responsabilidade da Contratada. Elaborado por: Revisado por: José F. Pereira / Sérgio Oddone Gedir F.M. Gonçalves Analista de Sistemas Analista de Sistemas Coordenador de Serviços ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO Matrícula 20029-2 Matrícula 10857-0 Matrícula 11816-8').
source_page('doc_ocs_103_2026',42,'Classificação: Documento Controlado – Lei 12.527/11, art. 7º, 3º. Prazo da Restrição: Até a data de publicação do edital. Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET (classificação conforme OS PRESI nº 001/2015 – BNDES) 10.32. Todas as peças ou componentes utilizados ou substituídos nos reparos deverão ser originais do fabricante, novos e possuir, no mínimo, o mesmo desempenho e as mesmas garantias daqueles originalmente fornecidos. 10.33. No caso de descontinuidade do modelo de peça a ser trocada, a Contratada deverá efetuar a reposição por outra de modelo compatível com os demais elementos do subsistema de virtualização de fitas, e que possua especificações técnicas iguais ou superiores às daquelas descontinuadas. 10.34. O tempo para o recebimento das peças de reposição não será expurgado do tempo de paralisação. 10.35. A Contratada deverá enviar para o Gestor do Contrato no BNDES, mensalmente (até o quinto dia útil do mês subsequente) um relatório dos chamados abertos no mês. O relatório deve conter, minimamente, as seguintes informações para cada chamado aberto no mês: 10.35.1. Número (identificador); 10.35.2. Severidade; 10.35.3. Descrição do problema identificado ou da demanda que ocasionou a abertura; 10.35.4. Datas e horas de abertura e fechamento; 10.35.5. Tempo de duração do chamado; 10.35.6. Indicação se o chamado violou os acordos de nível de serviço previstos em Contrato e, em caso afirmativo, em quanto tempo; 10.35.7. Descrição das ações tomadas pela Contratada para a resolução. 10.36. A Contratada deverá providenciar a atualização periódica do firmware (microcódigo) do equipamento, de forma a garantir o seu perfeito funcionamento. Este processo deverá ser feito pela Contratada (de forma local ou remota) e poderá ser solicitada pelo BNDES desde que a Contratada disponibilize ferramenta apropriada com a devida documentação. Devem estar inclusos todos os custos para a atualização periódica de firmware. Elaborado por: Revisado por: José F. Pereira / Sérgio Oddone Gedir F.M. Gonçalves Analista de Sistemas Analista de Sistemas Coordenador de Serviços ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO Matrícula 20029-2 Matrícula 10857-0 Matrícula 11816-8').
source_page('doc_ocs_103_2026',43,'Classificação: Documento Controlado – Lei 12.527/11, art. 7º, 3º. Prazo da Restrição: Até a data de publicação do edital. Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET (classificação conforme OS PRESI nº 001/2015 – BNDES) 11. ALTERAÇÃO DO MODO DE EXPORTAÇÃO DE DADOS 11.1. Trata-se de um serviço opcional que poderá ser solicitado pelo BNDES durante a vigência do contrato para a alteração do modo de exportação de dados. 11.2. Poderá ser solicitado a configuração de, e para, qualquer um dos modos de exportação de dados, conforme descrito a seguir: 11.2.1. Fitoteca: a exportação de dados será realizada utilizando a fitoteca utilizando o processo de Copy Export; 11.2.2. COS: a exportação de dados será realizada utilizando equipamento compatível de Cloud Export; 11.2.3. Armazenamento em nuvem: a exportação de dados será realizada utilizando armazenamento de objeto em nuvem pública ou privada. 11.3. O pagamento somente será efetuado caso o serviço seja demandado pelo BNDES. 11.4. O serviço deverá incluir todas as atividades para a conclusão da alteração, o que inclui no mínimo: 11.4.1. Preparação da atividade para a substituição do modo de exportação vigente; 11.4.2. Execução dos testes de validação da mudança; 11.4.3. Execução e validação da exportação dos dados; 11.4.4. Garantia que não haverá perda de dados no procedimento; 11.5. Após concluída a alteração, o BNDES emitirá o Termo de Recebimento Definitivo da Alteração do Modo de Exportação de Dados. 12. SERVIÇO DE ARMAZENAMENTO EM NUVEM 12.1. O serviço de armazenamento em nuvem vigerá pelo prazo de 36 (trinta e seis) meses, com o pagamento condicionado à efetiva prestação do serviço. 12.2. A prestação do serviço de armazenamento em nuvem se iniciará sob demanda do BNDES, através de solicitação enviada pelo gestor do contrato ou pelo fiscal do contrato. 12.3. A prestação do serviço de armazenamento em nuvem poderá ser interrompida a qualquer momento durante a vigência do contrato, através de solicitação enviada Elaborado por: Revisado por: José F. Pereira / Sérgio Oddone Gedir F.M. Gonçalves Analista de Sistemas Analista de Sistemas Coordenador de Serviços ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO Matrícula 20029-2 Matrícula 10857-0 Matrícula 11816-8').
source_page('doc_ocs_103_2026',44,'Classificação: Documento Controlado – Lei 12.527/11, art. 7º, 3º. Prazo da Restrição: Até a data de publicação do edital. Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET (classificação conforme OS PRESI nº 001/2015 – BNDES) pelo gestor do contrato ou pelo fiscal do contrato com o prazo mínimo de 30 dias de antecedência, sem qualquer ônus ao BNDES. 12.4. A interrupção da prestação do serviço de armazenamento em nuvem interromperá o pagamento do serviço. 12.5. O serviço de armazenamento em nuvem ofertado deverá garantir compatibilidade operacional comprovada com dispositivo de armazenamento VTS TS7780 da IBM. 12.6. A comprovação da compatibilidade deverá ser feita mediante documentação oficial da IBM, fabricante do VTS. 12.7. A CONTRATADA deverá garantir que nenhum dado, metadado ou informação de gerenciamento seja transferido, processado ou armazenado em data centers situados fora do Brasil, mesmo que de forma temporária. 12.8. Ao término do contrato, o fornecedor deverá transferir integralmente os dados para local definido pelo BNDES e realizar a exclusão segura da infraestrutura contratada, fornecendo documentação comprobatória do processo (log de exclusão, certificado de destruição ou equivalente). 12.9. As características mínimas exigidas por funcionalidades do serviço devem ser as listadas a seguir: 12.9.1. Armazenamento: 12.9.1.1. Capacidade inicial de armazenamento será de 60 (sessenta) TB, com possibilidade de expansão ou redução sob demanda do BNDES, sem interrupções e sem impactos à operação; 12.9.1.2. Os dados a serem armazenados em nuvem referem-se a cópias de segurança (backup) com baixa probabilidade de recuperação e acesso eventual. Dessa forma, o serviço de armazenamento em nuvem ofertado deverá suportar e utilizar camadas ou classes de armazenamento específicas para dados de acesso infrequente, com menor custo de armazenamento por GB. 12.9.1.3. A CONTRATADA deverá apresentar documentação técnica da solução ofertada, comprovando: Elaborado por: Revisado por: José F. Pereira / Sérgio Oddone Gedir F.M. Gonçalves Analista de Sistemas Analista de Sistemas Coordenador de Serviços ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO Matrícula 20029-2 Matrícula 10857-0 Matrícula 11816-8').
source_page('doc_ocs_103_2026',45,'Classificação: Documento Controlado – Lei 12.527/11, art. 7º, 3º. Prazo da Restrição: Até a data de publicação do edital. Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET (classificação conforme OS PRESI nº 001/2015 – BNDES) 12.9.1.3.1.1. A existência das camadas de armazenamento compatíveis com dados de uso infrequente; 12.9.1.3.1.2. O tempo estimado de recuperação (restore) dos dados armazenados nessa camada. 12.9.1.4. A CONTRATADA deverá configurar o serviço de armazenamento em nuvem para permitir a retenção de 6 (seis) versões diárias distintas dos dados enviados, correspondentes aos últimos seis dias consecutivos. 12.9.1.5. O volume inicial do serviço de armazenamento em nuvem, considerando as 6 (seis) versões diárias, será de 60 (sessenta) TB, podendo atingir o máximo de 85 (oitenta e cinco) TB; 12.9.1.6. A partir do sétimo dia, a versão mais antiga (a do primeiro dia) deverá ser automaticamente sobrescrita pela nova versão enviada, mantendo sempre apenas as últimas seis versões disponíveis. 12.9.1.7. Essa política deverá funcionar de forma cíclica e automática, sem necessidade de intervenção manual, garantindo que: 12.9.1.7.1. Seja mantido um histórico contínuo de 6 (seis) dias; 12.9.1.7.2. O armazenamento não cresça indefinidamente; 12.9.1.7.3. A sobrescrita da versão mais antiga ocorra automaticamente no sétimo envio consecutivo. 12.9.1.7.4. A CONTRATADA deverá configurar a política de retenção conforme descrito e apresentar documentação ou configuração que comprove sua implementação. 12.9.1.7.5. Permitir versionamento de objetos armazenados, com possibilidade de recuperação de versões anteriores; 12.9.1.8. O armazenamento deve ter suporte à criptografia: 12.9.2. Disponibilidade e Confiabilidade Elaborado por: Revisado por: José F. Pereira / Sérgio Oddone Gedir F.M. Gonçalves Analista de Sistemas Analista de Sistemas Coordenador de Serviços ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO Matrícula 20029-2 Matrícula 10857-0 Matrícula 11816-8').
source_page('doc_ocs_103_2026',46,'Classificação: Documento Controlado – Lei 12.527/11, art. 7º, 3º. Prazo da Restrição: Até a data de publicação do edital. Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET (classificação conforme OS PRESI nº 001/2015 – BNDES) 12.9.2.1. Possuir Service Level Agreement (SLA) de durabilidade mínima de 99,999999999% ao ano e os níveis de serviços descritos no item 16. 12.9.2.2. Proteção contra exclusões acidentais ou maliciosas, por meio do recurso WORM (Write Only, Read Many). 12.9.3. Suporte e Gerenciamento 12.9.3.1. Suporte técnico em 24x7, conforme criticidade e SLA do serviço (item 16); 12.9.3.2. Documentação técnica oficial, pública e continuamente atualizada, disponível em português ou inglês; 12.9.4. Formas de Cobrança 12.9.4.1. Modelo de precificação baseado em capacidade contratada (terabytes) com faixas de uso claras e política de escalonamento de preços transparente. 12.9.4.2. A cobrança deverá ser realizada apenas pelo espaço efetivamente utilizado. 12.9.4.3. A contratada deverá garantir a migração ou extração integral dos dados, sem custos adicionais, em caso de término contratual, fornecendo documentação e suporte técnico para o processo; 12.9.4.4. Eventuais custos variáveis deverão ser explicitamente informados no contrato. 13. TREINAMENTO 13.1. Os profissionais do BNDES deverão receber treinamento voltado à operação e administração da solução em até 30 (trinta) dias após a emissão do Termo de Recebimento Definitivo da Instalação e Configuração. Elaborado por: Revisado por: José F. Pereira / Sérgio Oddone Gedir F.M. Gonçalves Analista de Sistemas Analista de Sistemas Coordenador de Serviços ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO Matrícula 20029-2 Matrícula 10857-0 Matrícula 11816-8').
source_page('doc_ocs_103_2026',47,'Classificação: Documento Controlado – Lei 12.527/11, art. 7º, 3º. Prazo da Restrição: Até a data de publicação do edital. Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET (classificação conforme OS PRESI nº 001/2015 – BNDES) 13.2. O treinamento será ministrado de maneira remota, em dias úteis, em horário compreendido entre as 9:00 e as 18:00. 13.3. O treinamento deverá terá uma carga horária total de 20 (vinte) horas que, a critério do BNDES, poderá ser distribuída em 5 (cinco) dias com 4 (quatro) horas diárias. 13.4. O horário da turma do treinamento será determinado pelo BNDES. 13.5. A turma do treinamento será composta por até 10 (dez) colaboradores do BNDES. 13.6. O treinamento deverá abordar, no mínimo, os seguintes tópicos: 13.6.1. Arquitetura e principais características do VTS; 13.6.2. Características da replicação de dados entre um ou mais VTS (grid); 13.6.3. Configurações de canais e softwares do mainframe; 13.6.4. Realização de atividades típicas de operação; 13.6.5. Monitoração do funcionamento da solução; 13.6.6. Diagnóstico e resolução de problemas típicos; 13.6.7. Utilização da interface de administração web (Management Interface); e 13.6.8. Uso dos utilitários IBM Hydra Bulk Volume Information Retrieval (BVIR), Copy Export, Cloud Export e Cloud DR (Disaster Recovery); 13.6.9. Configuração, operação, monitoração e demais atividades relativas ao armazenamento em nuvem; 13.6.10. Versionamento e retenção de volume, em ambiente local (fitas virtuais) e na nuvem; 13.6.11. Aspectos da Imutabilidade. 13.7. A CONTRATADA será responsável por preparar e fornecer todo o material necessário à realização do treinamento (como apresentações, apostilas etc.); 13.8. É permitida a subcontratação do serviço de treinamento e do serviço de armazenamento em nuvem. 14. CONDIÇÕES DE PAGAMENTOS 14.1. O BNDES realizará o pagamento pelo serviço de instalação e configuração em até 15 (quinze) dias após a emissão do Termo de Recebimento Definitivo da Instalação e Configuração. Elaborado por: Revisado por: José F. Pereira / Sérgio Oddone Gedir F.M. Gonçalves Analista de Sistemas Analista de Sistemas Coordenador de Serviços ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO Matrícula 20029-2 Matrícula 10857-0 Matrícula 11816-8').
source_page('doc_ocs_103_2026',48,'Classificação: Documento Controlado – Lei 12.527/11, art. 7º, 3º. Prazo da Restrição: Até a data de publicação do edital. Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET (classificação conforme OS PRESI nº 001/2015 – BNDES) 14.2. O BNDES realizará o pagamento pela atualização do VTS do DC principal em até 15 (quinze) dias após a emissão do Termo de Recebimento Definitivo da Atualização do VTS do DC Principal. 14.3. O BNDES realizará o pagamento pelo treinamento em até 15 (quinze) dias após a sua conclusão. 14.4. O BNDES realizará o pagamento pelo fornecimento do equipamento em até 15 (quinze) dias após a emissão do Termo de Recebimento Definitivo da Solução. 14.5. O pagamento da assistência técnica será efetuado em 3 (três) parcelas anuais conforme descrito a seguir: 14.5.1. Primeiro ano: Mediante comprovação de que a Contratada firmou o serviço junto à fabricante em favor do BNDES para prestação nos 12 primeiros meses de contrato, após emissão de Termo de recebimento emitido pelo BNDES; 14.5.2. Segundo ano: Mediante comprovação de que a Contratada firmou o serviço junto à fabricante em favor do BNDES para prestação do 13º ao 24º meses de contrato, após emissão de Termo de recebimento emitido pelo BNDES; 14.5.3. Terceiro ano: Mediante comprovação de que a Contratada firmou o serviço junto à fabricante em favor do BNDES para prestação do 25º ao 36º meses de contrato, após emissão de Termo de recebimento emitido pelo BNDES; 14.6. O pagamento do serviço de armazenamento em nuvem será realizado mensalmente durante a vigência do contrato, e enquanto o serviço for efetivamente prestado. Caso não haja a prestação do serviço não haverá pagamento 14.7. O BNDES realizará o pagamento pela alteração do modo de exportação de dados em até 15 (quinze) dias após a emissão do Termo de Recebimento Definitivo da Alteração do Modo de Exportação de Dados. 14.8. Os pagamentos a serem efetuados em favor da CONTRATADA estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo Contratada. 14.9. Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar do montante expresso no documento fiscal ou equivalente legal os valores referentes a ajustes de pagamentos, multas e indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pela Contratada. Elaborado por: Revisado por: José F. Pereira / Sérgio Oddone Gedir F.M. Gonçalves Analista de Sistemas Analista de Sistemas Coordenador de Serviços ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO Matrícula 20029-2 Matrícula 10857-0 Matrícula 11816-8').
source_page('doc_ocs_103_2026',49,'Classificação: Documento Controlado – Lei 12.527/11, art. 7º, 3º. Prazo da Restrição: Até a data de publicação do edital. Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET (classificação conforme OS PRESI nº 001/2015 – BNDES) 14.10. As faturas serão analisadas pelo Gestor do Contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisão, cabendo à Contratada, caso sejam encontradas divergências, emitir novas faturas com o valor correto ou comprovar a correção dos valores contestados pelo BNDES. 14.11. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou ainda as em que, nos casos de serem contestadas pelo BNDES, seja comprovada a correção dos valores, será facultado ao Contratado emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada. 15. GARANTIAS 15.1. GARANTIA DO EQUIPAMENTO 15.1.1. A Contratada deverá prestar garantia de funcionamento do equipamento que assegure ao BNDES a solução de qualquer erro ou defeito apresentado pelo equipamento fornecido, visando o reestabelecimento das funcionalidades constantes nos respectivos manuais e documentações pertinentes. 15.1.2. Durante o prazo de garantia de funcionamento do equipamento devem ser prestados serviços de assistência técnica, compreendendo manutenção corretiva com fornecimento de peças de reposição às expensas da Contratada. 15.1.3. A garantia de funcionamento do equipamento deverá ser de 36 (trinta e seis) meses prorrogáveis, a critério do BNDES, por até 60 (sessenta) meses, contados a partir da data do Termo de Recebimento Definitivo da Instalação e Configuração. 15.1.4. Esta garantia deverá ser prestada nas instalações do DC alternativo, e/ou do DC principal, dependendo do problema a ser resolvido, em regime de 24 (vinte e quatro) horas por 7 (sete) dias (24x7) para chamadas de manutenção, inclusive em feriados e finais de semana. Deverá ser disponibilizado serviço de atendimento por telefone para abertura e acompanhamento dos chamados técnicos. 15.1.5. A Contratada deverá fornecer lista com todos os dados necessários para abertura de chamados técnicos (p.ex.: códigos de identificação do equipamento, descrição, versão de firmware etc.). 15.1.6. Todas as peças ou componentes utilizados, substituídos nos reparos deverão ser originais e possuir, no mínimo, o mesmo desempenho e as mesmas garantias daqueles inicialmente fornecidos. Despesas tais como Elaborado por: Revisado por: José F. Pereira / Sérgio Oddone Gedir F.M. Gonçalves Analista de Sistemas Analista de Sistemas Coordenador de Serviços ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO Matrícula 20029-2 Matrícula 10857-0 Matrícula 11816-8').
source_page('doc_ocs_103_2026',50,'Classificação: Documento Controlado – Lei 12.527/11, art. 7º, 3º. Prazo da Restrição: Até a data de publicação do edital. Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET (classificação conforme OS PRESI nº 001/2015 – BNDES) transporte, tributos e seguros do equipamento ou dos componentes substituídos são de responsabilidade da Contratada. 15.1.7. Todos os serviços prestados no âmbito da garantia de funcionamento do equipamento, bem como a eventual substituição de peças, serão realizados sem qualquer ônus para o BNDES. 15.2. GARANTIA DE FUNCIONAMENTO DO SOFTWARE 15.2.1. Os itens de software que compõem a solução serão garantidos na totalidade de seu funcionamento, com direito a atualização de versões, sempre que necessário, por um período e tempo igual à garantia dos itens de hardware. 15.2.2. Ao final do prazo de garantia, o BNDES passará a deter as licenças de uso do software por tempo indeterminado, na última versão disponível quando do término da garantia. 15.2.3. Durante o prazo de garantia deverão ser fornecidas e instaladas as correções patches. Elaborado por: Revisado por: José F. Pereira / Sérgio Oddone Gedir F.M. Gonçalves Analista de Sistemas Analista de Sistemas Coordenador de Serviços ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO Matrícula 20029-2 Matrícula 10857-0 Matrícula 11816-8').
source_page('doc_ocs_103_2026',51,'Classificação: Documento Controlado – Lei 12.527/11, art. 7º, 3º. Prazo da Restrição: Até a data de publicação do edital. Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET (classificação conforme OS PRESI nº 001/2015 – BNDES) 16. NÍVEIS DE SERVIÇO 16.1. Com relação ao serviço de assistência técnica, a Contratada deverá garantir os Níveis Mínimos de Serviço definidos na tabela abaixo, que serão apurados pelo BNDES mensalmente durante o prazo de vigência do Contrato. Número Prazo de Máximo de Severidade Descrição Solução Ocorrências por Mês Indisponibilidade do subsistema de 4 horas Crítica 1 virtualização de cartuchos. corridas Parada ou degradação de algum elemento de hardware que ocasione perda ou degradação de funcionalidade, de desempenho ou de redundância, sem que ocorra indisponibilidade do subsistema de 48 horas Alta virtualização de cartuchos. 3 corridas Exemplos: • perda de uma porta de rede, • parada de uma ventoinha • queima de uma das fontes de alimentação Problemas com solução de contorno disponível e que pouco impactam o uso ou o desempenho do equipamento, por exemplo: • Falha em canal de 6 dias Média comunicação redundante 5 corridos • Problemas que criam algumas restrições à operação do sistema • Falha no sistema de call- home Elaborado por: Revisado por: José F. Pereira / Sérgio Oddone Gedir F.M. Gonçalves Analista de Sistemas Analista de Sistemas Coordenador de Serviços ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO Matrícula 20029-2 Matrícula 10857-0 Matrícula 11816-8').
source_page('doc_ocs_103_2026',52,'Classificação: Documento Controlado – Lei 12.527/11, art. 7º, 3º. Prazo da Restrição: Até a data de publicação do edital. Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET (classificação conforme OS PRESI nº 001/2015 – BNDES) Outros eventos de menor severidade, que não causem impacto no funcionamento do equipamento, bem como quaisquer 10 dias Baixa consultas para esclarecimento de 5 corridos questões técnicas, inclusive sobre a utilização dos seus softwares e utilitários (BVIR, Copy Export, Cloud Export, etc) 16.2. Com relação ao serviço de armazenamento em nuvem, a CONTRATADA deverá garantir os Níveis Mínimos de Serviço definidos na tabela abaixo, que serão apurados pelo BNDES mensalmente durante o prazo de vigência do Contrato. Número Prazo de Máximo de Severidade Descrição Solução Ocorrências por Mês Incidentes que causem indisponibilidade total de serviços, 24 horas Crítica como por exemplo a queda total da 1 corridas plataforma de armazenamento ou perda de acesso aos dados Incidentes que causem degradação no processo de armazenamento ou 96 horas recuperação de dados, sem Alta corridas 2 paralisação total. Impacto relevante, porém, contornável temporariamente. Incidentes que causam impacto moderado, sem comprometimento grave nas operações de 10 dias Média 2 armazenamento ou recuperação de corridos dados. Há alternativas de contorno até a solução definitiva. Situações com baixo impacto operacional ou solicitações de 20 dias Baixa 2 melhoria que não comprometem a corridos operação corrente. 16.3. Os tempos de solução correspondem ao tempo decorrido entre a abertura e o fechamento do chamado para a solução do problema. Elaborado por: Revisado por: José F. Pereira / Sérgio Oddone Gedir F.M. Gonçalves Analista de Sistemas Analista de Sistemas Coordenador de Serviços ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO Matrícula 20029-2 Matrícula 10857-0 Matrícula 11816-8').
source_page('doc_ocs_103_2026',53,'Classificação: Documento Controlado – Lei 12.527/11, art. 7º, 3º. Prazo da Restrição: Até a data de publicação do edital. Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET (classificação conforme OS PRESI nº 001/2015 – BNDES) 16.4. Uma vez que os serviços serão prestados em regime ininterrupto, os tempos de solução serão computados normalmente, mesmo fora do horário comercial e em fins de semana e feriados. 16.5. Não serão considerados os tempos das paradas programadas, isto é, paradas previamente acordadas com o BNDES com antecedência mínima de 24 horas, bem como os períodos abonados pelo BNDES, em razão da ocorrência de interrupções ou degradações no funcionamento do equipamento oriundas de manutenções realizadas pelo BNDES em seu ambiente computacional. 16.6. Na hipótese de descumprimento dos prazos de solução, definidos na tabela acima, a CONTRATA estará sujeita aos ajustes de pagamento descritos no item 17. 17. AJUSTES DE PAGAMENTO 17.1. Na hipótese de a Contratada deixar de garantir os níveis mínimos de serviço previstos no item 16, por problemas alheios ao BNDES, a critério da autoridade competente, ficará sujeita à aplicação dos seguintes descontos no valor anual, calculados sobre o valor da mesma: Nível de serviço Número de ocorrências violado Prazo de solução mensais (por Severidade ocorrência excedente) 0,4% por hora Crítica 0,6% excedente 0,08% por hora Alta 0,4% excedente 0,16% por dia Média 0,3% excedente 0,08% por dia Baixa 0,25% excedente 17.2. Em caso de frações de hora ou dia, os descontos estabelecidos na tabela acima serão calculados proporcionalmente. 17.3. Os tempos de atendimento e, consequentemente, seus descontos serão aplicados de forma independente para cada um dos chamados, ainda que ocorram em intervalos de tempo concomitantes. 17.4. Os ajustes serão aplicados sobre o valor do pagamento anual correspondente à competência posterior àquela da ocorrência de violação dos níveis de serviço. 17.5. O pagamento dos ajustes estabelecidos no item 17 poderá ser efetuado na fatura que corresponde à competência imediatamente posterior àquela da ocorrência Elaborado por: Revisado por: José F. Pereira / Sérgio Oddone Gedir F.M. Gonçalves Analista de Sistemas Analista de Sistemas Coordenador de Serviços ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO Matrícula 20029-2 Matrícula 10857-0 Matrícula 11816-8').
source_page('doc_ocs_103_2026',54,'Classificação: Documento Controlado – Lei 12.527/11, art. 7º, 3º. Prazo da Restrição: Até a data de publicação do edital. Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET (classificação conforme OS PRESI nº 001/2015 – BNDES) de violação ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último ano de vigência do Contrato de prestação do serviço, quando o desconto deverá ser pago pela CONTRATADA por meio de ressarcimento financeiro (pagamento de boleto bancário, transferência para conta ou outra forma que o BNDES informar). 17.6. Os descontos efetuados no pagamento anual do serviço serão limitados a 15% (quinze por cento) de seu valor. Na hipótese em que a soma dos ajustes de pagamento exceda este limite, a Contratada estará sujeita também às penalidades previstas no item 19 . 18. OBRIGAÇÕES ESPECIAIS DA CONTRATADA Caberá à CONTRATADA cumprir as disposições regulamentares pertinentes aos serviços a serem prestados, ficando ainda responsável, além de outras obrigações estipuladas no Contrato e seus anexos, por: 18.1. Responder, em relação aos seus empregados, por todas as despesas decorrentes da execução dos serviços, tais como: salários, seguros de acidente, taxas, impostos, contribuições, indenizações, vale-refeição, vales-transporte e outras que porventura venham a ser criadas e exigidas pelo Poder Público; 18.2. Responder pelos danos causados diretamente ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução dos serviços. A fiscalização ou o acompanhamento pelo BNDES não excluirá ou reduzirá essa responsabilidade; 18.3. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços; 18.4. Implantar, de forma adequada, a supervisão permanente dos serviços, de modo a obter uma operação correta e eficaz; 18.5. Indicar profissional para atuar como interlocutor do Contrato junto ao BNDES, participando, sempre que solicitado, de reuniões de acompanhamento dos serviços prestados; 18.6. Atender prontamente quaisquer exigências do representante da Administração, no que diz respeito às necessidades do BNDES; 18.7. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES; 18.8. Identificar seus funcionários com crachás da empresa e informar ao BNDES os horários que estes efetuarão serviços nas dependências do BNDES, observando Elaborado por: Revisado por: José F. Pereira / Sérgio Oddone Gedir F.M. Gonçalves Analista de Sistemas Analista de Sistemas Coordenador de Serviços ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO Matrícula 20029-2 Matrícula 10857-0 Matrícula 11816-8').
source_page('doc_ocs_103_2026',55,'Classificação: Documento Controlado – Lei 12.527/11, art. 7º, 3º. Prazo da Restrição: Até a data de publicação do edital. Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET (classificação conforme OS PRESI nº 001/2015 – BNDES) todas as leis e normas regulamentadoras (NR’s) relativas à segurança do trabalho, notadamente as que integrarem a Portaria do Ministério do Trabalho MTB 3.214/78, dentre outras aplicáveis à espécie; 18.9. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização nos serviços executados; 18.10. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do Contrato, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados; 18.11. Apresentar, antes do início da prestação dos serviços, e para cada profissional a ser alocado para atendimento ao BNDES, o Termo de Confidencialidade assinado, observado o modelo de Termo de Confidencialidade aprovado pelo BNDES; 18.12. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem18.10 desta Cláusula; 18.13. Limitar o acesso às informações aos seus gerentes, diretores, empregados e outros profissionais que estejam desempenhando ou supervisionando os trabalhos decorrentes do Contrato; 18.14. Notificar prontamente ao BNDES qualquer divulgação ou uso não autorizado de informações que porventura tomar conhecimento, adotando todas as medidas recomendadas pelo BNDES para remediar qualquer divulgação ou uso; 18.15. Não usar, copiar, duplicar ou de alguma outra forma reproduzir ou reter todas ou quaisquer informações do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES; 18.16. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo a que venha ter acesso por força do serviço; 18.17. Garantir que as pessoas com acesso a qualquer parte das informações do BNDES estejam avisadas de sua natureza confidencial e da obrigação relacionada a este fato; 18.18. Cumprir e obedecer a Política Corporativa de Segurança da Informação do BNDES; e Elaborado por: Revisado por: José F. Pereira / Sérgio Oddone Gedir F.M. Gonçalves Analista de Sistemas Analista de Sistemas Coordenador de Serviços ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO Matrícula 20029-2 Matrícula 10857-0 Matrícula 11816-8').
source_page('doc_ocs_103_2026',56,'Classificação: Documento Controlado – Lei 12.527/11, art. 7º, 3º. Prazo da Restrição: Até a data de publicação do edital. Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET (classificação conforme OS PRESI nº 001/2015 – BNDES) 18.19. Devolver, impreterivelmente, ao término do Contrato, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha fornecido. 19. PENALIDADES 19.1. Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, a Contratada ficará sujeita às seguintes penalidades, observados os limites e condições previstos no Contrato: 19.1.1. Advertência; 19.1.2. Na hipótese de a Contratada deixar de garantir os níveis mínimos de serviço previstos no item 16 e sendo ultrapassado o limite de ajuste de pagamento estabelecido no item 17.6 de 15% (quinze por cento) do valor do pagamento anual, serão aplicadas multas de acordo com a tabela abaixo, aplicadas sobre o valor global referente aos serviços de assistência técnica e de armazenamento em nuvem previsto no Contrato: Severidade Penalidade Critica Até 0,4% Alta Até 0,25% Média Até 0,16% Baixa Até 0,08% 19.1.3. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor global do Contrato, para o descumprimento de quaisquer outras obrigações contratuais e; 19.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado em razão da natureza e da gravidade da infração cometida. 19.2. O total das multas aplicadas não poderá exceder a 30% (trinta por cento) do valor global do Contrato. 19.3. Em qualquer hipótese de aplicação de penalidades serão assegurados à Contratada o contraditório e a ampla defesa. 20. GARANTIA CONTRATUAL 20.1. A CONTRATADA deverá prestar garantia contratual, no prazo de até 10 dias úteis após a convocação pelo Gestor do Contrato, prorrogáveis a critério do BNDES, no valor equivalente a 5% (cinco por cento) sobre o valor global do contrato, na modalidade que vier a escolher, dentre as previstas no artigo 70, § 1º da Lei nº 13.303/2016. Elaborado por: Revisado por: José F. Pereira / Sérgio Oddone Gedir F.M. Gonçalves Analista de Sistemas Analista de Sistemas Coordenador de Serviços ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO Matrícula 20029-2 Matrícula 10857-0 Matrícula 11816-8').
source_page('doc_ocs_103_2026',57,'Classificação: Documento Controlado – Lei 12.527/11, art. 7º, 3º. Prazo da Restrição: Até a data de publicação do edital. Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET (classificação conforme OS PRESI nº 001/2015 – BNDES) 21. REAJUSTE 21.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo. 22. VIGÊNCIA DO CONTRATO 22.1. A vigência do Contrato deverá ser conforme abaixo: 22.1.1. de até 7 (sete) meses, a contar da data da assinatura do contrato, em relação ao Fornecimento do Hardware e Software da Solução (VTS), ao Fornecimento do Hardware e Software da Atualização do VTS do DC principal, ao Serviço de Instalação e Configuração e ao Serviço de Treinamento; e 22.1.2. de 36 (trinta e seis) meses contados da data de emissão do Termo de Recebimento Definitivo da Instalação e Configuração, em relação aos serviços de Assistência Técnica e de Armazenamento em Nuvem. 22.1.3. Após os 36 (trinta e seis) meses de vigência do contrato mencionados no item 22.1.2 caso seja configurada a hipótese prevista no inciso II do art. 71 da Lei nº 13.303/2016, sem prejuízo de eventuais alterações legislativas posteriores, ou conforme a legislação vigente à época da prorrogação que venha a disciplinar a matéria, o BNDES poderá, de forma devidamente justificada, prorrogar o contrato por até 36 (trinta e seis) meses, mediante a concordância da CONTRATADA. 23. REQUISITOS PARA HABILITAÇÃO 23.1. A Licitante deverá apresentar atestado de capacidade técnica, expedido por pessoa jurídica de direito público ou privado, que comprove que a LICITANTE executou ou executa, objeto da mesma natureza ou similar ao respectivo item da presente licitação. 23.2. Consideram-se objetos da mesma natureza ou similares ao da presente Licitação a venda de um equipamento virtualizador de fitas com a prestação de Serviço de Suporte Técnico por, pelo menos, 12 (doze) meses consecutivos. 23.3. O atestado deverá conter as seguintes informações mínimas: Elaborado por: Revisado por: José F. Pereira / Sérgio Oddone Gedir F.M. Gonçalves Analista de Sistemas Analista de Sistemas Coordenador de Serviços ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO Matrícula 20029-2 Matrícula 10857-0 Matrícula 11816-8').
source_page('doc_ocs_103_2026',58,'Classificação: Documento Controlado – Lei 12.527/11, art. 7º, 3º. Prazo da Restrição: Até a data de publicação do edital. Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET (classificação conforme OS PRESI nº 001/2015 – BNDES) 23.3.1. Nome comercial da(s) sociedade(s) atestante(s); 23.3.2. Descrição do objeto atestado, contendo dados que permitam a aferição de sua similaridade com o objeto licitado; 23.3.3. Data da emissão do(s) atestado(s). 23.4. Considerando a relevância dos serviços para o BNDES, serão exigidos os índices econômico-financeiros usualmente adotados no âmbito das contratações públicas, quais sejam: Liquidez Geral (LG), Liquidez Corrente (LC) e Solvência Geral (SG), observando-se que, caso os índices apresentem resultado inferior a 1, o Licitante deverá comprovar que possui patrimônio líquido ou capital social de, no mínimo, 10% (dez por cento) do valor global da contratação. 24. REQUISITOS DA PROPOSTA 24.1. Cada LICITANTE deverá cotar, em valores unitários e globais, os serviços do objeto da licitação, de acordo com as exigências do edital e seus anexos. 24.2. A Proposta de Preços deverá conter obrigatoriamente os seguintes itens abaixo relacionados: 24.2.1. Descrição clara do OBJETO. 24.2.2. Identificação da LICITANTE: nome, endereço completo, CEP e CNPJ. 24.2.3. Identificação do responsável, com seu CPF e e-mail. 24.2.4. Data e assinatura do responsável. 24.2.5. Prazo de validade da proposta. 24.3. Planilhas com as cotações, conforme modelo disponibilizado junto ao edital. 24.4. Os preços deverão ser preenchidos obrigatoriamente conforme o respectivo modelo de planilha disponibilizado, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela LICITANTE. 24.5. As descrições constantes nos modelos de planilhas de preços, estão apresentadas sob forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste documento, para a correta definição do material, equipamentos e serviços a serem fornecidos. Elaborado por: Revisado por: José F. Pereira / Sérgio Oddone Gedir F.M. Gonçalves Analista de Sistemas Analista de Sistemas Coordenador de Serviços ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO Matrícula 20029-2 Matrícula 10857-0 Matrícula 11816-8').
source_page('doc_ocs_103_2026',59,'Classificação: Documento Controlado – Lei 12.527/11, art. 7º, 3º. Prazo da Restrição: Até a data de publicação do edital. Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET (classificação conforme OS PRESI nº 001/2015 – BNDES) 24.6. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis. 24.7. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$). 24.8. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos, a partir da data de abertura das propostas. 24.9. O valor global da proposta comercial corresponderá ao somatório dos preços globais de aquisição do equipamento, software, assistência técnica, instalação e configuração e treinamento, conforme a Planilha de Formação de Preços disponibilizada em arquivo digital no formato Excel. 24.10. As LICITANTES não poderão alterar a estrutura das planilhas de formação de preços sem anuência do BNDES. 24.11. Serão exigidos, para aceitação de cada proposta, os seguintes requisitos: 24.12. Planilha de preços, conforme modelo de planilha fornecido por arquivo digital em formato Excel junto ao Edital; 24.13. O manual/datasheet com a especificação técnica oficial do fabricante do equipamento ofertado; 24.14. Declaração de que a proposta comercial atende a todos os prazos, requisitos e especificações técnicas, conforme modelo definido no item 27 deste Anexo. 24.15. Como condição para aceitação da proposta, a equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar diligência com vistas à comprovação das características técnicas exigidas. 24.16. Caso a LICITANTE VENCEDORA não seja o próprio fabricante da solução, deverá ser apresentada declaração da própria LICITANTE de que está autorizada pelo fabricante para comercializar os equipamentos e assistência técnica descritos nestas Especificações Técnicas, e de que não obteve vantagens comerciais junto ao fabricante (registro de oportunidade). 25. PLANILHA DE PREÇOS Elaborado por: Revisado por: José F. Pereira / Sérgio Oddone Gedir F.M. Gonçalves Analista de Sistemas Analista de Sistemas Coordenador de Serviços ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO Matrícula 20029-2 Matrícula 10857-0 Matrícula 11816-8').
source_page('doc_ocs_103_2026',60,'Classificação: Documento Controlado – Lei 12.527/11, art. 7º, 3º. Prazo da Restrição: Até a data de publicação do edital. Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET (classificação conforme OS PRESI nº 001/2015 – BNDES) 25.1. A Contratada deve apresentar Planilha de preços, conforme modelo de planilha fornecido por arquivo digital em formato Excel junto ao Edital. 26. VALORES ESTIMADOS E MÁXIMOS 26.1. O valor global máximo estimado para a contratação é de R$ 3.157.818,65 (três milhões, cento e cinquenta e sete mil, oitocentos e dezoito reais e sessenta e cinco centavos), devendo o valor unitário de cada serviço ser considerado o máximo aceito na licitação, sendo: 26.1.1. Até R$ 1.650.158,31 (um milhão, seiscentos e cinquenta mil, cento e cinquenta e oito reais e trinta e um centavos) para o item Componentes de hardware do subsistema de virtualização de fitas - VTS DC alternativo; 26.1.2. Até R$ 195.056,80 (cento e noventa e cinco mil, cinquenta e seis reais e oitenta centavos) para o item Upgrade de memória de 128GB para 256GB (VTS TS7770) para manutenção da compatibilidade de firmware entre o VTS TS7770 (DC principal) e o VTS TS7780 (DC alternativo); 26.1.3. Até R$ 647.027,07 (seiscentos e quarenta e sete mil, vinte e sete reais e sete centavos) para o item Assistência Técnica, para 3 anos; 26.1.4. Até R$ 236.980,00 (duzentos e trinta e seis mil, novecentos e oitenta reais) para o item Instalação e configuração da solução; 26.1.5. Até R$ 77.012,67 (setenta e sete mil, doze reais e sessenta e sete centavos) para o item Alteração do modo de exportação de dados para armazenamento em nuvem (opcional e sob demanda); 26.1.6. Até R$ 77.012,67 (setenta e sete mil, doze reais e sessenta e sete centavos) para o item Alteração do modo de exportação de dados para equipamento COS IBM (opcional e sob demanda); 26.1.7. Até R$ 206.947,80 (duzentos e seis mil, novecentos e quarenta e sete reais e oitenta centavos) para o Serviço de Armazenamento em Nuvem - até 85 TB/mês de espaço total de acesso infrequente (opcional e sob demanda) pelo período de 3 anos (36 meses); e 26.1.8. Até R$ 67.623,33 (sessenta e sete mil, seiscentos e vinte e três reais e trinta e três centavos) para o item Treinamento na Solução. Elaborado por: Revisado por: José F. Pereira / Sérgio Oddone Gedir F.M. Gonçalves Analista de Sistemas Analista de Sistemas Coordenador de Serviços ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO Matrícula 20029-2 Matrícula 10857-0 Matrícula 11816-8').
source_page('doc_ocs_103_2026',61,'Classificação: Documento Controlado – Lei 12.527/11, art. 7º, 3º. Prazo da Restrição: Até a data de publicação do edital. Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET (classificação conforme OS PRESI nº 001/2015 – BNDES) 27. MODELO DE DECLARAÇÃO DE ATENDIMENTO AOS REQUISITOS DECLARAÇÃO DE ATENDIMENTO AOS REQUISITOS Referência: (número da Licitação) Data: __ /__ /20__ Declaro, na qualidade de representante legal da empresa _________________________, que a proposta comercial referente ao pregão ____/______ atende a todos os prazos, requisitos e especificações do Termo de Referência (ANEXO I) do edital. ____________ (nome e assinatura) ______________ Nome completo, telefone e e-mail 28. MODELO DE DECLARAÇÃO DE VISTORIA DECLARAÇÃO DE VISTORIA REF: Pregão Eletrônico nº nn/2025 – BNDES <Nome Completo>, portador do documento de identidade nº xxxxxxxxxx, expedido por xxxx e inscrito no CPF sob o nº xxx.xxx.xxx-xx, declara ter sido designado pela <nome da empresa>, inscrita no CNPJ sob o nº xx.xxx.xxx/xxxx-xx, para realizar vistoria às dependências do BNDES. Elaborado por: Revisado por: José F. Pereira / Sérgio Oddone Gedir F.M. Gonçalves Analista de Sistemas Analista de Sistemas Coordenador de Serviços ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO Matrícula 20029-2 Matrícula 10857-0 Matrícula 11816-8').
source_page('doc_ocs_103_2026',62,'Classificação: Documento Controlado – Lei 12.527/11, art. 7º, 3º. Prazo da Restrição: Até a data de publicação do edital. Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET (classificação conforme OS PRESI nº 001/2015 – BNDES) Outrossim, declara ter efetuado a referida vistoria, tendo obtido todas as informações relativas ao local e às condições de execução dos serviços objeto deste Pregão. Local, nn de xxxxx de 2025. _________________________________ Assinatura do declarante Elaborado por: Revisado por: José F. Pereira / Sérgio Oddone Gedir F.M. Gonçalves Analista de Sistemas Analista de Sistemas Coordenador de Serviços ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO Matrícula 20029-2 Matrícula 10857-0 Matrícula 11816-8').
source_page('doc_ocs_103_2026',63,'Telefone e WhatsApp: (41) 2118-7021 manoel.ortega@vsdata.com.br / governo@vsdata.com.br MATRIZ Av. Silva Jardim, 2600 CJ 204 Curiba/ PR ANEXO II : PROPOSTA PROPOSTA COMERCIAL AO PREGÃO ELETRÔNICO Nº 008/2026 BNDES Ao, BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL BNDES EDITAL DE PREGÃO ELETRÔNICO Nº 008/2026 - BNDES NOME: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA CNPJ: 07.268.152/0004-61 ENDEREÇO: ROD. ANTONIO HEIL, 6250, KM 06 GALPAOC MODULO 38 BAIRRO: ITAIPAVA CIDADE / ESTADO: ITAJAÍ/SC CEP: 88.318-112 CONTATO: SETOR DE LICITAÇÕES TELEFONE: 41 2118-7021 E-MAIL: governo@vsdata.com.br / manoel.ortega@vsdata.com.br / bruno.teixeira@vsdata.com.br Dados da autoridade competente que assinará o contrato: Nome: Leticya Hilário Raddi Mira Cargo: Diretora de Alianças e Operações Documento de Identidade: RG 9.210.280-7 /SESP-PR CPF 066.297.469-70 Nacionalidade: Brasileiro DESCRIÇÃO DO OBJETO OFERTADO: Estamos ofertando a solução de virtualização de mídias magnéticas, Virtual Tape System (VTS), modelo IBM TS7780, composta pelos componentes 3948-F08 (IBM TS7780 Tape Frame), 3948-VEF (TS7700 Server), 3948- CFD (TS7700 Cache Controller) e 3948-XSD (TS7700 Cache Module), este último na quantidade 02 (dois), para o Data Center alternativo do BNDES, contemplando os serviços de instalação e conguração da solução, treinamento, assim como a atualização do VTS, TS7770, do Data Center principal, com incremento da memória cache da controladora 3948-VED de 128GB para 256GB, atendendo plenamente todas as especicações publicadas no edital Nº 08/2026. Para consultas dos catálogos, manuais da solução ofertada e documentação ocial da IBM, bem como comprovação da compatibilidade exigida no item 12.6 do edital, os anexos COS Durabildiade 99,9999999, TS7700 IBM Documentation Object Storage, e os seguintes sites poderão ser consultados: https://www.ibm.com/products/ts7700 https://www.ibm.com/downloads/documents/us-en/107a02ea26c8facc https://www.ibm.com/docs/en/ts7700-virtual-tape/6.1.0?topic=overview-ts7700-product-introduction https://www.ibm.com/docs/en/announcements/family-394802-ts7700-release-60 https://www.ibm.com/docs/en/announcements/ts7700-r61 https://www.ibm.com/support/pages/system/les/inline-les/White%20Paper%20- %20TS7700_R6.0%20Performance_v_1.0.pdf A VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA informa que ca assegurado o direito da proponente quanto ao reestabelecimento do equilíbrio econômico-nanceiro do contrato no caso de majoração da carga tributária efeva suportada por ela em decorrência do impacto da instuição do IBS (Imposto sobre Bens e Serviços) e da CBS (Contribuição Social sobre Bens e Serviços) pela Lei Complementar 214/2025 Para sua referência, o Contrato de Licença IBM para códigos de máquina e mais instruções são explicadas no link abaixo: h!ps://public.dhe.ibm.com/systems/support/warranty/pdfs/machcode/Z125-5468-06_09-2015_pt_BR.pdf').
source_page('doc_ocs_103_2026',64,'Telefone e WhatsApp: (41) 2118-7021 manoel.ortega@vsdata.com.br / governo@vsdata.com.br MATRIZ Av. Silva Jardim, 2600 CJ 204 Curiba/ PR https://www.ibm.com/support/pages/system/les/inline-les/GA32056736_0.pdf https://www.redbooks.ibm.com/redpapers/pdfs/redp5573.pdf https://www.redbooks.ibm.com/redpieces/pdfs/sg248464.pdf PLANILHA DE PREÇOS Valor Total máximo Item Qtd. Valor Unitário (Qtd. * Vl. Unitário) Componentes de hardware do subsistema de virtualização de 1 R$ 1.650.158,31 R$ 1.650.158,31 fitas - VTS DC alternativo Atualização do VTS do DC principal - Upgrade de memória de 128GB para 256GB (VTS TS7770) para manutenção da 1 R$ 195.056,80 R$ 195.056,80 compatibilidade de firmware entre o VTS TS7770 (DC principal) e o VTS TS7780 (DC alternativo) Componentes de software do subsistema de virtualização de 1 R$ - fitas Assistência Técnica (por ano) 3 R$ 215.675,69 R$ 647.027,07 Instalação e configuração da Solução 1 R$ 236.980,00 R$ 236.980,00 Treinamento na Solução 1 R$ 67.604,68 R$ 67.604,68 Alteração do modo de exportação de dados para 1 R$ 77.012,67 R$ 77.012,67 armazenamento em nuvem ( opcional e sob demanda ) Alteração do modo de exportação de dados para equipamento 1 R$ 77.012,67 R$ 77.012,67 COS IBM ( opcional e sob demanda) Subtotal SUB1 R$ 2.950.852,20 Valor Total máximo Item Qtd. Meses Valor Unitário TB mês (Qtd. * meses * Vl. Unitário) Serviço de Armazenamento em Nuvem - até 85 TB/mês de 85 36 R$ 67,63 R$ 206.947,80 espaço total de acesso infrequente (opcional e sob demanda) Subtotal SUB2 R$ 206.947,80 TOTAL (SUB1 + SUB2) R$ 3.157.800,00 O licitante VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA declara ter ciência e aceitar todas as exigências do Edital do Pregão em referência, bem como todas as condições de execução do objeto, propondo sua execução pelo valor global de R$ 3.157.800,00 (três milhões, cento e cinquenta e sete mil e oitocentos reais) observado(s) o(s) valor(es) unitário(s)cotado(s) na(s) planilha(s) acima. Declara ainda, conforme disposto no Anexo I da Instrução Normativa SGD/ME nº 01/2019, baseada no Acórdão nº 2.569/2018 do Plenário do TCU, a não ocorrência de registro de oportunidade, em atenção à garantia dos princípios da isonomia e da seleção da proposta mais vantajosa. Declara também que está autorizada pelo fabricante para comercializar os equipamentos e assistência técnica descritos nestas Especicações Técnicas. A VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA informa que ca assegurado o direito da proponente quanto ao reestabelecimento do equilíbrio econômico-nanceiro do contrato no caso de majoração da carga tributária efeva suportada por ela em decorrência do impacto da instuição do IBS (Imposto sobre Bens e Serviços) e da CBS (Contribuição Social sobre Bens e Serviços) pela Lei Complementar 214/2025 Para sua referência, o Contrato de Licença IBM para códigos de máquina e mais instruções são explicadas no link abaixo: h!ps://public.dhe.ibm.com/systems/support/warranty/pdfs/machcode/Z125-5468-06_09-2015_pt_BR.pdf').
source_page('doc_ocs_103_2026',65,'Telefone e WhatsApp: (41) 2118-7021 manoel.ortega@vsdata.com.br / governo@vsdata.com.br MATRIZ Av. Silva Jardim, 2600 CJ 204 Curiba/ PR Declara, outrossim, que o valor proposto inclui todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhistas, contribuições, transporte, viagens, seguro e insumos), necessários ao cumprimento integral do objeto. Declara que a proposta comercial atende a todos os prazos, requisitos e especicações técnicas; Declara que está autorizada pelo fabricante para comercializar os equipamentos e assistência técnica descritos nestas Especicações Técnicas, e que não obteve vantagens comerciais junto ao fabricante (registro de oportunidade). Declara que os produtos são novos e sem uso, sem reforma ou recondicionado e que não há previsão de ser descontinuado, durante a vigência prevista para o Contrato. Por m, o licitante VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA informa que a validade da presente proposta é de 60 (sessenta) dias. Itajaí/SC, 17 de março de 2026. LETICYA HILARIO RADDI Assinado de forma digital por LETICYA HILARIO RADDI MIRA:06629746970 MIRA:06629746970 Dados: 2026.03.17 17:18:39 -03''00'' ______________________________________________ VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA CNPJ 07.268.152/0004-61 Leticya Hilário Raddi Mira RG 9.210.280-7 /SESP-PR | CPF 066.297.469-70 Diretora de Alianças e Operações Procuradora A VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA informa que ca assegurado o direito da proponente quanto ao reestabelecimento do equilíbrio econômico-nanceiro do contrato no caso de majoração da carga tributária efeva suportada por ela em decorrência do impacto da instuição do IBS (Imposto sobre Bens e Serviços) e da CBS (Contribuição Social sobre Bens e Serviços) pela Lei Complementar 214/2025 Para sua referência, o Contrato de Licença IBM para códigos de máquina e mais instruções são explicadas no link abaixo: h!ps://public.dhe.ibm.com/systems/support/warranty/pdfs/machcode/Z125-5468-06_09-2015_pt_BR.pdf').
source_page('doc_ocs_103_2026',66,'Classificação: Controlado até a data da aprovação da contratação - Lei nº 13.303/2016 Restrição de Acesso: Empresas do Sistema BNDES ANEXO III – MATRIZ DE RISCOS A. Riscos atinentes ao tempo da execução Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Atraso na execução do objeto Período sem cobertura dos 01. Diligência da Contratada na contratual por culpa da serviços de suporte e orientação execução contratual. Contratada. técnica e aplicação de 02. O pagamento referente ao penalidades. período de 1 ano só é efetuado após a comprovação da ativação do serviço de suporte no sistema de licenciamento do fabricante. Fatos retardadores ou Período sem cobertura dos 01. Planejamento empresarial. impeditivos da execução do serviços de suporte e orientação Contrato próprios do risco técnica. ordinário da atividade empresarial ou da execução. Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Atraso na execução do objeto Período sem cobertura dos 01. Cumprimento pelo BNDES contratual por culpa do BNDES serviços de suporte e orientação das atividades necessárias a técnica. regular execução contratual. 02. O pagamento só é iniciado após o início da comprovação da prestação do serviço. Fatos retardadores ou Aumento do custo do produto 01. Revisão de preço. impeditivos da execução do e/ou do serviço. Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo ATI/DESET Página 66 Elaborado por: Revisado por: Gedir F.M. Gonçalves José F. Pereira Coordenador Analistas de Sistemas ATI/DESET/GPRO ATI/DESET/GPRO Matrícula 118168 Matrículas 200292').
source_page('doc_ocs_103_2026',67,'Classificação: Controlado até a data da aprovação da contratação - Lei nº 13.303/2016 Restrição de Acesso: Empresas do Sistema BNDES Descrição Consequência Medidas Mitigadoras BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. Variação da inflação Aumento do custo do produto Reajuste pelo ICTI. e/ou do serviço. B. Riscos da Atividade Empresarial Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Alteração de enquadramento Aumento ou diminuição do lucro 01. Planejamento tributário. tributário, em razão do resultado da Contratada. ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária. ATI/DESET Página 67 Elaborado por: Revisado por: Gedir F.M. Gonçalves José F. Pereira Coordenador Analistas de Sistemas ATI/DESET/GPRO ATI/DESET/GPRO Matrícula 118168 Matrículas 200292').
source_page('doc_ocs_103_2026',68,'Classificação: Controlado até a data da aprovação da contratação - Lei nº 13.303/2016 Restrição de Acesso: Empresas do Sistema BNDES Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Perda da condição de parceira Período sem cobertura dos 01. Negociação com fabricante comercial do fabricante por serviços de suporte e orientação para manter a prestação do parte da Contratada técnica. serviço. 02. Convocação do segundo colocado no certame. Alterações no modelo de Possível redução no número de 01. Negociação com fabricante comercialização e prestação do incidentes que podem ser para se adequar ao novo serviço pela fabricante abertos e eventual aumento do modelo. custo para prestação do serviço. C. Riscos Técnicos e Operacionais Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Impossibilidade de instalação de Problemas na operação do 01. Mapeamento de atualização e/ou correção software customizações e planejamento fornecida nos termos dos na implementação de melhorias serviços de suporte, em do software decorrência de customização realizada pelo BNDES e/ou terceiro a seu serviço ATI/DESET Página 68 Elaborado por: Revisado por: Gedir F.M. Gonçalves José F. Pereira Coordenador Analistas de Sistemas ATI/DESET/GPRO ATI/DESET/GPRO Matrícula 118168 Matrículas 200292').
source_page('doc_ocs_103_2026',69,'Classificação: Controlado até a data da aprovação da contratação - Lei nº 13.303/2016 Restrição de Acesso: Empresas do Sistema BNDES D. Riscos Tributários e Fiscais Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Responsabilização do BNDES Débito ou crédito tributário ou 01. Ressarcimento, pela por recolhimento indevido em fiscal (não tributário). Contratada, ou retenção de valor menor ou maior que o pagamento e compensação com necessário, ou ainda de valores a esta devidos, da ausência de recolhimento, quantia despendida pelo quando devido, sem que haja BNDES. culpa do BNDES. ATI/DESET Página 69 Elaborado por: Revisado por: Gedir F.M. Gonçalves José F. Pereira Coordenador Analistas de Sistemas ATI/DESET/GPRO ATI/DESET/GPRO Matrícula 118168 Matrículas 200292').
source_page('doc_ocs_103_2026',70,'ANEXO IV - TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL VS DATA COMERCIO & DISTRIBUICAO LTDA, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 103/2026, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; Página 70').
source_page('doc_ocs_103_2026',71,'II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 103/2026. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 103/2026, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 103/2026, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de Página 71').
source_page('doc_ocs_103_2026',72,'fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial, dado pessoal a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 103/2026, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais que tiver acesso em razão de seu relacionamento com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. Página 72').
source_page('doc_ocs_103_2026',73,'a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA NONA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 103/2026. DE ACORDO, RESPONSÁVEL Página 73').
source_page('doc_ocs_103_2026',74,'ANEXO V - TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS (identificação – Nome e CPF) , doravante designado simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 103/2026, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO SISTEMA BNDES; Página 74').
source_page('doc_ocs_103_2026',75,'II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 103/2026. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 103/2026, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 103/2026, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa Página 75').
source_page('doc_ocs_103_2026',76,'ou confidencial e dados pessoais a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais a que tiver acesso em razão do Contrato OCS nº 103/2026, com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e Página 76').
source_page('doc_ocs_103_2026',77,'b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, as EMPRESAS DO SISTEMA BNDES, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº 103/2026, e abrangem as informações presentes e futuras. DE ACORDO, Rio de Janeiro, de de 20 . RESPONSÁVEL Página 77').
source_page('doc_ocs_103_2026',78,'ANEXO VI – MINUTA DE TERMO DE CONFIDENCIALIDADE PARA SUBCONTRATADO ____________________________, por seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes Cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão de sua contratação pela sociedade _____ para a prestação de parcela(s) dos serviços do Contrato OCS nº 103/2026 (SRM 4400006930) às EMPRESAS DO SISTEMA BNDES, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal do BNDES, signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. listagens e documentações com informações confidenciais a que venha a ter acesso; II. documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. metodologias e ferramentas de desenvolvimento de produtos elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; e Página 78').
source_page('doc_ocs_103_2026',79,'V. documentos e informações utilizados na execução dos serviços do Contrato OCS nº 103/2026. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 103/2026, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 103/2026, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço, seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 103/2026, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. Página 79').
source_page('doc_ocs_103_2026',80,'CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará a responsabilidade civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e a sociedade _____ e abrangem as informações presentes e futuras. De Acordo, Rio de Janeiro, ___ de __________ de ___. Representante Legal do Subcontratado: ______________________________ Página 80').
source_page('doc_ocs_103_2026',81,'Lista de Assinaturas Sistema SMD / Trâmite: 206073').
instance_of('contrato_ocs_103_2026','legal_service_agreement').
instance_of('c103_2026_provider','agent').
instance_of('c103_2026_customer','agent').
contract('contrato_ocs_103_2026').
plays_role('c103_2026_provider','hired_service_provider_role','contrato_ocs_103_2026').
plays_role('c103_2026_customer','service_customer_role','contrato_ocs_103_2026').
contract_metadata('contrato_ocs_103_2026','numero_ocs','103/2026').
contract_metadata_source('contrato_ocs_103_2026','numero_ocs','doc_ocs_103_2026',1).
contract_metadata('contrato_ocs_103_2026','numero_sap','4400006930').
contract_metadata_source('contrato_ocs_103_2026','numero_sap','doc_ocs_103_2026',1).
contract_metadata('contrato_ocs_103_2026','contratado','VS DATA COMERCIO & DISTRIBUICAO LTDA').
contract_metadata_source('contrato_ocs_103_2026','contratado','doc_ocs_103_2026',1).
contract_metadata('contrato_ocs_103_2026','contratante','BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES').
contract_metadata_source('contrato_ocs_103_2026','contratante','doc_ocs_103_2026',1).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00001','Preambulo','CONTRATO SAP Nº 4400006930').
clause_of('c103_2026_main_00001','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',1,'Preambulo','CONTRATO SAP Nº 4400006930').
contract_source_location('doc_ocs_103_2026',1,pages([1])).
contract_provenance('c103_2026_main_00001','doc_ocs_103_2026',paragraphs([1])).
contract_provenance_page('c103_2026_main_00001','doc_ocs_103_2026',pages([1])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00002','Preambulo','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E VS DATA COMERCIO & DISTRIBUICAO LTDA, NA FORMA ABAIXO:').
clause_of('c103_2026_main_00002','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',2,'Preambulo','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E VS DATA COMERCIO & DISTRIBUICAO LTDA, NA FORMA ABAIXO:').
contract_source_location('doc_ocs_103_2026',2,pages([1])).
contract_provenance('c103_2026_main_00002','doc_ocs_103_2026',paragraphs([2])).
contract_provenance_page('c103_2026_main_00002','doc_ocs_103_2026',pages([1])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00003','Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e VS DATA COMERCIO & DISTRIBUICAO LTDA, com sede na Avenida Silva Jardim, 2600, conjunto 204, condomínio New Zealand Empresarial, bairro Água Verde, Curitiba, Paraná, CEP 80.240- 020, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o nº 07.268.152/0001-19 e FILIAL na ROD. ANTONIO HEIL, 6250, KM 06 GALPAOC MODULO 38, bairro Itaipava, Itajaí, Santa Catarina, CEP 88.318-112, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o nº 07.268.152/0004-61, doravante denominado simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 008/2026 - BNDES, autorizado em 25/02/2026, por intermédio da IP ATI/DESET nº 006/2026, de 12/02/2026, conforme previsão orçamentária sob as rubricas: n° 3101700010, centro de custo nº ATI/DESET; e 3101700040, centro de custo nº CC TI1; observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
clause_of('c103_2026_main_00003','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',3,'Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e VS DATA COMERCIO & DISTRIBUICAO LTDA, com sede na Avenida Silva Jardim, 2600, conjunto 204, condomínio New Zealand Empresarial, bairro Água Verde, Curitiba, Paraná, CEP 80.240- 020, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o nº 07.268.152/0001-19 e FILIAL na ROD. ANTONIO HEIL, 6250, KM 06 GALPAOC MODULO 38, bairro Itaipava, Itajaí, Santa Catarina, CEP 88.318-112, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o nº 07.268.152/0004-61, doravante denominado simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 008/2026 - BNDES, autorizado em 25/02/2026, por intermédio da IP ATI/DESET nº 006/2026, de 12/02/2026, conforme previsão orçamentária sob as rubricas: n° 3101700010, centro de custo nº ATI/DESET; e 3101700040, centro de custo nº CC TI1; observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
contract_source_location('doc_ocs_103_2026',3,pages([1])).
contract_provenance('c103_2026_main_00003','doc_ocs_103_2026',paragraphs([3])).
contract_provenance_page('c103_2026_main_00003','doc_ocs_103_2026',pages([1])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00004','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a aquisição de solução de virtualização de mídias magnéticas, Virtual Tape System (VTS), modelo IBM TS7780 (3948-VEF), para o Data Center alternativo do BNDES, contemplando a contratação dos serviços de instalação e configuração da solução, treinamento, atualização do VTS do Data Center principal, serviço').
clause_of('c103_2026_main_00004','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',4,'CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a aquisição de solução de virtualização de mídias magnéticas, Virtual Tape System (VTS), modelo IBM TS7780 (3948-VEF), para o Data Center alternativo do BNDES, contemplando a contratação dos serviços de instalação e configuração da solução, treinamento, atualização do VTS do Data Center principal, serviço').
contract_source_location('doc_ocs_103_2026',4,pages([1])).
contract_provenance('c103_2026_main_00004','doc_ocs_103_2026',paragraphs([4])).
contract_provenance_page('c103_2026_main_00004','doc_ocs_103_2026',pages([1])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00005','CLÁUSULA PRIMEIRA – OBJETO','de armazenamento em nuvem e assistência técnica, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 008/2026 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c103_2026_main_00005','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',5,'CLÁUSULA PRIMEIRA – OBJETO','de armazenamento em nuvem e assistência técnica, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 008/2026 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_103_2026',5,pages([2])).
contract_provenance('c103_2026_main_00005','doc_ocs_103_2026',paragraphs([5])).
contract_provenance_page('c103_2026_main_00005','doc_ocs_103_2026',pages([2])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00006','CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração de:').
clause_of('c103_2026_main_00006','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',6,'CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração de:').
contract_source_location('doc_ocs_103_2026',6,pages([2])).
contract_provenance('c103_2026_main_00006','doc_ocs_103_2026',paragraphs([6])).
contract_provenance_page('c103_2026_main_00006','doc_ocs_103_2026',pages([2])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00007','CLÁUSULA SEGUNDA – VIGÊNCIA','(i) até 7 (sete) meses, a contar da data da assinatura do contrato, em relação ao Fornecimento do Hardware e Software da Solução (VTS), ao Fornecimento do Hardware e Software da Atualização do VTS do DC principal, ao Serviço de Instalação e Configuração e ao Serviço de Treinamento; e (ii) de 36 (trinta e seis) meses contados da data de emissão do Termo de Recebimento Definitivo da Instalação e Configuração, em relação aos serviços de Assistência Técnica e de Armazenamento em Nuvem, podendo ser prorrogado, mediante aditivo, por mais até 36 (trinta e seis) meses.').
clause_of('c103_2026_main_00007','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',7,'CLÁUSULA SEGUNDA – VIGÊNCIA','(i) até 7 (sete) meses, a contar da data da assinatura do contrato, em relação ao Fornecimento do Hardware e Software da Solução (VTS), ao Fornecimento do Hardware e Software da Atualização do VTS do DC principal, ao Serviço de Instalação e Configuração e ao Serviço de Treinamento; e (ii) de 36 (trinta e seis) meses contados da data de emissão do Termo de Recebimento Definitivo da Instalação e Configuração, em relação aos serviços de Assistência Técnica e de Armazenamento em Nuvem, podendo ser prorrogado, mediante aditivo, por mais até 36 (trinta e seis) meses.').
contract_source_location('doc_ocs_103_2026',7,pages([2])).
contract_provenance('c103_2026_main_00007','doc_ocs_103_2026',paragraphs([7])).
contract_provenance_page('c103_2026_main_00007','doc_ocs_103_2026',pages([2])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00008','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato.').
clause_of('c103_2026_main_00008','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',8,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato.').
contract_source_location('doc_ocs_103_2026',8,pages([2])).
contract_provenance('c103_2026_main_00008','doc_ocs_103_2026',paragraphs([8])).
contract_provenance_page('c103_2026_main_00008','doc_ocs_103_2026',pages([2])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00009','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual.').
clause_of('c103_2026_main_00009','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',9,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual.').
contract_source_location('doc_ocs_103_2026',9,pages([2])).
contract_provenance('c103_2026_main_00009','doc_ocs_103_2026',paragraphs([9])).
contract_provenance_page('c103_2026_main_00009','doc_ocs_103_2026',pages([2])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00010','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando- se a assinatura do CONTRATADO').
clause_of('c103_2026_main_00010','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',10,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando- se a assinatura do CONTRATADO').
contract_source_location('doc_ocs_103_2026',10,pages([2])).
contract_provenance('c103_2026_main_00010','doc_ocs_103_2026',paragraphs([10])).
contract_provenance_page('c103_2026_main_00010','doc_ocs_103_2026',pages([2])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00011','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato.').
clause_of('c103_2026_main_00011','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',11,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato.').
contract_source_location('doc_ocs_103_2026',11,pages([2])).
contract_provenance('c103_2026_main_00011','doc_ocs_103_2026',paragraphs([11])).
contract_provenance_page('c103_2026_main_00011','doc_ocs_103_2026',pages([2])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00012','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO','A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c103_2026_main_00012','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',12,'CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO','A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_103_2026',12,pages([3])).
contract_provenance('c103_2026_main_00012','doc_ocs_103_2026',paragraphs([12])).
contract_provenance_page('c103_2026_main_00012','doc_ocs_103_2026',pages([3])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00013','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c103_2026_main_00013','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',13,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_103_2026',13,pages([3])).
contract_provenance('c103_2026_main_00013','doc_ocs_103_2026',paragraphs([13])).
contract_provenance_page('c103_2026_main_00013','doc_ocs_103_2026',pages([3])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00014','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
clause_of('c103_2026_main_00014','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',14,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
contract_source_location('doc_ocs_103_2026',14,pages([3])).
contract_provenance('c103_2026_main_00014','doc_ocs_103_2026',paragraphs([14])).
contract_provenance_page('c103_2026_main_00014','doc_ocs_103_2026',pages([3])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00015','CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através do Gestor mencionado na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c103_2026_main_00015','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',15,'CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através do Gestor mencionado na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_103_2026',15,pages([3])).
contract_provenance('c103_2026_main_00015','doc_ocs_103_2026',paragraphs([15])).
contract_provenance_page('c103_2026_main_00015','doc_ocs_103_2026',pages([3])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00016','CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 3.157.800,00 (três milhões, cento e cinquenta e sete mil e oitocentos reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
clause_of('c103_2026_main_00016','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',16,'CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 3.157.800,00 (três milhões, cento e cinquenta e sete mil e oitocentos reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
contract_source_location('doc_ocs_103_2026',16,pages([3])).
contract_provenance('c103_2026_main_00016','doc_ocs_103_2026',paragraphs([16])).
contract_provenance_page('c103_2026_main_00016','doc_ocs_103_2026',pages([3])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00017','CLÁUSULA SEXTA – PREÇO','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
clause_of('c103_2026_main_00017','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',17,'CLÁUSULA SEXTA – PREÇO','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
contract_source_location('doc_ocs_103_2026',17,pages([3])).
contract_provenance('c103_2026_main_00017','doc_ocs_103_2026',paragraphs([17])).
contract_provenance_page('c103_2026_main_00017','doc_ocs_103_2026',pages([3])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00018','CLÁUSULA SEXTA – PREÇO','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
clause_of('c103_2026_main_00018','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',18,'CLÁUSULA SEXTA – PREÇO','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
contract_source_location('doc_ocs_103_2026',18,pages([4])).
contract_provenance('c103_2026_main_00018','doc_ocs_103_2026',paragraphs([18])).
contract_provenance_page('c103_2026_main_00018','doc_ocs_103_2026',pages([4])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00019','CLÁUSULA SEXTA – PREÇO','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
clause_of('c103_2026_main_00019','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',19,'CLÁUSULA SEXTA – PREÇO','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
contract_source_location('doc_ocs_103_2026',19,pages([4])).
contract_provenance('c103_2026_main_00019','doc_ocs_103_2026',paragraphs([19])).
contract_provenance_page('c103_2026_main_00019','doc_ocs_103_2026',pages([4])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00020','CLÁUSULA SEXTA – PREÇO','Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
clause_of('c103_2026_main_00020','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',20,'CLÁUSULA SEXTA – PREÇO','Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
contract_source_location('doc_ocs_103_2026',20,pages([4])).
contract_provenance('c103_2026_main_00020','doc_ocs_103_2026',paragraphs([20])).
contract_provenance_page('c103_2026_main_00020','doc_ocs_103_2026',pages([4])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00021','CLÁUSULA SÉTIMA – PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
clause_of('c103_2026_main_00021','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',21,'CLÁUSULA SÉTIMA – PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
contract_source_location('doc_ocs_103_2026',21,pages([4])).
contract_provenance('c103_2026_main_00021','doc_ocs_103_2026',paragraphs([21])).
contract_provenance_page('c103_2026_main_00021','doc_ocs_103_2026',pages([4])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00022','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
clause_of('c103_2026_main_00022','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',22,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
contract_source_location('doc_ocs_103_2026',22,pages([4])).
contract_provenance('c103_2026_main_00022','doc_ocs_103_2026',paragraphs([22])).
contract_provenance_page('c103_2026_main_00022','doc_ocs_103_2026',pages([4])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00023','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
clause_of('c103_2026_main_00023','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',23,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
contract_source_location('doc_ocs_103_2026',23,pages([4])).
contract_provenance('c103_2026_main_00023','doc_ocs_103_2026',paragraphs([23])).
contract_provenance_page('c103_2026_main_00023','doc_ocs_103_2026',pages([4])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00024','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
clause_of('c103_2026_main_00024','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',24,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
contract_source_location('doc_ocs_103_2026',24,pages([5])).
contract_provenance('c103_2026_main_00024','doc_ocs_103_2026',paragraphs([24])).
contract_provenance_page('c103_2026_main_00024','doc_ocs_103_2026',pages([5])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00025','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quarto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
clause_of('c103_2026_main_00025','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',25,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quarto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
contract_source_location('doc_ocs_103_2026',25,pages([5])).
contract_provenance('c103_2026_main_00025','doc_ocs_103_2026',paragraphs([25])).
contract_provenance_page('c103_2026_main_00025','doc_ocs_103_2026',pages([5])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00026','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quinto O BNDES não efetuará pagamento diretamente em favor do(s) Subcontratado(s).').
clause_of('c103_2026_main_00026','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',26,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quinto O BNDES não efetuará pagamento diretamente em favor do(s) Subcontratado(s).').
contract_source_location('doc_ocs_103_2026',26,pages([5])).
contract_provenance('c103_2026_main_00026','doc_ocs_103_2026',paragraphs([26])).
contract_provenance_page('c103_2026_main_00026','doc_ocs_103_2026',pages([5])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00027','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sexto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
clause_of('c103_2026_main_00027','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',27,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sexto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
contract_source_location('doc_ocs_103_2026',27,pages([5])).
contract_provenance('c103_2026_main_00027','doc_ocs_103_2026',paragraphs([27])).
contract_provenance_page('c103_2026_main_00027','doc_ocs_103_2026',pages([5])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00028','CLÁUSULA SÉTIMA – PAGAMENTO','I. número da Ordem de Compra/Serviço – OCS;').
clause_of('c103_2026_main_00028','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',28,'CLÁUSULA SÉTIMA – PAGAMENTO','I. número da Ordem de Compra/Serviço – OCS;').
contract_source_location('doc_ocs_103_2026',28,pages([5])).
contract_provenance('c103_2026_main_00028','doc_ocs_103_2026',paragraphs([28])).
contract_provenance_page('c103_2026_main_00028','doc_ocs_103_2026',pages([5])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00029','CLÁUSULA SÉTIMA – PAGAMENTO','II. número SAP do Contrato;').
clause_of('c103_2026_main_00029','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',29,'CLÁUSULA SÉTIMA – PAGAMENTO','II. número SAP do Contrato;').
contract_source_location('doc_ocs_103_2026',29,pages([5])).
contract_provenance('c103_2026_main_00029','doc_ocs_103_2026',paragraphs([29])).
contract_provenance_page('c103_2026_main_00029','doc_ocs_103_2026',pages([5])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00030','CLÁUSULA SÉTIMA – PAGAMENTO','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
clause_of('c103_2026_main_00030','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',30,'CLÁUSULA SÉTIMA – PAGAMENTO','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_103_2026',30,pages([5])).
contract_provenance('c103_2026_main_00030','doc_ocs_103_2026',paragraphs([30])).
contract_provenance_page('c103_2026_main_00030','doc_ocs_103_2026',pages([5])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00031','CLÁUSULA SÉTIMA – PAGAMENTO','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
clause_of('c103_2026_main_00031','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',31,'CLÁUSULA SÉTIMA – PAGAMENTO','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_103_2026',31,pages([5])).
contract_provenance('c103_2026_main_00031','doc_ocs_103_2026',paragraphs([31])).
contract_provenance_page('c103_2026_main_00031','doc_ocs_103_2026',pages([5])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00032','CLÁUSULA SÉTIMA – PAGAMENTO','V. descrição detalhada do objeto executado e dos respectivos valores;').
clause_of('c103_2026_main_00032','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',32,'CLÁUSULA SÉTIMA – PAGAMENTO','V. descrição detalhada do objeto executado e dos respectivos valores;').
contract_source_location('doc_ocs_103_2026',32,pages([5])).
contract_provenance('c103_2026_main_00032','doc_ocs_103_2026',paragraphs([32])).
contract_provenance_page('c103_2026_main_00032','doc_ocs_103_2026',pages([5])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00033','CLÁUSULA SÉTIMA – PAGAMENTO','VI. período de referência da execução do objeto;').
clause_of('c103_2026_main_00033','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',33,'CLÁUSULA SÉTIMA – PAGAMENTO','VI. período de referência da execução do objeto;').
contract_source_location('doc_ocs_103_2026',33,pages([5])).
contract_provenance('c103_2026_main_00033','doc_ocs_103_2026',paragraphs([33])).
contract_provenance_page('c103_2026_main_00033','doc_ocs_103_2026',pages([5])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00034','CLÁUSULA SÉTIMA – PAGAMENTO','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
clause_of('c103_2026_main_00034','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',34,'CLÁUSULA SÉTIMA – PAGAMENTO','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
contract_source_location('doc_ocs_103_2026',34,pages([5])).
contract_provenance('c103_2026_main_00034','doc_ocs_103_2026',paragraphs([34])).
contract_provenance_page('c103_2026_main_00034','doc_ocs_103_2026',pages([5])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00035','CLÁUSULA SÉTIMA – PAGAMENTO','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
clause_of('c103_2026_main_00035','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',35,'CLÁUSULA SÉTIMA – PAGAMENTO','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_103_2026',35,pages([5])).
contract_provenance('c103_2026_main_00035','doc_ocs_103_2026',paragraphs([35])).
contract_provenance_page('c103_2026_main_00035','doc_ocs_103_2026',pages([5])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00036','CLÁUSULA SÉTIMA – PAGAMENTO','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
clause_of('c103_2026_main_00036','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',36,'CLÁUSULA SÉTIMA – PAGAMENTO','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
contract_source_location('doc_ocs_103_2026',36,pages([5])).
contract_provenance('c103_2026_main_00036','doc_ocs_103_2026',paragraphs([36])).
contract_provenance_page('c103_2026_main_00036','doc_ocs_103_2026',pages([5])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00037','CLÁUSULA SÉTIMA – PAGAMENTO','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
clause_of('c103_2026_main_00037','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',37,'CLÁUSULA SÉTIMA – PAGAMENTO','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
contract_source_location('doc_ocs_103_2026',37,pages([5])).
contract_provenance('c103_2026_main_00037','doc_ocs_103_2026',paragraphs([37])).
contract_provenance_page('c103_2026_main_00037','doc_ocs_103_2026',pages([5])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00038','CLÁUSULA SÉTIMA – PAGAMENTO','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
clause_of('c103_2026_main_00038','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',38,'CLÁUSULA SÉTIMA – PAGAMENTO','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
contract_source_location('doc_ocs_103_2026',38,pages([5])).
contract_provenance('c103_2026_main_00038','doc_ocs_103_2026',paragraphs([38])).
contract_provenance_page('c103_2026_main_00038','doc_ocs_103_2026',pages([5])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00039','CLÁUSULA SÉTIMA – PAGAMENTO','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
clause_of('c103_2026_main_00039','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',39,'CLÁUSULA SÉTIMA – PAGAMENTO','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
contract_source_location('doc_ocs_103_2026',39,pages([6])).
contract_provenance('c103_2026_main_00039','doc_ocs_103_2026',paragraphs([39])).
contract_provenance_page('c103_2026_main_00039','doc_ocs_103_2026',pages([6])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00040','CLÁUSULA SÉTIMA – PAGAMENTO','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF; e').
clause_of('c103_2026_main_00040','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',40,'CLÁUSULA SÉTIMA – PAGAMENTO','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF; e').
contract_source_location('doc_ocs_103_2026',40,pages([6])).
contract_provenance('c103_2026_main_00040','doc_ocs_103_2026',paragraphs([40])).
contract_provenance_page('c103_2026_main_00040','doc_ocs_103_2026',pages([6])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00041','CLÁUSULA SÉTIMA – PAGAMENTO','XIV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
clause_of('c103_2026_main_00041','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',41,'CLÁUSULA SÉTIMA – PAGAMENTO','XIV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
contract_source_location('doc_ocs_103_2026',41,pages([6])).
contract_provenance('c103_2026_main_00041','doc_ocs_103_2026',paragraphs([41])).
contract_provenance_page('c103_2026_main_00041','doc_ocs_103_2026',pages([6])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00042','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sétimo Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
clause_of('c103_2026_main_00042','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',42,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sétimo Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
contract_source_location('doc_ocs_103_2026',42,pages([6])).
contract_provenance('c103_2026_main_00042','doc_ocs_103_2026',paragraphs([42])).
contract_provenance_page('c103_2026_main_00042','doc_ocs_103_2026',pages([6])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00043','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Oitavo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
clause_of('c103_2026_main_00043','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',43,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Oitavo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
contract_source_location('doc_ocs_103_2026',43,pages([6])).
contract_provenance('c103_2026_main_00043','doc_ocs_103_2026',paragraphs([43])).
contract_provenance_page('c103_2026_main_00043','doc_ocs_103_2026',pages([6])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00044','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Nono O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
clause_of('c103_2026_main_00044','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',44,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Nono O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
contract_source_location('doc_ocs_103_2026',44,pages([6])).
contract_provenance('c103_2026_main_00044','doc_ocs_103_2026',paragraphs([44])).
contract_provenance_page('c103_2026_main_00044','doc_ocs_103_2026',pages([6])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00045','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Ao documento fiscal ou equivalente legal deverão ser anexados:').
clause_of('c103_2026_main_00045','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',45,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Ao documento fiscal ou equivalente legal deverão ser anexados:').
contract_source_location('doc_ocs_103_2026',45,pages([6])).
contract_provenance('c103_2026_main_00045','doc_ocs_103_2026',paragraphs([45])).
contract_provenance_page('c103_2026_main_00045','doc_ocs_103_2026',pages([6])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00046','CLÁUSULA SÉTIMA – PAGAMENTO','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
clause_of('c103_2026_main_00046','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',46,'CLÁUSULA SÉTIMA – PAGAMENTO','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
contract_source_location('doc_ocs_103_2026',46,pages([6])).
contract_provenance('c103_2026_main_00046','doc_ocs_103_2026',paragraphs([46])).
contract_provenance_page('c103_2026_main_00046','doc_ocs_103_2026',pages([6])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00047','CLÁUSULA SÉTIMA – PAGAMENTO','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
clause_of('c103_2026_main_00047','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',47,'CLÁUSULA SÉTIMA – PAGAMENTO','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
contract_source_location('doc_ocs_103_2026',47,pages([6])).
contract_provenance('c103_2026_main_00047','doc_ocs_103_2026',paragraphs([47])).
contract_provenance_page('c103_2026_main_00047','doc_ocs_103_2026',pages([6])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00048','CLÁUSULA SÉTIMA – PAGAMENTO','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
clause_of('c103_2026_main_00048','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',48,'CLÁUSULA SÉTIMA – PAGAMENTO','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
contract_source_location('doc_ocs_103_2026',48,pages([7])).
contract_provenance('c103_2026_main_00048','doc_ocs_103_2026',paragraphs([48])).
contract_provenance_page('c103_2026_main_00048','doc_ocs_103_2026',pages([7])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00049','CLÁUSULA SÉTIMA – PAGAMENTO','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado.').
clause_of('c103_2026_main_00049','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',49,'CLÁUSULA SÉTIMA – PAGAMENTO','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado.').
contract_source_location('doc_ocs_103_2026',49,pages([7])).
contract_provenance('c103_2026_main_00049','doc_ocs_103_2026',paragraphs([49])).
contract_provenance_page('c103_2026_main_00049','doc_ocs_103_2026',pages([7])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00050','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Primeiro Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
clause_of('c103_2026_main_00050','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',50,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Primeiro Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
contract_source_location('doc_ocs_103_2026',50,pages([7])).
contract_provenance('c103_2026_main_00050','doc_ocs_103_2026',paragraphs([50])).
contract_provenance_page('c103_2026_main_00050','doc_ocs_103_2026',pages([7])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00051','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Segundo Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
clause_of('c103_2026_main_00051','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',51,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Segundo Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
contract_source_location('doc_ocs_103_2026',51,pages([7])).
contract_provenance('c103_2026_main_00051','doc_ocs_103_2026',paragraphs([51])).
contract_provenance_page('c103_2026_main_00051','doc_ocs_103_2026',pages([7])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00052','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Terceiro Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
clause_of('c103_2026_main_00052','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',52,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Terceiro Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
contract_source_location('doc_ocs_103_2026',52,pages([7])).
contract_provenance('c103_2026_main_00052','doc_ocs_103_2026',paragraphs([52])).
contract_provenance_page('c103_2026_main_00052','doc_ocs_103_2026',pages([7])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00053','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Quarto No caso de inadimplemento total ou parcial do presente Contrato, o BNDES enviará e-mail ao CONTRATADO, solicitando, conforme o caso, a devolução total ou proporcional dos valores antecipados, que deverá ocorrer no prazo de até 10 (dez)dias corridos, contados da data da solicitação, sob pena de pagamento de multa de 1 % (um por cento) sobre os valores antecipados, por dia de atraso, até o limite de 30 % (trinta por cento).').
clause_of('c103_2026_main_00053','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',53,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Quarto No caso de inadimplemento total ou parcial do presente Contrato, o BNDES enviará e-mail ao CONTRATADO, solicitando, conforme o caso, a devolução total ou proporcional dos valores antecipados, que deverá ocorrer no prazo de até 10 (dez)dias corridos, contados da data da solicitação, sob pena de pagamento de multa de 1 % (um por cento) sobre os valores antecipados, por dia de atraso, até o limite de 30 % (trinta por cento).').
contract_source_location('doc_ocs_103_2026',53,pages([7])).
contract_provenance('c103_2026_main_00053','doc_ocs_103_2026',paragraphs([53])).
contract_provenance_page('c103_2026_main_00053','doc_ocs_103_2026',pages([7])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00054','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Quinto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
clause_of('c103_2026_main_00054','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',54,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Quinto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
contract_source_location('doc_ocs_103_2026',54,pages([7])).
contract_provenance('c103_2026_main_00054','doc_ocs_103_2026',paragraphs([54])).
contract_provenance_page('c103_2026_main_00054','doc_ocs_103_2026',pages([7])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00055','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
clause_of('c103_2026_main_00055','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',55,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
contract_source_location('doc_ocs_103_2026',55,pages([8])).
contract_provenance('c103_2026_main_00055','doc_ocs_103_2026',paragraphs([55])).
contract_provenance_page('c103_2026_main_00055','doc_ocs_103_2026',pages([8])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00056','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 17/03/2026, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento.').
clause_of('c103_2026_main_00056','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',56,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 17/03/2026, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento.').
contract_source_location('doc_ocs_103_2026',56,pages([8])).
contract_provenance('c103_2026_main_00056','doc_ocs_103_2026',paragraphs([56])).
contract_provenance_page('c103_2026_main_00056','doc_ocs_103_2026',pages([8])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00057','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
clause_of('c103_2026_main_00057','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',57,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
contract_source_location('doc_ocs_103_2026',57,pages([8])).
contract_provenance('c103_2026_main_00057','doc_ocs_103_2026',paragraphs([57])).
contract_provenance_page('c103_2026_main_00057','doc_ocs_103_2026',pages([8])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00058','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
clause_of('c103_2026_main_00058','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',58,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
contract_source_location('doc_ocs_103_2026',58,pages([8])).
contract_provenance('c103_2026_main_00058','doc_ocs_103_2026',paragraphs([58])).
contract_provenance_page('c103_2026_main_00058','doc_ocs_103_2026',pages([8])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00059','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
clause_of('c103_2026_main_00059','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',59,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
contract_source_location('doc_ocs_103_2026',59,pages([8])).
contract_provenance('c103_2026_main_00059','doc_ocs_103_2026',paragraphs([59])).
contract_provenance_page('c103_2026_main_00059','doc_ocs_103_2026',pages([8])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00060','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
clause_of('c103_2026_main_00060','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',60,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
contract_source_location('doc_ocs_103_2026',60,pages([8])).
contract_provenance('c103_2026_main_00060','doc_ocs_103_2026',paragraphs([60])).
contract_provenance_page('c103_2026_main_00060','doc_ocs_103_2026',pages([8])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00061','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado,').
clause_of('c103_2026_main_00061','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',61,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado,').
contract_source_location('doc_ocs_103_2026',61,pages([8])).
contract_provenance('c103_2026_main_00061','doc_ocs_103_2026',paragraphs([61])).
contract_provenance_page('c103_2026_main_00061','doc_ocs_103_2026',pages([8])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00062','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
clause_of('c103_2026_main_00062','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',62,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
contract_source_location('doc_ocs_103_2026',62,pages([9])).
contract_provenance('c103_2026_main_00062','doc_ocs_103_2026',paragraphs([62])).
contract_provenance_page('c103_2026_main_00062','doc_ocs_103_2026',pages([9])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00063','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
clause_of('c103_2026_main_00063','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',63,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
contract_source_location('doc_ocs_103_2026',63,pages([9])).
contract_provenance('c103_2026_main_00063','doc_ocs_103_2026',paragraphs([63])).
contract_provenance_page('c103_2026_main_00063','doc_ocs_103_2026',pages([9])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00064','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
clause_of('c103_2026_main_00064','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',64,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
contract_source_location('doc_ocs_103_2026',64,pages([9])).
contract_provenance('c103_2026_main_00064','doc_ocs_103_2026',paragraphs([64])).
contract_provenance_page('c103_2026_main_00064','doc_ocs_103_2026',pages([9])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00065','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
clause_of('c103_2026_main_00065','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',65,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
contract_source_location('doc_ocs_103_2026',65,pages([9])).
contract_provenance('c103_2026_main_00065','doc_ocs_103_2026',paragraphs([65])).
contract_provenance_page('c103_2026_main_00065','doc_ocs_103_2026',pages([9])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00066','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
clause_of('c103_2026_main_00066','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',66,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
contract_source_location('doc_ocs_103_2026',66,pages([9])).
contract_provenance('c103_2026_main_00066','doc_ocs_103_2026',paragraphs([66])).
contract_provenance_page('c103_2026_main_00066','doc_ocs_103_2026',pages([9])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00067','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar- se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
clause_of('c103_2026_main_00067','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',67,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar- se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
contract_source_location('doc_ocs_103_2026',67,pages([9])).
contract_provenance('c103_2026_main_00067','doc_ocs_103_2026',paragraphs([67])).
contract_provenance_page('c103_2026_main_00067','doc_ocs_103_2026',pages([9])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00068','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico-financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este:').
clause_of('c103_2026_main_00068','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',68,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico-financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este:').
contract_source_location('doc_ocs_103_2026',68,pages([9])).
contract_provenance('c103_2026_main_00068','doc_ocs_103_2026',paragraphs([68])).
contract_provenance_page('c103_2026_main_00068','doc_ocs_103_2026',pages([9])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00069','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou').
clause_of('c103_2026_main_00069','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',69,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou').
contract_source_location('doc_ocs_103_2026',69,pages([9])).
contract_provenance('c103_2026_main_00069','doc_ocs_103_2026',paragraphs([69])).
contract_provenance_page('c103_2026_main_00069','doc_ocs_103_2026',pages([9])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00070','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior.').
clause_of('c103_2026_main_00070','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',70,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior.').
contract_source_location('doc_ocs_103_2026',70,pages([9])).
contract_provenance('c103_2026_main_00070','doc_ocs_103_2026',paragraphs([70])).
contract_provenance_page('c103_2026_main_00070','doc_ocs_103_2026',pages([9])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00071','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo.').
clause_of('c103_2026_main_00071','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',71,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo.').
contract_source_location('doc_ocs_103_2026',71,pages([10])).
contract_provenance('c103_2026_main_00071','doc_ocs_103_2026',paragraphs([71])).
contract_provenance_page('c103_2026_main_00071','doc_ocs_103_2026',pages([10])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00072','CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
clause_of('c103_2026_main_00072','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',72,'CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
contract_source_location('doc_ocs_103_2026',72,pages([10])).
contract_provenance('c103_2026_main_00072','doc_ocs_103_2026',paragraphs([72])).
contract_provenance_page('c103_2026_main_00072','doc_ocs_103_2026',pages([10])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00073','CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
clause_of('c103_2026_main_00073','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',73,'CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
contract_source_location('doc_ocs_103_2026',73,pages([10])).
contract_provenance('c103_2026_main_00073','doc_ocs_103_2026',paragraphs([73])).
contract_provenance_page('c103_2026_main_00073','doc_ocs_103_2026',pages([10])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00074','CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
clause_of('c103_2026_main_00074','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',74,'CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
contract_source_location('doc_ocs_103_2026',74,pages([10])).
contract_provenance('c103_2026_main_00074','doc_ocs_103_2026',paragraphs([74])).
contract_provenance_page('c103_2026_main_00074','doc_ocs_103_2026',pages([10])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00075','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 157.890,00 (cento e cinquenta e sete mil e novecentos e noventa reais), equivalente a 5% (cinco por cento) sobre o valor global do contrato, que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
clause_of('c103_2026_main_00075','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',75,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 157.890,00 (cento e cinquenta e sete mil e novecentos e noventa reais), equivalente a 5% (cinco por cento) sobre o valor global do contrato, que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
contract_source_location('doc_ocs_103_2026',75,pages([10])).
contract_provenance('c103_2026_main_00075','doc_ocs_103_2026',paragraphs([75])).
contract_provenance_page('c103_2026_main_00075','doc_ocs_103_2026',pages([10])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00076','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação;').
clause_of('c103_2026_main_00076','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',76,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação;').
contract_source_location('doc_ocs_103_2026',76,pages([10])).
contract_provenance('c103_2026_main_00076','doc_ocs_103_2026',paragraphs([76])).
contract_provenance_page('c103_2026_main_00076','doc_ocs_103_2026',pages([10])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00077','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente:').
clause_of('c103_2026_main_00077','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',77,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente:').
contract_source_location('doc_ocs_103_2026',77,pages([10])).
contract_provenance('c103_2026_main_00077','doc_ocs_103_2026',paragraphs([77])).
contract_provenance_page('c103_2026_main_00077','doc_ocs_103_2026',pages([10])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00078','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes.').
clause_of('c103_2026_main_00078','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',78,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes.').
contract_source_location('doc_ocs_103_2026',78,pages([11])).
contract_provenance('c103_2026_main_00078','doc_ocs_103_2026',paragraphs([78])).
contract_provenance_page('c103_2026_main_00078','doc_ocs_103_2026',pages([11])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00079','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
clause_of('c103_2026_main_00079','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',79,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
contract_source_location('doc_ocs_103_2026',79,pages([11])).
contract_provenance('c103_2026_main_00079','doc_ocs_103_2026',paragraphs([79])).
contract_provenance_page('c103_2026_main_00079','doc_ocs_103_2026',pages([11])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00080','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
clause_of('c103_2026_main_00080','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',80,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
contract_source_location('doc_ocs_103_2026',80,pages([11])).
contract_provenance('c103_2026_main_00080','doc_ocs_103_2026',paragraphs([80])).
contract_provenance_page('c103_2026_main_00080','doc_ocs_103_2026',pages([11])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00081','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c103_2026_main_00081','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',81,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_103_2026',81,pages([11])).
contract_provenance('c103_2026_main_00081','doc_ocs_103_2026',paragraphs([81])).
contract_provenance_page('c103_2026_main_00081','doc_ocs_103_2026',pages([11])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00082','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES.').
clause_of('c103_2026_main_00082','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',82,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES.').
contract_source_location('doc_ocs_103_2026',82,pages([11])).
contract_provenance('c103_2026_main_00082','doc_ocs_103_2026',paragraphs([82])).
contract_provenance_page('c103_2026_main_00082','doc_ocs_103_2026',pages([11])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00083','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.').
clause_of('c103_2026_main_00083','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',83,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.').
contract_source_location('doc_ocs_103_2026',83,pages([12])).
contract_provenance('c103_2026_main_00083','doc_ocs_103_2026',paragraphs([83])).
contract_provenance_page('c103_2026_main_00083','doc_ocs_103_2026',pages([12])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00084','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Quinto A garantia contratual deverá cobrir:').
clause_of('c103_2026_main_00084','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',84,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Quinto A garantia contratual deverá cobrir:').
contract_source_location('doc_ocs_103_2026',84,pages([12])).
contract_provenance('c103_2026_main_00084','doc_ocs_103_2026',paragraphs([84])).
contract_provenance_page('c103_2026_main_00084','doc_ocs_103_2026',pages([12])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00085','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento;').
clause_of('c103_2026_main_00085','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',85,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento;').
contract_source_location('doc_ocs_103_2026',85,pages([12])).
contract_provenance('c103_2026_main_00085','doc_ocs_103_2026',paragraphs([85])).
contract_provenance_page('c103_2026_main_00085','doc_ocs_103_2026',pages([12])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00086','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral;').
clause_of('c103_2026_main_00086','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',86,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral;').
contract_source_location('doc_ocs_103_2026',86,pages([12])).
contract_provenance('c103_2026_main_00086','doc_ocs_103_2026',paragraphs([86])).
contract_provenance_page('c103_2026_main_00086','doc_ocs_103_2026',pages([12])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00087','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes;').
clause_of('c103_2026_main_00087','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',87,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes;').
contract_source_location('doc_ocs_103_2026',87,pages([12])).
contract_provenance('c103_2026_main_00087','doc_ocs_103_2026',paragraphs([87])).
contract_provenance_page('c103_2026_main_00087','doc_ocs_103_2026',pages([12])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00088','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato;').
clause_of('c103_2026_main_00088','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',88,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato;').
contract_source_location('doc_ocs_103_2026',88,pages([12])).
contract_provenance('c103_2026_main_00088','doc_ocs_103_2026',paragraphs([88])).
contract_provenance_page('c103_2026_main_00088','doc_ocs_103_2026',pages([12])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00089','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO;').
clause_of('c103_2026_main_00089','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',89,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO;').
contract_source_location('doc_ocs_103_2026',89,pages([12])).
contract_provenance('c103_2026_main_00089','doc_ocs_103_2026',paragraphs([89])).
contract_provenance_page('c103_2026_main_00089','doc_ocs_103_2026',pages([12])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00090','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva.').
clause_of('c103_2026_main_00090','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',90,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva.').
contract_source_location('doc_ocs_103_2026',90,pages([12])).
contract_provenance('c103_2026_main_00090','doc_ocs_103_2026',paragraphs([90])).
contract_provenance_page('c103_2026_main_00090','doc_ocs_103_2026',pages([12])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00091','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Sexto Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual.').
clause_of('c103_2026_main_00091','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',91,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Sexto Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual.').
contract_source_location('doc_ocs_103_2026',91,pages([12])).
contract_provenance('c103_2026_main_00091','doc_ocs_103_2026',paragraphs([91])).
contract_provenance_page('c103_2026_main_00091','doc_ocs_103_2026',pages([12])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00092','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Sétimo Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber.').
clause_of('c103_2026_main_00092','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',92,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Sétimo Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber.').
contract_source_location('doc_ocs_103_2026',92,pages([12])).
contract_provenance('c103_2026_main_00092','doc_ocs_103_2026',paragraphs([92])).
contract_provenance_page('c103_2026_main_00092','doc_ocs_103_2026',pages([12])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00093','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
clause_of('c103_2026_main_00093','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',93,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
contract_source_location('doc_ocs_103_2026',93,pages([13])).
contract_provenance('c103_2026_main_00093','doc_ocs_103_2026',paragraphs([93])).
contract_provenance_page('c103_2026_main_00093','doc_ocs_103_2026',pages([13])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00094','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of('c103_2026_main_00094','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',94,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
contract_source_location('doc_ocs_103_2026',94,pages([13])).
contract_provenance('c103_2026_main_00094','doc_ocs_103_2026',paragraphs([94])).
contract_provenance_page('c103_2026_main_00094','doc_ocs_103_2026',pages([13])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00095','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
clause_of('c103_2026_main_00095','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',95,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
contract_source_location('doc_ocs_103_2026',95,pages([13])).
contract_provenance('c103_2026_main_00095','doc_ocs_103_2026',paragraphs([95])).
contract_provenance_page('c103_2026_main_00095','doc_ocs_103_2026',pages([13])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00096','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
clause_of('c103_2026_main_00096','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',96,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
contract_source_location('doc_ocs_103_2026',96,pages([13])).
contract_provenance('c103_2026_main_00096','doc_ocs_103_2026',paragraphs([96])).
contract_provenance_page('c103_2026_main_00096','doc_ocs_103_2026',pages([13])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00097','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
clause_of('c103_2026_main_00097','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',97,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
contract_source_location('doc_ocs_103_2026',97,pages([13])).
contract_provenance('c103_2026_main_00097','doc_ocs_103_2026',paragraphs([97])).
contract_provenance_page('c103_2026_main_00097','doc_ocs_103_2026',pages([13])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00098','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
clause_of('c103_2026_main_00098','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',98,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
contract_source_location('doc_ocs_103_2026',98,pages([13])).
contract_provenance('c103_2026_main_00098','doc_ocs_103_2026',paragraphs([98])).
contract_provenance_page('c103_2026_main_00098','doc_ocs_103_2026',pages([13])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00099','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
clause_of('c103_2026_main_00099','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',99,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
contract_source_location('doc_ocs_103_2026',99,pages([13])).
contract_provenance('c103_2026_main_00099','doc_ocs_103_2026',paragraphs([99])).
contract_provenance_page('c103_2026_main_00099','doc_ocs_103_2026',pages([13])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00100','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
clause_of('c103_2026_main_00100','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',100,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
contract_source_location('doc_ocs_103_2026',100,pages([13])).
contract_provenance('c103_2026_main_00100','doc_ocs_103_2026',paragraphs([100])).
contract_provenance_page('c103_2026_main_00100','doc_ocs_103_2026',pages([13])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00101','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
clause_of('c103_2026_main_00101','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',101,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
contract_source_location('doc_ocs_103_2026',101,pages([13])).
contract_provenance('c103_2026_main_00101','doc_ocs_103_2026',paragraphs([101])).
contract_provenance_page('c103_2026_main_00101','doc_ocs_103_2026',pages([13])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00102','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
clause_of('c103_2026_main_00102','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',102,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
contract_source_location('doc_ocs_103_2026',102,pages([13])).
contract_provenance('c103_2026_main_00102','doc_ocs_103_2026',paragraphs([102])).
contract_provenance_page('c103_2026_main_00102','doc_ocs_103_2026',pages([13])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00103','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
clause_of('c103_2026_main_00103','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',103,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
contract_source_location('doc_ocs_103_2026',103,pages([13])).
contract_provenance('c103_2026_main_00103','doc_ocs_103_2026',paragraphs([103])).
contract_provenance_page('c103_2026_main_00103','doc_ocs_103_2026',pages([13])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00104','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XI. fornecer informações para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climático, relacionados ao objeto do contrato.').
clause_of('c103_2026_main_00104','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',104,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XI. fornecer informações para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climático, relacionados ao objeto do contrato.').
contract_source_location('doc_ocs_103_2026',104,pages([13])).
contract_provenance('c103_2026_main_00104','doc_ocs_103_2026',paragraphs([104])).
contract_provenance_page('c103_2026_main_00104','doc_ocs_103_2026',pages([13])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00105','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XII. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal.').
clause_of('c103_2026_main_00105','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',105,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XII. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal.').
contract_source_location('doc_ocs_103_2026',105,pages([14])).
contract_provenance('c103_2026_main_00105','doc_ocs_103_2026',paragraphs([105])).
contract_provenance_page('c103_2026_main_00105','doc_ocs_103_2026',pages([14])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00106','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIII. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES;').
clause_of('c103_2026_main_00106','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',106,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIII. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES;').
contract_source_location('doc_ocs_103_2026',106,pages([14])).
contract_provenance('c103_2026_main_00106','doc_ocs_103_2026',paragraphs([106])).
contract_provenance_page('c103_2026_main_00106','doc_ocs_103_2026',pages([14])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00107','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IX. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
clause_of('c103_2026_main_00107','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',107,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IX. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
contract_source_location('doc_ocs_103_2026',107,pages([14])).
contract_provenance('c103_2026_main_00107','doc_ocs_103_2026',paragraphs([107])).
contract_provenance_page('c103_2026_main_00107','doc_ocs_103_2026',pages([14])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00108','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
clause_of('c103_2026_main_00108','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',108,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
contract_source_location('doc_ocs_103_2026',108,pages([14])).
contract_provenance('c103_2026_main_00108','doc_ocs_103_2026',paragraphs([108])).
contract_provenance_page('c103_2026_main_00108','doc_ocs_103_2026',pages([14])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00109','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
clause_of('c103_2026_main_00109','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',109,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
contract_source_location('doc_ocs_103_2026',109,pages([14])).
contract_provenance('c103_2026_main_00109','doc_ocs_103_2026',paragraphs([109])).
contract_provenance_page('c103_2026_main_00109','doc_ocs_103_2026',pages([14])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00110','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
clause_of('c103_2026_main_00110','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',110,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
contract_source_location('doc_ocs_103_2026',110,pages([14])).
contract_provenance('c103_2026_main_00110','doc_ocs_103_2026',paragraphs([110])).
contract_provenance_page('c103_2026_main_00110','doc_ocs_103_2026',pages([14])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00111','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
clause_of('c103_2026_main_00111','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',111,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
contract_source_location('doc_ocs_103_2026',111,pages([14])).
contract_provenance('c103_2026_main_00111','doc_ocs_103_2026',paragraphs([111])).
contract_provenance_page('c103_2026_main_00111','doc_ocs_103_2026',pages([14])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00112','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
clause_of('c103_2026_main_00112','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',112,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
contract_source_location('doc_ocs_103_2026',112,pages([14])).
contract_provenance('c103_2026_main_00112','doc_ocs_103_2026',paragraphs([112])).
contract_provenance_page('c103_2026_main_00112','doc_ocs_103_2026',pages([14])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00113','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de').
clause_of('c103_2026_main_00113','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',113,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de').
contract_source_location('doc_ocs_103_2026',113,pages([14])).
contract_provenance('c103_2026_main_00113','doc_ocs_103_2026',paragraphs([113])).
contract_provenance_page('c103_2026_main_00113','doc_ocs_103_2026',pages([14])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00114','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes;').
clause_of('c103_2026_main_00114','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',114,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes;').
contract_source_location('doc_ocs_103_2026',114,pages([15])).
contract_provenance('c103_2026_main_00114','doc_ocs_103_2026',paragraphs([114])).
contract_provenance_page('c103_2026_main_00114','doc_ocs_103_2026',pages([15])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00115','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição;').
clause_of('c103_2026_main_00115','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',115,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição;').
contract_source_location('doc_ocs_103_2026',115,pages([15])).
contract_provenance('c103_2026_main_00115','doc_ocs_103_2026',paragraphs([115])).
contract_provenance_page('c103_2026_main_00115','doc_ocs_103_2026',pages([15])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00116','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e').
clause_of('c103_2026_main_00116','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',116,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e').
contract_source_location('doc_ocs_103_2026',116,pages([15])).
contract_provenance('c103_2026_main_00116','doc_ocs_103_2026',paragraphs([116])).
contract_provenance_page('c103_2026_main_00116','doc_ocs_103_2026',pages([15])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00117','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato.').
clause_of('c103_2026_main_00117','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',117,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato.').
contract_source_location('doc_ocs_103_2026',117,pages([15])).
contract_provenance('c103_2026_main_00117','doc_ocs_103_2026',paragraphs([117])).
contract_provenance_page('c103_2026_main_00117','doc_ocs_103_2026',pages([15])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00118','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
clause_of('c103_2026_main_00118','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',118,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
contract_source_location('doc_ocs_103_2026',118,pages([15])).
contract_provenance('c103_2026_main_00118','doc_ocs_103_2026',paragraphs([118])).
contract_provenance_page('c103_2026_main_00118','doc_ocs_103_2026',pages([15])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00119','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
clause_of('c103_2026_main_00119','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',119,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
contract_source_location('doc_ocs_103_2026',119,pages([15])).
contract_provenance('c103_2026_main_00119','doc_ocs_103_2026',paragraphs([119])).
contract_provenance_page('c103_2026_main_00119','doc_ocs_103_2026',pages([15])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00120','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
clause_of('c103_2026_main_00120','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',120,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
contract_source_location('doc_ocs_103_2026',120,pages([15])).
contract_provenance('c103_2026_main_00120','doc_ocs_103_2026',paragraphs([120])).
contract_provenance_page('c103_2026_main_00120','doc_ocs_103_2026',pages([15])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00121','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos').
clause_of('c103_2026_main_00121','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',121,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos').
contract_source_location('doc_ocs_103_2026',121,pages([15])).
contract_provenance('c103_2026_main_00121','doc_ocs_103_2026',paragraphs([121])).
contract_provenance_page('c103_2026_main_00121','doc_ocs_103_2026',pages([15])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00122','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
clause_of('c103_2026_main_00122','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',122,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
contract_source_location('doc_ocs_103_2026',122,pages([16])).
contract_provenance('c103_2026_main_00122','doc_ocs_103_2026',paragraphs([122])).
contract_provenance_page('c103_2026_main_00122','doc_ocs_103_2026',pages([16])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00123','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
clause_of('c103_2026_main_00123','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',123,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
contract_source_location('doc_ocs_103_2026',123,pages([16])).
contract_provenance('c103_2026_main_00123','doc_ocs_103_2026',paragraphs([123])).
contract_provenance_page('c103_2026_main_00123','doc_ocs_103_2026',pages([16])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00124','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
clause_of('c103_2026_main_00124','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',124,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
contract_source_location('doc_ocs_103_2026',124,pages([16])).
contract_provenance('c103_2026_main_00124','doc_ocs_103_2026',paragraphs([124])).
contract_provenance_page('c103_2026_main_00124','doc_ocs_103_2026',pages([16])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00125','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
clause_of('c103_2026_main_00125','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',125,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
contract_source_location('doc_ocs_103_2026',125,pages([16])).
contract_provenance('c103_2026_main_00125','doc_ocs_103_2026',paragraphs([125])).
contract_provenance_page('c103_2026_main_00125','doc_ocs_103_2026',pages([16])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00126','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','III. sempre que tiver acesso às informações mencionadas no inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê-las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
clause_of('c103_2026_main_00126','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',126,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','III. sempre que tiver acesso às informações mencionadas no inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê-las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
contract_source_location('doc_ocs_103_2026',126,pages([16])).
contract_provenance('c103_2026_main_00126','doc_ocs_103_2026',paragraphs([126])).
contract_provenance_page('c103_2026_main_00126','doc_ocs_103_2026',pages([16])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00127','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
clause_of('c103_2026_main_00127','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',127,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
contract_source_location('doc_ocs_103_2026',127,pages([16])).
contract_provenance('c103_2026_main_00127','doc_ocs_103_2026',paragraphs([127])).
contract_provenance_page('c103_2026_main_00127','doc_ocs_103_2026',pages([16])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00128','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','V. apresentar, quando solicitado, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
clause_of('c103_2026_main_00128','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',128,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','V. apresentar, quando solicitado, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
contract_source_location('doc_ocs_103_2026',128,pages([16])).
contract_provenance('c103_2026_main_00128','doc_ocs_103_2026',paragraphs([128])).
contract_provenance_page('c103_2026_main_00128','doc_ocs_103_2026',pages([16])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00129','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c103_2026_main_00129','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',129,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
contract_source_location('doc_ocs_103_2026',129,pages([16])).
contract_provenance('c103_2026_main_00129','doc_ocs_103_2026',paragraphs([129])).
contract_provenance_page('c103_2026_main_00129','doc_ocs_103_2026',pages([16])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00130','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que:').
clause_of('c103_2026_main_00130','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',130,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que:').
contract_source_location('doc_ocs_103_2026',130,pages([17])).
contract_provenance('c103_2026_main_00130','doc_ocs_103_2026',paragraphs([130])).
contract_provenance_page('c103_2026_main_00130','doc_ocs_103_2026',pages([17])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00131','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
clause_of('c103_2026_main_00131','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',131,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
contract_source_location('doc_ocs_103_2026',131,pages([17])).
contract_provenance('c103_2026_main_00131','doc_ocs_103_2026',paragraphs([131])).
contract_provenance_page('c103_2026_main_00131','doc_ocs_103_2026',pages([17])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00132','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida;').
clause_of('c103_2026_main_00132','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',132,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida;').
contract_source_location('doc_ocs_103_2026',132,pages([17])).
contract_provenance('c103_2026_main_00132','doc_ocs_103_2026',paragraphs([132])).
contract_provenance_page('c103_2026_main_00132','doc_ocs_103_2026',pages([17])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00133','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais;').
clause_of('c103_2026_main_00133','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',133,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais;').
contract_source_location('doc_ocs_103_2026',133,pages([17])).
contract_provenance('c103_2026_main_00133','doc_ocs_103_2026',paragraphs([133])).
contract_provenance_page('c103_2026_main_00133','doc_ocs_103_2026',pages([17])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00134','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO;').
clause_of('c103_2026_main_00134','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',134,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO;').
contract_source_location('doc_ocs_103_2026',134,pages([17])).
contract_provenance('c103_2026_main_00134','doc_ocs_103_2026',paragraphs([134])).
contract_provenance_page('c103_2026_main_00134','doc_ocs_103_2026',pages([17])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00135','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto;').
clause_of('c103_2026_main_00135','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',135,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto;').
contract_source_location('doc_ocs_103_2026',135,pages([17])).
contract_provenance('c103_2026_main_00135','doc_ocs_103_2026',paragraphs([135])).
contract_provenance_page('c103_2026_main_00135','doc_ocs_103_2026',pages([17])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00136','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD,').
clause_of('c103_2026_main_00136','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',136,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD,').
contract_source_location('doc_ocs_103_2026',136,pages([17])).
contract_provenance('c103_2026_main_00136','doc_ocs_103_2026',paragraphs([136])).
contract_provenance_page('c103_2026_main_00136','doc_ocs_103_2026',pages([17])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00137','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos;').
clause_of('c103_2026_main_00137','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',137,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos;').
contract_source_location('doc_ocs_103_2026',137,pages([18])).
contract_provenance('c103_2026_main_00137','doc_ocs_103_2026',paragraphs([137])).
contract_provenance_page('c103_2026_main_00137','doc_ocs_103_2026',pages([18])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00138','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação.').
clause_of('c103_2026_main_00138','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',138,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação.').
contract_source_location('doc_ocs_103_2026',138,pages([18])).
contract_provenance('c103_2026_main_00138','doc_ocs_103_2026',paragraphs([138])).
contract_provenance_page('c103_2026_main_00138','doc_ocs_103_2026',pages([18])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00139','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados.').
clause_of('c103_2026_main_00139','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',139,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados.').
contract_source_location('doc_ocs_103_2026',139,pages([18])).
contract_provenance('c103_2026_main_00139','doc_ocs_103_2026',paragraphs([139])).
contract_provenance_page('c103_2026_main_00139','doc_ocs_103_2026',pages([18])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00140','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais;').
clause_of('c103_2026_main_00140','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',140,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais;').
contract_source_location('doc_ocs_103_2026',140,pages([18])).
contract_provenance('c103_2026_main_00140','doc_ocs_103_2026',paragraphs([140])).
contract_provenance_page('c103_2026_main_00140','doc_ocs_103_2026',pages([18])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00141','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais.').
clause_of('c103_2026_main_00141','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',141,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais.').
contract_source_location('doc_ocs_103_2026',141,pages([18])).
contract_provenance('c103_2026_main_00141','doc_ocs_103_2026',paragraphs([141])).
contract_provenance_page('c103_2026_main_00141','doc_ocs_103_2026',pages([18])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00142','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas.').
clause_of('c103_2026_main_00142','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',142,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas.').
contract_source_location('doc_ocs_103_2026',142,pages([18])).
contract_provenance('c103_2026_main_00142','doc_ocs_103_2026',paragraphs([142])).
contract_provenance_page('c103_2026_main_00142','doc_ocs_103_2026',pages([18])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00143','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais.').
clause_of('c103_2026_main_00143','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',143,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais.').
contract_source_location('doc_ocs_103_2026',143,pages([18])).
contract_provenance('c103_2026_main_00143','doc_ocs_103_2026',paragraphs([143])).
contract_provenance_page('c103_2026_main_00143','doc_ocs_103_2026',pages([18])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00144','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e').
clause_of('c103_2026_main_00144','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',144,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e').
contract_source_location('doc_ocs_103_2026',144,pages([18])).
contract_provenance('c103_2026_main_00144','doc_ocs_103_2026',paragraphs([144])).
contract_provenance_page('c103_2026_main_00144','doc_ocs_103_2026',pages([18])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00145','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada.').
clause_of('c103_2026_main_00145','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',145,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada.').
contract_source_location('doc_ocs_103_2026',145,pages([19])).
contract_provenance('c103_2026_main_00145','doc_ocs_103_2026',paragraphs([145])).
contract_provenance_page('c103_2026_main_00145','doc_ocs_103_2026',pages([19])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00146','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
clause_of('c103_2026_main_00146','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',146,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_103_2026',146,pages([19])).
contract_provenance('c103_2026_main_00146','doc_ocs_103_2026',paragraphs([146])).
contract_provenance_page('c103_2026_main_00146','doc_ocs_103_2026',pages([19])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00147','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
clause_of('c103_2026_main_00147','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',147,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
contract_source_location('doc_ocs_103_2026',147,pages([19])).
contract_provenance('c103_2026_main_00147','doc_ocs_103_2026',paragraphs([147])).
contract_provenance_page('c103_2026_main_00147','doc_ocs_103_2026',pages([19])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00148','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato.').
clause_of('c103_2026_main_00148','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',148,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato.').
contract_source_location('doc_ocs_103_2026',148,pages([19])).
contract_provenance('c103_2026_main_00148','doc_ocs_103_2026',paragraphs([148])).
contract_provenance_page('c103_2026_main_00148','doc_ocs_103_2026',pages([19])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00149','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato.').
clause_of('c103_2026_main_00149','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',149,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato.').
contract_source_location('doc_ocs_103_2026',149,pages([19])).
contract_provenance('c103_2026_main_00149','doc_ocs_103_2026',paragraphs([149])).
contract_provenance_page('c103_2026_main_00149','doc_ocs_103_2026',pages([19])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00150','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
clause_of('c103_2026_main_00150','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',150,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_103_2026',150,pages([20])).
contract_provenance('c103_2026_main_00150','doc_ocs_103_2026',paragraphs([150])).
contract_provenance_page('c103_2026_main_00150','doc_ocs_103_2026',pages([20])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00151','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
clause_of('c103_2026_main_00151','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',151,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
contract_source_location('doc_ocs_103_2026',151,pages([20])).
contract_provenance('c103_2026_main_00151','doc_ocs_103_2026',paragraphs([151])).
contract_provenance_page('c103_2026_main_00151','doc_ocs_103_2026',pages([20])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00152','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
clause_of('c103_2026_main_00152','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',152,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
contract_source_location('doc_ocs_103_2026',152,pages([20])).
contract_provenance('c103_2026_main_00152','doc_ocs_103_2026',paragraphs([152])).
contract_provenance_page('c103_2026_main_00152','doc_ocs_103_2026',pages([20])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00153','CLÁUSULA DÉCIMA QUINTA– OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
clause_of('c103_2026_main_00153','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',153,'CLÁUSULA DÉCIMA QUINTA– OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
contract_source_location('doc_ocs_103_2026',153,pages([20])).
contract_provenance('c103_2026_main_00153','doc_ocs_103_2026',paragraphs([153])).
contract_provenance_page('c103_2026_main_00153','doc_ocs_103_2026',pages([20])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00154','CLÁUSULA DÉCIMA QUINTA– OBRIGAÇÕES DO BNDES','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
clause_of('c103_2026_main_00154','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',154,'CLÁUSULA DÉCIMA QUINTA– OBRIGAÇÕES DO BNDES','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
contract_source_location('doc_ocs_103_2026',154,pages([20])).
contract_provenance('c103_2026_main_00154','doc_ocs_103_2026',paragraphs([154])).
contract_provenance_page('c103_2026_main_00154','doc_ocs_103_2026',pages([20])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00155','CLÁUSULA DÉCIMA QUINTA– OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, Alexandre Britto Goulart, que atualmente exerce a função de Coordenador de Serviços da ATI/DESET/GPRO, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c103_2026_main_00155','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',155,'CLÁUSULA DÉCIMA QUINTA– OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, Alexandre Britto Goulart, que atualmente exerce a função de Coordenador de Serviços da ATI/DESET/GPRO, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
contract_source_location('doc_ocs_103_2026',155,pages([20])).
contract_provenance('c103_2026_main_00155','doc_ocs_103_2026',paragraphs([155])).
contract_provenance_page('c103_2026_main_00155','doc_ocs_103_2026',pages([20])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00156','CLÁUSULA DÉCIMA QUINTA– OBRIGAÇÕES DO BNDES','III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, Daniel da Cunha Schmidt ou Douglas Magno Garcia Soares Machado;').
clause_of('c103_2026_main_00156','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',156,'CLÁUSULA DÉCIMA QUINTA– OBRIGAÇÕES DO BNDES','III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, Daniel da Cunha Schmidt ou Douglas Magno Garcia Soares Machado;').
contract_source_location('doc_ocs_103_2026',156,pages([20])).
contract_provenance('c103_2026_main_00156','doc_ocs_103_2026',paragraphs([156])).
contract_provenance_page('c103_2026_main_00156','doc_ocs_103_2026',pages([20])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00157','CLÁUSULA DÉCIMA QUINTA– OBRIGAÇÕES DO BNDES','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
clause_of('c103_2026_main_00157','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',157,'CLÁUSULA DÉCIMA QUINTA– OBRIGAÇÕES DO BNDES','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
contract_source_location('doc_ocs_103_2026',157,pages([20])).
contract_provenance('c103_2026_main_00157','doc_ocs_103_2026',paragraphs([157])).
contract_provenance_page('c103_2026_main_00157','doc_ocs_103_2026',pages([20])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00158','CLÁUSULA DÉCIMA QUINTA– OBRIGAÇÕES DO BNDES','V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto;').
clause_of('c103_2026_main_00158','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',158,'CLÁUSULA DÉCIMA QUINTA– OBRIGAÇÕES DO BNDES','V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto;').
contract_source_location('doc_ocs_103_2026',158,pages([21])).
contract_provenance('c103_2026_main_00158','doc_ocs_103_2026',paragraphs([158])).
contract_provenance_page('c103_2026_main_00158','doc_ocs_103_2026',pages([21])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00159','CLÁUSULA DÉCIMA QUINTA– OBRIGAÇÕES DO BNDES','VI. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
clause_of('c103_2026_main_00159','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',159,'CLÁUSULA DÉCIMA QUINTA– OBRIGAÇÕES DO BNDES','VI. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
contract_source_location('doc_ocs_103_2026',159,pages([21])).
contract_provenance('c103_2026_main_00159','doc_ocs_103_2026',paragraphs([159])).
contract_provenance_page('c103_2026_main_00159','doc_ocs_103_2026',pages([21])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00160','CLÁUSULA DÉCIMA QUINTA– OBRIGAÇÕES DO BNDES','VII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
clause_of('c103_2026_main_00160','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',160,'CLÁUSULA DÉCIMA QUINTA– OBRIGAÇÕES DO BNDES','VII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
contract_source_location('doc_ocs_103_2026',160,pages([21])).
contract_provenance('c103_2026_main_00160','doc_ocs_103_2026',paragraphs([160])).
contract_provenance_page('c103_2026_main_00160','doc_ocs_103_2026',pages([21])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00161','CLÁUSULA DÉCIMA QUINTA– OBRIGAÇÕES DO BNDES','VIII. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato.').
clause_of('c103_2026_main_00161','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',161,'CLÁUSULA DÉCIMA QUINTA– OBRIGAÇÕES DO BNDES','VIII. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato.').
contract_source_location('doc_ocs_103_2026',161,pages([21])).
contract_provenance('c103_2026_main_00161','doc_ocs_103_2026',paragraphs([161])).
contract_provenance_page('c103_2026_main_00161','doc_ocs_103_2026',pages([21])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00162','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça, etnia ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e/ou de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, ou, ainda, de outros que caracterizem assédio moral ou sexual, violência contra a mulher, idoso ou pessoa com deficiência ou importem em crime contra o meio ambiente ou proveito criminoso da prostituição.').
clause_of('c103_2026_main_00162','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',162,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça, etnia ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e/ou de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, ou, ainda, de outros que caracterizem assédio moral ou sexual, violência contra a mulher, idoso ou pessoa com deficiência ou importem em crime contra o meio ambiente ou proveito criminoso da prostituição.').
contract_source_location('doc_ocs_103_2026',162,pages([21])).
contract_provenance('c103_2026_main_00162','doc_ocs_103_2026',paragraphs([162])).
contract_provenance_page('c103_2026_main_00162','doc_ocs_103_2026',pages([21])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00163','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
clause_of('c103_2026_main_00163','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',163,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
contract_source_location('doc_ocs_103_2026',163,pages([21])).
contract_provenance('c103_2026_main_00163','doc_ocs_103_2026',paragraphs([163])).
contract_provenance_page('c103_2026_main_00163','doc_ocs_103_2026',pages([21])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00164','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de').
clause_of('c103_2026_main_00164','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',164,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de').
contract_source_location('doc_ocs_103_2026',164,pages([21])).
contract_provenance('c103_2026_main_00164','doc_ocs_103_2026',paragraphs([164])).
contract_provenance_page('c103_2026_main_00164','doc_ocs_103_2026',pages([21])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00165','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
clause_of('c103_2026_main_00165','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',165,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
contract_source_location('doc_ocs_103_2026',165,pages([22])).
contract_provenance('c103_2026_main_00165','doc_ocs_103_2026',paragraphs([165])).
contract_provenance_page('c103_2026_main_00165','doc_ocs_103_2026',pages([22])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00166','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
clause_of('c103_2026_main_00166','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',166,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
contract_source_location('doc_ocs_103_2026',166,pages([22])).
contract_provenance('c103_2026_main_00166','doc_ocs_103_2026',paragraphs([166])).
contract_provenance_page('c103_2026_main_00166','doc_ocs_103_2026',pages([22])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00167','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
clause_of('c103_2026_main_00167','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',167,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
contract_source_location('doc_ocs_103_2026',167,pages([22])).
contract_provenance('c103_2026_main_00167','doc_ocs_103_2026',paragraphs([167])).
contract_provenance_page('c103_2026_main_00167','doc_ocs_103_2026',pages([22])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00168','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
clause_of('c103_2026_main_00168','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',168,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
contract_source_location('doc_ocs_103_2026',168,pages([22])).
contract_provenance('c103_2026_main_00168','doc_ocs_103_2026',paragraphs([168])).
contract_provenance_page('c103_2026_main_00168','doc_ocs_103_2026',pages([22])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00169','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
clause_of('c103_2026_main_00169','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',169,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
contract_source_location('doc_ocs_103_2026',169,pages([22])).
contract_provenance('c103_2026_main_00169','doc_ocs_103_2026',paragraphs([169])).
contract_provenance_page('c103_2026_main_00169','doc_ocs_103_2026',pages([22])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00170','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo, por conseguinte, jus ao recebimento dos créditos dele decorrentes.').
clause_of('c103_2026_main_00170','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',170,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo, por conseguinte, jus ao recebimento dos créditos dele decorrentes.').
contract_source_location('doc_ocs_103_2026',170,pages([22])).
contract_provenance('c103_2026_main_00170','doc_ocs_103_2026',paragraphs([170])).
contract_provenance_page('c103_2026_main_00170','doc_ocs_103_2026',pages([22])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00171','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Terceiro É admitida a subcontratação da parcela do objeto deste Contrato, conforme previsto no Anexo I - Termo de Referência, condicionada aos seguintes requisitos:').
clause_of('c103_2026_main_00171','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',171,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Terceiro É admitida a subcontratação da parcela do objeto deste Contrato, conforme previsto no Anexo I - Termo de Referência, condicionada aos seguintes requisitos:').
contract_source_location('doc_ocs_103_2026',171,pages([22])).
contract_provenance('c103_2026_main_00171','doc_ocs_103_2026',paragraphs([171])).
contract_provenance_page('c103_2026_main_00171','doc_ocs_103_2026',pages([22])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00172','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal operação; e').
clause_of('c103_2026_main_00172','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',172,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal operação; e').
contract_source_location('doc_ocs_103_2026',172,pages([22])).
contract_provenance('c103_2026_main_00172','doc_ocs_103_2026',paragraphs([172])).
contract_provenance_page('c103_2026_main_00172','doc_ocs_103_2026',pages([22])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00173','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','II. atendimento de todas as condições contratuais e requisitos para a subcontratação previstos no Edital e no Termo de Referência (Anexo I deste Contrato), cabendo ao CONTRATADO apresentar, sempre que solicitado pelo BNDES, os respectivos documentos comprobatórios.').
clause_of('c103_2026_main_00173','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',173,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','II. atendimento de todas as condições contratuais e requisitos para a subcontratação previstos no Edital e no Termo de Referência (Anexo I deste Contrato), cabendo ao CONTRATADO apresentar, sempre que solicitado pelo BNDES, os respectivos documentos comprobatórios.').
contract_source_location('doc_ocs_103_2026',173,pages([22])).
contract_provenance('c103_2026_main_00173','doc_ocs_103_2026',paragraphs([173])).
contract_provenance_page('c103_2026_main_00173','doc_ocs_103_2026',pages([22])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00174','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Quarto A subcontratação pode ser realizada com sociedades distintas e de forma simultânea, devendo, em todos os casos, ser relacionada à parcela do objeto autorizada pelo BNDES.').
clause_of('c103_2026_main_00174','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',174,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Quarto A subcontratação pode ser realizada com sociedades distintas e de forma simultânea, devendo, em todos os casos, ser relacionada à parcela do objeto autorizada pelo BNDES.').
contract_source_location('doc_ocs_103_2026',174,pages([22])).
contract_provenance('c103_2026_main_00174','doc_ocs_103_2026',paragraphs([174])).
contract_provenance_page('c103_2026_main_00174','doc_ocs_103_2026',pages([22])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00175','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Quinto Caso o CONTRATADO opte por subcontratar o objeto deste Contrato, permanecerá como responsável perante o BNDES pela adequada execução do ajuste, sujeitando-se, inclusive, às penalidades previstas neste Contrato, na hipótese de não cumprir as obrigações ora pactuadas, ainda que por culpa da sociedade subcontratada.').
clause_of('c103_2026_main_00175','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',175,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Quinto Caso o CONTRATADO opte por subcontratar o objeto deste Contrato, permanecerá como responsável perante o BNDES pela adequada execução do ajuste, sujeitando-se, inclusive, às penalidades previstas neste Contrato, na hipótese de não cumprir as obrigações ora pactuadas, ainda que por culpa da sociedade subcontratada.').
contract_source_location('doc_ocs_103_2026',175,pages([23])).
contract_provenance('c103_2026_main_00175','doc_ocs_103_2026',paragraphs([175])).
contract_provenance_page('c103_2026_main_00175','doc_ocs_103_2026',pages([23])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00176','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Sexto Aceita, pelo BNDES, a subcontratação, o CONTRATADO deverá apresentar os Termos de Confidencialidade, conforme minuta constante do Anexo VI (Minuta de Termo de Confidencialidade para Subcontratação) deste Contrato, assinados pelo representante legal e pelos profissionais da sociedade subcontratada envolvidos na execução dos serviços subcontratados.').
clause_of('c103_2026_main_00176','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',176,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Sexto Aceita, pelo BNDES, a subcontratação, o CONTRATADO deverá apresentar os Termos de Confidencialidade, conforme minuta constante do Anexo VI (Minuta de Termo de Confidencialidade para Subcontratação) deste Contrato, assinados pelo representante legal e pelos profissionais da sociedade subcontratada envolvidos na execução dos serviços subcontratados.').
contract_source_location('doc_ocs_103_2026',176,pages([23])).
contract_provenance('c103_2026_main_00176','doc_ocs_103_2026',paragraphs([176])).
contract_provenance_page('c103_2026_main_00176','doc_ocs_103_2026',pages([23])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00177','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
clause_of('c103_2026_main_00177','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',177,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
contract_source_location('doc_ocs_103_2026',177,pages([23])).
contract_provenance('c103_2026_main_00177','doc_ocs_103_2026',paragraphs([177])).
contract_provenance_page('c103_2026_main_00177','doc_ocs_103_2026',pages([23])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00178','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','I. advertência;').
clause_of('c103_2026_main_00178','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',178,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','I. advertência;').
contract_source_location('doc_ocs_103_2026',178,pages([23])).
contract_provenance('c103_2026_main_00178','doc_ocs_103_2026',paragraphs([178])).
contract_provenance_page('c103_2026_main_00178','doc_ocs_103_2026',pages([23])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00179','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','II. multa, de acordo com o Anexo I (Termo de Referência); e').
clause_of('c103_2026_main_00179','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',179,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','II. multa, de acordo com o Anexo I (Termo de Referência); e').
contract_source_location('doc_ocs_103_2026',179,pages([23])).
contract_provenance('c103_2026_main_00179','doc_ocs_103_2026',paragraphs([179])).
contract_provenance_page('c103_2026_main_00179','doc_ocs_103_2026',pages([23])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00180','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
clause_of('c103_2026_main_00180','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',180,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
contract_source_location('doc_ocs_103_2026',180,pages([23])).
contract_provenance('c103_2026_main_00180','doc_ocs_103_2026',paragraphs([180])).
contract_provenance_page('c103_2026_main_00180','doc_ocs_103_2026',pages([23])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00181','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c103_2026_main_00181','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',181,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_103_2026',181,pages([23])).
contract_provenance('c103_2026_main_00181','doc_ocs_103_2026',paragraphs([181])).
contract_provenance_page('c103_2026_main_00181','doc_ocs_103_2026',pages([23])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00182','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c103_2026_main_00182','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',182,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_103_2026',182,pages([23])).
contract_provenance('c103_2026_main_00182','doc_ocs_103_2026',paragraphs([182])).
contract_provenance_page('c103_2026_main_00182','doc_ocs_103_2026',pages([23])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00183','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
clause_of('c103_2026_main_00183','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',183,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
contract_source_location('doc_ocs_103_2026',183,pages([24])).
contract_provenance('c103_2026_main_00183','doc_ocs_103_2026',paragraphs([183])).
contract_provenance_page('c103_2026_main_00183','doc_ocs_103_2026',pages([24])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00184','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
clause_of('c103_2026_main_00184','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',184,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
contract_source_location('doc_ocs_103_2026',184,pages([24])).
contract_provenance('c103_2026_main_00184','doc_ocs_103_2026',paragraphs([184])).
contract_provenance_page('c103_2026_main_00184','doc_ocs_103_2026',pages([24])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00185','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
clause_of('c103_2026_main_00185','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',185,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
contract_source_location('doc_ocs_103_2026',185,pages([24])).
contract_provenance('c103_2026_main_00185','doc_ocs_103_2026',paragraphs([185])).
contract_provenance_page('c103_2026_main_00185','doc_ocs_103_2026',pages([24])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00186','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se-ão os termos da Lei nº 12.846/2013.').
clause_of('c103_2026_main_00186','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',186,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se-ão os termos da Lei nº 12.846/2013.').
contract_source_location('doc_ocs_103_2026',186,pages([24])).
contract_provenance('c103_2026_main_00186','doc_ocs_103_2026',paragraphs([186])).
contract_provenance_page('c103_2026_main_00186','doc_ocs_103_2026',pages([24])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00187','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
clause_of('c103_2026_main_00187','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',187,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
contract_source_location('doc_ocs_103_2026',187,pages([24])).
contract_provenance('c103_2026_main_00187','doc_ocs_103_2026',paragraphs([187])).
contract_provenance_page('c103_2026_main_00187','doc_ocs_103_2026',pages([24])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00188','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
clause_of('c103_2026_main_00188','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',188,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
contract_source_location('doc_ocs_103_2026',188,pages([24])).
contract_provenance('c103_2026_main_00188','doc_ocs_103_2026',paragraphs([188])).
contract_provenance_page('c103_2026_main_00188','doc_ocs_103_2026',pages([24])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00189','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
clause_of('c103_2026_main_00189','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',189,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
contract_source_location('doc_ocs_103_2026',189,pages([24])).
contract_provenance('c103_2026_main_00189','doc_ocs_103_2026',paragraphs([189])).
contract_provenance_page('c103_2026_main_00189','doc_ocs_103_2026',pages([24])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00190','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
clause_of('c103_2026_main_00190','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',190,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
contract_source_location('doc_ocs_103_2026',190,pages([24])).
contract_provenance('c103_2026_main_00190','doc_ocs_103_2026',paragraphs([190])).
contract_provenance_page('c103_2026_main_00190','doc_ocs_103_2026',pages([24])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00191','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
clause_of('c103_2026_main_00191','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',191,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
contract_source_location('doc_ocs_103_2026',191,pages([24])).
contract_provenance('c103_2026_main_00191','doc_ocs_103_2026',paragraphs([191])).
contract_provenance_page('c103_2026_main_00191','doc_ocs_103_2026',pages([24])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00192','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
clause_of('c103_2026_main_00192','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',192,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
contract_source_location('doc_ocs_103_2026',192,pages([24])).
contract_provenance('c103_2026_main_00192','doc_ocs_103_2026',paragraphs([192])).
contract_provenance_page('c103_2026_main_00192','doc_ocs_103_2026',pages([24])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00193','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
clause_of('c103_2026_main_00193','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',193,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
contract_source_location('doc_ocs_103_2026',193,pages([24])).
contract_provenance('c103_2026_main_00193','doc_ocs_103_2026',paragraphs([193])).
contract_provenance_page('c103_2026_main_00193','doc_ocs_103_2026',pages([24])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00194','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
clause_of('c103_2026_main_00194','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',194,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
contract_source_location('doc_ocs_103_2026',194,pages([25])).
contract_provenance('c103_2026_main_00194','doc_ocs_103_2026',paragraphs([194])).
contract_provenance_page('c103_2026_main_00194','doc_ocs_103_2026',pages([25])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00195','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
clause_of('c103_2026_main_00195','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',195,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
contract_source_location('doc_ocs_103_2026',195,pages([25])).
contract_provenance('c103_2026_main_00195','doc_ocs_103_2026',paragraphs([195])).
contract_provenance_page('c103_2026_main_00195','doc_ocs_103_2026',pages([25])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00196','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no').
clause_of('c103_2026_main_00196','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',196,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no').
contract_source_location('doc_ocs_103_2026',196,pages([25])).
contract_provenance('c103_2026_main_00196','doc_ocs_103_2026',paragraphs([196])).
contract_provenance_page('c103_2026_main_00196','doc_ocs_103_2026',pages([25])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00197','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
clause_of('c103_2026_main_00197','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',197,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
contract_source_location('doc_ocs_103_2026',197,pages([25])).
contract_provenance('c103_2026_main_00197','doc_ocs_103_2026',paragraphs([197])).
contract_provenance_page('c103_2026_main_00197','doc_ocs_103_2026',pages([25])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00198','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
clause_of('c103_2026_main_00198','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',198,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
contract_source_location('doc_ocs_103_2026',198,pages([25])).
contract_provenance('c103_2026_main_00198','doc_ocs_103_2026',paragraphs([198])).
contract_provenance_page('c103_2026_main_00198','doc_ocs_103_2026',pages([25])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00199','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
clause_of('c103_2026_main_00199','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',199,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
contract_source_location('doc_ocs_103_2026',199,pages([25])).
contract_provenance('c103_2026_main_00199','doc_ocs_103_2026',paragraphs([199])).
contract_provenance_page('c103_2026_main_00199','doc_ocs_103_2026',pages([25])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00200','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
clause_of('c103_2026_main_00200','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',200,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
contract_source_location('doc_ocs_103_2026',200,pages([25])).
contract_provenance('c103_2026_main_00200','doc_ocs_103_2026',paragraphs([200])).
contract_provenance_page('c103_2026_main_00200','doc_ocs_103_2026',pages([25])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00201','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
clause_of('c103_2026_main_00201','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',201,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
contract_source_location('doc_ocs_103_2026',201,pages([25])).
contract_provenance('c103_2026_main_00201','doc_ocs_103_2026',paragraphs([201])).
contract_provenance_page('c103_2026_main_00201','doc_ocs_103_2026',pages([25])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00202','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
clause_of('c103_2026_main_00202','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',202,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
contract_source_location('doc_ocs_103_2026',202,pages([25])).
contract_provenance('c103_2026_main_00202','doc_ocs_103_2026',paragraphs([202])).
contract_provenance_page('c103_2026_main_00202','doc_ocs_103_2026',pages([25])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00203','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por').
clause_of('c103_2026_main_00203','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',203,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por').
contract_source_location('doc_ocs_103_2026',203,pages([25])).
contract_provenance('c103_2026_main_00203','doc_ocs_103_2026',paragraphs([203])).
contract_provenance_page('c103_2026_main_00203','doc_ocs_103_2026',pages([25])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00204','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
clause_of('c103_2026_main_00204','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',204,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
contract_source_location('doc_ocs_103_2026',204,pages([26])).
contract_provenance('c103_2026_main_00204','doc_ocs_103_2026',paragraphs([204])).
contract_provenance_page('c103_2026_main_00204','doc_ocs_103_2026',pages([26])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00205','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','V. quando for decretada a falência do CONTRATADO;').
clause_of('c103_2026_main_00205','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',205,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','V. quando for decretada a falência do CONTRATADO;').
contract_source_location('doc_ocs_103_2026',205,pages([26])).
contract_provenance('c103_2026_main_00205','doc_ocs_103_2026',paragraphs([205])).
contract_provenance_page('c103_2026_main_00205','doc_ocs_103_2026',pages([26])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00206','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
clause_of('c103_2026_main_00206','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',206,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
contract_source_location('doc_ocs_103_2026',206,pages([26])).
contract_provenance('c103_2026_main_00206','doc_ocs_103_2026',paragraphs([206])).
contract_provenance_page('c103_2026_main_00206','doc_ocs_103_2026',pages([26])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00207','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
clause_of('c103_2026_main_00207','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',207,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
contract_source_location('doc_ocs_103_2026',207,pages([26])).
contract_provenance('c103_2026_main_00207','doc_ocs_103_2026',paragraphs([207])).
contract_provenance_page('c103_2026_main_00207','doc_ocs_103_2026',pages([26])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00208','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
clause_of('c103_2026_main_00208','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',208,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
contract_source_location('doc_ocs_103_2026',208,pages([26])).
contract_provenance('c103_2026_main_00208','doc_ocs_103_2026',paragraphs([208])).
contract_provenance_page('c103_2026_main_00208','doc_ocs_103_2026',pages([26])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00209','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
clause_of('c103_2026_main_00209','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',209,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
contract_source_location('doc_ocs_103_2026',209,pages([26])).
contract_provenance('c103_2026_main_00209','doc_ocs_103_2026',paragraphs([209])).
contract_provenance_page('c103_2026_main_00209','doc_ocs_103_2026',pages([26])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00210','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
clause_of('c103_2026_main_00210','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',210,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
contract_source_location('doc_ocs_103_2026',210,pages([26])).
contract_provenance('c103_2026_main_00210','doc_ocs_103_2026',paragraphs([210])).
contract_provenance_page('c103_2026_main_00210','doc_ocs_103_2026',pages([26])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00211','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','XI. em razão da dissolução do CONTRATADO; e').
clause_of('c103_2026_main_00211','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',211,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','XI. em razão da dissolução do CONTRATADO; e').
contract_source_location('doc_ocs_103_2026',211,pages([26])).
contract_provenance('c103_2026_main_00211','doc_ocs_103_2026',paragraphs([211])).
contract_provenance_page('c103_2026_main_00211','doc_ocs_103_2026',pages([26])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00212','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
clause_of('c103_2026_main_00212','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',212,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
contract_source_location('doc_ocs_103_2026',212,pages([26])).
contract_provenance('c103_2026_main_00212','doc_ocs_103_2026',paragraphs([212])).
contract_provenance_page('c103_2026_main_00212','doc_ocs_103_2026',pages([26])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00213','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
clause_of('c103_2026_main_00213','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',213,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
contract_source_location('doc_ocs_103_2026',213,pages([26])).
contract_provenance('c103_2026_main_00213','doc_ocs_103_2026',paragraphs([213])).
contract_provenance_page('c103_2026_main_00213','doc_ocs_103_2026',pages([26])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00214','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
clause_of('c103_2026_main_00214','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',214,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
contract_source_location('doc_ocs_103_2026',214,pages([26])).
contract_provenance('c103_2026_main_00214','doc_ocs_103_2026',paragraphs([214])).
contract_provenance_page('c103_2026_main_00214','doc_ocs_103_2026',pages([26])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00215','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
clause_of('c103_2026_main_00215','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',215,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
contract_source_location('doc_ocs_103_2026',215,pages([26])).
contract_provenance('c103_2026_main_00215','doc_ocs_103_2026',paragraphs([215])).
contract_provenance_page('c103_2026_main_00215','doc_ocs_103_2026',pages([26])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00216','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência do Pregão Eletrônico nº 008/2026 - BNDES Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal').
clause_of('c103_2026_main_00216','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',216,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência do Pregão Eletrônico nº 008/2026 - BNDES Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal').
contract_source_location('doc_ocs_103_2026',216,pages([26])).
contract_provenance('c103_2026_main_00216','doc_ocs_103_2026',paragraphs([216])).
contract_provenance_page('c103_2026_main_00216','doc_ocs_103_2026',pages([26])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00217','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Anexo V - Termo de Confidencialidade para Profissionais Anexo VI - Minuta de Termo de Confidencialidade para Subcontratação').
clause_of('c103_2026_main_00217','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',217,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Anexo V - Termo de Confidencialidade para Profissionais Anexo VI - Minuta de Termo de Confidencialidade para Subcontratação').
contract_source_location('doc_ocs_103_2026',217,pages([27])).
contract_provenance('c103_2026_main_00217','doc_ocs_103_2026',paragraphs([217])).
contract_provenance_page('c103_2026_main_00217','doc_ocs_103_2026',pages([27])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00218','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
clause_of('c103_2026_main_00218','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',218,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
contract_source_location('doc_ocs_103_2026',218,pages([27])).
contract_provenance('c103_2026_main_00218','doc_ocs_103_2026',paragraphs([218])).
contract_provenance_page('c103_2026_main_00218','doc_ocs_103_2026',pages([27])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00219','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
clause_of('c103_2026_main_00219','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',219,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
contract_source_location('doc_ocs_103_2026',219,pages([27])).
contract_provenance('c103_2026_main_00219','doc_ocs_103_2026',paragraphs([219])).
contract_provenance_page('c103_2026_main_00219','doc_ocs_103_2026',pages([27])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00220','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento.').
clause_of('c103_2026_main_00220','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',220,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento.').
contract_source_location('doc_ocs_103_2026',220,pages([27])).
contract_provenance('c103_2026_main_00220','doc_ocs_103_2026',paragraphs([220])).
contract_provenance_page('c103_2026_main_00220','doc_ocs_103_2026',pages([27])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00221','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As folhas deste contrato foram conferidas por Márcio Oliveira da Rocha, advogado do BNDES, por autorização do representante legal que o assina.').
clause_of('c103_2026_main_00221','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',221,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As folhas deste contrato foram conferidas por Márcio Oliveira da Rocha, advogado do BNDES, por autorização do representante legal que o assina.').
contract_source_location('doc_ocs_103_2026',221,pages([27])).
contract_provenance('c103_2026_main_00221','doc_ocs_103_2026',paragraphs([221])).
contract_provenance_page('c103_2026_main_00221','doc_ocs_103_2026',pages([27])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00222','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','_____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
clause_of('c103_2026_main_00222','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',222,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','_____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
contract_source_location('doc_ocs_103_2026',222,pages([27])).
contract_provenance('c103_2026_main_00222','doc_ocs_103_2026',paragraphs([222])).
contract_provenance_page('c103_2026_main_00222','doc_ocs_103_2026',pages([27])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00223','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','_____________________________________________________________________ VS DATA COMERCIO & DISTRIBUICAO LTDA').
clause_of('c103_2026_main_00223','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',223,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','_____________________________________________________________________ VS DATA COMERCIO & DISTRIBUICAO LTDA').
contract_source_location('doc_ocs_103_2026',223,pages([27])).
contract_provenance('c103_2026_main_00223','doc_ocs_103_2026',paragraphs([223])).
contract_provenance_page('c103_2026_main_00223','doc_ocs_103_2026',pages([27])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00224','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','Testemunhas:').
clause_of('c103_2026_main_00224','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',224,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','Testemunhas:').
contract_source_location('doc_ocs_103_2026',224,pages([27])).
contract_provenance('c103_2026_main_00224','doc_ocs_103_2026',paragraphs([224])).
contract_provenance_page('c103_2026_main_00224','doc_ocs_103_2026',pages([27])).
contract_clause('contrato_ocs_103_2026','c103_2026_main_00225','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','_________________________________ ________________________________').
clause_of('c103_2026_main_00225','contrato_ocs_103_2026').
contract_source_unit('doc_ocs_103_2026',225,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','_________________________________ ________________________________').
contract_source_location('doc_ocs_103_2026',225,pages([27])).
contract_provenance('c103_2026_main_00225','doc_ocs_103_2026',paragraphs([225])).
contract_provenance_page('c103_2026_main_00225','doc_ocs_103_2026',pages([27])).
contract_clause('contrato_ocs_103_2026','c103_2026_et_00001','Preambulo','ANEXO I – TERMO DE REFERÊNCIA').
clause_of('c103_2026_et_00001','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',1,'ANEXO I – TERMO DE REFERÊNCIA').
et_source_item('et_ocs_103_2026',1,'pagina_28').
et_source_location('et_ocs_103_2026',1,pages([28])).
et_specification('et_ocs_103_2026',1,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','ANEXO I – TERMO DE REFERÊNCIA').
et_provenance('c103_2026_et_00001','et_ocs_103_2026',paragraphs([1])).
et_provenance_page('c103_2026_et_00001','et_ocs_103_2026',pages([28])).
et_clause_scope('c103_2026_et_00001','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00002','ET 1','1. OBJETO').
clause_of('c103_2026_et_00002','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',2,'1. OBJETO').
et_source_item('et_ocs_103_2026',2,'1').
et_source_location('et_ocs_103_2026',2,pages([28])).
et_specification('et_ocs_103_2026',2,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','1. OBJETO').
et_provenance('c103_2026_et_00002','et_ocs_103_2026',paragraphs([2])).
et_provenance_page('c103_2026_et_00002','et_ocs_103_2026',pages([28])).
et_clause_scope('c103_2026_et_00002','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00003','ET 1.1','1.1. Aquisição de solução de virtualização de mídias magnéticas, Virtual Tape System (VTS), modelo IBM TS7780 (3948-VEF), para o Data Center alternativo do BNDES, contemplando a contratação dos serviços de instalação e configuração da solução, treinamento, atualização do VTS do Data Center principal, serviço de armazenamento em nuvem e assistência técnica, pelo prazo de 36 (trinta e seis) meses.').
clause_of('c103_2026_et_00003','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',3,'1.1. Aquisição de solução de virtualização de mídias magnéticas, Virtual Tape System (VTS), modelo IBM TS7780 (3948-VEF), para o Data Center alternativo do BNDES, contemplando a contratação dos serviços de instalação e configuração da solução, treinamento, atualização do VTS do Data Center principal, serviço de armazenamento em nuvem e assistência técnica, pelo prazo de 36 (trinta e seis) meses.').
et_source_item('et_ocs_103_2026',3,'1.1').
et_source_location('et_ocs_103_2026',3,pages([28])).
et_specification('et_ocs_103_2026',3,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','1.1. Aquisição de solução de virtualização de mídias magnéticas, Virtual Tape System (VTS), modelo IBM TS7780 (3948-VEF), para o Data Center alternativo do BNDES, contemplando a contratação dos serviços de instalação e configuração da solução, treinamento, atualização do VTS do Data Center principal, serviço de armazenamento em nuvem e assistência técnica, pelo prazo de 36 (trinta e seis) meses.').
et_provenance('c103_2026_et_00003','et_ocs_103_2026',paragraphs([3])).
et_provenance_page('c103_2026_et_00003','et_ocs_103_2026',pages([28])).
et_clause_scope('c103_2026_et_00003','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00004','ET 2','2. CONDIÇÕES GERAIS').
clause_of('c103_2026_et_00004','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',4,'2. CONDIÇÕES GERAIS').
et_source_item('et_ocs_103_2026',4,'2').
et_source_location('et_ocs_103_2026',4,pages([28])).
et_specification('et_ocs_103_2026',4,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','2. CONDIÇÕES GERAIS').
et_provenance('c103_2026_et_00004','et_ocs_103_2026',paragraphs([4])).
et_provenance_page('c103_2026_et_00004','et_ocs_103_2026',pages([28])).
et_clause_scope('c103_2026_et_00004','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00005','ET 2.1','2.1. A Contratada deverá atender obrigatoriamente a todo o conjunto de recursos que compõem o objeto da contratação, cujas características mínimas obrigatórias estão descritas nestas especificações técnicas. Quaisquer divergências entre as características exigidas e as ofertadas deverão ter aprovação prévia do BNDES.').
clause_of('c103_2026_et_00005','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',5,'2.1. A Contratada deverá atender obrigatoriamente a todo o conjunto de recursos que compõem o objeto da contratação, cujas características mínimas obrigatórias estão descritas nestas especificações técnicas. Quaisquer divergências entre as características exigidas e as ofertadas deverão ter aprovação prévia do BNDES.').
et_source_item('et_ocs_103_2026',5,'2.1').
et_source_location('et_ocs_103_2026',5,pages([28])).
et_specification('et_ocs_103_2026',5,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','2.1. A Contratada deverá atender obrigatoriamente a todo o conjunto de recursos que compõem o objeto da contratação, cujas características mínimas obrigatórias estão descritas nestas especificações técnicas. Quaisquer divergências entre as características exigidas e as ofertadas deverão ter aprovação prévia do BNDES.').
et_provenance('c103_2026_et_00005','et_ocs_103_2026',paragraphs([5])).
et_provenance_page('c103_2026_et_00005','et_ocs_103_2026',pages([28])).
et_clause_scope('c103_2026_et_00005','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00006','ET 2.2','2.2. O Data Center (DC) principal do BNDES fica localizada no Edifício EDSERJ, na Avenida República do Chile, no 100, Centro – Rio de Janeiro – RJ, CEP 20.031-').
clause_of('c103_2026_et_00006','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',6,'2.2. O Data Center (DC) principal do BNDES fica localizada no Edifício EDSERJ, na Avenida República do Chile, no 100, Centro – Rio de Janeiro – RJ, CEP 20.031-').
et_source_item('et_ocs_103_2026',6,'2.2').
et_source_location('et_ocs_103_2026',6,pages([28])).
et_specification('et_ocs_103_2026',6,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','2.2. O Data Center (DC) principal do BNDES fica localizada no Edifício EDSERJ, na Avenida República do Chile, no 100, Centro – Rio de Janeiro – RJ, CEP 20.031-').
et_provenance('c103_2026_et_00006','et_ocs_103_2026',paragraphs([6])).
et_provenance_page('c103_2026_et_00006','et_ocs_103_2026',pages([28])).
et_clause_scope('c103_2026_et_00006','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00007','ET 917','917.').
clause_of('c103_2026_et_00007','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',7,'917.').
et_source_item('et_ocs_103_2026',7,'917').
et_source_location('et_ocs_103_2026',7,pages([28])).
et_specification('et_ocs_103_2026',7,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','917.').
et_provenance('c103_2026_et_00007','et_ocs_103_2026',paragraphs([7])).
et_provenance_page('c103_2026_et_00007','et_ocs_103_2026',pages([28])).
et_clause_scope('c103_2026_et_00007','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00008','ET 2.3','2.3. O DC alternativo, atendido pelo serviço de colocation contratado da empresa Takoda, fica localizado na Estrada dos Bandeirantes, 10916, Vargem Pequena – Rio de Janeiro – RJ, CEP 22783-111.').
clause_of('c103_2026_et_00008','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',8,'2.3. O DC alternativo, atendido pelo serviço de colocation contratado da empresa Takoda, fica localizado na Estrada dos Bandeirantes, 10916, Vargem Pequena – Rio de Janeiro – RJ, CEP 22783-111.').
et_source_item('et_ocs_103_2026',8,'2.3').
et_source_location('et_ocs_103_2026',8,pages([28])).
et_specification('et_ocs_103_2026',8,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','2.3. O DC alternativo, atendido pelo serviço de colocation contratado da empresa Takoda, fica localizado na Estrada dos Bandeirantes, 10916, Vargem Pequena – Rio de Janeiro – RJ, CEP 22783-111.').
et_provenance('c103_2026_et_00008','et_ocs_103_2026',paragraphs([8])).
et_provenance_page('c103_2026_et_00008','et_ocs_103_2026',pages([28])).
et_clause_scope('c103_2026_et_00008','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00009','ET 2.4','2.4. Durante a vigência do CONTRATO o BNDES poderá trocar de endereço do DC alternativo dentro da Região Metropolitana do Rio de Janeiro sem prejuízo ao serviço de suporte técnico, serviço de armazenamento em nuvem, entregas, instalação ou garantia prestados pela CONTRATADA.').
clause_of('c103_2026_et_00009','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',9,'2.4. Durante a vigência do CONTRATO o BNDES poderá trocar de endereço do DC alternativo dentro da Região Metropolitana do Rio de Janeiro sem prejuízo ao serviço de suporte técnico, serviço de armazenamento em nuvem, entregas, instalação ou garantia prestados pela CONTRATADA.').
et_source_item('et_ocs_103_2026',9,'2.4').
et_source_location('et_ocs_103_2026',9,pages([28])).
et_specification('et_ocs_103_2026',9,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','2.4. Durante a vigência do CONTRATO o BNDES poderá trocar de endereço do DC alternativo dentro da Região Metropolitana do Rio de Janeiro sem prejuízo ao serviço de suporte técnico, serviço de armazenamento em nuvem, entregas, instalação ou garantia prestados pela CONTRATADA.').
et_provenance('c103_2026_et_00009','et_ocs_103_2026',paragraphs([9])).
et_provenance_page('c103_2026_et_00009','et_ocs_103_2026',pages([28])).
et_clause_scope('c103_2026_et_00009','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00010','ET 2.5','2.5. Caberá à CONTRATADA prover, sem ônus adicional para o BNDES, profissionais qualificados e em quantidade suficiente para realizarem todos as atividades necessárias para que todos os serviços sejam providos de forma adequada e com qualidade, zelando pela segurança deles no trabalho.').
clause_of('c103_2026_et_00010','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',10,'2.5. Caberá à CONTRATADA prover, sem ônus adicional para o BNDES, profissionais qualificados e em quantidade suficiente para realizarem todos as atividades necessárias para que todos os serviços sejam providos de forma adequada e com qualidade, zelando pela segurança deles no trabalho.').
et_source_item('et_ocs_103_2026',10,'2.5').
et_source_location('et_ocs_103_2026',10,pages([28])).
et_specification('et_ocs_103_2026',10,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','2.5. Caberá à CONTRATADA prover, sem ônus adicional para o BNDES, profissionais qualificados e em quantidade suficiente para realizarem todos as atividades necessárias para que todos os serviços sejam providos de forma adequada e com qualidade, zelando pela segurança deles no trabalho.').
et_provenance('c103_2026_et_00010','et_ocs_103_2026',paragraphs([10])).
et_provenance_page('c103_2026_et_00010','et_ocs_103_2026',pages([28])).
et_clause_scope('c103_2026_et_00010','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00011','ET 2.6','2.6. Caberá à CONTRATADA seguir todas as normas técnicas aplicáveis aos serviços prestados.').
clause_of('c103_2026_et_00011','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',11,'2.6. Caberá à CONTRATADA seguir todas as normas técnicas aplicáveis aos serviços prestados.').
et_source_item('et_ocs_103_2026',11,'2.6').
et_source_location('et_ocs_103_2026',11,pages([28])).
et_specification('et_ocs_103_2026',11,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','2.6. Caberá à CONTRATADA seguir todas as normas técnicas aplicáveis aos serviços prestados.').
et_provenance('c103_2026_et_00011','et_ocs_103_2026',paragraphs([11])).
et_provenance_page('c103_2026_et_00011','et_ocs_103_2026',pages([28])).
et_clause_scope('c103_2026_et_00011','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00012','ET 2.7','2.7. Caberá à CONTRATADA prover, sem ônus adicional para o BNDES, infraestrutura, equipamentos, ferramentas, insumos e demais materiais necessários para a prestação dos serviços, em quantidade e características').
clause_of('c103_2026_et_00012','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',12,'2.7. Caberá à CONTRATADA prover, sem ônus adicional para o BNDES, infraestrutura, equipamentos, ferramentas, insumos e demais materiais necessários para a prestação dos serviços, em quantidade e características').
et_source_item('et_ocs_103_2026',12,'2.7').
et_source_location('et_ocs_103_2026',12,pages([28])).
et_specification('et_ocs_103_2026',12,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','2.7. Caberá à CONTRATADA prover, sem ônus adicional para o BNDES, infraestrutura, equipamentos, ferramentas, insumos e demais materiais necessários para a prestação dos serviços, em quantidade e características').
et_provenance('c103_2026_et_00012','et_ocs_103_2026',paragraphs([12])).
et_provenance_page('c103_2026_et_00012','et_ocs_103_2026',pages([28])).
et_clause_scope('c103_2026_et_00012','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00013','ET 2.7','adequadas para que todos os serviços sejam providos de forma adequada e com qualidade.').
clause_of('c103_2026_et_00013','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',13,'adequadas para que todos os serviços sejam providos de forma adequada e com qualidade.').
et_source_item('et_ocs_103_2026',13,'pagina_29').
et_source_location('et_ocs_103_2026',13,pages([29])).
et_specification('et_ocs_103_2026',13,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','adequadas para que todos os serviços sejam providos de forma adequada e com qualidade.').
et_provenance('c103_2026_et_00013','et_ocs_103_2026',paragraphs([13])).
et_provenance_page('c103_2026_et_00013','et_ocs_103_2026',pages([29])).
et_clause_scope('c103_2026_et_00013','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00014','ET 2.8','2.8. Caberá à CONTRATADA fornecer, quando solicitado pelo BNDES, qualquer informação relacionada aos serviços prestados.').
clause_of('c103_2026_et_00014','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',14,'2.8. Caberá à CONTRATADA fornecer, quando solicitado pelo BNDES, qualquer informação relacionada aos serviços prestados.').
et_source_item('et_ocs_103_2026',14,'2.8').
et_source_location('et_ocs_103_2026',14,pages([29])).
et_specification('et_ocs_103_2026',14,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','2.8. Caberá à CONTRATADA fornecer, quando solicitado pelo BNDES, qualquer informação relacionada aos serviços prestados.').
et_provenance('c103_2026_et_00014','et_ocs_103_2026',paragraphs([14])).
et_provenance_page('c103_2026_et_00014','et_ocs_103_2026',pages([29])).
et_clause_scope('c103_2026_et_00014','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00015','ET 2.9','2.9. O BNDES poderá convocar reunião para tratar de assuntos relacionados aos serviços sempre que identificar necessidade, informando à Contratada com antecedência mínima de 1(um) dia útil: local, data, hora e pauta. A reunião poderá ser presencial ou remota, a critério do BNDES. O preposto da Contratada deverá participar da reunião.').
clause_of('c103_2026_et_00015','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',15,'2.9. O BNDES poderá convocar reunião para tratar de assuntos relacionados aos serviços sempre que identificar necessidade, informando à Contratada com antecedência mínima de 1(um) dia útil: local, data, hora e pauta. A reunião poderá ser presencial ou remota, a critério do BNDES. O preposto da Contratada deverá participar da reunião.').
et_source_item('et_ocs_103_2026',15,'2.9').
et_source_location('et_ocs_103_2026',15,pages([29])).
et_specification('et_ocs_103_2026',15,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','2.9. O BNDES poderá convocar reunião para tratar de assuntos relacionados aos serviços sempre que identificar necessidade, informando à Contratada com antecedência mínima de 1(um) dia útil: local, data, hora e pauta. A reunião poderá ser presencial ou remota, a critério do BNDES. O preposto da Contratada deverá participar da reunião.').
et_provenance('c103_2026_et_00015','et_ocs_103_2026',paragraphs([15])).
et_provenance_page('c103_2026_et_00015','et_ocs_103_2026',pages([29])).
et_clause_scope('c103_2026_et_00015','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00016','ET 3','3. DEFINIÇÕES TÉCNICAS').
clause_of('c103_2026_et_00016','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',16,'3. DEFINIÇÕES TÉCNICAS').
et_source_item('et_ocs_103_2026',16,'3').
et_source_location('et_ocs_103_2026',16,pages([29])).
et_specification('et_ocs_103_2026',16,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','3. DEFINIÇÕES TÉCNICAS').
et_provenance('c103_2026_et_00016','et_ocs_103_2026',paragraphs([16])).
et_provenance_page('c103_2026_et_00016','et_ocs_103_2026',pages([29])).
et_clause_scope('c103_2026_et_00016','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00017','ET 3.1','3.1. Capacidade Líquida de armazenamento de dados é definida como a capacidade disponível e livre para uso nas mídias consideradas, sem utilização de compressão e/ou compactação de dados.').
clause_of('c103_2026_et_00017','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',17,'3.1. Capacidade Líquida de armazenamento de dados é definida como a capacidade disponível e livre para uso nas mídias consideradas, sem utilização de compressão e/ou compactação de dados.').
et_source_item('et_ocs_103_2026',17,'3.1').
et_source_location('et_ocs_103_2026',17,pages([29])).
et_specification('et_ocs_103_2026',17,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','3.1. Capacidade Líquida de armazenamento de dados é definida como a capacidade disponível e livre para uso nas mídias consideradas, sem utilização de compressão e/ou compactação de dados.').
et_provenance('c103_2026_et_00017','et_ocs_103_2026',paragraphs([17])).
et_provenance_page('c103_2026_et_00017','et_ocs_103_2026',pages([29])).
et_clause_scope('c103_2026_et_00017','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00018','ET 3.1.1','3.1.1. Para efeito do cálculo de capacidade líquida em "bytes" deverá ser utilizada a seguinte correspondência: 1 Megabyte (MB) = 1.000.000 Bytes; 1 Gigabyte (GB) = 1.000 Megabytes; 1 Terabyte (TB) = 1.000 Gigabytes; 1 Petabyte (PB) = 1.000 Terabytes.').
clause_of('c103_2026_et_00018','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',18,'3.1.1. Para efeito do cálculo de capacidade líquida em "bytes" deverá ser utilizada a seguinte correspondência: 1 Megabyte (MB) = 1.000.000 Bytes; 1 Gigabyte (GB) = 1.000 Megabytes; 1 Terabyte (TB) = 1.000 Gigabytes; 1 Petabyte (PB) = 1.000 Terabytes.').
et_source_item('et_ocs_103_2026',18,'3.1.1').
et_source_location('et_ocs_103_2026',18,pages([29])).
et_specification('et_ocs_103_2026',18,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','3.1.1. Para efeito do cálculo de capacidade líquida em "bytes" deverá ser utilizada a seguinte correspondência: 1 Megabyte (MB) = 1.000.000 Bytes; 1 Gigabyte (GB) = 1.000 Megabytes; 1 Terabyte (TB) = 1.000 Gigabytes; 1 Petabyte (PB) = 1.000 Terabytes.').
et_provenance('c103_2026_et_00018','et_ocs_103_2026',paragraphs([18])).
et_provenance_page('c103_2026_et_00018','et_ocs_103_2026',pages([29])).
et_clause_scope('c103_2026_et_00018','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00019','ET 3.2','3.2. Host é o equipamento de processamento de dados que faz uso do subsistema de armazenamento secundário de dados, qual seja, o mainframe.').
clause_of('c103_2026_et_00019','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',19,'3.2. Host é o equipamento de processamento de dados que faz uso do subsistema de armazenamento secundário de dados, qual seja, o mainframe.').
et_source_item('et_ocs_103_2026',19,'3.2').
et_source_location('et_ocs_103_2026',19,pages([29])).
et_specification('et_ocs_103_2026',19,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','3.2. Host é o equipamento de processamento de dados que faz uso do subsistema de armazenamento secundário de dados, qual seja, o mainframe.').
et_provenance('c103_2026_et_00019','et_ocs_103_2026',paragraphs([19])).
et_provenance_page('c103_2026_et_00019','et_ocs_103_2026',pages([29])).
et_clause_scope('c103_2026_et_00019','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00020','ET 3.3','3.3. Hot Plug e hot swap são termos intercambiáveis e referem-se à característica de permitir a troca de componentes de um equipamento, com o mesmo ligado, sem a necessidade de interromper seu funcionamento normal e sem danos a sua operação ou qualquer de seus componentes.').
clause_of('c103_2026_et_00020','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',20,'3.3. Hot Plug e hot swap são termos intercambiáveis e referem-se à característica de permitir a troca de componentes de um equipamento, com o mesmo ligado, sem a necessidade de interromper seu funcionamento normal e sem danos a sua operação ou qualquer de seus componentes.').
et_source_item('et_ocs_103_2026',20,'3.3').
et_source_location('et_ocs_103_2026',20,pages([29])).
et_specification('et_ocs_103_2026',20,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','3.3. Hot Plug e hot swap são termos intercambiáveis e referem-se à característica de permitir a troca de componentes de um equipamento, com o mesmo ligado, sem a necessidade de interromper seu funcionamento normal e sem danos a sua operação ou qualquer de seus componentes.').
et_provenance('c103_2026_et_00020','et_ocs_103_2026',paragraphs([20])).
et_provenance_page('c103_2026_et_00020','et_ocs_103_2026',pages([29])).
et_clause_scope('c103_2026_et_00020','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00021','ET 3.4','3.4. TCP/IP é um conjunto de protocolos de comunicação em rede.').
clause_of('c103_2026_et_00021','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',21,'3.4. TCP/IP é um conjunto de protocolos de comunicação em rede.').
et_source_item('et_ocs_103_2026',21,'3.4').
et_source_location('et_ocs_103_2026',21,pages([29])).
et_specification('et_ocs_103_2026',21,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','3.4. TCP/IP é um conjunto de protocolos de comunicação em rede.').
et_provenance('c103_2026_et_00021','et_ocs_103_2026',paragraphs([21])).
et_provenance_page('c103_2026_et_00021','et_ocs_103_2026',pages([29])).
et_clause_scope('c103_2026_et_00021','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00022','ET 3.5','3.5. FICON (Fibre Connection) é um protocolo Fibre Channel camada 4 usado para mapear a infraestrutura e protocolo de cabeamento entre control unit e canais IBM para serviços e infraestrutura padrão de Fibre Channel.').
clause_of('c103_2026_et_00022','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',22,'3.5. FICON (Fibre Connection) é um protocolo Fibre Channel camada 4 usado para mapear a infraestrutura e protocolo de cabeamento entre control unit e canais IBM para serviços e infraestrutura padrão de Fibre Channel.').
et_source_item('et_ocs_103_2026',22,'3.5').
et_source_location('et_ocs_103_2026',22,pages([29])).
et_specification('et_ocs_103_2026',22,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','3.5. FICON (Fibre Connection) é um protocolo Fibre Channel camada 4 usado para mapear a infraestrutura e protocolo de cabeamento entre control unit e canais IBM para serviços e infraestrutura padrão de Fibre Channel.').
et_provenance('c103_2026_et_00022','et_ocs_103_2026',paragraphs([22])).
et_provenance_page('c103_2026_et_00022','et_ocs_103_2026',pages([29])).
et_clause_scope('c103_2026_et_00022','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00023','ET 3.6','3.6. Grid é uma rede lógica formada por dois ou mais equipamentos VTS que trabalham juntos para prover alta disponibilidade e replicação de dados entre os nós participantes. Cada equipamento VTS é um nó participante do grid.').
clause_of('c103_2026_et_00023','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',23,'3.6. Grid é uma rede lógica formada por dois ou mais equipamentos VTS que trabalham juntos para prover alta disponibilidade e replicação de dados entre os nós participantes. Cada equipamento VTS é um nó participante do grid.').
et_source_item('et_ocs_103_2026',23,'3.6').
et_source_location('et_ocs_103_2026',23,pages([29])).
et_specification('et_ocs_103_2026',23,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','3.6. Grid é uma rede lógica formada por dois ou mais equipamentos VTS que trabalham juntos para prover alta disponibilidade e replicação de dados entre os nós participantes. Cada equipamento VTS é um nó participante do grid.').
et_provenance('c103_2026_et_00023','et_ocs_103_2026',paragraphs([23])).
et_provenance_page('c103_2026_et_00023','et_ocs_103_2026',pages([29])).
et_clause_scope('c103_2026_et_00023','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00024','ET 3.7','3.7. Nó de um grid refere-se ao papel que o VTS desempenha no grid, nó primário ou secundário.').
clause_of('c103_2026_et_00024','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',24,'3.7. Nó de um grid refere-se ao papel que o VTS desempenha no grid, nó primário ou secundário.').
et_source_item('et_ocs_103_2026',24,'3.7').
et_source_location('et_ocs_103_2026',24,pages([30])).
et_specification('et_ocs_103_2026',24,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','3.7. Nó de um grid refere-se ao papel que o VTS desempenha no grid, nó primário ou secundário.').
et_provenance('c103_2026_et_00024','et_ocs_103_2026',paragraphs([24])).
et_provenance_page('c103_2026_et_00024','et_ocs_103_2026',pages([30])).
et_clause_scope('c103_2026_et_00024','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00025','ET 3.8','3.8. Nó primário é onde as operações de leitura/escrita ocorrem prioritariamente, sendo o nó que o sistema operacional do mainframe (z/OS) acessa para operar o volume.').
clause_of('c103_2026_et_00025','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',25,'3.8. Nó primário é onde as operações de leitura/escrita ocorrem prioritariamente, sendo o nó que o sistema operacional do mainframe (z/OS) acessa para operar o volume.').
et_source_item('et_ocs_103_2026',25,'3.8').
et_source_location('et_ocs_103_2026',25,pages([30])).
et_specification('et_ocs_103_2026',25,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','3.8. Nó primário é onde as operações de leitura/escrita ocorrem prioritariamente, sendo o nó que o sistema operacional do mainframe (z/OS) acessa para operar o volume.').
et_provenance('c103_2026_et_00025','et_ocs_103_2026',paragraphs([25])).
et_provenance_page('c103_2026_et_00025','et_ocs_103_2026',pages([30])).
et_clause_scope('c103_2026_et_00025','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00026','ET 3.9','3.9. Nós secundários são os demais nós do grid que recebem copias replicadas. Servem como backup para a recuperação em caso de falha do nó primário e podem ser promovidos a nó primário em caso de falha daquele originalmente definido como tal.').
clause_of('c103_2026_et_00026','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',26,'3.9. Nós secundários são os demais nós do grid que recebem copias replicadas. Servem como backup para a recuperação em caso de falha do nó primário e podem ser promovidos a nó primário em caso de falha daquele originalmente definido como tal.').
et_source_item('et_ocs_103_2026',26,'3.9').
et_source_location('et_ocs_103_2026',26,pages([30])).
et_specification('et_ocs_103_2026',26,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','3.9. Nós secundários são os demais nós do grid que recebem copias replicadas. Servem como backup para a recuperação em caso de falha do nó primário e podem ser promovidos a nó primário em caso de falha daquele originalmente definido como tal.').
et_provenance('c103_2026_et_00026','et_ocs_103_2026',paragraphs([26])).
et_provenance_page('c103_2026_et_00026','et_ocs_103_2026',pages([30])).
et_clause_scope('c103_2026_et_00026','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00027','ET 3.10','3.10. Hydra é um termo usado como sinônimo de VTS. Não representa uma sigla, mas sim o codinome para arquitetura TS7700/VTS da IBM.').
clause_of('c103_2026_et_00027','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',27,'3.10. Hydra é um termo usado como sinônimo de VTS. Não representa uma sigla, mas sim o codinome para arquitetura TS7700/VTS da IBM.').
et_source_item('et_ocs_103_2026',27,'3.10').
et_source_location('et_ocs_103_2026',27,pages([30])).
et_specification('et_ocs_103_2026',27,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','3.10. Hydra é um termo usado como sinônimo de VTS. Não representa uma sigla, mas sim o codinome para arquitetura TS7700/VTS da IBM.').
et_provenance('c103_2026_et_00027','et_ocs_103_2026',paragraphs([27])).
et_provenance_page('c103_2026_et_00027','et_ocs_103_2026',pages([30])).
et_clause_scope('c103_2026_et_00027','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00028','ET 3.11','3.11. COS (Cloud Object Storage) é a solução de armazenamento de objetos da IBM projetada para armazenar grandes volumes de dados não estruturados (como backups, imagens, vídeos, logs, dados analíticos etc.) de forma escalável, segura e compatível com o protocolo S3 da AWS. Pode ser implantado on- premises ou em nuvem IBM Cloud.').
clause_of('c103_2026_et_00028','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',28,'3.11. COS (Cloud Object Storage) é a solução de armazenamento de objetos da IBM projetada para armazenar grandes volumes de dados não estruturados (como backups, imagens, vídeos, logs, dados analíticos etc.) de forma escalável, segura e compatível com o protocolo S3 da AWS. Pode ser implantado on- premises ou em nuvem IBM Cloud.').
et_source_item('et_ocs_103_2026',28,'3.11').
et_source_location('et_ocs_103_2026',28,pages([30])).
et_specification('et_ocs_103_2026',28,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','3.11. COS (Cloud Object Storage) é a solução de armazenamento de objetos da IBM projetada para armazenar grandes volumes de dados não estruturados (como backups, imagens, vídeos, logs, dados analíticos etc.) de forma escalável, segura e compatível com o protocolo S3 da AWS. Pode ser implantado on- premises ou em nuvem IBM Cloud.').
et_provenance('c103_2026_et_00028','et_ocs_103_2026',paragraphs([28])).
et_provenance_page('c103_2026_et_00028','et_ocs_103_2026',pages([30])).
et_clause_scope('c103_2026_et_00028','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00029','ET 3.12','3.12. Protocolo S3 refere-se à interface de programação de aplicações (API) utilizada para se comunicar com sistemas de armazenamento em nuvem compatíveis com o Amazon S3 (Simple Storage Service), da AWS.').
clause_of('c103_2026_et_00029','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',29,'3.12. Protocolo S3 refere-se à interface de programação de aplicações (API) utilizada para se comunicar com sistemas de armazenamento em nuvem compatíveis com o Amazon S3 (Simple Storage Service), da AWS.').
et_source_item('et_ocs_103_2026',29,'3.12').
et_source_location('et_ocs_103_2026',29,pages([30])).
et_specification('et_ocs_103_2026',29,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','3.12. Protocolo S3 refere-se à interface de programação de aplicações (API) utilizada para se comunicar com sistemas de armazenamento em nuvem compatíveis com o Amazon S3 (Simple Storage Service), da AWS.').
et_provenance('c103_2026_et_00029','et_ocs_103_2026',paragraphs([29])).
et_provenance_page('c103_2026_et_00029','et_ocs_103_2026',pages([30])).
et_clause_scope('c103_2026_et_00029','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00030','ET 3.13','3.13. On-Premises é o modelo de processamento e o armazenamento de dados onde todos os recursos de TI, incluindo hardware, software, bancos de dados e aplicações — são hospedados, operados e administrados nas dependências da própria instituição, e não em nuvem pública ou de terceiros.').
clause_of('c103_2026_et_00030','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',30,'3.13. On-Premises é o modelo de processamento e o armazenamento de dados onde todos os recursos de TI, incluindo hardware, software, bancos de dados e aplicações — são hospedados, operados e administrados nas dependências da própria instituição, e não em nuvem pública ou de terceiros.').
et_source_item('et_ocs_103_2026',30,'3.13').
et_source_location('et_ocs_103_2026',30,pages([30])).
et_specification('et_ocs_103_2026',30,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','3.13. On-Premises é o modelo de processamento e o armazenamento de dados onde todos os recursos de TI, incluindo hardware, software, bancos de dados e aplicações — são hospedados, operados e administrados nas dependências da própria instituição, e não em nuvem pública ou de terceiros.').
et_provenance('c103_2026_et_00030','et_ocs_103_2026',paragraphs([30])).
et_provenance_page('c103_2026_et_00030','et_ocs_103_2026',pages([30])).
et_clause_scope('c103_2026_et_00030','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00031','ET 4','4. AMBIENTE DO BNDES').
clause_of('c103_2026_et_00031','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',31,'4. AMBIENTE DO BNDES').
et_source_item('et_ocs_103_2026',31,'4').
et_source_location('et_ocs_103_2026',31,pages([30])).
et_specification('et_ocs_103_2026',31,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','4. AMBIENTE DO BNDES').
et_provenance('c103_2026_et_00031','et_ocs_103_2026',paragraphs([31])).
et_provenance_page('c103_2026_et_00031','et_ocs_103_2026',pages([30])).
et_clause_scope('c103_2026_et_00031','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00032','ET 4.1','4.1. Um mainframe IBM zSeries z16-A02 (3932-N03), localizado no DC principal, rodando z/OS versão 2.5 e superiores.').
clause_of('c103_2026_et_00032','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',32,'4.1. Um mainframe IBM zSeries z16-A02 (3932-N03), localizado no DC principal, rodando z/OS versão 2.5 e superiores.').
et_source_item('et_ocs_103_2026',32,'4.1').
et_source_location('et_ocs_103_2026',32,pages([30])).
et_specification('et_ocs_103_2026',32,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','4.1. Um mainframe IBM zSeries z16-A02 (3932-N03), localizado no DC principal, rodando z/OS versão 2.5 e superiores.').
et_provenance('c103_2026_et_00032','et_ocs_103_2026',paragraphs([32])).
et_provenance_page('c103_2026_et_00032','et_ocs_103_2026',pages([30])).
et_clause_scope('c103_2026_et_00032','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00033','ET 4.1.1','4.1.1. O mainframe dispõe de 6 portas FICON disponíveis, para conexão a novos equipamentos, a saber:').
clause_of('c103_2026_et_00033','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',33,'4.1.1. O mainframe dispõe de 6 portas FICON disponíveis, para conexão a novos equipamentos, a saber:').
et_source_item('et_ocs_103_2026',33,'4.1.1').
et_source_location('et_ocs_103_2026',33,pages([30])).
et_specification('et_ocs_103_2026',33,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','4.1.1. O mainframe dispõe de 6 portas FICON disponíveis, para conexão a novos equipamentos, a saber:').
et_provenance('c103_2026_et_00033','et_ocs_103_2026',paragraphs([33])).
et_provenance_page('c103_2026_et_00033','et_ocs_103_2026',pages([30])).
et_clause_scope('c103_2026_et_00033','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00034','ET 4.1.1.1','4.1.1.1. 4 portas FICON Express 32S LX; e').
clause_of('c103_2026_et_00034','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',34,'4.1.1.1. 4 portas FICON Express 32S LX; e').
et_source_item('et_ocs_103_2026',34,'4.1.1.1').
et_source_location('et_ocs_103_2026',34,pages([30])).
et_specification('et_ocs_103_2026',34,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','4.1.1.1. 4 portas FICON Express 32S LX; e').
et_provenance('c103_2026_et_00034','et_ocs_103_2026',paragraphs([34])).
et_provenance_page('c103_2026_et_00034','et_ocs_103_2026',pages([30])).
et_clause_scope('c103_2026_et_00034','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00035','ET 4.1.1.2','4.1.1.2. 2 portas FICON Express 32S SX;').
clause_of('c103_2026_et_00035','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',35,'4.1.1.2. 2 portas FICON Express 32S SX;').
et_source_item('et_ocs_103_2026',35,'4.1.1.2').
et_source_location('et_ocs_103_2026',35,pages([30])).
et_specification('et_ocs_103_2026',35,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','4.1.1.2. 2 portas FICON Express 32S SX;').
et_provenance('c103_2026_et_00035','et_ocs_103_2026',paragraphs([35])).
et_provenance_page('c103_2026_et_00035','et_ocs_103_2026',pages([30])).
et_clause_scope('c103_2026_et_00035','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00036','ET 4.1.2','4.1.2. O mainframe dispõe de 3 (três) portas Ethernet OSA-Express 1000BASE-T SFP disponíveis, para conexão a novos equipamentos;').
clause_of('c103_2026_et_00036','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',36,'4.1.2. O mainframe dispõe de 3 (três) portas Ethernet OSA-Express 1000BASE-T SFP disponíveis, para conexão a novos equipamentos;').
et_source_item('et_ocs_103_2026',36,'4.1.2').
et_source_location('et_ocs_103_2026',36,pages([30])).
et_specification('et_ocs_103_2026',36,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','4.1.2. O mainframe dispõe de 3 (três) portas Ethernet OSA-Express 1000BASE-T SFP disponíveis, para conexão a novos equipamentos;').
et_provenance('c103_2026_et_00036','et_ocs_103_2026',paragraphs([36])).
et_provenance_page('c103_2026_et_00036','et_ocs_103_2026',pages([30])).
et_clause_scope('c103_2026_et_00036','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00037','ET 4.1.3','4.1.3. O software utilizado para backup do mainframe é o ADRDSSU;').
clause_of('c103_2026_et_00037','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',37,'4.1.3. O software utilizado para backup do mainframe é o ADRDSSU;').
et_source_item('et_ocs_103_2026',37,'4.1.3').
et_source_location('et_ocs_103_2026',37,pages([30])).
et_specification('et_ocs_103_2026',37,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','4.1.3. O software utilizado para backup do mainframe é o ADRDSSU;').
et_provenance('c103_2026_et_00037','et_ocs_103_2026',paragraphs([37])).
et_provenance_page('c103_2026_et_00037','et_ocs_103_2026',pages([30])).
et_clause_scope('c103_2026_et_00037','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00038','ET 4.1.4','4.1.4. O backup dos bancos de dados do mainframe é feito por utilitário próprio do ADABAS;').
clause_of('c103_2026_et_00038','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',38,'4.1.4. O backup dos bancos de dados do mainframe é feito por utilitário próprio do ADABAS;').
et_source_item('et_ocs_103_2026',38,'4.1.4').
et_source_location('et_ocs_103_2026',38,pages([31])).
et_specification('et_ocs_103_2026',38,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','4.1.4. O backup dos bancos de dados do mainframe é feito por utilitário próprio do ADABAS;').
et_provenance('c103_2026_et_00038','et_ocs_103_2026',paragraphs([38])).
et_provenance_page('c103_2026_et_00038','et_ocs_103_2026',pages([31])).
et_clause_scope('c103_2026_et_00038','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00039','ET 4.1.5','4.1.5. O software de armazenamento hierárquico no mainframe é o IBM DFHSM;').
clause_of('c103_2026_et_00039','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',39,'4.1.5. O software de armazenamento hierárquico no mainframe é o IBM DFHSM;').
et_source_item('et_ocs_103_2026',39,'4.1.5').
et_source_location('et_ocs_103_2026',39,pages([31])).
et_specification('et_ocs_103_2026',39,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','4.1.5. O software de armazenamento hierárquico no mainframe é o IBM DFHSM;').
et_provenance('c103_2026_et_00039','et_ocs_103_2026',paragraphs([39])).
et_provenance_page('c103_2026_et_00039','et_ocs_103_2026',pages([31])).
et_clause_scope('c103_2026_et_00039','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00040','ET 4.2','4.2. Um mainframe IBM zSeries z16-A02 (3932-A01) operando em modo CBU (Capacity Backup), localizado no DC alternativo, rodando z/OS versão 2.5 e superiores.').
clause_of('c103_2026_et_00040','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',40,'4.2. Um mainframe IBM zSeries z16-A02 (3932-A01) operando em modo CBU (Capacity Backup), localizado no DC alternativo, rodando z/OS versão 2.5 e superiores.').
et_source_item('et_ocs_103_2026',40,'4.2').
et_source_location('et_ocs_103_2026',40,pages([31])).
et_specification('et_ocs_103_2026',40,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','4.2. Um mainframe IBM zSeries z16-A02 (3932-A01) operando em modo CBU (Capacity Backup), localizado no DC alternativo, rodando z/OS versão 2.5 e superiores.').
et_provenance('c103_2026_et_00040','et_ocs_103_2026',paragraphs([40])).
et_provenance_page('c103_2026_et_00040','et_ocs_103_2026',pages([31])).
et_clause_scope('c103_2026_et_00040','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00041','ET 4.2.1','4.2.1. O mainframe dispõe de 6 portas FICON disponíveis, para conexão a novos equipamentos, a saber:').
clause_of('c103_2026_et_00041','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',41,'4.2.1. O mainframe dispõe de 6 portas FICON disponíveis, para conexão a novos equipamentos, a saber:').
et_source_item('et_ocs_103_2026',41,'4.2.1').
et_source_location('et_ocs_103_2026',41,pages([31])).
et_specification('et_ocs_103_2026',41,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','4.2.1. O mainframe dispõe de 6 portas FICON disponíveis, para conexão a novos equipamentos, a saber:').
et_provenance('c103_2026_et_00041','et_ocs_103_2026',paragraphs([41])).
et_provenance_page('c103_2026_et_00041','et_ocs_103_2026',pages([31])).
et_clause_scope('c103_2026_et_00041','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00042','ET 4.2.1.1','4.2.1.1. 4 portas FICON Express 32S LX e').
clause_of('c103_2026_et_00042','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',42,'4.2.1.1. 4 portas FICON Express 32S LX e').
et_source_item('et_ocs_103_2026',42,'4.2.1.1').
et_source_location('et_ocs_103_2026',42,pages([31])).
et_specification('et_ocs_103_2026',42,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','4.2.1.1. 4 portas FICON Express 32S LX e').
et_provenance('c103_2026_et_00042','et_ocs_103_2026',paragraphs([42])).
et_provenance_page('c103_2026_et_00042','et_ocs_103_2026',pages([31])).
et_clause_scope('c103_2026_et_00042','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00043','ET 4.2.1.2','4.2.1.2. 4 portas FICON Express 32S SX;').
clause_of('c103_2026_et_00043','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',43,'4.2.1.2. 4 portas FICON Express 32S SX;').
et_source_item('et_ocs_103_2026',43,'4.2.1.2').
et_source_location('et_ocs_103_2026',43,pages([31])).
et_specification('et_ocs_103_2026',43,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','4.2.1.2. 4 portas FICON Express 32S SX;').
et_provenance('c103_2026_et_00043','et_ocs_103_2026',paragraphs([43])).
et_provenance_page('c103_2026_et_00043','et_ocs_103_2026',pages([31])).
et_clause_scope('c103_2026_et_00043','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00044','ET 4.2.2','4.2.2. O software utilizado para backup do mainframe é o ADRDSSU;').
clause_of('c103_2026_et_00044','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',44,'4.2.2. O software utilizado para backup do mainframe é o ADRDSSU;').
et_source_item('et_ocs_103_2026',44,'4.2.2').
et_source_location('et_ocs_103_2026',44,pages([31])).
et_specification('et_ocs_103_2026',44,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','4.2.2. O software utilizado para backup do mainframe é o ADRDSSU;').
et_provenance('c103_2026_et_00044','et_ocs_103_2026',paragraphs([44])).
et_provenance_page('c103_2026_et_00044','et_ocs_103_2026',pages([31])).
et_clause_scope('c103_2026_et_00044','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00045','ET 4.2.3','4.2.3. O backup dos bancos de dados do mainframe é feito por utilitário próprio do ADABAS;').
clause_of('c103_2026_et_00045','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',45,'4.2.3. O backup dos bancos de dados do mainframe é feito por utilitário próprio do ADABAS;').
et_source_item('et_ocs_103_2026',45,'4.2.3').
et_source_location('et_ocs_103_2026',45,pages([31])).
et_specification('et_ocs_103_2026',45,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','4.2.3. O backup dos bancos de dados do mainframe é feito por utilitário próprio do ADABAS;').
et_provenance('c103_2026_et_00045','et_ocs_103_2026',paragraphs([45])).
et_provenance_page('c103_2026_et_00045','et_ocs_103_2026',pages([31])).
et_clause_scope('c103_2026_et_00045','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00046','ET 4.2.4','4.2.4. O software de armazenamento hierárquico no mainframe é o IBM DFHSM;').
clause_of('c103_2026_et_00046','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',46,'4.2.4. O software de armazenamento hierárquico no mainframe é o IBM DFHSM;').
et_source_item('et_ocs_103_2026',46,'4.2.4').
et_source_location('et_ocs_103_2026',46,pages([31])).
et_specification('et_ocs_103_2026',46,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','4.2.4. O software de armazenamento hierárquico no mainframe é o IBM DFHSM;').
et_provenance('c103_2026_et_00046','et_ocs_103_2026',paragraphs([46])).
et_provenance_page('c103_2026_et_00046','et_ocs_103_2026',pages([31])).
et_clause_scope('c103_2026_et_00046','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00047','ET 4.3','4.3. Um VTS modelo IBM TS7770 (3948-VED), instalado no DC principal, conectado ao mainframe deste Data Center via 4 conexões FICON, e conectado ao VTS do DC alternativo via 2 conexões FICON;').
clause_of('c103_2026_et_00047','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',47,'4.3. Um VTS modelo IBM TS7770 (3948-VED), instalado no DC principal, conectado ao mainframe deste Data Center via 4 conexões FICON, e conectado ao VTS do DC alternativo via 2 conexões FICON;').
et_source_item('et_ocs_103_2026',47,'4.3').
et_source_location('et_ocs_103_2026',47,pages([31])).
et_specification('et_ocs_103_2026',47,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','4.3. Um VTS modelo IBM TS7770 (3948-VED), instalado no DC principal, conectado ao mainframe deste Data Center via 4 conexões FICON, e conectado ao VTS do DC alternativo via 2 conexões FICON;').
et_provenance('c103_2026_et_00047','et_ocs_103_2026',paragraphs([47])).
et_provenance_page('c103_2026_et_00047','et_ocs_103_2026',pages([31])).
et_clause_scope('c103_2026_et_00047','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00048','ET 4.4','4.4. Um VTS modelo IBM TS7770T (3597-VED), o qual será substituído pelo objeto ora especificado, instalado do DC alternativo utilizado para replicação de todas as fitas virtuais gravadas no VTS do DC principal (operação no modo grid) e servindo como backup em caso de falha deste. Este equipamento está conectado ao mainframe do DC alternativo via 2 conexões FICON e ao mainframe do DC principal via outras 2 conexões FICON. Este equipamento está conectado à fitoteca do DC alternativo. Este equipamento pertence à Takoda sendo utilizado pelo BNDES sob contrato de hosting.').
clause_of('c103_2026_et_00048','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',48,'4.4. Um VTS modelo IBM TS7770T (3597-VED), o qual será substituído pelo objeto ora especificado, instalado do DC alternativo utilizado para replicação de todas as fitas virtuais gravadas no VTS do DC principal (operação no modo grid) e servindo como backup em caso de falha deste. Este equipamento está conectado ao mainframe do DC alternativo via 2 conexões FICON e ao mainframe do DC principal via outras 2 conexões FICON. Este equipamento está conectado à fitoteca do DC alternativo. Este equipamento pertence à Takoda sendo utilizado pelo BNDES sob contrato de hosting.').
et_source_item('et_ocs_103_2026',48,'4.4').
et_source_location('et_ocs_103_2026',48,pages([31])).
et_specification('et_ocs_103_2026',48,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','4.4. Um VTS modelo IBM TS7770T (3597-VED), o qual será substituído pelo objeto ora especificado, instalado do DC alternativo utilizado para replicação de todas as fitas virtuais gravadas no VTS do DC principal (operação no modo grid) e servindo como backup em caso de falha deste. Este equipamento está conectado ao mainframe do DC alternativo via 2 conexões FICON e ao mainframe do DC principal via outras 2 conexões FICON. Este equipamento está conectado à fitoteca do DC alternativo. Este equipamento pertence à Takoda sendo utilizado pelo BNDES sob contrato de hosting.').
et_provenance('c103_2026_et_00048','et_ocs_103_2026',paragraphs([48])).
et_provenance_page('c103_2026_et_00048','et_ocs_103_2026',pages([31])).
et_clause_scope('c103_2026_et_00048','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00049','ET 4.5','4.5. Duas unidades idênticas de armazenamento de dados Hitachi modelo VSP- 5200, sendo uma instalada no DC principal e outra instalada no DC alternativo, cada uma delas conectadas nos mainframes em seus respectivos Data Centers.').
clause_of('c103_2026_et_00049','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',49,'4.5. Duas unidades idênticas de armazenamento de dados Hitachi modelo VSP- 5200, sendo uma instalada no DC principal e outra instalada no DC alternativo, cada uma delas conectadas nos mainframes em seus respectivos Data Centers.').
et_source_item('et_ocs_103_2026',49,'4.5').
et_source_location('et_ocs_103_2026',49,pages([31])).
et_specification('et_ocs_103_2026',49,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','4.5. Duas unidades idênticas de armazenamento de dados Hitachi modelo VSP- 5200, sendo uma instalada no DC principal e outra instalada no DC alternativo, cada uma delas conectadas nos mainframes em seus respectivos Data Centers.').
et_provenance('c103_2026_et_00049','et_ocs_103_2026',paragraphs([49])).
et_provenance_page('c103_2026_et_00049','et_ocs_103_2026',pages([31])).
et_clause_scope('c103_2026_et_00049','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00050','ET 4.6','4.6. Uma fitoteca IBM modelo TS4500, com 5 de seus drives TS1150 (3592-EH8), conectados ao VTS do DC alternativo. Este equipamento pertence à Takoda sendo utilizado pelo BNDES sob contrato de hosting.').
clause_of('c103_2026_et_00050','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',50,'4.6. Uma fitoteca IBM modelo TS4500, com 5 de seus drives TS1150 (3592-EH8), conectados ao VTS do DC alternativo. Este equipamento pertence à Takoda sendo utilizado pelo BNDES sob contrato de hosting.').
et_source_item('et_ocs_103_2026',50,'4.6').
et_source_location('et_ocs_103_2026',50,pages([31])).
et_specification('et_ocs_103_2026',50,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','4.6. Uma fitoteca IBM modelo TS4500, com 5 de seus drives TS1150 (3592-EH8), conectados ao VTS do DC alternativo. Este equipamento pertence à Takoda sendo utilizado pelo BNDES sob contrato de hosting.').
et_provenance('c103_2026_et_00050','et_ocs_103_2026',paragraphs([50])).
et_provenance_page('c103_2026_et_00050','et_ocs_103_2026',pages([31])).
et_clause_scope('c103_2026_et_00050','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00051','ET 5','5. VISTORIA').
clause_of('c103_2026_et_00051','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',51,'5. VISTORIA').
et_source_item('et_ocs_103_2026',51,'5').
et_source_location('et_ocs_103_2026',51,pages([31])).
et_specification('et_ocs_103_2026',51,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','5. VISTORIA').
et_provenance('c103_2026_et_00051','et_ocs_103_2026',paragraphs([51])).
et_provenance_page('c103_2026_et_00051','et_ocs_103_2026',pages([31])).
et_clause_scope('c103_2026_et_00051','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00052','ET 5.1','5.1. É facultado às empresas interessadas vistoriar a instalação do DC principal ou do DC alternativo com o objetivo de avaliar as condições da execução dos').
clause_of('c103_2026_et_00052','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',52,'5.1. É facultado às empresas interessadas vistoriar a instalação do DC principal ou do DC alternativo com o objetivo de avaliar as condições da execução dos').
et_source_item('et_ocs_103_2026',52,'5.1').
et_source_location('et_ocs_103_2026',52,pages([31])).
et_specification('et_ocs_103_2026',52,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','5.1. É facultado às empresas interessadas vistoriar a instalação do DC principal ou do DC alternativo com o objetivo de avaliar as condições da execução dos').
et_provenance('c103_2026_et_00052','et_ocs_103_2026',paragraphs([52])).
et_provenance_page('c103_2026_et_00052','et_ocs_103_2026',pages([31])).
et_clause_scope('c103_2026_et_00052','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00053','ET 5.1','serviços no local; e esclarecer as dúvidas inerentes ao objeto deste certame, visando uma adequada formulação da proposta.').
clause_of('c103_2026_et_00053','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',53,'serviços no local; e esclarecer as dúvidas inerentes ao objeto deste certame, visando uma adequada formulação da proposta.').
et_source_item('et_ocs_103_2026',53,'pagina_32').
et_source_location('et_ocs_103_2026',53,pages([32])).
et_specification('et_ocs_103_2026',53,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','serviços no local; e esclarecer as dúvidas inerentes ao objeto deste certame, visando uma adequada formulação da proposta.').
et_provenance('c103_2026_et_00053','et_ocs_103_2026',paragraphs([53])).
et_provenance_page('c103_2026_et_00053','et_ocs_103_2026',pages([32])).
et_clause_scope('c103_2026_et_00053','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00054','ET 5.2','5.2. Em nenhuma hipótese a LICITANTE poderá alegar o desconhecimento das condições para a perfeita compreensão do objeto e integral execução contratual nos termos previstos nestas especificações técnicas.').
clause_of('c103_2026_et_00054','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',54,'5.2. Em nenhuma hipótese a LICITANTE poderá alegar o desconhecimento das condições para a perfeita compreensão do objeto e integral execução contratual nos termos previstos nestas especificações técnicas.').
et_source_item('et_ocs_103_2026',54,'5.2').
et_source_location('et_ocs_103_2026',54,pages([32])).
et_specification('et_ocs_103_2026',54,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','5.2. Em nenhuma hipótese a LICITANTE poderá alegar o desconhecimento das condições para a perfeita compreensão do objeto e integral execução contratual nos termos previstos nestas especificações técnicas.').
et_provenance('c103_2026_et_00054','et_ocs_103_2026',paragraphs([54])).
et_provenance_page('c103_2026_et_00054','et_ocs_103_2026',pages([32])).
et_clause_scope('c103_2026_et_00054','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00055','ET 5.3','5.3. A vistoria poderá ser realizada até o dia útil anterior a data da sessão pública.').
clause_of('c103_2026_et_00055','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',55,'5.3. A vistoria poderá ser realizada até o dia útil anterior a data da sessão pública.').
et_source_item('et_ocs_103_2026',55,'5.3').
et_source_location('et_ocs_103_2026',55,pages([32])).
et_specification('et_ocs_103_2026',55,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','5.3. A vistoria poderá ser realizada até o dia útil anterior a data da sessão pública.').
et_provenance('c103_2026_et_00055','et_ocs_103_2026',paragraphs([55])).
et_provenance_page('c103_2026_et_00055','et_ocs_103_2026',pages([32])).
et_clause_scope('c103_2026_et_00055','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00056','ET 5.4','5.4. A vistoria deverá ser marcada previamente, no horário de 10 às 18 horas em dias úteis e com uma antecedência mínima de 1 (um) dia útil observando-se a data limite para sua realização conforme subitem 5.3, por mensagens de correio eletrônico enviada e entregue para o endereço licitacoes.infra@bndes.gov.br no servidor de correio eletrônico do BNDES.').
clause_of('c103_2026_et_00056','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',56,'5.4. A vistoria deverá ser marcada previamente, no horário de 10 às 18 horas em dias úteis e com uma antecedência mínima de 1 (um) dia útil observando-se a data limite para sua realização conforme subitem 5.3, por mensagens de correio eletrônico enviada e entregue para o endereço licitacoes.infra@bndes.gov.br no servidor de correio eletrônico do BNDES.').
et_source_item('et_ocs_103_2026',56,'5.4').
et_source_location('et_ocs_103_2026',56,pages([32])).
et_specification('et_ocs_103_2026',56,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','5.4. A vistoria deverá ser marcada previamente, no horário de 10 às 18 horas em dias úteis e com uma antecedência mínima de 1 (um) dia útil observando-se a data limite para sua realização conforme subitem 5.3, por mensagens de correio eletrônico enviada e entregue para o endereço licitacoes.infra@bndes.gov.br no servidor de correio eletrônico do BNDES.').
et_provenance('c103_2026_et_00056','et_ocs_103_2026',paragraphs([56])).
et_provenance_page('c103_2026_et_00056','et_ocs_103_2026',pages([32])).
et_clause_scope('c103_2026_et_00056','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00057','ET 5.5','5.5. Durante a vistoria, as empresas interessadas serão acompanhadas por um representante do BNDES.').
clause_of('c103_2026_et_00057','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',57,'5.5. Durante a vistoria, as empresas interessadas serão acompanhadas por um representante do BNDES.').
et_source_item('et_ocs_103_2026',57,'5.5').
et_source_location('et_ocs_103_2026',57,pages([32])).
et_specification('et_ocs_103_2026',57,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','5.5. Durante a vistoria, as empresas interessadas serão acompanhadas por um representante do BNDES.').
et_provenance('c103_2026_et_00057','et_ocs_103_2026',paragraphs([57])).
et_provenance_page('c103_2026_et_00057','et_ocs_103_2026',pages([32])).
et_clause_scope('c103_2026_et_00057','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00058','ET 5.6','5.6. As empresas interessadas deverão apresentar a Declaração de Vistoria e o Termo de Confidencialidade de Vistoria, conforme modelo apresentado no Edital, devidamente preenchido e assinado pelo preposto da sociedade de sua representação.').
clause_of('c103_2026_et_00058','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',58,'5.6. As empresas interessadas deverão apresentar a Declaração de Vistoria e o Termo de Confidencialidade de Vistoria, conforme modelo apresentado no Edital, devidamente preenchido e assinado pelo preposto da sociedade de sua representação.').
et_source_item('et_ocs_103_2026',58,'5.6').
et_source_location('et_ocs_103_2026',58,pages([32])).
et_specification('et_ocs_103_2026',58,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','5.6. As empresas interessadas deverão apresentar a Declaração de Vistoria e o Termo de Confidencialidade de Vistoria, conforme modelo apresentado no Edital, devidamente preenchido e assinado pelo preposto da sociedade de sua representação.').
et_provenance('c103_2026_et_00058','et_ocs_103_2026',paragraphs([58])).
et_provenance_page('c103_2026_et_00058','et_ocs_103_2026',pages([32])).
et_clause_scope('c103_2026_et_00058','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00059','ET 5.7','5.7. Nesta vistoria, as empresas interessadas poderão verificar as condições e o grau de dificuldade para realização dos serviços, podendo ser efetuados os exames e as medições necessárias.').
clause_of('c103_2026_et_00059','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',59,'5.7. Nesta vistoria, as empresas interessadas poderão verificar as condições e o grau de dificuldade para realização dos serviços, podendo ser efetuados os exames e as medições necessárias.').
et_source_item('et_ocs_103_2026',59,'5.7').
et_source_location('et_ocs_103_2026',59,pages([32])).
et_specification('et_ocs_103_2026',59,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','5.7. Nesta vistoria, as empresas interessadas poderão verificar as condições e o grau de dificuldade para realização dos serviços, podendo ser efetuados os exames e as medições necessárias.').
et_provenance('c103_2026_et_00059','et_ocs_103_2026',paragraphs([59])).
et_provenance_page('c103_2026_et_00059','et_ocs_103_2026',pages([32])).
et_clause_scope('c103_2026_et_00059','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00060','ET 5.8','5.8. A vistoria poderá ser realizada quantas vezes a empresa interessada julgar necessário para a elaboração de sua Proposta de Preços, sendo de sua exclusiva responsabilidade o levantamento dos dados quantitativos e qualitativos necessários para o total conhecimento de todas as particularidades dos serviços, não sendo aceitas, para efeitos legais, posteriores alegações de desconhecimento das condições de execução do objeto, decorrente de erros ou imperícias no levantamento realizado.').
clause_of('c103_2026_et_00060','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',60,'5.8. A vistoria poderá ser realizada quantas vezes a empresa interessada julgar necessário para a elaboração de sua Proposta de Preços, sendo de sua exclusiva responsabilidade o levantamento dos dados quantitativos e qualitativos necessários para o total conhecimento de todas as particularidades dos serviços, não sendo aceitas, para efeitos legais, posteriores alegações de desconhecimento das condições de execução do objeto, decorrente de erros ou imperícias no levantamento realizado.').
et_source_item('et_ocs_103_2026',60,'5.8').
et_source_location('et_ocs_103_2026',60,pages([32])).
et_specification('et_ocs_103_2026',60,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','5.8. A vistoria poderá ser realizada quantas vezes a empresa interessada julgar necessário para a elaboração de sua Proposta de Preços, sendo de sua exclusiva responsabilidade o levantamento dos dados quantitativos e qualitativos necessários para o total conhecimento de todas as particularidades dos serviços, não sendo aceitas, para efeitos legais, posteriores alegações de desconhecimento das condições de execução do objeto, decorrente de erros ou imperícias no levantamento realizado.').
et_provenance('c103_2026_et_00060','et_ocs_103_2026',paragraphs([60])).
et_provenance_page('c103_2026_et_00060','et_ocs_103_2026',pages([32])).
et_clause_scope('c103_2026_et_00060','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00061','ET 5.9','5.9. Durante a vistoria, nas instalações do BNDES, não será permitido o porte de imãs, de aparelhos que gerem campos eletromagnéticos, de aparelhos de comunicação de voz e de dados de qualquer tipo, de câmeras fotográficas e de vídeo, de alimentos, de bebidas e de materiais para fumantes.').
clause_of('c103_2026_et_00061','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',61,'5.9. Durante a vistoria, nas instalações do BNDES, não será permitido o porte de imãs, de aparelhos que gerem campos eletromagnéticos, de aparelhos de comunicação de voz e de dados de qualquer tipo, de câmeras fotográficas e de vídeo, de alimentos, de bebidas e de materiais para fumantes.').
et_source_item('et_ocs_103_2026',61,'5.9').
et_source_location('et_ocs_103_2026',61,pages([32])).
et_specification('et_ocs_103_2026',61,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','5.9. Durante a vistoria, nas instalações do BNDES, não será permitido o porte de imãs, de aparelhos que gerem campos eletromagnéticos, de aparelhos de comunicação de voz e de dados de qualquer tipo, de câmeras fotográficas e de vídeo, de alimentos, de bebidas e de materiais para fumantes.').
et_provenance('c103_2026_et_00061','et_ocs_103_2026',paragraphs([61])).
et_provenance_page('c103_2026_et_00061','et_ocs_103_2026',pages([32])).
et_clause_scope('c103_2026_et_00061','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00062','ET 5.10','5.10. O porte e a utilização de qualquer equipamento eventualmente necessário para as análises dos quesitos técnicos durante a vistoria devem ser previamente autorizados pelo BNDES ou por profissional por ele designado.').
clause_of('c103_2026_et_00062','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',62,'5.10. O porte e a utilização de qualquer equipamento eventualmente necessário para as análises dos quesitos técnicos durante a vistoria devem ser previamente autorizados pelo BNDES ou por profissional por ele designado.').
et_source_item('et_ocs_103_2026',62,'5.10').
et_source_location('et_ocs_103_2026',62,pages([32])).
et_specification('et_ocs_103_2026',62,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','5.10. O porte e a utilização de qualquer equipamento eventualmente necessário para as análises dos quesitos técnicos durante a vistoria devem ser previamente autorizados pelo BNDES ou por profissional por ele designado.').
et_provenance('c103_2026_et_00062','et_ocs_103_2026',paragraphs([62])).
et_provenance_page('c103_2026_et_00062','et_ocs_103_2026',pages([32])).
et_clause_scope('c103_2026_et_00062','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00063','ET 6','6. FORNECIMENTO DOS COMPONENTES DE HARDWARE E SOFTWARE').
clause_of('c103_2026_et_00063','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',63,'6. FORNECIMENTO DOS COMPONENTES DE HARDWARE E SOFTWARE').
et_source_item('et_ocs_103_2026',63,'6').
et_source_location('et_ocs_103_2026',63,pages([33])).
et_specification('et_ocs_103_2026',63,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','6. FORNECIMENTO DOS COMPONENTES DE HARDWARE E SOFTWARE').
et_provenance('c103_2026_et_00063','et_ocs_103_2026',paragraphs([63])).
et_provenance_page('c103_2026_et_00063','et_ocs_103_2026',pages([33])).
et_clause_scope('c103_2026_et_00063','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00064','ET 6.1','6.1. O modelo do VTS, TS7780 (3948-VEF), é o único subsequente ao que está instalado no DC alternativo, constituindo a única opção de aquisição para substituição do equipamento atual.').
clause_of('c103_2026_et_00064','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',64,'6.1. O modelo do VTS, TS7780 (3948-VEF), é o único subsequente ao que está instalado no DC alternativo, constituindo a única opção de aquisição para substituição do equipamento atual.').
et_source_item('et_ocs_103_2026',64,'6.1').
et_source_location('et_ocs_103_2026',64,pages([33])).
et_specification('et_ocs_103_2026',64,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','6.1. O modelo do VTS, TS7780 (3948-VEF), é o único subsequente ao que está instalado no DC alternativo, constituindo a única opção de aquisição para substituição do equipamento atual.').
et_provenance('c103_2026_et_00064','et_ocs_103_2026',paragraphs([64])).
et_provenance_page('c103_2026_et_00064','et_ocs_103_2026',pages([33])).
et_clause_scope('c103_2026_et_00064','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00065','ET 6.2','6.2. O equipamento deverá suportar as configurações para exportação dos dados das fitas virtuais para fitas físicas (utilizando fitoteca) e também para armazenamento de objetos em nuvem.').
clause_of('c103_2026_et_00065','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',65,'6.2. O equipamento deverá suportar as configurações para exportação dos dados das fitas virtuais para fitas físicas (utilizando fitoteca) e também para armazenamento de objetos em nuvem.').
et_source_item('et_ocs_103_2026',65,'6.2').
et_source_location('et_ocs_103_2026',65,pages([33])).
et_specification('et_ocs_103_2026',65,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','6.2. O equipamento deverá suportar as configurações para exportação dos dados das fitas virtuais para fitas físicas (utilizando fitoteca) e também para armazenamento de objetos em nuvem.').
et_provenance('c103_2026_et_00065','et_ocs_103_2026',paragraphs([65])).
et_provenance_page('c103_2026_et_00065','et_ocs_103_2026',pages([33])).
et_clause_scope('c103_2026_et_00065','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00066','ET 6.2.1','6.2.1. A solução de armazenamento virtual em fita a ser fornecida deverá operar no modo com armazenamento em nuvem (TS7780C), permitindo a extensão nativa do armazenamento em disco (fitas virtuais) para serviços de armazenamento de objeto em nuvem compatíveis com o equipamento, sem necessidade de gateways, softwares intermediários ou conversores de protocolo.').
clause_of('c103_2026_et_00066','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',66,'6.2.1. A solução de armazenamento virtual em fita a ser fornecida deverá operar no modo com armazenamento em nuvem (TS7780C), permitindo a extensão nativa do armazenamento em disco (fitas virtuais) para serviços de armazenamento de objeto em nuvem compatíveis com o equipamento, sem necessidade de gateways, softwares intermediários ou conversores de protocolo.').
et_source_item('et_ocs_103_2026',66,'6.2.1').
et_source_location('et_ocs_103_2026',66,pages([33])).
et_specification('et_ocs_103_2026',66,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','6.2.1. A solução de armazenamento virtual em fita a ser fornecida deverá operar no modo com armazenamento em nuvem (TS7780C), permitindo a extensão nativa do armazenamento em disco (fitas virtuais) para serviços de armazenamento de objeto em nuvem compatíveis com o equipamento, sem necessidade de gateways, softwares intermediários ou conversores de protocolo.').
et_provenance('c103_2026_et_00066','et_ocs_103_2026',paragraphs([66])).
et_provenance_page('c103_2026_et_00066','et_ocs_103_2026',pages([33])).
et_clause_scope('c103_2026_et_00066','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00067','ET 6.3','6.3. VTS TS7780 a ser fornecido em sua configuração com suporte a nuvem compatível com o protocolo S3 deverá possuir recursos integrados que possibilitem a migração automática, segura e gerenciável de dados do ambiente local (em disco) para o ambiente de nuvem pública e privada, conforme políticas de retenção, uso e acesso definidas pelo BNDES.').
clause_of('c103_2026_et_00067','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',67,'6.3. VTS TS7780 a ser fornecido em sua configuração com suporte a nuvem compatível com o protocolo S3 deverá possuir recursos integrados que possibilitem a migração automática, segura e gerenciável de dados do ambiente local (em disco) para o ambiente de nuvem pública e privada, conforme políticas de retenção, uso e acesso definidas pelo BNDES.').
et_source_item('et_ocs_103_2026',67,'6.3').
et_source_location('et_ocs_103_2026',67,pages([33])).
et_specification('et_ocs_103_2026',67,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','6.3. VTS TS7780 a ser fornecido em sua configuração com suporte a nuvem compatível com o protocolo S3 deverá possuir recursos integrados que possibilitem a migração automática, segura e gerenciável de dados do ambiente local (em disco) para o ambiente de nuvem pública e privada, conforme políticas de retenção, uso e acesso definidas pelo BNDES.').
et_provenance('c103_2026_et_00067','et_ocs_103_2026',paragraphs([67])).
et_provenance_page('c103_2026_et_00067','et_ocs_103_2026',pages([33])).
et_clause_scope('c103_2026_et_00067','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00068','ET 6.4','6.4. A CONTRATADA deverá fornecer todos os componentes de hardware originais necessários à implantação e ao funcionamento da solução, tais como rack, bastidores, cabos e interfaces de conexão para ligação com ambos os mainframes, do DC principal e do DC alternativo, conexão com a fitoteca e conectividade redundante com a nuvem.').
clause_of('c103_2026_et_00068','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',68,'6.4. A CONTRATADA deverá fornecer todos os componentes de hardware originais necessários à implantação e ao funcionamento da solução, tais como rack, bastidores, cabos e interfaces de conexão para ligação com ambos os mainframes, do DC principal e do DC alternativo, conexão com a fitoteca e conectividade redundante com a nuvem.').
et_source_item('et_ocs_103_2026',68,'6.4').
et_source_location('et_ocs_103_2026',68,pages([33])).
et_specification('et_ocs_103_2026',68,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','6.4. A CONTRATADA deverá fornecer todos os componentes de hardware originais necessários à implantação e ao funcionamento da solução, tais como rack, bastidores, cabos e interfaces de conexão para ligação com ambos os mainframes, do DC principal e do DC alternativo, conexão com a fitoteca e conectividade redundante com a nuvem.').
et_provenance('c103_2026_et_00068','et_ocs_103_2026',paragraphs([68])).
et_provenance_page('c103_2026_et_00068','et_ocs_103_2026',pages([33])).
et_clause_scope('c103_2026_et_00068','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00069','ET 6.5','6.5. O VTS deve ser novo e sem uso, sem reforma ou recondicionado.').
clause_of('c103_2026_et_00069','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',69,'6.5. O VTS deve ser novo e sem uso, sem reforma ou recondicionado.').
et_source_item('et_ocs_103_2026',69,'6.5').
et_source_location('et_ocs_103_2026',69,pages([33])).
et_specification('et_ocs_103_2026',69,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','6.5. O VTS deve ser novo e sem uso, sem reforma ou recondicionado.').
et_provenance('c103_2026_et_00069','et_ocs_103_2026',paragraphs([69])).
et_provenance_page('c103_2026_et_00069','et_ocs_103_2026',pages([33])).
et_clause_scope('c103_2026_et_00069','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00070','ET 6.6','6.6. O VTS não deverá estar descontinuado pelo fabricante, tampouco deve ter previsão de ser descontinuado, durante a vigência prevista para o Contrato.').
clause_of('c103_2026_et_00070','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',70,'6.6. O VTS não deverá estar descontinuado pelo fabricante, tampouco deve ter previsão de ser descontinuado, durante a vigência prevista para o Contrato.').
et_source_item('et_ocs_103_2026',70,'6.6').
et_source_location('et_ocs_103_2026',70,pages([33])).
et_specification('et_ocs_103_2026',70,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','6.6. O VTS não deverá estar descontinuado pelo fabricante, tampouco deve ter previsão de ser descontinuado, durante a vigência prevista para o Contrato.').
et_provenance('c103_2026_et_00070','et_ocs_103_2026',paragraphs([70])).
et_provenance_page('c103_2026_et_00070','et_ocs_103_2026',pages([33])).
et_clause_scope('c103_2026_et_00070','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00071','ET 6.7','6.7. Caso a operação ou a administração do VTS dependa de software a ser instalado nos mainframes do DC principal e/ou do DC alternativo, a CONTRATADA deverá fornecer todas as licenças de software necessárias e ficará responsável por prover quaisquer licenças adicionais, caso necessário, se houver expansão da capacidade ou mudança de hardware do mainframe.').
clause_of('c103_2026_et_00071','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',71,'6.7. Caso a operação ou a administração do VTS dependa de software a ser instalado nos mainframes do DC principal e/ou do DC alternativo, a CONTRATADA deverá fornecer todas as licenças de software necessárias e ficará responsável por prover quaisquer licenças adicionais, caso necessário, se houver expansão da capacidade ou mudança de hardware do mainframe.').
et_source_item('et_ocs_103_2026',71,'6.7').
et_source_location('et_ocs_103_2026',71,pages([33])).
et_specification('et_ocs_103_2026',71,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','6.7. Caso a operação ou a administração do VTS dependa de software a ser instalado nos mainframes do DC principal e/ou do DC alternativo, a CONTRATADA deverá fornecer todas as licenças de software necessárias e ficará responsável por prover quaisquer licenças adicionais, caso necessário, se houver expansão da capacidade ou mudança de hardware do mainframe.').
et_provenance('c103_2026_et_00071','et_ocs_103_2026',paragraphs([71])).
et_provenance_page('c103_2026_et_00071','et_ocs_103_2026',pages([33])).
et_clause_scope('c103_2026_et_00071','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00072','ET 6.8','6.8. O VTS deverá observar os requisitos listados a seguir:').
clause_of('c103_2026_et_00072','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',72,'6.8. O VTS deverá observar os requisitos listados a seguir:').
et_source_item('et_ocs_103_2026',72,'6.8').
et_source_location('et_ocs_103_2026',72,pages([33])).
et_specification('et_ocs_103_2026',72,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','6.8. O VTS deverá observar os requisitos listados a seguir:').
et_provenance('c103_2026_et_00072','et_ocs_103_2026',paragraphs([72])).
et_provenance_page('c103_2026_et_00072','et_ocs_103_2026',pages([33])).
et_clause_scope('c103_2026_et_00072','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00073','ET 6.8.1','6.8.1. Ser compatível com os mainframes do DC principal e do DC alternativo, e assegurar a compatibilidade no caso de evoluções no hardware ou no software dos mainframes;').
clause_of('c103_2026_et_00073','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',73,'6.8.1. Ser compatível com os mainframes do DC principal e do DC alternativo, e assegurar a compatibilidade no caso de evoluções no hardware ou no software dos mainframes;').
et_source_item('et_ocs_103_2026',73,'6.8.1').
et_source_location('et_ocs_103_2026',73,pages([33])).
et_specification('et_ocs_103_2026',73,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','6.8.1. Ser compatível com os mainframes do DC principal e do DC alternativo, e assegurar a compatibilidade no caso de evoluções no hardware ou no software dos mainframes;').
et_provenance('c103_2026_et_00073','et_ocs_103_2026',paragraphs([73])).
et_provenance_page('c103_2026_et_00073','et_ocs_103_2026',pages([33])).
et_clause_scope('c103_2026_et_00073','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00074','ET 6.8.2','6.8.2. Ser compatível com o sistema operacional z/OS 2.5 e superiores, com DFSMS (Data Facility Storage Management Subsystem) e com futuras versões de software que forem adquiridas pelo BNDES e que executem sobre o z/OS;').
clause_of('c103_2026_et_00074','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',74,'6.8.2. Ser compatível com o sistema operacional z/OS 2.5 e superiores, com DFSMS (Data Facility Storage Management Subsystem) e com futuras versões de software que forem adquiridas pelo BNDES e que executem sobre o z/OS;').
et_source_item('et_ocs_103_2026',74,'6.8.2').
et_source_location('et_ocs_103_2026',74,pages([34])).
et_specification('et_ocs_103_2026',74,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','6.8.2. Ser compatível com o sistema operacional z/OS 2.5 e superiores, com DFSMS (Data Facility Storage Management Subsystem) e com futuras versões de software que forem adquiridas pelo BNDES e que executem sobre o z/OS;').
et_provenance('c103_2026_et_00074','et_ocs_103_2026',paragraphs([74])).
et_provenance_page('c103_2026_et_00074','et_ocs_103_2026',pages([34])).
et_clause_scope('c103_2026_et_00074','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00075','ET 6.8.3','6.8.3. Ser capaz de operar em conjunto com o outro VTS do DC principal para replicação das fitas virtuais (modo de operação grid);').
clause_of('c103_2026_et_00075','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',75,'6.8.3. Ser capaz de operar em conjunto com o outro VTS do DC principal para replicação das fitas virtuais (modo de operação grid);').
et_source_item('et_ocs_103_2026',75,'6.8.3').
et_source_location('et_ocs_103_2026',75,pages([34])).
et_specification('et_ocs_103_2026',75,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','6.8.3. Ser capaz de operar em conjunto com o outro VTS do DC principal para replicação das fitas virtuais (modo de operação grid);').
et_provenance('c103_2026_et_00075','et_ocs_103_2026',paragraphs([75])).
et_provenance_page('c103_2026_et_00075','et_ocs_103_2026',pages([34])).
et_clause_scope('c103_2026_et_00075','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00076','ET 6.8.4','6.8.4. Ter capacidade líquida de armazenamento (em disco) de, no mínimo, 80 (oitenta) TB de dados em formato nativo (sem compressão);').
clause_of('c103_2026_et_00076','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',76,'6.8.4. Ter capacidade líquida de armazenamento (em disco) de, no mínimo, 80 (oitenta) TB de dados em formato nativo (sem compressão);').
et_source_item('et_ocs_103_2026',76,'6.8.4').
et_source_location('et_ocs_103_2026',76,pages([34])).
et_specification('et_ocs_103_2026',76,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','6.8.4. Ter capacidade líquida de armazenamento (em disco) de, no mínimo, 80 (oitenta) TB de dados em formato nativo (sem compressão);').
et_provenance('c103_2026_et_00076','et_ocs_103_2026',paragraphs([76])).
et_provenance_page('c103_2026_et_00076','et_ocs_103_2026',pages([34])).
et_clause_scope('c103_2026_et_00076','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00077','ET 6.8.5','6.8.5. Possuir pelo menos 4 (quatro) interfaces FICON de, no mínimo, 32 Gbps tipo short wave (SX) para conexão ao mainframe;').
clause_of('c103_2026_et_00077','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',77,'6.8.5. Possuir pelo menos 4 (quatro) interfaces FICON de, no mínimo, 32 Gbps tipo short wave (SX) para conexão ao mainframe;').
et_source_item('et_ocs_103_2026',77,'6.8.5').
et_source_location('et_ocs_103_2026',77,pages([34])).
et_specification('et_ocs_103_2026',77,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','6.8.5. Possuir pelo menos 4 (quatro) interfaces FICON de, no mínimo, 32 Gbps tipo short wave (SX) para conexão ao mainframe;').
et_provenance('c103_2026_et_00077','et_ocs_103_2026',paragraphs([77])).
et_provenance_page('c103_2026_et_00077','et_ocs_103_2026',pages([34])).
et_clause_scope('c103_2026_et_00077','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00078','ET 6.8.6','6.8.6. Possuir pelo menos 4 (quatro) interfaces de rede padrão Gigabit Ethernet (802.3ab - 1000BASE-T) para replicação de dados;').
clause_of('c103_2026_et_00078','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',78,'6.8.6. Possuir pelo menos 4 (quatro) interfaces de rede padrão Gigabit Ethernet (802.3ab - 1000BASE-T) para replicação de dados;').
et_source_item('et_ocs_103_2026',78,'6.8.6').
et_source_location('et_ocs_103_2026',78,pages([34])).
et_specification('et_ocs_103_2026',78,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','6.8.6. Possuir pelo menos 4 (quatro) interfaces de rede padrão Gigabit Ethernet (802.3ab - 1000BASE-T) para replicação de dados;').
et_provenance('c103_2026_et_00078','et_ocs_103_2026',paragraphs([78])).
et_provenance_page('c103_2026_et_00078','et_ocs_103_2026',pages([34])).
et_clause_scope('c103_2026_et_00078','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00079','ET 6.8.7','6.8.7. Possuir conectividade com armazenamento de objetos em nuvem, pública e privada, redundantes, e com velocidade mínima de 10 GB/s;').
clause_of('c103_2026_et_00079','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',79,'6.8.7. Possuir conectividade com armazenamento de objetos em nuvem, pública e privada, redundantes, e com velocidade mínima de 10 GB/s;').
et_source_item('et_ocs_103_2026',79,'6.8.7').
et_source_location('et_ocs_103_2026',79,pages([34])).
et_specification('et_ocs_103_2026',79,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','6.8.7. Possuir conectividade com armazenamento de objetos em nuvem, pública e privada, redundantes, e com velocidade mínima de 10 GB/s;').
et_provenance('c103_2026_et_00079','et_ocs_103_2026',paragraphs([79])).
et_provenance_page('c103_2026_et_00079','et_ocs_103_2026',pages([34])).
et_clause_scope('c103_2026_et_00079','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00080','ET 6.8.8','6.8.8. Possuir capacidade de vazão (throughput) de no mínimo 600 MB/s.').
clause_of('c103_2026_et_00080','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',80,'6.8.8. Possuir capacidade de vazão (throughput) de no mínimo 600 MB/s.').
et_source_item('et_ocs_103_2026',80,'6.8.8').
et_source_location('et_ocs_103_2026',80,pages([34])).
et_specification('et_ocs_103_2026',80,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','6.8.8. Possuir capacidade de vazão (throughput) de no mínimo 600 MB/s.').
et_provenance('c103_2026_et_00080','et_ocs_103_2026',paragraphs([80])).
et_provenance_page('c103_2026_et_00080','et_ocs_103_2026',pages([34])).
et_clause_scope('c103_2026_et_00080','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00081','ET 6.8.9','6.8.9. Possuir capacidade de virtualização de, no mínimo, 256 (duzentos e cinquenta e seis) dispositivos de leitura/gravação (drives) de fita;').
clause_of('c103_2026_et_00081','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',81,'6.8.9. Possuir capacidade de virtualização de, no mínimo, 256 (duzentos e cinquenta e seis) dispositivos de leitura/gravação (drives) de fita;').
et_source_item('et_ocs_103_2026',81,'6.8.9').
et_source_location('et_ocs_103_2026',81,pages([34])).
et_specification('et_ocs_103_2026',81,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','6.8.9. Possuir capacidade de virtualização de, no mínimo, 256 (duzentos e cinquenta e seis) dispositivos de leitura/gravação (drives) de fita;').
et_provenance('c103_2026_et_00081','et_ocs_103_2026',paragraphs([81])).
et_provenance_page('c103_2026_et_00081','et_ocs_103_2026',pages([34])).
et_clause_scope('c103_2026_et_00081','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00082','ET 6.8.10','6.8.10. Implementar a virtualização inteiramente por hardware, sem onerar a capacidade de processamento do mainframe;').
clause_of('c103_2026_et_00082','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',82,'6.8.10. Implementar a virtualização inteiramente por hardware, sem onerar a capacidade de processamento do mainframe;').
et_source_item('et_ocs_103_2026',82,'6.8.10').
et_source_location('et_ocs_103_2026',82,pages([34])).
et_specification('et_ocs_103_2026',82,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','6.8.10. Implementar a virtualização inteiramente por hardware, sem onerar a capacidade de processamento do mainframe;').
et_provenance('c103_2026_et_00082','et_ocs_103_2026',paragraphs([82])).
et_provenance_page('c103_2026_et_00082','et_ocs_103_2026',pages([34])).
et_clause_scope('c103_2026_et_00082','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00083','ET 6.8.11','6.8.11. Implementar a migração automática para a nuvem, sem onerar a capacidade de processamento do mainframe;').
clause_of('c103_2026_et_00083','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',83,'6.8.11. Implementar a migração automática para a nuvem, sem onerar a capacidade de processamento do mainframe;').
et_source_item('et_ocs_103_2026',83,'6.8.11').
et_source_location('et_ocs_103_2026',83,pages([34])).
et_specification('et_ocs_103_2026',83,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','6.8.11. Implementar a migração automática para a nuvem, sem onerar a capacidade de processamento do mainframe;').
et_provenance('c103_2026_et_00083','et_ocs_103_2026',paragraphs([83])).
et_provenance_page('c103_2026_et_00083','et_ocs_103_2026',pages([34])).
et_clause_scope('c103_2026_et_00083','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00084','ET 6.8.12','6.8.12. Permitir a realização de cópias automáticas de cartuchos virtuais (cópias de segurança) entre o VTS do DC principal e o VTS do DC alternativo por meio de replicação de dados;').
clause_of('c103_2026_et_00084','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',84,'6.8.12. Permitir a realização de cópias automáticas de cartuchos virtuais (cópias de segurança) entre o VTS do DC principal e o VTS do DC alternativo por meio de replicação de dados;').
et_source_item('et_ocs_103_2026',84,'6.8.12').
et_source_location('et_ocs_103_2026',84,pages([34])).
et_specification('et_ocs_103_2026',84,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','6.8.12. Permitir a realização de cópias automáticas de cartuchos virtuais (cópias de segurança) entre o VTS do DC principal e o VTS do DC alternativo por meio de replicação de dados;').
et_provenance('c103_2026_et_00084','et_ocs_103_2026',paragraphs([84])).
et_provenance_page('c103_2026_et_00084','et_ocs_103_2026',pages([34])).
et_clause_scope('c103_2026_et_00084','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00085','ET 6.8.13','6.8.13. Admitir alimentação elétrica a partir de, no mínimo, 2 (duas) fontes externas independentes, com voltagens de 200-220 (duzentos a duzentos e vinte) volts, 60 Hz, de tal forma que, em caso de falha de uma das fontes ou em caso de interrupção de alimentação elétrica para uma as fontes, o subsistema continue a funcionar;').
clause_of('c103_2026_et_00085','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',85,'6.8.13. Admitir alimentação elétrica a partir de, no mínimo, 2 (duas) fontes externas independentes, com voltagens de 200-220 (duzentos a duzentos e vinte) volts, 60 Hz, de tal forma que, em caso de falha de uma das fontes ou em caso de interrupção de alimentação elétrica para uma as fontes, o subsistema continue a funcionar;').
et_source_item('et_ocs_103_2026',85,'6.8.13').
et_source_location('et_ocs_103_2026',85,pages([34])).
et_specification('et_ocs_103_2026',85,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','6.8.13. Admitir alimentação elétrica a partir de, no mínimo, 2 (duas) fontes externas independentes, com voltagens de 200-220 (duzentos a duzentos e vinte) volts, 60 Hz, de tal forma que, em caso de falha de uma das fontes ou em caso de interrupção de alimentação elétrica para uma as fontes, o subsistema continue a funcionar;').
et_provenance('c103_2026_et_00085','et_ocs_103_2026',paragraphs([85])).
et_provenance_page('c103_2026_et_00085','et_ocs_103_2026',pages([34])).
et_clause_scope('c103_2026_et_00085','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00086','ET 6.8.14','6.8.14. Ser fornecido com conector “macho” do tipo prolongador industrial com as seguintes características: 2P ou 3P, 6h, 250 VAC, IP 67.').
clause_of('c103_2026_et_00086','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',86,'6.8.14. Ser fornecido com conector “macho” do tipo prolongador industrial com as seguintes características: 2P ou 3P, 6h, 250 VAC, IP 67.').
et_source_item('et_ocs_103_2026',86,'6.8.14').
et_source_location('et_ocs_103_2026',86,pages([34])).
et_specification('et_ocs_103_2026',86,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','6.8.14. Ser fornecido com conector “macho” do tipo prolongador industrial com as seguintes características: 2P ou 3P, 6h, 250 VAC, IP 67.').
et_provenance('c103_2026_et_00086','et_ocs_103_2026',paragraphs([86])).
et_provenance_page('c103_2026_et_00086','et_ocs_103_2026',pages([34])).
et_clause_scope('c103_2026_et_00086','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00087','ET 6.8.15','6.8.15. Possuir funcionalidade de hot swap ou hot plug para os componentes de hardware;').
clause_of('c103_2026_et_00087','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',87,'6.8.15. Possuir funcionalidade de hot swap ou hot plug para os componentes de hardware;').
et_source_item('et_ocs_103_2026',87,'6.8.15').
et_source_location('et_ocs_103_2026',87,pages([34])).
et_specification('et_ocs_103_2026',87,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','6.8.15. Possuir funcionalidade de hot swap ou hot plug para os componentes de hardware;').
et_provenance('c103_2026_et_00087','et_ocs_103_2026',paragraphs([87])).
et_provenance_page('c103_2026_et_00087','et_ocs_103_2026',pages([34])).
et_clause_scope('c103_2026_et_00087','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00088','ET 6.8.16','6.8.16. Possuir software de gerenciamento do hardware com capacidade de detecção de falhas e geração de alertas;').
clause_of('c103_2026_et_00088','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',88,'6.8.16. Possuir software de gerenciamento do hardware com capacidade de detecção de falhas e geração de alertas;').
et_source_item('et_ocs_103_2026',88,'6.8.16').
et_source_location('et_ocs_103_2026',88,pages([34])).
et_specification('et_ocs_103_2026',88,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','6.8.16. Possuir software de gerenciamento do hardware com capacidade de detecção de falhas e geração de alertas;').
et_provenance('c103_2026_et_00088','et_ocs_103_2026',paragraphs([88])).
et_provenance_page('c103_2026_et_00088','et_ocs_103_2026',pages([34])).
et_clause_scope('c103_2026_et_00088','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00089','ET 6.8.17','6.8.17. Possuir facilidade de monitoração e gerenciamento remoto por meio de terminal 3270, SSH ou interface web (HTTP/HTTPS);').
clause_of('c103_2026_et_00089','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',89,'6.8.17. Possuir facilidade de monitoração e gerenciamento remoto por meio de terminal 3270, SSH ou interface web (HTTP/HTTPS);').
et_source_item('et_ocs_103_2026',89,'6.8.17').
et_source_location('et_ocs_103_2026',89,pages([34])).
et_specification('et_ocs_103_2026',89,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','6.8.17. Possuir facilidade de monitoração e gerenciamento remoto por meio de terminal 3270, SSH ou interface web (HTTP/HTTPS);').
et_provenance('c103_2026_et_00089','et_ocs_103_2026',paragraphs([89])).
et_provenance_page('c103_2026_et_00089','et_ocs_103_2026',pages([34])).
et_clause_scope('c103_2026_et_00089','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00090','ET 6.8.18','6.8.18. Possuir monitoramento proativo que permita a detecção, o isolamento de falhas, o registro em log e a realização de chamadas de suporte remoto ("call-home") ao fabricante, automaticamente pelo equipamento, para manutenções preventivas ou corretivas;').
clause_of('c103_2026_et_00090','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',90,'6.8.18. Possuir monitoramento proativo que permita a detecção, o isolamento de falhas, o registro em log e a realização de chamadas de suporte remoto ("call-home") ao fabricante, automaticamente pelo equipamento, para manutenções preventivas ou corretivas;').
et_source_item('et_ocs_103_2026',90,'6.8.18').
et_source_location('et_ocs_103_2026',90,pages([35])).
et_specification('et_ocs_103_2026',90,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','6.8.18. Possuir monitoramento proativo que permita a detecção, o isolamento de falhas, o registro em log e a realização de chamadas de suporte remoto ("call-home") ao fabricante, automaticamente pelo equipamento, para manutenções preventivas ou corretivas;').
et_provenance('c103_2026_et_00090','et_ocs_103_2026',paragraphs([90])).
et_provenance_page('c103_2026_et_00090','et_ocs_103_2026',pages([35])).
et_clause_scope('c103_2026_et_00090','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00091','ET 6.8.19','6.8.19. Permitir a atualização de softwares e microcódigo sem a interrupção do funcionamento do subsistema e do acesso aos dados pelo mainframe;').
clause_of('c103_2026_et_00091','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',91,'6.8.19. Permitir a atualização de softwares e microcódigo sem a interrupção do funcionamento do subsistema e do acesso aos dados pelo mainframe;').
et_source_item('et_ocs_103_2026',91,'6.8.19').
et_source_location('et_ocs_103_2026',91,pages([35])).
et_specification('et_ocs_103_2026',91,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','6.8.19. Permitir a atualização de softwares e microcódigo sem a interrupção do funcionamento do subsistema e do acesso aos dados pelo mainframe;').
et_provenance('c103_2026_et_00091','et_ocs_103_2026',paragraphs([91])).
et_provenance_page('c103_2026_et_00091','et_ocs_103_2026',pages([35])).
et_clause_scope('c103_2026_et_00091','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00092','ET 6.8.20','6.8.20. Observar a restrição do peso do piso elevado do DC alternativo que suporta, no máximo, 1000 kg/m2 (mil quilogramas por metro quadrado).').
clause_of('c103_2026_et_00092','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',92,'6.8.20. Observar a restrição do peso do piso elevado do DC alternativo que suporta, no máximo, 1000 kg/m2 (mil quilogramas por metro quadrado).').
et_source_item('et_ocs_103_2026',92,'6.8.20').
et_source_location('et_ocs_103_2026',92,pages([35])).
et_specification('et_ocs_103_2026',92,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','6.8.20. Observar a restrição do peso do piso elevado do DC alternativo que suporta, no máximo, 1000 kg/m2 (mil quilogramas por metro quadrado).').
et_provenance('c103_2026_et_00092','et_ocs_103_2026',paragraphs([92])).
et_provenance_page('c103_2026_et_00092','et_ocs_103_2026',pages([35])).
et_clause_scope('c103_2026_et_00092','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00093','ET 6.8.21','6.8.21. Possuir a funcionalidade de criptografia dos dados em repouso e em trânsito;').
clause_of('c103_2026_et_00093','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',93,'6.8.21. Possuir a funcionalidade de criptografia dos dados em repouso e em trânsito;').
et_source_item('et_ocs_103_2026',93,'6.8.21').
et_source_location('et_ocs_103_2026',93,pages([35])).
et_specification('et_ocs_103_2026',93,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','6.8.21. Possuir a funcionalidade de criptografia dos dados em repouso e em trânsito;').
et_provenance('c103_2026_et_00093','et_ocs_103_2026',paragraphs([93])).
et_provenance_page('c103_2026_et_00093','et_ocs_103_2026',pages([35])).
et_clause_scope('c103_2026_et_00093','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00094','ET 6.8.22','6.8.22. Possuir a funcionalidade WORM (Write Once, Read Many), essencial para garantir a proteção contra exclusão ou alteração indevida de dados.').
clause_of('c103_2026_et_00094','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',94,'6.8.22. Possuir a funcionalidade WORM (Write Once, Read Many), essencial para garantir a proteção contra exclusão ou alteração indevida de dados.').
et_source_item('et_ocs_103_2026',94,'6.8.22').
et_source_location('et_ocs_103_2026',94,pages([35])).
et_specification('et_ocs_103_2026',94,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','6.8.22. Possuir a funcionalidade WORM (Write Once, Read Many), essencial para garantir a proteção contra exclusão ou alteração indevida de dados.').
et_provenance('c103_2026_et_00094','et_ocs_103_2026',paragraphs([94])).
et_provenance_page('c103_2026_et_00094','et_ocs_103_2026',pages([35])).
et_clause_scope('c103_2026_et_00094','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00095','ET 7','7. ATUALIZAÇÃO DO VTS DO DC PRINCIPAL').
clause_of('c103_2026_et_00095','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',95,'7. ATUALIZAÇÃO DO VTS DO DC PRINCIPAL').
et_source_item('et_ocs_103_2026',95,'7').
et_source_location('et_ocs_103_2026',95,pages([35])).
et_specification('et_ocs_103_2026',95,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','7. ATUALIZAÇÃO DO VTS DO DC PRINCIPAL').
et_provenance('c103_2026_et_00095','et_ocs_103_2026',paragraphs([95])).
et_provenance_page('c103_2026_et_00095','et_ocs_103_2026',pages([35])).
et_clause_scope('c103_2026_et_00095','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00096','ET 7.1','7.1. Em até 15 (quinze) dias corridos após a entrega dos componentes de hardware e software, a CONTRATADA deverá realizar a atualização do VTS do DC principal.').
clause_of('c103_2026_et_00096','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',96,'7.1. Em até 15 (quinze) dias corridos após a entrega dos componentes de hardware e software, a CONTRATADA deverá realizar a atualização do VTS do DC principal.').
et_source_item('et_ocs_103_2026',96,'7.1').
et_source_location('et_ocs_103_2026',96,pages([35])).
et_specification('et_ocs_103_2026',96,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','7.1. Em até 15 (quinze) dias corridos após a entrega dos componentes de hardware e software, a CONTRATADA deverá realizar a atualização do VTS do DC principal.').
et_provenance('c103_2026_et_00096','et_ocs_103_2026',paragraphs([96])).
et_provenance_page('c103_2026_et_00096','et_ocs_103_2026',pages([35])).
et_clause_scope('c103_2026_et_00096','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00097','ET 7.2','7.2. O VTS instalado no DC principal, modelo TS7770, deverá ser atualizado de modo a manter a compatibilidade com o VTS do DC alternativo. Faz parte dessa atualização:').
clause_of('c103_2026_et_00097','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',97,'7.2. O VTS instalado no DC principal, modelo TS7770, deverá ser atualizado de modo a manter a compatibilidade com o VTS do DC alternativo. Faz parte dessa atualização:').
et_source_item('et_ocs_103_2026',97,'7.2').
et_source_location('et_ocs_103_2026',97,pages([35])).
et_specification('et_ocs_103_2026',97,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','7.2. O VTS instalado no DC principal, modelo TS7770, deverá ser atualizado de modo a manter a compatibilidade com o VTS do DC alternativo. Faz parte dessa atualização:').
et_provenance('c103_2026_et_00097','et_ocs_103_2026',paragraphs([97])).
et_provenance_page('c103_2026_et_00097','et_ocs_103_2026',pages([35])).
et_clause_scope('c103_2026_et_00097','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00098','ET 7.2.1','7.2.1. Fornecer os elementos de hardware e efetuar a sua instalação e demais operações necessárias para viabilizar o aumento de capacidade de memória do VTS do DC principal de 128GB para 256GB de modo a permitir a compatibilidade das versões do firmware entre os VTS do DC principal e DC alternativo;').
clause_of('c103_2026_et_00098','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',98,'7.2.1. Fornecer os elementos de hardware e efetuar a sua instalação e demais operações necessárias para viabilizar o aumento de capacidade de memória do VTS do DC principal de 128GB para 256GB de modo a permitir a compatibilidade das versões do firmware entre os VTS do DC principal e DC alternativo;').
et_source_item('et_ocs_103_2026',98,'7.2.1').
et_source_location('et_ocs_103_2026',98,pages([35])).
et_specification('et_ocs_103_2026',98,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','7.2.1. Fornecer os elementos de hardware e efetuar a sua instalação e demais operações necessárias para viabilizar o aumento de capacidade de memória do VTS do DC principal de 128GB para 256GB de modo a permitir a compatibilidade das versões do firmware entre os VTS do DC principal e DC alternativo;').
et_provenance('c103_2026_et_00098','et_ocs_103_2026',paragraphs([98])).
et_provenance_page('c103_2026_et_00098','et_ocs_103_2026',pages([35])).
et_clause_scope('c103_2026_et_00098','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00099','ET 7.2.2','7.2.2. Executar todos os serviços envolvidos para a compatibilização das versões do firmware dos VTS.').
clause_of('c103_2026_et_00099','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',99,'7.2.2. Executar todos os serviços envolvidos para a compatibilização das versões do firmware dos VTS.').
et_source_item('et_ocs_103_2026',99,'7.2.2').
et_source_location('et_ocs_103_2026',99,pages([35])).
et_specification('et_ocs_103_2026',99,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','7.2.2. Executar todos os serviços envolvidos para a compatibilização das versões do firmware dos VTS.').
et_provenance('c103_2026_et_00099','et_ocs_103_2026',paragraphs([99])).
et_provenance_page('c103_2026_et_00099','et_ocs_103_2026',pages([35])).
et_clause_scope('c103_2026_et_00099','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00100','ET 7.3','7.3. A CONTRATADA deverá realizar a atualização do VTS com o acompanhamento e sob a supervisão da equipe do BNDES.').
clause_of('c103_2026_et_00100','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',100,'7.3. A CONTRATADA deverá realizar a atualização do VTS com o acompanhamento e sob a supervisão da equipe do BNDES.').
et_source_item('et_ocs_103_2026',100,'7.3').
et_source_location('et_ocs_103_2026',100,pages([35])).
et_specification('et_ocs_103_2026',100,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','7.3. A CONTRATADA deverá realizar a atualização do VTS com o acompanhamento e sob a supervisão da equipe do BNDES.').
et_provenance('c103_2026_et_00100','et_ocs_103_2026',paragraphs([100])).
et_provenance_page('c103_2026_et_00100','et_ocs_103_2026',pages([35])).
et_clause_scope('c103_2026_et_00100','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00101','ET 7.4','7.4. Todos os custos envolvidos na atualização do VTS deverão estar incluídos na planilha de preço.').
clause_of('c103_2026_et_00101','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',101,'7.4. Todos os custos envolvidos na atualização do VTS deverão estar incluídos na planilha de preço.').
et_source_item('et_ocs_103_2026',101,'7.4').
et_source_location('et_ocs_103_2026',101,pages([35])).
et_specification('et_ocs_103_2026',101,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','7.4. Todos os custos envolvidos na atualização do VTS deverão estar incluídos na planilha de preço.').
et_provenance('c103_2026_et_00101','et_ocs_103_2026',paragraphs([101])).
et_provenance_page('c103_2026_et_00101','et_ocs_103_2026',pages([35])).
et_clause_scope('c103_2026_et_00101','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00102','ET 7.5','7.5. Após a atualização do VTS será emitido o Termo de Recebimento Definitivo da Atualização do VTS do DC Principal.').
clause_of('c103_2026_et_00102','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',102,'7.5. Após a atualização do VTS será emitido o Termo de Recebimento Definitivo da Atualização do VTS do DC Principal.').
et_source_item('et_ocs_103_2026',102,'7.5').
et_source_location('et_ocs_103_2026',102,pages([35])).
et_specification('et_ocs_103_2026',102,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','7.5. Após a atualização do VTS será emitido o Termo de Recebimento Definitivo da Atualização do VTS do DC Principal.').
et_provenance('c103_2026_et_00102','et_ocs_103_2026',paragraphs([102])).
et_provenance_page('c103_2026_et_00102','et_ocs_103_2026',pages([35])).
et_clause_scope('c103_2026_et_00102','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00103','ET 8','8. CONDIÇÕES DE FORNECIMENTO E ENTREGA').
clause_of('c103_2026_et_00103','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',103,'8. CONDIÇÕES DE FORNECIMENTO E ENTREGA').
et_source_item('et_ocs_103_2026',103,'8').
et_source_location('et_ocs_103_2026',103,pages([36])).
et_specification('et_ocs_103_2026',103,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','8. CONDIÇÕES DE FORNECIMENTO E ENTREGA').
et_provenance('c103_2026_et_00103','et_ocs_103_2026',paragraphs([103])).
et_provenance_page('c103_2026_et_00103','et_ocs_103_2026',pages([36])).
et_clause_scope('c103_2026_et_00103','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00104','ET 8.1','8.1. O equipamento VTS e o software deverão ser entregues no DC alternativo. A entrega deverá ser realizada em dias úteis, no período entre 10:00 e 18:00, em horário a combinar com o BNDES. Será responsabilidade da Contratada a movimentação do equipamento para o interior do DC alternativo.').
clause_of('c103_2026_et_00104','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',104,'8.1. O equipamento VTS e o software deverão ser entregues no DC alternativo. A entrega deverá ser realizada em dias úteis, no período entre 10:00 e 18:00, em horário a combinar com o BNDES. Será responsabilidade da Contratada a movimentação do equipamento para o interior do DC alternativo.').
et_source_item('et_ocs_103_2026',104,'8.1').
et_source_location('et_ocs_103_2026',104,pages([36])).
et_specification('et_ocs_103_2026',104,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','8.1. O equipamento VTS e o software deverão ser entregues no DC alternativo. A entrega deverá ser realizada em dias úteis, no período entre 10:00 e 18:00, em horário a combinar com o BNDES. Será responsabilidade da Contratada a movimentação do equipamento para o interior do DC alternativo.').
et_provenance('c103_2026_et_00104','et_ocs_103_2026',paragraphs([104])).
et_provenance_page('c103_2026_et_00104','et_ocs_103_2026',pages([36])).
et_clause_scope('c103_2026_et_00104','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00105','ET 8.2','8.2. O equipamento e o software deverão vir acompanhados dos manuais originais de instalação e operação de todos os seus componentes.').
clause_of('c103_2026_et_00105','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',105,'8.2. O equipamento e o software deverão vir acompanhados dos manuais originais de instalação e operação de todos os seus componentes.').
et_source_item('et_ocs_103_2026',105,'8.2').
et_source_location('et_ocs_103_2026',105,pages([36])).
et_specification('et_ocs_103_2026',105,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','8.2. O equipamento e o software deverão vir acompanhados dos manuais originais de instalação e operação de todos os seus componentes.').
et_provenance('c103_2026_et_00105','et_ocs_103_2026',paragraphs([105])).
et_provenance_page('c103_2026_et_00105','et_ocs_103_2026',pages([36])).
et_clause_scope('c103_2026_et_00105','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00106','ET 8.3','8.3. O equipamento deverá vir acompanhado dos cabos, conexões e conectores originais necessários para instalação e operação de todos os seus componentes, considerando uma distância máxima de 30 (trinta) metros entre eles.').
clause_of('c103_2026_et_00106','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',106,'8.3. O equipamento deverá vir acompanhado dos cabos, conexões e conectores originais necessários para instalação e operação de todos os seus componentes, considerando uma distância máxima de 30 (trinta) metros entre eles.').
et_source_item('et_ocs_103_2026',106,'8.3').
et_source_location('et_ocs_103_2026',106,pages([36])).
et_specification('et_ocs_103_2026',106,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','8.3. O equipamento deverá vir acompanhado dos cabos, conexões e conectores originais necessários para instalação e operação de todos os seus componentes, considerando uma distância máxima de 30 (trinta) metros entre eles.').
et_provenance('c103_2026_et_00106','et_ocs_103_2026',paragraphs([106])).
et_provenance_page('c103_2026_et_00106','et_ocs_103_2026',pages([36])).
et_clause_scope('c103_2026_et_00106','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00107','ET 8.4','8.4. As mídias fornecidas deverão ser entregues identificadas (etiquetadas) e pré- formatadas para utilização.').
clause_of('c103_2026_et_00107','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',107,'8.4. As mídias fornecidas deverão ser entregues identificadas (etiquetadas) e pré- formatadas para utilização.').
et_source_item('et_ocs_103_2026',107,'8.4').
et_source_location('et_ocs_103_2026',107,pages([36])).
et_specification('et_ocs_103_2026',107,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','8.4. As mídias fornecidas deverão ser entregues identificadas (etiquetadas) e pré- formatadas para utilização.').
et_provenance('c103_2026_et_00107','et_ocs_103_2026',paragraphs([107])).
et_provenance_page('c103_2026_et_00107','et_ocs_103_2026',pages([36])).
et_clause_scope('c103_2026_et_00107','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00108','ET 8.5','8.5. Todos os componentes da solução deverão ser entregues em até 60 (sessenta) dias corridos a contar da assinatura do Contrato.').
clause_of('c103_2026_et_00108','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',108,'8.5. Todos os componentes da solução deverão ser entregues em até 60 (sessenta) dias corridos a contar da assinatura do Contrato.').
et_source_item('et_ocs_103_2026',108,'8.5').
et_source_location('et_ocs_103_2026',108,pages([36])).
et_specification('et_ocs_103_2026',108,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','8.5. Todos os componentes da solução deverão ser entregues em até 60 (sessenta) dias corridos a contar da assinatura do Contrato.').
et_provenance('c103_2026_et_00108','et_ocs_103_2026',paragraphs([108])).
et_provenance_page('c103_2026_et_00108','et_ocs_103_2026',pages([36])).
et_clause_scope('c103_2026_et_00108','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00109','ET 8.6','8.6. Todos os componentes de hardware e software para a atualização do VTS do DC principal deverão ser entregues em até 60 (sessenta) dias corridos a contar da assinatura do Contrato.').
clause_of('c103_2026_et_00109','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',109,'8.6. Todos os componentes de hardware e software para a atualização do VTS do DC principal deverão ser entregues em até 60 (sessenta) dias corridos a contar da assinatura do Contrato.').
et_source_item('et_ocs_103_2026',109,'8.6').
et_source_location('et_ocs_103_2026',109,pages([36])).
et_specification('et_ocs_103_2026',109,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','8.6. Todos os componentes de hardware e software para a atualização do VTS do DC principal deverão ser entregues em até 60 (sessenta) dias corridos a contar da assinatura do Contrato.').
et_provenance('c103_2026_et_00109','et_ocs_103_2026',paragraphs([109])).
et_provenance_page('c103_2026_et_00109','et_ocs_103_2026',pages([36])).
et_clause_scope('c103_2026_et_00109','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00110','ET 8.7','8.7. Todos os componentes de hardware e software para a atualização do VTS do DC principal deverão ser entregues no DC principal.').
clause_of('c103_2026_et_00110','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',110,'8.7. Todos os componentes de hardware e software para a atualização do VTS do DC principal deverão ser entregues no DC principal.').
et_source_item('et_ocs_103_2026',110,'8.7').
et_source_location('et_ocs_103_2026',110,pages([36])).
et_specification('et_ocs_103_2026',110,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','8.7. Todos os componentes de hardware e software para a atualização do VTS do DC principal deverão ser entregues no DC principal.').
et_provenance('c103_2026_et_00110','et_ocs_103_2026',paragraphs([110])).
et_provenance_page('c103_2026_et_00110','et_ocs_103_2026',pages([36])).
et_clause_scope('c103_2026_et_00110','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00111','ET 8.8','8.8. Após a entrega do equipamento será emitido o Termo do Recebimento Provisório do Equipamento TS7780.').
clause_of('c103_2026_et_00111','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',111,'8.8. Após a entrega do equipamento será emitido o Termo do Recebimento Provisório do Equipamento TS7780.').
et_source_item('et_ocs_103_2026',111,'8.8').
et_source_location('et_ocs_103_2026',111,pages([36])).
et_specification('et_ocs_103_2026',111,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','8.8. Após a entrega do equipamento será emitido o Termo do Recebimento Provisório do Equipamento TS7780.').
et_provenance('c103_2026_et_00111','et_ocs_103_2026',paragraphs([111])).
et_provenance_page('c103_2026_et_00111','et_ocs_103_2026',pages([36])).
et_clause_scope('c103_2026_et_00111','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00112','ET 8.9','8.9. Após a entrega dos componentes de hardware e software da atualização do VTS do DC principal será emitido o Termo do Recebimento Provisório dos Componentes de atualização do Equipamento TS7770.').
clause_of('c103_2026_et_00112','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',112,'8.9. Após a entrega dos componentes de hardware e software da atualização do VTS do DC principal será emitido o Termo do Recebimento Provisório dos Componentes de atualização do Equipamento TS7770.').
et_source_item('et_ocs_103_2026',112,'8.9').
et_source_location('et_ocs_103_2026',112,pages([36])).
et_specification('et_ocs_103_2026',112,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','8.9. Após a entrega dos componentes de hardware e software da atualização do VTS do DC principal será emitido o Termo do Recebimento Provisório dos Componentes de atualização do Equipamento TS7770.').
et_provenance('c103_2026_et_00112','et_ocs_103_2026',paragraphs([112])).
et_provenance_page('c103_2026_et_00112','et_ocs_103_2026',pages([36])).
et_clause_scope('c103_2026_et_00112','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00113','ET 9','9. SERVIÇO DE INSTALAÇÃO, CONFIGURAÇÃO E DESATIVAÇÃO DOS EQUIPAMENTOS').
clause_of('c103_2026_et_00113','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',113,'9. SERVIÇO DE INSTALAÇÃO, CONFIGURAÇÃO E DESATIVAÇÃO DOS EQUIPAMENTOS').
et_source_item('et_ocs_103_2026',113,'9').
et_source_location('et_ocs_103_2026',113,pages([36])).
et_specification('et_ocs_103_2026',113,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','9. SERVIÇO DE INSTALAÇÃO, CONFIGURAÇÃO E DESATIVAÇÃO DOS EQUIPAMENTOS').
et_provenance('c103_2026_et_00113','et_ocs_103_2026',paragraphs([113])).
et_provenance_page('c103_2026_et_00113','et_ocs_103_2026',pages([36])).
et_clause_scope('c103_2026_et_00113','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00114','ET 9.1','9.1. Em até 15 (quinze) dias corridos após a entrega dos componentes de hardware e software, a CONTRATADA deverá realizar a instalação e a configuração do VTS no DC alternativo.').
clause_of('c103_2026_et_00114','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',114,'9.1. Em até 15 (quinze) dias corridos após a entrega dos componentes de hardware e software, a CONTRATADA deverá realizar a instalação e a configuração do VTS no DC alternativo.').
et_source_item('et_ocs_103_2026',114,'9.1').
et_source_location('et_ocs_103_2026',114,pages([36])).
et_specification('et_ocs_103_2026',114,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','9.1. Em até 15 (quinze) dias corridos após a entrega dos componentes de hardware e software, a CONTRATADA deverá realizar a instalação e a configuração do VTS no DC alternativo.').
et_provenance('c103_2026_et_00114','et_ocs_103_2026',paragraphs([114])).
et_provenance_page('c103_2026_et_00114','et_ocs_103_2026',pages([36])).
et_clause_scope('c103_2026_et_00114','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00115','ET 9.2','9.2. A CONTRATADA deverá realizar a instalação do VTS com o acompanhamento e sob a supervisão da equipe do BNDES, o que inclui:').
clause_of('c103_2026_et_00115','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',115,'9.2. A CONTRATADA deverá realizar a instalação do VTS com o acompanhamento e sob a supervisão da equipe do BNDES, o que inclui:').
et_source_item('et_ocs_103_2026',115,'9.2').
et_source_location('et_ocs_103_2026',115,pages([36])).
et_specification('et_ocs_103_2026',115,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','9.2. A CONTRATADA deverá realizar a instalação do VTS com o acompanhamento e sob a supervisão da equipe do BNDES, o que inclui:').
et_provenance('c103_2026_et_00115','et_ocs_103_2026',paragraphs([115])).
et_provenance_page('c103_2026_et_00115','et_ocs_103_2026',pages([36])).
et_clause_scope('c103_2026_et_00115','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00116','ET 9.2.1','9.2.1. Desembalar e levar todos os componentes de hardware para o DC alternativo;').
clause_of('c103_2026_et_00116','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',116,'9.2.1. Desembalar e levar todos os componentes de hardware para o DC alternativo;').
et_source_item('et_ocs_103_2026',116,'9.2.1').
et_source_location('et_ocs_103_2026',116,pages([37])).
et_specification('et_ocs_103_2026',116,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','9.2.1. Desembalar e levar todos os componentes de hardware para o DC alternativo;').
et_provenance('c103_2026_et_00116','et_ocs_103_2026',paragraphs([116])).
et_provenance_page('c103_2026_et_00116','et_ocs_103_2026',pages([37])).
et_clause_scope('c103_2026_et_00116','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00117','ET 9.2.2','9.2.2. Montar o VTS no local designado pelo BNDES.').
clause_of('c103_2026_et_00117','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',117,'9.2.2. Montar o VTS no local designado pelo BNDES.').
et_source_item('et_ocs_103_2026',117,'9.2.2').
et_source_location('et_ocs_103_2026',117,pages([37])).
et_specification('et_ocs_103_2026',117,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','9.2.2. Montar o VTS no local designado pelo BNDES.').
et_provenance('c103_2026_et_00117','et_ocs_103_2026',paragraphs([117])).
et_provenance_page('c103_2026_et_00117','et_ocs_103_2026',pages([37])).
et_clause_scope('c103_2026_et_00117','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00118','ET 9.3','9.3. Durante a instalação, a CONTRATADA deverá respeitar as normas e os padrões de leiaute adotados no DC principal e no DC alternativo com vistas a evitar quaisquer impactos aos demais ativos e a preservar a homogeneidade do ambiente.').
clause_of('c103_2026_et_00118','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',118,'9.3. Durante a instalação, a CONTRATADA deverá respeitar as normas e os padrões de leiaute adotados no DC principal e no DC alternativo com vistas a evitar quaisquer impactos aos demais ativos e a preservar a homogeneidade do ambiente.').
et_source_item('et_ocs_103_2026',118,'9.3').
et_source_location('et_ocs_103_2026',118,pages([37])).
et_specification('et_ocs_103_2026',118,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','9.3. Durante a instalação, a CONTRATADA deverá respeitar as normas e os padrões de leiaute adotados no DC principal e no DC alternativo com vistas a evitar quaisquer impactos aos demais ativos e a preservar a homogeneidade do ambiente.').
et_provenance('c103_2026_et_00118','et_ocs_103_2026',paragraphs([118])).
et_provenance_page('c103_2026_et_00118','et_ocs_103_2026',pages([37])).
et_clause_scope('c103_2026_et_00118','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00119','ET 9.4','9.4. A CONTRATADA deverá configurar o novo equipamento para acesso à fitoteca (TS7780T) e seguir o método de substituição dos equipamentos denominado “Frame Replace”. Nesse método, o equipamento TS7770 atual e o novo TS7780 não operarão simultaneamente no mesmo grid durante a migração dos dados. Esse método é o padrão para a substituição de VTSs que utilizam a fitoteca para a exportação de dados.').
clause_of('c103_2026_et_00119','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',119,'9.4. A CONTRATADA deverá configurar o novo equipamento para acesso à fitoteca (TS7780T) e seguir o método de substituição dos equipamentos denominado “Frame Replace”. Nesse método, o equipamento TS7770 atual e o novo TS7780 não operarão simultaneamente no mesmo grid durante a migração dos dados. Esse método é o padrão para a substituição de VTSs que utilizam a fitoteca para a exportação de dados.').
et_source_item('et_ocs_103_2026',119,'9.4').
et_source_location('et_ocs_103_2026',119,pages([37])).
et_specification('et_ocs_103_2026',119,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','9.4. A CONTRATADA deverá configurar o novo equipamento para acesso à fitoteca (TS7780T) e seguir o método de substituição dos equipamentos denominado “Frame Replace”. Nesse método, o equipamento TS7770 atual e o novo TS7780 não operarão simultaneamente no mesmo grid durante a migração dos dados. Esse método é o padrão para a substituição de VTSs que utilizam a fitoteca para a exportação de dados.').
et_provenance('c103_2026_et_00119','et_ocs_103_2026',paragraphs([119])).
et_provenance_page('c103_2026_et_00119','et_ocs_103_2026',pages([37])).
et_clause_scope('c103_2026_et_00119','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00120','ET 9.5','9.5. Após a configuração deverá ser executado e validado o processo de Copy Export.').
clause_of('c103_2026_et_00120','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',120,'9.5. Após a configuração deverá ser executado e validado o processo de Copy Export.').
et_source_item('et_ocs_103_2026',120,'9.5').
et_source_location('et_ocs_103_2026',120,pages([37])).
et_specification('et_ocs_103_2026',120,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','9.5. Após a configuração deverá ser executado e validado o processo de Copy Export.').
et_provenance('c103_2026_et_00120','et_ocs_103_2026',paragraphs([120])).
et_provenance_page('c103_2026_et_00120','et_ocs_103_2026',pages([37])).
et_clause_scope('c103_2026_et_00120','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00121','ET 9.6','9.6. Todos os custos da configuração inicial, a que se refere o item 9.4 deverão estar incluídos no Serviço de Instalação, Customização e Desativação dos equipamentos.').
clause_of('c103_2026_et_00121','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',121,'9.6. Todos os custos da configuração inicial, a que se refere o item 9.4 deverão estar incluídos no Serviço de Instalação, Customização e Desativação dos equipamentos.').
et_source_item('et_ocs_103_2026',121,'9.6').
et_source_location('et_ocs_103_2026',121,pages([37])).
et_specification('et_ocs_103_2026',121,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','9.6. Todos os custos da configuração inicial, a que se refere o item 9.4 deverão estar incluídos no Serviço de Instalação, Customização e Desativação dos equipamentos.').
et_provenance('c103_2026_et_00121','et_ocs_103_2026',paragraphs([121])).
et_provenance_page('c103_2026_et_00121','et_ocs_103_2026',pages([37])).
et_clause_scope('c103_2026_et_00121','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00122','ET 9.7','9.7. Durante a vigência do contrato, e sob demanda do BNDES, poderá ser solicitada à CONTRATADA a alteração do modo de exportação de dados de fitoteca para COS ou nuvem.').
clause_of('c103_2026_et_00122','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',122,'9.7. Durante a vigência do contrato, e sob demanda do BNDES, poderá ser solicitada à CONTRATADA a alteração do modo de exportação de dados de fitoteca para COS ou nuvem.').
et_source_item('et_ocs_103_2026',122,'9.7').
et_source_location('et_ocs_103_2026',122,pages([37])).
et_specification('et_ocs_103_2026',122,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','9.7. Durante a vigência do contrato, e sob demanda do BNDES, poderá ser solicitada à CONTRATADA a alteração do modo de exportação de dados de fitoteca para COS ou nuvem.').
et_provenance('c103_2026_et_00122','et_ocs_103_2026',paragraphs([122])).
et_provenance_page('c103_2026_et_00122','et_ocs_103_2026',pages([37])).
et_clause_scope('c103_2026_et_00122','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00123','ET 9.8','9.8. O valor referente a alteração do modo de exportação de dados após a configuração inicial, a que se refere o item 9.7, somente será pago se a alteração for demandada pelo BNDES e efetivamente realizada pela CONTRATADA.').
clause_of('c103_2026_et_00123','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',123,'9.8. O valor referente a alteração do modo de exportação de dados após a configuração inicial, a que se refere o item 9.7, somente será pago se a alteração for demandada pelo BNDES e efetivamente realizada pela CONTRATADA.').
et_source_item('et_ocs_103_2026',123,'9.8').
et_source_location('et_ocs_103_2026',123,pages([37])).
et_specification('et_ocs_103_2026',123,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','9.8. O valor referente a alteração do modo de exportação de dados após a configuração inicial, a que se refere o item 9.7, somente será pago se a alteração for demandada pelo BNDES e efetivamente realizada pela CONTRATADA.').
et_provenance('c103_2026_et_00123','et_ocs_103_2026',paragraphs([123])).
et_provenance_page('c103_2026_et_00123','et_ocs_103_2026',pages([37])).
et_clause_scope('c103_2026_et_00123','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00124','ET 9.9','9.9. A CONTRATADA deverá realizar a configuração do VTS com o acompanhamento e sob a supervisão da equipe do BNDES, o que inclui:').
clause_of('c103_2026_et_00124','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',124,'9.9. A CONTRATADA deverá realizar a configuração do VTS com o acompanhamento e sob a supervisão da equipe do BNDES, o que inclui:').
et_source_item('et_ocs_103_2026',124,'9.9').
et_source_location('et_ocs_103_2026',124,pages([37])).
et_specification('et_ocs_103_2026',124,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','9.9. A CONTRATADA deverá realizar a configuração do VTS com o acompanhamento e sob a supervisão da equipe do BNDES, o que inclui:').
et_provenance('c103_2026_et_00124','et_ocs_103_2026',paragraphs([124])).
et_provenance_page('c103_2026_et_00124','et_ocs_103_2026',pages([37])).
et_clause_scope('c103_2026_et_00124','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00125','ET 9.9.1','9.9.1. Viabilizar e parametrizar o acesso do mainframe do DC principal e do mainframe do DC alternativo ao VTS;').
clause_of('c103_2026_et_00125','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',125,'9.9.1. Viabilizar e parametrizar o acesso do mainframe do DC principal e do mainframe do DC alternativo ao VTS;').
et_source_item('et_ocs_103_2026',125,'9.9.1').
et_source_location('et_ocs_103_2026',125,pages([37])).
et_specification('et_ocs_103_2026',125,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','9.9.1. Viabilizar e parametrizar o acesso do mainframe do DC principal e do mainframe do DC alternativo ao VTS;').
et_provenance('c103_2026_et_00125','et_ocs_103_2026',paragraphs([125])).
et_provenance_page('c103_2026_et_00125','et_ocs_103_2026',pages([37])).
et_clause_scope('c103_2026_et_00125','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00126','ET 9.9.2','9.9.2. Toda a parametrização utilizada deverá ser validada qualquer que seja o modo de exportação de dados configurado;').
clause_of('c103_2026_et_00126','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',126,'9.9.2. Toda a parametrização utilizada deverá ser validada qualquer que seja o modo de exportação de dados configurado;').
et_source_item('et_ocs_103_2026',126,'9.9.2').
et_source_location('et_ocs_103_2026',126,pages([37])).
et_specification('et_ocs_103_2026',126,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','9.9.2. Toda a parametrização utilizada deverá ser validada qualquer que seja o modo de exportação de dados configurado;').
et_provenance('c103_2026_et_00126','et_ocs_103_2026',paragraphs([126])).
et_provenance_page('c103_2026_et_00126','et_ocs_103_2026',pages([37])).
et_clause_scope('c103_2026_et_00126','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00127','ET 9.9.3','9.9.3. Realizar todas as configurações lógicas para adequação tecnológica, como aplicar tecnologias de proteção de dados (Logical Write Once Read Many – LWORM – e/ou imutabilidade dos dados).').
clause_of('c103_2026_et_00127','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',127,'9.9.3. Realizar todas as configurações lógicas para adequação tecnológica, como aplicar tecnologias de proteção de dados (Logical Write Once Read Many – LWORM – e/ou imutabilidade dos dados).').
et_source_item('et_ocs_103_2026',127,'9.9.3').
et_source_location('et_ocs_103_2026',127,pages([37])).
et_specification('et_ocs_103_2026',127,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','9.9.3. Realizar todas as configurações lógicas para adequação tecnológica, como aplicar tecnologias de proteção de dados (Logical Write Once Read Many – LWORM – e/ou imutabilidade dos dados).').
et_provenance('c103_2026_et_00127','et_ocs_103_2026',paragraphs([127])).
et_provenance_page('c103_2026_et_00127','et_ocs_103_2026',pages([37])).
et_clause_scope('c103_2026_et_00127','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00128','ET 9.10','9.10. Viabilizar a monitoração da nova solução.').
clause_of('c103_2026_et_00128','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',128,'9.10. Viabilizar a monitoração da nova solução.').
et_source_item('et_ocs_103_2026',128,'9.10').
et_source_location('et_ocs_103_2026',128,pages([37])).
et_specification('et_ocs_103_2026',128,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','9.10. Viabilizar a monitoração da nova solução.').
et_provenance('c103_2026_et_00128','et_ocs_103_2026',paragraphs([128])).
et_provenance_page('c103_2026_et_00128','et_ocs_103_2026',pages([37])).
et_clause_scope('c103_2026_et_00128','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00129','ET 9.11','9.11. A Contratada deverá disponibilizar todos os recursos e todas as funcionalidades necessários ao pleno atendimento dos requisitos estabelecidos neste Anexo.').
clause_of('c103_2026_et_00129','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',129,'9.11. A Contratada deverá disponibilizar todos os recursos e todas as funcionalidades necessários ao pleno atendimento dos requisitos estabelecidos neste Anexo.').
et_source_item('et_ocs_103_2026',129,'9.11').
et_source_location('et_ocs_103_2026',129,pages([38])).
et_specification('et_ocs_103_2026',129,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','9.11. A Contratada deverá disponibilizar todos os recursos e todas as funcionalidades necessários ao pleno atendimento dos requisitos estabelecidos neste Anexo.').
et_provenance('c103_2026_et_00129','et_ocs_103_2026',paragraphs([129])).
et_provenance_page('c103_2026_et_00129','et_ocs_103_2026',pages([38])).
et_clause_scope('c103_2026_et_00129','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00130','ET 9.12','9.12. A Contratada deverá realizar a instalação e a configuração da solução em dias úteis, no horário compreendido entre 10:00 e 18:00.').
clause_of('c103_2026_et_00130','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',130,'9.12. A Contratada deverá realizar a instalação e a configuração da solução em dias úteis, no horário compreendido entre 10:00 e 18:00.').
et_source_item('et_ocs_103_2026',130,'9.12').
et_source_location('et_ocs_103_2026',130,pages([38])).
et_specification('et_ocs_103_2026',130,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','9.12. A Contratada deverá realizar a instalação e a configuração da solução em dias úteis, no horário compreendido entre 10:00 e 18:00.').
et_provenance('c103_2026_et_00130','et_ocs_103_2026',paragraphs([130])).
et_provenance_page('c103_2026_et_00130','et_ocs_103_2026',pages([38])).
et_clause_scope('c103_2026_et_00130','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00131','ET 9.13','9.13. A realização de quaisquer atividades relacionadas à instalação ou à configuração em dias ou horários distintos daqueles previstos no item anterior estará sujeita à anuência prévia do BNDES.').
clause_of('c103_2026_et_00131','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',131,'9.13. A realização de quaisquer atividades relacionadas à instalação ou à configuração em dias ou horários distintos daqueles previstos no item anterior estará sujeita à anuência prévia do BNDES.').
et_source_item('et_ocs_103_2026',131,'9.13').
et_source_location('et_ocs_103_2026',131,pages([38])).
et_specification('et_ocs_103_2026',131,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','9.13. A realização de quaisquer atividades relacionadas à instalação ou à configuração em dias ou horários distintos daqueles previstos no item anterior estará sujeita à anuência prévia do BNDES.').
et_provenance('c103_2026_et_00131','et_ocs_103_2026',paragraphs([131])).
et_provenance_page('c103_2026_et_00131','et_ocs_103_2026',pages([38])).
et_clause_scope('c103_2026_et_00131','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00132','ET 9.14','9.14. Após a conclusão da instalação e da configuração, a CONTRATADA deverá entregar documentação que descreva as características técnicas da instalação e da configuração da solução do BNDES. A documentação deve, minimamente, contemplar os pontos listados a seguir:').
clause_of('c103_2026_et_00132','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',132,'9.14. Após a conclusão da instalação e da configuração, a CONTRATADA deverá entregar documentação que descreva as características técnicas da instalação e da configuração da solução do BNDES. A documentação deve, minimamente, contemplar os pontos listados a seguir:').
et_source_item('et_ocs_103_2026',132,'9.14').
et_source_location('et_ocs_103_2026',132,pages([38])).
et_specification('et_ocs_103_2026',132,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','9.14. Após a conclusão da instalação e da configuração, a CONTRATADA deverá entregar documentação que descreva as características técnicas da instalação e da configuração da solução do BNDES. A documentação deve, minimamente, contemplar os pontos listados a seguir:').
et_provenance('c103_2026_et_00132','et_ocs_103_2026',paragraphs([132])).
et_provenance_page('c103_2026_et_00132','et_ocs_103_2026',pages([38])).
et_clause_scope('c103_2026_et_00132','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00133','ET 9.14.1','9.14.1. Descrição de todas as das configurações realizadas: em ambos os VTS e em ambos os mainframes (DC principal e DC alternativo);').
clause_of('c103_2026_et_00133','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',133,'9.14.1. Descrição de todas as das configurações realizadas: em ambos os VTS e em ambos os mainframes (DC principal e DC alternativo);').
et_source_item('et_ocs_103_2026',133,'9.14.1').
et_source_location('et_ocs_103_2026',133,pages([38])).
et_specification('et_ocs_103_2026',133,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','9.14.1. Descrição de todas as das configurações realizadas: em ambos os VTS e em ambos os mainframes (DC principal e DC alternativo);').
et_provenance('c103_2026_et_00133','et_ocs_103_2026',paragraphs([133])).
et_provenance_page('c103_2026_et_00133','et_ocs_103_2026',pages([38])).
et_clause_scope('c103_2026_et_00133','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00134','ET 9.14.2','9.14.2. Descrição dos parâmetros utilizados no processo de Copy Export e Cloud Export;').
clause_of('c103_2026_et_00134','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',134,'9.14.2. Descrição dos parâmetros utilizados no processo de Copy Export e Cloud Export;').
et_source_item('et_ocs_103_2026',134,'9.14.2').
et_source_location('et_ocs_103_2026',134,pages([38])).
et_specification('et_ocs_103_2026',134,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','9.14.2. Descrição dos parâmetros utilizados no processo de Copy Export e Cloud Export;').
et_provenance('c103_2026_et_00134','et_ocs_103_2026',paragraphs([134])).
et_provenance_page('c103_2026_et_00134','et_ocs_103_2026',pages([38])).
et_clause_scope('c103_2026_et_00134','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00135','ET 9.14.3','9.14.3. Descrição dos parâmetros de monitoração e acionamento remoto do suporte configurados no VTS;').
clause_of('c103_2026_et_00135','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',135,'9.14.3. Descrição dos parâmetros de monitoração e acionamento remoto do suporte configurados no VTS;').
et_source_item('et_ocs_103_2026',135,'9.14.3').
et_source_location('et_ocs_103_2026',135,pages([38])).
et_specification('et_ocs_103_2026',135,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','9.14.3. Descrição dos parâmetros de monitoração e acionamento remoto do suporte configurados no VTS;').
et_provenance('c103_2026_et_00135','et_ocs_103_2026',paragraphs([135])).
et_provenance_page('c103_2026_et_00135','et_ocs_103_2026',pages([38])).
et_clause_scope('c103_2026_et_00135','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00136','ET 9.14.4','9.14.4. Descrição dos principais componentes da solução e, quando aplicável, suas respectivas versões;').
clause_of('c103_2026_et_00136','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',136,'9.14.4. Descrição dos principais componentes da solução e, quando aplicável, suas respectivas versões;').
et_source_item('et_ocs_103_2026',136,'9.14.4').
et_source_location('et_ocs_103_2026',136,pages([38])).
et_specification('et_ocs_103_2026',136,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','9.14.4. Descrição dos principais componentes da solução e, quando aplicável, suas respectivas versões;').
et_provenance('c103_2026_et_00136','et_ocs_103_2026',paragraphs([136])).
et_provenance_page('c103_2026_et_00136','et_ocs_103_2026',pages([38])).
et_clause_scope('c103_2026_et_00136','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00137','ET 9.14.5','9.14.5. Diagrama de topologia que ilustre as ligações físicas do VTS.').
clause_of('c103_2026_et_00137','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',137,'9.14.5. Diagrama de topologia que ilustre as ligações físicas do VTS.').
et_source_item('et_ocs_103_2026',137,'9.14.5').
et_source_location('et_ocs_103_2026',137,pages([38])).
et_specification('et_ocs_103_2026',137,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','9.14.5. Diagrama de topologia que ilustre as ligações físicas do VTS.').
et_provenance('c103_2026_et_00137','et_ocs_103_2026',paragraphs([137])).
et_provenance_page('c103_2026_et_00137','et_ocs_103_2026',pages([38])).
et_clause_scope('c103_2026_et_00137','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00138','ET 9.15','9.15. O Termo de Recebimento Definitivo da Instalação e Configuração será emitido após a conclusão da instalação e da configuração do equipamento inclusive a configuração do armazenamento em nuvem.').
clause_of('c103_2026_et_00138','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',138,'9.15. O Termo de Recebimento Definitivo da Instalação e Configuração será emitido após a conclusão da instalação e da configuração do equipamento inclusive a configuração do armazenamento em nuvem.').
et_source_item('et_ocs_103_2026',138,'9.15').
et_source_location('et_ocs_103_2026',138,pages([38])).
et_specification('et_ocs_103_2026',138,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','9.15. O Termo de Recebimento Definitivo da Instalação e Configuração será emitido após a conclusão da instalação e da configuração do equipamento inclusive a configuração do armazenamento em nuvem.').
et_provenance('c103_2026_et_00138','et_ocs_103_2026',paragraphs([138])).
et_provenance_page('c103_2026_et_00138','et_ocs_103_2026',pages([38])).
et_clause_scope('c103_2026_et_00138','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00139','ET 9.16','9.16. Após a conclusão da instalação e da configuração, a CONTRATADA deverá, após anuência do BNDES, realizar a desativação do VTS atualmente instalado no DC alternativo (TS7770T) de propriedade da Takoda, conforme descrito no item 4.4, o que inclui:').
clause_of('c103_2026_et_00139','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',139,'9.16. Após a conclusão da instalação e da configuração, a CONTRATADA deverá, após anuência do BNDES, realizar a desativação do VTS atualmente instalado no DC alternativo (TS7770T) de propriedade da Takoda, conforme descrito no item 4.4, o que inclui:').
et_source_item('et_ocs_103_2026',139,'9.16').
et_source_location('et_ocs_103_2026',139,pages([38])).
et_specification('et_ocs_103_2026',139,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','9.16. Após a conclusão da instalação e da configuração, a CONTRATADA deverá, após anuência do BNDES, realizar a desativação do VTS atualmente instalado no DC alternativo (TS7770T) de propriedade da Takoda, conforme descrito no item 4.4, o que inclui:').
et_provenance('c103_2026_et_00139','et_ocs_103_2026',paragraphs([139])).
et_provenance_page('c103_2026_et_00139','et_ocs_103_2026',pages([38])).
et_clause_scope('c103_2026_et_00139','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00140','ET 9.16.1','9.16.1. Remover todos os dados armazenados do VTS (usando feature codes de “cleanup” e “remove from cluster”) e certificar com o fabricante que a remoção foi bem-sucedida;').
clause_of('c103_2026_et_00140','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',140,'9.16.1. Remover todos os dados armazenados do VTS (usando feature codes de “cleanup” e “remove from cluster”) e certificar com o fabricante que a remoção foi bem-sucedida;').
et_source_item('et_ocs_103_2026',140,'9.16.1').
et_source_location('et_ocs_103_2026',140,pages([38])).
et_specification('et_ocs_103_2026',140,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','9.16.1. Remover todos os dados armazenados do VTS (usando feature codes de “cleanup” e “remove from cluster”) e certificar com o fabricante que a remoção foi bem-sucedida;').
et_provenance('c103_2026_et_00140','et_ocs_103_2026',paragraphs([140])).
et_provenance_page('c103_2026_et_00140','et_ocs_103_2026',pages([38])).
et_clause_scope('c103_2026_et_00140','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00141','ET 9.16.2','9.16.2. Remover do grid e desativar o VTS TS7770T (item 4.4) atualmente conectado à fitoteca após receber a anuência do BNDES.').
clause_of('c103_2026_et_00141','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',141,'9.16.2. Remover do grid e desativar o VTS TS7770T (item 4.4) atualmente conectado à fitoteca após receber a anuência do BNDES.').
et_source_item('et_ocs_103_2026',141,'9.16.2').
et_source_location('et_ocs_103_2026',141,pages([38])).
et_specification('et_ocs_103_2026',141,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','9.16.2. Remover do grid e desativar o VTS TS7770T (item 4.4) atualmente conectado à fitoteca após receber a anuência do BNDES.').
et_provenance('c103_2026_et_00141','et_ocs_103_2026',paragraphs([141])).
et_provenance_page('c103_2026_et_00141','et_ocs_103_2026',pages([38])).
et_clause_scope('c103_2026_et_00141','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00142','ET 9.17','9.17. Após executada a desativação do VTS TS7770T, conforme item 9.16.2, diz-se que o novo VTS foi colocado em produção.').
clause_of('c103_2026_et_00142','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',142,'9.17. Após executada a desativação do VTS TS7770T, conforme item 9.16.2, diz-se que o novo VTS foi colocado em produção.').
et_source_item('et_ocs_103_2026',142,'9.17').
et_source_location('et_ocs_103_2026',142,pages([38])).
et_specification('et_ocs_103_2026',142,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','9.17. Após executada a desativação do VTS TS7770T, conforme item 9.16.2, diz-se que o novo VTS foi colocado em produção.').
et_provenance('c103_2026_et_00142','et_ocs_103_2026',paragraphs([142])).
et_provenance_page('c103_2026_et_00142','et_ocs_103_2026',pages([38])).
et_clause_scope('c103_2026_et_00142','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00143','ET 9.18','9.18. Após o novo VTS ser colocado em produção o BNDES emitirá o Termo de Recebimento Definitivo da Solução.').
clause_of('c103_2026_et_00143','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',143,'9.18. Após o novo VTS ser colocado em produção o BNDES emitirá o Termo de Recebimento Definitivo da Solução.').
et_source_item('et_ocs_103_2026',143,'9.18').
et_source_location('et_ocs_103_2026',143,pages([39])).
et_specification('et_ocs_103_2026',143,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','9.18. Após o novo VTS ser colocado em produção o BNDES emitirá o Termo de Recebimento Definitivo da Solução.').
et_provenance('c103_2026_et_00143','et_ocs_103_2026',paragraphs([143])).
et_provenance_page('c103_2026_et_00143','et_ocs_103_2026',pages([39])).
et_clause_scope('c103_2026_et_00143','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00144','ET 10','10. ASSISTÊNCIA TÉCNICA').
clause_of('c103_2026_et_00144','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',144,'10. ASSISTÊNCIA TÉCNICA').
et_source_item('et_ocs_103_2026',144,'10').
et_source_location('et_ocs_103_2026',144,pages([39])).
et_specification('et_ocs_103_2026',144,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','10. ASSISTÊNCIA TÉCNICA').
et_provenance('c103_2026_et_00144','et_ocs_103_2026',paragraphs([144])).
et_provenance_page('c103_2026_et_00144','et_ocs_103_2026',pages([39])).
et_clause_scope('c103_2026_et_00144','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00145','ET 10.1','10.1. A Contratada deverá prestar serviço de assistência técnica ao VTS.').
clause_of('c103_2026_et_00145','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',145,'10.1. A Contratada deverá prestar serviço de assistência técnica ao VTS.').
et_source_item('et_ocs_103_2026',145,'10.1').
et_source_location('et_ocs_103_2026',145,pages([39])).
et_specification('et_ocs_103_2026',145,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','10.1. A Contratada deverá prestar serviço de assistência técnica ao VTS.').
et_provenance('c103_2026_et_00145','et_ocs_103_2026',paragraphs([145])).
et_provenance_page('c103_2026_et_00145','et_ocs_103_2026',pages([39])).
et_clause_scope('c103_2026_et_00145','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00146','ET 10.2','10.2. A prestação do serviço de assistência técnica se iniciará a partir da emissão do Termo de Recebimento Definitivo da Instalação e Configuração e vigerá pelo prazo de 36 (trinta e seis) meses.').
clause_of('c103_2026_et_00146','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',146,'10.2. A prestação do serviço de assistência técnica se iniciará a partir da emissão do Termo de Recebimento Definitivo da Instalação e Configuração e vigerá pelo prazo de 36 (trinta e seis) meses.').
et_source_item('et_ocs_103_2026',146,'10.2').
et_source_location('et_ocs_103_2026',146,pages([39])).
et_specification('et_ocs_103_2026',146,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','10.2. A prestação do serviço de assistência técnica se iniciará a partir da emissão do Termo de Recebimento Definitivo da Instalação e Configuração e vigerá pelo prazo de 36 (trinta e seis) meses.').
et_provenance('c103_2026_et_00146','et_ocs_103_2026',paragraphs([146])).
et_provenance_page('c103_2026_et_00146','et_ocs_103_2026',pages([39])).
et_clause_scope('c103_2026_et_00146','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00147','ET 10.3','10.3. Durante o prazo de prestação do serviço, todos os eventuais erros ou falhas identificados como decorrentes do funcionamento do subsistema devem ser corrigidos pela Contratada sem ônus adicionais para o BNDES.').
clause_of('c103_2026_et_00147','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',147,'10.3. Durante o prazo de prestação do serviço, todos os eventuais erros ou falhas identificados como decorrentes do funcionamento do subsistema devem ser corrigidos pela Contratada sem ônus adicionais para o BNDES.').
et_source_item('et_ocs_103_2026',147,'10.3').
et_source_location('et_ocs_103_2026',147,pages([39])).
et_specification('et_ocs_103_2026',147,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','10.3. Durante o prazo de prestação do serviço, todos os eventuais erros ou falhas identificados como decorrentes do funcionamento do subsistema devem ser corrigidos pela Contratada sem ônus adicionais para o BNDES.').
et_provenance('c103_2026_et_00147','et_ocs_103_2026',paragraphs([147])).
et_provenance_page('c103_2026_et_00147','et_ocs_103_2026',pages([39])).
et_clause_scope('c103_2026_et_00147','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00148','ET 10.4','10.4. A Contratada deverá garantir o fornecimento de novas versões e correções para os itens de software pelo período de prestação do serviço.').
clause_of('c103_2026_et_00148','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',148,'10.4. A Contratada deverá garantir o fornecimento de novas versões e correções para os itens de software pelo período de prestação do serviço.').
et_source_item('et_ocs_103_2026',148,'10.4').
et_source_location('et_ocs_103_2026',148,pages([39])).
et_specification('et_ocs_103_2026',148,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','10.4. A Contratada deverá garantir o fornecimento de novas versões e correções para os itens de software pelo período de prestação do serviço.').
et_provenance('c103_2026_et_00148','et_ocs_103_2026',paragraphs([148])).
et_provenance_page('c103_2026_et_00148','et_ocs_103_2026',pages([39])).
et_clause_scope('c103_2026_et_00148','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00149','ET 10.5','10.5. Os itens de software mencionados ao longo desta seção se referem aos componentes de software integrados aos componentes de hardware, como BIOS, firmwares, drivers, utilitários e afins do equipamento.').
clause_of('c103_2026_et_00149','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',149,'10.5. Os itens de software mencionados ao longo desta seção se referem aos componentes de software integrados aos componentes de hardware, como BIOS, firmwares, drivers, utilitários e afins do equipamento.').
et_source_item('et_ocs_103_2026',149,'10.5').
et_source_location('et_ocs_103_2026',149,pages([39])).
et_specification('et_ocs_103_2026',149,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','10.5. Os itens de software mencionados ao longo desta seção se referem aos componentes de software integrados aos componentes de hardware, como BIOS, firmwares, drivers, utilitários e afins do equipamento.').
et_provenance('c103_2026_et_00149','et_ocs_103_2026',paragraphs([149])).
et_provenance_page('c103_2026_et_00149','et_ocs_103_2026',pages([39])).
et_clause_scope('c103_2026_et_00149','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00150','ET 10.6','10.6. Os itens de software incluídos serão garantidos na totalidade de seu funcionamento durante o período de prestação do serviço, também em regime de 24 horas por 7 dias (24 x 7), inclusive em feriados.').
clause_of('c103_2026_et_00150','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',150,'10.6. Os itens de software incluídos serão garantidos na totalidade de seu funcionamento durante o período de prestação do serviço, também em regime de 24 horas por 7 dias (24 x 7), inclusive em feriados.').
et_source_item('et_ocs_103_2026',150,'10.6').
et_source_location('et_ocs_103_2026',150,pages([39])).
et_specification('et_ocs_103_2026',150,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','10.6. Os itens de software incluídos serão garantidos na totalidade de seu funcionamento durante o período de prestação do serviço, também em regime de 24 horas por 7 dias (24 x 7), inclusive em feriados.').
et_provenance('c103_2026_et_00150','et_ocs_103_2026',paragraphs([150])).
et_provenance_page('c103_2026_et_00150','et_ocs_103_2026',pages([39])).
et_clause_scope('c103_2026_et_00150','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00151','ET 10.7','10.7. Mediante solicitação do BNDES, deverão ser fornecidas e instaladas atualizações, correções e novas versões tão logo estas se tornem disponíveis.').
clause_of('c103_2026_et_00151','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',151,'10.7. Mediante solicitação do BNDES, deverão ser fornecidas e instaladas atualizações, correções e novas versões tão logo estas se tornem disponíveis.').
et_source_item('et_ocs_103_2026',151,'10.7').
et_source_location('et_ocs_103_2026',151,pages([39])).
et_specification('et_ocs_103_2026',151,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','10.7. Mediante solicitação do BNDES, deverão ser fornecidas e instaladas atualizações, correções e novas versões tão logo estas se tornem disponíveis.').
et_provenance('c103_2026_et_00151','et_ocs_103_2026',paragraphs([151])).
et_provenance_page('c103_2026_et_00151','et_ocs_103_2026',pages([39])).
et_clause_scope('c103_2026_et_00151','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00152','ET 10.8','10.8. Caberá ao BNDES a decisão por migrar ou permanecer em determinada versão (release) de software.').
clause_of('c103_2026_et_00152','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',152,'10.8. Caberá ao BNDES a decisão por migrar ou permanecer em determinada versão (release) de software.').
et_source_item('et_ocs_103_2026',152,'10.8').
et_source_location('et_ocs_103_2026',152,pages([39])).
et_specification('et_ocs_103_2026',152,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','10.8. Caberá ao BNDES a decisão por migrar ou permanecer em determinada versão (release) de software.').
et_provenance('c103_2026_et_00152','et_ocs_103_2026',paragraphs([152])).
et_provenance_page('c103_2026_et_00152','et_ocs_103_2026',pages([39])).
et_clause_scope('c103_2026_et_00152','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00153','ET 10.9','10.9. Não existindo manuais em português do Brasil, serão aceitos, alternativamente, manuais em inglês.').
clause_of('c103_2026_et_00153','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',153,'10.9. Não existindo manuais em português do Brasil, serão aceitos, alternativamente, manuais em inglês.').
et_source_item('et_ocs_103_2026',153,'10.9').
et_source_location('et_ocs_103_2026',153,pages([39])).
et_specification('et_ocs_103_2026',153,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','10.9. Não existindo manuais em português do Brasil, serão aceitos, alternativamente, manuais em inglês.').
et_provenance('c103_2026_et_00153','et_ocs_103_2026',paragraphs([153])).
et_provenance_page('c103_2026_et_00153','et_ocs_103_2026',pages([39])).
et_clause_scope('c103_2026_et_00153','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00154','ET 10.10','10.10. O BNDES deverá ser comunicado a cada lançamento de atualização de correção dos produtos.').
clause_of('c103_2026_et_00154','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',154,'10.10. O BNDES deverá ser comunicado a cada lançamento de atualização de correção dos produtos.').
et_source_item('et_ocs_103_2026',154,'10.10').
et_source_location('et_ocs_103_2026',154,pages([39])).
et_specification('et_ocs_103_2026',154,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','10.10. O BNDES deverá ser comunicado a cada lançamento de atualização de correção dos produtos.').
et_provenance('c103_2026_et_00154','et_ocs_103_2026',paragraphs([154])).
et_provenance_page('c103_2026_et_00154','et_ocs_103_2026',pages([39])).
et_clause_scope('c103_2026_et_00154','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00155','ET 10.11','10.11. Itens de software, como microcódigo, firmware, drivers e ferramentas de administração, deverão ser mantidos atualizados com correções e/ou novas versões, de modo a preservar a disponibilidade, compatibilidade e funcionalidades do equipamento.').
clause_of('c103_2026_et_00155','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',155,'10.11. Itens de software, como microcódigo, firmware, drivers e ferramentas de administração, deverão ser mantidos atualizados com correções e/ou novas versões, de modo a preservar a disponibilidade, compatibilidade e funcionalidades do equipamento.').
et_source_item('et_ocs_103_2026',155,'10.11').
et_source_location('et_ocs_103_2026',155,pages([39])).
et_specification('et_ocs_103_2026',155,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','10.11. Itens de software, como microcódigo, firmware, drivers e ferramentas de administração, deverão ser mantidos atualizados com correções e/ou novas versões, de modo a preservar a disponibilidade, compatibilidade e funcionalidades do equipamento.').
et_provenance('c103_2026_et_00155','et_ocs_103_2026',paragraphs([155])).
et_provenance_page('c103_2026_et_00155','et_ocs_103_2026',pages([39])).
et_clause_scope('c103_2026_et_00155','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00156','ET 10.12','10.12. Ao final do período de prestação do serviço, o BNDES deverá ter as licenças de uso dos softwares por tempo indeterminado, na última versão disponível na ocasião.').
clause_of('c103_2026_et_00156','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',156,'10.12. Ao final do período de prestação do serviço, o BNDES deverá ter as licenças de uso dos softwares por tempo indeterminado, na última versão disponível na ocasião.').
et_source_item('et_ocs_103_2026',156,'10.12').
et_source_location('et_ocs_103_2026',156,pages([40])).
et_specification('et_ocs_103_2026',156,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','10.12. Ao final do período de prestação do serviço, o BNDES deverá ter as licenças de uso dos softwares por tempo indeterminado, na última versão disponível na ocasião.').
et_provenance('c103_2026_et_00156','et_ocs_103_2026',paragraphs([156])).
et_provenance_page('c103_2026_et_00156','et_ocs_103_2026',pages([40])).
et_clause_scope('c103_2026_et_00156','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00157','ET 10.13','10.13. A Contratada deverá designar um profissional responsável pelo acompanhamento das solicitações de assistência técnica abertas pelo BNDES. Caberá a este profissional supervisionar os técnicos enviados pela Contratada, que forem responsáveis pelo atendimento dos chamados abertos pelo BNDES, ressaltando-se que este mesmo profissional atuará como o preposto perante o BNDES para assuntos relativos à execução dos serviços contratados.').
clause_of('c103_2026_et_00157','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',157,'10.13. A Contratada deverá designar um profissional responsável pelo acompanhamento das solicitações de assistência técnica abertas pelo BNDES. Caberá a este profissional supervisionar os técnicos enviados pela Contratada, que forem responsáveis pelo atendimento dos chamados abertos pelo BNDES, ressaltando-se que este mesmo profissional atuará como o preposto perante o BNDES para assuntos relativos à execução dos serviços contratados.').
et_source_item('et_ocs_103_2026',157,'10.13').
et_source_location('et_ocs_103_2026',157,pages([40])).
et_specification('et_ocs_103_2026',157,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','10.13. A Contratada deverá designar um profissional responsável pelo acompanhamento das solicitações de assistência técnica abertas pelo BNDES. Caberá a este profissional supervisionar os técnicos enviados pela Contratada, que forem responsáveis pelo atendimento dos chamados abertos pelo BNDES, ressaltando-se que este mesmo profissional atuará como o preposto perante o BNDES para assuntos relativos à execução dos serviços contratados.').
et_provenance('c103_2026_et_00157','et_ocs_103_2026',paragraphs([157])).
et_provenance_page('c103_2026_et_00157','et_ocs_103_2026',pages([40])).
et_clause_scope('c103_2026_et_00157','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00158','ET 10.14','10.14. Os serviços deverão ser prestados nas instalações do BNDES (on-site), em regime de 24 horas por 7 dias (24 x 7) para chamados de manutenção, inclusive em feriados e finais de semana.').
clause_of('c103_2026_et_00158','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',158,'10.14. Os serviços deverão ser prestados nas instalações do BNDES (on-site), em regime de 24 horas por 7 dias (24 x 7) para chamados de manutenção, inclusive em feriados e finais de semana.').
et_source_item('et_ocs_103_2026',158,'10.14').
et_source_location('et_ocs_103_2026',158,pages([40])).
et_specification('et_ocs_103_2026',158,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','10.14. Os serviços deverão ser prestados nas instalações do BNDES (on-site), em regime de 24 horas por 7 dias (24 x 7) para chamados de manutenção, inclusive em feriados e finais de semana.').
et_provenance('c103_2026_et_00158','et_ocs_103_2026',paragraphs([158])).
et_provenance_page('c103_2026_et_00158','et_ocs_103_2026',pages([40])).
et_clause_scope('c103_2026_et_00158','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00159','ET 10.15','10.15. Deverá ser disponibilizado pela Contratada um serviço de acionamento automático do suporte (call-home) para todo o equipamento, de forma que sejam enviados alertas automáticos à Contratada em caso de problemas.').
clause_of('c103_2026_et_00159','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',159,'10.15. Deverá ser disponibilizado pela Contratada um serviço de acionamento automático do suporte (call-home) para todo o equipamento, de forma que sejam enviados alertas automáticos à Contratada em caso de problemas.').
et_source_item('et_ocs_103_2026',159,'10.15').
et_source_location('et_ocs_103_2026',159,pages([40])).
et_specification('et_ocs_103_2026',159,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','10.15. Deverá ser disponibilizado pela Contratada um serviço de acionamento automático do suporte (call-home) para todo o equipamento, de forma que sejam enviados alertas automáticos à Contratada em caso de problemas.').
et_provenance('c103_2026_et_00159','et_ocs_103_2026',paragraphs([159])).
et_provenance_page('c103_2026_et_00159','et_ocs_103_2026',pages([40])).
et_clause_scope('c103_2026_et_00159','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00160','ET 10.16','10.16. Esse serviço deverá ser prestado em regime de 24 horas por 7 dias (24 x 7), inclusive em feriados e finais de semana.').
clause_of('c103_2026_et_00160','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',160,'10.16. Esse serviço deverá ser prestado em regime de 24 horas por 7 dias (24 x 7), inclusive em feriados e finais de semana.').
et_source_item('et_ocs_103_2026',160,'10.16').
et_source_location('et_ocs_103_2026',160,pages([40])).
et_specification('et_ocs_103_2026',160,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','10.16. Esse serviço deverá ser prestado em regime de 24 horas por 7 dias (24 x 7), inclusive em feriados e finais de semana.').
et_provenance('c103_2026_et_00160','et_ocs_103_2026',paragraphs([160])).
et_provenance_page('c103_2026_et_00160','et_ocs_103_2026',pages([40])).
et_clause_scope('c103_2026_et_00160','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00161','ET 10.17','10.17. O custo referente ao envio de alertas será de responsabilidade da Contratada.').
clause_of('c103_2026_et_00161','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',161,'10.17. O custo referente ao envio de alertas será de responsabilidade da Contratada.').
et_source_item('et_ocs_103_2026',161,'10.17').
et_source_location('et_ocs_103_2026',161,pages([40])).
et_specification('et_ocs_103_2026',161,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','10.17. O custo referente ao envio de alertas será de responsabilidade da Contratada.').
et_provenance('c103_2026_et_00161','et_ocs_103_2026',paragraphs([161])).
et_provenance_page('c103_2026_et_00161','et_ocs_103_2026',pages([40])).
et_clause_scope('c103_2026_et_00161','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00162','ET 10.18','10.18. O acionamento automático do suporte deve ensejar a abertura de um chamado pela Contratada, que deverá observar os acordos de nível de serviço previstos no item 16.').
clause_of('c103_2026_et_00162','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',162,'10.18. O acionamento automático do suporte deve ensejar a abertura de um chamado pela Contratada, que deverá observar os acordos de nível de serviço previstos no item 16.').
et_source_item('et_ocs_103_2026',162,'10.18').
et_source_location('et_ocs_103_2026',162,pages([40])).
et_specification('et_ocs_103_2026',162,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','10.18. O acionamento automático do suporte deve ensejar a abertura de um chamado pela Contratada, que deverá observar os acordos de nível de serviço previstos no item 16.').
et_provenance('c103_2026_et_00162','et_ocs_103_2026',paragraphs([162])).
et_provenance_page('c103_2026_et_00162','et_ocs_103_2026',pages([40])).
et_clause_scope('c103_2026_et_00162','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00163','ET 10.19','10.19. Ao receber um alerta do serviço de acionamento automático de suporte ou um chamado aberto pelo BNDES, a Contratada deverá providenciar a solução do problema, enviando um técnico ao DC alternativo e/ou ao DC principal.').
clause_of('c103_2026_et_00163','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',163,'10.19. Ao receber um alerta do serviço de acionamento automático de suporte ou um chamado aberto pelo BNDES, a Contratada deverá providenciar a solução do problema, enviando um técnico ao DC alternativo e/ou ao DC principal.').
et_source_item('et_ocs_103_2026',163,'10.19').
et_source_location('et_ocs_103_2026',163,pages([40])).
et_specification('et_ocs_103_2026',163,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','10.19. Ao receber um alerta do serviço de acionamento automático de suporte ou um chamado aberto pelo BNDES, a Contratada deverá providenciar a solução do problema, enviando um técnico ao DC alternativo e/ou ao DC principal.').
et_provenance('c103_2026_et_00163','et_ocs_103_2026',paragraphs([163])).
et_provenance_page('c103_2026_et_00163','et_ocs_103_2026',pages([40])).
et_clause_scope('c103_2026_et_00163','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00164','ET 10.20','10.20. O fechamento de chamados, independentemente de serem originados do acionamento automático de suporte ou da abertura manual pelo BNDES, somente poderá ser realizado mediante aprovação do BNDES.').
clause_of('c103_2026_et_00164','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',164,'10.20. O fechamento de chamados, independentemente de serem originados do acionamento automático de suporte ou da abertura manual pelo BNDES, somente poderá ser realizado mediante aprovação do BNDES.').
et_source_item('et_ocs_103_2026',164,'10.20').
et_source_location('et_ocs_103_2026',164,pages([40])).
et_specification('et_ocs_103_2026',164,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','10.20. O fechamento de chamados, independentemente de serem originados do acionamento automático de suporte ou da abertura manual pelo BNDES, somente poderá ser realizado mediante aprovação do BNDES.').
et_provenance('c103_2026_et_00164','et_ocs_103_2026',paragraphs([164])).
et_provenance_page('c103_2026_et_00164','et_ocs_103_2026',pages([40])).
et_clause_scope('c103_2026_et_00164','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00165','ET 10.21','10.21. O Gestor do Contrato no BNDES poderá, por solicitação da Contratada ou a seu critério (caso ocorram fatos relevantes, intempestivos e supervenientes à abertura dos chamados), suspender temporariamente a apuração dos acordos de nível de serviço.').
clause_of('c103_2026_et_00165','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',165,'10.21. O Gestor do Contrato no BNDES poderá, por solicitação da Contratada ou a seu critério (caso ocorram fatos relevantes, intempestivos e supervenientes à abertura dos chamados), suspender temporariamente a apuração dos acordos de nível de serviço.').
et_source_item('et_ocs_103_2026',165,'10.21').
et_source_location('et_ocs_103_2026',165,pages([40])).
et_specification('et_ocs_103_2026',165,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','10.21. O Gestor do Contrato no BNDES poderá, por solicitação da Contratada ou a seu critério (caso ocorram fatos relevantes, intempestivos e supervenientes à abertura dos chamados), suspender temporariamente a apuração dos acordos de nível de serviço.').
et_provenance('c103_2026_et_00165','et_ocs_103_2026',paragraphs([165])).
et_provenance_page('c103_2026_et_00165','et_ocs_103_2026',pages([40])).
et_clause_scope('c103_2026_et_00165','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00166','ET 10.22','10.22. O prazo de resolução para chamados técnicos, acionados pelo call-home ou pelo BNDES, a eventos de indisponibilidade ou manutenção deverá obedecer aos acordos de nível de serviço definidos no item 16 .').
clause_of('c103_2026_et_00166','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',166,'10.22. O prazo de resolução para chamados técnicos, acionados pelo call-home ou pelo BNDES, a eventos de indisponibilidade ou manutenção deverá obedecer aos acordos de nível de serviço definidos no item 16 .').
et_source_item('et_ocs_103_2026',166,'10.22').
et_source_location('et_ocs_103_2026',166,pages([40])).
et_specification('et_ocs_103_2026',166,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','10.22. O prazo de resolução para chamados técnicos, acionados pelo call-home ou pelo BNDES, a eventos de indisponibilidade ou manutenção deverá obedecer aos acordos de nível de serviço definidos no item 16 .').
et_provenance('c103_2026_et_00166','et_ocs_103_2026',paragraphs([166])).
et_provenance_page('c103_2026_et_00166','et_ocs_103_2026',pages([40])).
et_clause_scope('c103_2026_et_00166','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00167','ET 10.23','10.23. A contagem do tempo de solução será iniciada no momento da comunicação do problema através de um chamado, registrado pelo BNDES ou pelo call-home, findando-se no instante de resolução do problema. O estabelecimento do instante de resolução do problema é realizado pelo BNDES após análise do relatório do técnico que realizar a intervenção no equipamento.').
clause_of('c103_2026_et_00167','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',167,'10.23. A contagem do tempo de solução será iniciada no momento da comunicação do problema através de um chamado, registrado pelo BNDES ou pelo call-home, findando-se no instante de resolução do problema. O estabelecimento do instante de resolução do problema é realizado pelo BNDES após análise do relatório do técnico que realizar a intervenção no equipamento.').
et_source_item('et_ocs_103_2026',167,'10.23').
et_source_location('et_ocs_103_2026',167,pages([41])).
et_specification('et_ocs_103_2026',167,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','10.23. A contagem do tempo de solução será iniciada no momento da comunicação do problema através de um chamado, registrado pelo BNDES ou pelo call-home, findando-se no instante de resolução do problema. O estabelecimento do instante de resolução do problema é realizado pelo BNDES após análise do relatório do técnico que realizar a intervenção no equipamento.').
et_provenance('c103_2026_et_00167','et_ocs_103_2026',paragraphs([167])).
et_provenance_page('c103_2026_et_00167','et_ocs_103_2026',pages([41])).
et_clause_scope('c103_2026_et_00167','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00168','ET 10.24','10.24. O intervalo de tempo entre a chegada do técnico ao BNDES e a liberação do equipamento para manutenção não será contabilizado no tempo total de solução do chamado.').
clause_of('c103_2026_et_00168','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',168,'10.24. O intervalo de tempo entre a chegada do técnico ao BNDES e a liberação do equipamento para manutenção não será contabilizado no tempo total de solução do chamado.').
et_source_item('et_ocs_103_2026',168,'10.24').
et_source_location('et_ocs_103_2026',168,pages([41])).
et_specification('et_ocs_103_2026',168,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','10.24. O intervalo de tempo entre a chegada do técnico ao BNDES e a liberação do equipamento para manutenção não será contabilizado no tempo total de solução do chamado.').
et_provenance('c103_2026_et_00168','et_ocs_103_2026',paragraphs([168])).
et_provenance_page('c103_2026_et_00168','et_ocs_103_2026',pages([41])).
et_clause_scope('c103_2026_et_00168','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00169','ET 10.25','10.25. Os prazos de solução são estabelecidos de acordo com a severidade do problema. As severidades e suas descrições são estabelecidas na tabela constante do item 16. Caso o evento não seja contemplado nas descrições da referida tabela, ficará a cargo do BNDES o estabelecimento da severidade associada ao evento.').
clause_of('c103_2026_et_00169','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',169,'10.25. Os prazos de solução são estabelecidos de acordo com a severidade do problema. As severidades e suas descrições são estabelecidas na tabela constante do item 16. Caso o evento não seja contemplado nas descrições da referida tabela, ficará a cargo do BNDES o estabelecimento da severidade associada ao evento.').
et_source_item('et_ocs_103_2026',169,'10.25').
et_source_location('et_ocs_103_2026',169,pages([41])).
et_specification('et_ocs_103_2026',169,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','10.25. Os prazos de solução são estabelecidos de acordo com a severidade do problema. As severidades e suas descrições são estabelecidas na tabela constante do item 16. Caso o evento não seja contemplado nas descrições da referida tabela, ficará a cargo do BNDES o estabelecimento da severidade associada ao evento.').
et_provenance('c103_2026_et_00169','et_ocs_103_2026',paragraphs([169])).
et_provenance_page('c103_2026_et_00169','et_ocs_103_2026',pages([41])).
et_clause_scope('c103_2026_et_00169','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00170','ET 10.26','10.26. As manutenções corretiva e preventiva deverão conservar o equipamento em condições normais de funcionamento, bem como restaurar estas condições em caso de falhas, compreendendo: reparo e prevenção de quebras ou defeitos, regulagens, ajustes mecânicos e eletrônicos, lubrificações, limpeza interna, teste geral de operação, substituição de peças defeituosas, gastas ou quebradas pelo uso normal e correção/atualização de componentes de software.').
clause_of('c103_2026_et_00170','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',170,'10.26. As manutenções corretiva e preventiva deverão conservar o equipamento em condições normais de funcionamento, bem como restaurar estas condições em caso de falhas, compreendendo: reparo e prevenção de quebras ou defeitos, regulagens, ajustes mecânicos e eletrônicos, lubrificações, limpeza interna, teste geral de operação, substituição de peças defeituosas, gastas ou quebradas pelo uso normal e correção/atualização de componentes de software.').
et_source_item('et_ocs_103_2026',170,'10.26').
et_source_location('et_ocs_103_2026',170,pages([41])).
et_specification('et_ocs_103_2026',170,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','10.26. As manutenções corretiva e preventiva deverão conservar o equipamento em condições normais de funcionamento, bem como restaurar estas condições em caso de falhas, compreendendo: reparo e prevenção de quebras ou defeitos, regulagens, ajustes mecânicos e eletrônicos, lubrificações, limpeza interna, teste geral de operação, substituição de peças defeituosas, gastas ou quebradas pelo uso normal e correção/atualização de componentes de software.').
et_provenance('c103_2026_et_00170','et_ocs_103_2026',paragraphs([170])).
et_provenance_page('c103_2026_et_00170','et_ocs_103_2026',pages([41])).
et_clause_scope('c103_2026_et_00170','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00171','ET 10.27','10.27. Considera-se manutenção preventiva o serviço de manutenção previamente agendado com o BNDES e prestado antes que o equipamento se torne indisponível ou tenha seu desempenho significativamente reduzido.').
clause_of('c103_2026_et_00171','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',171,'10.27. Considera-se manutenção preventiva o serviço de manutenção previamente agendado com o BNDES e prestado antes que o equipamento se torne indisponível ou tenha seu desempenho significativamente reduzido.').
et_source_item('et_ocs_103_2026',171,'10.27').
et_source_location('et_ocs_103_2026',171,pages([41])).
et_specification('et_ocs_103_2026',171,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','10.27. Considera-se manutenção preventiva o serviço de manutenção previamente agendado com o BNDES e prestado antes que o equipamento se torne indisponível ou tenha seu desempenho significativamente reduzido.').
et_provenance('c103_2026_et_00171','et_ocs_103_2026',paragraphs([171])).
et_provenance_page('c103_2026_et_00171','et_ocs_103_2026',pages([41])).
et_clause_scope('c103_2026_et_00171','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00172','ET 10.28','10.28. Considera-se manutenção corretiva o serviço de manutenção prestado após abertura de chamado pelo BNDES e quando o equipamento se torna indisponível ou tem seu desempenho significativamente reduzido.').
clause_of('c103_2026_et_00172','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',172,'10.28. Considera-se manutenção corretiva o serviço de manutenção prestado após abertura de chamado pelo BNDES e quando o equipamento se torna indisponível ou tem seu desempenho significativamente reduzido.').
et_source_item('et_ocs_103_2026',172,'10.28').
et_source_location('et_ocs_103_2026',172,pages([41])).
et_specification('et_ocs_103_2026',172,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','10.28. Considera-se manutenção corretiva o serviço de manutenção prestado após abertura de chamado pelo BNDES e quando o equipamento se torna indisponível ou tem seu desempenho significativamente reduzido.').
et_provenance('c103_2026_et_00172','et_ocs_103_2026',paragraphs([172])).
et_provenance_page('c103_2026_et_00172','et_ocs_103_2026',pages([41])).
et_clause_scope('c103_2026_et_00172','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00173','ET 10.29','10.29. A manutenção preventiva do equipamento deverá ser realizada de acordo com os manuais técnicos e recomendações do fabricante, em dias e horários previamente agendados pelo BNDES, podendo ocorrer em fins de semana e feriados. Serviços que demandarem interrupção no funcionamento do equipamento deverão ser agendados com antecedência mínima de 72 (setenta e duas) horas.').
clause_of('c103_2026_et_00173','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',173,'10.29. A manutenção preventiva do equipamento deverá ser realizada de acordo com os manuais técnicos e recomendações do fabricante, em dias e horários previamente agendados pelo BNDES, podendo ocorrer em fins de semana e feriados. Serviços que demandarem interrupção no funcionamento do equipamento deverão ser agendados com antecedência mínima de 72 (setenta e duas) horas.').
et_source_item('et_ocs_103_2026',173,'10.29').
et_source_location('et_ocs_103_2026',173,pages([41])).
et_specification('et_ocs_103_2026',173,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','10.29. A manutenção preventiva do equipamento deverá ser realizada de acordo com os manuais técnicos e recomendações do fabricante, em dias e horários previamente agendados pelo BNDES, podendo ocorrer em fins de semana e feriados. Serviços que demandarem interrupção no funcionamento do equipamento deverão ser agendados com antecedência mínima de 72 (setenta e duas) horas.').
et_provenance('c103_2026_et_00173','et_ocs_103_2026',paragraphs([173])).
et_provenance_page('c103_2026_et_00173','et_ocs_103_2026',pages([41])).
et_clause_scope('c103_2026_et_00173','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00174','ET 10.30','10.30. Componentes de hardware que apresentarem defeitos, vício de origem ou de projeto deverão ser substituídos.').
clause_of('c103_2026_et_00174','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',174,'10.30. Componentes de hardware que apresentarem defeitos, vício de origem ou de projeto deverão ser substituídos.').
et_source_item('et_ocs_103_2026',174,'10.30').
et_source_location('et_ocs_103_2026',174,pages([41])).
et_specification('et_ocs_103_2026',174,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','10.30. Componentes de hardware que apresentarem defeitos, vício de origem ou de projeto deverão ser substituídos.').
et_provenance('c103_2026_et_00174','et_ocs_103_2026',paragraphs([174])).
et_provenance_page('c103_2026_et_00174','et_ocs_103_2026',pages([41])).
et_clause_scope('c103_2026_et_00174','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00175','ET 10.31','10.31. As peças e componentes deverão ser providenciados pela Contratada. Despesas referentes às peças de substituição, incluindo transporte, impostos, seguros e quaisquer outras, serão de responsabilidade da Contratada.').
clause_of('c103_2026_et_00175','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',175,'10.31. As peças e componentes deverão ser providenciados pela Contratada. Despesas referentes às peças de substituição, incluindo transporte, impostos, seguros e quaisquer outras, serão de responsabilidade da Contratada.').
et_source_item('et_ocs_103_2026',175,'10.31').
et_source_location('et_ocs_103_2026',175,pages([41])).
et_specification('et_ocs_103_2026',175,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','10.31. As peças e componentes deverão ser providenciados pela Contratada. Despesas referentes às peças de substituição, incluindo transporte, impostos, seguros e quaisquer outras, serão de responsabilidade da Contratada.').
et_provenance('c103_2026_et_00175','et_ocs_103_2026',paragraphs([175])).
et_provenance_page('c103_2026_et_00175','et_ocs_103_2026',pages([41])).
et_clause_scope('c103_2026_et_00175','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00176','ET 10.32','10.32. Todas as peças ou componentes utilizados ou substituídos nos reparos deverão ser originais do fabricante, novos e possuir, no mínimo, o mesmo desempenho e as mesmas garantias daqueles originalmente fornecidos.').
clause_of('c103_2026_et_00176','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',176,'10.32. Todas as peças ou componentes utilizados ou substituídos nos reparos deverão ser originais do fabricante, novos e possuir, no mínimo, o mesmo desempenho e as mesmas garantias daqueles originalmente fornecidos.').
et_source_item('et_ocs_103_2026',176,'10.32').
et_source_location('et_ocs_103_2026',176,pages([42])).
et_specification('et_ocs_103_2026',176,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','10.32. Todas as peças ou componentes utilizados ou substituídos nos reparos deverão ser originais do fabricante, novos e possuir, no mínimo, o mesmo desempenho e as mesmas garantias daqueles originalmente fornecidos.').
et_provenance('c103_2026_et_00176','et_ocs_103_2026',paragraphs([176])).
et_provenance_page('c103_2026_et_00176','et_ocs_103_2026',pages([42])).
et_clause_scope('c103_2026_et_00176','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00177','ET 10.33','10.33. No caso de descontinuidade do modelo de peça a ser trocada, a Contratada deverá efetuar a reposição por outra de modelo compatível com os demais elementos do subsistema de virtualização de fitas, e que possua especificações técnicas iguais ou superiores às daquelas descontinuadas.').
clause_of('c103_2026_et_00177','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',177,'10.33. No caso de descontinuidade do modelo de peça a ser trocada, a Contratada deverá efetuar a reposição por outra de modelo compatível com os demais elementos do subsistema de virtualização de fitas, e que possua especificações técnicas iguais ou superiores às daquelas descontinuadas.').
et_source_item('et_ocs_103_2026',177,'10.33').
et_source_location('et_ocs_103_2026',177,pages([42])).
et_specification('et_ocs_103_2026',177,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','10.33. No caso de descontinuidade do modelo de peça a ser trocada, a Contratada deverá efetuar a reposição por outra de modelo compatível com os demais elementos do subsistema de virtualização de fitas, e que possua especificações técnicas iguais ou superiores às daquelas descontinuadas.').
et_provenance('c103_2026_et_00177','et_ocs_103_2026',paragraphs([177])).
et_provenance_page('c103_2026_et_00177','et_ocs_103_2026',pages([42])).
et_clause_scope('c103_2026_et_00177','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00178','ET 10.34','10.34. O tempo para o recebimento das peças de reposição não será expurgado do tempo de paralisação.').
clause_of('c103_2026_et_00178','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',178,'10.34. O tempo para o recebimento das peças de reposição não será expurgado do tempo de paralisação.').
et_source_item('et_ocs_103_2026',178,'10.34').
et_source_location('et_ocs_103_2026',178,pages([42])).
et_specification('et_ocs_103_2026',178,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','10.34. O tempo para o recebimento das peças de reposição não será expurgado do tempo de paralisação.').
et_provenance('c103_2026_et_00178','et_ocs_103_2026',paragraphs([178])).
et_provenance_page('c103_2026_et_00178','et_ocs_103_2026',pages([42])).
et_clause_scope('c103_2026_et_00178','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00179','ET 10.35','10.35. A Contratada deverá enviar para o Gestor do Contrato no BNDES, mensalmente (até o quinto dia útil do mês subsequente) um relatório dos chamados abertos no mês. O relatório deve conter, minimamente, as seguintes informações para cada chamado aberto no mês:').
clause_of('c103_2026_et_00179','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',179,'10.35. A Contratada deverá enviar para o Gestor do Contrato no BNDES, mensalmente (até o quinto dia útil do mês subsequente) um relatório dos chamados abertos no mês. O relatório deve conter, minimamente, as seguintes informações para cada chamado aberto no mês:').
et_source_item('et_ocs_103_2026',179,'10.35').
et_source_location('et_ocs_103_2026',179,pages([42])).
et_specification('et_ocs_103_2026',179,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','10.35. A Contratada deverá enviar para o Gestor do Contrato no BNDES, mensalmente (até o quinto dia útil do mês subsequente) um relatório dos chamados abertos no mês. O relatório deve conter, minimamente, as seguintes informações para cada chamado aberto no mês:').
et_provenance('c103_2026_et_00179','et_ocs_103_2026',paragraphs([179])).
et_provenance_page('c103_2026_et_00179','et_ocs_103_2026',pages([42])).
et_clause_scope('c103_2026_et_00179','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00180','ET 10.35.1','10.35.1. Número (identificador);').
clause_of('c103_2026_et_00180','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',180,'10.35.1. Número (identificador);').
et_source_item('et_ocs_103_2026',180,'10.35.1').
et_source_location('et_ocs_103_2026',180,pages([42])).
et_specification('et_ocs_103_2026',180,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','10.35.1. Número (identificador);').
et_provenance('c103_2026_et_00180','et_ocs_103_2026',paragraphs([180])).
et_provenance_page('c103_2026_et_00180','et_ocs_103_2026',pages([42])).
et_clause_scope('c103_2026_et_00180','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00181','ET 10.35.2','10.35.2. Severidade;').
clause_of('c103_2026_et_00181','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',181,'10.35.2. Severidade;').
et_source_item('et_ocs_103_2026',181,'10.35.2').
et_source_location('et_ocs_103_2026',181,pages([42])).
et_specification('et_ocs_103_2026',181,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','10.35.2. Severidade;').
et_provenance('c103_2026_et_00181','et_ocs_103_2026',paragraphs([181])).
et_provenance_page('c103_2026_et_00181','et_ocs_103_2026',pages([42])).
et_clause_scope('c103_2026_et_00181','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00182','ET 10.35.3','10.35.3. Descrição do problema identificado ou da demanda que ocasionou a abertura;').
clause_of('c103_2026_et_00182','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',182,'10.35.3. Descrição do problema identificado ou da demanda que ocasionou a abertura;').
et_source_item('et_ocs_103_2026',182,'10.35.3').
et_source_location('et_ocs_103_2026',182,pages([42])).
et_specification('et_ocs_103_2026',182,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','10.35.3. Descrição do problema identificado ou da demanda que ocasionou a abertura;').
et_provenance('c103_2026_et_00182','et_ocs_103_2026',paragraphs([182])).
et_provenance_page('c103_2026_et_00182','et_ocs_103_2026',pages([42])).
et_clause_scope('c103_2026_et_00182','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00183','ET 10.35.4','10.35.4. Datas e horas de abertura e fechamento;').
clause_of('c103_2026_et_00183','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',183,'10.35.4. Datas e horas de abertura e fechamento;').
et_source_item('et_ocs_103_2026',183,'10.35.4').
et_source_location('et_ocs_103_2026',183,pages([42])).
et_specification('et_ocs_103_2026',183,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','10.35.4. Datas e horas de abertura e fechamento;').
et_provenance('c103_2026_et_00183','et_ocs_103_2026',paragraphs([183])).
et_provenance_page('c103_2026_et_00183','et_ocs_103_2026',pages([42])).
et_clause_scope('c103_2026_et_00183','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00184','ET 10.35.5','10.35.5. Tempo de duração do chamado;').
clause_of('c103_2026_et_00184','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',184,'10.35.5. Tempo de duração do chamado;').
et_source_item('et_ocs_103_2026',184,'10.35.5').
et_source_location('et_ocs_103_2026',184,pages([42])).
et_specification('et_ocs_103_2026',184,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','10.35.5. Tempo de duração do chamado;').
et_provenance('c103_2026_et_00184','et_ocs_103_2026',paragraphs([184])).
et_provenance_page('c103_2026_et_00184','et_ocs_103_2026',pages([42])).
et_clause_scope('c103_2026_et_00184','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00185','ET 10.35.6','10.35.6. Indicação se o chamado violou os acordos de nível de serviço previstos em Contrato e, em caso afirmativo, em quanto tempo;').
clause_of('c103_2026_et_00185','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',185,'10.35.6. Indicação se o chamado violou os acordos de nível de serviço previstos em Contrato e, em caso afirmativo, em quanto tempo;').
et_source_item('et_ocs_103_2026',185,'10.35.6').
et_source_location('et_ocs_103_2026',185,pages([42])).
et_specification('et_ocs_103_2026',185,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','10.35.6. Indicação se o chamado violou os acordos de nível de serviço previstos em Contrato e, em caso afirmativo, em quanto tempo;').
et_provenance('c103_2026_et_00185','et_ocs_103_2026',paragraphs([185])).
et_provenance_page('c103_2026_et_00185','et_ocs_103_2026',pages([42])).
et_clause_scope('c103_2026_et_00185','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00186','ET 10.35.7','10.35.7. Descrição das ações tomadas pela Contratada para a resolução.').
clause_of('c103_2026_et_00186','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',186,'10.35.7. Descrição das ações tomadas pela Contratada para a resolução.').
et_source_item('et_ocs_103_2026',186,'10.35.7').
et_source_location('et_ocs_103_2026',186,pages([42])).
et_specification('et_ocs_103_2026',186,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','10.35.7. Descrição das ações tomadas pela Contratada para a resolução.').
et_provenance('c103_2026_et_00186','et_ocs_103_2026',paragraphs([186])).
et_provenance_page('c103_2026_et_00186','et_ocs_103_2026',pages([42])).
et_clause_scope('c103_2026_et_00186','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00187','ET 10.36','10.36. A Contratada deverá providenciar a atualização periódica do firmware (microcódigo) do equipamento, de forma a garantir o seu perfeito funcionamento. Este processo deverá ser feito pela Contratada (de forma local ou remota) e poderá ser solicitada pelo BNDES desde que a Contratada disponibilize ferramenta apropriada com a devida documentação. Devem estar inclusos todos os custos para a atualização periódica de firmware.').
clause_of('c103_2026_et_00187','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',187,'10.36. A Contratada deverá providenciar a atualização periódica do firmware (microcódigo) do equipamento, de forma a garantir o seu perfeito funcionamento. Este processo deverá ser feito pela Contratada (de forma local ou remota) e poderá ser solicitada pelo BNDES desde que a Contratada disponibilize ferramenta apropriada com a devida documentação. Devem estar inclusos todos os custos para a atualização periódica de firmware.').
et_source_item('et_ocs_103_2026',187,'10.36').
et_source_location('et_ocs_103_2026',187,pages([42])).
et_specification('et_ocs_103_2026',187,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','10.36. A Contratada deverá providenciar a atualização periódica do firmware (microcódigo) do equipamento, de forma a garantir o seu perfeito funcionamento. Este processo deverá ser feito pela Contratada (de forma local ou remota) e poderá ser solicitada pelo BNDES desde que a Contratada disponibilize ferramenta apropriada com a devida documentação. Devem estar inclusos todos os custos para a atualização periódica de firmware.').
et_provenance('c103_2026_et_00187','et_ocs_103_2026',paragraphs([187])).
et_provenance_page('c103_2026_et_00187','et_ocs_103_2026',pages([42])).
et_clause_scope('c103_2026_et_00187','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00188','ET 11','11. ALTERAÇÃO DO MODO DE EXPORTAÇÃO DE DADOS').
clause_of('c103_2026_et_00188','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',188,'11. ALTERAÇÃO DO MODO DE EXPORTAÇÃO DE DADOS').
et_source_item('et_ocs_103_2026',188,'11').
et_source_location('et_ocs_103_2026',188,pages([43])).
et_specification('et_ocs_103_2026',188,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','11. ALTERAÇÃO DO MODO DE EXPORTAÇÃO DE DADOS').
et_provenance('c103_2026_et_00188','et_ocs_103_2026',paragraphs([188])).
et_provenance_page('c103_2026_et_00188','et_ocs_103_2026',pages([43])).
et_clause_scope('c103_2026_et_00188','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00189','ET 11.1','11.1. Trata-se de um serviço opcional que poderá ser solicitado pelo BNDES durante a vigência do contrato para a alteração do modo de exportação de dados.').
clause_of('c103_2026_et_00189','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',189,'11.1. Trata-se de um serviço opcional que poderá ser solicitado pelo BNDES durante a vigência do contrato para a alteração do modo de exportação de dados.').
et_source_item('et_ocs_103_2026',189,'11.1').
et_source_location('et_ocs_103_2026',189,pages([43])).
et_specification('et_ocs_103_2026',189,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','11.1. Trata-se de um serviço opcional que poderá ser solicitado pelo BNDES durante a vigência do contrato para a alteração do modo de exportação de dados.').
et_provenance('c103_2026_et_00189','et_ocs_103_2026',paragraphs([189])).
et_provenance_page('c103_2026_et_00189','et_ocs_103_2026',pages([43])).
et_clause_scope('c103_2026_et_00189','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00190','ET 11.2','11.2. Poderá ser solicitado a configuração de, e para, qualquer um dos modos de exportação de dados, conforme descrito a seguir:').
clause_of('c103_2026_et_00190','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',190,'11.2. Poderá ser solicitado a configuração de, e para, qualquer um dos modos de exportação de dados, conforme descrito a seguir:').
et_source_item('et_ocs_103_2026',190,'11.2').
et_source_location('et_ocs_103_2026',190,pages([43])).
et_specification('et_ocs_103_2026',190,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','11.2. Poderá ser solicitado a configuração de, e para, qualquer um dos modos de exportação de dados, conforme descrito a seguir:').
et_provenance('c103_2026_et_00190','et_ocs_103_2026',paragraphs([190])).
et_provenance_page('c103_2026_et_00190','et_ocs_103_2026',pages([43])).
et_clause_scope('c103_2026_et_00190','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00191','ET 11.2.1','11.2.1. Fitoteca: a exportação de dados será realizada utilizando a fitoteca utilizando o processo de Copy Export;').
clause_of('c103_2026_et_00191','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',191,'11.2.1. Fitoteca: a exportação de dados será realizada utilizando a fitoteca utilizando o processo de Copy Export;').
et_source_item('et_ocs_103_2026',191,'11.2.1').
et_source_location('et_ocs_103_2026',191,pages([43])).
et_specification('et_ocs_103_2026',191,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','11.2.1. Fitoteca: a exportação de dados será realizada utilizando a fitoteca utilizando o processo de Copy Export;').
et_provenance('c103_2026_et_00191','et_ocs_103_2026',paragraphs([191])).
et_provenance_page('c103_2026_et_00191','et_ocs_103_2026',pages([43])).
et_clause_scope('c103_2026_et_00191','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00192','ET 11.2.2','11.2.2. COS: a exportação de dados será realizada utilizando equipamento compatível de Cloud Export;').
clause_of('c103_2026_et_00192','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',192,'11.2.2. COS: a exportação de dados será realizada utilizando equipamento compatível de Cloud Export;').
et_source_item('et_ocs_103_2026',192,'11.2.2').
et_source_location('et_ocs_103_2026',192,pages([43])).
et_specification('et_ocs_103_2026',192,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','11.2.2. COS: a exportação de dados será realizada utilizando equipamento compatível de Cloud Export;').
et_provenance('c103_2026_et_00192','et_ocs_103_2026',paragraphs([192])).
et_provenance_page('c103_2026_et_00192','et_ocs_103_2026',pages([43])).
et_clause_scope('c103_2026_et_00192','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00193','ET 11.2.3','11.2.3. Armazenamento em nuvem: a exportação de dados será realizada utilizando armazenamento de objeto em nuvem pública ou privada.').
clause_of('c103_2026_et_00193','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',193,'11.2.3. Armazenamento em nuvem: a exportação de dados será realizada utilizando armazenamento de objeto em nuvem pública ou privada.').
et_source_item('et_ocs_103_2026',193,'11.2.3').
et_source_location('et_ocs_103_2026',193,pages([43])).
et_specification('et_ocs_103_2026',193,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','11.2.3. Armazenamento em nuvem: a exportação de dados será realizada utilizando armazenamento de objeto em nuvem pública ou privada.').
et_provenance('c103_2026_et_00193','et_ocs_103_2026',paragraphs([193])).
et_provenance_page('c103_2026_et_00193','et_ocs_103_2026',pages([43])).
et_clause_scope('c103_2026_et_00193','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00194','ET 11.3','11.3. O pagamento somente será efetuado caso o serviço seja demandado pelo BNDES.').
clause_of('c103_2026_et_00194','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',194,'11.3. O pagamento somente será efetuado caso o serviço seja demandado pelo BNDES.').
et_source_item('et_ocs_103_2026',194,'11.3').
et_source_location('et_ocs_103_2026',194,pages([43])).
et_specification('et_ocs_103_2026',194,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','11.3. O pagamento somente será efetuado caso o serviço seja demandado pelo BNDES.').
et_provenance('c103_2026_et_00194','et_ocs_103_2026',paragraphs([194])).
et_provenance_page('c103_2026_et_00194','et_ocs_103_2026',pages([43])).
et_clause_scope('c103_2026_et_00194','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00195','ET 11.4','11.4. O serviço deverá incluir todas as atividades para a conclusão da alteração, o que inclui no mínimo:').
clause_of('c103_2026_et_00195','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',195,'11.4. O serviço deverá incluir todas as atividades para a conclusão da alteração, o que inclui no mínimo:').
et_source_item('et_ocs_103_2026',195,'11.4').
et_source_location('et_ocs_103_2026',195,pages([43])).
et_specification('et_ocs_103_2026',195,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','11.4. O serviço deverá incluir todas as atividades para a conclusão da alteração, o que inclui no mínimo:').
et_provenance('c103_2026_et_00195','et_ocs_103_2026',paragraphs([195])).
et_provenance_page('c103_2026_et_00195','et_ocs_103_2026',pages([43])).
et_clause_scope('c103_2026_et_00195','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00196','ET 11.4.1','11.4.1. Preparação da atividade para a substituição do modo de exportação vigente;').
clause_of('c103_2026_et_00196','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',196,'11.4.1. Preparação da atividade para a substituição do modo de exportação vigente;').
et_source_item('et_ocs_103_2026',196,'11.4.1').
et_source_location('et_ocs_103_2026',196,pages([43])).
et_specification('et_ocs_103_2026',196,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','11.4.1. Preparação da atividade para a substituição do modo de exportação vigente;').
et_provenance('c103_2026_et_00196','et_ocs_103_2026',paragraphs([196])).
et_provenance_page('c103_2026_et_00196','et_ocs_103_2026',pages([43])).
et_clause_scope('c103_2026_et_00196','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00197','ET 11.4.2','11.4.2. Execução dos testes de validação da mudança;').
clause_of('c103_2026_et_00197','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',197,'11.4.2. Execução dos testes de validação da mudança;').
et_source_item('et_ocs_103_2026',197,'11.4.2').
et_source_location('et_ocs_103_2026',197,pages([43])).
et_specification('et_ocs_103_2026',197,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','11.4.2. Execução dos testes de validação da mudança;').
et_provenance('c103_2026_et_00197','et_ocs_103_2026',paragraphs([197])).
et_provenance_page('c103_2026_et_00197','et_ocs_103_2026',pages([43])).
et_clause_scope('c103_2026_et_00197','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00198','ET 11.4.3','11.4.3. Execução e validação da exportação dos dados;').
clause_of('c103_2026_et_00198','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',198,'11.4.3. Execução e validação da exportação dos dados;').
et_source_item('et_ocs_103_2026',198,'11.4.3').
et_source_location('et_ocs_103_2026',198,pages([43])).
et_specification('et_ocs_103_2026',198,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','11.4.3. Execução e validação da exportação dos dados;').
et_provenance('c103_2026_et_00198','et_ocs_103_2026',paragraphs([198])).
et_provenance_page('c103_2026_et_00198','et_ocs_103_2026',pages([43])).
et_clause_scope('c103_2026_et_00198','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00199','ET 11.4.4','11.4.4. Garantia que não haverá perda de dados no procedimento;').
clause_of('c103_2026_et_00199','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',199,'11.4.4. Garantia que não haverá perda de dados no procedimento;').
et_source_item('et_ocs_103_2026',199,'11.4.4').
et_source_location('et_ocs_103_2026',199,pages([43])).
et_specification('et_ocs_103_2026',199,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','11.4.4. Garantia que não haverá perda de dados no procedimento;').
et_provenance('c103_2026_et_00199','et_ocs_103_2026',paragraphs([199])).
et_provenance_page('c103_2026_et_00199','et_ocs_103_2026',pages([43])).
et_clause_scope('c103_2026_et_00199','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00200','ET 11.5','11.5. Após concluída a alteração, o BNDES emitirá o Termo de Recebimento Definitivo da Alteração do Modo de Exportação de Dados.').
clause_of('c103_2026_et_00200','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',200,'11.5. Após concluída a alteração, o BNDES emitirá o Termo de Recebimento Definitivo da Alteração do Modo de Exportação de Dados.').
et_source_item('et_ocs_103_2026',200,'11.5').
et_source_location('et_ocs_103_2026',200,pages([43])).
et_specification('et_ocs_103_2026',200,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','11.5. Após concluída a alteração, o BNDES emitirá o Termo de Recebimento Definitivo da Alteração do Modo de Exportação de Dados.').
et_provenance('c103_2026_et_00200','et_ocs_103_2026',paragraphs([200])).
et_provenance_page('c103_2026_et_00200','et_ocs_103_2026',pages([43])).
et_clause_scope('c103_2026_et_00200','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00201','ET 12','12. SERVIÇO DE ARMAZENAMENTO EM NUVEM').
clause_of('c103_2026_et_00201','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',201,'12. SERVIÇO DE ARMAZENAMENTO EM NUVEM').
et_source_item('et_ocs_103_2026',201,'12').
et_source_location('et_ocs_103_2026',201,pages([43])).
et_specification('et_ocs_103_2026',201,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','12. SERVIÇO DE ARMAZENAMENTO EM NUVEM').
et_provenance('c103_2026_et_00201','et_ocs_103_2026',paragraphs([201])).
et_provenance_page('c103_2026_et_00201','et_ocs_103_2026',pages([43])).
et_clause_scope('c103_2026_et_00201','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00202','ET 12.1','12.1. O serviço de armazenamento em nuvem vigerá pelo prazo de 36 (trinta e seis) meses, com o pagamento condicionado à efetiva prestação do serviço.').
clause_of('c103_2026_et_00202','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',202,'12.1. O serviço de armazenamento em nuvem vigerá pelo prazo de 36 (trinta e seis) meses, com o pagamento condicionado à efetiva prestação do serviço.').
et_source_item('et_ocs_103_2026',202,'12.1').
et_source_location('et_ocs_103_2026',202,pages([43])).
et_specification('et_ocs_103_2026',202,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','12.1. O serviço de armazenamento em nuvem vigerá pelo prazo de 36 (trinta e seis) meses, com o pagamento condicionado à efetiva prestação do serviço.').
et_provenance('c103_2026_et_00202','et_ocs_103_2026',paragraphs([202])).
et_provenance_page('c103_2026_et_00202','et_ocs_103_2026',pages([43])).
et_clause_scope('c103_2026_et_00202','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00203','ET 12.2','12.2. A prestação do serviço de armazenamento em nuvem se iniciará sob demanda do BNDES, através de solicitação enviada pelo gestor do contrato ou pelo fiscal do contrato.').
clause_of('c103_2026_et_00203','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',203,'12.2. A prestação do serviço de armazenamento em nuvem se iniciará sob demanda do BNDES, através de solicitação enviada pelo gestor do contrato ou pelo fiscal do contrato.').
et_source_item('et_ocs_103_2026',203,'12.2').
et_source_location('et_ocs_103_2026',203,pages([43])).
et_specification('et_ocs_103_2026',203,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','12.2. A prestação do serviço de armazenamento em nuvem se iniciará sob demanda do BNDES, através de solicitação enviada pelo gestor do contrato ou pelo fiscal do contrato.').
et_provenance('c103_2026_et_00203','et_ocs_103_2026',paragraphs([203])).
et_provenance_page('c103_2026_et_00203','et_ocs_103_2026',pages([43])).
et_clause_scope('c103_2026_et_00203','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00204','ET 12.3','12.3. A prestação do serviço de armazenamento em nuvem poderá ser interrompida a qualquer momento durante a vigência do contrato, através de solicitação enviada').
clause_of('c103_2026_et_00204','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',204,'12.3. A prestação do serviço de armazenamento em nuvem poderá ser interrompida a qualquer momento durante a vigência do contrato, através de solicitação enviada').
et_source_item('et_ocs_103_2026',204,'12.3').
et_source_location('et_ocs_103_2026',204,pages([43])).
et_specification('et_ocs_103_2026',204,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','12.3. A prestação do serviço de armazenamento em nuvem poderá ser interrompida a qualquer momento durante a vigência do contrato, através de solicitação enviada').
et_provenance('c103_2026_et_00204','et_ocs_103_2026',paragraphs([204])).
et_provenance_page('c103_2026_et_00204','et_ocs_103_2026',pages([43])).
et_clause_scope('c103_2026_et_00204','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00205','ET 12.3','pelo gestor do contrato ou pelo fiscal do contrato com o prazo mínimo de 30 dias de antecedência, sem qualquer ônus ao BNDES.').
clause_of('c103_2026_et_00205','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',205,'pelo gestor do contrato ou pelo fiscal do contrato com o prazo mínimo de 30 dias de antecedência, sem qualquer ônus ao BNDES.').
et_source_item('et_ocs_103_2026',205,'pagina_44').
et_source_location('et_ocs_103_2026',205,pages([44])).
et_specification('et_ocs_103_2026',205,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','pelo gestor do contrato ou pelo fiscal do contrato com o prazo mínimo de 30 dias de antecedência, sem qualquer ônus ao BNDES.').
et_provenance('c103_2026_et_00205','et_ocs_103_2026',paragraphs([205])).
et_provenance_page('c103_2026_et_00205','et_ocs_103_2026',pages([44])).
et_clause_scope('c103_2026_et_00205','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00206','ET 12.4','12.4. A interrupção da prestação do serviço de armazenamento em nuvem interromperá o pagamento do serviço.').
clause_of('c103_2026_et_00206','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',206,'12.4. A interrupção da prestação do serviço de armazenamento em nuvem interromperá o pagamento do serviço.').
et_source_item('et_ocs_103_2026',206,'12.4').
et_source_location('et_ocs_103_2026',206,pages([44])).
et_specification('et_ocs_103_2026',206,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','12.4. A interrupção da prestação do serviço de armazenamento em nuvem interromperá o pagamento do serviço.').
et_provenance('c103_2026_et_00206','et_ocs_103_2026',paragraphs([206])).
et_provenance_page('c103_2026_et_00206','et_ocs_103_2026',pages([44])).
et_clause_scope('c103_2026_et_00206','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00207','ET 12.5','12.5. O serviço de armazenamento em nuvem ofertado deverá garantir compatibilidade operacional comprovada com dispositivo de armazenamento VTS TS7780 da IBM.').
clause_of('c103_2026_et_00207','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',207,'12.5. O serviço de armazenamento em nuvem ofertado deverá garantir compatibilidade operacional comprovada com dispositivo de armazenamento VTS TS7780 da IBM.').
et_source_item('et_ocs_103_2026',207,'12.5').
et_source_location('et_ocs_103_2026',207,pages([44])).
et_specification('et_ocs_103_2026',207,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','12.5. O serviço de armazenamento em nuvem ofertado deverá garantir compatibilidade operacional comprovada com dispositivo de armazenamento VTS TS7780 da IBM.').
et_provenance('c103_2026_et_00207','et_ocs_103_2026',paragraphs([207])).
et_provenance_page('c103_2026_et_00207','et_ocs_103_2026',pages([44])).
et_clause_scope('c103_2026_et_00207','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00208','ET 12.6','12.6. A comprovação da compatibilidade deverá ser feita mediante documentação oficial da IBM, fabricante do VTS.').
clause_of('c103_2026_et_00208','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',208,'12.6. A comprovação da compatibilidade deverá ser feita mediante documentação oficial da IBM, fabricante do VTS.').
et_source_item('et_ocs_103_2026',208,'12.6').
et_source_location('et_ocs_103_2026',208,pages([44])).
et_specification('et_ocs_103_2026',208,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','12.6. A comprovação da compatibilidade deverá ser feita mediante documentação oficial da IBM, fabricante do VTS.').
et_provenance('c103_2026_et_00208','et_ocs_103_2026',paragraphs([208])).
et_provenance_page('c103_2026_et_00208','et_ocs_103_2026',pages([44])).
et_clause_scope('c103_2026_et_00208','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00209','ET 12.7','12.7. A CONTRATADA deverá garantir que nenhum dado, metadado ou informação de gerenciamento seja transferido, processado ou armazenado em data centers situados fora do Brasil, mesmo que de forma temporária.').
clause_of('c103_2026_et_00209','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',209,'12.7. A CONTRATADA deverá garantir que nenhum dado, metadado ou informação de gerenciamento seja transferido, processado ou armazenado em data centers situados fora do Brasil, mesmo que de forma temporária.').
et_source_item('et_ocs_103_2026',209,'12.7').
et_source_location('et_ocs_103_2026',209,pages([44])).
et_specification('et_ocs_103_2026',209,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','12.7. A CONTRATADA deverá garantir que nenhum dado, metadado ou informação de gerenciamento seja transferido, processado ou armazenado em data centers situados fora do Brasil, mesmo que de forma temporária.').
et_provenance('c103_2026_et_00209','et_ocs_103_2026',paragraphs([209])).
et_provenance_page('c103_2026_et_00209','et_ocs_103_2026',pages([44])).
et_clause_scope('c103_2026_et_00209','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00210','ET 12.8','12.8. Ao término do contrato, o fornecedor deverá transferir integralmente os dados para local definido pelo BNDES e realizar a exclusão segura da infraestrutura contratada, fornecendo documentação comprobatória do processo (log de exclusão, certificado de destruição ou equivalente).').
clause_of('c103_2026_et_00210','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',210,'12.8. Ao término do contrato, o fornecedor deverá transferir integralmente os dados para local definido pelo BNDES e realizar a exclusão segura da infraestrutura contratada, fornecendo documentação comprobatória do processo (log de exclusão, certificado de destruição ou equivalente).').
et_source_item('et_ocs_103_2026',210,'12.8').
et_source_location('et_ocs_103_2026',210,pages([44])).
et_specification('et_ocs_103_2026',210,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','12.8. Ao término do contrato, o fornecedor deverá transferir integralmente os dados para local definido pelo BNDES e realizar a exclusão segura da infraestrutura contratada, fornecendo documentação comprobatória do processo (log de exclusão, certificado de destruição ou equivalente).').
et_provenance('c103_2026_et_00210','et_ocs_103_2026',paragraphs([210])).
et_provenance_page('c103_2026_et_00210','et_ocs_103_2026',pages([44])).
et_clause_scope('c103_2026_et_00210','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00211','ET 12.9','12.9. As características mínimas exigidas por funcionalidades do serviço devem ser as listadas a seguir:').
clause_of('c103_2026_et_00211','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',211,'12.9. As características mínimas exigidas por funcionalidades do serviço devem ser as listadas a seguir:').
et_source_item('et_ocs_103_2026',211,'12.9').
et_source_location('et_ocs_103_2026',211,pages([44])).
et_specification('et_ocs_103_2026',211,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','12.9. As características mínimas exigidas por funcionalidades do serviço devem ser as listadas a seguir:').
et_provenance('c103_2026_et_00211','et_ocs_103_2026',paragraphs([211])).
et_provenance_page('c103_2026_et_00211','et_ocs_103_2026',pages([44])).
et_clause_scope('c103_2026_et_00211','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00212','ET 12.9.1','12.9.1. Armazenamento:').
clause_of('c103_2026_et_00212','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',212,'12.9.1. Armazenamento:').
et_source_item('et_ocs_103_2026',212,'12.9.1').
et_source_location('et_ocs_103_2026',212,pages([44])).
et_specification('et_ocs_103_2026',212,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','12.9.1. Armazenamento:').
et_provenance('c103_2026_et_00212','et_ocs_103_2026',paragraphs([212])).
et_provenance_page('c103_2026_et_00212','et_ocs_103_2026',pages([44])).
et_clause_scope('c103_2026_et_00212','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00213','ET 12.9.1.1','12.9.1.1. Capacidade inicial de armazenamento será de 60 (sessenta) TB, com possibilidade de expansão ou redução sob demanda do BNDES, sem interrupções e sem impactos à operação;').
clause_of('c103_2026_et_00213','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',213,'12.9.1.1. Capacidade inicial de armazenamento será de 60 (sessenta) TB, com possibilidade de expansão ou redução sob demanda do BNDES, sem interrupções e sem impactos à operação;').
et_source_item('et_ocs_103_2026',213,'12.9.1.1').
et_source_location('et_ocs_103_2026',213,pages([44])).
et_specification('et_ocs_103_2026',213,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','12.9.1.1. Capacidade inicial de armazenamento será de 60 (sessenta) TB, com possibilidade de expansão ou redução sob demanda do BNDES, sem interrupções e sem impactos à operação;').
et_provenance('c103_2026_et_00213','et_ocs_103_2026',paragraphs([213])).
et_provenance_page('c103_2026_et_00213','et_ocs_103_2026',pages([44])).
et_clause_scope('c103_2026_et_00213','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00214','ET 12.9.1.2','12.9.1.2. Os dados a serem armazenados em nuvem referem-se a cópias de segurança (backup) com baixa probabilidade de recuperação e acesso eventual. Dessa forma, o serviço de armazenamento em nuvem ofertado deverá suportar e utilizar camadas ou classes de armazenamento específicas para dados de acesso infrequente, com menor custo de armazenamento por GB.').
clause_of('c103_2026_et_00214','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',214,'12.9.1.2. Os dados a serem armazenados em nuvem referem-se a cópias de segurança (backup) com baixa probabilidade de recuperação e acesso eventual. Dessa forma, o serviço de armazenamento em nuvem ofertado deverá suportar e utilizar camadas ou classes de armazenamento específicas para dados de acesso infrequente, com menor custo de armazenamento por GB.').
et_source_item('et_ocs_103_2026',214,'12.9.1.2').
et_source_location('et_ocs_103_2026',214,pages([44])).
et_specification('et_ocs_103_2026',214,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','12.9.1.2. Os dados a serem armazenados em nuvem referem-se a cópias de segurança (backup) com baixa probabilidade de recuperação e acesso eventual. Dessa forma, o serviço de armazenamento em nuvem ofertado deverá suportar e utilizar camadas ou classes de armazenamento específicas para dados de acesso infrequente, com menor custo de armazenamento por GB.').
et_provenance('c103_2026_et_00214','et_ocs_103_2026',paragraphs([214])).
et_provenance_page('c103_2026_et_00214','et_ocs_103_2026',pages([44])).
et_clause_scope('c103_2026_et_00214','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00215','ET 12.9.1.3','12.9.1.3. A CONTRATADA deverá apresentar documentação técnica da solução ofertada, comprovando:').
clause_of('c103_2026_et_00215','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',215,'12.9.1.3. A CONTRATADA deverá apresentar documentação técnica da solução ofertada, comprovando:').
et_source_item('et_ocs_103_2026',215,'12.9.1.3').
et_source_location('et_ocs_103_2026',215,pages([44])).
et_specification('et_ocs_103_2026',215,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','12.9.1.3. A CONTRATADA deverá apresentar documentação técnica da solução ofertada, comprovando:').
et_provenance('c103_2026_et_00215','et_ocs_103_2026',paragraphs([215])).
et_provenance_page('c103_2026_et_00215','et_ocs_103_2026',pages([44])).
et_clause_scope('c103_2026_et_00215','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00216','ET 12.9.1.3.1.1','12.9.1.3.1.1. A existência das camadas de armazenamento compatíveis com dados de uso infrequente;').
clause_of('c103_2026_et_00216','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',216,'12.9.1.3.1.1. A existência das camadas de armazenamento compatíveis com dados de uso infrequente;').
et_source_item('et_ocs_103_2026',216,'12.9.1.3.1.1').
et_source_location('et_ocs_103_2026',216,pages([45])).
et_specification('et_ocs_103_2026',216,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','12.9.1.3.1.1. A existência das camadas de armazenamento compatíveis com dados de uso infrequente;').
et_provenance('c103_2026_et_00216','et_ocs_103_2026',paragraphs([216])).
et_provenance_page('c103_2026_et_00216','et_ocs_103_2026',pages([45])).
et_clause_scope('c103_2026_et_00216','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00217','ET 12.9.1.3.1.2','12.9.1.3.1.2. O tempo estimado de recuperação (restore) dos dados armazenados nessa camada.').
clause_of('c103_2026_et_00217','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',217,'12.9.1.3.1.2. O tempo estimado de recuperação (restore) dos dados armazenados nessa camada.').
et_source_item('et_ocs_103_2026',217,'12.9.1.3.1.2').
et_source_location('et_ocs_103_2026',217,pages([45])).
et_specification('et_ocs_103_2026',217,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','12.9.1.3.1.2. O tempo estimado de recuperação (restore) dos dados armazenados nessa camada.').
et_provenance('c103_2026_et_00217','et_ocs_103_2026',paragraphs([217])).
et_provenance_page('c103_2026_et_00217','et_ocs_103_2026',pages([45])).
et_clause_scope('c103_2026_et_00217','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00218','ET 12.9.1.4','12.9.1.4. A CONTRATADA deverá configurar o serviço de armazenamento em nuvem para permitir a retenção de 6 (seis) versões diárias distintas dos dados enviados, correspondentes aos últimos seis dias consecutivos.').
clause_of('c103_2026_et_00218','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',218,'12.9.1.4. A CONTRATADA deverá configurar o serviço de armazenamento em nuvem para permitir a retenção de 6 (seis) versões diárias distintas dos dados enviados, correspondentes aos últimos seis dias consecutivos.').
et_source_item('et_ocs_103_2026',218,'12.9.1.4').
et_source_location('et_ocs_103_2026',218,pages([45])).
et_specification('et_ocs_103_2026',218,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','12.9.1.4. A CONTRATADA deverá configurar o serviço de armazenamento em nuvem para permitir a retenção de 6 (seis) versões diárias distintas dos dados enviados, correspondentes aos últimos seis dias consecutivos.').
et_provenance('c103_2026_et_00218','et_ocs_103_2026',paragraphs([218])).
et_provenance_page('c103_2026_et_00218','et_ocs_103_2026',pages([45])).
et_clause_scope('c103_2026_et_00218','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00219','ET 12.9.1.5','12.9.1.5. O volume inicial do serviço de armazenamento em nuvem, considerando as 6 (seis) versões diárias, será de 60 (sessenta) TB, podendo atingir o máximo de 85 (oitenta e cinco) TB;').
clause_of('c103_2026_et_00219','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',219,'12.9.1.5. O volume inicial do serviço de armazenamento em nuvem, considerando as 6 (seis) versões diárias, será de 60 (sessenta) TB, podendo atingir o máximo de 85 (oitenta e cinco) TB;').
et_source_item('et_ocs_103_2026',219,'12.9.1.5').
et_source_location('et_ocs_103_2026',219,pages([45])).
et_specification('et_ocs_103_2026',219,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','12.9.1.5. O volume inicial do serviço de armazenamento em nuvem, considerando as 6 (seis) versões diárias, será de 60 (sessenta) TB, podendo atingir o máximo de 85 (oitenta e cinco) TB;').
et_provenance('c103_2026_et_00219','et_ocs_103_2026',paragraphs([219])).
et_provenance_page('c103_2026_et_00219','et_ocs_103_2026',pages([45])).
et_clause_scope('c103_2026_et_00219','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00220','ET 12.9.1.6','12.9.1.6. A partir do sétimo dia, a versão mais antiga (a do primeiro dia) deverá ser automaticamente sobrescrita pela nova versão enviada, mantendo sempre apenas as últimas seis versões disponíveis.').
clause_of('c103_2026_et_00220','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',220,'12.9.1.6. A partir do sétimo dia, a versão mais antiga (a do primeiro dia) deverá ser automaticamente sobrescrita pela nova versão enviada, mantendo sempre apenas as últimas seis versões disponíveis.').
et_source_item('et_ocs_103_2026',220,'12.9.1.6').
et_source_location('et_ocs_103_2026',220,pages([45])).
et_specification('et_ocs_103_2026',220,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','12.9.1.6. A partir do sétimo dia, a versão mais antiga (a do primeiro dia) deverá ser automaticamente sobrescrita pela nova versão enviada, mantendo sempre apenas as últimas seis versões disponíveis.').
et_provenance('c103_2026_et_00220','et_ocs_103_2026',paragraphs([220])).
et_provenance_page('c103_2026_et_00220','et_ocs_103_2026',pages([45])).
et_clause_scope('c103_2026_et_00220','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00221','ET 12.9.1.7','12.9.1.7. Essa política deverá funcionar de forma cíclica e automática, sem necessidade de intervenção manual, garantindo que:').
clause_of('c103_2026_et_00221','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',221,'12.9.1.7. Essa política deverá funcionar de forma cíclica e automática, sem necessidade de intervenção manual, garantindo que:').
et_source_item('et_ocs_103_2026',221,'12.9.1.7').
et_source_location('et_ocs_103_2026',221,pages([45])).
et_specification('et_ocs_103_2026',221,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','12.9.1.7. Essa política deverá funcionar de forma cíclica e automática, sem necessidade de intervenção manual, garantindo que:').
et_provenance('c103_2026_et_00221','et_ocs_103_2026',paragraphs([221])).
et_provenance_page('c103_2026_et_00221','et_ocs_103_2026',pages([45])).
et_clause_scope('c103_2026_et_00221','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00222','ET 12.9.1.7.1','12.9.1.7.1. Seja mantido um histórico contínuo de 6 (seis) dias;').
clause_of('c103_2026_et_00222','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',222,'12.9.1.7.1. Seja mantido um histórico contínuo de 6 (seis) dias;').
et_source_item('et_ocs_103_2026',222,'12.9.1.7.1').
et_source_location('et_ocs_103_2026',222,pages([45])).
et_specification('et_ocs_103_2026',222,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','12.9.1.7.1. Seja mantido um histórico contínuo de 6 (seis) dias;').
et_provenance('c103_2026_et_00222','et_ocs_103_2026',paragraphs([222])).
et_provenance_page('c103_2026_et_00222','et_ocs_103_2026',pages([45])).
et_clause_scope('c103_2026_et_00222','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00223','ET 12.9.1.7.2','12.9.1.7.2. O armazenamento não cresça indefinidamente;').
clause_of('c103_2026_et_00223','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',223,'12.9.1.7.2. O armazenamento não cresça indefinidamente;').
et_source_item('et_ocs_103_2026',223,'12.9.1.7.2').
et_source_location('et_ocs_103_2026',223,pages([45])).
et_specification('et_ocs_103_2026',223,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','12.9.1.7.2. O armazenamento não cresça indefinidamente;').
et_provenance('c103_2026_et_00223','et_ocs_103_2026',paragraphs([223])).
et_provenance_page('c103_2026_et_00223','et_ocs_103_2026',pages([45])).
et_clause_scope('c103_2026_et_00223','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00224','ET 12.9.1.7.3','12.9.1.7.3. A sobrescrita da versão mais antiga ocorra automaticamente no sétimo envio consecutivo.').
clause_of('c103_2026_et_00224','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',224,'12.9.1.7.3. A sobrescrita da versão mais antiga ocorra automaticamente no sétimo envio consecutivo.').
et_source_item('et_ocs_103_2026',224,'12.9.1.7.3').
et_source_location('et_ocs_103_2026',224,pages([45])).
et_specification('et_ocs_103_2026',224,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','12.9.1.7.3. A sobrescrita da versão mais antiga ocorra automaticamente no sétimo envio consecutivo.').
et_provenance('c103_2026_et_00224','et_ocs_103_2026',paragraphs([224])).
et_provenance_page('c103_2026_et_00224','et_ocs_103_2026',pages([45])).
et_clause_scope('c103_2026_et_00224','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00225','ET 12.9.1.7.4','12.9.1.7.4. A CONTRATADA deverá configurar a política de retenção conforme descrito e apresentar documentação ou configuração que comprove sua implementação.').
clause_of('c103_2026_et_00225','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',225,'12.9.1.7.4. A CONTRATADA deverá configurar a política de retenção conforme descrito e apresentar documentação ou configuração que comprove sua implementação.').
et_source_item('et_ocs_103_2026',225,'12.9.1.7.4').
et_source_location('et_ocs_103_2026',225,pages([45])).
et_specification('et_ocs_103_2026',225,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','12.9.1.7.4. A CONTRATADA deverá configurar a política de retenção conforme descrito e apresentar documentação ou configuração que comprove sua implementação.').
et_provenance('c103_2026_et_00225','et_ocs_103_2026',paragraphs([225])).
et_provenance_page('c103_2026_et_00225','et_ocs_103_2026',pages([45])).
et_clause_scope('c103_2026_et_00225','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00226','ET 12.9.1.7.5','12.9.1.7.5. Permitir versionamento de objetos armazenados, com possibilidade de recuperação de versões anteriores;').
clause_of('c103_2026_et_00226','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',226,'12.9.1.7.5. Permitir versionamento de objetos armazenados, com possibilidade de recuperação de versões anteriores;').
et_source_item('et_ocs_103_2026',226,'12.9.1.7.5').
et_source_location('et_ocs_103_2026',226,pages([45])).
et_specification('et_ocs_103_2026',226,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','12.9.1.7.5. Permitir versionamento de objetos armazenados, com possibilidade de recuperação de versões anteriores;').
et_provenance('c103_2026_et_00226','et_ocs_103_2026',paragraphs([226])).
et_provenance_page('c103_2026_et_00226','et_ocs_103_2026',pages([45])).
et_clause_scope('c103_2026_et_00226','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00227','ET 12.9.1.8','12.9.1.8. O armazenamento deve ter suporte à criptografia:').
clause_of('c103_2026_et_00227','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',227,'12.9.1.8. O armazenamento deve ter suporte à criptografia:').
et_source_item('et_ocs_103_2026',227,'12.9.1.8').
et_source_location('et_ocs_103_2026',227,pages([45])).
et_specification('et_ocs_103_2026',227,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','12.9.1.8. O armazenamento deve ter suporte à criptografia:').
et_provenance('c103_2026_et_00227','et_ocs_103_2026',paragraphs([227])).
et_provenance_page('c103_2026_et_00227','et_ocs_103_2026',pages([45])).
et_clause_scope('c103_2026_et_00227','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00228','ET 12.9.2','12.9.2. Disponibilidade e Confiabilidade').
clause_of('c103_2026_et_00228','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',228,'12.9.2. Disponibilidade e Confiabilidade').
et_source_item('et_ocs_103_2026',228,'12.9.2').
et_source_location('et_ocs_103_2026',228,pages([45])).
et_specification('et_ocs_103_2026',228,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','12.9.2. Disponibilidade e Confiabilidade').
et_provenance('c103_2026_et_00228','et_ocs_103_2026',paragraphs([228])).
et_provenance_page('c103_2026_et_00228','et_ocs_103_2026',pages([45])).
et_clause_scope('c103_2026_et_00228','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00229','ET 12.9.2.1','12.9.2.1. Possuir Service Level Agreement (SLA) de durabilidade mínima de 99,999999999% ao ano e os níveis de serviços descritos no item 16.').
clause_of('c103_2026_et_00229','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',229,'12.9.2.1. Possuir Service Level Agreement (SLA) de durabilidade mínima de 99,999999999% ao ano e os níveis de serviços descritos no item 16.').
et_source_item('et_ocs_103_2026',229,'12.9.2.1').
et_source_location('et_ocs_103_2026',229,pages([46])).
et_specification('et_ocs_103_2026',229,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','12.9.2.1. Possuir Service Level Agreement (SLA) de durabilidade mínima de 99,999999999% ao ano e os níveis de serviços descritos no item 16.').
et_provenance('c103_2026_et_00229','et_ocs_103_2026',paragraphs([229])).
et_provenance_page('c103_2026_et_00229','et_ocs_103_2026',pages([46])).
et_clause_scope('c103_2026_et_00229','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00230','ET 12.9.2.2','12.9.2.2. Proteção contra exclusões acidentais ou maliciosas, por meio do recurso WORM (Write Only, Read Many).').
clause_of('c103_2026_et_00230','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',230,'12.9.2.2. Proteção contra exclusões acidentais ou maliciosas, por meio do recurso WORM (Write Only, Read Many).').
et_source_item('et_ocs_103_2026',230,'12.9.2.2').
et_source_location('et_ocs_103_2026',230,pages([46])).
et_specification('et_ocs_103_2026',230,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','12.9.2.2. Proteção contra exclusões acidentais ou maliciosas, por meio do recurso WORM (Write Only, Read Many).').
et_provenance('c103_2026_et_00230','et_ocs_103_2026',paragraphs([230])).
et_provenance_page('c103_2026_et_00230','et_ocs_103_2026',pages([46])).
et_clause_scope('c103_2026_et_00230','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00231','ET 12.9.3','12.9.3. Suporte e Gerenciamento').
clause_of('c103_2026_et_00231','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',231,'12.9.3. Suporte e Gerenciamento').
et_source_item('et_ocs_103_2026',231,'12.9.3').
et_source_location('et_ocs_103_2026',231,pages([46])).
et_specification('et_ocs_103_2026',231,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','12.9.3. Suporte e Gerenciamento').
et_provenance('c103_2026_et_00231','et_ocs_103_2026',paragraphs([231])).
et_provenance_page('c103_2026_et_00231','et_ocs_103_2026',pages([46])).
et_clause_scope('c103_2026_et_00231','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00232','ET 12.9.3.1','12.9.3.1. Suporte técnico em 24x7, conforme criticidade e SLA do serviço (item 16);').
clause_of('c103_2026_et_00232','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',232,'12.9.3.1. Suporte técnico em 24x7, conforme criticidade e SLA do serviço (item 16);').
et_source_item('et_ocs_103_2026',232,'12.9.3.1').
et_source_location('et_ocs_103_2026',232,pages([46])).
et_specification('et_ocs_103_2026',232,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','12.9.3.1. Suporte técnico em 24x7, conforme criticidade e SLA do serviço (item 16);').
et_provenance('c103_2026_et_00232','et_ocs_103_2026',paragraphs([232])).
et_provenance_page('c103_2026_et_00232','et_ocs_103_2026',pages([46])).
et_clause_scope('c103_2026_et_00232','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00233','ET 12.9.3.2','12.9.3.2. Documentação técnica oficial, pública e continuamente atualizada, disponível em português ou inglês;').
clause_of('c103_2026_et_00233','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',233,'12.9.3.2. Documentação técnica oficial, pública e continuamente atualizada, disponível em português ou inglês;').
et_source_item('et_ocs_103_2026',233,'12.9.3.2').
et_source_location('et_ocs_103_2026',233,pages([46])).
et_specification('et_ocs_103_2026',233,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','12.9.3.2. Documentação técnica oficial, pública e continuamente atualizada, disponível em português ou inglês;').
et_provenance('c103_2026_et_00233','et_ocs_103_2026',paragraphs([233])).
et_provenance_page('c103_2026_et_00233','et_ocs_103_2026',pages([46])).
et_clause_scope('c103_2026_et_00233','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00234','ET 12.9.4','12.9.4. Formas de Cobrança').
clause_of('c103_2026_et_00234','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',234,'12.9.4. Formas de Cobrança').
et_source_item('et_ocs_103_2026',234,'12.9.4').
et_source_location('et_ocs_103_2026',234,pages([46])).
et_specification('et_ocs_103_2026',234,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','12.9.4. Formas de Cobrança').
et_provenance('c103_2026_et_00234','et_ocs_103_2026',paragraphs([234])).
et_provenance_page('c103_2026_et_00234','et_ocs_103_2026',pages([46])).
et_clause_scope('c103_2026_et_00234','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00235','ET 12.9.4.1','12.9.4.1. Modelo de precificação baseado em capacidade contratada (terabytes) com faixas de uso claras e política de escalonamento de preços transparente.').
clause_of('c103_2026_et_00235','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',235,'12.9.4.1. Modelo de precificação baseado em capacidade contratada (terabytes) com faixas de uso claras e política de escalonamento de preços transparente.').
et_source_item('et_ocs_103_2026',235,'12.9.4.1').
et_source_location('et_ocs_103_2026',235,pages([46])).
et_specification('et_ocs_103_2026',235,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','12.9.4.1. Modelo de precificação baseado em capacidade contratada (terabytes) com faixas de uso claras e política de escalonamento de preços transparente.').
et_provenance('c103_2026_et_00235','et_ocs_103_2026',paragraphs([235])).
et_provenance_page('c103_2026_et_00235','et_ocs_103_2026',pages([46])).
et_clause_scope('c103_2026_et_00235','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00236','ET 12.9.4.2','12.9.4.2. A cobrança deverá ser realizada apenas pelo espaço efetivamente utilizado.').
clause_of('c103_2026_et_00236','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',236,'12.9.4.2. A cobrança deverá ser realizada apenas pelo espaço efetivamente utilizado.').
et_source_item('et_ocs_103_2026',236,'12.9.4.2').
et_source_location('et_ocs_103_2026',236,pages([46])).
et_specification('et_ocs_103_2026',236,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','12.9.4.2. A cobrança deverá ser realizada apenas pelo espaço efetivamente utilizado.').
et_provenance('c103_2026_et_00236','et_ocs_103_2026',paragraphs([236])).
et_provenance_page('c103_2026_et_00236','et_ocs_103_2026',pages([46])).
et_clause_scope('c103_2026_et_00236','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00237','ET 12.9.4.3','12.9.4.3. A contratada deverá garantir a migração ou extração integral dos dados, sem custos adicionais, em caso de término contratual, fornecendo documentação e suporte técnico para o processo;').
clause_of('c103_2026_et_00237','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',237,'12.9.4.3. A contratada deverá garantir a migração ou extração integral dos dados, sem custos adicionais, em caso de término contratual, fornecendo documentação e suporte técnico para o processo;').
et_source_item('et_ocs_103_2026',237,'12.9.4.3').
et_source_location('et_ocs_103_2026',237,pages([46])).
et_specification('et_ocs_103_2026',237,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','12.9.4.3. A contratada deverá garantir a migração ou extração integral dos dados, sem custos adicionais, em caso de término contratual, fornecendo documentação e suporte técnico para o processo;').
et_provenance('c103_2026_et_00237','et_ocs_103_2026',paragraphs([237])).
et_provenance_page('c103_2026_et_00237','et_ocs_103_2026',pages([46])).
et_clause_scope('c103_2026_et_00237','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00238','ET 12.9.4.4','12.9.4.4. Eventuais custos variáveis deverão ser explicitamente informados no contrato.').
clause_of('c103_2026_et_00238','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',238,'12.9.4.4. Eventuais custos variáveis deverão ser explicitamente informados no contrato.').
et_source_item('et_ocs_103_2026',238,'12.9.4.4').
et_source_location('et_ocs_103_2026',238,pages([46])).
et_specification('et_ocs_103_2026',238,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','12.9.4.4. Eventuais custos variáveis deverão ser explicitamente informados no contrato.').
et_provenance('c103_2026_et_00238','et_ocs_103_2026',paragraphs([238])).
et_provenance_page('c103_2026_et_00238','et_ocs_103_2026',pages([46])).
et_clause_scope('c103_2026_et_00238','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00239','ET 13','13. TREINAMENTO').
clause_of('c103_2026_et_00239','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',239,'13. TREINAMENTO').
et_source_item('et_ocs_103_2026',239,'13').
et_source_location('et_ocs_103_2026',239,pages([46])).
et_specification('et_ocs_103_2026',239,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','13. TREINAMENTO').
et_provenance('c103_2026_et_00239','et_ocs_103_2026',paragraphs([239])).
et_provenance_page('c103_2026_et_00239','et_ocs_103_2026',pages([46])).
et_clause_scope('c103_2026_et_00239','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00240','ET 13.1','13.1. Os profissionais do BNDES deverão receber treinamento voltado à operação e administração da solução em até 30 (trinta) dias após a emissão do Termo de Recebimento Definitivo da Instalação e Configuração.').
clause_of('c103_2026_et_00240','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',240,'13.1. Os profissionais do BNDES deverão receber treinamento voltado à operação e administração da solução em até 30 (trinta) dias após a emissão do Termo de Recebimento Definitivo da Instalação e Configuração.').
et_source_item('et_ocs_103_2026',240,'13.1').
et_source_location('et_ocs_103_2026',240,pages([46])).
et_specification('et_ocs_103_2026',240,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','13.1. Os profissionais do BNDES deverão receber treinamento voltado à operação e administração da solução em até 30 (trinta) dias após a emissão do Termo de Recebimento Definitivo da Instalação e Configuração.').
et_provenance('c103_2026_et_00240','et_ocs_103_2026',paragraphs([240])).
et_provenance_page('c103_2026_et_00240','et_ocs_103_2026',pages([46])).
et_clause_scope('c103_2026_et_00240','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00241','ET 13.2','13.2. O treinamento será ministrado de maneira remota, em dias úteis, em horário compreendido entre as 9:00 e as 18:00.').
clause_of('c103_2026_et_00241','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',241,'13.2. O treinamento será ministrado de maneira remota, em dias úteis, em horário compreendido entre as 9:00 e as 18:00.').
et_source_item('et_ocs_103_2026',241,'13.2').
et_source_location('et_ocs_103_2026',241,pages([47])).
et_specification('et_ocs_103_2026',241,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','13.2. O treinamento será ministrado de maneira remota, em dias úteis, em horário compreendido entre as 9:00 e as 18:00.').
et_provenance('c103_2026_et_00241','et_ocs_103_2026',paragraphs([241])).
et_provenance_page('c103_2026_et_00241','et_ocs_103_2026',pages([47])).
et_clause_scope('c103_2026_et_00241','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00242','ET 13.3','13.3. O treinamento deverá terá uma carga horária total de 20 (vinte) horas que, a critério do BNDES, poderá ser distribuída em 5 (cinco) dias com 4 (quatro) horas diárias.').
clause_of('c103_2026_et_00242','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',242,'13.3. O treinamento deverá terá uma carga horária total de 20 (vinte) horas que, a critério do BNDES, poderá ser distribuída em 5 (cinco) dias com 4 (quatro) horas diárias.').
et_source_item('et_ocs_103_2026',242,'13.3').
et_source_location('et_ocs_103_2026',242,pages([47])).
et_specification('et_ocs_103_2026',242,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','13.3. O treinamento deverá terá uma carga horária total de 20 (vinte) horas que, a critério do BNDES, poderá ser distribuída em 5 (cinco) dias com 4 (quatro) horas diárias.').
et_provenance('c103_2026_et_00242','et_ocs_103_2026',paragraphs([242])).
et_provenance_page('c103_2026_et_00242','et_ocs_103_2026',pages([47])).
et_clause_scope('c103_2026_et_00242','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00243','ET 13.4','13.4. O horário da turma do treinamento será determinado pelo BNDES.').
clause_of('c103_2026_et_00243','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',243,'13.4. O horário da turma do treinamento será determinado pelo BNDES.').
et_source_item('et_ocs_103_2026',243,'13.4').
et_source_location('et_ocs_103_2026',243,pages([47])).
et_specification('et_ocs_103_2026',243,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','13.4. O horário da turma do treinamento será determinado pelo BNDES.').
et_provenance('c103_2026_et_00243','et_ocs_103_2026',paragraphs([243])).
et_provenance_page('c103_2026_et_00243','et_ocs_103_2026',pages([47])).
et_clause_scope('c103_2026_et_00243','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00244','ET 13.5','13.5. A turma do treinamento será composta por até 10 (dez) colaboradores do BNDES.').
clause_of('c103_2026_et_00244','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',244,'13.5. A turma do treinamento será composta por até 10 (dez) colaboradores do BNDES.').
et_source_item('et_ocs_103_2026',244,'13.5').
et_source_location('et_ocs_103_2026',244,pages([47])).
et_specification('et_ocs_103_2026',244,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','13.5. A turma do treinamento será composta por até 10 (dez) colaboradores do BNDES.').
et_provenance('c103_2026_et_00244','et_ocs_103_2026',paragraphs([244])).
et_provenance_page('c103_2026_et_00244','et_ocs_103_2026',pages([47])).
et_clause_scope('c103_2026_et_00244','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00245','ET 13.6','13.6. O treinamento deverá abordar, no mínimo, os seguintes tópicos:').
clause_of('c103_2026_et_00245','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',245,'13.6. O treinamento deverá abordar, no mínimo, os seguintes tópicos:').
et_source_item('et_ocs_103_2026',245,'13.6').
et_source_location('et_ocs_103_2026',245,pages([47])).
et_specification('et_ocs_103_2026',245,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','13.6. O treinamento deverá abordar, no mínimo, os seguintes tópicos:').
et_provenance('c103_2026_et_00245','et_ocs_103_2026',paragraphs([245])).
et_provenance_page('c103_2026_et_00245','et_ocs_103_2026',pages([47])).
et_clause_scope('c103_2026_et_00245','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00246','ET 13.6.1','13.6.1. Arquitetura e principais características do VTS;').
clause_of('c103_2026_et_00246','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',246,'13.6.1. Arquitetura e principais características do VTS;').
et_source_item('et_ocs_103_2026',246,'13.6.1').
et_source_location('et_ocs_103_2026',246,pages([47])).
et_specification('et_ocs_103_2026',246,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','13.6.1. Arquitetura e principais características do VTS;').
et_provenance('c103_2026_et_00246','et_ocs_103_2026',paragraphs([246])).
et_provenance_page('c103_2026_et_00246','et_ocs_103_2026',pages([47])).
et_clause_scope('c103_2026_et_00246','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00247','ET 13.6.2','13.6.2. Características da replicação de dados entre um ou mais VTS (grid);').
clause_of('c103_2026_et_00247','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',247,'13.6.2. Características da replicação de dados entre um ou mais VTS (grid);').
et_source_item('et_ocs_103_2026',247,'13.6.2').
et_source_location('et_ocs_103_2026',247,pages([47])).
et_specification('et_ocs_103_2026',247,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','13.6.2. Características da replicação de dados entre um ou mais VTS (grid);').
et_provenance('c103_2026_et_00247','et_ocs_103_2026',paragraphs([247])).
et_provenance_page('c103_2026_et_00247','et_ocs_103_2026',pages([47])).
et_clause_scope('c103_2026_et_00247','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00248','ET 13.6.3','13.6.3. Configurações de canais e softwares do mainframe;').
clause_of('c103_2026_et_00248','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',248,'13.6.3. Configurações de canais e softwares do mainframe;').
et_source_item('et_ocs_103_2026',248,'13.6.3').
et_source_location('et_ocs_103_2026',248,pages([47])).
et_specification('et_ocs_103_2026',248,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','13.6.3. Configurações de canais e softwares do mainframe;').
et_provenance('c103_2026_et_00248','et_ocs_103_2026',paragraphs([248])).
et_provenance_page('c103_2026_et_00248','et_ocs_103_2026',pages([47])).
et_clause_scope('c103_2026_et_00248','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00249','ET 13.6.4','13.6.4. Realização de atividades típicas de operação;').
clause_of('c103_2026_et_00249','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',249,'13.6.4. Realização de atividades típicas de operação;').
et_source_item('et_ocs_103_2026',249,'13.6.4').
et_source_location('et_ocs_103_2026',249,pages([47])).
et_specification('et_ocs_103_2026',249,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','13.6.4. Realização de atividades típicas de operação;').
et_provenance('c103_2026_et_00249','et_ocs_103_2026',paragraphs([249])).
et_provenance_page('c103_2026_et_00249','et_ocs_103_2026',pages([47])).
et_clause_scope('c103_2026_et_00249','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00250','ET 13.6.5','13.6.5. Monitoração do funcionamento da solução;').
clause_of('c103_2026_et_00250','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',250,'13.6.5. Monitoração do funcionamento da solução;').
et_source_item('et_ocs_103_2026',250,'13.6.5').
et_source_location('et_ocs_103_2026',250,pages([47])).
et_specification('et_ocs_103_2026',250,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','13.6.5. Monitoração do funcionamento da solução;').
et_provenance('c103_2026_et_00250','et_ocs_103_2026',paragraphs([250])).
et_provenance_page('c103_2026_et_00250','et_ocs_103_2026',pages([47])).
et_clause_scope('c103_2026_et_00250','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00251','ET 13.6.6','13.6.6. Diagnóstico e resolução de problemas típicos;').
clause_of('c103_2026_et_00251','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',251,'13.6.6. Diagnóstico e resolução de problemas típicos;').
et_source_item('et_ocs_103_2026',251,'13.6.6').
et_source_location('et_ocs_103_2026',251,pages([47])).
et_specification('et_ocs_103_2026',251,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','13.6.6. Diagnóstico e resolução de problemas típicos;').
et_provenance('c103_2026_et_00251','et_ocs_103_2026',paragraphs([251])).
et_provenance_page('c103_2026_et_00251','et_ocs_103_2026',pages([47])).
et_clause_scope('c103_2026_et_00251','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00252','ET 13.6.7','13.6.7. Utilização da interface de administração web (Management Interface); e').
clause_of('c103_2026_et_00252','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',252,'13.6.7. Utilização da interface de administração web (Management Interface); e').
et_source_item('et_ocs_103_2026',252,'13.6.7').
et_source_location('et_ocs_103_2026',252,pages([47])).
et_specification('et_ocs_103_2026',252,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','13.6.7. Utilização da interface de administração web (Management Interface); e').
et_provenance('c103_2026_et_00252','et_ocs_103_2026',paragraphs([252])).
et_provenance_page('c103_2026_et_00252','et_ocs_103_2026',pages([47])).
et_clause_scope('c103_2026_et_00252','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00253','ET 13.6.8','13.6.8. Uso dos utilitários IBM Hydra Bulk Volume Information Retrieval (BVIR), Copy Export, Cloud Export e Cloud DR (Disaster Recovery);').
clause_of('c103_2026_et_00253','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',253,'13.6.8. Uso dos utilitários IBM Hydra Bulk Volume Information Retrieval (BVIR), Copy Export, Cloud Export e Cloud DR (Disaster Recovery);').
et_source_item('et_ocs_103_2026',253,'13.6.8').
et_source_location('et_ocs_103_2026',253,pages([47])).
et_specification('et_ocs_103_2026',253,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','13.6.8. Uso dos utilitários IBM Hydra Bulk Volume Information Retrieval (BVIR), Copy Export, Cloud Export e Cloud DR (Disaster Recovery);').
et_provenance('c103_2026_et_00253','et_ocs_103_2026',paragraphs([253])).
et_provenance_page('c103_2026_et_00253','et_ocs_103_2026',pages([47])).
et_clause_scope('c103_2026_et_00253','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00254','ET 13.6.9','13.6.9. Configuração, operação, monitoração e demais atividades relativas ao armazenamento em nuvem;').
clause_of('c103_2026_et_00254','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',254,'13.6.9. Configuração, operação, monitoração e demais atividades relativas ao armazenamento em nuvem;').
et_source_item('et_ocs_103_2026',254,'13.6.9').
et_source_location('et_ocs_103_2026',254,pages([47])).
et_specification('et_ocs_103_2026',254,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','13.6.9. Configuração, operação, monitoração e demais atividades relativas ao armazenamento em nuvem;').
et_provenance('c103_2026_et_00254','et_ocs_103_2026',paragraphs([254])).
et_provenance_page('c103_2026_et_00254','et_ocs_103_2026',pages([47])).
et_clause_scope('c103_2026_et_00254','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00255','ET 13.6.10','13.6.10. Versionamento e retenção de volume, em ambiente local (fitas virtuais) e na nuvem;').
clause_of('c103_2026_et_00255','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',255,'13.6.10. Versionamento e retenção de volume, em ambiente local (fitas virtuais) e na nuvem;').
et_source_item('et_ocs_103_2026',255,'13.6.10').
et_source_location('et_ocs_103_2026',255,pages([47])).
et_specification('et_ocs_103_2026',255,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','13.6.10. Versionamento e retenção de volume, em ambiente local (fitas virtuais) e na nuvem;').
et_provenance('c103_2026_et_00255','et_ocs_103_2026',paragraphs([255])).
et_provenance_page('c103_2026_et_00255','et_ocs_103_2026',pages([47])).
et_clause_scope('c103_2026_et_00255','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00256','ET 13.6.11','13.6.11. Aspectos da Imutabilidade.').
clause_of('c103_2026_et_00256','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',256,'13.6.11. Aspectos da Imutabilidade.').
et_source_item('et_ocs_103_2026',256,'13.6.11').
et_source_location('et_ocs_103_2026',256,pages([47])).
et_specification('et_ocs_103_2026',256,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','13.6.11. Aspectos da Imutabilidade.').
et_provenance('c103_2026_et_00256','et_ocs_103_2026',paragraphs([256])).
et_provenance_page('c103_2026_et_00256','et_ocs_103_2026',pages([47])).
et_clause_scope('c103_2026_et_00256','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00257','ET 13.7','13.7. A CONTRATADA será responsável por preparar e fornecer todo o material necessário à realização do treinamento (como apresentações, apostilas etc.);').
clause_of('c103_2026_et_00257','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',257,'13.7. A CONTRATADA será responsável por preparar e fornecer todo o material necessário à realização do treinamento (como apresentações, apostilas etc.);').
et_source_item('et_ocs_103_2026',257,'13.7').
et_source_location('et_ocs_103_2026',257,pages([47])).
et_specification('et_ocs_103_2026',257,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','13.7. A CONTRATADA será responsável por preparar e fornecer todo o material necessário à realização do treinamento (como apresentações, apostilas etc.);').
et_provenance('c103_2026_et_00257','et_ocs_103_2026',paragraphs([257])).
et_provenance_page('c103_2026_et_00257','et_ocs_103_2026',pages([47])).
et_clause_scope('c103_2026_et_00257','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00258','ET 13.8','13.8. É permitida a subcontratação do serviço de treinamento e do serviço de armazenamento em nuvem.').
clause_of('c103_2026_et_00258','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',258,'13.8. É permitida a subcontratação do serviço de treinamento e do serviço de armazenamento em nuvem.').
et_source_item('et_ocs_103_2026',258,'13.8').
et_source_location('et_ocs_103_2026',258,pages([47])).
et_specification('et_ocs_103_2026',258,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','13.8. É permitida a subcontratação do serviço de treinamento e do serviço de armazenamento em nuvem.').
et_provenance('c103_2026_et_00258','et_ocs_103_2026',paragraphs([258])).
et_provenance_page('c103_2026_et_00258','et_ocs_103_2026',pages([47])).
et_clause_scope('c103_2026_et_00258','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00259','ET 14','14. CONDIÇÕES DE PAGAMENTOS').
clause_of('c103_2026_et_00259','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',259,'14. CONDIÇÕES DE PAGAMENTOS').
et_source_item('et_ocs_103_2026',259,'14').
et_source_location('et_ocs_103_2026',259,pages([47])).
et_specification('et_ocs_103_2026',259,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','14. CONDIÇÕES DE PAGAMENTOS').
et_provenance('c103_2026_et_00259','et_ocs_103_2026',paragraphs([259])).
et_provenance_page('c103_2026_et_00259','et_ocs_103_2026',pages([47])).
et_clause_scope('c103_2026_et_00259','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00260','ET 14.1','14.1. O BNDES realizará o pagamento pelo serviço de instalação e configuração em até 15 (quinze) dias após a emissão do Termo de Recebimento Definitivo da Instalação e Configuração.').
clause_of('c103_2026_et_00260','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',260,'14.1. O BNDES realizará o pagamento pelo serviço de instalação e configuração em até 15 (quinze) dias após a emissão do Termo de Recebimento Definitivo da Instalação e Configuração.').
et_source_item('et_ocs_103_2026',260,'14.1').
et_source_location('et_ocs_103_2026',260,pages([47])).
et_specification('et_ocs_103_2026',260,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','14.1. O BNDES realizará o pagamento pelo serviço de instalação e configuração em até 15 (quinze) dias após a emissão do Termo de Recebimento Definitivo da Instalação e Configuração.').
et_provenance('c103_2026_et_00260','et_ocs_103_2026',paragraphs([260])).
et_provenance_page('c103_2026_et_00260','et_ocs_103_2026',pages([47])).
et_clause_scope('c103_2026_et_00260','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00261','ET 14.2','14.2. O BNDES realizará o pagamento pela atualização do VTS do DC principal em até 15 (quinze) dias após a emissão do Termo de Recebimento Definitivo da Atualização do VTS do DC Principal.').
clause_of('c103_2026_et_00261','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',261,'14.2. O BNDES realizará o pagamento pela atualização do VTS do DC principal em até 15 (quinze) dias após a emissão do Termo de Recebimento Definitivo da Atualização do VTS do DC Principal.').
et_source_item('et_ocs_103_2026',261,'14.2').
et_source_location('et_ocs_103_2026',261,pages([48])).
et_specification('et_ocs_103_2026',261,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','14.2. O BNDES realizará o pagamento pela atualização do VTS do DC principal em até 15 (quinze) dias após a emissão do Termo de Recebimento Definitivo da Atualização do VTS do DC Principal.').
et_provenance('c103_2026_et_00261','et_ocs_103_2026',paragraphs([261])).
et_provenance_page('c103_2026_et_00261','et_ocs_103_2026',pages([48])).
et_clause_scope('c103_2026_et_00261','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00262','ET 14.3','14.3. O BNDES realizará o pagamento pelo treinamento em até 15 (quinze) dias após a sua conclusão.').
clause_of('c103_2026_et_00262','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',262,'14.3. O BNDES realizará o pagamento pelo treinamento em até 15 (quinze) dias após a sua conclusão.').
et_source_item('et_ocs_103_2026',262,'14.3').
et_source_location('et_ocs_103_2026',262,pages([48])).
et_specification('et_ocs_103_2026',262,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','14.3. O BNDES realizará o pagamento pelo treinamento em até 15 (quinze) dias após a sua conclusão.').
et_provenance('c103_2026_et_00262','et_ocs_103_2026',paragraphs([262])).
et_provenance_page('c103_2026_et_00262','et_ocs_103_2026',pages([48])).
et_clause_scope('c103_2026_et_00262','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00263','ET 14.4','14.4. O BNDES realizará o pagamento pelo fornecimento do equipamento em até 15 (quinze) dias após a emissão do Termo de Recebimento Definitivo da Solução.').
clause_of('c103_2026_et_00263','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',263,'14.4. O BNDES realizará o pagamento pelo fornecimento do equipamento em até 15 (quinze) dias após a emissão do Termo de Recebimento Definitivo da Solução.').
et_source_item('et_ocs_103_2026',263,'14.4').
et_source_location('et_ocs_103_2026',263,pages([48])).
et_specification('et_ocs_103_2026',263,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','14.4. O BNDES realizará o pagamento pelo fornecimento do equipamento em até 15 (quinze) dias após a emissão do Termo de Recebimento Definitivo da Solução.').
et_provenance('c103_2026_et_00263','et_ocs_103_2026',paragraphs([263])).
et_provenance_page('c103_2026_et_00263','et_ocs_103_2026',pages([48])).
et_clause_scope('c103_2026_et_00263','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00264','ET 14.5','14.5. O pagamento da assistência técnica será efetuado em 3 (três) parcelas anuais conforme descrito a seguir:').
clause_of('c103_2026_et_00264','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',264,'14.5. O pagamento da assistência técnica será efetuado em 3 (três) parcelas anuais conforme descrito a seguir:').
et_source_item('et_ocs_103_2026',264,'14.5').
et_source_location('et_ocs_103_2026',264,pages([48])).
et_specification('et_ocs_103_2026',264,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','14.5. O pagamento da assistência técnica será efetuado em 3 (três) parcelas anuais conforme descrito a seguir:').
et_provenance('c103_2026_et_00264','et_ocs_103_2026',paragraphs([264])).
et_provenance_page('c103_2026_et_00264','et_ocs_103_2026',pages([48])).
et_clause_scope('c103_2026_et_00264','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00265','ET 14.5.1','14.5.1. Primeiro ano: Mediante comprovação de que a Contratada firmou o serviço junto à fabricante em favor do BNDES para prestação nos 12 primeiros meses de contrato, após emissão de Termo de recebimento emitido pelo BNDES;').
clause_of('c103_2026_et_00265','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',265,'14.5.1. Primeiro ano: Mediante comprovação de que a Contratada firmou o serviço junto à fabricante em favor do BNDES para prestação nos 12 primeiros meses de contrato, após emissão de Termo de recebimento emitido pelo BNDES;').
et_source_item('et_ocs_103_2026',265,'14.5.1').
et_source_location('et_ocs_103_2026',265,pages([48])).
et_specification('et_ocs_103_2026',265,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','14.5.1. Primeiro ano: Mediante comprovação de que a Contratada firmou o serviço junto à fabricante em favor do BNDES para prestação nos 12 primeiros meses de contrato, após emissão de Termo de recebimento emitido pelo BNDES;').
et_provenance('c103_2026_et_00265','et_ocs_103_2026',paragraphs([265])).
et_provenance_page('c103_2026_et_00265','et_ocs_103_2026',pages([48])).
et_clause_scope('c103_2026_et_00265','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00266','ET 14.5.2','14.5.2. Segundo ano: Mediante comprovação de que a Contratada firmou o serviço junto à fabricante em favor do BNDES para prestação do 13º ao 24º meses de contrato, após emissão de Termo de recebimento emitido pelo BNDES;').
clause_of('c103_2026_et_00266','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',266,'14.5.2. Segundo ano: Mediante comprovação de que a Contratada firmou o serviço junto à fabricante em favor do BNDES para prestação do 13º ao 24º meses de contrato, após emissão de Termo de recebimento emitido pelo BNDES;').
et_source_item('et_ocs_103_2026',266,'14.5.2').
et_source_location('et_ocs_103_2026',266,pages([48])).
et_specification('et_ocs_103_2026',266,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','14.5.2. Segundo ano: Mediante comprovação de que a Contratada firmou o serviço junto à fabricante em favor do BNDES para prestação do 13º ao 24º meses de contrato, após emissão de Termo de recebimento emitido pelo BNDES;').
et_provenance('c103_2026_et_00266','et_ocs_103_2026',paragraphs([266])).
et_provenance_page('c103_2026_et_00266','et_ocs_103_2026',pages([48])).
et_clause_scope('c103_2026_et_00266','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00267','ET 14.5.3','14.5.3. Terceiro ano: Mediante comprovação de que a Contratada firmou o serviço junto à fabricante em favor do BNDES para prestação do 25º ao 36º meses de contrato, após emissão de Termo de recebimento emitido pelo BNDES;').
clause_of('c103_2026_et_00267','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',267,'14.5.3. Terceiro ano: Mediante comprovação de que a Contratada firmou o serviço junto à fabricante em favor do BNDES para prestação do 25º ao 36º meses de contrato, após emissão de Termo de recebimento emitido pelo BNDES;').
et_source_item('et_ocs_103_2026',267,'14.5.3').
et_source_location('et_ocs_103_2026',267,pages([48])).
et_specification('et_ocs_103_2026',267,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','14.5.3. Terceiro ano: Mediante comprovação de que a Contratada firmou o serviço junto à fabricante em favor do BNDES para prestação do 25º ao 36º meses de contrato, após emissão de Termo de recebimento emitido pelo BNDES;').
et_provenance('c103_2026_et_00267','et_ocs_103_2026',paragraphs([267])).
et_provenance_page('c103_2026_et_00267','et_ocs_103_2026',pages([48])).
et_clause_scope('c103_2026_et_00267','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00268','ET 14.6','14.6. O pagamento do serviço de armazenamento em nuvem será realizado mensalmente durante a vigência do contrato, e enquanto o serviço for efetivamente prestado. Caso não haja a prestação do serviço não haverá pagamento').
clause_of('c103_2026_et_00268','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',268,'14.6. O pagamento do serviço de armazenamento em nuvem será realizado mensalmente durante a vigência do contrato, e enquanto o serviço for efetivamente prestado. Caso não haja a prestação do serviço não haverá pagamento').
et_source_item('et_ocs_103_2026',268,'14.6').
et_source_location('et_ocs_103_2026',268,pages([48])).
et_specification('et_ocs_103_2026',268,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','14.6. O pagamento do serviço de armazenamento em nuvem será realizado mensalmente durante a vigência do contrato, e enquanto o serviço for efetivamente prestado. Caso não haja a prestação do serviço não haverá pagamento').
et_provenance('c103_2026_et_00268','et_ocs_103_2026',paragraphs([268])).
et_provenance_page('c103_2026_et_00268','et_ocs_103_2026',pages([48])).
et_clause_scope('c103_2026_et_00268','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00269','ET 14.7','14.7. O BNDES realizará o pagamento pela alteração do modo de exportação de dados em até 15 (quinze) dias após a emissão do Termo de Recebimento Definitivo da Alteração do Modo de Exportação de Dados.').
clause_of('c103_2026_et_00269','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',269,'14.7. O BNDES realizará o pagamento pela alteração do modo de exportação de dados em até 15 (quinze) dias após a emissão do Termo de Recebimento Definitivo da Alteração do Modo de Exportação de Dados.').
et_source_item('et_ocs_103_2026',269,'14.7').
et_source_location('et_ocs_103_2026',269,pages([48])).
et_specification('et_ocs_103_2026',269,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','14.7. O BNDES realizará o pagamento pela alteração do modo de exportação de dados em até 15 (quinze) dias após a emissão do Termo de Recebimento Definitivo da Alteração do Modo de Exportação de Dados.').
et_provenance('c103_2026_et_00269','et_ocs_103_2026',paragraphs([269])).
et_provenance_page('c103_2026_et_00269','et_ocs_103_2026',pages([48])).
et_clause_scope('c103_2026_et_00269','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00270','ET 14.8','14.8. Os pagamentos a serem efetuados em favor da CONTRATADA estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo Contratada.').
clause_of('c103_2026_et_00270','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',270,'14.8. Os pagamentos a serem efetuados em favor da CONTRATADA estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo Contratada.').
et_source_item('et_ocs_103_2026',270,'14.8').
et_source_location('et_ocs_103_2026',270,pages([48])).
et_specification('et_ocs_103_2026',270,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','14.8. Os pagamentos a serem efetuados em favor da CONTRATADA estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo Contratada.').
et_provenance('c103_2026_et_00270','et_ocs_103_2026',paragraphs([270])).
et_provenance_page('c103_2026_et_00270','et_ocs_103_2026',pages([48])).
et_clause_scope('c103_2026_et_00270','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00271','ET 14.9','14.9. Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar do montante expresso no documento fiscal ou equivalente legal os valores referentes a ajustes de pagamentos, multas e indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pela Contratada.').
clause_of('c103_2026_et_00271','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',271,'14.9. Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar do montante expresso no documento fiscal ou equivalente legal os valores referentes a ajustes de pagamentos, multas e indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pela Contratada.').
et_source_item('et_ocs_103_2026',271,'14.9').
et_source_location('et_ocs_103_2026',271,pages([48])).
et_specification('et_ocs_103_2026',271,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','14.9. Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar do montante expresso no documento fiscal ou equivalente legal os valores referentes a ajustes de pagamentos, multas e indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pela Contratada.').
et_provenance('c103_2026_et_00271','et_ocs_103_2026',paragraphs([271])).
et_provenance_page('c103_2026_et_00271','et_ocs_103_2026',pages([48])).
et_clause_scope('c103_2026_et_00271','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00272','ET 14.10','14.10. As faturas serão analisadas pelo Gestor do Contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisão, cabendo à Contratada, caso sejam encontradas divergências, emitir novas faturas com o valor correto ou comprovar a correção dos valores contestados pelo BNDES.').
clause_of('c103_2026_et_00272','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',272,'14.10. As faturas serão analisadas pelo Gestor do Contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisão, cabendo à Contratada, caso sejam encontradas divergências, emitir novas faturas com o valor correto ou comprovar a correção dos valores contestados pelo BNDES.').
et_source_item('et_ocs_103_2026',272,'14.10').
et_source_location('et_ocs_103_2026',272,pages([49])).
et_specification('et_ocs_103_2026',272,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','14.10. As faturas serão analisadas pelo Gestor do Contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisão, cabendo à Contratada, caso sejam encontradas divergências, emitir novas faturas com o valor correto ou comprovar a correção dos valores contestados pelo BNDES.').
et_provenance('c103_2026_et_00272','et_ocs_103_2026',paragraphs([272])).
et_provenance_page('c103_2026_et_00272','et_ocs_103_2026',pages([49])).
et_clause_scope('c103_2026_et_00272','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00273','ET 14.11','14.11. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou ainda as em que, nos casos de serem contestadas pelo BNDES, seja comprovada a correção dos valores, será facultado ao Contratado emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
clause_of('c103_2026_et_00273','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',273,'14.11. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou ainda as em que, nos casos de serem contestadas pelo BNDES, seja comprovada a correção dos valores, será facultado ao Contratado emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
et_source_item('et_ocs_103_2026',273,'14.11').
et_source_location('et_ocs_103_2026',273,pages([49])).
et_specification('et_ocs_103_2026',273,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','14.11. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou ainda as em que, nos casos de serem contestadas pelo BNDES, seja comprovada a correção dos valores, será facultado ao Contratado emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
et_provenance('c103_2026_et_00273','et_ocs_103_2026',paragraphs([273])).
et_provenance_page('c103_2026_et_00273','et_ocs_103_2026',pages([49])).
et_clause_scope('c103_2026_et_00273','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00274','ET 15','15. GARANTIAS').
clause_of('c103_2026_et_00274','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',274,'15. GARANTIAS').
et_source_item('et_ocs_103_2026',274,'15').
et_source_location('et_ocs_103_2026',274,pages([49])).
et_specification('et_ocs_103_2026',274,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','15. GARANTIAS').
et_provenance('c103_2026_et_00274','et_ocs_103_2026',paragraphs([274])).
et_provenance_page('c103_2026_et_00274','et_ocs_103_2026',pages([49])).
et_clause_scope('c103_2026_et_00274','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00275','ET 15.1','15.1. GARANTIA DO EQUIPAMENTO').
clause_of('c103_2026_et_00275','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',275,'15.1. GARANTIA DO EQUIPAMENTO').
et_source_item('et_ocs_103_2026',275,'15.1').
et_source_location('et_ocs_103_2026',275,pages([49])).
et_specification('et_ocs_103_2026',275,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','15.1. GARANTIA DO EQUIPAMENTO').
et_provenance('c103_2026_et_00275','et_ocs_103_2026',paragraphs([275])).
et_provenance_page('c103_2026_et_00275','et_ocs_103_2026',pages([49])).
et_clause_scope('c103_2026_et_00275','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00276','ET 15.1.1','15.1.1. A Contratada deverá prestar garantia de funcionamento do equipamento que assegure ao BNDES a solução de qualquer erro ou defeito apresentado pelo equipamento fornecido, visando o reestabelecimento das funcionalidades constantes nos respectivos manuais e documentações pertinentes.').
clause_of('c103_2026_et_00276','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',276,'15.1.1. A Contratada deverá prestar garantia de funcionamento do equipamento que assegure ao BNDES a solução de qualquer erro ou defeito apresentado pelo equipamento fornecido, visando o reestabelecimento das funcionalidades constantes nos respectivos manuais e documentações pertinentes.').
et_source_item('et_ocs_103_2026',276,'15.1.1').
et_source_location('et_ocs_103_2026',276,pages([49])).
et_specification('et_ocs_103_2026',276,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','15.1.1. A Contratada deverá prestar garantia de funcionamento do equipamento que assegure ao BNDES a solução de qualquer erro ou defeito apresentado pelo equipamento fornecido, visando o reestabelecimento das funcionalidades constantes nos respectivos manuais e documentações pertinentes.').
et_provenance('c103_2026_et_00276','et_ocs_103_2026',paragraphs([276])).
et_provenance_page('c103_2026_et_00276','et_ocs_103_2026',pages([49])).
et_clause_scope('c103_2026_et_00276','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00277','ET 15.1.2','15.1.2. Durante o prazo de garantia de funcionamento do equipamento devem ser prestados serviços de assistência técnica, compreendendo manutenção corretiva com fornecimento de peças de reposição às expensas da Contratada.').
clause_of('c103_2026_et_00277','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',277,'15.1.2. Durante o prazo de garantia de funcionamento do equipamento devem ser prestados serviços de assistência técnica, compreendendo manutenção corretiva com fornecimento de peças de reposição às expensas da Contratada.').
et_source_item('et_ocs_103_2026',277,'15.1.2').
et_source_location('et_ocs_103_2026',277,pages([49])).
et_specification('et_ocs_103_2026',277,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','15.1.2. Durante o prazo de garantia de funcionamento do equipamento devem ser prestados serviços de assistência técnica, compreendendo manutenção corretiva com fornecimento de peças de reposição às expensas da Contratada.').
et_provenance('c103_2026_et_00277','et_ocs_103_2026',paragraphs([277])).
et_provenance_page('c103_2026_et_00277','et_ocs_103_2026',pages([49])).
et_clause_scope('c103_2026_et_00277','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00278','ET 15.1.3','15.1.3. A garantia de funcionamento do equipamento deverá ser de 36 (trinta e seis) meses prorrogáveis, a critério do BNDES, por até 60 (sessenta) meses, contados a partir da data do Termo de Recebimento Definitivo da Instalação e Configuração.').
clause_of('c103_2026_et_00278','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',278,'15.1.3. A garantia de funcionamento do equipamento deverá ser de 36 (trinta e seis) meses prorrogáveis, a critério do BNDES, por até 60 (sessenta) meses, contados a partir da data do Termo de Recebimento Definitivo da Instalação e Configuração.').
et_source_item('et_ocs_103_2026',278,'15.1.3').
et_source_location('et_ocs_103_2026',278,pages([49])).
et_specification('et_ocs_103_2026',278,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','15.1.3. A garantia de funcionamento do equipamento deverá ser de 36 (trinta e seis) meses prorrogáveis, a critério do BNDES, por até 60 (sessenta) meses, contados a partir da data do Termo de Recebimento Definitivo da Instalação e Configuração.').
et_provenance('c103_2026_et_00278','et_ocs_103_2026',paragraphs([278])).
et_provenance_page('c103_2026_et_00278','et_ocs_103_2026',pages([49])).
et_clause_scope('c103_2026_et_00278','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00279','ET 15.1.4','15.1.4. Esta garantia deverá ser prestada nas instalações do DC alternativo, e/ou do DC principal, dependendo do problema a ser resolvido, em regime de 24 (vinte e quatro) horas por 7 (sete) dias (24x7) para chamadas de manutenção, inclusive em feriados e finais de semana. Deverá ser disponibilizado serviço de atendimento por telefone para abertura e acompanhamento dos chamados técnicos.').
clause_of('c103_2026_et_00279','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',279,'15.1.4. Esta garantia deverá ser prestada nas instalações do DC alternativo, e/ou do DC principal, dependendo do problema a ser resolvido, em regime de 24 (vinte e quatro) horas por 7 (sete) dias (24x7) para chamadas de manutenção, inclusive em feriados e finais de semana. Deverá ser disponibilizado serviço de atendimento por telefone para abertura e acompanhamento dos chamados técnicos.').
et_source_item('et_ocs_103_2026',279,'15.1.4').
et_source_location('et_ocs_103_2026',279,pages([49])).
et_specification('et_ocs_103_2026',279,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','15.1.4. Esta garantia deverá ser prestada nas instalações do DC alternativo, e/ou do DC principal, dependendo do problema a ser resolvido, em regime de 24 (vinte e quatro) horas por 7 (sete) dias (24x7) para chamadas de manutenção, inclusive em feriados e finais de semana. Deverá ser disponibilizado serviço de atendimento por telefone para abertura e acompanhamento dos chamados técnicos.').
et_provenance('c103_2026_et_00279','et_ocs_103_2026',paragraphs([279])).
et_provenance_page('c103_2026_et_00279','et_ocs_103_2026',pages([49])).
et_clause_scope('c103_2026_et_00279','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00280','ET 15.1.5','15.1.5. A Contratada deverá fornecer lista com todos os dados necessários para abertura de chamados técnicos (p.ex.: códigos de identificação do equipamento, descrição, versão de firmware etc.).').
clause_of('c103_2026_et_00280','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',280,'15.1.5. A Contratada deverá fornecer lista com todos os dados necessários para abertura de chamados técnicos (p.ex.: códigos de identificação do equipamento, descrição, versão de firmware etc.).').
et_source_item('et_ocs_103_2026',280,'15.1.5').
et_source_location('et_ocs_103_2026',280,pages([49])).
et_specification('et_ocs_103_2026',280,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','15.1.5. A Contratada deverá fornecer lista com todos os dados necessários para abertura de chamados técnicos (p.ex.: códigos de identificação do equipamento, descrição, versão de firmware etc.).').
et_provenance('c103_2026_et_00280','et_ocs_103_2026',paragraphs([280])).
et_provenance_page('c103_2026_et_00280','et_ocs_103_2026',pages([49])).
et_clause_scope('c103_2026_et_00280','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00281','ET 15.1.6','15.1.6. Todas as peças ou componentes utilizados, substituídos nos reparos deverão ser originais e possuir, no mínimo, o mesmo desempenho e as mesmas garantias daqueles inicialmente fornecidos. Despesas tais como').
clause_of('c103_2026_et_00281','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',281,'15.1.6. Todas as peças ou componentes utilizados, substituídos nos reparos deverão ser originais e possuir, no mínimo, o mesmo desempenho e as mesmas garantias daqueles inicialmente fornecidos. Despesas tais como').
et_source_item('et_ocs_103_2026',281,'15.1.6').
et_source_location('et_ocs_103_2026',281,pages([49])).
et_specification('et_ocs_103_2026',281,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','15.1.6. Todas as peças ou componentes utilizados, substituídos nos reparos deverão ser originais e possuir, no mínimo, o mesmo desempenho e as mesmas garantias daqueles inicialmente fornecidos. Despesas tais como').
et_provenance('c103_2026_et_00281','et_ocs_103_2026',paragraphs([281])).
et_provenance_page('c103_2026_et_00281','et_ocs_103_2026',pages([49])).
et_clause_scope('c103_2026_et_00281','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00282','ET 15.1.6','transporte, tributos e seguros do equipamento ou dos componentes substituídos são de responsabilidade da Contratada.').
clause_of('c103_2026_et_00282','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',282,'transporte, tributos e seguros do equipamento ou dos componentes substituídos são de responsabilidade da Contratada.').
et_source_item('et_ocs_103_2026',282,'pagina_50').
et_source_location('et_ocs_103_2026',282,pages([50])).
et_specification('et_ocs_103_2026',282,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','transporte, tributos e seguros do equipamento ou dos componentes substituídos são de responsabilidade da Contratada.').
et_provenance('c103_2026_et_00282','et_ocs_103_2026',paragraphs([282])).
et_provenance_page('c103_2026_et_00282','et_ocs_103_2026',pages([50])).
et_clause_scope('c103_2026_et_00282','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00283','ET 15.1.7','15.1.7. Todos os serviços prestados no âmbito da garantia de funcionamento do equipamento, bem como a eventual substituição de peças, serão realizados sem qualquer ônus para o BNDES.').
clause_of('c103_2026_et_00283','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',283,'15.1.7. Todos os serviços prestados no âmbito da garantia de funcionamento do equipamento, bem como a eventual substituição de peças, serão realizados sem qualquer ônus para o BNDES.').
et_source_item('et_ocs_103_2026',283,'15.1.7').
et_source_location('et_ocs_103_2026',283,pages([50])).
et_specification('et_ocs_103_2026',283,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','15.1.7. Todos os serviços prestados no âmbito da garantia de funcionamento do equipamento, bem como a eventual substituição de peças, serão realizados sem qualquer ônus para o BNDES.').
et_provenance('c103_2026_et_00283','et_ocs_103_2026',paragraphs([283])).
et_provenance_page('c103_2026_et_00283','et_ocs_103_2026',pages([50])).
et_clause_scope('c103_2026_et_00283','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00284','ET 15.2','15.2. GARANTIA DE FUNCIONAMENTO DO SOFTWARE').
clause_of('c103_2026_et_00284','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',284,'15.2. GARANTIA DE FUNCIONAMENTO DO SOFTWARE').
et_source_item('et_ocs_103_2026',284,'15.2').
et_source_location('et_ocs_103_2026',284,pages([50])).
et_specification('et_ocs_103_2026',284,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','15.2. GARANTIA DE FUNCIONAMENTO DO SOFTWARE').
et_provenance('c103_2026_et_00284','et_ocs_103_2026',paragraphs([284])).
et_provenance_page('c103_2026_et_00284','et_ocs_103_2026',pages([50])).
et_clause_scope('c103_2026_et_00284','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00285','ET 15.2.1','15.2.1. Os itens de software que compõem a solução serão garantidos na totalidade de seu funcionamento, com direito a atualização de versões, sempre que necessário, por um período e tempo igual à garantia dos itens de hardware.').
clause_of('c103_2026_et_00285','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',285,'15.2.1. Os itens de software que compõem a solução serão garantidos na totalidade de seu funcionamento, com direito a atualização de versões, sempre que necessário, por um período e tempo igual à garantia dos itens de hardware.').
et_source_item('et_ocs_103_2026',285,'15.2.1').
et_source_location('et_ocs_103_2026',285,pages([50])).
et_specification('et_ocs_103_2026',285,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','15.2.1. Os itens de software que compõem a solução serão garantidos na totalidade de seu funcionamento, com direito a atualização de versões, sempre que necessário, por um período e tempo igual à garantia dos itens de hardware.').
et_provenance('c103_2026_et_00285','et_ocs_103_2026',paragraphs([285])).
et_provenance_page('c103_2026_et_00285','et_ocs_103_2026',pages([50])).
et_clause_scope('c103_2026_et_00285','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00286','ET 15.2.2','15.2.2. Ao final do prazo de garantia, o BNDES passará a deter as licenças de uso do software por tempo indeterminado, na última versão disponível quando do término da garantia.').
clause_of('c103_2026_et_00286','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',286,'15.2.2. Ao final do prazo de garantia, o BNDES passará a deter as licenças de uso do software por tempo indeterminado, na última versão disponível quando do término da garantia.').
et_source_item('et_ocs_103_2026',286,'15.2.2').
et_source_location('et_ocs_103_2026',286,pages([50])).
et_specification('et_ocs_103_2026',286,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','15.2.2. Ao final do prazo de garantia, o BNDES passará a deter as licenças de uso do software por tempo indeterminado, na última versão disponível quando do término da garantia.').
et_provenance('c103_2026_et_00286','et_ocs_103_2026',paragraphs([286])).
et_provenance_page('c103_2026_et_00286','et_ocs_103_2026',pages([50])).
et_clause_scope('c103_2026_et_00286','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00287','ET 15.2.3','15.2.3. Durante o prazo de garantia deverão ser fornecidas e instaladas as correções patches.').
clause_of('c103_2026_et_00287','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',287,'15.2.3. Durante o prazo de garantia deverão ser fornecidas e instaladas as correções patches.').
et_source_item('et_ocs_103_2026',287,'15.2.3').
et_source_location('et_ocs_103_2026',287,pages([50])).
et_specification('et_ocs_103_2026',287,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','15.2.3. Durante o prazo de garantia deverão ser fornecidas e instaladas as correções patches.').
et_provenance('c103_2026_et_00287','et_ocs_103_2026',paragraphs([287])).
et_provenance_page('c103_2026_et_00287','et_ocs_103_2026',pages([50])).
et_clause_scope('c103_2026_et_00287','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00288','ET 16','16. NÍVEIS DE SERVIÇO').
clause_of('c103_2026_et_00288','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',288,'16. NÍVEIS DE SERVIÇO').
et_source_item('et_ocs_103_2026',288,'16').
et_source_location('et_ocs_103_2026',288,pages([51])).
et_specification('et_ocs_103_2026',288,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','16. NÍVEIS DE SERVIÇO').
et_provenance('c103_2026_et_00288','et_ocs_103_2026',paragraphs([288])).
et_provenance_page('c103_2026_et_00288','et_ocs_103_2026',pages([51])).
et_clause_scope('c103_2026_et_00288','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00289','ET 16.1','16.1. Com relação ao serviço de assistência técnica, a Contratada deverá garantir os Níveis Mínimos de Serviço definidos na tabela abaixo, que serão apurados pelo BNDES mensalmente durante o prazo de vigência do Contrato. Número Prazo de Máximo de Severidade Descrição Solução Ocorrências por Mês Indisponibilidade do subsistema de 4 horas Crítica 1 virtualização de cartuchos. corridas Parada ou degradação de algum elemento de hardware que ocasione perda ou degradação de funcionalidade, de desempenho ou de redundância, sem que ocorra indisponibilidade do subsistema de 48 horas Alta virtualização de cartuchos. 3 corridas Exemplos: • perda de uma porta de rede, • parada de uma ventoinha • queima de uma das fontes de alimentação Problemas com solução de contorno disponível e que pouco impactam o uso ou o desempenho do equipamento, por exemplo: • Falha em canal de 6 dias Média comunicação redundante 5 corridos • Problemas que criam algumas restrições à operação do sistema • Falha no sistema de call- home').
clause_of('c103_2026_et_00289','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',289,'16.1. Com relação ao serviço de assistência técnica, a Contratada deverá garantir os Níveis Mínimos de Serviço definidos na tabela abaixo, que serão apurados pelo BNDES mensalmente durante o prazo de vigência do Contrato. Número Prazo de Máximo de Severidade Descrição Solução Ocorrências por Mês Indisponibilidade do subsistema de 4 horas Crítica 1 virtualização de cartuchos. corridas Parada ou degradação de algum elemento de hardware que ocasione perda ou degradação de funcionalidade, de desempenho ou de redundância, sem que ocorra indisponibilidade do subsistema de 48 horas Alta virtualização de cartuchos. 3 corridas Exemplos: • perda de uma porta de rede, • parada de uma ventoinha • queima de uma das fontes de alimentação Problemas com solução de contorno disponível e que pouco impactam o uso ou o desempenho do equipamento, por exemplo: • Falha em canal de 6 dias Média comunicação redundante 5 corridos • Problemas que criam algumas restrições à operação do sistema • Falha no sistema de call- home').
et_source_item('et_ocs_103_2026',289,'16.1').
et_source_location('et_ocs_103_2026',289,pages([51])).
et_specification('et_ocs_103_2026',289,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','16.1. Com relação ao serviço de assistência técnica, a Contratada deverá garantir os Níveis Mínimos de Serviço definidos na tabela abaixo, que serão apurados pelo BNDES mensalmente durante o prazo de vigência do Contrato. Número Prazo de Máximo de Severidade Descrição Solução Ocorrências por Mês Indisponibilidade do subsistema de 4 horas Crítica 1 virtualização de cartuchos. corridas Parada ou degradação de algum elemento de hardware que ocasione perda ou degradação de funcionalidade, de desempenho ou de redundância, sem que ocorra indisponibilidade do subsistema de 48 horas Alta virtualização de cartuchos. 3 corridas Exemplos: • perda de uma porta de rede, • parada de uma ventoinha • queima de uma das fontes de alimentação Problemas com solução de contorno disponível e que pouco impactam o uso ou o desempenho do equipamento, por exemplo: • Falha em canal de 6 dias Média comunicação redundante 5 corridos • Problemas que criam algumas restrições à operação do sistema • Falha no sistema de call- home').
et_provenance('c103_2026_et_00289','et_ocs_103_2026',paragraphs([289])).
et_provenance_page('c103_2026_et_00289','et_ocs_103_2026',pages([51])).
et_clause_scope('c103_2026_et_00289','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00290','ET 16.1','Outros eventos de menor severidade, que não causem impacto no funcionamento do equipamento, bem como quaisquer 10 dias Baixa consultas para esclarecimento de 5 corridos questões técnicas, inclusive sobre a utilização dos seus softwares e utilitários (BVIR, Copy Export, Cloud Export, etc)').
clause_of('c103_2026_et_00290','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',290,'Outros eventos de menor severidade, que não causem impacto no funcionamento do equipamento, bem como quaisquer 10 dias Baixa consultas para esclarecimento de 5 corridos questões técnicas, inclusive sobre a utilização dos seus softwares e utilitários (BVIR, Copy Export, Cloud Export, etc)').
et_source_item('et_ocs_103_2026',290,'pagina_52').
et_source_location('et_ocs_103_2026',290,pages([52])).
et_specification('et_ocs_103_2026',290,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','Outros eventos de menor severidade, que não causem impacto no funcionamento do equipamento, bem como quaisquer 10 dias Baixa consultas para esclarecimento de 5 corridos questões técnicas, inclusive sobre a utilização dos seus softwares e utilitários (BVIR, Copy Export, Cloud Export, etc)').
et_provenance('c103_2026_et_00290','et_ocs_103_2026',paragraphs([290])).
et_provenance_page('c103_2026_et_00290','et_ocs_103_2026',pages([52])).
et_clause_scope('c103_2026_et_00290','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00291','ET 16.2','16.2. Com relação ao serviço de armazenamento em nuvem, a CONTRATADA deverá garantir os Níveis Mínimos de Serviço definidos na tabela abaixo, que serão apurados pelo BNDES mensalmente durante o prazo de vigência do Contrato. Número Prazo de Máximo de Severidade Descrição Solução Ocorrências por Mês Incidentes que causem indisponibilidade total de serviços, 24 horas Crítica como por exemplo a queda total da 1 corridas plataforma de armazenamento ou perda de acesso aos dados Incidentes que causem degradação no processo de armazenamento ou 96 horas recuperação de dados, sem Alta corridas 2 paralisação total. Impacto relevante, porém, contornável temporariamente. Incidentes que causam impacto moderado, sem comprometimento grave nas operações de 10 dias Média 2 armazenamento ou recuperação de corridos dados. Há alternativas de contorno até a solução definitiva. Situações com baixo impacto operacional ou solicitações de 20 dias Baixa 2 melhoria que não comprometem a corridos operação corrente.').
clause_of('c103_2026_et_00291','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',291,'16.2. Com relação ao serviço de armazenamento em nuvem, a CONTRATADA deverá garantir os Níveis Mínimos de Serviço definidos na tabela abaixo, que serão apurados pelo BNDES mensalmente durante o prazo de vigência do Contrato. Número Prazo de Máximo de Severidade Descrição Solução Ocorrências por Mês Incidentes que causem indisponibilidade total de serviços, 24 horas Crítica como por exemplo a queda total da 1 corridas plataforma de armazenamento ou perda de acesso aos dados Incidentes que causem degradação no processo de armazenamento ou 96 horas recuperação de dados, sem Alta corridas 2 paralisação total. Impacto relevante, porém, contornável temporariamente. Incidentes que causam impacto moderado, sem comprometimento grave nas operações de 10 dias Média 2 armazenamento ou recuperação de corridos dados. Há alternativas de contorno até a solução definitiva. Situações com baixo impacto operacional ou solicitações de 20 dias Baixa 2 melhoria que não comprometem a corridos operação corrente.').
et_source_item('et_ocs_103_2026',291,'16.2').
et_source_location('et_ocs_103_2026',291,pages([52])).
et_specification('et_ocs_103_2026',291,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','16.2. Com relação ao serviço de armazenamento em nuvem, a CONTRATADA deverá garantir os Níveis Mínimos de Serviço definidos na tabela abaixo, que serão apurados pelo BNDES mensalmente durante o prazo de vigência do Contrato. Número Prazo de Máximo de Severidade Descrição Solução Ocorrências por Mês Incidentes que causem indisponibilidade total de serviços, 24 horas Crítica como por exemplo a queda total da 1 corridas plataforma de armazenamento ou perda de acesso aos dados Incidentes que causem degradação no processo de armazenamento ou 96 horas recuperação de dados, sem Alta corridas 2 paralisação total. Impacto relevante, porém, contornável temporariamente. Incidentes que causam impacto moderado, sem comprometimento grave nas operações de 10 dias Média 2 armazenamento ou recuperação de corridos dados. Há alternativas de contorno até a solução definitiva. Situações com baixo impacto operacional ou solicitações de 20 dias Baixa 2 melhoria que não comprometem a corridos operação corrente.').
et_provenance('c103_2026_et_00291','et_ocs_103_2026',paragraphs([291])).
et_provenance_page('c103_2026_et_00291','et_ocs_103_2026',pages([52])).
et_clause_scope('c103_2026_et_00291','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00292','ET 16.3','16.3. Os tempos de solução correspondem ao tempo decorrido entre a abertura e o fechamento do chamado para a solução do problema.').
clause_of('c103_2026_et_00292','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',292,'16.3. Os tempos de solução correspondem ao tempo decorrido entre a abertura e o fechamento do chamado para a solução do problema.').
et_source_item('et_ocs_103_2026',292,'16.3').
et_source_location('et_ocs_103_2026',292,pages([52])).
et_specification('et_ocs_103_2026',292,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','16.3. Os tempos de solução correspondem ao tempo decorrido entre a abertura e o fechamento do chamado para a solução do problema.').
et_provenance('c103_2026_et_00292','et_ocs_103_2026',paragraphs([292])).
et_provenance_page('c103_2026_et_00292','et_ocs_103_2026',pages([52])).
et_clause_scope('c103_2026_et_00292','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00293','ET 16.4','16.4. Uma vez que os serviços serão prestados em regime ininterrupto, os tempos de solução serão computados normalmente, mesmo fora do horário comercial e em fins de semana e feriados.').
clause_of('c103_2026_et_00293','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',293,'16.4. Uma vez que os serviços serão prestados em regime ininterrupto, os tempos de solução serão computados normalmente, mesmo fora do horário comercial e em fins de semana e feriados.').
et_source_item('et_ocs_103_2026',293,'16.4').
et_source_location('et_ocs_103_2026',293,pages([53])).
et_specification('et_ocs_103_2026',293,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','16.4. Uma vez que os serviços serão prestados em regime ininterrupto, os tempos de solução serão computados normalmente, mesmo fora do horário comercial e em fins de semana e feriados.').
et_provenance('c103_2026_et_00293','et_ocs_103_2026',paragraphs([293])).
et_provenance_page('c103_2026_et_00293','et_ocs_103_2026',pages([53])).
et_clause_scope('c103_2026_et_00293','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00294','ET 16.5','16.5. Não serão considerados os tempos das paradas programadas, isto é, paradas previamente acordadas com o BNDES com antecedência mínima de 24 horas, bem como os períodos abonados pelo BNDES, em razão da ocorrência de interrupções ou degradações no funcionamento do equipamento oriundas de manutenções realizadas pelo BNDES em seu ambiente computacional.').
clause_of('c103_2026_et_00294','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',294,'16.5. Não serão considerados os tempos das paradas programadas, isto é, paradas previamente acordadas com o BNDES com antecedência mínima de 24 horas, bem como os períodos abonados pelo BNDES, em razão da ocorrência de interrupções ou degradações no funcionamento do equipamento oriundas de manutenções realizadas pelo BNDES em seu ambiente computacional.').
et_source_item('et_ocs_103_2026',294,'16.5').
et_source_location('et_ocs_103_2026',294,pages([53])).
et_specification('et_ocs_103_2026',294,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','16.5. Não serão considerados os tempos das paradas programadas, isto é, paradas previamente acordadas com o BNDES com antecedência mínima de 24 horas, bem como os períodos abonados pelo BNDES, em razão da ocorrência de interrupções ou degradações no funcionamento do equipamento oriundas de manutenções realizadas pelo BNDES em seu ambiente computacional.').
et_provenance('c103_2026_et_00294','et_ocs_103_2026',paragraphs([294])).
et_provenance_page('c103_2026_et_00294','et_ocs_103_2026',pages([53])).
et_clause_scope('c103_2026_et_00294','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00295','ET 16.6','16.6. Na hipótese de descumprimento dos prazos de solução, definidos na tabela acima, a CONTRATA estará sujeita aos ajustes de pagamento descritos no item').
clause_of('c103_2026_et_00295','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',295,'16.6. Na hipótese de descumprimento dos prazos de solução, definidos na tabela acima, a CONTRATA estará sujeita aos ajustes de pagamento descritos no item').
et_source_item('et_ocs_103_2026',295,'16.6').
et_source_location('et_ocs_103_2026',295,pages([53])).
et_specification('et_ocs_103_2026',295,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','16.6. Na hipótese de descumprimento dos prazos de solução, definidos na tabela acima, a CONTRATA estará sujeita aos ajustes de pagamento descritos no item').
et_provenance('c103_2026_et_00295','et_ocs_103_2026',paragraphs([295])).
et_provenance_page('c103_2026_et_00295','et_ocs_103_2026',pages([53])).
et_clause_scope('c103_2026_et_00295','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00296','ET 17','17.').
clause_of('c103_2026_et_00296','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',296,'17.').
et_source_item('et_ocs_103_2026',296,'17').
et_source_location('et_ocs_103_2026',296,pages([53])).
et_specification('et_ocs_103_2026',296,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','17.').
et_provenance('c103_2026_et_00296','et_ocs_103_2026',paragraphs([296])).
et_provenance_page('c103_2026_et_00296','et_ocs_103_2026',pages([53])).
et_clause_scope('c103_2026_et_00296','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00297','ET 17','17. AJUSTES DE PAGAMENTO').
clause_of('c103_2026_et_00297','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',297,'17. AJUSTES DE PAGAMENTO').
et_source_item('et_ocs_103_2026',297,'17').
et_source_location('et_ocs_103_2026',297,pages([53])).
et_specification('et_ocs_103_2026',297,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','17. AJUSTES DE PAGAMENTO').
et_provenance('c103_2026_et_00297','et_ocs_103_2026',paragraphs([297])).
et_provenance_page('c103_2026_et_00297','et_ocs_103_2026',pages([53])).
et_clause_scope('c103_2026_et_00297','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00298','ET 17.1','17.1. Na hipótese de a Contratada deixar de garantir os níveis mínimos de serviço previstos no item 16, por problemas alheios ao BNDES, a critério da autoridade competente, ficará sujeita à aplicação dos seguintes descontos no valor anual, calculados sobre o valor da mesma: Nível de serviço Número de ocorrências violado Prazo de solução mensais (por Severidade ocorrência excedente) 0,4% por hora Crítica 0,6% excedente 0,08% por hora Alta 0,4% excedente 0,16% por dia Média 0,3% excedente 0,08% por dia Baixa 0,25% excedente').
clause_of('c103_2026_et_00298','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',298,'17.1. Na hipótese de a Contratada deixar de garantir os níveis mínimos de serviço previstos no item 16, por problemas alheios ao BNDES, a critério da autoridade competente, ficará sujeita à aplicação dos seguintes descontos no valor anual, calculados sobre o valor da mesma: Nível de serviço Número de ocorrências violado Prazo de solução mensais (por Severidade ocorrência excedente) 0,4% por hora Crítica 0,6% excedente 0,08% por hora Alta 0,4% excedente 0,16% por dia Média 0,3% excedente 0,08% por dia Baixa 0,25% excedente').
et_source_item('et_ocs_103_2026',298,'17.1').
et_source_location('et_ocs_103_2026',298,pages([53])).
et_specification('et_ocs_103_2026',298,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','17.1. Na hipótese de a Contratada deixar de garantir os níveis mínimos de serviço previstos no item 16, por problemas alheios ao BNDES, a critério da autoridade competente, ficará sujeita à aplicação dos seguintes descontos no valor anual, calculados sobre o valor da mesma: Nível de serviço Número de ocorrências violado Prazo de solução mensais (por Severidade ocorrência excedente) 0,4% por hora Crítica 0,6% excedente 0,08% por hora Alta 0,4% excedente 0,16% por dia Média 0,3% excedente 0,08% por dia Baixa 0,25% excedente').
et_provenance('c103_2026_et_00298','et_ocs_103_2026',paragraphs([298])).
et_provenance_page('c103_2026_et_00298','et_ocs_103_2026',pages([53])).
et_clause_scope('c103_2026_et_00298','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00299','ET 17.2','17.2. Em caso de frações de hora ou dia, os descontos estabelecidos na tabela acima serão calculados proporcionalmente.').
clause_of('c103_2026_et_00299','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',299,'17.2. Em caso de frações de hora ou dia, os descontos estabelecidos na tabela acima serão calculados proporcionalmente.').
et_source_item('et_ocs_103_2026',299,'17.2').
et_source_location('et_ocs_103_2026',299,pages([53])).
et_specification('et_ocs_103_2026',299,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','17.2. Em caso de frações de hora ou dia, os descontos estabelecidos na tabela acima serão calculados proporcionalmente.').
et_provenance('c103_2026_et_00299','et_ocs_103_2026',paragraphs([299])).
et_provenance_page('c103_2026_et_00299','et_ocs_103_2026',pages([53])).
et_clause_scope('c103_2026_et_00299','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00300','ET 17.3','17.3. Os tempos de atendimento e, consequentemente, seus descontos serão aplicados de forma independente para cada um dos chamados, ainda que ocorram em intervalos de tempo concomitantes.').
clause_of('c103_2026_et_00300','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',300,'17.3. Os tempos de atendimento e, consequentemente, seus descontos serão aplicados de forma independente para cada um dos chamados, ainda que ocorram em intervalos de tempo concomitantes.').
et_source_item('et_ocs_103_2026',300,'17.3').
et_source_location('et_ocs_103_2026',300,pages([53])).
et_specification('et_ocs_103_2026',300,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','17.3. Os tempos de atendimento e, consequentemente, seus descontos serão aplicados de forma independente para cada um dos chamados, ainda que ocorram em intervalos de tempo concomitantes.').
et_provenance('c103_2026_et_00300','et_ocs_103_2026',paragraphs([300])).
et_provenance_page('c103_2026_et_00300','et_ocs_103_2026',pages([53])).
et_clause_scope('c103_2026_et_00300','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00301','ET 17.4','17.4. Os ajustes serão aplicados sobre o valor do pagamento anual correspondente à competência posterior àquela da ocorrência de violação dos níveis de serviço.').
clause_of('c103_2026_et_00301','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',301,'17.4. Os ajustes serão aplicados sobre o valor do pagamento anual correspondente à competência posterior àquela da ocorrência de violação dos níveis de serviço.').
et_source_item('et_ocs_103_2026',301,'17.4').
et_source_location('et_ocs_103_2026',301,pages([53])).
et_specification('et_ocs_103_2026',301,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','17.4. Os ajustes serão aplicados sobre o valor do pagamento anual correspondente à competência posterior àquela da ocorrência de violação dos níveis de serviço.').
et_provenance('c103_2026_et_00301','et_ocs_103_2026',paragraphs([301])).
et_provenance_page('c103_2026_et_00301','et_ocs_103_2026',pages([53])).
et_clause_scope('c103_2026_et_00301','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00302','ET 17.5','17.5. O pagamento dos ajustes estabelecidos no item 17 poderá ser efetuado na fatura que corresponde à competência imediatamente posterior àquela da ocorrência').
clause_of('c103_2026_et_00302','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',302,'17.5. O pagamento dos ajustes estabelecidos no item 17 poderá ser efetuado na fatura que corresponde à competência imediatamente posterior àquela da ocorrência').
et_source_item('et_ocs_103_2026',302,'17.5').
et_source_location('et_ocs_103_2026',302,pages([53])).
et_specification('et_ocs_103_2026',302,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','17.5. O pagamento dos ajustes estabelecidos no item 17 poderá ser efetuado na fatura que corresponde à competência imediatamente posterior àquela da ocorrência').
et_provenance('c103_2026_et_00302','et_ocs_103_2026',paragraphs([302])).
et_provenance_page('c103_2026_et_00302','et_ocs_103_2026',pages([53])).
et_clause_scope('c103_2026_et_00302','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00303','ET 17.5','de violação ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último ano de vigência do Contrato de prestação do serviço, quando o desconto deverá ser pago pela CONTRATADA por meio de ressarcimento financeiro (pagamento de boleto bancário, transferência para conta ou outra forma que o BNDES informar).').
clause_of('c103_2026_et_00303','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',303,'de violação ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último ano de vigência do Contrato de prestação do serviço, quando o desconto deverá ser pago pela CONTRATADA por meio de ressarcimento financeiro (pagamento de boleto bancário, transferência para conta ou outra forma que o BNDES informar).').
et_source_item('et_ocs_103_2026',303,'pagina_54').
et_source_location('et_ocs_103_2026',303,pages([54])).
et_specification('et_ocs_103_2026',303,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','de violação ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último ano de vigência do Contrato de prestação do serviço, quando o desconto deverá ser pago pela CONTRATADA por meio de ressarcimento financeiro (pagamento de boleto bancário, transferência para conta ou outra forma que o BNDES informar).').
et_provenance('c103_2026_et_00303','et_ocs_103_2026',paragraphs([303])).
et_provenance_page('c103_2026_et_00303','et_ocs_103_2026',pages([54])).
et_clause_scope('c103_2026_et_00303','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00304','ET 17.6','17.6. Os descontos efetuados no pagamento anual do serviço serão limitados a 15% (quinze por cento) de seu valor. Na hipótese em que a soma dos ajustes de pagamento exceda este limite, a Contratada estará sujeita também às penalidades previstas no item 19 .').
clause_of('c103_2026_et_00304','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',304,'17.6. Os descontos efetuados no pagamento anual do serviço serão limitados a 15% (quinze por cento) de seu valor. Na hipótese em que a soma dos ajustes de pagamento exceda este limite, a Contratada estará sujeita também às penalidades previstas no item 19 .').
et_source_item('et_ocs_103_2026',304,'17.6').
et_source_location('et_ocs_103_2026',304,pages([54])).
et_specification('et_ocs_103_2026',304,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','17.6. Os descontos efetuados no pagamento anual do serviço serão limitados a 15% (quinze por cento) de seu valor. Na hipótese em que a soma dos ajustes de pagamento exceda este limite, a Contratada estará sujeita também às penalidades previstas no item 19 .').
et_provenance('c103_2026_et_00304','et_ocs_103_2026',paragraphs([304])).
et_provenance_page('c103_2026_et_00304','et_ocs_103_2026',pages([54])).
et_clause_scope('c103_2026_et_00304','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00305','ET 18','18. OBRIGAÇÕES ESPECIAIS DA CONTRATADA Caberá à CONTRATADA cumprir as disposições regulamentares pertinentes aos serviços a serem prestados, ficando ainda responsável, além de outras obrigações estipuladas no Contrato e seus anexos, por:').
clause_of('c103_2026_et_00305','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',305,'18. OBRIGAÇÕES ESPECIAIS DA CONTRATADA Caberá à CONTRATADA cumprir as disposições regulamentares pertinentes aos serviços a serem prestados, ficando ainda responsável, além de outras obrigações estipuladas no Contrato e seus anexos, por:').
et_source_item('et_ocs_103_2026',305,'18').
et_source_location('et_ocs_103_2026',305,pages([54])).
et_specification('et_ocs_103_2026',305,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','18. OBRIGAÇÕES ESPECIAIS DA CONTRATADA Caberá à CONTRATADA cumprir as disposições regulamentares pertinentes aos serviços a serem prestados, ficando ainda responsável, além de outras obrigações estipuladas no Contrato e seus anexos, por:').
et_provenance('c103_2026_et_00305','et_ocs_103_2026',paragraphs([305])).
et_provenance_page('c103_2026_et_00305','et_ocs_103_2026',pages([54])).
et_clause_scope('c103_2026_et_00305','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00306','ET 18.1','18.1. Responder, em relação aos seus empregados, por todas as despesas decorrentes da execução dos serviços, tais como: salários, seguros de acidente, taxas, impostos, contribuições, indenizações, vale-refeição, vales-transporte e outras que porventura venham a ser criadas e exigidas pelo Poder Público;').
clause_of('c103_2026_et_00306','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',306,'18.1. Responder, em relação aos seus empregados, por todas as despesas decorrentes da execução dos serviços, tais como: salários, seguros de acidente, taxas, impostos, contribuições, indenizações, vale-refeição, vales-transporte e outras que porventura venham a ser criadas e exigidas pelo Poder Público;').
et_source_item('et_ocs_103_2026',306,'18.1').
et_source_location('et_ocs_103_2026',306,pages([54])).
et_specification('et_ocs_103_2026',306,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','18.1. Responder, em relação aos seus empregados, por todas as despesas decorrentes da execução dos serviços, tais como: salários, seguros de acidente, taxas, impostos, contribuições, indenizações, vale-refeição, vales-transporte e outras que porventura venham a ser criadas e exigidas pelo Poder Público;').
et_provenance('c103_2026_et_00306','et_ocs_103_2026',paragraphs([306])).
et_provenance_page('c103_2026_et_00306','et_ocs_103_2026',pages([54])).
et_clause_scope('c103_2026_et_00306','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00307','ET 18.2','18.2. Responder pelos danos causados diretamente ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução dos serviços. A fiscalização ou o acompanhamento pelo BNDES não excluirá ou reduzirá essa responsabilidade;').
clause_of('c103_2026_et_00307','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',307,'18.2. Responder pelos danos causados diretamente ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução dos serviços. A fiscalização ou o acompanhamento pelo BNDES não excluirá ou reduzirá essa responsabilidade;').
et_source_item('et_ocs_103_2026',307,'18.2').
et_source_location('et_ocs_103_2026',307,pages([54])).
et_specification('et_ocs_103_2026',307,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','18.2. Responder pelos danos causados diretamente ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução dos serviços. A fiscalização ou o acompanhamento pelo BNDES não excluirá ou reduzirá essa responsabilidade;').
et_provenance('c103_2026_et_00307','et_ocs_103_2026',paragraphs([307])).
et_provenance_page('c103_2026_et_00307','et_ocs_103_2026',pages([54])).
et_clause_scope('c103_2026_et_00307','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00308','ET 18.3','18.3. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços;').
clause_of('c103_2026_et_00308','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',308,'18.3. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços;').
et_source_item('et_ocs_103_2026',308,'18.3').
et_source_location('et_ocs_103_2026',308,pages([54])).
et_specification('et_ocs_103_2026',308,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','18.3. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços;').
et_provenance('c103_2026_et_00308','et_ocs_103_2026',paragraphs([308])).
et_provenance_page('c103_2026_et_00308','et_ocs_103_2026',pages([54])).
et_clause_scope('c103_2026_et_00308','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00309','ET 18.4','18.4. Implantar, de forma adequada, a supervisão permanente dos serviços, de modo a obter uma operação correta e eficaz;').
clause_of('c103_2026_et_00309','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',309,'18.4. Implantar, de forma adequada, a supervisão permanente dos serviços, de modo a obter uma operação correta e eficaz;').
et_source_item('et_ocs_103_2026',309,'18.4').
et_source_location('et_ocs_103_2026',309,pages([54])).
et_specification('et_ocs_103_2026',309,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','18.4. Implantar, de forma adequada, a supervisão permanente dos serviços, de modo a obter uma operação correta e eficaz;').
et_provenance('c103_2026_et_00309','et_ocs_103_2026',paragraphs([309])).
et_provenance_page('c103_2026_et_00309','et_ocs_103_2026',pages([54])).
et_clause_scope('c103_2026_et_00309','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00310','ET 18.5','18.5. Indicar profissional para atuar como interlocutor do Contrato junto ao BNDES, participando, sempre que solicitado, de reuniões de acompanhamento dos serviços prestados;').
clause_of('c103_2026_et_00310','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',310,'18.5. Indicar profissional para atuar como interlocutor do Contrato junto ao BNDES, participando, sempre que solicitado, de reuniões de acompanhamento dos serviços prestados;').
et_source_item('et_ocs_103_2026',310,'18.5').
et_source_location('et_ocs_103_2026',310,pages([54])).
et_specification('et_ocs_103_2026',310,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','18.5. Indicar profissional para atuar como interlocutor do Contrato junto ao BNDES, participando, sempre que solicitado, de reuniões de acompanhamento dos serviços prestados;').
et_provenance('c103_2026_et_00310','et_ocs_103_2026',paragraphs([310])).
et_provenance_page('c103_2026_et_00310','et_ocs_103_2026',pages([54])).
et_clause_scope('c103_2026_et_00310','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00311','ET 18.6','18.6. Atender prontamente quaisquer exigências do representante da Administração, no que diz respeito às necessidades do BNDES;').
clause_of('c103_2026_et_00311','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',311,'18.6. Atender prontamente quaisquer exigências do representante da Administração, no que diz respeito às necessidades do BNDES;').
et_source_item('et_ocs_103_2026',311,'18.6').
et_source_location('et_ocs_103_2026',311,pages([54])).
et_specification('et_ocs_103_2026',311,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','18.6. Atender prontamente quaisquer exigências do representante da Administração, no que diz respeito às necessidades do BNDES;').
et_provenance('c103_2026_et_00311','et_ocs_103_2026',paragraphs([311])).
et_provenance_page('c103_2026_et_00311','et_ocs_103_2026',pages([54])).
et_clause_scope('c103_2026_et_00311','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00312','ET 18.7','18.7. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES;').
clause_of('c103_2026_et_00312','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',312,'18.7. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES;').
et_source_item('et_ocs_103_2026',312,'18.7').
et_source_location('et_ocs_103_2026',312,pages([54])).
et_specification('et_ocs_103_2026',312,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','18.7. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES;').
et_provenance('c103_2026_et_00312','et_ocs_103_2026',paragraphs([312])).
et_provenance_page('c103_2026_et_00312','et_ocs_103_2026',pages([54])).
et_clause_scope('c103_2026_et_00312','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00313','ET 18.8','18.8. Identificar seus funcionários com crachás da empresa e informar ao BNDES os horários que estes efetuarão serviços nas dependências do BNDES, observando').
clause_of('c103_2026_et_00313','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',313,'18.8. Identificar seus funcionários com crachás da empresa e informar ao BNDES os horários que estes efetuarão serviços nas dependências do BNDES, observando').
et_source_item('et_ocs_103_2026',313,'18.8').
et_source_location('et_ocs_103_2026',313,pages([54])).
et_specification('et_ocs_103_2026',313,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','18.8. Identificar seus funcionários com crachás da empresa e informar ao BNDES os horários que estes efetuarão serviços nas dependências do BNDES, observando').
et_provenance('c103_2026_et_00313','et_ocs_103_2026',paragraphs([313])).
et_provenance_page('c103_2026_et_00313','et_ocs_103_2026',pages([54])).
et_clause_scope('c103_2026_et_00313','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00314','ET 18.8','todas as leis e normas regulamentadoras (NR’s) relativas à segurança do trabalho, notadamente as que integrarem a Portaria do Ministério do Trabalho MTB 3.214/78, dentre outras aplicáveis à espécie;').
clause_of('c103_2026_et_00314','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',314,'todas as leis e normas regulamentadoras (NR’s) relativas à segurança do trabalho, notadamente as que integrarem a Portaria do Ministério do Trabalho MTB 3.214/78, dentre outras aplicáveis à espécie;').
et_source_item('et_ocs_103_2026',314,'pagina_55').
et_source_location('et_ocs_103_2026',314,pages([55])).
et_specification('et_ocs_103_2026',314,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','todas as leis e normas regulamentadoras (NR’s) relativas à segurança do trabalho, notadamente as que integrarem a Portaria do Ministério do Trabalho MTB 3.214/78, dentre outras aplicáveis à espécie;').
et_provenance('c103_2026_et_00314','et_ocs_103_2026',paragraphs([314])).
et_provenance_page('c103_2026_et_00314','et_ocs_103_2026',pages([55])).
et_clause_scope('c103_2026_et_00314','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00315','ET 18.9','18.9. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização nos serviços executados;').
clause_of('c103_2026_et_00315','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',315,'18.9. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização nos serviços executados;').
et_source_item('et_ocs_103_2026',315,'18.9').
et_source_location('et_ocs_103_2026',315,pages([55])).
et_specification('et_ocs_103_2026',315,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','18.9. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização nos serviços executados;').
et_provenance('c103_2026_et_00315','et_ocs_103_2026',paragraphs([315])).
et_provenance_page('c103_2026_et_00315','et_ocs_103_2026',pages([55])).
et_clause_scope('c103_2026_et_00315','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00316','ET 18.10','18.10. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do Contrato, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
clause_of('c103_2026_et_00316','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',316,'18.10. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do Contrato, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
et_source_item('et_ocs_103_2026',316,'18.10').
et_source_location('et_ocs_103_2026',316,pages([55])).
et_specification('et_ocs_103_2026',316,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','18.10. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do Contrato, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
et_provenance('c103_2026_et_00316','et_ocs_103_2026',paragraphs([316])).
et_provenance_page('c103_2026_et_00316','et_ocs_103_2026',pages([55])).
et_clause_scope('c103_2026_et_00316','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00317','ET 18.11','18.11. Apresentar, antes do início da prestação dos serviços, e para cada profissional a ser alocado para atendimento ao BNDES, o Termo de Confidencialidade assinado, observado o modelo de Termo de Confidencialidade aprovado pelo BNDES;').
clause_of('c103_2026_et_00317','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',317,'18.11. Apresentar, antes do início da prestação dos serviços, e para cada profissional a ser alocado para atendimento ao BNDES, o Termo de Confidencialidade assinado, observado o modelo de Termo de Confidencialidade aprovado pelo BNDES;').
et_source_item('et_ocs_103_2026',317,'18.11').
et_source_location('et_ocs_103_2026',317,pages([55])).
et_specification('et_ocs_103_2026',317,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','18.11. Apresentar, antes do início da prestação dos serviços, e para cada profissional a ser alocado para atendimento ao BNDES, o Termo de Confidencialidade assinado, observado o modelo de Termo de Confidencialidade aprovado pelo BNDES;').
et_provenance('c103_2026_et_00317','et_ocs_103_2026',paragraphs([317])).
et_provenance_page('c103_2026_et_00317','et_ocs_103_2026',pages([55])).
et_clause_scope('c103_2026_et_00317','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00318','ET 18.12','18.12. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem18.10 desta Cláusula;').
clause_of('c103_2026_et_00318','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',318,'18.12. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem18.10 desta Cláusula;').
et_source_item('et_ocs_103_2026',318,'18.12').
et_source_location('et_ocs_103_2026',318,pages([55])).
et_specification('et_ocs_103_2026',318,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','18.12. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem18.10 desta Cláusula;').
et_provenance('c103_2026_et_00318','et_ocs_103_2026',paragraphs([318])).
et_provenance_page('c103_2026_et_00318','et_ocs_103_2026',pages([55])).
et_clause_scope('c103_2026_et_00318','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00319','ET 18.13','18.13. Limitar o acesso às informações aos seus gerentes, diretores, empregados e outros profissionais que estejam desempenhando ou supervisionando os trabalhos decorrentes do Contrato;').
clause_of('c103_2026_et_00319','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',319,'18.13. Limitar o acesso às informações aos seus gerentes, diretores, empregados e outros profissionais que estejam desempenhando ou supervisionando os trabalhos decorrentes do Contrato;').
et_source_item('et_ocs_103_2026',319,'18.13').
et_source_location('et_ocs_103_2026',319,pages([55])).
et_specification('et_ocs_103_2026',319,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','18.13. Limitar o acesso às informações aos seus gerentes, diretores, empregados e outros profissionais que estejam desempenhando ou supervisionando os trabalhos decorrentes do Contrato;').
et_provenance('c103_2026_et_00319','et_ocs_103_2026',paragraphs([319])).
et_provenance_page('c103_2026_et_00319','et_ocs_103_2026',pages([55])).
et_clause_scope('c103_2026_et_00319','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00320','ET 18.14','18.14. Notificar prontamente ao BNDES qualquer divulgação ou uso não autorizado de informações que porventura tomar conhecimento, adotando todas as medidas recomendadas pelo BNDES para remediar qualquer divulgação ou uso;').
clause_of('c103_2026_et_00320','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',320,'18.14. Notificar prontamente ao BNDES qualquer divulgação ou uso não autorizado de informações que porventura tomar conhecimento, adotando todas as medidas recomendadas pelo BNDES para remediar qualquer divulgação ou uso;').
et_source_item('et_ocs_103_2026',320,'18.14').
et_source_location('et_ocs_103_2026',320,pages([55])).
et_specification('et_ocs_103_2026',320,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','18.14. Notificar prontamente ao BNDES qualquer divulgação ou uso não autorizado de informações que porventura tomar conhecimento, adotando todas as medidas recomendadas pelo BNDES para remediar qualquer divulgação ou uso;').
et_provenance('c103_2026_et_00320','et_ocs_103_2026',paragraphs([320])).
et_provenance_page('c103_2026_et_00320','et_ocs_103_2026',pages([55])).
et_clause_scope('c103_2026_et_00320','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00321','ET 18.15','18.15. Não usar, copiar, duplicar ou de alguma outra forma reproduzir ou reter todas ou quaisquer informações do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES;').
clause_of('c103_2026_et_00321','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',321,'18.15. Não usar, copiar, duplicar ou de alguma outra forma reproduzir ou reter todas ou quaisquer informações do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES;').
et_source_item('et_ocs_103_2026',321,'18.15').
et_source_location('et_ocs_103_2026',321,pages([55])).
et_specification('et_ocs_103_2026',321,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','18.15. Não usar, copiar, duplicar ou de alguma outra forma reproduzir ou reter todas ou quaisquer informações do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES;').
et_provenance('c103_2026_et_00321','et_ocs_103_2026',paragraphs([321])).
et_provenance_page('c103_2026_et_00321','et_ocs_103_2026',pages([55])).
et_clause_scope('c103_2026_et_00321','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00322','ET 18.16','18.16. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo a que venha ter acesso por força do serviço;').
clause_of('c103_2026_et_00322','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',322,'18.16. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo a que venha ter acesso por força do serviço;').
et_source_item('et_ocs_103_2026',322,'18.16').
et_source_location('et_ocs_103_2026',322,pages([55])).
et_specification('et_ocs_103_2026',322,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','18.16. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo a que venha ter acesso por força do serviço;').
et_provenance('c103_2026_et_00322','et_ocs_103_2026',paragraphs([322])).
et_provenance_page('c103_2026_et_00322','et_ocs_103_2026',pages([55])).
et_clause_scope('c103_2026_et_00322','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00323','ET 18.17','18.17. Garantir que as pessoas com acesso a qualquer parte das informações do BNDES estejam avisadas de sua natureza confidencial e da obrigação relacionada a este fato;').
clause_of('c103_2026_et_00323','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',323,'18.17. Garantir que as pessoas com acesso a qualquer parte das informações do BNDES estejam avisadas de sua natureza confidencial e da obrigação relacionada a este fato;').
et_source_item('et_ocs_103_2026',323,'18.17').
et_source_location('et_ocs_103_2026',323,pages([55])).
et_specification('et_ocs_103_2026',323,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','18.17. Garantir que as pessoas com acesso a qualquer parte das informações do BNDES estejam avisadas de sua natureza confidencial e da obrigação relacionada a este fato;').
et_provenance('c103_2026_et_00323','et_ocs_103_2026',paragraphs([323])).
et_provenance_page('c103_2026_et_00323','et_ocs_103_2026',pages([55])).
et_clause_scope('c103_2026_et_00323','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00324','ET 18.18','18.18. Cumprir e obedecer a Política Corporativa de Segurança da Informação do BNDES; e').
clause_of('c103_2026_et_00324','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',324,'18.18. Cumprir e obedecer a Política Corporativa de Segurança da Informação do BNDES; e').
et_source_item('et_ocs_103_2026',324,'18.18').
et_source_location('et_ocs_103_2026',324,pages([55])).
et_specification('et_ocs_103_2026',324,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','18.18. Cumprir e obedecer a Política Corporativa de Segurança da Informação do BNDES; e').
et_provenance('c103_2026_et_00324','et_ocs_103_2026',paragraphs([324])).
et_provenance_page('c103_2026_et_00324','et_ocs_103_2026',pages([55])).
et_clause_scope('c103_2026_et_00324','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00325','ET 18.19','18.19. Devolver, impreterivelmente, ao término do Contrato, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha fornecido.').
clause_of('c103_2026_et_00325','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',325,'18.19. Devolver, impreterivelmente, ao término do Contrato, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha fornecido.').
et_source_item('et_ocs_103_2026',325,'18.19').
et_source_location('et_ocs_103_2026',325,pages([56])).
et_specification('et_ocs_103_2026',325,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','18.19. Devolver, impreterivelmente, ao término do Contrato, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha fornecido.').
et_provenance('c103_2026_et_00325','et_ocs_103_2026',paragraphs([325])).
et_provenance_page('c103_2026_et_00325','et_ocs_103_2026',pages([56])).
et_clause_scope('c103_2026_et_00325','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00326','ET 19','19. PENALIDADES').
clause_of('c103_2026_et_00326','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',326,'19. PENALIDADES').
et_source_item('et_ocs_103_2026',326,'19').
et_source_location('et_ocs_103_2026',326,pages([56])).
et_specification('et_ocs_103_2026',326,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','19. PENALIDADES').
et_provenance('c103_2026_et_00326','et_ocs_103_2026',paragraphs([326])).
et_provenance_page('c103_2026_et_00326','et_ocs_103_2026',pages([56])).
et_clause_scope('c103_2026_et_00326','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00327','ET 19.1','19.1. Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, a Contratada ficará sujeita às seguintes penalidades, observados os limites e condições previstos no Contrato:').
clause_of('c103_2026_et_00327','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',327,'19.1. Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, a Contratada ficará sujeita às seguintes penalidades, observados os limites e condições previstos no Contrato:').
et_source_item('et_ocs_103_2026',327,'19.1').
et_source_location('et_ocs_103_2026',327,pages([56])).
et_specification('et_ocs_103_2026',327,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','19.1. Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, a Contratada ficará sujeita às seguintes penalidades, observados os limites e condições previstos no Contrato:').
et_provenance('c103_2026_et_00327','et_ocs_103_2026',paragraphs([327])).
et_provenance_page('c103_2026_et_00327','et_ocs_103_2026',pages([56])).
et_clause_scope('c103_2026_et_00327','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00328','ET 19.1.1','19.1.1. Advertência;').
clause_of('c103_2026_et_00328','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',328,'19.1.1. Advertência;').
et_source_item('et_ocs_103_2026',328,'19.1.1').
et_source_location('et_ocs_103_2026',328,pages([56])).
et_specification('et_ocs_103_2026',328,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','19.1.1. Advertência;').
et_provenance('c103_2026_et_00328','et_ocs_103_2026',paragraphs([328])).
et_provenance_page('c103_2026_et_00328','et_ocs_103_2026',pages([56])).
et_clause_scope('c103_2026_et_00328','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00329','ET 19.1.2','19.1.2. Na hipótese de a Contratada deixar de garantir os níveis mínimos de serviço previstos no item 16 e sendo ultrapassado o limite de ajuste de pagamento estabelecido no item 17.6 de 15% (quinze por cento) do valor do pagamento anual, serão aplicadas multas de acordo com a tabela abaixo, aplicadas sobre o valor global referente aos serviços de assistência técnica e de armazenamento em nuvem previsto no Contrato: Severidade Penalidade Critica Até 0,4% Alta Até 0,25% Média Até 0,16% Baixa Até 0,08%').
clause_of('c103_2026_et_00329','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',329,'19.1.2. Na hipótese de a Contratada deixar de garantir os níveis mínimos de serviço previstos no item 16 e sendo ultrapassado o limite de ajuste de pagamento estabelecido no item 17.6 de 15% (quinze por cento) do valor do pagamento anual, serão aplicadas multas de acordo com a tabela abaixo, aplicadas sobre o valor global referente aos serviços de assistência técnica e de armazenamento em nuvem previsto no Contrato: Severidade Penalidade Critica Até 0,4% Alta Até 0,25% Média Até 0,16% Baixa Até 0,08%').
et_source_item('et_ocs_103_2026',329,'19.1.2').
et_source_location('et_ocs_103_2026',329,pages([56])).
et_specification('et_ocs_103_2026',329,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','19.1.2. Na hipótese de a Contratada deixar de garantir os níveis mínimos de serviço previstos no item 16 e sendo ultrapassado o limite de ajuste de pagamento estabelecido no item 17.6 de 15% (quinze por cento) do valor do pagamento anual, serão aplicadas multas de acordo com a tabela abaixo, aplicadas sobre o valor global referente aos serviços de assistência técnica e de armazenamento em nuvem previsto no Contrato: Severidade Penalidade Critica Até 0,4% Alta Até 0,25% Média Até 0,16% Baixa Até 0,08%').
et_provenance('c103_2026_et_00329','et_ocs_103_2026',paragraphs([329])).
et_provenance_page('c103_2026_et_00329','et_ocs_103_2026',pages([56])).
et_clause_scope('c103_2026_et_00329','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00330','ET 19.1.3','19.1.3. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor global do Contrato, para o descumprimento de quaisquer outras obrigações contratuais e;').
clause_of('c103_2026_et_00330','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',330,'19.1.3. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor global do Contrato, para o descumprimento de quaisquer outras obrigações contratuais e;').
et_source_item('et_ocs_103_2026',330,'19.1.3').
et_source_location('et_ocs_103_2026',330,pages([56])).
et_specification('et_ocs_103_2026',330,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','19.1.3. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor global do Contrato, para o descumprimento de quaisquer outras obrigações contratuais e;').
et_provenance('c103_2026_et_00330','et_ocs_103_2026',paragraphs([330])).
et_provenance_page('c103_2026_et_00330','et_ocs_103_2026',pages([56])).
et_clause_scope('c103_2026_et_00330','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00331','ET 19.1.4','19.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado em razão da natureza e da gravidade da infração cometida.').
clause_of('c103_2026_et_00331','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',331,'19.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado em razão da natureza e da gravidade da infração cometida.').
et_source_item('et_ocs_103_2026',331,'19.1.4').
et_source_location('et_ocs_103_2026',331,pages([56])).
et_specification('et_ocs_103_2026',331,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','19.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado em razão da natureza e da gravidade da infração cometida.').
et_provenance('c103_2026_et_00331','et_ocs_103_2026',paragraphs([331])).
et_provenance_page('c103_2026_et_00331','et_ocs_103_2026',pages([56])).
et_clause_scope('c103_2026_et_00331','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00332','ET 19.2','19.2. O total das multas aplicadas não poderá exceder a 30% (trinta por cento) do valor global do Contrato.').
clause_of('c103_2026_et_00332','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',332,'19.2. O total das multas aplicadas não poderá exceder a 30% (trinta por cento) do valor global do Contrato.').
et_source_item('et_ocs_103_2026',332,'19.2').
et_source_location('et_ocs_103_2026',332,pages([56])).
et_specification('et_ocs_103_2026',332,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','19.2. O total das multas aplicadas não poderá exceder a 30% (trinta por cento) do valor global do Contrato.').
et_provenance('c103_2026_et_00332','et_ocs_103_2026',paragraphs([332])).
et_provenance_page('c103_2026_et_00332','et_ocs_103_2026',pages([56])).
et_clause_scope('c103_2026_et_00332','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00333','ET 19.3','19.3. Em qualquer hipótese de aplicação de penalidades serão assegurados à Contratada o contraditório e a ampla defesa.').
clause_of('c103_2026_et_00333','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',333,'19.3. Em qualquer hipótese de aplicação de penalidades serão assegurados à Contratada o contraditório e a ampla defesa.').
et_source_item('et_ocs_103_2026',333,'19.3').
et_source_location('et_ocs_103_2026',333,pages([56])).
et_specification('et_ocs_103_2026',333,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','19.3. Em qualquer hipótese de aplicação de penalidades serão assegurados à Contratada o contraditório e a ampla defesa.').
et_provenance('c103_2026_et_00333','et_ocs_103_2026',paragraphs([333])).
et_provenance_page('c103_2026_et_00333','et_ocs_103_2026',pages([56])).
et_clause_scope('c103_2026_et_00333','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00334','ET 20','20. GARANTIA CONTRATUAL').
clause_of('c103_2026_et_00334','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',334,'20. GARANTIA CONTRATUAL').
et_source_item('et_ocs_103_2026',334,'20').
et_source_location('et_ocs_103_2026',334,pages([56])).
et_specification('et_ocs_103_2026',334,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','20. GARANTIA CONTRATUAL').
et_provenance('c103_2026_et_00334','et_ocs_103_2026',paragraphs([334])).
et_provenance_page('c103_2026_et_00334','et_ocs_103_2026',pages([56])).
et_clause_scope('c103_2026_et_00334','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00335','ET 20.1','20.1. A CONTRATADA deverá prestar garantia contratual, no prazo de até 10 dias úteis após a convocação pelo Gestor do Contrato, prorrogáveis a critério do BNDES, no valor equivalente a 5% (cinco por cento) sobre o valor global do contrato, na modalidade que vier a escolher, dentre as previstas no artigo 70, § 1º da Lei nº 13.303/2016.').
clause_of('c103_2026_et_00335','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',335,'20.1. A CONTRATADA deverá prestar garantia contratual, no prazo de até 10 dias úteis após a convocação pelo Gestor do Contrato, prorrogáveis a critério do BNDES, no valor equivalente a 5% (cinco por cento) sobre o valor global do contrato, na modalidade que vier a escolher, dentre as previstas no artigo 70, § 1º da Lei nº 13.303/2016.').
et_source_item('et_ocs_103_2026',335,'20.1').
et_source_location('et_ocs_103_2026',335,pages([56])).
et_specification('et_ocs_103_2026',335,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','20.1. A CONTRATADA deverá prestar garantia contratual, no prazo de até 10 dias úteis após a convocação pelo Gestor do Contrato, prorrogáveis a critério do BNDES, no valor equivalente a 5% (cinco por cento) sobre o valor global do contrato, na modalidade que vier a escolher, dentre as previstas no artigo 70, § 1º da Lei nº 13.303/2016.').
et_provenance('c103_2026_et_00335','et_ocs_103_2026',paragraphs([335])).
et_provenance_page('c103_2026_et_00335','et_ocs_103_2026',pages([56])).
et_clause_scope('c103_2026_et_00335','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00336','ET 21','21. REAJUSTE').
clause_of('c103_2026_et_00336','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',336,'21. REAJUSTE').
et_source_item('et_ocs_103_2026',336,'21').
et_source_location('et_ocs_103_2026',336,pages([57])).
et_specification('et_ocs_103_2026',336,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','21. REAJUSTE').
et_provenance('c103_2026_et_00336','et_ocs_103_2026',paragraphs([336])).
et_provenance_page('c103_2026_et_00336','et_ocs_103_2026',pages([57])).
et_clause_scope('c103_2026_et_00336','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00337','ET 21.1','21.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo.').
clause_of('c103_2026_et_00337','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',337,'21.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo.').
et_source_item('et_ocs_103_2026',337,'21.1').
et_source_location('et_ocs_103_2026',337,pages([57])).
et_specification('et_ocs_103_2026',337,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','21.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo.').
et_provenance('c103_2026_et_00337','et_ocs_103_2026',paragraphs([337])).
et_provenance_page('c103_2026_et_00337','et_ocs_103_2026',pages([57])).
et_clause_scope('c103_2026_et_00337','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00338','ET 22','22. VIGÊNCIA DO CONTRATO').
clause_of('c103_2026_et_00338','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',338,'22. VIGÊNCIA DO CONTRATO').
et_source_item('et_ocs_103_2026',338,'22').
et_source_location('et_ocs_103_2026',338,pages([57])).
et_specification('et_ocs_103_2026',338,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','22. VIGÊNCIA DO CONTRATO').
et_provenance('c103_2026_et_00338','et_ocs_103_2026',paragraphs([338])).
et_provenance_page('c103_2026_et_00338','et_ocs_103_2026',pages([57])).
et_clause_scope('c103_2026_et_00338','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00339','ET 22.1','22.1. A vigência do Contrato deverá ser conforme abaixo:').
clause_of('c103_2026_et_00339','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',339,'22.1. A vigência do Contrato deverá ser conforme abaixo:').
et_source_item('et_ocs_103_2026',339,'22.1').
et_source_location('et_ocs_103_2026',339,pages([57])).
et_specification('et_ocs_103_2026',339,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','22.1. A vigência do Contrato deverá ser conforme abaixo:').
et_provenance('c103_2026_et_00339','et_ocs_103_2026',paragraphs([339])).
et_provenance_page('c103_2026_et_00339','et_ocs_103_2026',pages([57])).
et_clause_scope('c103_2026_et_00339','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00340','ET 22.1.1','22.1.1. de até 7 (sete) meses, a contar da data da assinatura do contrato, em relação ao Fornecimento do Hardware e Software da Solução (VTS), ao Fornecimento do Hardware e Software da Atualização do VTS do DC principal, ao Serviço de Instalação e Configuração e ao Serviço de Treinamento; e').
clause_of('c103_2026_et_00340','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',340,'22.1.1. de até 7 (sete) meses, a contar da data da assinatura do contrato, em relação ao Fornecimento do Hardware e Software da Solução (VTS), ao Fornecimento do Hardware e Software da Atualização do VTS do DC principal, ao Serviço de Instalação e Configuração e ao Serviço de Treinamento; e').
et_source_item('et_ocs_103_2026',340,'22.1.1').
et_source_location('et_ocs_103_2026',340,pages([57])).
et_specification('et_ocs_103_2026',340,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','22.1.1. de até 7 (sete) meses, a contar da data da assinatura do contrato, em relação ao Fornecimento do Hardware e Software da Solução (VTS), ao Fornecimento do Hardware e Software da Atualização do VTS do DC principal, ao Serviço de Instalação e Configuração e ao Serviço de Treinamento; e').
et_provenance('c103_2026_et_00340','et_ocs_103_2026',paragraphs([340])).
et_provenance_page('c103_2026_et_00340','et_ocs_103_2026',pages([57])).
et_clause_scope('c103_2026_et_00340','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00341','ET 22.1.2','22.1.2. de 36 (trinta e seis) meses contados da data de emissão do Termo de Recebimento Definitivo da Instalação e Configuração, em relação aos serviços de Assistência Técnica e de Armazenamento em Nuvem.').
clause_of('c103_2026_et_00341','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',341,'22.1.2. de 36 (trinta e seis) meses contados da data de emissão do Termo de Recebimento Definitivo da Instalação e Configuração, em relação aos serviços de Assistência Técnica e de Armazenamento em Nuvem.').
et_source_item('et_ocs_103_2026',341,'22.1.2').
et_source_location('et_ocs_103_2026',341,pages([57])).
et_specification('et_ocs_103_2026',341,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','22.1.2. de 36 (trinta e seis) meses contados da data de emissão do Termo de Recebimento Definitivo da Instalação e Configuração, em relação aos serviços de Assistência Técnica e de Armazenamento em Nuvem.').
et_provenance('c103_2026_et_00341','et_ocs_103_2026',paragraphs([341])).
et_provenance_page('c103_2026_et_00341','et_ocs_103_2026',pages([57])).
et_clause_scope('c103_2026_et_00341','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00342','ET 22.1.3','22.1.3. Após os 36 (trinta e seis) meses de vigência do contrato mencionados no item 22.1.2 caso seja configurada a hipótese prevista no inciso II do art. 71 da Lei nº 13.303/2016, sem prejuízo de eventuais alterações legislativas posteriores, ou conforme a legislação vigente à época da prorrogação que venha a disciplinar a matéria, o BNDES poderá, de forma devidamente justificada, prorrogar o contrato por até 36 (trinta e seis) meses, mediante a concordância da CONTRATADA.').
clause_of('c103_2026_et_00342','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',342,'22.1.3. Após os 36 (trinta e seis) meses de vigência do contrato mencionados no item 22.1.2 caso seja configurada a hipótese prevista no inciso II do art. 71 da Lei nº 13.303/2016, sem prejuízo de eventuais alterações legislativas posteriores, ou conforme a legislação vigente à época da prorrogação que venha a disciplinar a matéria, o BNDES poderá, de forma devidamente justificada, prorrogar o contrato por até 36 (trinta e seis) meses, mediante a concordância da CONTRATADA.').
et_source_item('et_ocs_103_2026',342,'22.1.3').
et_source_location('et_ocs_103_2026',342,pages([57])).
et_specification('et_ocs_103_2026',342,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','22.1.3. Após os 36 (trinta e seis) meses de vigência do contrato mencionados no item 22.1.2 caso seja configurada a hipótese prevista no inciso II do art. 71 da Lei nº 13.303/2016, sem prejuízo de eventuais alterações legislativas posteriores, ou conforme a legislação vigente à época da prorrogação que venha a disciplinar a matéria, o BNDES poderá, de forma devidamente justificada, prorrogar o contrato por até 36 (trinta e seis) meses, mediante a concordância da CONTRATADA.').
et_provenance('c103_2026_et_00342','et_ocs_103_2026',paragraphs([342])).
et_provenance_page('c103_2026_et_00342','et_ocs_103_2026',pages([57])).
et_clause_scope('c103_2026_et_00342','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00343','ET 23','23. REQUISITOS PARA HABILITAÇÃO').
clause_of('c103_2026_et_00343','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',343,'23. REQUISITOS PARA HABILITAÇÃO').
et_source_item('et_ocs_103_2026',343,'23').
et_source_location('et_ocs_103_2026',343,pages([57])).
et_specification('et_ocs_103_2026',343,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','23. REQUISITOS PARA HABILITAÇÃO').
et_provenance('c103_2026_et_00343','et_ocs_103_2026',paragraphs([343])).
et_provenance_page('c103_2026_et_00343','et_ocs_103_2026',pages([57])).
et_clause_scope('c103_2026_et_00343','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00344','ET 23.1','23.1. A Licitante deverá apresentar atestado de capacidade técnica, expedido por pessoa jurídica de direito público ou privado, que comprove que a LICITANTE executou ou executa, objeto da mesma natureza ou similar ao respectivo item da presente licitação.').
clause_of('c103_2026_et_00344','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',344,'23.1. A Licitante deverá apresentar atestado de capacidade técnica, expedido por pessoa jurídica de direito público ou privado, que comprove que a LICITANTE executou ou executa, objeto da mesma natureza ou similar ao respectivo item da presente licitação.').
et_source_item('et_ocs_103_2026',344,'23.1').
et_source_location('et_ocs_103_2026',344,pages([57])).
et_specification('et_ocs_103_2026',344,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','23.1. A Licitante deverá apresentar atestado de capacidade técnica, expedido por pessoa jurídica de direito público ou privado, que comprove que a LICITANTE executou ou executa, objeto da mesma natureza ou similar ao respectivo item da presente licitação.').
et_provenance('c103_2026_et_00344','et_ocs_103_2026',paragraphs([344])).
et_provenance_page('c103_2026_et_00344','et_ocs_103_2026',pages([57])).
et_clause_scope('c103_2026_et_00344','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00345','ET 23.2','23.2. Consideram-se objetos da mesma natureza ou similares ao da presente Licitação a venda de um equipamento virtualizador de fitas com a prestação de Serviço de Suporte Técnico por, pelo menos, 12 (doze) meses consecutivos.').
clause_of('c103_2026_et_00345','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',345,'23.2. Consideram-se objetos da mesma natureza ou similares ao da presente Licitação a venda de um equipamento virtualizador de fitas com a prestação de Serviço de Suporte Técnico por, pelo menos, 12 (doze) meses consecutivos.').
et_source_item('et_ocs_103_2026',345,'23.2').
et_source_location('et_ocs_103_2026',345,pages([57])).
et_specification('et_ocs_103_2026',345,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','23.2. Consideram-se objetos da mesma natureza ou similares ao da presente Licitação a venda de um equipamento virtualizador de fitas com a prestação de Serviço de Suporte Técnico por, pelo menos, 12 (doze) meses consecutivos.').
et_provenance('c103_2026_et_00345','et_ocs_103_2026',paragraphs([345])).
et_provenance_page('c103_2026_et_00345','et_ocs_103_2026',pages([57])).
et_clause_scope('c103_2026_et_00345','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00346','ET 23.3','23.3. O atestado deverá conter as seguintes informações mínimas:').
clause_of('c103_2026_et_00346','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',346,'23.3. O atestado deverá conter as seguintes informações mínimas:').
et_source_item('et_ocs_103_2026',346,'23.3').
et_source_location('et_ocs_103_2026',346,pages([57])).
et_specification('et_ocs_103_2026',346,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','23.3. O atestado deverá conter as seguintes informações mínimas:').
et_provenance('c103_2026_et_00346','et_ocs_103_2026',paragraphs([346])).
et_provenance_page('c103_2026_et_00346','et_ocs_103_2026',pages([57])).
et_clause_scope('c103_2026_et_00346','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00347','ET 23.3.1','23.3.1. Nome comercial da(s) sociedade(s) atestante(s);').
clause_of('c103_2026_et_00347','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',347,'23.3.1. Nome comercial da(s) sociedade(s) atestante(s);').
et_source_item('et_ocs_103_2026',347,'23.3.1').
et_source_location('et_ocs_103_2026',347,pages([58])).
et_specification('et_ocs_103_2026',347,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','23.3.1. Nome comercial da(s) sociedade(s) atestante(s);').
et_provenance('c103_2026_et_00347','et_ocs_103_2026',paragraphs([347])).
et_provenance_page('c103_2026_et_00347','et_ocs_103_2026',pages([58])).
et_clause_scope('c103_2026_et_00347','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00348','ET 23.3.2','23.3.2. Descrição do objeto atestado, contendo dados que permitam a aferição de sua similaridade com o objeto licitado;').
clause_of('c103_2026_et_00348','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',348,'23.3.2. Descrição do objeto atestado, contendo dados que permitam a aferição de sua similaridade com o objeto licitado;').
et_source_item('et_ocs_103_2026',348,'23.3.2').
et_source_location('et_ocs_103_2026',348,pages([58])).
et_specification('et_ocs_103_2026',348,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','23.3.2. Descrição do objeto atestado, contendo dados que permitam a aferição de sua similaridade com o objeto licitado;').
et_provenance('c103_2026_et_00348','et_ocs_103_2026',paragraphs([348])).
et_provenance_page('c103_2026_et_00348','et_ocs_103_2026',pages([58])).
et_clause_scope('c103_2026_et_00348','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00349','ET 23.3.3','23.3.3. Data da emissão do(s) atestado(s).').
clause_of('c103_2026_et_00349','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',349,'23.3.3. Data da emissão do(s) atestado(s).').
et_source_item('et_ocs_103_2026',349,'23.3.3').
et_source_location('et_ocs_103_2026',349,pages([58])).
et_specification('et_ocs_103_2026',349,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','23.3.3. Data da emissão do(s) atestado(s).').
et_provenance('c103_2026_et_00349','et_ocs_103_2026',paragraphs([349])).
et_provenance_page('c103_2026_et_00349','et_ocs_103_2026',pages([58])).
et_clause_scope('c103_2026_et_00349','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00350','ET 23.4','23.4. Considerando a relevância dos serviços para o BNDES, serão exigidos os índices econômico-financeiros usualmente adotados no âmbito das contratações públicas, quais sejam: Liquidez Geral (LG), Liquidez Corrente (LC) e Solvência Geral (SG), observando-se que, caso os índices apresentem resultado inferior a 1, o Licitante deverá comprovar que possui patrimônio líquido ou capital social de, no mínimo, 10% (dez por cento) do valor global da contratação.').
clause_of('c103_2026_et_00350','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',350,'23.4. Considerando a relevância dos serviços para o BNDES, serão exigidos os índices econômico-financeiros usualmente adotados no âmbito das contratações públicas, quais sejam: Liquidez Geral (LG), Liquidez Corrente (LC) e Solvência Geral (SG), observando-se que, caso os índices apresentem resultado inferior a 1, o Licitante deverá comprovar que possui patrimônio líquido ou capital social de, no mínimo, 10% (dez por cento) do valor global da contratação.').
et_source_item('et_ocs_103_2026',350,'23.4').
et_source_location('et_ocs_103_2026',350,pages([58])).
et_specification('et_ocs_103_2026',350,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','23.4. Considerando a relevância dos serviços para o BNDES, serão exigidos os índices econômico-financeiros usualmente adotados no âmbito das contratações públicas, quais sejam: Liquidez Geral (LG), Liquidez Corrente (LC) e Solvência Geral (SG), observando-se que, caso os índices apresentem resultado inferior a 1, o Licitante deverá comprovar que possui patrimônio líquido ou capital social de, no mínimo, 10% (dez por cento) do valor global da contratação.').
et_provenance('c103_2026_et_00350','et_ocs_103_2026',paragraphs([350])).
et_provenance_page('c103_2026_et_00350','et_ocs_103_2026',pages([58])).
et_clause_scope('c103_2026_et_00350','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00351','ET 24','24. REQUISITOS DA PROPOSTA').
clause_of('c103_2026_et_00351','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',351,'24. REQUISITOS DA PROPOSTA').
et_source_item('et_ocs_103_2026',351,'24').
et_source_location('et_ocs_103_2026',351,pages([58])).
et_specification('et_ocs_103_2026',351,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','24. REQUISITOS DA PROPOSTA').
et_provenance('c103_2026_et_00351','et_ocs_103_2026',paragraphs([351])).
et_provenance_page('c103_2026_et_00351','et_ocs_103_2026',pages([58])).
et_clause_scope('c103_2026_et_00351','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00352','ET 24.1','24.1. Cada LICITANTE deverá cotar, em valores unitários e globais, os serviços do objeto da licitação, de acordo com as exigências do edital e seus anexos.').
clause_of('c103_2026_et_00352','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',352,'24.1. Cada LICITANTE deverá cotar, em valores unitários e globais, os serviços do objeto da licitação, de acordo com as exigências do edital e seus anexos.').
et_source_item('et_ocs_103_2026',352,'24.1').
et_source_location('et_ocs_103_2026',352,pages([58])).
et_specification('et_ocs_103_2026',352,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','24.1. Cada LICITANTE deverá cotar, em valores unitários e globais, os serviços do objeto da licitação, de acordo com as exigências do edital e seus anexos.').
et_provenance('c103_2026_et_00352','et_ocs_103_2026',paragraphs([352])).
et_provenance_page('c103_2026_et_00352','et_ocs_103_2026',pages([58])).
et_clause_scope('c103_2026_et_00352','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00353','ET 24.2','24.2. A Proposta de Preços deverá conter obrigatoriamente os seguintes itens abaixo relacionados:').
clause_of('c103_2026_et_00353','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',353,'24.2. A Proposta de Preços deverá conter obrigatoriamente os seguintes itens abaixo relacionados:').
et_source_item('et_ocs_103_2026',353,'24.2').
et_source_location('et_ocs_103_2026',353,pages([58])).
et_specification('et_ocs_103_2026',353,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','24.2. A Proposta de Preços deverá conter obrigatoriamente os seguintes itens abaixo relacionados:').
et_provenance('c103_2026_et_00353','et_ocs_103_2026',paragraphs([353])).
et_provenance_page('c103_2026_et_00353','et_ocs_103_2026',pages([58])).
et_clause_scope('c103_2026_et_00353','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00354','ET 24.2.1','24.2.1. Descrição clara do OBJETO.').
clause_of('c103_2026_et_00354','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',354,'24.2.1. Descrição clara do OBJETO.').
et_source_item('et_ocs_103_2026',354,'24.2.1').
et_source_location('et_ocs_103_2026',354,pages([58])).
et_specification('et_ocs_103_2026',354,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','24.2.1. Descrição clara do OBJETO.').
et_provenance('c103_2026_et_00354','et_ocs_103_2026',paragraphs([354])).
et_provenance_page('c103_2026_et_00354','et_ocs_103_2026',pages([58])).
et_clause_scope('c103_2026_et_00354','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00355','ET 24.2.2','24.2.2. Identificação da LICITANTE: nome, endereço completo, CEP e CNPJ.').
clause_of('c103_2026_et_00355','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',355,'24.2.2. Identificação da LICITANTE: nome, endereço completo, CEP e CNPJ.').
et_source_item('et_ocs_103_2026',355,'24.2.2').
et_source_location('et_ocs_103_2026',355,pages([58])).
et_specification('et_ocs_103_2026',355,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','24.2.2. Identificação da LICITANTE: nome, endereço completo, CEP e CNPJ.').
et_provenance('c103_2026_et_00355','et_ocs_103_2026',paragraphs([355])).
et_provenance_page('c103_2026_et_00355','et_ocs_103_2026',pages([58])).
et_clause_scope('c103_2026_et_00355','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00356','ET 24.2.3','24.2.3. Identificação do responsável, com seu CPF e e-mail.').
clause_of('c103_2026_et_00356','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',356,'24.2.3. Identificação do responsável, com seu CPF e e-mail.').
et_source_item('et_ocs_103_2026',356,'24.2.3').
et_source_location('et_ocs_103_2026',356,pages([58])).
et_specification('et_ocs_103_2026',356,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','24.2.3. Identificação do responsável, com seu CPF e e-mail.').
et_provenance('c103_2026_et_00356','et_ocs_103_2026',paragraphs([356])).
et_provenance_page('c103_2026_et_00356','et_ocs_103_2026',pages([58])).
et_clause_scope('c103_2026_et_00356','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00357','ET 24.2.4','24.2.4. Data e assinatura do responsável.').
clause_of('c103_2026_et_00357','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',357,'24.2.4. Data e assinatura do responsável.').
et_source_item('et_ocs_103_2026',357,'24.2.4').
et_source_location('et_ocs_103_2026',357,pages([58])).
et_specification('et_ocs_103_2026',357,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','24.2.4. Data e assinatura do responsável.').
et_provenance('c103_2026_et_00357','et_ocs_103_2026',paragraphs([357])).
et_provenance_page('c103_2026_et_00357','et_ocs_103_2026',pages([58])).
et_clause_scope('c103_2026_et_00357','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00358','ET 24.2.5','24.2.5. Prazo de validade da proposta.').
clause_of('c103_2026_et_00358','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',358,'24.2.5. Prazo de validade da proposta.').
et_source_item('et_ocs_103_2026',358,'24.2.5').
et_source_location('et_ocs_103_2026',358,pages([58])).
et_specification('et_ocs_103_2026',358,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','24.2.5. Prazo de validade da proposta.').
et_provenance('c103_2026_et_00358','et_ocs_103_2026',paragraphs([358])).
et_provenance_page('c103_2026_et_00358','et_ocs_103_2026',pages([58])).
et_clause_scope('c103_2026_et_00358','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00359','ET 24.3','24.3. Planilhas com as cotações, conforme modelo disponibilizado junto ao edital.').
clause_of('c103_2026_et_00359','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',359,'24.3. Planilhas com as cotações, conforme modelo disponibilizado junto ao edital.').
et_source_item('et_ocs_103_2026',359,'24.3').
et_source_location('et_ocs_103_2026',359,pages([58])).
et_specification('et_ocs_103_2026',359,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','24.3. Planilhas com as cotações, conforme modelo disponibilizado junto ao edital.').
et_provenance('c103_2026_et_00359','et_ocs_103_2026',paragraphs([359])).
et_provenance_page('c103_2026_et_00359','et_ocs_103_2026',pages([58])).
et_clause_scope('c103_2026_et_00359','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00360','ET 24.4','24.4. Os preços deverão ser preenchidos obrigatoriamente conforme o respectivo modelo de planilha disponibilizado, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela LICITANTE.').
clause_of('c103_2026_et_00360','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',360,'24.4. Os preços deverão ser preenchidos obrigatoriamente conforme o respectivo modelo de planilha disponibilizado, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela LICITANTE.').
et_source_item('et_ocs_103_2026',360,'24.4').
et_source_location('et_ocs_103_2026',360,pages([58])).
et_specification('et_ocs_103_2026',360,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','24.4. Os preços deverão ser preenchidos obrigatoriamente conforme o respectivo modelo de planilha disponibilizado, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela LICITANTE.').
et_provenance('c103_2026_et_00360','et_ocs_103_2026',paragraphs([360])).
et_provenance_page('c103_2026_et_00360','et_ocs_103_2026',pages([58])).
et_clause_scope('c103_2026_et_00360','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00361','ET 24.5','24.5. As descrições constantes nos modelos de planilhas de preços, estão apresentadas sob forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste documento, para a correta definição do material, equipamentos e serviços a serem fornecidos.').
clause_of('c103_2026_et_00361','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',361,'24.5. As descrições constantes nos modelos de planilhas de preços, estão apresentadas sob forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste documento, para a correta definição do material, equipamentos e serviços a serem fornecidos.').
et_source_item('et_ocs_103_2026',361,'24.5').
et_source_location('et_ocs_103_2026',361,pages([58])).
et_specification('et_ocs_103_2026',361,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','24.5. As descrições constantes nos modelos de planilhas de preços, estão apresentadas sob forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste documento, para a correta definição do material, equipamentos e serviços a serem fornecidos.').
et_provenance('c103_2026_et_00361','et_ocs_103_2026',paragraphs([361])).
et_provenance_page('c103_2026_et_00361','et_ocs_103_2026',pages([58])).
et_clause_scope('c103_2026_et_00361','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00362','ET 24.6','24.6. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis.').
clause_of('c103_2026_et_00362','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',362,'24.6. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis.').
et_source_item('et_ocs_103_2026',362,'24.6').
et_source_location('et_ocs_103_2026',362,pages([59])).
et_specification('et_ocs_103_2026',362,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','24.6. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis.').
et_provenance('c103_2026_et_00362','et_ocs_103_2026',paragraphs([362])).
et_provenance_page('c103_2026_et_00362','et_ocs_103_2026',pages([59])).
et_clause_scope('c103_2026_et_00362','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00363','ET 24.7','24.7. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$).').
clause_of('c103_2026_et_00363','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',363,'24.7. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$).').
et_source_item('et_ocs_103_2026',363,'24.7').
et_source_location('et_ocs_103_2026',363,pages([59])).
et_specification('et_ocs_103_2026',363,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','24.7. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$).').
et_provenance('c103_2026_et_00363','et_ocs_103_2026',paragraphs([363])).
et_provenance_page('c103_2026_et_00363','et_ocs_103_2026',pages([59])).
et_clause_scope('c103_2026_et_00363','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00364','ET 24.8','24.8. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos, a partir da data de abertura das propostas.').
clause_of('c103_2026_et_00364','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',364,'24.8. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos, a partir da data de abertura das propostas.').
et_source_item('et_ocs_103_2026',364,'24.8').
et_source_location('et_ocs_103_2026',364,pages([59])).
et_specification('et_ocs_103_2026',364,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','24.8. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos, a partir da data de abertura das propostas.').
et_provenance('c103_2026_et_00364','et_ocs_103_2026',paragraphs([364])).
et_provenance_page('c103_2026_et_00364','et_ocs_103_2026',pages([59])).
et_clause_scope('c103_2026_et_00364','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00365','ET 24.9','24.9. O valor global da proposta comercial corresponderá ao somatório dos preços globais de aquisição do equipamento, software, assistência técnica, instalação e configuração e treinamento, conforme a Planilha de Formação de Preços disponibilizada em arquivo digital no formato Excel.').
clause_of('c103_2026_et_00365','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',365,'24.9. O valor global da proposta comercial corresponderá ao somatório dos preços globais de aquisição do equipamento, software, assistência técnica, instalação e configuração e treinamento, conforme a Planilha de Formação de Preços disponibilizada em arquivo digital no formato Excel.').
et_source_item('et_ocs_103_2026',365,'24.9').
et_source_location('et_ocs_103_2026',365,pages([59])).
et_specification('et_ocs_103_2026',365,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','24.9. O valor global da proposta comercial corresponderá ao somatório dos preços globais de aquisição do equipamento, software, assistência técnica, instalação e configuração e treinamento, conforme a Planilha de Formação de Preços disponibilizada em arquivo digital no formato Excel.').
et_provenance('c103_2026_et_00365','et_ocs_103_2026',paragraphs([365])).
et_provenance_page('c103_2026_et_00365','et_ocs_103_2026',pages([59])).
et_clause_scope('c103_2026_et_00365','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00366','ET 24.10','24.10. As LICITANTES não poderão alterar a estrutura das planilhas de formação de preços sem anuência do BNDES.').
clause_of('c103_2026_et_00366','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',366,'24.10. As LICITANTES não poderão alterar a estrutura das planilhas de formação de preços sem anuência do BNDES.').
et_source_item('et_ocs_103_2026',366,'24.10').
et_source_location('et_ocs_103_2026',366,pages([59])).
et_specification('et_ocs_103_2026',366,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','24.10. As LICITANTES não poderão alterar a estrutura das planilhas de formação de preços sem anuência do BNDES.').
et_provenance('c103_2026_et_00366','et_ocs_103_2026',paragraphs([366])).
et_provenance_page('c103_2026_et_00366','et_ocs_103_2026',pages([59])).
et_clause_scope('c103_2026_et_00366','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00367','ET 24.11','24.11. Serão exigidos, para aceitação de cada proposta, os seguintes requisitos:').
clause_of('c103_2026_et_00367','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',367,'24.11. Serão exigidos, para aceitação de cada proposta, os seguintes requisitos:').
et_source_item('et_ocs_103_2026',367,'24.11').
et_source_location('et_ocs_103_2026',367,pages([59])).
et_specification('et_ocs_103_2026',367,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','24.11. Serão exigidos, para aceitação de cada proposta, os seguintes requisitos:').
et_provenance('c103_2026_et_00367','et_ocs_103_2026',paragraphs([367])).
et_provenance_page('c103_2026_et_00367','et_ocs_103_2026',pages([59])).
et_clause_scope('c103_2026_et_00367','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00368','ET 24.12','24.12. Planilha de preços, conforme modelo de planilha fornecido por arquivo digital em formato Excel junto ao Edital;').
clause_of('c103_2026_et_00368','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',368,'24.12. Planilha de preços, conforme modelo de planilha fornecido por arquivo digital em formato Excel junto ao Edital;').
et_source_item('et_ocs_103_2026',368,'24.12').
et_source_location('et_ocs_103_2026',368,pages([59])).
et_specification('et_ocs_103_2026',368,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','24.12. Planilha de preços, conforme modelo de planilha fornecido por arquivo digital em formato Excel junto ao Edital;').
et_provenance('c103_2026_et_00368','et_ocs_103_2026',paragraphs([368])).
et_provenance_page('c103_2026_et_00368','et_ocs_103_2026',pages([59])).
et_clause_scope('c103_2026_et_00368','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00369','ET 24.13','24.13. O manual/datasheet com a especificação técnica oficial do fabricante do equipamento ofertado;').
clause_of('c103_2026_et_00369','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',369,'24.13. O manual/datasheet com a especificação técnica oficial do fabricante do equipamento ofertado;').
et_source_item('et_ocs_103_2026',369,'24.13').
et_source_location('et_ocs_103_2026',369,pages([59])).
et_specification('et_ocs_103_2026',369,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','24.13. O manual/datasheet com a especificação técnica oficial do fabricante do equipamento ofertado;').
et_provenance('c103_2026_et_00369','et_ocs_103_2026',paragraphs([369])).
et_provenance_page('c103_2026_et_00369','et_ocs_103_2026',pages([59])).
et_clause_scope('c103_2026_et_00369','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00370','ET 24.14','24.14. Declaração de que a proposta comercial atende a todos os prazos, requisitos e especificações técnicas, conforme modelo definido no item 27 deste Anexo.').
clause_of('c103_2026_et_00370','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',370,'24.14. Declaração de que a proposta comercial atende a todos os prazos, requisitos e especificações técnicas, conforme modelo definido no item 27 deste Anexo.').
et_source_item('et_ocs_103_2026',370,'24.14').
et_source_location('et_ocs_103_2026',370,pages([59])).
et_specification('et_ocs_103_2026',370,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','24.14. Declaração de que a proposta comercial atende a todos os prazos, requisitos e especificações técnicas, conforme modelo definido no item 27 deste Anexo.').
et_provenance('c103_2026_et_00370','et_ocs_103_2026',paragraphs([370])).
et_provenance_page('c103_2026_et_00370','et_ocs_103_2026',pages([59])).
et_clause_scope('c103_2026_et_00370','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00371','ET 24.15','24.15. Como condição para aceitação da proposta, a equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar diligência com vistas à comprovação das características técnicas exigidas.').
clause_of('c103_2026_et_00371','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',371,'24.15. Como condição para aceitação da proposta, a equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar diligência com vistas à comprovação das características técnicas exigidas.').
et_source_item('et_ocs_103_2026',371,'24.15').
et_source_location('et_ocs_103_2026',371,pages([59])).
et_specification('et_ocs_103_2026',371,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','24.15. Como condição para aceitação da proposta, a equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar diligência com vistas à comprovação das características técnicas exigidas.').
et_provenance('c103_2026_et_00371','et_ocs_103_2026',paragraphs([371])).
et_provenance_page('c103_2026_et_00371','et_ocs_103_2026',pages([59])).
et_clause_scope('c103_2026_et_00371','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00372','ET 24.16','24.16. Caso a LICITANTE VENCEDORA não seja o próprio fabricante da solução, deverá ser apresentada declaração da própria LICITANTE de que está autorizada pelo fabricante para comercializar os equipamentos e assistência técnica descritos nestas Especificações Técnicas, e de que não obteve vantagens comerciais junto ao fabricante (registro de oportunidade).').
clause_of('c103_2026_et_00372','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',372,'24.16. Caso a LICITANTE VENCEDORA não seja o próprio fabricante da solução, deverá ser apresentada declaração da própria LICITANTE de que está autorizada pelo fabricante para comercializar os equipamentos e assistência técnica descritos nestas Especificações Técnicas, e de que não obteve vantagens comerciais junto ao fabricante (registro de oportunidade).').
et_source_item('et_ocs_103_2026',372,'24.16').
et_source_location('et_ocs_103_2026',372,pages([59])).
et_specification('et_ocs_103_2026',372,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','24.16. Caso a LICITANTE VENCEDORA não seja o próprio fabricante da solução, deverá ser apresentada declaração da própria LICITANTE de que está autorizada pelo fabricante para comercializar os equipamentos e assistência técnica descritos nestas Especificações Técnicas, e de que não obteve vantagens comerciais junto ao fabricante (registro de oportunidade).').
et_provenance('c103_2026_et_00372','et_ocs_103_2026',paragraphs([372])).
et_provenance_page('c103_2026_et_00372','et_ocs_103_2026',pages([59])).
et_clause_scope('c103_2026_et_00372','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00373','ET 25','25. PLANILHA DE PREÇOS').
clause_of('c103_2026_et_00373','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',373,'25. PLANILHA DE PREÇOS').
et_source_item('et_ocs_103_2026',373,'25').
et_source_location('et_ocs_103_2026',373,pages([59])).
et_specification('et_ocs_103_2026',373,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','25. PLANILHA DE PREÇOS').
et_provenance('c103_2026_et_00373','et_ocs_103_2026',paragraphs([373])).
et_provenance_page('c103_2026_et_00373','et_ocs_103_2026',pages([59])).
et_clause_scope('c103_2026_et_00373','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00374','ET 25.1','25.1. A Contratada deve apresentar Planilha de preços, conforme modelo de planilha fornecido por arquivo digital em formato Excel junto ao Edital.').
clause_of('c103_2026_et_00374','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',374,'25.1. A Contratada deve apresentar Planilha de preços, conforme modelo de planilha fornecido por arquivo digital em formato Excel junto ao Edital.').
et_source_item('et_ocs_103_2026',374,'25.1').
et_source_location('et_ocs_103_2026',374,pages([60])).
et_specification('et_ocs_103_2026',374,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','25.1. A Contratada deve apresentar Planilha de preços, conforme modelo de planilha fornecido por arquivo digital em formato Excel junto ao Edital.').
et_provenance('c103_2026_et_00374','et_ocs_103_2026',paragraphs([374])).
et_provenance_page('c103_2026_et_00374','et_ocs_103_2026',pages([60])).
et_clause_scope('c103_2026_et_00374','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00375','ET 26','26. VALORES ESTIMADOS E MÁXIMOS').
clause_of('c103_2026_et_00375','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',375,'26. VALORES ESTIMADOS E MÁXIMOS').
et_source_item('et_ocs_103_2026',375,'26').
et_source_location('et_ocs_103_2026',375,pages([60])).
et_specification('et_ocs_103_2026',375,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','26. VALORES ESTIMADOS E MÁXIMOS').
et_provenance('c103_2026_et_00375','et_ocs_103_2026',paragraphs([375])).
et_provenance_page('c103_2026_et_00375','et_ocs_103_2026',pages([60])).
et_clause_scope('c103_2026_et_00375','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00376','ET 26.1','26.1. O valor global máximo estimado para a contratação é de R$ 3.157.818,65 (três milhões, cento e cinquenta e sete mil, oitocentos e dezoito reais e sessenta e cinco centavos), devendo o valor unitário de cada serviço ser considerado o máximo aceito na licitação, sendo:').
clause_of('c103_2026_et_00376','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',376,'26.1. O valor global máximo estimado para a contratação é de R$ 3.157.818,65 (três milhões, cento e cinquenta e sete mil, oitocentos e dezoito reais e sessenta e cinco centavos), devendo o valor unitário de cada serviço ser considerado o máximo aceito na licitação, sendo:').
et_source_item('et_ocs_103_2026',376,'26.1').
et_source_location('et_ocs_103_2026',376,pages([60])).
et_specification('et_ocs_103_2026',376,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','26.1. O valor global máximo estimado para a contratação é de R$ 3.157.818,65 (três milhões, cento e cinquenta e sete mil, oitocentos e dezoito reais e sessenta e cinco centavos), devendo o valor unitário de cada serviço ser considerado o máximo aceito na licitação, sendo:').
et_provenance('c103_2026_et_00376','et_ocs_103_2026',paragraphs([376])).
et_provenance_page('c103_2026_et_00376','et_ocs_103_2026',pages([60])).
et_clause_scope('c103_2026_et_00376','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00377','ET 26.1.1','26.1.1. Até R$ 1.650.158,31 (um milhão, seiscentos e cinquenta mil, cento e cinquenta e oito reais e trinta e um centavos) para o item Componentes de hardware do subsistema de virtualização de fitas - VTS DC alternativo;').
clause_of('c103_2026_et_00377','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',377,'26.1.1. Até R$ 1.650.158,31 (um milhão, seiscentos e cinquenta mil, cento e cinquenta e oito reais e trinta e um centavos) para o item Componentes de hardware do subsistema de virtualização de fitas - VTS DC alternativo;').
et_source_item('et_ocs_103_2026',377,'26.1.1').
et_source_location('et_ocs_103_2026',377,pages([60])).
et_specification('et_ocs_103_2026',377,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','26.1.1. Até R$ 1.650.158,31 (um milhão, seiscentos e cinquenta mil, cento e cinquenta e oito reais e trinta e um centavos) para o item Componentes de hardware do subsistema de virtualização de fitas - VTS DC alternativo;').
et_provenance('c103_2026_et_00377','et_ocs_103_2026',paragraphs([377])).
et_provenance_page('c103_2026_et_00377','et_ocs_103_2026',pages([60])).
et_clause_scope('c103_2026_et_00377','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00378','ET 26.1.2','26.1.2. Até R$ 195.056,80 (cento e noventa e cinco mil, cinquenta e seis reais e oitenta centavos) para o item Upgrade de memória de 128GB para 256GB (VTS TS7770) para manutenção da compatibilidade de firmware entre o VTS TS7770 (DC principal) e o VTS TS7780 (DC alternativo);').
clause_of('c103_2026_et_00378','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',378,'26.1.2. Até R$ 195.056,80 (cento e noventa e cinco mil, cinquenta e seis reais e oitenta centavos) para o item Upgrade de memória de 128GB para 256GB (VTS TS7770) para manutenção da compatibilidade de firmware entre o VTS TS7770 (DC principal) e o VTS TS7780 (DC alternativo);').
et_source_item('et_ocs_103_2026',378,'26.1.2').
et_source_location('et_ocs_103_2026',378,pages([60])).
et_specification('et_ocs_103_2026',378,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','26.1.2. Até R$ 195.056,80 (cento e noventa e cinco mil, cinquenta e seis reais e oitenta centavos) para o item Upgrade de memória de 128GB para 256GB (VTS TS7770) para manutenção da compatibilidade de firmware entre o VTS TS7770 (DC principal) e o VTS TS7780 (DC alternativo);').
et_provenance('c103_2026_et_00378','et_ocs_103_2026',paragraphs([378])).
et_provenance_page('c103_2026_et_00378','et_ocs_103_2026',pages([60])).
et_clause_scope('c103_2026_et_00378','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00379','ET 26.1.3','26.1.3. Até R$ 647.027,07 (seiscentos e quarenta e sete mil, vinte e sete reais e sete centavos) para o item Assistência Técnica, para 3 anos;').
clause_of('c103_2026_et_00379','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',379,'26.1.3. Até R$ 647.027,07 (seiscentos e quarenta e sete mil, vinte e sete reais e sete centavos) para o item Assistência Técnica, para 3 anos;').
et_source_item('et_ocs_103_2026',379,'26.1.3').
et_source_location('et_ocs_103_2026',379,pages([60])).
et_specification('et_ocs_103_2026',379,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','26.1.3. Até R$ 647.027,07 (seiscentos e quarenta e sete mil, vinte e sete reais e sete centavos) para o item Assistência Técnica, para 3 anos;').
et_provenance('c103_2026_et_00379','et_ocs_103_2026',paragraphs([379])).
et_provenance_page('c103_2026_et_00379','et_ocs_103_2026',pages([60])).
et_clause_scope('c103_2026_et_00379','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00380','ET 26.1.4','26.1.4. Até R$ 236.980,00 (duzentos e trinta e seis mil, novecentos e oitenta reais) para o item Instalação e configuração da solução;').
clause_of('c103_2026_et_00380','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',380,'26.1.4. Até R$ 236.980,00 (duzentos e trinta e seis mil, novecentos e oitenta reais) para o item Instalação e configuração da solução;').
et_source_item('et_ocs_103_2026',380,'26.1.4').
et_source_location('et_ocs_103_2026',380,pages([60])).
et_specification('et_ocs_103_2026',380,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','26.1.4. Até R$ 236.980,00 (duzentos e trinta e seis mil, novecentos e oitenta reais) para o item Instalação e configuração da solução;').
et_provenance('c103_2026_et_00380','et_ocs_103_2026',paragraphs([380])).
et_provenance_page('c103_2026_et_00380','et_ocs_103_2026',pages([60])).
et_clause_scope('c103_2026_et_00380','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00381','ET 26.1.5','26.1.5. Até R$ 77.012,67 (setenta e sete mil, doze reais e sessenta e sete centavos) para o item Alteração do modo de exportação de dados para armazenamento em nuvem (opcional e sob demanda);').
clause_of('c103_2026_et_00381','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',381,'26.1.5. Até R$ 77.012,67 (setenta e sete mil, doze reais e sessenta e sete centavos) para o item Alteração do modo de exportação de dados para armazenamento em nuvem (opcional e sob demanda);').
et_source_item('et_ocs_103_2026',381,'26.1.5').
et_source_location('et_ocs_103_2026',381,pages([60])).
et_specification('et_ocs_103_2026',381,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','26.1.5. Até R$ 77.012,67 (setenta e sete mil, doze reais e sessenta e sete centavos) para o item Alteração do modo de exportação de dados para armazenamento em nuvem (opcional e sob demanda);').
et_provenance('c103_2026_et_00381','et_ocs_103_2026',paragraphs([381])).
et_provenance_page('c103_2026_et_00381','et_ocs_103_2026',pages([60])).
et_clause_scope('c103_2026_et_00381','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00382','ET 26.1.6','26.1.6. Até R$ 77.012,67 (setenta e sete mil, doze reais e sessenta e sete centavos) para o item Alteração do modo de exportação de dados para equipamento COS IBM (opcional e sob demanda);').
clause_of('c103_2026_et_00382','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',382,'26.1.6. Até R$ 77.012,67 (setenta e sete mil, doze reais e sessenta e sete centavos) para o item Alteração do modo de exportação de dados para equipamento COS IBM (opcional e sob demanda);').
et_source_item('et_ocs_103_2026',382,'26.1.6').
et_source_location('et_ocs_103_2026',382,pages([60])).
et_specification('et_ocs_103_2026',382,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','26.1.6. Até R$ 77.012,67 (setenta e sete mil, doze reais e sessenta e sete centavos) para o item Alteração do modo de exportação de dados para equipamento COS IBM (opcional e sob demanda);').
et_provenance('c103_2026_et_00382','et_ocs_103_2026',paragraphs([382])).
et_provenance_page('c103_2026_et_00382','et_ocs_103_2026',pages([60])).
et_clause_scope('c103_2026_et_00382','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00383','ET 26.1.7','26.1.7. Até R$ 206.947,80 (duzentos e seis mil, novecentos e quarenta e sete reais e oitenta centavos) para o Serviço de Armazenamento em Nuvem - até 85 TB/mês de espaço total de acesso infrequente (opcional e sob demanda) pelo período de 3 anos (36 meses); e').
clause_of('c103_2026_et_00383','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',383,'26.1.7. Até R$ 206.947,80 (duzentos e seis mil, novecentos e quarenta e sete reais e oitenta centavos) para o Serviço de Armazenamento em Nuvem - até 85 TB/mês de espaço total de acesso infrequente (opcional e sob demanda) pelo período de 3 anos (36 meses); e').
et_source_item('et_ocs_103_2026',383,'26.1.7').
et_source_location('et_ocs_103_2026',383,pages([60])).
et_specification('et_ocs_103_2026',383,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','26.1.7. Até R$ 206.947,80 (duzentos e seis mil, novecentos e quarenta e sete reais e oitenta centavos) para o Serviço de Armazenamento em Nuvem - até 85 TB/mês de espaço total de acesso infrequente (opcional e sob demanda) pelo período de 3 anos (36 meses); e').
et_provenance('c103_2026_et_00383','et_ocs_103_2026',paragraphs([383])).
et_provenance_page('c103_2026_et_00383','et_ocs_103_2026',pages([60])).
et_clause_scope('c103_2026_et_00383','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00384','ET 26.1.8','26.1.8. Até R$ 67.623,33 (sessenta e sete mil, seiscentos e vinte e três reais e trinta e três centavos) para o item Treinamento na Solução.').
clause_of('c103_2026_et_00384','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',384,'26.1.8. Até R$ 67.623,33 (sessenta e sete mil, seiscentos e vinte e três reais e trinta e três centavos) para o item Treinamento na Solução.').
et_source_item('et_ocs_103_2026',384,'26.1.8').
et_source_location('et_ocs_103_2026',384,pages([60])).
et_specification('et_ocs_103_2026',384,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','26.1.8. Até R$ 67.623,33 (sessenta e sete mil, seiscentos e vinte e três reais e trinta e três centavos) para o item Treinamento na Solução.').
et_provenance('c103_2026_et_00384','et_ocs_103_2026',paragraphs([384])).
et_provenance_page('c103_2026_et_00384','et_ocs_103_2026',pages([60])).
et_clause_scope('c103_2026_et_00384','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00385','ET 27','27. MODELO DE DECLARAÇÃO DE ATENDIMENTO AOS REQUISITOS DECLARAÇÃO DE ATENDIMENTO AOS REQUISITOS Referência: (número da Licitação) Data: __ /__ /20__ Declaro, na qualidade de representante legal da empresa _________________________, que a proposta comercial referente ao pregão ____/______ atende a todos os prazos, requisitos e especificações do Termo de Referência (ANEXO I) do edital. ____________ (nome e assinatura) ______________ Nome completo, telefone e e-mail').
clause_of('c103_2026_et_00385','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',385,'27. MODELO DE DECLARAÇÃO DE ATENDIMENTO AOS REQUISITOS DECLARAÇÃO DE ATENDIMENTO AOS REQUISITOS Referência: (número da Licitação) Data: __ /__ /20__ Declaro, na qualidade de representante legal da empresa _________________________, que a proposta comercial referente ao pregão ____/______ atende a todos os prazos, requisitos e especificações do Termo de Referência (ANEXO I) do edital. ____________ (nome e assinatura) ______________ Nome completo, telefone e e-mail').
et_source_item('et_ocs_103_2026',385,'27').
et_source_location('et_ocs_103_2026',385,pages([61])).
et_specification('et_ocs_103_2026',385,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','27. MODELO DE DECLARAÇÃO DE ATENDIMENTO AOS REQUISITOS DECLARAÇÃO DE ATENDIMENTO AOS REQUISITOS Referência: (número da Licitação) Data: __ /__ /20__ Declaro, na qualidade de representante legal da empresa _________________________, que a proposta comercial referente ao pregão ____/______ atende a todos os prazos, requisitos e especificações do Termo de Referência (ANEXO I) do edital. ____________ (nome e assinatura) ______________ Nome completo, telefone e e-mail').
et_provenance('c103_2026_et_00385','et_ocs_103_2026',paragraphs([385])).
et_provenance_page('c103_2026_et_00385','et_ocs_103_2026',pages([61])).
et_clause_scope('c103_2026_et_00385','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00386','ET 28','28. MODELO DE DECLARAÇÃO DE VISTORIA DECLARAÇÃO DE VISTORIA REF: Pregão Eletrônico nº nn/2025 – BNDES <Nome Completo>, portador do documento de identidade nº xxxxxxxxxx, expedido por xxxx e inscrito no CPF sob o nº xxx.xxx.xxx-xx, declara ter sido designado pela <nome da empresa>, inscrita no CNPJ sob o nº xx.xxx.xxx/xxxx-xx, para realizar vistoria às dependências do BNDES.').
clause_of('c103_2026_et_00386','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',386,'28. MODELO DE DECLARAÇÃO DE VISTORIA DECLARAÇÃO DE VISTORIA REF: Pregão Eletrônico nº nn/2025 – BNDES <Nome Completo>, portador do documento de identidade nº xxxxxxxxxx, expedido por xxxx e inscrito no CPF sob o nº xxx.xxx.xxx-xx, declara ter sido designado pela <nome da empresa>, inscrita no CNPJ sob o nº xx.xxx.xxx/xxxx-xx, para realizar vistoria às dependências do BNDES.').
et_source_item('et_ocs_103_2026',386,'28').
et_source_location('et_ocs_103_2026',386,pages([61])).
et_specification('et_ocs_103_2026',386,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','28. MODELO DE DECLARAÇÃO DE VISTORIA DECLARAÇÃO DE VISTORIA REF: Pregão Eletrônico nº nn/2025 – BNDES <Nome Completo>, portador do documento de identidade nº xxxxxxxxxx, expedido por xxxx e inscrito no CPF sob o nº xxx.xxx.xxx-xx, declara ter sido designado pela <nome da empresa>, inscrita no CNPJ sob o nº xx.xxx.xxx/xxxx-xx, para realizar vistoria às dependências do BNDES.').
et_provenance('c103_2026_et_00386','et_ocs_103_2026',paragraphs([386])).
et_provenance_page('c103_2026_et_00386','et_ocs_103_2026',pages([61])).
et_clause_scope('c103_2026_et_00386','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00387','ET 28','Outrossim, declara ter efetuado a referida vistoria, tendo obtido todas as informações relativas ao local e às condições de execução dos serviços objeto deste Pregão.').
clause_of('c103_2026_et_00387','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',387,'Outrossim, declara ter efetuado a referida vistoria, tendo obtido todas as informações relativas ao local e às condições de execução dos serviços objeto deste Pregão.').
et_source_item('et_ocs_103_2026',387,'pagina_62').
et_source_location('et_ocs_103_2026',387,pages([62])).
et_specification('et_ocs_103_2026',387,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','Outrossim, declara ter efetuado a referida vistoria, tendo obtido todas as informações relativas ao local e às condições de execução dos serviços objeto deste Pregão.').
et_provenance('c103_2026_et_00387','et_ocs_103_2026',paragraphs([387])).
et_provenance_page('c103_2026_et_00387','et_ocs_103_2026',pages([62])).
et_clause_scope('c103_2026_et_00387','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00388','ET 28','Local, nn de xxxxx de 2025.').
clause_of('c103_2026_et_00388','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',388,'Local, nn de xxxxx de 2025.').
et_source_item('et_ocs_103_2026',388,'pagina_62').
et_source_location('et_ocs_103_2026',388,pages([62])).
et_specification('et_ocs_103_2026',388,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','Local, nn de xxxxx de 2025.').
et_provenance('c103_2026_et_00388','et_ocs_103_2026',paragraphs([388])).
et_provenance_page('c103_2026_et_00388','et_ocs_103_2026',pages([62])).
et_clause_scope('c103_2026_et_00388','general').
contract_clause('contrato_ocs_103_2026','c103_2026_et_00389','ET 28','_________________________________ Assinatura do declarante').
clause_of('c103_2026_et_00389','contrato_ocs_103_2026').
et_source_paragraph('et_ocs_103_2026',389,'_________________________________ Assinatura do declarante').
et_source_item('et_ocs_103_2026',389,'pagina_62').
et_source_location('et_ocs_103_2026',389,pages([62])).
et_specification('et_ocs_103_2026',389,'virtual_tape_storage_equipment_cloud_backup_and_assistance','documented_item','_________________________________ Assinatura do declarante').
et_provenance('c103_2026_et_00389','et_ocs_103_2026',paragraphs([389])).
et_provenance_page('c103_2026_et_00389','et_ocs_103_2026',pages([62])).
et_clause_scope('c103_2026_et_00389','general').
et_document('et_ocs_103_2026','Contrato_OCS_103_2026.pdf','468c6bee2d2f24ae1860dbf06d9e698a3a13c38aaeb5b3253635ce5460685772').
et_document_for_contract('et_ocs_103_2026','contrato_ocs_103_2026').
et_document_pdf_pages('et_ocs_103_2026',[28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62]).
et_document_link('et_ocs_103_2026','contrato_ocs_103_2026','c103_2026_main_00004').
annex_document_status('contrato_ocs_103_2026',2,'contract_annex_document').
annex_source_unit('doc_ocs_103_2026',2,'page_63',[63],'Telefone e WhatsApp: (41) 2118-7021 manoel.ortega@vsdata.com.br / governo@vsdata.com.br MATRIZ Av. Silva Jardim, 2600 CJ 204 Curiba/ PR ANEXO II : PROPOSTA PROPOSTA COMERCIAL AO PREGÃO ELETRÔNICO Nº 008/2026 BNDES Ao, BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL BNDES EDITAL DE PREGÃO ELETRÔNICO Nº 008/2026 - BNDES NOME: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA CNPJ: 07.268.152/0004-61 ENDEREÇO: ROD. ANTONIO HEIL, 6250, KM 06 GALPAOC MODULO 38 BAIRRO: ITAIPAVA CIDADE / ESTADO: ITAJAÍ/SC CEP: 88.318-112 CONTATO: SETOR DE LICITAÇÕES TELEFONE: 41 2118-7021 E-MAIL: governo@vsdata.com.br / manoel.ortega@vsdata.com.br / bruno.teixeira@vsdata.com.br Dados da autoridade competente que assinará o contrato: Nome: Leticya Hilário Raddi Mira Cargo: Diretora de Alianças e Operações Documento de Identidade: RG 9.210.280-7 /SESP-PR CPF 066.297.469-70 Nacionalidade: Brasileiro DESCRIÇÃO DO OBJETO OFERTADO: Estamos ofertando a solução de virtualização de mídias magnéticas, Virtual Tape System (VTS), modelo IBM TS7780, composta pelos componentes 3948-F08 (IBM TS7780 Tape Frame), 3948-VEF (TS7700 Server), 3948- CFD (TS7700 Cache Controller) e 3948-XSD (TS7700 Cache Module), este último na quantidade 02 (dois), para o Data Center alternativo do BNDES, contemplando os serviços de instalação e conguração da solução, treinamento, assim como a atualização do VTS, TS7770, do Data Center principal, com incremento da memória cache da controladora 3948-VED de 128GB para 256GB, atendendo plenamente todas as especicações publicadas no edital Nº 08/2026. Para consultas dos catálogos, manuais da solução ofertada e documentação ocial da IBM, bem como comprovação da compatibilidade exigida no item 12.6 do edital, os anexos COS Durabildiade 99,9999999, TS7700 IBM Documentation Object Storage, e os seguintes sites poderão ser consultados: https://www.ibm.com/products/ts7700 https://www.ibm.com/downloads/documents/us-en/107a02ea26c8facc https://www.ibm.com/docs/en/ts7700-virtual-tape/6.1.0?topic=overview-ts7700-product-introduction https://www.ibm.com/docs/en/announcements/family-394802-ts7700-release-60 https://www.ibm.com/docs/en/announcements/ts7700-r61 https://www.ibm.com/support/pages/system/les/inline-les/White%20Paper%20- %20TS7700_R6.0%20Performance_v_1.0.pdf A VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA informa que ca assegurado o direito da proponente quanto ao reestabelecimento do equilíbrio econômico-nanceiro do contrato no caso de majoração da carga tributária efeva suportada por ela em decorrência do impacto da instuição do IBS (Imposto sobre Bens e Serviços) e da CBS (Contribuição Social sobre Bens e Serviços) pela Lei Complementar 214/2025 Para sua referência, o Contrato de Licença IBM para códigos de máquina e mais instruções são explicadas no link abaixo: h!ps://public.dhe.ibm.com/systems/support/warranty/pdfs/machcode/Z125-5468-06_09-2015_pt_BR.pdf').
annex_source_unit('doc_ocs_103_2026',2,'page_64',[64],'Telefone e WhatsApp: (41) 2118-7021 manoel.ortega@vsdata.com.br / governo@vsdata.com.br MATRIZ Av. Silva Jardim, 2600 CJ 204 Curiba/ PR https://www.ibm.com/support/pages/system/les/inline-les/GA32056736_0.pdf https://www.redbooks.ibm.com/redpapers/pdfs/redp5573.pdf https://www.redbooks.ibm.com/redpieces/pdfs/sg248464.pdf PLANILHA DE PREÇOS Valor Total máximo Item Qtd. Valor Unitário (Qtd. * Vl. Unitário) Componentes de hardware do subsistema de virtualização de 1 R$ 1.650.158,31 R$ 1.650.158,31 fitas - VTS DC alternativo Atualização do VTS do DC principal - Upgrade de memória de 128GB para 256GB (VTS TS7770) para manutenção da 1 R$ 195.056,80 R$ 195.056,80 compatibilidade de firmware entre o VTS TS7770 (DC principal) e o VTS TS7780 (DC alternativo) Componentes de software do subsistema de virtualização de 1 R$ - fitas Assistência Técnica (por ano) 3 R$ 215.675,69 R$ 647.027,07 Instalação e configuração da Solução 1 R$ 236.980,00 R$ 236.980,00 Treinamento na Solução 1 R$ 67.604,68 R$ 67.604,68 Alteração do modo de exportação de dados para 1 R$ 77.012,67 R$ 77.012,67 armazenamento em nuvem ( opcional e sob demanda ) Alteração do modo de exportação de dados para equipamento 1 R$ 77.012,67 R$ 77.012,67 COS IBM ( opcional e sob demanda) Subtotal SUB1 R$ 2.950.852,20 Valor Total máximo Item Qtd. Meses Valor Unitário TB mês (Qtd. * meses * Vl. Unitário) Serviço de Armazenamento em Nuvem - até 85 TB/mês de 85 36 R$ 67,63 R$ 206.947,80 espaço total de acesso infrequente (opcional e sob demanda) Subtotal SUB2 R$ 206.947,80 TOTAL (SUB1 + SUB2) R$ 3.157.800,00 O licitante VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA declara ter ciência e aceitar todas as exigências do Edital do Pregão em referência, bem como todas as condições de execução do objeto, propondo sua execução pelo valor global de R$ 3.157.800,00 (três milhões, cento e cinquenta e sete mil e oitocentos reais) observado(s) o(s) valor(es) unitário(s)cotado(s) na(s) planilha(s) acima. Declara ainda, conforme disposto no Anexo I da Instrução Normativa SGD/ME nº 01/2019, baseada no Acórdão nº 2.569/2018 do Plenário do TCU, a não ocorrência de registro de oportunidade, em atenção à garantia dos princípios da isonomia e da seleção da proposta mais vantajosa. Declara também que está autorizada pelo fabricante para comercializar os equipamentos e assistência técnica descritos nestas Especicações Técnicas. A VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA informa que ca assegurado o direito da proponente quanto ao reestabelecimento do equilíbrio econômico-nanceiro do contrato no caso de majoração da carga tributária efeva suportada por ela em decorrência do impacto da instuição do IBS (Imposto sobre Bens e Serviços) e da CBS (Contribuição Social sobre Bens e Serviços) pela Lei Complementar 214/2025 Para sua referência, o Contrato de Licença IBM para códigos de máquina e mais instruções são explicadas no link abaixo: h!ps://public.dhe.ibm.com/systems/support/warranty/pdfs/machcode/Z125-5468-06_09-2015_pt_BR.pdf').
annex_source_unit('doc_ocs_103_2026',2,'page_65',[65],'Telefone e WhatsApp: (41) 2118-7021 manoel.ortega@vsdata.com.br / governo@vsdata.com.br MATRIZ Av. Silva Jardim, 2600 CJ 204 Curiba/ PR Declara, outrossim, que o valor proposto inclui todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhistas, contribuições, transporte, viagens, seguro e insumos), necessários ao cumprimento integral do objeto. Declara que a proposta comercial atende a todos os prazos, requisitos e especicações técnicas; Declara que está autorizada pelo fabricante para comercializar os equipamentos e assistência técnica descritos nestas Especicações Técnicas, e que não obteve vantagens comerciais junto ao fabricante (registro de oportunidade). Declara que os produtos são novos e sem uso, sem reforma ou recondicionado e que não há previsão de ser descontinuado, durante a vigência prevista para o Contrato. Por m, o licitante VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA informa que a validade da presente proposta é de 60 (sessenta) dias. Itajaí/SC, 17 de março de 2026. LETICYA HILARIO RADDI Assinado de forma digital por LETICYA HILARIO RADDI MIRA:06629746970 MIRA:06629746970 Dados: 2026.03.17 17:18:39 -03''00'' ______________________________________________ VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA CNPJ 07.268.152/0004-61 Leticya Hilário Raddi Mira RG 9.210.280-7 /SESP-PR | CPF 066.297.469-70 Diretora de Alianças e Operações Procuradora A VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA informa que ca assegurado o direito da proponente quanto ao reestabelecimento do equilíbrio econômico-nanceiro do contrato no caso de majoração da carga tributária efeva suportada por ela em decorrência do impacto da instuição do IBS (Imposto sobre Bens e Serviços) e da CBS (Contribuição Social sobre Bens e Serviços) pela Lei Complementar 214/2025 Para sua referência, o Contrato de Licença IBM para códigos de máquina e mais instruções são explicadas no link abaixo: h!ps://public.dhe.ibm.com/systems/support/warranty/pdfs/machcode/Z125-5468-06_09-2015_pt_BR.pdf').
annex_document_status('contrato_ocs_103_2026',3,'contract_annex_document').
annex_source_unit('doc_ocs_103_2026',3,'page_66',[66],'Classificação: Controlado até a data da aprovação da contratação - Lei nº 13.303/2016 Restrição de Acesso: Empresas do Sistema BNDES ANEXO III – MATRIZ DE RISCOS A. Riscos atinentes ao tempo da execução Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Atraso na execução do objeto Período sem cobertura dos 01. Diligência da Contratada na contratual por culpa da serviços de suporte e orientação execução contratual. Contratada. técnica e aplicação de 02. O pagamento referente ao penalidades. período de 1 ano só é efetuado após a comprovação da ativação do serviço de suporte no sistema de licenciamento do fabricante. Fatos retardadores ou Período sem cobertura dos 01. Planejamento empresarial. impeditivos da execução do serviços de suporte e orientação Contrato próprios do risco técnica. ordinário da atividade empresarial ou da execução. Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Atraso na execução do objeto Período sem cobertura dos 01. Cumprimento pelo BNDES contratual por culpa do BNDES serviços de suporte e orientação das atividades necessárias a técnica. regular execução contratual. 02. O pagamento só é iniciado após o início da comprovação da prestação do serviço. Fatos retardadores ou Aumento do custo do produto 01. Revisão de preço. impeditivos da execução do e/ou do serviço. Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo ATI/DESET Página 66 Elaborado por: Revisado por: Gedir F.M. Gonçalves José F. Pereira Coordenador Analistas de Sistemas ATI/DESET/GPRO ATI/DESET/GPRO Matrícula 118168 Matrículas 200292').
annex_source_unit('doc_ocs_103_2026',3,'page_67',[67],'Classificação: Controlado até a data da aprovação da contratação - Lei nº 13.303/2016 Restrição de Acesso: Empresas do Sistema BNDES Descrição Consequência Medidas Mitigadoras BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. Variação da inflação Aumento do custo do produto Reajuste pelo ICTI. e/ou do serviço. B. Riscos da Atividade Empresarial Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Alteração de enquadramento Aumento ou diminuição do lucro 01. Planejamento tributário. tributário, em razão do resultado da Contratada. ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária. ATI/DESET Página 67 Elaborado por: Revisado por: Gedir F.M. Gonçalves José F. Pereira Coordenador Analistas de Sistemas ATI/DESET/GPRO ATI/DESET/GPRO Matrícula 118168 Matrículas 200292').
annex_source_unit('doc_ocs_103_2026',3,'page_68',[68],'Classificação: Controlado até a data da aprovação da contratação - Lei nº 13.303/2016 Restrição de Acesso: Empresas do Sistema BNDES Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Perda da condição de parceira Período sem cobertura dos 01. Negociação com fabricante comercial do fabricante por serviços de suporte e orientação para manter a prestação do parte da Contratada técnica. serviço. 02. Convocação do segundo colocado no certame. Alterações no modelo de Possível redução no número de 01. Negociação com fabricante comercialização e prestação do incidentes que podem ser para se adequar ao novo serviço pela fabricante abertos e eventual aumento do modelo. custo para prestação do serviço. C. Riscos Técnicos e Operacionais Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Impossibilidade de instalação de Problemas na operação do 01. Mapeamento de atualização e/ou correção software customizações e planejamento fornecida nos termos dos na implementação de melhorias serviços de suporte, em do software decorrência de customização realizada pelo BNDES e/ou terceiro a seu serviço ATI/DESET Página 68 Elaborado por: Revisado por: Gedir F.M. Gonçalves José F. Pereira Coordenador Analistas de Sistemas ATI/DESET/GPRO ATI/DESET/GPRO Matrícula 118168 Matrículas 200292').
annex_source_unit('doc_ocs_103_2026',3,'page_69',[69],'Classificação: Controlado até a data da aprovação da contratação - Lei nº 13.303/2016 Restrição de Acesso: Empresas do Sistema BNDES D. Riscos Tributários e Fiscais Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Responsabilização do BNDES Débito ou crédito tributário ou 01. Ressarcimento, pela por recolhimento indevido em fiscal (não tributário). Contratada, ou retenção de valor menor ou maior que o pagamento e compensação com necessário, ou ainda de valores a esta devidos, da ausência de recolhimento, quantia despendida pelo quando devido, sem que haja BNDES. culpa do BNDES. ATI/DESET Página 69 Elaborado por: Revisado por: Gedir F.M. Gonçalves José F. Pereira Coordenador Analistas de Sistemas ATI/DESET/GPRO ATI/DESET/GPRO Matrícula 118168 Matrículas 200292').
annex_document_status('contrato_ocs_103_2026',4,'signed_representative_term_as_indicated_in_pdf').
annex_source_unit('doc_ocs_103_2026',4,'page_70',[70],'ANEXO IV - TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL VS DATA COMERCIO & DISTRIBUICAO LTDA, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 103/2026, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; Página 70').
annex_source_unit('doc_ocs_103_2026',4,'page_71',[71],'II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 103/2026. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 103/2026, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 103/2026, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de Página 71').
annex_source_unit('doc_ocs_103_2026',4,'page_72',[72],'fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial, dado pessoal a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 103/2026, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais que tiver acesso em razão de seu relacionamento com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. Página 72').
annex_source_unit('doc_ocs_103_2026',4,'page_73',[73],'a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA NONA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 103/2026. DE ACORDO, RESPONSÁVEL Página 73').
annex_document_status('contrato_ocs_103_2026',5,'template_only').
annex_source_unit('doc_ocs_103_2026',5,'page_74',[74],'ANEXO V - TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS (identificação – Nome e CPF) , doravante designado simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 103/2026, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO SISTEMA BNDES; Página 74').
annex_source_unit('doc_ocs_103_2026',5,'page_75',[75],'II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 103/2026. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 103/2026, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 103/2026, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa Página 75').
annex_source_unit('doc_ocs_103_2026',5,'page_76',[76],'ou confidencial e dados pessoais a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais a que tiver acesso em razão do Contrato OCS nº 103/2026, com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e Página 76').
annex_source_unit('doc_ocs_103_2026',5,'page_77',[77],'b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, as EMPRESAS DO SISTEMA BNDES, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº 103/2026, e abrangem as informações presentes e futuras. DE ACORDO, Rio de Janeiro, de de 20 . RESPONSÁVEL Página 77').
annex_document_status('contrato_ocs_103_2026',6,'template_only').
annex_source_unit('doc_ocs_103_2026',6,'page_78',[78],'ANEXO VI – MINUTA DE TERMO DE CONFIDENCIALIDADE PARA SUBCONTRATADO ____________________________, por seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes Cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão de sua contratação pela sociedade _____ para a prestação de parcela(s) dos serviços do Contrato OCS nº 103/2026 (SRM 4400006930) às EMPRESAS DO SISTEMA BNDES, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal do BNDES, signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. listagens e documentações com informações confidenciais a que venha a ter acesso; II. documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. metodologias e ferramentas de desenvolvimento de produtos elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; e Página 78').
annex_source_unit('doc_ocs_103_2026',6,'page_79',[79],'V. documentos e informações utilizados na execução dos serviços do Contrato OCS nº 103/2026. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 103/2026, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 103/2026, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço, seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 103/2026, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. Página 79').
annex_source_unit('doc_ocs_103_2026',6,'page_80',[80],'CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará a responsabilidade civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e a sociedade _____ e abrangem as informações presentes e futuras. De Acordo, Rio de Janeiro, ___ de __________ de ___. Representante Legal do Subcontratado: ______________________________ Página 80').
document_unit_parent('c103_2026_norm_0001','c103_2026_main_00004').
contract_provenance('c103_2026_norm_0001','doc_ocs_103_2026',paragraphs([4])).
contract_provenance_page('c103_2026_norm_0001','doc_ocs_103_2026',pages([1])).
contract_clause('contrato_ocs_103_2026','c103_2026_norm_0001','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a aquisição de solução de virtualização de mídias magnéticas, Virtual Tape System (VTS), modelo IBM TS7780 (3948-VEF), para o Data Center alternativo do BNDES, contemplando a contratação dos serviços de instalação e configuração da solução, treinamento, atualização do VTS do Data Center principal, serviço').
clause_of('c103_2026_norm_0001','contrato_ocs_103_2026').
contract_legal_relation('c103_2026_norm_0001','duty_to_act','c103_2026_provider','perform_contracted_service','none','general').
contract_action_target('c103_2026_norm_0001','perform_contracted_service','virtual_tape_storage_equipment_cloud_backup_and_assistance').
action_type('perform_contracted_service').
action_label('perform_contracted_service','perform contracted service').
instance_of('c103_2026_lm_0001','duty_to_act').
instance_of('c103_2026_lm_0001','hsp_burden_or_lack').
legal_moment_source('c103_2026_lm_0001','c103_2026_norm_0001').
legal_moment_bearer('c103_2026_lm_0001','c103_2026_provider').
legal_moment_action('c103_2026_lm_0001','perform_contracted_service').
legal_moment_condition('c103_2026_lm_0001','none').
legal_moment_part_of_agreement('c103_2026_lm_0001','contrato_ocs_103_2026').
legal_relation_instance('c103_2026_norm_0001','duty_to_act','c103_2026_provider','perform_contracted_service').
document_unit_parent('c103_2026_norm_0002','c103_2026_main_00155').
contract_provenance('c103_2026_norm_0002','doc_ocs_103_2026',paragraphs([155])).
contract_provenance_page('c103_2026_norm_0002','doc_ocs_103_2026',pages([20])).
contract_clause('contrato_ocs_103_2026','c103_2026_norm_0002','CLÁUSULA DÉCIMA QUINTA– OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, Alexandre Britto Goulart, que atualmente exerce a função de Coordenador de Serviços da ATI/DESET/GPRO, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c103_2026_norm_0002','contrato_ocs_103_2026').
contract_legal_relation('c103_2026_norm_0002','right_to_action','c103_2026_customer','audit_contract_execution','none','general').
contract_action_target('c103_2026_norm_0002','audit_contract_execution','contract_execution').
action_type('audit_contract_execution').
action_label('audit_contract_execution','audit contract execution').
instance_of('c103_2026_lm_0002','right_to_action').
instance_of('c103_2026_lm_0002','sc_entitlement').
legal_moment_source('c103_2026_lm_0002','c103_2026_norm_0002').
legal_moment_bearer('c103_2026_lm_0002','c103_2026_customer').
legal_moment_action('c103_2026_lm_0002','audit_contract_execution').
legal_moment_condition('c103_2026_lm_0002','none').
legal_moment_part_of_agreement('c103_2026_lm_0002','contrato_ocs_103_2026').
legal_relation_instance('c103_2026_norm_0002','right_to_action','c103_2026_customer','audit_contract_execution').
document_unit_parent('c103_2026_norm_0003','c103_2026_main_00129').
contract_provenance('c103_2026_norm_0003','doc_ocs_103_2026',paragraphs([129])).
contract_provenance_page('c103_2026_norm_0003','doc_ocs_103_2026',pages([16])).
contract_clause('contrato_ocs_103_2026','c103_2026_norm_0003','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c103_2026_norm_0003','contrato_ocs_103_2026').
contract_legal_relation('c103_2026_norm_0003','duty_to_act','c103_2026_provider','comply_with_signed_confidentiality_term','none','general').
contract_action_target('c103_2026_norm_0003','comply_with_signed_confidentiality_term','representative_confidentiality_term').
action_type('comply_with_signed_confidentiality_term').
action_label('comply_with_signed_confidentiality_term','comply with signed confidentiality term').
instance_of('c103_2026_lm_0003','duty_to_act').
instance_of('c103_2026_lm_0003','hsp_burden_or_lack').
legal_moment_source('c103_2026_lm_0003','c103_2026_norm_0003').
legal_moment_bearer('c103_2026_lm_0003','c103_2026_provider').
legal_moment_action('c103_2026_lm_0003','comply_with_signed_confidentiality_term').
legal_moment_condition('c103_2026_lm_0003','none').
legal_moment_part_of_agreement('c103_2026_lm_0003','contrato_ocs_103_2026').
legal_relation_instance('c103_2026_norm_0003','duty_to_act','c103_2026_provider','comply_with_signed_confidentiality_term').
document_unit_parent('c103_2026_norm_0004','c103_2026_main_00107').
contract_provenance('c103_2026_norm_0004','doc_ocs_103_2026',paragraphs([107])).
contract_provenance_page('c103_2026_norm_0004','doc_ocs_103_2026',pages([14])).
contract_clause('contrato_ocs_103_2026','c103_2026_norm_0004','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IX. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
clause_of('c103_2026_norm_0004','contrato_ocs_103_2026').
contract_legal_relation('c103_2026_norm_0004','duty_to_act','c103_2026_provider','return_customer_resources','at_contract_end_if_provided','general').
contract_action_target('c103_2026_norm_0004','return_customer_resources','customer_resources').
action_type('return_customer_resources').
action_label('return_customer_resources','return customer resources').
instance_of('c103_2026_lm_0004','duty_to_act').
instance_of('c103_2026_lm_0004','hsp_burden_or_lack').
legal_moment_source('c103_2026_lm_0004','c103_2026_norm_0004').
legal_moment_bearer('c103_2026_lm_0004','c103_2026_provider').
legal_moment_action('c103_2026_lm_0004','return_customer_resources').
legal_moment_condition('c103_2026_lm_0004','at_contract_end_if_provided').
legal_moment_part_of_agreement('c103_2026_lm_0004','contrato_ocs_103_2026').
document_unit_parent('c103_2026_norm_0005','c103_2026_main_00107').
contract_provenance('c103_2026_norm_0005','doc_ocs_103_2026',paragraphs([107])).
contract_provenance_page('c103_2026_norm_0005','doc_ocs_103_2026',pages([14])).
contract_clause('contrato_ocs_103_2026','c103_2026_norm_0005','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IX. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
clause_of('c103_2026_norm_0005','contrato_ocs_103_2026').
contract_legal_relation('c103_2026_norm_0005','duty_to_act','c103_2026_provider','revoke_professional_access_profiles','at_contract_end_if_existing','general').
contract_action_target('c103_2026_norm_0005','revoke_professional_access_profiles','provider_staff_access_profiles').
action_type('revoke_professional_access_profiles').
action_label('revoke_professional_access_profiles','revoke professional access profiles').
instance_of('c103_2026_lm_0005','duty_to_act').
instance_of('c103_2026_lm_0005','hsp_burden_or_lack').
legal_moment_source('c103_2026_lm_0005','c103_2026_norm_0005').
legal_moment_bearer('c103_2026_lm_0005','c103_2026_provider').
legal_moment_action('c103_2026_lm_0005','revoke_professional_access_profiles').
legal_moment_condition('c103_2026_lm_0005','at_contract_end_if_existing').
legal_moment_part_of_agreement('c103_2026_lm_0005','contrato_ocs_103_2026').
document_unit_parent('c103_2026_norm_0006','c103_2026_main_00107').
contract_provenance('c103_2026_norm_0006','doc_ocs_103_2026',paragraphs([107])).
contract_provenance_page('c103_2026_norm_0006','doc_ocs_103_2026',pages([14])).
contract_clause('contrato_ocs_103_2026','c103_2026_norm_0006','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IX. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
clause_of('c103_2026_norm_0006','contrato_ocs_103_2026').
contract_legal_relation('c103_2026_norm_0006','duty_to_act','c103_2026_provider','delete_professional_mailboxes','at_contract_end_if_existing','general').
contract_action_target('c103_2026_norm_0006','delete_professional_mailboxes','provider_staff_mailboxes').
action_type('delete_professional_mailboxes').
action_label('delete_professional_mailboxes','delete professional mailboxes').
instance_of('c103_2026_lm_0006','duty_to_act').
instance_of('c103_2026_lm_0006','hsp_burden_or_lack').
legal_moment_source('c103_2026_lm_0006','c103_2026_norm_0006').
legal_moment_bearer('c103_2026_lm_0006','c103_2026_provider').
legal_moment_action('c103_2026_lm_0006','delete_professional_mailboxes').
legal_moment_condition('c103_2026_lm_0006','at_contract_end_if_existing').
legal_moment_part_of_agreement('c103_2026_lm_0006','contrato_ocs_103_2026').
annex_source_unit('doc_ocs_103_2026',4,'clausula_primeira',[70],'O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 103/2026, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
annex_documentary_assertion('contrato_ocs_103_2026',4,'clausula_primeira','c103_2026_provider','acknowledges_contact_with_bndes_system_private_information').
annex_provenance('c103_2026_norm_0007','doc_ocs_103_2026',4,'clausula_primeira',[70]).
contract_clause('contrato_ocs_103_2026','c103_2026_norm_0007','Anexo IV – Cláusula Primeira','O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 103/2026, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
clause_of('c103_2026_norm_0007','contrato_ocs_103_2026').
annex_legal_relation('c103_2026_norm_0007','duty_to_act','c103_2026_provider','maintain_confidentiality_of_private_bndes_system_information','none','general').
annex_action_target('c103_2026_norm_0007','maintain_confidentiality_of_private_bndes_system_information','bndes_system_private_information').
action_type('maintain_confidentiality_of_private_bndes_system_information').
action_label('maintain_confidentiality_of_private_bndes_system_information','maintain confidentiality of private bndes system information').
instance_of('c103_2026_lm_0007','duty_to_act').
instance_of('c103_2026_lm_0007','hsp_burden_or_lack').
legal_moment_source('c103_2026_lm_0007','c103_2026_norm_0007').
legal_moment_bearer('c103_2026_lm_0007','c103_2026_provider').
legal_moment_action('c103_2026_lm_0007','maintain_confidentiality_of_private_bndes_system_information').
legal_moment_condition('c103_2026_lm_0007','none').
legal_moment_part_of_agreement('c103_2026_lm_0007','contrato_ocs_103_2026').
legal_relation_instance('c103_2026_norm_0007','duty_to_act','c103_2026_provider','maintain_confidentiality_of_private_bndes_system_information').
document_unit_parent('c103_2026_norm_0008','c103_2026_main_00004').
contract_provenance('c103_2026_norm_0008','doc_ocs_103_2026',paragraphs([4])).
contract_provenance_page('c103_2026_norm_0008','doc_ocs_103_2026',pages([1])).
contract_clause('contrato_ocs_103_2026','c103_2026_norm_0008','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a aquisição de solução de virtualização de mídias magnéticas, Virtual Tape System (VTS), modelo IBM TS7780 (3948-VEF), para o Data Center alternativo do BNDES, contemplando a contratação dos serviços de instalação e configuração da solução, treinamento, atualização do VTS do Data Center principal, serviço').
clause_of('c103_2026_norm_0008','contrato_ocs_103_2026').
contract_legal_relation('c103_2026_norm_0008','duty_to_act','c103_2026_provider','supply_it_equipment','none','general').
contract_action_target('c103_2026_norm_0008','supply_it_equipment','customer_it_equipment').
action_type('supply_it_equipment').
action_label('supply_it_equipment','supply it equipment').
instance_of('c103_2026_lm_0008','duty_to_act').
instance_of('c103_2026_lm_0008','hsp_burden_or_lack').
legal_moment_source('c103_2026_lm_0008','c103_2026_norm_0008').
legal_moment_bearer('c103_2026_lm_0008','c103_2026_provider').
legal_moment_action('c103_2026_lm_0008','supply_it_equipment').
legal_moment_condition('c103_2026_lm_0008','none').
legal_moment_part_of_agreement('c103_2026_lm_0008','contrato_ocs_103_2026').
legal_relation_instance('c103_2026_norm_0008','duty_to_act','c103_2026_provider','supply_it_equipment').
document_unit_parent('c103_2026_norm_0009','c103_2026_et_00115').
document_unit_parent('c103_2026_norm_0009','c103_2026_et_00117').
document_unit_parent('c103_2026_norm_0009','c103_2026_et_00118').
et_provenance('c103_2026_norm_0009','et_ocs_103_2026',paragraphs([115,117,118])).
et_provenance_page('c103_2026_norm_0009','et_ocs_103_2026',pages([36,37])).
et_clause_scope('c103_2026_norm_0009','general').
contract_clause('contrato_ocs_103_2026','c103_2026_norm_0009','ET 9.2 / ET 9.2.2 / ET 9.3','9.2. A CONTRATADA deverá realizar a instalação do VTS com o acompanhamento e sob a supervisão da equipe do BNDES, o que inclui: 9.2.2. Montar o VTS no local designado pelo BNDES. 9.3. Durante a instalação, a CONTRATADA deverá respeitar as normas e os padrões de leiaute adotados no DC principal e no DC alternativo com vistas a evitar quaisquer impactos aos demais ativos e a preservar a homogeneidade do ambiente.').
clause_of('c103_2026_norm_0009','contrato_ocs_103_2026').
et_legal_relation('c103_2026_norm_0009','duty_to_act','c103_2026_provider','install_it_equipment_in_customer_datacenters','none','general').
et_action_target('c103_2026_norm_0009','install_it_equipment_in_customer_datacenters','customer_datacenters').
action_type('install_it_equipment_in_customer_datacenters').
action_label('install_it_equipment_in_customer_datacenters','install it equipment in customer datacenters').
instance_of('c103_2026_lm_0009','duty_to_act').
instance_of('c103_2026_lm_0009','hsp_burden_or_lack').
legal_moment_source('c103_2026_lm_0009','c103_2026_norm_0009').
legal_moment_bearer('c103_2026_lm_0009','c103_2026_provider').
legal_moment_action('c103_2026_lm_0009','install_it_equipment_in_customer_datacenters').
legal_moment_condition('c103_2026_lm_0009','none').
legal_moment_part_of_agreement('c103_2026_lm_0009','contrato_ocs_103_2026').
legal_relation_instance('c103_2026_norm_0009','duty_to_act','c103_2026_provider','install_it_equipment_in_customer_datacenters').
document_unit_parent('c103_2026_norm_0010','c103_2026_et_00115').
document_unit_parent('c103_2026_norm_0010','c103_2026_et_00117').
document_unit_parent('c103_2026_norm_0010','c103_2026_et_00118').
et_provenance('c103_2026_norm_0010','et_ocs_103_2026',paragraphs([115,117,118])).
et_provenance_page('c103_2026_norm_0010','et_ocs_103_2026',pages([36,37])).
et_clause_scope('c103_2026_norm_0010','general').
contract_clause('contrato_ocs_103_2026','c103_2026_norm_0010','ET 9.2 / ET 9.2.2 / ET 9.3','9.2. A CONTRATADA deverá realizar a instalação do VTS com o acompanhamento e sob a supervisão da equipe do BNDES, o que inclui: 9.2.2. Montar o VTS no local designado pelo BNDES. 9.3. Durante a instalação, a CONTRATADA deverá respeitar as normas e os padrões de leiaute adotados no DC principal e no DC alternativo com vistas a evitar quaisquer impactos aos demais ativos e a preservar a homogeneidade do ambiente.').
clause_of('c103_2026_norm_0010','contrato_ocs_103_2026').
et_legal_relation('c103_2026_norm_0010','duty_to_act','c103_2026_provider','allocate_staff_with_it_asset_access_at_bank','none','general').
et_action_target('c103_2026_norm_0010','allocate_staff_with_it_asset_access_at_bank','customer_it_assets').
action_type('allocate_staff_with_it_asset_access_at_bank').
action_label('allocate_staff_with_it_asset_access_at_bank','allocate staff with it asset access at bank').
instance_of('c103_2026_lm_0010','duty_to_act').
instance_of('c103_2026_lm_0010','hsp_burden_or_lack').
legal_moment_source('c103_2026_lm_0010','c103_2026_norm_0010').
legal_moment_bearer('c103_2026_lm_0010','c103_2026_provider').
legal_moment_action('c103_2026_lm_0010','allocate_staff_with_it_asset_access_at_bank').
legal_moment_condition('c103_2026_lm_0010','none').
legal_moment_part_of_agreement('c103_2026_lm_0010','contrato_ocs_103_2026').
legal_relation_instance('c103_2026_norm_0010','duty_to_act','c103_2026_provider','allocate_staff_with_it_asset_access_at_bank').
document_unit_parent('c103_2026_norm_0011','c103_2026_et_00119').
document_unit_parent('c103_2026_norm_0011','c103_2026_et_00120').
et_provenance('c103_2026_norm_0011','et_ocs_103_2026',paragraphs([119,120])).
et_provenance_page('c103_2026_norm_0011','et_ocs_103_2026',pages([37])).
et_clause_scope('c103_2026_norm_0011','general').
contract_clause('contrato_ocs_103_2026','c103_2026_norm_0011','ET 9.4 / ET 9.5','9.4. A CONTRATADA deverá configurar o novo equipamento para acesso à fitoteca (TS7780T) e seguir o método de substituição dos equipamentos denominado “Frame Replace”. Nesse método, o equipamento TS7770 atual e o novo TS7780 não operarão simultaneamente no mesmo grid durante a migração dos dados. Esse método é o padrão para a substituição de VTSs que utilizam a fitoteca para a exportação de dados. 9.5. Após a configuração deverá ser executado e validado o processo de Copy Export.').
clause_of('c103_2026_norm_0011','contrato_ocs_103_2026').
et_legal_relation('c103_2026_norm_0011','duty_to_act','c103_2026_provider','perform_data_migration','none','general').
et_action_target('c103_2026_norm_0011','perform_data_migration','customer_storage_data').
action_type('perform_data_migration').
action_label('perform_data_migration','perform data migration').
instance_of('c103_2026_lm_0011','duty_to_act').
instance_of('c103_2026_lm_0011','hsp_burden_or_lack').
legal_moment_source('c103_2026_lm_0011','c103_2026_norm_0011').
legal_moment_bearer('c103_2026_lm_0011','c103_2026_provider').
legal_moment_action('c103_2026_lm_0011','perform_data_migration').
legal_moment_condition('c103_2026_lm_0011','none').
legal_moment_part_of_agreement('c103_2026_lm_0011','contrato_ocs_103_2026').
legal_relation_instance('c103_2026_norm_0011','duty_to_act','c103_2026_provider','perform_data_migration').
document_unit_parent('c103_2026_norm_0012','c103_2026_et_00119').
document_unit_parent('c103_2026_norm_0012','c103_2026_et_00120').
et_provenance('c103_2026_norm_0012','et_ocs_103_2026',paragraphs([119,120])).
et_provenance_page('c103_2026_norm_0012','et_ocs_103_2026',pages([37])).
et_clause_scope('c103_2026_norm_0012','general').
contract_clause('contrato_ocs_103_2026','c103_2026_norm_0012','ET 9.4 / ET 9.5','9.4. A CONTRATADA deverá configurar o novo equipamento para acesso à fitoteca (TS7780T) e seguir o método de substituição dos equipamentos denominado “Frame Replace”. Nesse método, o equipamento TS7770 atual e o novo TS7780 não operarão simultaneamente no mesmo grid durante a migração dos dados. Esse método é o padrão para a substituição de VTSs que utilizam a fitoteca para a exportação de dados. 9.5. Após a configuração deverá ser executado e validado o processo de Copy Export.').
clause_of('c103_2026_norm_0012','contrato_ocs_103_2026').
et_legal_relation('c103_2026_norm_0012','duty_to_act','c103_2026_provider','execute_and_validate_copy_export','none','general').
et_action_target('c103_2026_norm_0012','execute_and_validate_copy_export','customer_virtual_tape_data').
action_type('execute_and_validate_copy_export').
action_label('execute_and_validate_copy_export','execute and validate copy export').
instance_of('c103_2026_lm_0012','duty_to_act').
instance_of('c103_2026_lm_0012','hsp_burden_or_lack').
legal_moment_source('c103_2026_lm_0012','c103_2026_norm_0012').
legal_moment_bearer('c103_2026_lm_0012','c103_2026_provider').
legal_moment_action('c103_2026_lm_0012','execute_and_validate_copy_export').
legal_moment_condition('c103_2026_lm_0012','none').
legal_moment_part_of_agreement('c103_2026_lm_0012','contrato_ocs_103_2026').
legal_relation_instance('c103_2026_norm_0012','duty_to_act','c103_2026_provider','execute_and_validate_copy_export').
document_unit_parent('c103_2026_norm_0013','c103_2026_et_00124').
et_provenance('c103_2026_norm_0013','et_ocs_103_2026',paragraphs([124])).
et_provenance_page('c103_2026_norm_0013','et_ocs_103_2026',pages([37])).
et_clause_scope('c103_2026_norm_0013','general').
contract_clause('contrato_ocs_103_2026','c103_2026_norm_0013','ET 9.9','9.9. A CONTRATADA deverá realizar a configuração do VTS com o acompanhamento e sob a supervisão da equipe do BNDES, o que inclui:').
clause_of('c103_2026_norm_0013','contrato_ocs_103_2026').
et_legal_relation('c103_2026_norm_0013','duty_to_act','c103_2026_provider','configure_virtual_tape_storage_under_customer_supervision','none','general').
et_action_target('c103_2026_norm_0013','configure_virtual_tape_storage_under_customer_supervision','customer_virtual_tape_storage').
action_type('configure_virtual_tape_storage_under_customer_supervision').
action_label('configure_virtual_tape_storage_under_customer_supervision','configure virtual tape storage under customer supervision').
instance_of('c103_2026_lm_0013','duty_to_act').
instance_of('c103_2026_lm_0013','hsp_burden_or_lack').
legal_moment_source('c103_2026_lm_0013','c103_2026_norm_0013').
legal_moment_bearer('c103_2026_lm_0013','c103_2026_provider').
legal_moment_action('c103_2026_lm_0013','configure_virtual_tape_storage_under_customer_supervision').
legal_moment_condition('c103_2026_lm_0013','none').
legal_moment_part_of_agreement('c103_2026_lm_0013','contrato_ocs_103_2026').
legal_relation_instance('c103_2026_norm_0013','duty_to_act','c103_2026_provider','configure_virtual_tape_storage_under_customer_supervision').
document_unit_parent('c103_2026_norm_0014','c103_2026_et_00140').
et_provenance('c103_2026_norm_0014','et_ocs_103_2026',paragraphs([140])).
et_provenance_page('c103_2026_norm_0014','et_ocs_103_2026',pages([38])).
et_clause_scope('c103_2026_norm_0014','general').
contract_clause('contrato_ocs_103_2026','c103_2026_norm_0014','ET 9.16.1','9.16.1. Remover todos os dados armazenados do VTS (usando feature codes de “cleanup” e “remove from cluster”) e certificar com o fabricante que a remoção foi bem-sucedida;').
clause_of('c103_2026_norm_0014','contrato_ocs_103_2026').
et_legal_relation('c103_2026_norm_0014','duty_to_act','c103_2026_provider','remove_all_virtual_tape_data_and_certify_removal','after_customer_approval_of_deactivation','general').
et_action_target('c103_2026_norm_0014','remove_all_virtual_tape_data_and_certify_removal','customer_virtual_tape_data').
action_type('remove_all_virtual_tape_data_and_certify_removal').
action_label('remove_all_virtual_tape_data_and_certify_removal','remove all virtual tape data and certify removal').
instance_of('c103_2026_lm_0014','duty_to_act').
instance_of('c103_2026_lm_0014','hsp_burden_or_lack').
legal_moment_source('c103_2026_lm_0014','c103_2026_norm_0014').
legal_moment_bearer('c103_2026_lm_0014','c103_2026_provider').
legal_moment_action('c103_2026_lm_0014','remove_all_virtual_tape_data_and_certify_removal').
legal_moment_condition('c103_2026_lm_0014','after_customer_approval_of_deactivation').
legal_moment_part_of_agreement('c103_2026_lm_0014','contrato_ocs_103_2026').
document_unit_parent('c103_2026_norm_0015','c103_2026_et_00145').
et_provenance('c103_2026_norm_0015','et_ocs_103_2026',paragraphs([145])).
et_provenance_page('c103_2026_norm_0015','et_ocs_103_2026',pages([39])).
et_clause_scope('c103_2026_norm_0015','general').
contract_clause('contrato_ocs_103_2026','c103_2026_norm_0015','ET 10.1','10.1. A Contratada deverá prestar serviço de assistência técnica ao VTS.').
clause_of('c103_2026_norm_0015','contrato_ocs_103_2026').
et_legal_relation('c103_2026_norm_0015','duty_to_act','c103_2026_provider','provide_technical_assistance','none','general').
et_action_target('c103_2026_norm_0015','provide_technical_assistance','customer_it_equipment').
action_type('provide_technical_assistance').
action_label('provide_technical_assistance','provide technical assistance').
instance_of('c103_2026_lm_0015','duty_to_act').
instance_of('c103_2026_lm_0015','hsp_burden_or_lack').
legal_moment_source('c103_2026_lm_0015','c103_2026_norm_0015').
legal_moment_bearer('c103_2026_lm_0015','c103_2026_provider').
legal_moment_action('c103_2026_lm_0015','provide_technical_assistance').
legal_moment_condition('c103_2026_lm_0015','none').
legal_moment_part_of_agreement('c103_2026_lm_0015','contrato_ocs_103_2026').
legal_relation_instance('c103_2026_norm_0015','duty_to_act','c103_2026_provider','provide_technical_assistance').
document_unit_parent('c103_2026_norm_0016','c103_2026_et_00151').
et_provenance('c103_2026_norm_0016','et_ocs_103_2026',paragraphs([151])).
et_provenance_page('c103_2026_norm_0016','et_ocs_103_2026',pages([39])).
et_clause_scope('c103_2026_norm_0016','general').
contract_clause('contrato_ocs_103_2026','c103_2026_norm_0016','ET 10.7','10.7. Mediante solicitação do BNDES, deverão ser fornecidas e instaladas atualizações, correções e novas versões tão logo estas se tornem disponíveis.').
clause_of('c103_2026_norm_0016','contrato_ocs_103_2026').
et_legal_relation('c103_2026_norm_0016','duty_to_act','c103_2026_provider','provide_and_install_firmware_and_software_updates','upon_customer_request','general').
et_action_target('c103_2026_norm_0016','provide_and_install_firmware_and_software_updates','customer_virtual_tape_storage').
action_type('provide_and_install_firmware_and_software_updates').
action_label('provide_and_install_firmware_and_software_updates','provide and install firmware and software updates').
instance_of('c103_2026_lm_0016','duty_to_act').
instance_of('c103_2026_lm_0016','hsp_burden_or_lack').
legal_moment_source('c103_2026_lm_0016','c103_2026_norm_0016').
legal_moment_bearer('c103_2026_lm_0016','c103_2026_provider').
legal_moment_action('c103_2026_lm_0016','provide_and_install_firmware_and_software_updates').
legal_moment_condition('c103_2026_lm_0016','upon_customer_request').
legal_moment_part_of_agreement('c103_2026_lm_0016','contrato_ocs_103_2026').
document_unit_parent('c103_2026_norm_0017','c103_2026_et_00158').
et_provenance('c103_2026_norm_0017','et_ocs_103_2026',paragraphs([158])).
et_provenance_page('c103_2026_norm_0017','et_ocs_103_2026',pages([40])).
et_clause_scope('c103_2026_norm_0017','general').
contract_clause('contrato_ocs_103_2026','c103_2026_norm_0017','ET 10.14','10.14. Os serviços deverão ser prestados nas instalações do BNDES (on-site), em regime de 24 horas por 7 dias (24 x 7) para chamados de manutenção, inclusive em feriados e finais de semana.').
clause_of('c103_2026_norm_0017','contrato_ocs_103_2026').
et_legal_relation('c103_2026_norm_0017','duty_to_act','c103_2026_provider','make_technician_available_for_on_site_support','none','general').
et_action_target('c103_2026_norm_0017','make_technician_available_for_on_site_support','customer_facilities').
action_type('make_technician_available_for_on_site_support').
action_label('make_technician_available_for_on_site_support','make technician available for on site support').
instance_of('c103_2026_lm_0017','duty_to_act').
instance_of('c103_2026_lm_0017','hsp_burden_or_lack').
legal_moment_source('c103_2026_lm_0017','c103_2026_norm_0017').
legal_moment_bearer('c103_2026_lm_0017','c103_2026_provider').
legal_moment_action('c103_2026_lm_0017','make_technician_available_for_on_site_support').
legal_moment_condition('c103_2026_lm_0017','none').
legal_moment_part_of_agreement('c103_2026_lm_0017','contrato_ocs_103_2026').
legal_relation_instance('c103_2026_norm_0017','duty_to_act','c103_2026_provider','make_technician_available_for_on_site_support').
document_unit_parent('c103_2026_norm_0018','c103_2026_et_00159').
et_provenance('c103_2026_norm_0018','et_ocs_103_2026',paragraphs([159])).
et_provenance_page('c103_2026_norm_0018','et_ocs_103_2026',pages([40])).
et_clause_scope('c103_2026_norm_0018','general').
contract_clause('contrato_ocs_103_2026','c103_2026_norm_0018','ET 10.15','10.15. Deverá ser disponibilizado pela Contratada um serviço de acionamento automático do suporte (call-home) para todo o equipamento, de forma que sejam enviados alertas automáticos à Contratada em caso de problemas.').
clause_of('c103_2026_norm_0018','contrato_ocs_103_2026').
et_legal_relation('c103_2026_norm_0018','duty_to_act','c103_2026_provider','provide_automatic_call_home_support','none','general').
et_action_target('c103_2026_norm_0018','provide_automatic_call_home_support','customer_virtual_tape_storage').
action_type('provide_automatic_call_home_support').
action_label('provide_automatic_call_home_support','provide automatic call home support').
instance_of('c103_2026_lm_0018','duty_to_act').
instance_of('c103_2026_lm_0018','hsp_burden_or_lack').
legal_moment_source('c103_2026_lm_0018','c103_2026_norm_0018').
legal_moment_bearer('c103_2026_lm_0018','c103_2026_provider').
legal_moment_action('c103_2026_lm_0018','provide_automatic_call_home_support').
legal_moment_condition('c103_2026_lm_0018','none').
legal_moment_part_of_agreement('c103_2026_lm_0018','contrato_ocs_103_2026').
legal_relation_instance('c103_2026_norm_0018','duty_to_act','c103_2026_provider','provide_automatic_call_home_support').
document_unit_parent('c103_2026_norm_0019','c103_2026_et_00203').
document_unit_parent('c103_2026_norm_0019','c103_2026_et_00213').
document_unit_parent('c103_2026_norm_0019','c103_2026_et_00214').
et_provenance('c103_2026_norm_0019','et_ocs_103_2026',paragraphs([203,213,214])).
et_provenance_page('c103_2026_norm_0019','et_ocs_103_2026',pages([43,44])).
et_clause_scope('c103_2026_norm_0019','general').
contract_clause('contrato_ocs_103_2026','c103_2026_norm_0019','ET 12.2 / ET 12.9.1.1 / ET 12.9.1.2','12.2. A prestação do serviço de armazenamento em nuvem se iniciará sob demanda do BNDES, através de solicitação enviada pelo gestor do contrato ou pelo fiscal do contrato. 12.9.1.1. Capacidade inicial de armazenamento será de 60 (sessenta) TB, com possibilidade de expansão ou redução sob demanda do BNDES, sem interrupções e sem impactos à operação; 12.9.1.2. Os dados a serem armazenados em nuvem referem-se a cópias de segurança (backup) com baixa probabilidade de recuperação e acesso eventual. Dessa forma, o serviço de armazenamento em nuvem ofertado deverá suportar e utilizar camadas ou classes de armazenamento específicas para dados de acesso infrequente, com menor custo de armazenamento por GB.').
clause_of('c103_2026_norm_0019','contrato_ocs_103_2026').
et_legal_relation('c103_2026_norm_0019','duty_to_act','c103_2026_provider','host_customer_data','upon_customer_formal_request_for_cloud_storage','general').
et_action_target('c103_2026_norm_0019','host_customer_data','customer_data').
action_type('host_customer_data').
action_label('host_customer_data','host customer data').
instance_of('c103_2026_lm_0019','duty_to_act').
instance_of('c103_2026_lm_0019','hsp_burden_or_lack').
legal_moment_source('c103_2026_lm_0019','c103_2026_norm_0019').
legal_moment_bearer('c103_2026_lm_0019','c103_2026_provider').
legal_moment_action('c103_2026_lm_0019','host_customer_data').
legal_moment_condition('c103_2026_lm_0019','upon_customer_formal_request_for_cloud_storage').
legal_moment_part_of_agreement('c103_2026_lm_0019','contrato_ocs_103_2026').
document_unit_parent('c103_2026_norm_0020','c103_2026_et_00203').
document_unit_parent('c103_2026_norm_0020','c103_2026_et_00213').
document_unit_parent('c103_2026_norm_0020','c103_2026_et_00214').
et_provenance('c103_2026_norm_0020','et_ocs_103_2026',paragraphs([203,213,214])).
et_provenance_page('c103_2026_norm_0020','et_ocs_103_2026',pages([43,44])).
et_clause_scope('c103_2026_norm_0020','general').
contract_clause('contrato_ocs_103_2026','c103_2026_norm_0020','ET 12.2 / ET 12.9.1.1 / ET 12.9.1.2','12.2. A prestação do serviço de armazenamento em nuvem se iniciará sob demanda do BNDES, através de solicitação enviada pelo gestor do contrato ou pelo fiscal do contrato. 12.9.1.1. Capacidade inicial de armazenamento será de 60 (sessenta) TB, com possibilidade de expansão ou redução sob demanda do BNDES, sem interrupções e sem impactos à operação; 12.9.1.2. Os dados a serem armazenados em nuvem referem-se a cópias de segurança (backup) com baixa probabilidade de recuperação e acesso eventual. Dessa forma, o serviço de armazenamento em nuvem ofertado deverá suportar e utilizar camadas ou classes de armazenamento específicas para dados de acesso infrequente, com menor custo de armazenamento por GB.').
clause_of('c103_2026_norm_0020','contrato_ocs_103_2026').
et_legal_relation('c103_2026_norm_0020','duty_to_act','c103_2026_provider','custody_backups','upon_customer_formal_request_for_cloud_storage','general').
et_action_target('c103_2026_norm_0020','custody_backups','customer_backups').
action_type('custody_backups').
action_label('custody_backups','custody backups').
instance_of('c103_2026_lm_0020','duty_to_act').
instance_of('c103_2026_lm_0020','hsp_burden_or_lack').
legal_moment_source('c103_2026_lm_0020','c103_2026_norm_0020').
legal_moment_bearer('c103_2026_lm_0020','c103_2026_provider').
legal_moment_action('c103_2026_lm_0020','custody_backups').
legal_moment_condition('c103_2026_lm_0020','upon_customer_formal_request_for_cloud_storage').
legal_moment_part_of_agreement('c103_2026_lm_0020','contrato_ocs_103_2026').
document_unit_parent('c103_2026_norm_0021','c103_2026_et_00209').
et_provenance('c103_2026_norm_0021','et_ocs_103_2026',paragraphs([209])).
et_provenance_page('c103_2026_norm_0021','et_ocs_103_2026',pages([44])).
et_clause_scope('c103_2026_norm_0021','general').
contract_clause('contrato_ocs_103_2026','c103_2026_norm_0021','ET 12.7','12.7. A CONTRATADA deverá garantir que nenhum dado, metadado ou informação de gerenciamento seja transferido, processado ou armazenado em data centers situados fora do Brasil, mesmo que de forma temporária.').
clause_of('c103_2026_norm_0021','contrato_ocs_103_2026').
et_legal_relation('c103_2026_norm_0021','duty_to_act','c103_2026_provider','use_only_brazilian_it_infrastructure_for_information_storage_and_processing','during_cloud_storage_service_if_activated','general').
et_action_target('c103_2026_norm_0021','use_only_brazilian_it_infrastructure_for_information_storage_and_processing','customer_information').
action_type('use_only_brazilian_it_infrastructure_for_information_storage_and_processing').
action_label('use_only_brazilian_it_infrastructure_for_information_storage_and_processing','use only brazilian it infrastructure for information storage and processing').
instance_of('c103_2026_lm_0021','duty_to_act').
instance_of('c103_2026_lm_0021','hsp_burden_or_lack').
legal_moment_source('c103_2026_lm_0021','c103_2026_norm_0021').
legal_moment_bearer('c103_2026_lm_0021','c103_2026_provider').
legal_moment_action('c103_2026_lm_0021','use_only_brazilian_it_infrastructure_for_information_storage_and_processing').
legal_moment_condition('c103_2026_lm_0021','during_cloud_storage_service_if_activated').
legal_moment_part_of_agreement('c103_2026_lm_0021','contrato_ocs_103_2026').
document_unit_parent('c103_2026_norm_0022','c103_2026_et_00210').
et_provenance('c103_2026_norm_0022','et_ocs_103_2026',paragraphs([210])).
et_provenance_page('c103_2026_norm_0022','et_ocs_103_2026',pages([44])).
et_clause_scope('c103_2026_norm_0022','general').
contract_clause('contrato_ocs_103_2026','c103_2026_norm_0022','ET 12.8','12.8. Ao término do contrato, o fornecedor deverá transferir integralmente os dados para local definido pelo BNDES e realizar a exclusão segura da infraestrutura contratada, fornecendo documentação comprobatória do processo (log de exclusão, certificado de destruição ou equivalente).').
clause_of('c103_2026_norm_0022','contrato_ocs_103_2026').
et_legal_relation('c103_2026_norm_0022','duty_to_act','c103_2026_provider','transfer_all_data_to_customer_designated_location_and_securely_delete_contracted_infrastructure_with_proof','at_contract_end_if_cloud_storage_activated','general').
et_action_target('c103_2026_norm_0022','transfer_all_data_to_customer_designated_location_and_securely_delete_contracted_infrastructure_with_proof','customer_cloud_storage').
action_type('transfer_all_data_to_customer_designated_location_and_securely_delete_contracted_infrastructure_with_proof').
action_label('transfer_all_data_to_customer_designated_location_and_securely_delete_contracted_infrastructure_with_proof','transfer all data to customer designated location and securely delete contracted infrastructure with proof').
instance_of('c103_2026_lm_0022','duty_to_act').
instance_of('c103_2026_lm_0022','hsp_burden_or_lack').
legal_moment_source('c103_2026_lm_0022','c103_2026_norm_0022').
legal_moment_bearer('c103_2026_lm_0022','c103_2026_provider').
legal_moment_action('c103_2026_lm_0022','transfer_all_data_to_customer_designated_location_and_securely_delete_contracted_infrastructure_with_proof').
legal_moment_condition('c103_2026_lm_0022','at_contract_end_if_cloud_storage_activated').
legal_moment_part_of_agreement('c103_2026_lm_0022','contrato_ocs_103_2026').
document_unit_parent('c103_2026_norm_0023','c103_2026_et_00218').
et_provenance('c103_2026_norm_0023','et_ocs_103_2026',paragraphs([218])).
et_provenance_page('c103_2026_norm_0023','et_ocs_103_2026',pages([45])).
et_clause_scope('c103_2026_norm_0023','general').
contract_clause('contrato_ocs_103_2026','c103_2026_norm_0023','ET 12.9.1.4','12.9.1.4. A CONTRATADA deverá configurar o serviço de armazenamento em nuvem para permitir a retenção de 6 (seis) versões diárias distintas dos dados enviados, correspondentes aos últimos seis dias consecutivos.').
clause_of('c103_2026_norm_0023','contrato_ocs_103_2026').
et_legal_relation('c103_2026_norm_0023','duty_to_act','c103_2026_provider','configure_six_daily_backup_retention_versions','during_cloud_storage_service_if_activated','general').
et_action_target('c103_2026_norm_0023','configure_six_daily_backup_retention_versions','customer_backups').
action_type('configure_six_daily_backup_retention_versions').
action_label('configure_six_daily_backup_retention_versions','configure six daily backup retention versions').
instance_of('c103_2026_lm_0023','duty_to_act').
instance_of('c103_2026_lm_0023','hsp_burden_or_lack').
legal_moment_source('c103_2026_lm_0023','c103_2026_norm_0023').
legal_moment_bearer('c103_2026_lm_0023','c103_2026_provider').
legal_moment_action('c103_2026_lm_0023','configure_six_daily_backup_retention_versions').
legal_moment_condition('c103_2026_lm_0023','during_cloud_storage_service_if_activated').
legal_moment_part_of_agreement('c103_2026_lm_0023','contrato_ocs_103_2026').
document_unit_parent('c103_2026_norm_0024','c103_2026_et_00258').
et_provenance('c103_2026_norm_0024','et_ocs_103_2026',paragraphs([258])).
et_provenance_page('c103_2026_norm_0024','et_ocs_103_2026',pages([47])).
et_clause_scope('c103_2026_norm_0024','general').
contract_clause('contrato_ocs_103_2026','c103_2026_norm_0024','ET 13.8','13.8. É permitida a subcontratação do serviço de treinamento e do serviço de armazenamento em nuvem.').
clause_of('c103_2026_norm_0024','contrato_ocs_103_2026').
et_legal_relation('c103_2026_norm_0024','permission_to_act','c103_2026_provider','subcontract_training_and_cloud_storage','none','general').
et_action_target('c103_2026_norm_0024','subcontract_training_and_cloud_storage','contracted_training_and_cloud_storage').
action_type('subcontract_training_and_cloud_storage').
action_label('subcontract_training_and_cloud_storage','subcontract training and cloud storage').
instance_of('c103_2026_lm_0024','permission_to_act').
instance_of('c103_2026_lm_0024','hsp_entitlement').
legal_moment_source('c103_2026_lm_0024','c103_2026_norm_0024').
legal_moment_bearer('c103_2026_lm_0024','c103_2026_provider').
legal_moment_action('c103_2026_lm_0024','subcontract_training_and_cloud_storage').
legal_moment_condition('c103_2026_lm_0024','none').
legal_moment_part_of_agreement('c103_2026_lm_0024','contrato_ocs_103_2026').
legal_relation_instance('c103_2026_norm_0024','permission_to_act','c103_2026_provider','subcontract_training_and_cloud_storage').
contract_risk_allocation('contrato_ocs_103_2026','risk_103_2026_001','Risco Atinente ao Tempo da Execução','Atraso na execução do objeto contratual por culpa da Contratada.','Período sem cobertura dos serviços de suporte e orientação técnica e aplicação de penalidades.','01. Diligência da Contratada na execução contratual. 02. O pagamento referente ao período de 1 ano só é efetuado após a comprovação da ativação do serviço de suporte no sistema de licenciamento do fabricante.','Contratada').
contract_risk_allocation_source('risk_103_2026_001','doc_ocs_103_2026',66,102).
contract_risk_allocation('contrato_ocs_103_2026','risk_103_2026_002','Risco Atinente ao Tempo da Execução','Fatos retardadores ou impeditivos da execução do Contrato próprios do risco ordinário da atividade empresarial ou da execução.','Período sem cobertura dos serviços de suporte e orientação técnica.','01. Planejamento empresarial.','Contratada').
contract_risk_allocation_source('risk_103_2026_002','doc_ocs_103_2026',66,103).
contract_risk_allocation('contrato_ocs_103_2026','risk_103_2026_003','Risco Atinente ao Tempo da Execução','Atraso na execução do objeto contratual por culpa do BNDES','Período sem cobertura dos serviços de suporte e orientação técnica.','01. Cumprimento pelo BNDES das atividades necessárias a regular execução contratual. 02. O pagamento só é iniciado após o início da comprovação da prestação do serviço.','BNDES').
contract_risk_allocation_source('risk_103_2026_003','doc_ocs_103_2026',66,202).
contract_risk_allocation('contrato_ocs_103_2026','risk_103_2026_004','Risco Atinente ao Tempo da Execução','Variação da inflação','Aumento do custo do produto e/ou do serviço.','Reajuste pelo ICTI.','BNDES').
contract_risk_allocation_source('risk_103_2026_004','doc_ocs_103_2026',67,103).
contract_risk_allocation('contrato_ocs_103_2026','risk_103_2026_005','Risco da Atividade Empresarial','Alteração de enquadramento tributário, em razão do resultado ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária.','Aumento ou diminuição do lucro da Contratada.','01. Planejamento tributário.','Contratada').
contract_risk_allocation_source('risk_103_2026_005','doc_ocs_103_2026',67,202).
contract_risk_allocation('contrato_ocs_103_2026','risk_103_2026_006','Risco da Atividade Empresarial','Perda da condição de parceira comercial do fabricante por parte da Contratada','Período sem cobertura dos serviços de suporte e orientação técnica.','01. Negociação com fabricante para manter a prestação do serviço. 02. Convocação do segundo colocado no certame.','BNDES').
contract_risk_allocation_source('risk_103_2026_006','doc_ocs_103_2026',68,102).
contract_risk_allocation('contrato_ocs_103_2026','risk_103_2026_007','Risco da Atividade Empresarial','Alterações no modelo de comercialização e prestação do serviço pela fabricante','Possível redução no número de incidentes que podem ser abertos e eventual aumento do custo para prestação do serviço.','01. Negociação com fabricante para se adequar ao novo modelo.','BNDES').
contract_risk_allocation_source('risk_103_2026_007','doc_ocs_103_2026',68,103).
contract_risk_allocation('contrato_ocs_103_2026','risk_103_2026_008','Risco Técnico e/ou Operacional','Impossibilidade de instalação de atualização e/ou correção fornecida nos termos dos serviços de suporte, em decorrência de customização realizada pelo BNDES e/ou terceiro a seu serviço','Problemas na operação do software','01. Mapeamento de customizações e planejamento na implementação de melhorias do software','BNDES').
contract_risk_allocation_source('risk_103_2026_008','doc_ocs_103_2026',68,202).
contract_risk_allocation('contrato_ocs_103_2026','risk_103_2026_009','Risco Tributário e Fiscal (não tributário)','Responsabilização do BNDES por recolhimento indevido em valor menor ou maior que o necessário, ou ainda de ausência de recolhimento, quando devido, sem que haja culpa do BNDES.','Débito ou crédito tributário ou fiscal (não tributário).','01. Ressarcimento, pela Contratada, ou retenção de pagamento e compensação com valores a esta devidos, da quantia despendida pelo BNDES.','Contratada').
contract_risk_allocation_source('risk_103_2026_009','doc_ocs_103_2026',69,102).
