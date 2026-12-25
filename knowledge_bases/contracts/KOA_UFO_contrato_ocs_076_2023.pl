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

% === ABox: OCS 076/2023 ===
% Fonte exclusiva: documento contratual e seus anexos; TBox congelada.
% Transcrição normalizada; OCR identificado por página. Posições reificadas selecionadas, não exaustivas.
onboarding_ontology('KOA_Service_Contract_TBox.pl','e2db51bbfa979f503f3566069a1d5c7614b84c4bb88cb116a30b46b8550f9e21').
onboarding_source('doc_ocs_076_2023','Contrato_OCS_076_2023.pdf','7800b74ded5c522bda78eb390be37477dcddc11153d5214d43cc154c648b3371',51).
fkm_document_for_contract('doc_ocs_076_2023','contrato_ocs_076_2023').
source_page('doc_ocs_076_2023',1,',..~ SNDfS Classificação: Documento Ostensivo (Lei n• 13.303/2016) ·~ Unidade Gesto ra: AJ1 /JU LICIGLIC3 CONTRATO OCS N2 076/2023 CONTRATO SAP N2 4400005391 CONTRATO DE: PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO !NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL BNIDES E VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA, NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro - RJ , na Av. República do Chile, nº 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o nº 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social ; e VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA, com sede em Curitiba, Paraná, na rua Visconde do Rio Branco, nº 1310, 5º andar, CEP 80420-210, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 07.268.152/0001-19 e com filial na Rodovia Antonio Heil, 6250 (KM 06 GALPAOC MODULO 38) , ltajaí, Santa Catarina, CEP 88318-112, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 07.268.152/0004-61 , doravante denominada simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos , em conformidade com o procedimento do Pregão Eletrônico nº 002/2023 - BNDES, autorizado em 24/02/2023, por intermédio da IP ATI/DEGAT nº 03/2023, de 15/02/2023, conforme previsão orçamentária sob rubrica nº 31011700021 , centro de custo nº BN00004000 - CC Tl1, observado o disposto na Lei nº 13.303:/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm , entre si, justo e contratado o que se contém nas Cláusulas seguintes: CLÁUSULA PRIMEIRA - OBJETO O presente Contrato tem por objeto a prestação de serviços de atualização e suporte técnico de software dos produtos que compõem a Plataforma de Integração fornecidos pela IBM , conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 002/2023 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e li deste Contrato. CLÁUSULA SEGUNDA - VIGÊNCIA O presente Contrato terá duração de 24 (vinte e quatro) meses, a contar da data de sua assinatura, podendo ser prorrogado, mediante aditivo, até o limite total de 60 (sessenta) meses. Contrato OCS nº 076/2023 Contratante : BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
source_page('doc_ocs_076_2023',2,',..~ SNDfS Classificação: Documento Ostensivo (Lei n• 13.303/20 16) ·~ Unidade Gestora : AJ 1/JULICIGLIC3 Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato. Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual. Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando- se a assinatura do CONTRATADO. Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato. CLÁUSULA TERCEIRA - LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e li deste Contrato. CLÁUSULA QUARTA - NÍVEIS DE SERVIÇO Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo 1(Termo de Referência) deste Contrato. Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo 1 (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis. CLÁUSULA QUINTA- RECEBIMENTO DO OBJETO O BNDES efetuará o recebimento do objeto, através do Gestor, mencionado na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo 1 (Termo de Referência) deste Contrato. 2 Contrato OCS nº 076/2023 Contratante : BNDES Contratado: VS DATA COMÉRCIO & DISTR IBUIÇÃO LTDA').
source_page('doc_ocs_076_2023',3,',..~ SNDfS Classificação: Documento Ostensivo (Lei n• 13.303/2016) ·~ Unidade Gesto ra: AJ1 /JU LICIGLIC3 CLÁUSULA SEXTA - PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 1.495.049,18 (um milhão, quatrocentos e noventa e cinco mil,, quarenta e nove reais e dezoito centavos) , conforme proposta apresentada (Anexo li deste Contrato) , observado o disposto na Cláusula de Pagamento deste Instrumento. Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato. Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis. Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO. Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los , caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato. CLÁUSULA SÉTIMA - PAGAMENTO O BNDES efetuará o pagamento referente ao objeto deste Contrato, anualmente, e de forma antecipada, por meio de crédito em conta bancária, em até 1O (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal , e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo 1 (Termo de Referência) deste Instrumento. Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo - ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir - possibilitando o cumprimento , pelo BNDES, das obrigaçôes fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem . 3 Contrato OCS nº 076/2023 Contratante : BNDES Contratado: VS DATA COMÉRCIO & DISTR IBUIÇÃO LTDA').
source_page('doc_ocs_076_2023',4,',..~ SNDfS Classificação: Documento Ostensivo (Lei n• 13.303/2016) ·~ Unidade Gestora : AJ1 /JULICIGLIC3 Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, pre1ferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso. Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 1O (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento. Parágrafo Quarto O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior. Parágrafo Quinto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento. Parágrafo Sexto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações: 1. número da Ordem de Compra/Serviço - OCS; li. número SAP do Contrato; Ili. número do pedido SAP, a ser informado pelo Gestor do Contrato; IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato; V. descrição detalhada do objeto executado e dos respectivos valores; VI. período de referência da execução do objeto; VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscriç~io na Fazenda Municipal e/ou Estadual, conforme o caso; VIII. nome, telefone e e-mail do responsável pelo documento fiscail ou equivalente legal ; IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores; 4 Contrato OCS nº 076/2023 Contratante : BNDES Contratado: VS DATA COMÉRCIO & DISTR IBUIÇÃO LTDA').
source_page('doc_ocs_076_2023',5,',..~ SNDfS Classificação: Documento Ostensivo (Lei n• 13.303/2016) ·~ Unidade Gestora : AJ1 /JULICIGLIC3 X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social - BNDES; XI. CNPJ do tomador do serviço: 33.657.248/0001-89; XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso; XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF; XIV.número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF. Parágrafo Sétimo Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios. Parágrafo Oitavo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados , conforme le~~islação aplicável. Parágrafo Nono O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATJ).DO esteja estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitaç:!3.o, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento. Parágrafo Décimo Ao documento fiscal ou equivalente legal deverão ser anexados: 1. certidões de regularidade fiscal exigidas na fase de habilitação; li. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso; Ili. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e 5 Contrato OCS nº 076/2023 Contratante : BNDES Contratado: VS DATA COMÉRCIO & DISTR IBUIÇÃO LTDA').
source_page('doc_ocs_076_2023',6,',..~ SNDfS Classificação: Documento Ostensivo (Lei n• 13.303/2016) ·~ Unidade Gestora : AJ1 /JULICIGLIC3 IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado; Parágrafo Décimo Primeiro Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível , interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES. Parágrafo Décimo Segundo Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO. Parágrafo Décimo Terceiro Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação. Parágrafo Décimo Quarto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade. CLÁUSULA OITAVA-EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI , do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços. Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 15/03/2023, data de apresentação da proposta (Anexo li deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo da Tecnologia da Informação (ICTI), divulgado pelo Instituto de Pesquisa Econômica Aplicada - IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento. Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no 6 Contrato OCS nº 076/2023 Contratante : BNDES Contratado: VS DATA COMÉRCIO & DISTR IBUIÇÃO LTDA').
source_page('doc_ocs_076_2023',7,',..~ SNDfS Classificação: Documento Ostensivo (Lei n• 13.303/2016) ·~ Unidade Gestora : AJ1 /JULICIGLIC3 presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Rtiscos, respeitando-se o seguinte: 1. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador; li. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e Ili. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado. Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRIATADO apresentar as informações solicitadas pelo BNDES. Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que: 1. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços; li. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços; Ili. o BNDES deverá analisar o pedido de reajuste e/ou revisào de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisãto. 7 Contrato OCS nº 076/2023 Contratante : BNDES Contratado: VS DATA COMÉRCIO & DISTR IBUIÇÃO LTDA').
source_page('doc_ocs_076_2023',8,',..~ SNDfS Classificação: Documento Ostensivo (Lei n• 13.303/20 16) ·~ Unidade Gestora : AJ 1/JULICIGLIC3 Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico-financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este: 1. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou li. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior. Parágrafo Sexto Na ocorrência da hipótese prevista no inciso li do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo. CLÁUSULA NONA - MATRIZ DE RISCOS O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo Ili deste Contrato. Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato. Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO. CLÁUSULA DÉCIMA - GARANTIA CONTRATUAL O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 74.752,46 (setenta e quatro mil, setecentos e cinquenta e dois reais e quarenta e seis centavos), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais. 1. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação; li. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção 8 Contrato OCS nº 076/2023 Contratante : BNDES Contratado: VS DATA COMÉRCIO & DISTR IBUIÇÃO LTDA').
source_page('doc_ocs_076_2023',9,'Classificação: Documento Ostensivo (Lei n• 13.303/2016) á~ BNDES Unidade Gestora : AJ1 /JULICIGLIC3 Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual , para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes. Ili. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervençào do BACEN. a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes. Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES. Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso li do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES. Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, 9 Contrato OCS nº 076/2023 Contratante : BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
source_page('doc_ocs_076_2023',10,',..~ SNDfS Classificação: Documento Ostensivo (Lei n• 13.303/2016) ·~ Unidade Gesto ra: AJ1 /JU LICIGLIC3 no prazo de 1O (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES . CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRATADO Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO: 1. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES; li. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação; Ili. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ; IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros , não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato; V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade; VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável; VII. providenciar, perante a Receita Federal do Brasil - RFB , comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006 ; VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato; IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato; X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento; XI. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de 10 Contrato OCS nº 076/2023 Contratante : BNDES Contratado: VS DATA COMÉRCIO & DISTR IBUIÇÃO LTDA').
source_page('doc_ocs_076_2023',11,',..~ SNDfS Classificação: Documento Ostensivo (Lei n• 13.303/2016) ·~ Unidade Gestora : AJ1 /JULICIGLIC3 instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento - DIF não deverão divergir das constantes do documento fiscal ou equivalente legal; XII. garantir que o objeto do Contrato não infringe quaisquer direiitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo o CONTRATADO ser instado a intervir no processo; XIII. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES; XIV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato; CLÁUSULA DÉCIMA SEGUNDA- CONDUTA ÉTICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental. Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a: 1. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legall, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo; li. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato; Ili. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau; IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa Anticorrupção do Sistema BNDES, assegurando-se de que seus representantes, administradores e todos os profissionais envolvidos na execuçãto do objeto pautem seu comportamento e sua atuação pelos princípios neles constantes; e 11 Contrato OCS nº 076/2023 Contratante : BNDES Contratado: VS DATA COMÉRCIO & DISTR IBUIÇÃO LTDA').
source_page('doc_ocs_076_2023',12,',..~ SNDfS Classificação: Documento Ostensivo (Lei n• 13.303/20 16) ·~ Unidade Gestora : AJ 1/JULICIGLIC3 V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição. Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção. Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos li e Ili do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé. Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa Anticorrupção do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato. Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.qov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro - RJ) ; e telefone (0800 702 6307). CLÁUSULA DÉCIMA TERCEIRA - SIGILO DAS INFORMAÇÕES Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços: 1. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações; li. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito; Ili. sempre que tiver acesso às informações mencionadas no inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê-las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e 12 Contrato OCS nº 076/2023 Contratante : BNDES Contratado: VS DATA COMÉRCIO & DISTR IBUIÇÃO LTDA').
source_page('doc_ocs_076_2023',13,',..~ SNDfS Classificação: Documento Ostensivo (Lei n• 13.303/2016) ·~ Unidade Gesto ra: AJ1 /JU LICIGLIC3 e) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo , bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação; IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato ; V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato. CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto , adotar medidas corretas de segurança sob o aspecto técnico , jurídico e administrativo, e observar que: !.Eventual tratamento de dados em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei nº 13.709/2018 - Lei Geral de Proteção de Dados - LGPD , dentro de propósitos legítimos, específicos, explícitos e informados ao titular; li.O tratamento será limitado às atividades necessanas ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares , salvo nos casos em que a legislação dispense tal medida; Ili.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais ; IV.O CONTRATADO se responsabilizará como "Controlador de dados" no caso do tratamento de dados para o cumprimento de suas obrigações legais ou regulatórias, devendo obedecer aos parâmetros previstos na legislação ; 13 Contrato OCS nº 076/2023 Contratante : BNDES Contratado: VS DATA COMÉRCIO & DISTR IBUIÇÃO LTDA').
source_page('doc_ocs_076_2023',14,',..~ SNDfS Classificação: Documento Ostensivo (Lei n• 13.303/20 16) ·~ Unidade Gestora : AJ 1/JULICIGLIC3 V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual , sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto ; VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação. VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dlos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados. IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais; X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais. XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas. XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII , da Lei Gerail de Proteção de Dados Pessoais. XIII.Qualquer incidente que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo 14 Contrato OCS nº 076/2023 Contratante : BNDES Contratado: VS DATA COMÉRCIO & DISTR IBUIÇÃO LTDA').
source_page('doc_ocs_076_2023',15,',..~ SNDfS Classificação: Documento Ostensivo (Lei n• 13.303/2016) ·~ Unidade Gesto ra: AJ1 /JU LICIGLIC3 ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada. XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal. Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem , tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado "Controlador de Dados", e o CONTRATADO "Operador" ou "Processador de Dados", salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do IBNDES, será equiparado a "Controlador de Dados", inclusive para fins de sua responsabilização por eventuais danos causados . Parágrafo Segundo Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste contrato. Parágrafo Terceiro A transferência internacional de dados deve se dar em caráter excepcional e na estrita observância da legislação, especialmente, dos artigos 33 a 36 da Lei nº 13.709/2018 e nos normativos do Banco Central do Brasil relativos ao processamento e armazenamento de dados das instituições financeiras, e dependerá de autorização prévia do BNDES ao CONTRATADO. Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES , na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dadlos pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal. Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo , para fins de publicidade das 15 Contrato OCS nº 076/2023 Contratante : BNDES Contratado: VS DATA COMÉRCIO & DISTR IBUIÇÃO LTDA').
source_page('doc_ocs_076_2023',16,',..~ SNDfS Classificação: Documento Ostensivo (Lei n• 13.303/2016) ·~ Unidade Gesto ra: AJ1 /JU LICIGLIC3 contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação). Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessano, conforme previsto na Lei no 13.709/2018 (Lei Geral de Proteção de Dados - LGPD) , bem como informar os titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima. CLÁUSULA DÉCIMA QUINTA - OBRIGAÇÕES DO BNDES Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES: 1. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato; li. designar, como Gestor do Contrato, Carlos Roberto Marques Junior, que atualmente exerce a função de coordenador da ATI/DEGAT/GPLAT, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigaçôes assumidas; Ili. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, Frederico Henrique Bohm Argolo que atualmente exerce a função de gerente da ATI/DEGAT/GPLAT. IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO; V. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa Anticorrupção do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES; VI. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato ; e VII. comunicar ao CONTRATADO , por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e e) a aplicação de eventual penalidade, nos termos deste Contrato. CLÁUSULA DÉCIMA SEXTA - EQUIDADE DE GÊNERO E VALORIZAÇÃO DA DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente , em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, 16 Contrato OCS nº 076/2023 Contratante : BNDES Contratado: VS DATA COMÉRCIO & DISTR IBUIÇÃO LTDA').
source_page('doc_ocs_076_2023',17,',..~ SNDfS Classificação: Documento Ostensivo (Lei n• 13.303/20 16) ·~ Unidade Gestora : AJ 1/JULICIGLIC3 administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, trabalho infantil ou trabalho escravo, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente. Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso. Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES - Sistema de Gerenciamento do Cadastro de Entidades (N02) , acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação. CLÁUSULA DÉCIMA SÉTIMA CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo. Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos: 1. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e li. manutenção de todas as condições contratuais e requisitos de habilitação originais. Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes. Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato. 17 Contrato OCS nº 076/2023 Contratante : BNDES Contratado: VS DATA COMÉRCIO & DISTR IBUIÇÃO LTDA').
source_page('doc_ocs_076_2023',18,',..~ SNDfS Classificação: Documento Ostensivo (Lei n• 13.303/2016) ·~ Unidade Gestora : AJ1 /JULICIGLIC3 CLÁUSULA DÉCIMA OITAVA - PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades: 1. advertência; li. multa, de acordo com o Anexo 1(Termo de Referência); e Ili. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato. Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades. Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos. Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou es1trangeira, observar-se-ão os termos da Lei nº 12.846/2013. Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo 1(Termo de Referência). 18 Contrato OCS nº 076/2023 Contratante : BNDES Contratado: VS DATA COMÉRCIO & DISTR IBUIÇÃO LTDA').
source_page('doc_ocs_076_2023',19,',..~ SNDfS Classificação: Documento Ostensivo (Lei n• 13.303/2016) ·~ Unidade Gestora : AJ1 /JULICIGLIC3 Parágrafo Oitavo A sanção prevista no inciso Ili desta Cláusula também poderá ser aplicada às sociedades ou profissionais que: 1. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos; li. tenham praticado atos ilícitos visando frustrar os objetivos da licitação; Ili. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados. CLÁUSULA DÉCIMA NONA - ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que: 1. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e li. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato). Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar. Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteraçáo contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente. Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar. CLÁUSULA VIGÉSIMA - EXTINÇÃO DO CONTRATO O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda: 1. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de 19 Contrato OCS nº 076/2023 Contratante : BNDES Contratado: VS DATA COMÉRCIO & DISTR IBUIÇÃO LTDA').
source_page('doc_ocs_076_2023',20,',..~ SNDfS Classificação: Documento Ostensivo (Lei n• 13.303/2016) ·~ Unidade Gestora : AJ1 /JULICIGLIC3 prazo menor a ser negociado pelas partes à época da rescisão; li. em razão do inadimplemento total ou parcial de qualquer de siuas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos; Ili. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais; IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo; V. quando for decretada a falência do CONTRATADO; VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação; VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação; VIII. caso o CONTRATADO seja declarada inidônea pela Uniião, por Estado ou pelo Distrito Federal; IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES; X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual; XI. em razão da dissolução do CONTRATADO; XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato; e Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias. Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial. CLÁUSULA VIGÉSIMA PRIMEIRA- DISPOSIÇÕES FINAIS Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto. Parágrafo Primeiro Integram o presente Contrato: 20 Contrato OCS nº 076/2023 Contratante : BNDES Contratado: VS DATA COMÉRCIO & DISTR IBUIÇÃO LTDA').
source_page('doc_ocs_076_2023',21,',..~ SNDfS Classificação: Documento Ostensivo (Lei n• 13.303/20 16) ·~ Unidade Gestora : AJ 1/JULICIGLIC3 Anexo 1 - Termo de Referência Anexo 11 - Proposta Anexo 111 - Matriz de Risco Anexo IV -Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais Parágrafo Segundo A omissão ou tolerância quanto à ex1gencia do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou nevação nem impedirá as partes de exercerem os seus direitos a qualquer tempo. CLÁUSULA VIGÉSIMA SEGUNDA - FORO É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. As partes consideram , para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento. As folhas deste contrato foram conferidas por Necesio Antonio l<rapp Tavares, advogado do BNDES, por autorização do representante legal que o assina. BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA Testemunhas: 21 Contrato OCS nº 076/2023 Contratante : BNDES Contratado: VS DATA COMÉRCIO & DISTR IBUIÇÃO LTDA').
source_page('doc_ocs_076_2023',22,'":"li BNDfS Classif icaçã o: Documento Ostensivo (Lei n'' 13.303/2016) ..... Unidade Gestora : AJ 1/JULI C/GLI C3 .,.. ANEXO I - TERMO DE REFERENCIA 22').
source_page('doc_ocs_076_2023',23,'Classificação: Documento Ostensivo (Lei n'' 13.303/2016) á1 BNDES Unidade Gestora : AJ 1/JULI C/GLI C3 ANEXO 1- TERMO DE REFERÊNCIA 1. OBJETO 1.1. A presente licitação tem por objeto a contratação do serviço de suporte técnico e atualização de software dos produtos que compõem a Plataforma de Integração Tecnológica do BNDES fabricados pela fornecedora IBM, por um período de 24 me- ses, conforme as especificações adiante descritas. 1.2. Os produtos objetos dessa licitação, assim como as respectivas quantidades, são detalhadas na tabela abaixo: Descrição Unidade Quantidade Total IBM lntegration Designer Usuário 20 IBM Business Automation Workflow Enterprise PVU 1.400 IBM Business Automation Workflow Enterprise Non- PVU 200 Production Estabeleci menta IBM WebSphere Adapter for SAP 1 (per Establi:shment) IBM Websphere Application Server Network Deploy- PVU 3.500 ment 2. GLOSSÁRIO 2.1. Plataforma de Integração - conjunto de softwares adquiridos pelo BNDES que se destinam a suportar o desenvolvimento das aplicações. 2.2. Incidente - Interrupção não planejada em um serviço de TI ou redução da qualidade de um serviço de TI. 2.3. Problema - A causa de um ou mais incidentes. 2.4. Solução de contorno - Solução temporária para um incidente ou problema para o qual ainda não existe uma solução definitiva. 2.5. Solução definitiva - ação tomada para reparar a causa raiz de um incidente, proble- ma ou substituir uma solução de contorno. 2.6. Chamado - ocorrência de incidente ou problema relatado formalmente pelo BNDES à CONTRATADA pela qual se espera uma solução definitiva ou solução de contorno acompanhada de uma justificativa para a impossibilidade dle solução definitiva. Tam- bém pode ser relativo a dúvidas simples. 2.7. Atendimento - qualquer comunicação que ocorra entre a CONTRATADA e o BNDES, relativa a algum chamado aberto. 23').
source_page('doc_ocs_076_2023',24,'":"li BNDfS Classificação: Documento Ostensivo (Lei n'' 13.303/2016) ..... Unidade Gestora : AJ 1/JULI C/GLI C3 3. CONSIDERAÇÕES SOBRE O RECEBIMENTO DOS SERVIÇOS 3.1. A CONTRATADA disporá do prazo máximo de 15 (quinze) dias úteis a partir da data de assinatura do contrato, para providenciar, junto a IBM , a emissão do documento de suporte das licenças associadas ao BNDES, Certificado de Prova de Titularidade (Proof of Entitlement Certificate), para ser arquivado junto ao contrato de forma a preservar o investimento e garantir que as condições contrntadas permaneçam inal- teradas durante toda vigência do contrato, mesmo que haja uma alteração unilateral no site do fabricante. 3.1 .1. O documento supracitado deverá ser enviado ao endereço de correio eletrô- nico do gestor do contrato . 4. DESCRIÇÃO DO SERVIÇO DE SUPORTE TÉCNICO E ATUA1LIZAÇÃO 4.1. Os serviços de suporte técnico e manutenção envolverão todas as atividades neces- sárias para garantir a operação contínua dos produtos descritos pelo Item 1.2. Desta forma, farão parte do escopo das atividades de suporte: 4.1 .1. Resolução de dúvidas e problemas, e esclarecimentos relativos à utilização e configuração das funcionalidades da solução; 4.1.2. Resolução de problemas de desempenho da solução; 4.1 .3. Resolução de problemas da solução que limitem ou impeçam o desenvolvi- mento e/ou execução das aplicações do BNDES que façam uso efetivo das suas funcionalidades; 4.1.4. Disponibilização de documentos técnicos do fabricante e de estrutura de pes- quisa em base de conhecimento para solução de problemas; 4.1 .5. Acesso às novas versões, atualizações e correções dos produtos IBM da so- lução, assim como suporte na implantação, caso solicitado. 4.2. Os serviços de suporte técnico e manutenção serão solicitados através da abertura de chamados via site Web ou correio eletrônico (e-mail). 4.3. A CONTRATADA deverá fornecer ao BNDES, em até 15 (quinze) dias úteis, a con- tar da solicitação do BNDES, um endereço de correio eletrônico (e-mail) e endereço do site Web que possibilite acionamento da sua central de suporte técnico, para fins de abertura e acompanhamento de chamados de suporte técnico. 4.4. O BNDES deverá ser comunicado de todas as vulnerabilidades críticas de segurança que venham a serem descobertas na solução implantada. A CONTRATADA terá até 2 (dois) dias úteis, a partir da data de anúncio da vulnerabilidade da solução, para realizar a comunicação. A comunicação se dará através de e-mail (ou ligação telefô- nica nos casos mais graves) para o Gestor do contrato e deverá conter o planeja- mento e ações para mitigar ou eliminar a vulnerabilidade . A comunicação deverá ocorrer no mesmo dia nos casos de falha de segurança grave e exploração em an- damento. 24').
source_page('doc_ocs_076_2023',25,'Classificação: Documento Ostensivo (Lei n'' 13.303/2016) á1 BNDES Unidade Gestora : AJ1 /JULI C/GLI C3 4.5. O serviço de suporte deverá estar disponível para abertura e acompanhamento de chamados em tempo integral (24 horas por dia, sete dias por semana, todos os dias do ano, inclusive sábados, domingos e feriados), para todas as modalidades. 4.5.1 . Serão aceitas interrupções programadas (para manutenção) previamente co- municadas ao BNDES com uma antecedência mínima de 24 horas corridas. 4.6. O serviço de suporte deverá ser prestado no idioma portui~uês do Brasil, preferenci- almente, ou no idioma inglês. 4.7. O BNDES poderá realizar a abertura de tantos chamados técnicos quanto julgar ne- cessários durante a vigência do contrato. 4.8. Os chamados de suporte técnico abertos serão classificados em níveis de severida- de pelos profissionais do BNDES, no ato da abertura, de acordo com os critérios de- finidos na tabela do Item 4.9. 4.9. A tabela abaixo indica os níveis de severidade, o objetivo do suporte e o prazo para iniciar o atendimento. Prazo para iniciar Severidade Descrição da Severidade li atendimento O funcionamento , no ambiente de produção, de qualquer um dos produtos listados no Item 1.2 está impossibilitado ou severamente prejudicado , de tal forma que pelo menos um sistema de Severidade 1 2 horas corridas negócio do BNDES está indisponível, por exemplo, a lntranet do BNDES não abre a página principal. O funcionamento, no ambiente de produção, de qualquer um dos produtos listados no Item 1.2 está severamente degradado ou limitado, de tal forma que pelo menos uma funcionalidade Severidade 2 4 horas úteis importante de pelo menos um sistema de negócio do BNDES está indisponível , por exemplo, parte do conteúdo da lntranet do BNDES não é exibido. O funcionamento , em qualquer ambiente, de qualquer um dos produtos listados no Item 1.2 está prejudicado ou apresenta degradação significativa de desempenho qu,e ocasiona impacto à administração da Plataforma, ao desenvolvimento de sistemas ou à execução de sistemas; Severidade 3 8 horas úteis Ou O funcionamento , em qualquer ambiente, de qualquer um dos listados no Item 1.2 encontra-se funcionando com a implementação de uma solução de contorno. O BNDES requer informações, melhorias ou esclarecimentos relativos à documentação sem Severidade 4 16 horas úteis impacto imediato à PLATAFORMA DE INTEGRAÇÃO. 4.1O. Compreende-se como horário útil aquele entre as 9:00 e 18:00 de segunda a sexta- feira, exceto feriados. 4.11 . Compreende-se como horário corrido aquele que considera 24 horas contínuas, 7 dias por semana, incluindo feriados. 25').
source_page('doc_ocs_076_2023',26,'Classificação: Documento Ostensivo (Lei n'' 13.303/2016) á1 BNDES Unidade Gestora : AJ 1/JULI C/GLI C3 4.12. Os chamados de suporte técnico de severidade 1, 2 e 3 só serão considerados en- cerrados quando for encontrada uma solução definitiva para o problema e com anuência formal do gestor de contrato ou do funcionário do BNDES responsável por sua abertura. Caso não seja possível encontrar uma soluçüo definitiva, serão aceitas soluções de contorno desde que a impossibilidade para a implementação de uma so- lução definitiva seja formalmente justificada ao final do chamado pela CONTRATA- DA. 4.12.1 . Essas justificativas poderão ou não ser aceitas pelo BNDES. O BNDES pode- rá a seu critério validar as justificativas da CONTA.ATADA com o fabricante, por exemplo, no caso mais comum , quando um bug no software for a justifica- tiva para a não implementação de uma solução definitiva por parte da CON- TRATADA. Caso o BNDES não aceite uma justificativa, a Contratada estará sujeita às penalidades previstas no Item 11. 4.13. A CONTRATADA deverá designar um profissional responsável pelo acompanha- mento das solicitações de suporte abertas pelo BNDES. Caberá a este profissional supervisionar os técnicos da CONTRATADA responsáveis pelo atendimento dos chamados abertos pelo BNDES. Este profissional será o contato oficial do BNDES com a CONTRATADA para assuntos relativos aos serviços de suporte técnico e ma- nutenção. A comunicação do BNDES com esse profissional será realizada obrigato- riamente em português do Brasil. 4.14. Durante a vigência contratual todos os eventuais erros ou falhas identificadas como decorrentes do funcionamento dos produtos listados no Item 1.2 deverão ser corrigi- dos pela CONTRATADA sem ônus adicionais para o BNDES. 4.15. Durante a vigência contratual, o BNDES terá direito a aplicar todas as atualizações de versão e release que forem lançadas nos softwares componentes dos produtos listados no Item 1.2, bem como a todo patch e hot fix que forem lançados. 4.16. As correções lançadas e seus roteiros de implantação deverão estar disponíveis ao BNDES para download, via Internet. 4.17. Ao final da vigência contratual , o BNDES continuará tendo as licenças de uso dos produtos listados no Item 1.2 por tempo indeterminado, na última versão disponível quando do término da vigência. 4.18. Caberá ao BNDES a decisão por migrar ou permanecer em determinada(s) ver- são(ões) ou (release(s)) de um ou mais dos componentes da lista de produtos do Item 1.2 com suporte ativo pela fornecedora, caso seja do seu entendimento que uma atualização possa vir a impactar o investimento realizado na versão a ser substi- tuída. 5. CONDIÇÕES PARA PAGAMENTO 5.1. O pagamento referente ao serviço de suporte técnico e atualização será efetuado em parcelas anuais, de forma antecipada, sendo que o início da efetiva prestação do serviço e, portanto, do seu pagamento, ocorrerá somente após a emissão do certifi- 26').
source_page('doc_ocs_076_2023',27,'Classificação: Documento Ostensivo (Lei n'' 13.303/2016) á1 BNDES Unidade Gestora : AJ 1/JULI C/GLI C3 cada de Prova de Titularidade (Proof of Entitlement) emitida pela IBM em nome do BNDES. 5.1.1. A data base para o pagamento das faturas anuais será definida pelo BNDES, sendo os valores do primeiro e último ano de prestação do serviço cobrados proporcionalmente ao tempo de prestação do serviço naqueles meses. 5.1.2. O pagamento do serviço de atualização e suporte técnico estará condicionado à validação da regularidade do certificado de Prova de Titularidade, durante todo o período contratual. 5.2. As faturas serão analisadas pelo Gestor do Contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisão , cabendo à CONTRATADA, caso sejam en- contradas divergências, emitir novas faturas com o valor correto ou comprovar a cor- reção dos valores contestados pelo BNDES. 5.3. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 1O (dez) dias úteis, ou ainda as em que, nos casos de serem contestadas pelo BNDES, seja comprovada a correção dos valores, será facultado à Contratada emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 1O (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou , alternativamente, emitir documento que prorrogue a da- ta de pagamento da fatura enviada. 6. PRAZOS CONTRATUAIS 6.1. A vigência do Contrato será de 24 (vinte e quatro) meses, contados a partir da data de assinatura, prorrogáveis até o limite legal de 60 (sessenta meses) , para a presta- ção do serviço de suporte técnico e atualização das licenças. 7. REAJUSTE 7.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso , pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI , divulgado pelo Instituto de Pesquisa Econômica Aplicada - IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI. 8. OBRIGAÇÕES DA CONTRATADA 8.1. Ao final da vigência contratual , o BNDES continuará tendo as licenças de uso dos produtos listados no Item 1.2 por tempo indeterminado, na última versão disponível quando do término da vigência. 27').
source_page('doc_ocs_076_2023',28,'Classificação: Documento Ostensivo (Lei n'' 13.303/2016) á1 BNDES Unidade Gestora : AJ 1/JULI C/GLI C3 8.2. Informar, em até 15 (dez) dias úteis após assinatura do contrato , endereço de correio eletrônico e endereço do site para abertura de chamados referentes ao suporte téc- nico. 9. GARANTIA CONTRATUAL 9.1. A vencedora CONTRATADA deverá prestar garantia contratual no valor equivalente a 5% (cinco por cento) sobre o valor total da contratação , na modalidade que vier a escolher, conforme previsto no art. 70, § 1º, da Lei 13.303/2016, no prazo de até 1O (dez) dias úteis a contar da solicitação pelo BNDES, prorrogável por igual período, a critério do BNDES. A garantia deverá cobrir todo o período de vigência contratual. 10. AJUSTES DE PAGAMENTO 10.1. Na hipótese de a CONTRATADA deixar de garantir os níveis para o serviço de su- porte técnico e atualização , previsto no Item 4.9, por problemas alheios ao BNDES, ficará(ão) sujeita(s) à aplicação de desconto de O,1% (um décimo por cento), para cada hora de atraso, na fatura anual do serviço de suporte técnico e atualização, cal- culado sobre seu valor. 10.1.1 . Para os ajustes de pagamentos dos atendimentos com severidade 1, serão consideradas horas corridas a partir da abertura do chamado, para as demais severidades será considerado conforme descrito na tabela do Item 4.9. 10.2. Em caso de frações de hora, os descontos estabelecidos no Item 10.1 serão calcula- dos proporcionalmente. 10.3. Os tempos para início de atendimento e, consequentemente, seus descontos serão aplicados de forma independente para cada um dos chamados, ainda que ocorram em intervalos de tempo concomitantes. 10.4. Os descontos serão efetuados na fatura anual correspondente à competência imedi- atamente posterior àquela da ocorrência de violação dos níveis de serviço exceto se ocorrerem no último ano de vigência do contrato, quando serão efetuados mediante aplicação de penalidade. 10.5. Os descontos efetuados na fatura anual do serviço serão limitados em 30% (trinta por cento) do valor da fatura. Na hipótese de a soma dos ajustes de pagamento ex- ceder esse limite, além da aplicação de desconto de 30% (trinta por cento), a CON- TRATADA estará sujeita às penalidades previstas no Item 11. 11. PENALIDADES 11 .1. Em caso de descumprimento das ex1gencias expressamente formuladas pelo BNDES ou inobservância de quaisquer obrigações contratuais e/ou legais, sem moti- vo justificado, a CONTRATADA ficará sujeita às seguintes penalidades: 11 .1.1 . Advertência ; 11.1.2. Multa decorrente de ajustes de pagamento por quebra do acordo de níveis de serviço no último ano de vigência do contrato, conforme previsto na Seção 1O; 28').
source_page('doc_ocs_076_2023',29,'Classificação: Documento Ostensivo (Lei n'' 13.303/2016) á1 BNDES Unidade Gestora : AJ1 /JULI C/GLI C3 11.1.3. Multa de até 20% (vinte por cento) sobre a parcela contratual descumprida, a critério da autoridade competente do BNDES, caso o descumprimento dos prazos de nível de serviço estabelecidos enseje ajustes de pagamento supe- riores aos limites previstos para descontos; 11.1.4. Multa de até 10% (dez por cento), incidente sobre o valor global do Contrato, em virtude de qualquer descumprimento contratual não previsto nas alíneas anteriores, apurada de acordo com a gravidade da infração; 11 .1.5. Suspensão temporária de participação em licitação e impedimento de contra- tar com o BNDES, por prazo previsto na legislação, apurado de acordo com a gravidade da infração. 11.2. O total das multas aplicadas não poderá exceder o montante de 30% (trinta por cen- to) do valor global do contrato durante a vigência contratual. 12. VALOR ESTIMADO DA CONTRATAÇÃO 12.1 . O valor global máximo estimado para a contratação é de até R$ 1.603.254,74 (um milhão, seiscentos e três mil, duzentos e cinquenta e quatro reais e setenta e quatro centavos) (. Os valores máximos unitário e anual, bem como os valores máximos de cada part number são previstos na tabela a seguir. Part Valor Valor total Valor total paira 24 ITEM Quantidade Number estimado anual meses Usuário Autori- zado IBM lnte- E0BRLLL 20 829,17 16.583,40 33.166,80 gration Desig- ner IBM Business Automation E0P9JLL 1.400 292,99 410.186,00 820 .372,00 Workflow Enter- prise IBM Business Automation Workflow Enter- E0P9LLL 200 283,89 56.778,00 113.556,00 prise Non- Production Por Estabeleci- menta IBM WebSphere E01U0LL 1 73 .674,97 73 .674,97 147.349,94 Adapter for SAP (per establish- ment) PVU IBM Web- sphere Applica- tion Server E025SLL 3.500 69,83 244.405,00 488.810,00 Network De- ployment Valor global estimado 801.627,37 1.603.2S4,74 29').
source_page('doc_ocs_076_2023',30,'":"li BNDfS Classificação: Documento Ostensivo (Lei n'' 13.303/2016) ..... Unidade Gestora : AJ 1/JULI C/GLI C3 13. DOCUMENTOS PARA ACEITAÇÃO DA PROPOSTA 13.1. Caso as licitantes não sejam o próprio fabricante, deverão apresentar, ainda, decla- ração das próprias Licitantes de que pertencem ao quadro de parceiros ou distribui- dores do fabricante para prestação do serviço de atualizaçào e suporte técnico corre- lato, e declaração do Licitante de que não houve registro de oportunidade. Caso o BNDES julgue necessário, poderá proceder diligência à fabricante ou consulta ao seu site visando a comprovação de que a licitante está autorizada a prestar o servi- ço. 30').
source_page('doc_ocs_076_2023',31,'Classificação: Documento Ostensivo (Lei n'' 13.303/2016) á1 BNDES Unidade Gestora : AJ 1/JULI C/GLI C3 ANEXO II-PROPOSTA 31').
source_page('doc_ocs_076_2023',32,'(41) 2118-7016 / 7035 41-i 0.4T.4 governo@vsdata .com .br / •••tv~s_ddQat;ta!,''.CQOº-Jm:nJ;.b2rr )li MATRIZ - Visconde do F/io Branco, 13 l O - Curitiba/ PR PREGÃO ELETRÔNICO PROPOSTA COMERCIAL Ao, Banco Nacional de Desenvolvimento Econômico e Social - BNDES A presente proposta tem como objeto o fornecimento dos itens abaixo discriminados, de acordo com as especificações constantes no Edital do PREGÃO ELETRÔNICO N''º 002/2023: Descrição do objeto: Contratação de serviços de atualização e suporte técnico de software dos produtos que compõem a Plataforma de Integração fornecidos pela mM . 1. DADOS DA PROPONENTE: NOME DA EMPRESA: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA ENDEREÇO: ROO . ANTONIO HEIL, 6250 - KM 06 GALPAOC MODULO 38 CIDADE: ITAJAI CEP: 88.318-112 ESTADO: se FONE/FAX DA EMPRESA: 41 2118-7035 FONE/FAXDOREPRESENTANTE:412118-7001 /412118-7016/7035 CNPJ Nº: 07.268.152/0004-6 l E-MAIL: governo@vsdata.com .br / @vsdata.com.br 2. RESPONSÁVEL PELA ASSINATURA DO CONTRATO/ PREPOSTO: Dados da autoridade competente que assinará o contrato: Nome: JULIO EDUARDO COSTA SANTOS Cargo: PRESIDENTE Documento de Identidade: no Órgão Expedidor: UF: CPF Nacionalidade: Profissão: - Estado Civil: ----- - e LO uo= RA E" ~~ A r= D'' D ~- =~''.~,~7 r~~ NUTANI>''~ ORACLE I Partner RedHat THALES V88AM').
source_page('doc_ocs_076_2023',33,'(41) 2118-7016 / 7035 41-i 0.4T.4 governo@vsdata .com .br / ■■■~@~vfJ.s~d!.çarrtQa_,_ç.c;;J02!mnJ.b~r MATRIZ - Visconde do F/io Branco, 13 l O - Curitiba/ PR 3. DO PREÇO OFERTADO AO OBJETO SOLICITADO: ITEM PARTNUMBER QUANTIDADE V~1LOR TOTAL ANUAL VALOR TOTAL PARA 24 MESES Usuário Autorizodo IBM lntegration EOBRLLL 20 R$ 773,2000 R$ 15.464,00 R$ 30.928,00 Designer IBM Business Automation EOP9 JLL 1.400 R$ 273 ,2100 R$ 382.494,00 R$ 764.988,00 Workflow Enterprise IBM Business Automation W orkflow Enterprise EOP9 LLL 200 R$ 26 4,7200 R$ 52.944,00 R$ 105.888,00 NonProduction Por Estabelecimento IBM WebSphere EOI U0LL 1 R$ 68.702,5900 R$ 68.702,59 R$ 137.405,18 Adapter for SAP PVU IBM Websphere Application E025S LL 3.500 R$ 65, 1200 R$ 227.920,00 R$ 455.840,00 Server Network Deployment VALOR TOTAL GLOBAL R$ 747.524,59 R$ 1.495.049,1B A) VALOR TOTAL ANUAL: R$ 747.524,59 (Setecentos e quarenta e sete mil quinhentos e vinte e quatro reais e cinquenta e nove centavos). 8) VALOR TOTAL PARA 24 MESES: R$ 1.495.049,18 (Um milhão quatrocentos e noventa e cinco mil quarenta e nove reais e dezoito centavos) 4. LINKS DE ACESSO PÚBLICO COM DESCRIÇÃO INTEGRAL DAS CARACTERÍSTICAS TÉCNICAS DO PRODUTO COTADO: a) https://www.ibm .com/docs/pt-br/bpm/8.5.7?topic=designer-getting-started-integration b) https://www.ibm.com/br-pt /products/business-automation-workflo e) https://www.ibm.com/ does/ en/bpm/8.5.6 ?topic=software-overview-websphere-ada pter -sa p d) https://www.ibm.com/docs/en/was-nd/8.5.5?topic=network-deployment-all-operating- systems-versio n-855 (MARCA: IBM) 5. CONDIÇÕES COMERCIAIS: A) Validade da Proposta: 60 (sessen ta) dias, a contar da data da c1bertura da sessão pública deste pregão eletrônico. B) Prazo de Entrega da solução: De acordo com o edital e seus respectivos anexos. C) Prazo de Pagamento: De acordo com o edital e seus respectivos anexos. D) Prazo de garantia do produto: De acordo com o edital e seus respectivos anexos. E) Declaramos que os preços acima indicados contemplam todos os custos diretos e indiretos incorridos na data de apresentação desta proposta incluindo, entre outros: tributos, encargos sociais, sa lários, recolhimentos previdenciários, fiscais, trabalhistas, ------ - e LO uo-= RA E" ~~ A r= D'' D ~- =~''.~,~7 r~~ NUTANI>''~ ORACLE I Partner RedHat THALES V88AM').
source_page('doc_ocs_076_2023',34,'(41) 2118-7016 / 7035 41-i 0.4T.4 governo@vsdata .com .br / ■■■1@0,1v~sd;;!iag_tJia1,_.cÇQorrm1_.bbrr MATRIZ - Visconde do F/io Branco, 13 l O - Curitiba/ PR materiais, transportes, despesas administrativas, seguro, frete , lucro e todos os custos pertinentes ao fornecimento contratado . F) Declaramos sob as penas da lei, que os produtos ofertados acima, bem como as condições de suporte e garantia atendem a todas as especificações exigidas neste anexo e instrumento convocatório, em sua integra. G) Declaração: Declaramos de forma expressa que temos plena ciência do conteúdo do Edital e Anexo{s) , e que atendemos a todas as condições estabelecidas para o presente Pregão; H) Concordamos com todas as exigências do Edital; 1) Declaramos que esta proposta foi elaborada de forma independente. J) Declaramos que não obtivemos vantagens comerciais junto ao fabricante {registro de oportunidade). Declara ainda, conforme disposto no Anexo I da Instrução Normativa SGD/ME nº 01 /2019 , baseada no Acórdão nº 2.569/2018 do Plenário do TCU , a não ocorrência de registro de oportunidade, em atenção à garantia dos princípios da isonomia e da seleção da proposta mais vantajosa. K) Declaramos que pertencemos ao quadro de parceiros do fabricante, sendo, portanto, autorizados a prestar o serviço objeto desta contratação , conforme modelo de declaração constante do Edital. L) O Licitante VS DATA declara ter ciência e aceitar todas as exigéncias do Edital do Pregão em referência , bem como todas as condições de execução do objeto, propondo sua execução pelo valor global de R$ 1.495.049,18, observado(s) o(s) valor(es) unitário(s) cotado(s) na(s) planilha(s) acima . 6. CONTAS BANCÁRIAS: VSDATA FILIAL se li BANCO CNPJ AGÊNCIA C/C ITAÚ 07.268.152/0004-6 l 0548 78012- l BANCO DO BRASIL 07.268.152/0004-6 l 3406-l 5832-7 CAIXA 07.268.152/0004-6 l 4267 405224-0 ----- - e LO uo= RA E" ~~ A r= D'' D ~- =~''.~,~7 r~~ NUTANI>''~ ORACLE I Partner RedHat THALES V88AM').
source_page('doc_ocs_076_2023',35,'(41) 2118-7016 / 7035 41-i 0.4T.4 govern o@vsd a ta .com .b r / ■■■~@~vfJ.s~d!.çarrtQa_,_ç.c;;Jo2tmnJ.b~r MATRIZ - Visconde do F/io Branco, 13 l O - Curitiba/ PR DADOS DA EMPRESA: Dados para Correspondência (envio de contrato, atas, ofício, eimpenho): VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA Rua Visconde do Rio Branco, 13 l O - 5° Andar - Centro - CEP. 80.420-2 l O- Curitiba - PR. Setor de Licitaç ão . Tel.: (41) 2118-7035 - E-mail: g overno@vsdato.com.br IT AJAI-SC , 15 de MARÇO de 2023. Assinado de forma digita l por JULIO JULIO EDUARDO COSTA EDUARDO COSTA SANTOS · --■ SANTOS,:11 Dados: 2023.03 .1S 12:18:08 -03''00'' VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA CNP J 07.268.152/0004-6 l Julio Eduardo Costa Santos (RG ) (CPF (Presidente) Para sua referência, o Contra to de Licença IBM para códigos de máquina e ma is instruções são explicadas no link abaixo: https://public.dhe .ibm.com/systems/support/warranty/pdfs/machcode/Zl 25-5468-06 09-2015 pi BR.pdf ----- - e LO uo-= RA E" ~~ A r= D'' D ~- =~''.~,~7 r~~ NUTANI>''~ ORACLE I Partner RedHat THALES V88AM').
source_page('doc_ocs_076_2023',36,'(41) 2118-7016 / 7035 41-i 0.4T.4 govern o@vsd a ta .com .b r / ■■■1@0,1v~sd;;!iag_tJia1,_.cÇQorrm1_.bbrr MATRIZ - Visconde do F/io Branco, 13 l O - Curitiba/ PR DECLARAÇÃO DE INEXISTÊNCIA DE IMPEDIMENTOS DE PARTICIPAÇÃO E DE CONTRATAÇÃO Ao, BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES PREGÃO ELETRÔNICO Nº 002/2023 - BNDES A empresa VS DATA COMÉRCIO E DISTRIBUIÇÃO LTDA, inscrita no CNP J sob nº 07.268.152/0004-6 l , por intermédio de seu representante legal infra-assinado, DECLARA , sob as penalidades da lei, a inexistência de impedimentos normativos à participação em licitação e/ou contratação com o BNDES ou suas subsidiárias (BNDES Participações S/ A - BNDESPAR e a Agência Especial de Financiamento Industrial - FINAME) , dentre os quais os previstos no art. 38 da Lei nº 13.303/2016, no Decreto nº 7.203/2010, na Política para Transações com Partes Relacionadas das Empresas do Sistema BNDES (Resolução DIR nº 3.567 /2019 - BNDES, atuolizada pela Decisão C.A. nº 67 /2020 - BNDES) e na Política de Equidade de Gênero e Valorização da Diversidade do BNDES, comprometendo-se , inclusive , a manter a inexistência de impedimentos em relação às normas que venham a substituí-los, 1) No tocante à inexistência de impedimentos para participação e contratação, declara que: (i) Não está declarado inidôneo para licitar ou contratar com a União Federal, ou não está cumprindo penalidade de impedimento de licitar e contratar com a União Federal; (ii) Não está cumprindo penalidade de suspensão temporária de pairticipação em licitação e impedimento de contratar com o Sistema BNDES; (iii) Não está proibido de licitar e contratar com a Administração Pública, bem como de receber incentivos, subsídios, subvenções, doações ou empréstimos de pessoas jurídicas de direito público ou de pessoas jurídicas controladas pelo Poder Público; (iv) Não possui administrador, diretor ou sócio / titular detentor de mais de 5% (cinco por cento) do capital social que esteja enquadrado nas hipótesesNprevistas no artigo 38 da Lei nº 13.303/2016; (v) Não possui administrador ou sócio / titular com poder de direção que seja cônjuge, companheiro ou parente em linha reta ou colateral , por consanguinidade ou afinidade, até o terceiro grau, de detentor de cargo em comissão ou função de confiança lotado na área do BNDES responsável pela demanda ou contratação ou de autoridade a ele hierarquicamente superior; ----- - e LO uo= RA E" ~~ A r= D'' D ~- =~''.~,~7 r~~ NUTANI>''~ ORACLE I Partner RedHat THALES V88AM').
source_page('doc_ocs_076_2023',37,'(41) 2118-7016 / 7035 41-i 0.4T.4 governo@vsdata .com .br / li■■■~@~vfJ.s~d!.çarrtQa_,_ç.c;;Jo2tmnJ.b~r MATRIZ - Visconde do F/io Branco, 13 l O - Curitiba/ PR (vi) Não designará, para a execução dos serviços ora contratados , profissionais que sejam cônjuge , companheiro(a) ou parente, em linha reta ou colateral , por consanguinidade ou afinidade, até o terceiro grau, de empregado ou dirigente do Sistema IBNDES; e (vii) Não emprega menor de dezoito anos em trabalho noturno, perigoso ou insalubre e não emprega menor de dezesseis anos, salvo na condição de aprendiz a partir dos quatorze anos. 11) Quanto à Política para Transações com Partes Relacionadas (Res. DIR 3567 /2019 - BNDES), declara que: (i) Não possui em seus quadros de Administração , Diretoria, Conselho ou Acionista/Catista/Sócio, pessoa que seja Superintendente, Diretor ou membro de Órgão Estatutário no Sistema BNDES, ou em relação a qualquer destes, cônjuge, companheiro , parente, consonguíneo ou afim, até o 2° grau; e (ii) não é controlada por qualquer pessoa referida no inciso (i) acima; (iii) Se compromete a observar as regras dispostas na Política paro Transações com Partes Relacionadas do BNDES e a informar ao BNDES, a qualquer tempo , a alteração das condições declarodas no toconte aos impedimentos de participoção e contratação. 111) Em observâncio à Política de Equidade de Gênero e Valoriização da Diversidade do BNDES (Res. CA 08/2020) , declara que: (i) inexiste decisão administrativa fina l sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pela sociedade ou por seus dirigentes, que importem em discriminação de raça ou gênero, trabalho infantil ou trabalho escravo, e/ou de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, ou ainda, de outros que caracterizem assédio moral ou sexual, ou importem em crime contra o meio ambiente. ----- - e LO uo= RA E" ~~ A r= D'' D ~- =~''.~,~7 r~~ NUTANI>''~ ORACLE I Partner RedHat THALES V88AM').
source_page('doc_ocs_076_2023',38,'(41) 2118-7016 / 7035 41-i 0.4T.4 governo@vsdata .com .br / ■■■~@~vfJ.s~d!.çarrtQa_,_ç.c;;Jo2tmnJ.b~r MATRIZ - Visconde do F/io Branco, 13 l O - Curitiba/ PR IV) Declara, por fim, que: (i) Disporá, no momento da contratação, de todos os recursos humanos e operacionais necessários à execução do objeto contratado; (ii) se compromete a informar ao BNDES, a qualquer tempo, a olteração das condições declaradas acima; (iii) Está plenamente ciente do teor e da extensão desta declaração e que detém plenos poderes e informações para firmá-la. ltajaí/SC, 15 de março de 2023. JULIO EDUARDO Assin ado de forma digital por JULIO _ SANTa.l EDUARDO __ COSTA COSTA SANTOS: Dados: 2023.03.15 12:1 8:31 -03 ''00'' VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA CNP J 07.268.152/0004-6 l Julio Eduardo Costa Santos (RG ) (CPF (Presidente) ----- - e LO uo-= RA E" ~~ A r= D'' D ~- =~''.~,~7 r~~ NUTANI>''~ ORACLE I Partner RedHat THALES V88AM').
source_page('doc_ocs_076_2023',39,'Classificação: Documento Ostensivo (Lei n'' 13.303/2016) á1 BNDES Unidade Gestora : AJ 1/JULI C/GLI C3 ANEXO III - MATRIZ DE, RISCO 39').
source_page('doc_ocs_076_2023',40,'Classificação: Documento Ostensivo (Lei n'' 13.303/2016) á1 BNDES Unidade Gestora : AJ1 /JULI C/GLI C3 ANEXO Ili- MATRIZ DE RISCOS Categoria Descrição Consequência Medidas Alocação do Ris- Mitigadoras do Ris- co co Atraso na execução Período sem caber- Dili11ência da Contratada do objeto contratual tura dos serviços Contratada na por culpa da Contra- de suporte e atuali- execução con- tada. zação, aplicação tratual. de penalidades e contingenciamento do suporte por equipe interna do BNDES. Fatos retardadores ou Período sem caber- Planejamento Contratada impeditivos da execu- tura dos serviços empresarial. ção do Contrato pró- de suporte e atuali- prios do risco ordinário zação, aplicação Risco Atinente da atividade empresa- de penalidades e Ao Tempo da rial ou da execução. contingenciamento Execução do suporte por equipe interna do BNDES. Atraso na execução Período sem caber- Cumprimento BNDES do objeto contratual tura dos serviços pelo BNDES por culpa do BNDES. de suporte e atuali- das atividades zação e necessárias a contingenciamento regular execu- do suporte por ção contratual. equipe interna do BNDES. Fatos retardadores ou Aumento do custo Revisão de BNDES impeditivos da execu- do produto e/ou do preço. ção do Contrato que serviço. não estejam na sua álea ordinária, tais como fatos do prínci- pe, caso fortuito ou de força maior, bem co- mo o retardamento determinado pelo BNDES, que compro- vadamente repercuta no preço contratado, observada a disciplina contratual. Alteração de enqua- Aumento ou dimi- Planejamento Contratada dramento tributário , nuição do lucro da tributário. em razão do resultado Contratada. ou de mudança da atividade empresarial , Risco da Ati- bem como por erro da vidade Em- Contratada na avalia- presaria! ção da hipótese de incidência tributária. 40').
source_page('doc_ocs_076_2023',41,'Classificação: Documento Ostensivo (Lei n'' 13.303/2016) á1 BNDES Unidade Gestora : AJ 1/JULI C/GLI C3 Variação da inflação Aumento ou dimi- Previsão de Contratada nuição do custo do reajuste. produto e/ou do serviço. Impossibilidade insta- Problemas na ope- Mapeamento BNDES lação de atualização ração do software. de customiza- e/ou correção forneci- ções e plane- da nos termos dos jamento na im- serviços de suporte, plementa-ção em decorrência de de melhorias do customização realiza- software. Risco Técnico da pelo BNDES e/ou e/ou Operaci- terceiro a seu serviço anal Descontinuidade de Período sem cober- Comunicação Contratada serviço de atualização tura dos serviços com antece- e suporte pelo fabri- de suporte e atuali- ciência mínima cante para determina- zação associados estipulada nas da(s) ferramenta(s) . à(s) ferramenta(s) Especificações afetada( s) , Técnicas do contingenciamento Edital. Supres- do suporte por são de valor de equipe interna do cobrança ao BNDES, e cobran- BNDES refe- ça indevida ao rente aos servi- BNDES por servi- ços de atuali- ços não realizados. zação e suporte associados à( s) ferramenta( s) afetada(s) . Riscos Responsabilização do Geração de Ressarcimen- Contratada Trabalhista e BNDES por verbas custos to , Previdenciário trabalhistas e trabalhistas e/ou pela Contra- previdenciárias dos previdenciários tada, profissionais da para o BNDES , ou retenção Contratada alocados além de na execução do eventuais de objeto contratual. honorários pagamento e advocatícios , compensação multas e verbas com valores a esta devidos , sucumbenciais . da quantia despendido pe- lo BNDES. Responsabilização do Débito ou Ressarcimento, Contratada BNDES por crédito tributário pela Contrata- recolhimento indevido ou fiscal (não da, em valor menor ou tributário). ou retenção de maior que o pagamento e Risco Tributário necessário, ou ainda compensação e Fiscal (não de ausência de com valores a tributário) . recolhimento , quando esta devidos , devido, sem que haja da culpa do BNDES. quantia despendido pe- lo BNDES. 41').
source_page('doc_ocs_076_2023',42,'":"li BNDfS Classif icaçã o: Documento Ostensivo (Lei n'' 13.303/2016) ..... Unidade Gestora : AJ 1/JULI C/GLI C3 ANEXO IV - TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL 42').
source_page('doc_ocs_076_2023',43,'~~ .... BNDfS Classificação: Documento Ostensivo (Lei n'' 13.303/2016) Unidade Gestora : AJ1 /JULIC/GLIC3 ANEXO IV-TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL TERMO DE CONFIDENCIALIDADE PARA CONTRATOS ADMINISTRATIVOS VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES - Contrato OCS nº 076/2023, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES , que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; 43').
source_page('doc_ocs_076_2023',44,'~~ .... BNDfS Classificação: Documento Osten sivo (Lei n'' 13.303/2016) Unidade Gestora : AJ1 /JULIC/GLIC3 II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeirn, administrativa, contábil e jurídica; V. Dados pessoais, especialmente de pessoa natural, independentemente do objeto do contrato envolver ou não o processamento de tais dados nos termos da Lei Geral de Proteção de Dados; VI. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 076/2023. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 076/2023, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 076/2023, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu 44').
source_page('doc_ocs_076_2023',45,'~~ .... BNDfS Classificação: Documento Osten sivo (Lei n'' 13.303/2016) Unidade Gestora : AJ1 /JULIC/GLIC3 controle ou posse seja de seus empregados, prepostos, prestadores de serviço seJa de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 076/2023, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA OITAVA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissiornais Terceirizados, de cada 45').
source_page('doc_ocs_076_2023',46,'~~ .... BNDfS Classificação: Documento Ostensivo (Lei n'' 13.303/2016) Unidade Gestora: AJ1 /JULIC/GLIC3 integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 076/2023. DE ACORDO, RESPONSÁVEL 46').
source_page('doc_ocs_076_2023',47,'":"li BNDfS Classif icaçã o: Documento Ostensivo (Lei n'' 13.303/2016) ..... Unidade Gestora : AJ 1/JULI C/GLI C3 ANEXO V - TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS 47').
source_page('doc_ocs_076_2023',48,'Classificação: Documento Ostensivo (Lei n'' 13.303/2016) á~ BNDES Unidade Gestora : AJ1 /JULIC/GLIC3 ANEXO V - TERMO DE CONFIDENCIALIDADE PAR.A PROFISSIONAIS TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS (identificação -Nome e CPF) doravante designado simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES - Contrato OCS nº 076/2023, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO SISTEMA BNDES; 48').
source_page('doc_ocs_076_2023',49,'Classificação: Documento Osten sivo (Lei n'' 13.303/2016) á~ BNDES Unidade Gestora : AJ1 /JULIC/GLIC3 II. Documentos relativos a estratégias econômicas, financeiras , de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeúra, administrativa, contábil e jurídica; V. Dados pessoais, especialmente de pessoa natural identificada ou identificável; VI. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 076/2023. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 076/2023, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 076/2023, para imediata devolução às EMPRESAS DO SISTEMA BNDES , todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa ou 49').
source_page('doc_ocs_076_2023',50,'Classificação: Documento Osten sivo (Lei n'' 13.303/2016) á~ BNDES Unidade Gestora : AJ1 /JULIC/GLIC3 confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº 076/2023, e abrangem as informações presentes e futuras . DE ACORDO, Rio de Janeiro, __ de _ _ _ _ _ _ _ _ _ _ de 2023 . RESPONSAVEL 50').
source_page('doc_ocs_076_2023',51,'Lista de Assinaturas Assinado por : JAMELLY BRAGA RIBEI RO , 041. * ** .***- **, assinado em : 29/03/2023 Papel: Testemunha 0 1 Assinado por : JULIO EDU ARDO COS TA SAN TOS , 089. ***.*** - **, assinado em : 29/03/2023 Papel : Representante Legal - Contratada Assinado por : LEONARDO DE BARROS CORREI A NEVES, 029. ***.***- **, assinado em: 29/03/2023 Papel: Testemun ha 02 g Assinado por : LU CIANA GIULI ANI DE OLI VEIRA REIS, 813 .***.***- **, assinado em : 29/0 3/2023 Função : Chefe de Departamento Papel : Chefe de Departamento - ATI/DEGAT - BNDES Assinado por : FERNANDO PASSERI LAVRADO, 004. ***.***- **, assinado em : 30/03/2023 Função : Superintendente Papel : Superintendente - ATI - BNDES Sistema SMD / Trâmite: 97511').
instance_of('contrato_ocs_076_2023','legal_service_agreement').
instance_of('c076_2023_provider','agent').
instance_of('c076_2023_customer','agent').
contract('contrato_ocs_076_2023').
plays_role('c076_2023_provider','hired_service_provider_role','contrato_ocs_076_2023').
plays_role('c076_2023_customer','service_customer_role','contrato_ocs_076_2023').
contract_metadata('contrato_ocs_076_2023','numero_ocs','076/2023').
contract_metadata_source('contrato_ocs_076_2023','numero_ocs','doc_ocs_076_2023',1).
contract_metadata('contrato_ocs_076_2023','numero_sap','4400005391').
contract_metadata_source('contrato_ocs_076_2023','numero_sap','doc_ocs_076_2023',1).
contract_metadata('contrato_ocs_076_2023','contratado','VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA.').
contract_metadata_source('contrato_ocs_076_2023','contratado','doc_ocs_076_2023',1).
contract_metadata('contrato_ocs_076_2023','contratante','BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES').
contract_metadata_source('contrato_ocs_076_2023','contratante','doc_ocs_076_2023',1).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00001','Preambulo',',..~ SNDfS Classificação: Documento Ostensivo (Lei n• 13.303/2016) ·~ Unidade Gesto ra: AJ1 /JU LICIGLIC3').
clause_of('c076_2023_main_00001','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',1,'Preambulo',',..~ SNDfS Classificação: Documento Ostensivo (Lei n• 13.303/2016) ·~ Unidade Gesto ra: AJ1 /JU LICIGLIC3').
contract_source_location('doc_ocs_076_2023',1,pages([1])).
contract_provenance('c076_2023_main_00001','doc_ocs_076_2023',paragraphs([1])).
contract_provenance_page('c076_2023_main_00001','doc_ocs_076_2023',pages([1])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00002','Preambulo','CONTRATO OCS N2 076/2023 CONTRATO SAP N2 4400005391').
clause_of('c076_2023_main_00002','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',2,'Preambulo','CONTRATO OCS N2 076/2023 CONTRATO SAP N2 4400005391').
contract_source_location('doc_ocs_076_2023',2,pages([1])).
contract_provenance('c076_2023_main_00002','doc_ocs_076_2023',paragraphs([2])).
contract_provenance_page('c076_2023_main_00002','doc_ocs_076_2023',pages([1])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00003','Preambulo','CONTRATO DE: PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO !NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL BNIDES E VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA, NA FORMA ABAIXO:').
clause_of('c076_2023_main_00003','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',3,'Preambulo','CONTRATO DE: PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO !NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL BNIDES E VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA, NA FORMA ABAIXO:').
contract_source_location('doc_ocs_076_2023',3,pages([1])).
contract_provenance('c076_2023_main_00003','doc_ocs_076_2023',paragraphs([3])).
contract_provenance_page('c076_2023_main_00003','doc_ocs_076_2023',pages([1])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00004','Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro - RJ , na Av. República do Chile, nº 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o nº 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social ; e VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA, com sede em Curitiba, Paraná, na rua Visconde do Rio Branco, nº 1310, 5º andar, CEP 80420-210, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 07.268.152/0001-19 e com filial na Rodovia Antonio Heil, 6250 (KM 06 GALPAOC MODULO 38) , ltajaí, Santa Catarina, CEP 88318-112, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 07.268.152/0004-61 , doravante denominada simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos , em conformidade com o procedimento do Pregão Eletrônico nº 002/2023 - BNDES, autorizado em 24/02/2023, por intermédio da IP ATI/DEGAT nº 03/2023, de 15/02/2023, conforme previsão orçamentária sob rubrica nº 31011700021 , centro de custo nº BN00004000 - CC Tl1, observado o disposto na Lei nº 13.303:/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm , entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
clause_of('c076_2023_main_00004','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',4,'Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro - RJ , na Av. República do Chile, nº 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o nº 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social ; e VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA, com sede em Curitiba, Paraná, na rua Visconde do Rio Branco, nº 1310, 5º andar, CEP 80420-210, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 07.268.152/0001-19 e com filial na Rodovia Antonio Heil, 6250 (KM 06 GALPAOC MODULO 38) , ltajaí, Santa Catarina, CEP 88318-112, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 07.268.152/0004-61 , doravante denominada simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos , em conformidade com o procedimento do Pregão Eletrônico nº 002/2023 - BNDES, autorizado em 24/02/2023, por intermédio da IP ATI/DEGAT nº 03/2023, de 15/02/2023, conforme previsão orçamentária sob rubrica nº 31011700021 , centro de custo nº BN00004000 - CC Tl1, observado o disposto na Lei nº 13.303:/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm , entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
contract_source_location('doc_ocs_076_2023',4,pages([1])).
contract_provenance('c076_2023_main_00004','doc_ocs_076_2023',paragraphs([4])).
contract_provenance_page('c076_2023_main_00004','doc_ocs_076_2023',pages([1])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00005','CLÁUSULA PRIMEIRA - OBJETO','O presente Contrato tem por objeto a prestação de serviços de atualização e suporte técnico de software dos produtos que compõem a Plataforma de Integração fornecidos pela IBM , conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 002/2023 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e li deste Contrato.').
clause_of('c076_2023_main_00005','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',5,'CLÁUSULA PRIMEIRA - OBJETO','O presente Contrato tem por objeto a prestação de serviços de atualização e suporte técnico de software dos produtos que compõem a Plataforma de Integração fornecidos pela IBM , conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 002/2023 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e li deste Contrato.').
contract_source_location('doc_ocs_076_2023',5,pages([1])).
contract_provenance('c076_2023_main_00005','doc_ocs_076_2023',paragraphs([5])).
contract_provenance_page('c076_2023_main_00005','doc_ocs_076_2023',pages([1])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00006','CLÁUSULA SEGUNDA - VIGÊNCIA','O presente Contrato terá duração de 24 (vinte e quatro) meses, a contar da data de sua assinatura, podendo ser prorrogado, mediante aditivo, até o limite total de 60 (sessenta) meses.').
clause_of('c076_2023_main_00006','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',6,'CLÁUSULA SEGUNDA - VIGÊNCIA','O presente Contrato terá duração de 24 (vinte e quatro) meses, a contar da data de sua assinatura, podendo ser prorrogado, mediante aditivo, até o limite total de 60 (sessenta) meses.').
contract_source_location('doc_ocs_076_2023',6,pages([1])).
contract_provenance('c076_2023_main_00006','doc_ocs_076_2023',paragraphs([6])).
contract_provenance_page('c076_2023_main_00006','doc_ocs_076_2023',pages([1])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00007','CLÁUSULA SEGUNDA - VIGÊNCIA','Contratante : BNDES').
clause_of('c076_2023_main_00007','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',7,'CLÁUSULA SEGUNDA - VIGÊNCIA','Contratante : BNDES').
contract_source_location('doc_ocs_076_2023',7,pages([1])).
contract_provenance('c076_2023_main_00007','doc_ocs_076_2023',paragraphs([7])).
contract_provenance_page('c076_2023_main_00007','doc_ocs_076_2023',pages([1])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00008','CLÁUSULA SEGUNDA - VIGÊNCIA',',..~ SNDfS Classificação: Documento Ostensivo (Lei n• 13.303/20 16) ·~ Unidade Gestora : AJ 1/JULICIGLIC3').
clause_of('c076_2023_main_00008','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',8,'CLÁUSULA SEGUNDA - VIGÊNCIA',',..~ SNDfS Classificação: Documento Ostensivo (Lei n• 13.303/20 16) ·~ Unidade Gestora : AJ 1/JULICIGLIC3').
contract_source_location('doc_ocs_076_2023',8,pages([2])).
contract_provenance('c076_2023_main_00008','doc_ocs_076_2023',paragraphs([8])).
contract_provenance_page('c076_2023_main_00008','doc_ocs_076_2023',pages([2])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00009','CLÁUSULA SEGUNDA - VIGÊNCIA','Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato.').
clause_of('c076_2023_main_00009','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',9,'CLÁUSULA SEGUNDA - VIGÊNCIA','Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato.').
contract_source_location('doc_ocs_076_2023',9,pages([2])).
contract_provenance('c076_2023_main_00009','doc_ocs_076_2023',paragraphs([9])).
contract_provenance_page('c076_2023_main_00009','doc_ocs_076_2023',pages([2])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00010','CLÁUSULA SEGUNDA - VIGÊNCIA','Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual.').
clause_of('c076_2023_main_00010','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',10,'CLÁUSULA SEGUNDA - VIGÊNCIA','Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual.').
contract_source_location('doc_ocs_076_2023',10,pages([2])).
contract_provenance('c076_2023_main_00010','doc_ocs_076_2023',paragraphs([10])).
contract_provenance_page('c076_2023_main_00010','doc_ocs_076_2023',pages([2])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00011','CLÁUSULA SEGUNDA - VIGÊNCIA','Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando- se a assinatura do CONTRATADO.').
clause_of('c076_2023_main_00011','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',11,'CLÁUSULA SEGUNDA - VIGÊNCIA','Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando- se a assinatura do CONTRATADO.').
contract_source_location('doc_ocs_076_2023',11,pages([2])).
contract_provenance('c076_2023_main_00011','doc_ocs_076_2023',paragraphs([11])).
contract_provenance_page('c076_2023_main_00011','doc_ocs_076_2023',pages([2])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00012','CLÁUSULA SEGUNDA - VIGÊNCIA','Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato.').
clause_of('c076_2023_main_00012','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',12,'CLÁUSULA SEGUNDA - VIGÊNCIA','Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato.').
contract_source_location('doc_ocs_076_2023',12,pages([2])).
contract_provenance('c076_2023_main_00012','doc_ocs_076_2023',paragraphs([12])).
contract_provenance_page('c076_2023_main_00012','doc_ocs_076_2023',pages([2])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00013','CLÁUSULA TERCEIRA - LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e li deste Contrato.').
clause_of('c076_2023_main_00013','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',13,'CLÁUSULA TERCEIRA - LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e li deste Contrato.').
contract_source_location('doc_ocs_076_2023',13,pages([2])).
contract_provenance('c076_2023_main_00013','doc_ocs_076_2023',paragraphs([13])).
contract_provenance_page('c076_2023_main_00013','doc_ocs_076_2023',pages([2])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00014','CLÁUSULA QUARTA - NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo 1(Termo de Referência) deste Contrato.').
clause_of('c076_2023_main_00014','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',14,'CLÁUSULA QUARTA - NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo 1(Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_076_2023',14,pages([2])).
contract_provenance('c076_2023_main_00014','doc_ocs_076_2023',paragraphs([14])).
contract_provenance_page('c076_2023_main_00014','doc_ocs_076_2023',pages([2])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00015','CLÁUSULA QUARTA - NÍVEIS DE SERVIÇO','Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo 1 (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
clause_of('c076_2023_main_00015','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',15,'CLÁUSULA QUARTA - NÍVEIS DE SERVIÇO','Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo 1 (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
contract_source_location('doc_ocs_076_2023',15,pages([2])).
contract_provenance('c076_2023_main_00015','doc_ocs_076_2023',paragraphs([15])).
contract_provenance_page('c076_2023_main_00015','doc_ocs_076_2023',pages([2])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00016','CLÁUSULA QUINTA- RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através do Gestor, mencionado na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo 1 (Termo de Referência) deste Contrato.').
clause_of('c076_2023_main_00016','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',16,'CLÁUSULA QUINTA- RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através do Gestor, mencionado na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo 1 (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_076_2023',16,pages([2])).
contract_provenance('c076_2023_main_00016','doc_ocs_076_2023',paragraphs([16])).
contract_provenance_page('c076_2023_main_00016','doc_ocs_076_2023',pages([2])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00017','CLÁUSULA QUINTA- RECEBIMENTO DO OBJETO','Contratante : BNDES').
clause_of('c076_2023_main_00017','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',17,'CLÁUSULA QUINTA- RECEBIMENTO DO OBJETO','Contratante : BNDES').
contract_source_location('doc_ocs_076_2023',17,pages([2])).
contract_provenance('c076_2023_main_00017','doc_ocs_076_2023',paragraphs([17])).
contract_provenance_page('c076_2023_main_00017','doc_ocs_076_2023',pages([2])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00018','CLÁUSULA QUINTA- RECEBIMENTO DO OBJETO',',..~ SNDfS Classificação: Documento Ostensivo (Lei n• 13.303/2016) ·~ Unidade Gesto ra: AJ1 /JU LICIGLIC3').
clause_of('c076_2023_main_00018','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',18,'CLÁUSULA QUINTA- RECEBIMENTO DO OBJETO',',..~ SNDfS Classificação: Documento Ostensivo (Lei n• 13.303/2016) ·~ Unidade Gesto ra: AJ1 /JU LICIGLIC3').
contract_source_location('doc_ocs_076_2023',18,pages([3])).
contract_provenance('c076_2023_main_00018','doc_ocs_076_2023',paragraphs([18])).
contract_provenance_page('c076_2023_main_00018','doc_ocs_076_2023',pages([3])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00019','CLÁUSULA SEXTA - PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 1.495.049,18 (um milhão, quatrocentos e noventa e cinco mil,, quarenta e nove reais e dezoito centavos) , conforme proposta apresentada (Anexo li deste Contrato) , observado o disposto na Cláusula de Pagamento deste Instrumento.').
clause_of('c076_2023_main_00019','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',19,'CLÁUSULA SEXTA - PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 1.495.049,18 (um milhão, quatrocentos e noventa e cinco mil,, quarenta e nove reais e dezoito centavos) , conforme proposta apresentada (Anexo li deste Contrato) , observado o disposto na Cláusula de Pagamento deste Instrumento.').
contract_source_location('doc_ocs_076_2023',19,pages([3])).
contract_provenance('c076_2023_main_00019','doc_ocs_076_2023',paragraphs([19])).
contract_provenance_page('c076_2023_main_00019','doc_ocs_076_2023',pages([3])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00020','CLÁUSULA SEXTA - PREÇO','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
clause_of('c076_2023_main_00020','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',20,'CLÁUSULA SEXTA - PREÇO','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
contract_source_location('doc_ocs_076_2023',20,pages([3])).
contract_provenance('c076_2023_main_00020','doc_ocs_076_2023',paragraphs([20])).
contract_provenance_page('c076_2023_main_00020','doc_ocs_076_2023',pages([3])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00021','CLÁUSULA SEXTA - PREÇO','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
clause_of('c076_2023_main_00021','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',21,'CLÁUSULA SEXTA - PREÇO','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
contract_source_location('doc_ocs_076_2023',21,pages([3])).
contract_provenance('c076_2023_main_00021','doc_ocs_076_2023',paragraphs([21])).
contract_provenance_page('c076_2023_main_00021','doc_ocs_076_2023',pages([3])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00022','CLÁUSULA SEXTA - PREÇO','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
clause_of('c076_2023_main_00022','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',22,'CLÁUSULA SEXTA - PREÇO','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
contract_source_location('doc_ocs_076_2023',22,pages([3])).
contract_provenance('c076_2023_main_00022','doc_ocs_076_2023',paragraphs([22])).
contract_provenance_page('c076_2023_main_00022','doc_ocs_076_2023',pages([3])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00023','CLÁUSULA SEXTA - PREÇO','Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los , caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
clause_of('c076_2023_main_00023','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',23,'CLÁUSULA SEXTA - PREÇO','Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los , caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
contract_source_location('doc_ocs_076_2023',23,pages([3])).
contract_provenance('c076_2023_main_00023','doc_ocs_076_2023',paragraphs([23])).
contract_provenance_page('c076_2023_main_00023','doc_ocs_076_2023',pages([3])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00024','CLÁUSULA SÉTIMA - PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, anualmente, e de forma antecipada, por meio de crédito em conta bancária, em até 1O (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal , e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo 1 (Termo de Referência) deste Instrumento.').
clause_of('c076_2023_main_00024','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',24,'CLÁUSULA SÉTIMA - PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, anualmente, e de forma antecipada, por meio de crédito em conta bancária, em até 1O (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal , e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo 1 (Termo de Referência) deste Instrumento.').
contract_source_location('doc_ocs_076_2023',24,pages([3])).
contract_provenance('c076_2023_main_00024','doc_ocs_076_2023',paragraphs([24])).
contract_provenance_page('c076_2023_main_00024','doc_ocs_076_2023',pages([3])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00025','CLÁUSULA SÉTIMA - PAGAMENTO','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo - ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir - possibilitando o cumprimento , pelo BNDES, das obrigaçôes fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem .').
clause_of('c076_2023_main_00025','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',25,'CLÁUSULA SÉTIMA - PAGAMENTO','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo - ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir - possibilitando o cumprimento , pelo BNDES, das obrigaçôes fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem .').
contract_source_location('doc_ocs_076_2023',25,pages([3])).
contract_provenance('c076_2023_main_00025','doc_ocs_076_2023',paragraphs([25])).
contract_provenance_page('c076_2023_main_00025','doc_ocs_076_2023',pages([3])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00026','CLÁUSULA SÉTIMA - PAGAMENTO','Contratante : BNDES').
clause_of('c076_2023_main_00026','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',26,'CLÁUSULA SÉTIMA - PAGAMENTO','Contratante : BNDES').
contract_source_location('doc_ocs_076_2023',26,pages([3])).
contract_provenance('c076_2023_main_00026','doc_ocs_076_2023',paragraphs([26])).
contract_provenance_page('c076_2023_main_00026','doc_ocs_076_2023',pages([3])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00027','CLÁUSULA SÉTIMA - PAGAMENTO',',..~ SNDfS Classificação: Documento Ostensivo (Lei n• 13.303/2016) ·~ Unidade Gestora : AJ1 /JULICIGLIC3').
clause_of('c076_2023_main_00027','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',27,'CLÁUSULA SÉTIMA - PAGAMENTO',',..~ SNDfS Classificação: Documento Ostensivo (Lei n• 13.303/2016) ·~ Unidade Gestora : AJ1 /JULICIGLIC3').
contract_source_location('doc_ocs_076_2023',27,pages([4])).
contract_provenance('c076_2023_main_00027','doc_ocs_076_2023',paragraphs([27])).
contract_provenance_page('c076_2023_main_00027','doc_ocs_076_2023',pages([4])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00028','CLÁUSULA SÉTIMA - PAGAMENTO','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, pre1ferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
clause_of('c076_2023_main_00028','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',28,'CLÁUSULA SÉTIMA - PAGAMENTO','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, pre1ferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
contract_source_location('doc_ocs_076_2023',28,pages([4])).
contract_provenance('c076_2023_main_00028','doc_ocs_076_2023',paragraphs([28])).
contract_provenance_page('c076_2023_main_00028','doc_ocs_076_2023',pages([4])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00029','CLÁUSULA SÉTIMA - PAGAMENTO','Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 1O (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
clause_of('c076_2023_main_00029','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',29,'CLÁUSULA SÉTIMA - PAGAMENTO','Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 1O (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
contract_source_location('doc_ocs_076_2023',29,pages([4])).
contract_provenance('c076_2023_main_00029','doc_ocs_076_2023',paragraphs([29])).
contract_provenance_page('c076_2023_main_00029','doc_ocs_076_2023',pages([4])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00030','CLÁUSULA SÉTIMA - PAGAMENTO','Parágrafo Quarto O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no').
clause_of('c076_2023_main_00030','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',30,'CLÁUSULA SÉTIMA - PAGAMENTO','Parágrafo Quarto O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no').
contract_source_location('doc_ocs_076_2023',30,pages([4])).
contract_provenance('c076_2023_main_00030','doc_ocs_076_2023',paragraphs([30])).
contract_provenance_page('c076_2023_main_00030','doc_ocs_076_2023',pages([4])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00031','CLÁUSULA SÉTIMA - PAGAMENTO','Parágrafo anterior.').
clause_of('c076_2023_main_00031','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',31,'CLÁUSULA SÉTIMA - PAGAMENTO','Parágrafo anterior.').
contract_source_location('doc_ocs_076_2023',31,pages([4])).
contract_provenance('c076_2023_main_00031','doc_ocs_076_2023',paragraphs([31])).
contract_provenance_page('c076_2023_main_00031','doc_ocs_076_2023',pages([4])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00032','CLÁUSULA SÉTIMA - PAGAMENTO','Parágrafo Quinto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
clause_of('c076_2023_main_00032','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',32,'CLÁUSULA SÉTIMA - PAGAMENTO','Parágrafo Quinto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
contract_source_location('doc_ocs_076_2023',32,pages([4])).
contract_provenance('c076_2023_main_00032','doc_ocs_076_2023',paragraphs([32])).
contract_provenance_page('c076_2023_main_00032','doc_ocs_076_2023',pages([4])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00033','CLÁUSULA SÉTIMA - PAGAMENTO','Parágrafo Sexto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações: 1. número da Ordem de Compra/Serviço - OCS; li. número SAP do Contrato; Ili. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
clause_of('c076_2023_main_00033','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',33,'CLÁUSULA SÉTIMA - PAGAMENTO','Parágrafo Sexto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações: 1. número da Ordem de Compra/Serviço - OCS; li. número SAP do Contrato; Ili. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_076_2023',33,pages([4])).
contract_provenance('c076_2023_main_00033','doc_ocs_076_2023',paragraphs([33])).
contract_provenance_page('c076_2023_main_00033','doc_ocs_076_2023',pages([4])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00034','CLÁUSULA SÉTIMA - PAGAMENTO','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
clause_of('c076_2023_main_00034','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',34,'CLÁUSULA SÉTIMA - PAGAMENTO','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_076_2023',34,pages([4])).
contract_provenance('c076_2023_main_00034','doc_ocs_076_2023',paragraphs([34])).
contract_provenance_page('c076_2023_main_00034','doc_ocs_076_2023',pages([4])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00035','CLÁUSULA SÉTIMA - PAGAMENTO','V. descrição detalhada do objeto executado e dos respectivos valores;').
clause_of('c076_2023_main_00035','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',35,'CLÁUSULA SÉTIMA - PAGAMENTO','V. descrição detalhada do objeto executado e dos respectivos valores;').
contract_source_location('doc_ocs_076_2023',35,pages([4])).
contract_provenance('c076_2023_main_00035','doc_ocs_076_2023',paragraphs([35])).
contract_provenance_page('c076_2023_main_00035','doc_ocs_076_2023',pages([4])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00036','CLÁUSULA SÉTIMA - PAGAMENTO','VI. período de referência da execução do objeto;').
clause_of('c076_2023_main_00036','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',36,'CLÁUSULA SÉTIMA - PAGAMENTO','VI. período de referência da execução do objeto;').
contract_source_location('doc_ocs_076_2023',36,pages([4])).
contract_provenance('c076_2023_main_00036','doc_ocs_076_2023',paragraphs([36])).
contract_provenance_page('c076_2023_main_00036','doc_ocs_076_2023',pages([4])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00037','CLÁUSULA SÉTIMA - PAGAMENTO','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscriç~io na Fazenda Municipal e/ou Estadual, conforme o caso;').
clause_of('c076_2023_main_00037','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',37,'CLÁUSULA SÉTIMA - PAGAMENTO','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscriç~io na Fazenda Municipal e/ou Estadual, conforme o caso;').
contract_source_location('doc_ocs_076_2023',37,pages([4])).
contract_provenance('c076_2023_main_00037','doc_ocs_076_2023',paragraphs([37])).
contract_provenance_page('c076_2023_main_00037','doc_ocs_076_2023',pages([4])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00038','CLÁUSULA SÉTIMA - PAGAMENTO','VIII. nome, telefone e e-mail do responsável pelo documento fiscail ou equivalente legal ;').
clause_of('c076_2023_main_00038','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',38,'CLÁUSULA SÉTIMA - PAGAMENTO','VIII. nome, telefone e e-mail do responsável pelo documento fiscail ou equivalente legal ;').
contract_source_location('doc_ocs_076_2023',38,pages([4])).
contract_provenance('c076_2023_main_00038','doc_ocs_076_2023',paragraphs([38])).
contract_provenance_page('c076_2023_main_00038','doc_ocs_076_2023',pages([4])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00039','CLÁUSULA SÉTIMA - PAGAMENTO','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
clause_of('c076_2023_main_00039','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',39,'CLÁUSULA SÉTIMA - PAGAMENTO','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
contract_source_location('doc_ocs_076_2023',39,pages([4])).
contract_provenance('c076_2023_main_00039','doc_ocs_076_2023',paragraphs([39])).
contract_provenance_page('c076_2023_main_00039','doc_ocs_076_2023',pages([4])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00040','CLÁUSULA SÉTIMA - PAGAMENTO','Contratante : BNDES').
clause_of('c076_2023_main_00040','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',40,'CLÁUSULA SÉTIMA - PAGAMENTO','Contratante : BNDES').
contract_source_location('doc_ocs_076_2023',40,pages([4])).
contract_provenance('c076_2023_main_00040','doc_ocs_076_2023',paragraphs([40])).
contract_provenance_page('c076_2023_main_00040','doc_ocs_076_2023',pages([4])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00041','CLÁUSULA SÉTIMA - PAGAMENTO',',..~ SNDfS Classificação: Documento Ostensivo (Lei n• 13.303/2016) ·~ Unidade Gestora : AJ1 /JULICIGLIC3').
clause_of('c076_2023_main_00041','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',41,'CLÁUSULA SÉTIMA - PAGAMENTO',',..~ SNDfS Classificação: Documento Ostensivo (Lei n• 13.303/2016) ·~ Unidade Gestora : AJ1 /JULICIGLIC3').
contract_source_location('doc_ocs_076_2023',41,pages([5])).
contract_provenance('c076_2023_main_00041','doc_ocs_076_2023',paragraphs([41])).
contract_provenance_page('c076_2023_main_00041','doc_ocs_076_2023',pages([5])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00042','CLÁUSULA SÉTIMA - PAGAMENTO','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social - BNDES;').
clause_of('c076_2023_main_00042','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',42,'CLÁUSULA SÉTIMA - PAGAMENTO','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social - BNDES;').
contract_source_location('doc_ocs_076_2023',42,pages([5])).
contract_provenance('c076_2023_main_00042','doc_ocs_076_2023',paragraphs([42])).
contract_provenance_page('c076_2023_main_00042','doc_ocs_076_2023',pages([5])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00043','CLÁUSULA SÉTIMA - PAGAMENTO','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
clause_of('c076_2023_main_00043','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',43,'CLÁUSULA SÉTIMA - PAGAMENTO','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
contract_source_location('doc_ocs_076_2023',43,pages([5])).
contract_provenance('c076_2023_main_00043','doc_ocs_076_2023',paragraphs([43])).
contract_provenance_page('c076_2023_main_00043','doc_ocs_076_2023',pages([5])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00044','CLÁUSULA SÉTIMA - PAGAMENTO','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
clause_of('c076_2023_main_00044','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',44,'CLÁUSULA SÉTIMA - PAGAMENTO','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
contract_source_location('doc_ocs_076_2023',44,pages([5])).
contract_provenance('c076_2023_main_00044','doc_ocs_076_2023',paragraphs([44])).
contract_provenance_page('c076_2023_main_00044','doc_ocs_076_2023',pages([5])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00045','CLÁUSULA SÉTIMA - PAGAMENTO','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF; XIV.número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
clause_of('c076_2023_main_00045','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',45,'CLÁUSULA SÉTIMA - PAGAMENTO','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF; XIV.número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
contract_source_location('doc_ocs_076_2023',45,pages([5])).
contract_provenance('c076_2023_main_00045','doc_ocs_076_2023',paragraphs([45])).
contract_provenance_page('c076_2023_main_00045','doc_ocs_076_2023',pages([5])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00046','CLÁUSULA SÉTIMA - PAGAMENTO','XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
clause_of('c076_2023_main_00046','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',46,'CLÁUSULA SÉTIMA - PAGAMENTO','XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
contract_source_location('doc_ocs_076_2023',46,pages([5])).
contract_provenance('c076_2023_main_00046','doc_ocs_076_2023',paragraphs([46])).
contract_provenance_page('c076_2023_main_00046','doc_ocs_076_2023',pages([5])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00047','CLÁUSULA SÉTIMA - PAGAMENTO','Parágrafo Sétimo Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
clause_of('c076_2023_main_00047','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',47,'CLÁUSULA SÉTIMA - PAGAMENTO','Parágrafo Sétimo Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
contract_source_location('doc_ocs_076_2023',47,pages([5])).
contract_provenance('c076_2023_main_00047','doc_ocs_076_2023',paragraphs([47])).
contract_provenance_page('c076_2023_main_00047','doc_ocs_076_2023',pages([5])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00048','CLÁUSULA SÉTIMA - PAGAMENTO','Parágrafo Oitavo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados , conforme le~~islação aplicável.').
clause_of('c076_2023_main_00048','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',48,'CLÁUSULA SÉTIMA - PAGAMENTO','Parágrafo Oitavo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados , conforme le~~islação aplicável.').
contract_source_location('doc_ocs_076_2023',48,pages([5])).
contract_provenance('c076_2023_main_00048','doc_ocs_076_2023',paragraphs([48])).
contract_provenance_page('c076_2023_main_00048','doc_ocs_076_2023',pages([5])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00049','CLÁUSULA SÉTIMA - PAGAMENTO','Parágrafo Nono O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATJ).DO esteja estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitaç:!3.o, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
clause_of('c076_2023_main_00049','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',49,'CLÁUSULA SÉTIMA - PAGAMENTO','Parágrafo Nono O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATJ).DO esteja estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitaç:!3.o, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
contract_source_location('doc_ocs_076_2023',49,pages([5])).
contract_provenance('c076_2023_main_00049','doc_ocs_076_2023',paragraphs([49])).
contract_provenance_page('c076_2023_main_00049','doc_ocs_076_2023',pages([5])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00050','CLÁUSULA SÉTIMA - PAGAMENTO','Parágrafo Décimo Ao documento fiscal ou equivalente legal deverão ser anexados: 1. certidões de regularidade fiscal exigidas na fase de habilitação; li. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso; Ili. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
clause_of('c076_2023_main_00050','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',50,'CLÁUSULA SÉTIMA - PAGAMENTO','Parágrafo Décimo Ao documento fiscal ou equivalente legal deverão ser anexados: 1. certidões de regularidade fiscal exigidas na fase de habilitação; li. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso; Ili. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
contract_source_location('doc_ocs_076_2023',50,pages([5])).
contract_provenance('c076_2023_main_00050','doc_ocs_076_2023',paragraphs([50])).
contract_provenance_page('c076_2023_main_00050','doc_ocs_076_2023',pages([5])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00051','CLÁUSULA SÉTIMA - PAGAMENTO','Contratante : BNDES').
clause_of('c076_2023_main_00051','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',51,'CLÁUSULA SÉTIMA - PAGAMENTO','Contratante : BNDES').
contract_source_location('doc_ocs_076_2023',51,pages([5])).
contract_provenance('c076_2023_main_00051','doc_ocs_076_2023',paragraphs([51])).
contract_provenance_page('c076_2023_main_00051','doc_ocs_076_2023',pages([5])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00052','CLÁUSULA SÉTIMA - PAGAMENTO',',..~ SNDfS Classificação: Documento Ostensivo (Lei n• 13.303/2016) ·~ Unidade Gestora : AJ1 /JULICIGLIC3').
clause_of('c076_2023_main_00052','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',52,'CLÁUSULA SÉTIMA - PAGAMENTO',',..~ SNDfS Classificação: Documento Ostensivo (Lei n• 13.303/2016) ·~ Unidade Gestora : AJ1 /JULICIGLIC3').
contract_source_location('doc_ocs_076_2023',52,pages([6])).
contract_provenance('c076_2023_main_00052','doc_ocs_076_2023',paragraphs([52])).
contract_provenance_page('c076_2023_main_00052','doc_ocs_076_2023',pages([6])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00053','CLÁUSULA SÉTIMA - PAGAMENTO','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado;').
clause_of('c076_2023_main_00053','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',53,'CLÁUSULA SÉTIMA - PAGAMENTO','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado;').
contract_source_location('doc_ocs_076_2023',53,pages([6])).
contract_provenance('c076_2023_main_00053','doc_ocs_076_2023',paragraphs([53])).
contract_provenance_page('c076_2023_main_00053','doc_ocs_076_2023',pages([6])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00054','CLÁUSULA SÉTIMA - PAGAMENTO','Parágrafo Décimo Primeiro Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível , interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
clause_of('c076_2023_main_00054','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',54,'CLÁUSULA SÉTIMA - PAGAMENTO','Parágrafo Décimo Primeiro Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível , interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
contract_source_location('doc_ocs_076_2023',54,pages([6])).
contract_provenance('c076_2023_main_00054','doc_ocs_076_2023',paragraphs([54])).
contract_provenance_page('c076_2023_main_00054','doc_ocs_076_2023',pages([6])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00055','CLÁUSULA SÉTIMA - PAGAMENTO','Parágrafo Décimo Segundo Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
clause_of('c076_2023_main_00055','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',55,'CLÁUSULA SÉTIMA - PAGAMENTO','Parágrafo Décimo Segundo Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
contract_source_location('doc_ocs_076_2023',55,pages([6])).
contract_provenance('c076_2023_main_00055','doc_ocs_076_2023',paragraphs([55])).
contract_provenance_page('c076_2023_main_00055','doc_ocs_076_2023',pages([6])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00056','CLÁUSULA SÉTIMA - PAGAMENTO','Parágrafo Décimo Terceiro Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
clause_of('c076_2023_main_00056','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',56,'CLÁUSULA SÉTIMA - PAGAMENTO','Parágrafo Décimo Terceiro Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
contract_source_location('doc_ocs_076_2023',56,pages([6])).
contract_provenance('c076_2023_main_00056','doc_ocs_076_2023',paragraphs([56])).
contract_provenance_page('c076_2023_main_00056','doc_ocs_076_2023',pages([6])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00057','CLÁUSULA SÉTIMA - PAGAMENTO','Parágrafo Décimo Quarto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
clause_of('c076_2023_main_00057','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',57,'CLÁUSULA SÉTIMA - PAGAMENTO','Parágrafo Décimo Quarto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
contract_source_location('doc_ocs_076_2023',57,pages([6])).
contract_provenance('c076_2023_main_00057','doc_ocs_076_2023',paragraphs([57])).
contract_provenance_page('c076_2023_main_00057','doc_ocs_076_2023',pages([6])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00058','CLÁUSULA OITAVA-EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI , do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
clause_of('c076_2023_main_00058','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',58,'CLÁUSULA OITAVA-EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI , do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
contract_source_location('doc_ocs_076_2023',58,pages([6])).
contract_provenance('c076_2023_main_00058','doc_ocs_076_2023',paragraphs([58])).
contract_provenance_page('c076_2023_main_00058','doc_ocs_076_2023',pages([6])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00059','CLÁUSULA OITAVA-EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 15/03/2023, data de apresentação da proposta (Anexo li deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo da Tecnologia da Informação (ICTI), divulgado pelo Instituto de Pesquisa Econômica Aplicada - IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento.').
clause_of('c076_2023_main_00059','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',59,'CLÁUSULA OITAVA-EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 15/03/2023, data de apresentação da proposta (Anexo li deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo da Tecnologia da Informação (ICTI), divulgado pelo Instituto de Pesquisa Econômica Aplicada - IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento.').
contract_source_location('doc_ocs_076_2023',59,pages([6])).
contract_provenance('c076_2023_main_00059','doc_ocs_076_2023',paragraphs([59])).
contract_provenance_page('c076_2023_main_00059','doc_ocs_076_2023',pages([6])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00060','CLÁUSULA OITAVA-EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no Contratante : BNDES').
clause_of('c076_2023_main_00060','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',60,'CLÁUSULA OITAVA-EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no Contratante : BNDES').
contract_source_location('doc_ocs_076_2023',60,pages([6])).
contract_provenance('c076_2023_main_00060','doc_ocs_076_2023',paragraphs([60])).
contract_provenance_page('c076_2023_main_00060','doc_ocs_076_2023',pages([6])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00061','CLÁUSULA OITAVA-EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO',',..~ SNDfS Classificação: Documento Ostensivo (Lei n• 13.303/2016) ·~ Unidade Gestora : AJ1 /JULICIGLIC3').
clause_of('c076_2023_main_00061','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',61,'CLÁUSULA OITAVA-EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO',',..~ SNDfS Classificação: Documento Ostensivo (Lei n• 13.303/2016) ·~ Unidade Gestora : AJ1 /JULICIGLIC3').
contract_source_location('doc_ocs_076_2023',61,pages([7])).
contract_provenance('c076_2023_main_00061','doc_ocs_076_2023',paragraphs([61])).
contract_provenance_page('c076_2023_main_00061','doc_ocs_076_2023',pages([7])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00062','CLÁUSULA OITAVA-EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Rtiscos, respeitando-se o seguinte: 1. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador; li. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e Ili. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
clause_of('c076_2023_main_00062','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',62,'CLÁUSULA OITAVA-EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Rtiscos, respeitando-se o seguinte: 1. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador; li. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e Ili. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
contract_source_location('doc_ocs_076_2023',62,pages([7])).
contract_provenance('c076_2023_main_00062','doc_ocs_076_2023',paragraphs([62])).
contract_provenance_page('c076_2023_main_00062','doc_ocs_076_2023',pages([7])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00063','CLÁUSULA OITAVA-EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRIATADO apresentar as informações solicitadas pelo BNDES.').
clause_of('c076_2023_main_00063','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',63,'CLÁUSULA OITAVA-EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRIATADO apresentar as informações solicitadas pelo BNDES.').
contract_source_location('doc_ocs_076_2023',63,pages([7])).
contract_provenance('c076_2023_main_00063','doc_ocs_076_2023',paragraphs([63])).
contract_provenance_page('c076_2023_main_00063','doc_ocs_076_2023',pages([7])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00064','CLÁUSULA OITAVA-EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que: 1. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços; li. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços; Ili. o BNDES deverá analisar o pedido de reajuste e/ou revisào de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
clause_of('c076_2023_main_00064','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',64,'CLÁUSULA OITAVA-EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que: 1. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços; li. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços; Ili. o BNDES deverá analisar o pedido de reajuste e/ou revisào de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
contract_source_location('doc_ocs_076_2023',64,pages([7])).
contract_provenance('c076_2023_main_00064','doc_ocs_076_2023',paragraphs([64])).
contract_provenance_page('c076_2023_main_00064','doc_ocs_076_2023',pages([7])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00065','CLÁUSULA OITAVA-EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisãto.').
clause_of('c076_2023_main_00065','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',65,'CLÁUSULA OITAVA-EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisãto.').
contract_source_location('doc_ocs_076_2023',65,pages([7])).
contract_provenance('c076_2023_main_00065','doc_ocs_076_2023',paragraphs([65])).
contract_provenance_page('c076_2023_main_00065','doc_ocs_076_2023',pages([7])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00066','CLÁUSULA OITAVA-EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Contratante : BNDES').
clause_of('c076_2023_main_00066','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',66,'CLÁUSULA OITAVA-EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Contratante : BNDES').
contract_source_location('doc_ocs_076_2023',66,pages([7])).
contract_provenance('c076_2023_main_00066','doc_ocs_076_2023',paragraphs([66])).
contract_provenance_page('c076_2023_main_00066','doc_ocs_076_2023',pages([7])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00067','CLÁUSULA OITAVA-EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO',',..~ SNDfS Classificação: Documento Ostensivo (Lei n• 13.303/20 16) ·~ Unidade Gestora : AJ 1/JULICIGLIC3').
clause_of('c076_2023_main_00067','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',67,'CLÁUSULA OITAVA-EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO',',..~ SNDfS Classificação: Documento Ostensivo (Lei n• 13.303/20 16) ·~ Unidade Gestora : AJ 1/JULICIGLIC3').
contract_source_location('doc_ocs_076_2023',67,pages([8])).
contract_provenance('c076_2023_main_00067','doc_ocs_076_2023',paragraphs([67])).
contract_provenance_page('c076_2023_main_00067','doc_ocs_076_2023',pages([8])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00068','CLÁUSULA OITAVA-EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico-financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este: 1. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou li. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior.').
clause_of('c076_2023_main_00068','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',68,'CLÁUSULA OITAVA-EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico-financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este: 1. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou li. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior.').
contract_source_location('doc_ocs_076_2023',68,pages([8])).
contract_provenance('c076_2023_main_00068','doc_ocs_076_2023',paragraphs([68])).
contract_provenance_page('c076_2023_main_00068','doc_ocs_076_2023',pages([8])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00069','CLÁUSULA OITAVA-EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Sexto Na ocorrência da hipótese prevista no inciso li do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo.').
clause_of('c076_2023_main_00069','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',69,'CLÁUSULA OITAVA-EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Sexto Na ocorrência da hipótese prevista no inciso li do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo.').
contract_source_location('doc_ocs_076_2023',69,pages([8])).
contract_provenance('c076_2023_main_00069','doc_ocs_076_2023',paragraphs([69])).
contract_provenance_page('c076_2023_main_00069','doc_ocs_076_2023',pages([8])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00070','CLÁUSULA NONA - MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo Ili deste Contrato.').
clause_of('c076_2023_main_00070','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',70,'CLÁUSULA NONA - MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo Ili deste Contrato.').
contract_source_location('doc_ocs_076_2023',70,pages([8])).
contract_provenance('c076_2023_main_00070','doc_ocs_076_2023',paragraphs([70])).
contract_provenance_page('c076_2023_main_00070','doc_ocs_076_2023',pages([8])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00071','CLÁUSULA NONA - MATRIZ DE RISCOS','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
clause_of('c076_2023_main_00071','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',71,'CLÁUSULA NONA - MATRIZ DE RISCOS','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
contract_source_location('doc_ocs_076_2023',71,pages([8])).
contract_provenance('c076_2023_main_00071','doc_ocs_076_2023',paragraphs([71])).
contract_provenance_page('c076_2023_main_00071','doc_ocs_076_2023',pages([8])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00072','CLÁUSULA NONA - MATRIZ DE RISCOS','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
clause_of('c076_2023_main_00072','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',72,'CLÁUSULA NONA - MATRIZ DE RISCOS','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
contract_source_location('doc_ocs_076_2023',72,pages([8])).
contract_provenance('c076_2023_main_00072','doc_ocs_076_2023',paragraphs([72])).
contract_provenance_page('c076_2023_main_00072','doc_ocs_076_2023',pages([8])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00073','CLÁUSULA DÉCIMA - GARANTIA CONTRATUAL','O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 74.752,46 (setenta e quatro mil, setecentos e cinquenta e dois reais e quarenta e seis centavos), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais. 1. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação; li. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção').
clause_of('c076_2023_main_00073','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',73,'CLÁUSULA DÉCIMA - GARANTIA CONTRATUAL','O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 74.752,46 (setenta e quatro mil, setecentos e cinquenta e dois reais e quarenta e seis centavos), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais. 1. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação; li. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção').
contract_source_location('doc_ocs_076_2023',73,pages([8])).
contract_provenance('c076_2023_main_00073','doc_ocs_076_2023',paragraphs([73])).
contract_provenance_page('c076_2023_main_00073','doc_ocs_076_2023',pages([8])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00074','CLÁUSULA DÉCIMA - GARANTIA CONTRATUAL','Contratante : BNDES').
clause_of('c076_2023_main_00074','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',74,'CLÁUSULA DÉCIMA - GARANTIA CONTRATUAL','Contratante : BNDES').
contract_source_location('doc_ocs_076_2023',74,pages([8])).
contract_provenance('c076_2023_main_00074','doc_ocs_076_2023',paragraphs([74])).
contract_provenance_page('c076_2023_main_00074','doc_ocs_076_2023',pages([8])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00075','CLÁUSULA DÉCIMA - GARANTIA CONTRATUAL','á~ BNDES Unidade Gestora : AJ1 /JULICIGLIC3').
clause_of('c076_2023_main_00075','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',75,'CLÁUSULA DÉCIMA - GARANTIA CONTRATUAL','á~ BNDES Unidade Gestora : AJ1 /JULICIGLIC3').
contract_source_location('doc_ocs_076_2023',75,pages([9])).
contract_provenance('c076_2023_main_00075','doc_ocs_076_2023',paragraphs([75])).
contract_provenance_page('c076_2023_main_00075','doc_ocs_076_2023',pages([9])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00076','CLÁUSULA DÉCIMA - GARANTIA CONTRATUAL','Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente:').
clause_of('c076_2023_main_00076','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',76,'CLÁUSULA DÉCIMA - GARANTIA CONTRATUAL','Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente:').
contract_source_location('doc_ocs_076_2023',76,pages([9])).
contract_provenance('c076_2023_main_00076','doc_ocs_076_2023',paragraphs([76])).
contract_provenance_page('c076_2023_main_00076','doc_ocs_076_2023',pages([9])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00077','CLÁUSULA DÉCIMA - GARANTIA CONTRATUAL','a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual;').
clause_of('c076_2023_main_00077','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',77,'CLÁUSULA DÉCIMA - GARANTIA CONTRATUAL','a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual;').
contract_source_location('doc_ocs_076_2023',77,pages([9])).
contract_provenance('c076_2023_main_00077','doc_ocs_076_2023',paragraphs([77])).
contract_provenance_page('c076_2023_main_00077','doc_ocs_076_2023',pages([9])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00078','CLÁUSULA DÉCIMA - GARANTIA CONTRATUAL','a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual , para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes. Ili. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervençào do BACEN. a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
clause_of('c076_2023_main_00078','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',78,'CLÁUSULA DÉCIMA - GARANTIA CONTRATUAL','a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual , para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes. Ili. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervençào do BACEN. a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
contract_source_location('doc_ocs_076_2023',78,pages([9])).
contract_provenance('c076_2023_main_00078','doc_ocs_076_2023',paragraphs([78])).
contract_provenance_page('c076_2023_main_00078','doc_ocs_076_2023',pages([9])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00079','CLÁUSULA DÉCIMA - GARANTIA CONTRATUAL','Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
clause_of('c076_2023_main_00079','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',79,'CLÁUSULA DÉCIMA - GARANTIA CONTRATUAL','Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
contract_source_location('doc_ocs_076_2023',79,pages([9])).
contract_provenance('c076_2023_main_00079','doc_ocs_076_2023',paragraphs([79])).
contract_provenance_page('c076_2023_main_00079','doc_ocs_076_2023',pages([9])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00080','CLÁUSULA DÉCIMA - GARANTIA CONTRATUAL','Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso li do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c076_2023_main_00080','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',80,'CLÁUSULA DÉCIMA - GARANTIA CONTRATUAL','Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso li do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_076_2023',80,pages([9])).
contract_provenance('c076_2023_main_00080','doc_ocs_076_2023',paragraphs([80])).
contract_provenance_page('c076_2023_main_00080','doc_ocs_076_2023',pages([9])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00081','CLÁUSULA DÉCIMA - GARANTIA CONTRATUAL','Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES.').
clause_of('c076_2023_main_00081','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',81,'CLÁUSULA DÉCIMA - GARANTIA CONTRATUAL','Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES.').
contract_source_location('doc_ocs_076_2023',81,pages([9])).
contract_provenance('c076_2023_main_00081','doc_ocs_076_2023',paragraphs([81])).
contract_provenance_page('c076_2023_main_00081','doc_ocs_076_2023',pages([9])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00082','CLÁUSULA DÉCIMA - GARANTIA CONTRATUAL','Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia,').
clause_of('c076_2023_main_00082','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',82,'CLÁUSULA DÉCIMA - GARANTIA CONTRATUAL','Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia,').
contract_source_location('doc_ocs_076_2023',82,pages([9])).
contract_provenance('c076_2023_main_00082','doc_ocs_076_2023',paragraphs([82])).
contract_provenance_page('c076_2023_main_00082','doc_ocs_076_2023',pages([9])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00083','CLÁUSULA DÉCIMA - GARANTIA CONTRATUAL','Contratante : BNDES').
clause_of('c076_2023_main_00083','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',83,'CLÁUSULA DÉCIMA - GARANTIA CONTRATUAL','Contratante : BNDES').
contract_source_location('doc_ocs_076_2023',83,pages([9])).
contract_provenance('c076_2023_main_00083','doc_ocs_076_2023',paragraphs([83])).
contract_provenance_page('c076_2023_main_00083','doc_ocs_076_2023',pages([9])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00084','CLÁUSULA DÉCIMA - GARANTIA CONTRATUAL',',..~ SNDfS Classificação: Documento Ostensivo (Lei n• 13.303/2016) ·~ Unidade Gesto ra: AJ1 /JU LICIGLIC3').
clause_of('c076_2023_main_00084','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',84,'CLÁUSULA DÉCIMA - GARANTIA CONTRATUAL',',..~ SNDfS Classificação: Documento Ostensivo (Lei n• 13.303/2016) ·~ Unidade Gesto ra: AJ1 /JU LICIGLIC3').
contract_source_location('doc_ocs_076_2023',84,pages([10])).
contract_provenance('c076_2023_main_00084','doc_ocs_076_2023',paragraphs([84])).
contract_provenance_page('c076_2023_main_00084','doc_ocs_076_2023',pages([10])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00085','CLÁUSULA DÉCIMA - GARANTIA CONTRATUAL','no prazo de 1O (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES .').
clause_of('c076_2023_main_00085','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',85,'CLÁUSULA DÉCIMA - GARANTIA CONTRATUAL','no prazo de 1O (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES .').
contract_source_location('doc_ocs_076_2023',85,pages([10])).
contract_provenance('c076_2023_main_00085','doc_ocs_076_2023',paragraphs([85])).
contract_provenance_page('c076_2023_main_00085','doc_ocs_076_2023',pages([10])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00086','CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO: 1. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES; li. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação; Ili. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ;').
clause_of('c076_2023_main_00086','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',86,'CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO: 1. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES; li. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação; Ili. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ;').
contract_source_location('doc_ocs_076_2023',86,pages([10])).
contract_provenance('c076_2023_main_00086','doc_ocs_076_2023',paragraphs([86])).
contract_provenance_page('c076_2023_main_00086','doc_ocs_076_2023',pages([10])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00087','CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRATADO','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros , não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
clause_of('c076_2023_main_00087','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',87,'CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRATADO','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros , não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
contract_source_location('doc_ocs_076_2023',87,pages([10])).
contract_provenance('c076_2023_main_00087','doc_ocs_076_2023',paragraphs([87])).
contract_provenance_page('c076_2023_main_00087','doc_ocs_076_2023',pages([10])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00088','CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRATADO','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
clause_of('c076_2023_main_00088','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',88,'CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRATADO','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
contract_source_location('doc_ocs_076_2023',88,pages([10])).
contract_provenance('c076_2023_main_00088','doc_ocs_076_2023',paragraphs([88])).
contract_provenance_page('c076_2023_main_00088','doc_ocs_076_2023',pages([10])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00089','CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRATADO','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
clause_of('c076_2023_main_00089','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',89,'CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRATADO','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
contract_source_location('doc_ocs_076_2023',89,pages([10])).
contract_provenance('c076_2023_main_00089','doc_ocs_076_2023',paragraphs([89])).
contract_provenance_page('c076_2023_main_00089','doc_ocs_076_2023',pages([10])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00090','CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRATADO','VII. providenciar, perante a Receita Federal do Brasil - RFB , comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006 ;').
clause_of('c076_2023_main_00090','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',90,'CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRATADO','VII. providenciar, perante a Receita Federal do Brasil - RFB , comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006 ;').
contract_source_location('doc_ocs_076_2023',90,pages([10])).
contract_provenance('c076_2023_main_00090','doc_ocs_076_2023',paragraphs([90])).
contract_provenance_page('c076_2023_main_00090','doc_ocs_076_2023',pages([10])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00091','CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRATADO','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
clause_of('c076_2023_main_00091','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',91,'CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRATADO','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
contract_source_location('doc_ocs_076_2023',91,pages([10])).
contract_provenance('c076_2023_main_00091','doc_ocs_076_2023',paragraphs([91])).
contract_provenance_page('c076_2023_main_00091','doc_ocs_076_2023',pages([10])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00092','CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRATADO','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
clause_of('c076_2023_main_00092','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',92,'CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRATADO','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
contract_source_location('doc_ocs_076_2023',92,pages([10])).
contract_provenance('c076_2023_main_00092','doc_ocs_076_2023',paragraphs([92])).
contract_provenance_page('c076_2023_main_00092','doc_ocs_076_2023',pages([10])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00093','CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRATADO','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
clause_of('c076_2023_main_00093','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',93,'CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRATADO','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
contract_source_location('doc_ocs_076_2023',93,pages([10])).
contract_provenance('c076_2023_main_00093','doc_ocs_076_2023',paragraphs([93])).
contract_provenance_page('c076_2023_main_00093','doc_ocs_076_2023',pages([10])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00094','CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRATADO','XI. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de Contratante : BNDES').
clause_of('c076_2023_main_00094','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',94,'CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRATADO','XI. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de Contratante : BNDES').
contract_source_location('doc_ocs_076_2023',94,pages([10])).
contract_provenance('c076_2023_main_00094','doc_ocs_076_2023',paragraphs([94])).
contract_provenance_page('c076_2023_main_00094','doc_ocs_076_2023',pages([10])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00095','CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRATADO',',..~ SNDfS Classificação: Documento Ostensivo (Lei n• 13.303/2016) ·~ Unidade Gestora : AJ1 /JULICIGLIC3').
clause_of('c076_2023_main_00095','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',95,'CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRATADO',',..~ SNDfS Classificação: Documento Ostensivo (Lei n• 13.303/2016) ·~ Unidade Gestora : AJ1 /JULICIGLIC3').
contract_source_location('doc_ocs_076_2023',95,pages([11])).
contract_provenance('c076_2023_main_00095','doc_ocs_076_2023',paragraphs([95])).
contract_provenance_page('c076_2023_main_00095','doc_ocs_076_2023',pages([11])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00096','CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRATADO','instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento - DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
clause_of('c076_2023_main_00096','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',96,'CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRATADO','instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento - DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_076_2023',96,pages([11])).
contract_provenance('c076_2023_main_00096','doc_ocs_076_2023',paragraphs([96])).
contract_provenance_page('c076_2023_main_00096','doc_ocs_076_2023',pages([11])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00097','CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRATADO','XII. garantir que o objeto do Contrato não infringe quaisquer direiitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo o CONTRATADO ser instado a intervir no processo;').
clause_of('c076_2023_main_00097','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',97,'CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRATADO','XII. garantir que o objeto do Contrato não infringe quaisquer direiitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo o CONTRATADO ser instado a intervir no processo;').
contract_source_location('doc_ocs_076_2023',97,pages([11])).
contract_provenance('c076_2023_main_00097','doc_ocs_076_2023',paragraphs([97])).
contract_provenance_page('c076_2023_main_00097','doc_ocs_076_2023',pages([11])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00098','CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRATADO','XIII. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES;').
clause_of('c076_2023_main_00098','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',98,'CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRATADO','XIII. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES;').
contract_source_location('doc_ocs_076_2023',98,pages([11])).
contract_provenance('c076_2023_main_00098','doc_ocs_076_2023',paragraphs([98])).
contract_provenance_page('c076_2023_main_00098','doc_ocs_076_2023',pages([11])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00099','CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRATADO','XIV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
clause_of('c076_2023_main_00099','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',99,'CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRATADO','XIV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
contract_source_location('doc_ocs_076_2023',99,pages([11])).
contract_provenance('c076_2023_main_00099','doc_ocs_076_2023',paragraphs([99])).
contract_provenance_page('c076_2023_main_00099','doc_ocs_076_2023',pages([11])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00100','CLÁUSULA DÉCIMA SEGUNDA- CONDUTA ÉTICA DO CONTRATADO E DO BNDES','O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
clause_of('c076_2023_main_00100','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',100,'CLÁUSULA DÉCIMA SEGUNDA- CONDUTA ÉTICA DO CONTRATADO E DO BNDES','O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
contract_source_location('doc_ocs_076_2023',100,pages([11])).
contract_provenance('c076_2023_main_00100','doc_ocs_076_2023',paragraphs([100])).
contract_provenance_page('c076_2023_main_00100','doc_ocs_076_2023',pages([11])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00101','CLÁUSULA DÉCIMA SEGUNDA- CONDUTA ÉTICA DO CONTRATADO E DO BNDES','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a: 1. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legall, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo; li. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
clause_of('c076_2023_main_00101','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',101,'CLÁUSULA DÉCIMA SEGUNDA- CONDUTA ÉTICA DO CONTRATADO E DO BNDES','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a: 1. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legall, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo; li. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
contract_source_location('doc_ocs_076_2023',101,pages([11])).
contract_provenance('c076_2023_main_00101','doc_ocs_076_2023',paragraphs([101])).
contract_provenance_page('c076_2023_main_00101','doc_ocs_076_2023',pages([11])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00102','CLÁUSULA DÉCIMA SEGUNDA- CONDUTA ÉTICA DO CONTRATADO E DO BNDES','Ili. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
clause_of('c076_2023_main_00102','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',102,'CLÁUSULA DÉCIMA SEGUNDA- CONDUTA ÉTICA DO CONTRATADO E DO BNDES','Ili. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
contract_source_location('doc_ocs_076_2023',102,pages([11])).
contract_provenance('c076_2023_main_00102','doc_ocs_076_2023',paragraphs([102])).
contract_provenance_page('c076_2023_main_00102','doc_ocs_076_2023',pages([11])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00103','CLÁUSULA DÉCIMA SEGUNDA- CONDUTA ÉTICA DO CONTRATADO E DO BNDES','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa Anticorrupção do Sistema BNDES, assegurando-se de que seus representantes, administradores e todos os profissionais envolvidos na execuçãto do objeto pautem seu comportamento e sua atuação pelos princípios neles constantes; e').
clause_of('c076_2023_main_00103','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',103,'CLÁUSULA DÉCIMA SEGUNDA- CONDUTA ÉTICA DO CONTRATADO E DO BNDES','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa Anticorrupção do Sistema BNDES, assegurando-se de que seus representantes, administradores e todos os profissionais envolvidos na execuçãto do objeto pautem seu comportamento e sua atuação pelos princípios neles constantes; e').
contract_source_location('doc_ocs_076_2023',103,pages([11])).
contract_provenance('c076_2023_main_00103','doc_ocs_076_2023',paragraphs([103])).
contract_provenance_page('c076_2023_main_00103','doc_ocs_076_2023',pages([11])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00104','CLÁUSULA DÉCIMA SEGUNDA- CONDUTA ÉTICA DO CONTRATADO E DO BNDES','Contratante : BNDES').
clause_of('c076_2023_main_00104','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',104,'CLÁUSULA DÉCIMA SEGUNDA- CONDUTA ÉTICA DO CONTRATADO E DO BNDES','Contratante : BNDES').
contract_source_location('doc_ocs_076_2023',104,pages([11])).
contract_provenance('c076_2023_main_00104','doc_ocs_076_2023',paragraphs([104])).
contract_provenance_page('c076_2023_main_00104','doc_ocs_076_2023',pages([11])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00105','CLÁUSULA DÉCIMA SEGUNDA- CONDUTA ÉTICA DO CONTRATADO E DO BNDES',',..~ SNDfS Classificação: Documento Ostensivo (Lei n• 13.303/20 16) ·~ Unidade Gestora : AJ 1/JULICIGLIC3').
clause_of('c076_2023_main_00105','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',105,'CLÁUSULA DÉCIMA SEGUNDA- CONDUTA ÉTICA DO CONTRATADO E DO BNDES',',..~ SNDfS Classificação: Documento Ostensivo (Lei n• 13.303/20 16) ·~ Unidade Gestora : AJ 1/JULICIGLIC3').
contract_source_location('doc_ocs_076_2023',105,pages([12])).
contract_provenance('c076_2023_main_00105','doc_ocs_076_2023',paragraphs([105])).
contract_provenance_page('c076_2023_main_00105','doc_ocs_076_2023',pages([12])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00106','CLÁUSULA DÉCIMA SEGUNDA- CONDUTA ÉTICA DO CONTRATADO E DO BNDES','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição.').
clause_of('c076_2023_main_00106','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',106,'CLÁUSULA DÉCIMA SEGUNDA- CONDUTA ÉTICA DO CONTRATADO E DO BNDES','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição.').
contract_source_location('doc_ocs_076_2023',106,pages([12])).
contract_provenance('c076_2023_main_00106','doc_ocs_076_2023',paragraphs([106])).
contract_provenance_page('c076_2023_main_00106','doc_ocs_076_2023',pages([12])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00107','CLÁUSULA DÉCIMA SEGUNDA- CONDUTA ÉTICA DO CONTRATADO E DO BNDES','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
clause_of('c076_2023_main_00107','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',107,'CLÁUSULA DÉCIMA SEGUNDA- CONDUTA ÉTICA DO CONTRATADO E DO BNDES','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
contract_source_location('doc_ocs_076_2023',107,pages([12])).
contract_provenance('c076_2023_main_00107','doc_ocs_076_2023',paragraphs([107])).
contract_provenance_page('c076_2023_main_00107','doc_ocs_076_2023',pages([12])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00108','CLÁUSULA DÉCIMA SEGUNDA- CONDUTA ÉTICA DO CONTRATADO E DO BNDES','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos li e Ili do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
clause_of('c076_2023_main_00108','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',108,'CLÁUSULA DÉCIMA SEGUNDA- CONDUTA ÉTICA DO CONTRATADO E DO BNDES','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos li e Ili do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
contract_source_location('doc_ocs_076_2023',108,pages([12])).
contract_provenance('c076_2023_main_00108','doc_ocs_076_2023',paragraphs([108])).
contract_provenance_page('c076_2023_main_00108','doc_ocs_076_2023',pages([12])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00109','CLÁUSULA DÉCIMA SEGUNDA- CONDUTA ÉTICA DO CONTRATADO E DO BNDES','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa Anticorrupção do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
clause_of('c076_2023_main_00109','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',109,'CLÁUSULA DÉCIMA SEGUNDA- CONDUTA ÉTICA DO CONTRATADO E DO BNDES','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa Anticorrupção do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
contract_source_location('doc_ocs_076_2023',109,pages([12])).
contract_provenance('c076_2023_main_00109','doc_ocs_076_2023',paragraphs([109])).
contract_provenance_page('c076_2023_main_00109','doc_ocs_076_2023',pages([12])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00110','CLÁUSULA DÉCIMA SEGUNDA- CONDUTA ÉTICA DO CONTRATADO E DO BNDES','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.qov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro - RJ) ; e telefone (0800 702 6307).').
clause_of('c076_2023_main_00110','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',110,'CLÁUSULA DÉCIMA SEGUNDA- CONDUTA ÉTICA DO CONTRATADO E DO BNDES','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.qov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro - RJ) ; e telefone (0800 702 6307).').
contract_source_location('doc_ocs_076_2023',110,pages([12])).
contract_provenance('c076_2023_main_00110','doc_ocs_076_2023',paragraphs([110])).
contract_provenance_page('c076_2023_main_00110','doc_ocs_076_2023',pages([12])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00111','CLÁUSULA DÉCIMA TERCEIRA - SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços: 1. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
clause_of('c076_2023_main_00111','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',111,'CLÁUSULA DÉCIMA TERCEIRA - SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços: 1. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
contract_source_location('doc_ocs_076_2023',111,pages([12])).
contract_provenance('c076_2023_main_00111','doc_ocs_076_2023',paragraphs([111])).
contract_provenance_page('c076_2023_main_00111','doc_ocs_076_2023',pages([12])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00112','CLÁUSULA DÉCIMA TERCEIRA - SIGILO DAS INFORMAÇÕES','li. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito; Ili. sempre que tiver acesso às informações mencionadas no inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê-las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e Contratante : BNDES').
clause_of('c076_2023_main_00112','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',112,'CLÁUSULA DÉCIMA TERCEIRA - SIGILO DAS INFORMAÇÕES','li. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito; Ili. sempre que tiver acesso às informações mencionadas no inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê-las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e Contratante : BNDES').
contract_source_location('doc_ocs_076_2023',112,pages([12])).
contract_provenance('c076_2023_main_00112','doc_ocs_076_2023',paragraphs([112])).
contract_provenance_page('c076_2023_main_00112','doc_ocs_076_2023',pages([12])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00113','CLÁUSULA DÉCIMA TERCEIRA - SIGILO DAS INFORMAÇÕES',',..~ SNDfS Classificação: Documento Ostensivo (Lei n• 13.303/2016) ·~ Unidade Gesto ra: AJ1 /JU LICIGLIC3').
clause_of('c076_2023_main_00113','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',113,'CLÁUSULA DÉCIMA TERCEIRA - SIGILO DAS INFORMAÇÕES',',..~ SNDfS Classificação: Documento Ostensivo (Lei n• 13.303/2016) ·~ Unidade Gesto ra: AJ1 /JU LICIGLIC3').
contract_source_location('doc_ocs_076_2023',113,pages([13])).
contract_provenance('c076_2023_main_00113','doc_ocs_076_2023',paragraphs([113])).
contract_provenance_page('c076_2023_main_00113','doc_ocs_076_2023',pages([13])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00114','CLÁUSULA DÉCIMA TERCEIRA - SIGILO DAS INFORMAÇÕES','e) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo , bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
clause_of('c076_2023_main_00114','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',114,'CLÁUSULA DÉCIMA TERCEIRA - SIGILO DAS INFORMAÇÕES','e) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo , bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
contract_source_location('doc_ocs_076_2023',114,pages([13])).
contract_provenance('c076_2023_main_00114','doc_ocs_076_2023',paragraphs([114])).
contract_provenance_page('c076_2023_main_00114','doc_ocs_076_2023',pages([13])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00115','CLÁUSULA DÉCIMA TERCEIRA - SIGILO DAS INFORMAÇÕES','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato ;').
clause_of('c076_2023_main_00115','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',115,'CLÁUSULA DÉCIMA TERCEIRA - SIGILO DAS INFORMAÇÕES','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato ;').
contract_source_location('doc_ocs_076_2023',115,pages([13])).
contract_provenance('c076_2023_main_00115','doc_ocs_076_2023',paragraphs([115])).
contract_provenance_page('c076_2023_main_00115','doc_ocs_076_2023',pages([13])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00116','CLÁUSULA DÉCIMA TERCEIRA - SIGILO DAS INFORMAÇÕES','V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
clause_of('c076_2023_main_00116','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',116,'CLÁUSULA DÉCIMA TERCEIRA - SIGILO DAS INFORMAÇÕES','V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
contract_source_location('doc_ocs_076_2023',116,pages([13])).
contract_provenance('c076_2023_main_00116','doc_ocs_076_2023',paragraphs([116])).
contract_provenance_page('c076_2023_main_00116','doc_ocs_076_2023',pages([13])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00117','CLÁUSULA DÉCIMA TERCEIRA - SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c076_2023_main_00117','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',117,'CLÁUSULA DÉCIMA TERCEIRA - SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
contract_source_location('doc_ocs_076_2023',117,pages([13])).
contract_provenance('c076_2023_main_00117','doc_ocs_076_2023',paragraphs([117])).
contract_provenance_page('c076_2023_main_00117','doc_ocs_076_2023',pages([13])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00118','CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto , adotar medidas corretas de segurança sob o aspecto técnico , jurídico e administrativo, e observar que:').
clause_of('c076_2023_main_00118','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',118,'CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto , adotar medidas corretas de segurança sob o aspecto técnico , jurídico e administrativo, e observar que:').
contract_source_location('doc_ocs_076_2023',118,pages([13])).
contract_provenance('c076_2023_main_00118','doc_ocs_076_2023',paragraphs([118])).
contract_provenance_page('c076_2023_main_00118','doc_ocs_076_2023',pages([13])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00119','CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','!.Eventual tratamento de dados em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei nº 13.709/2018 - Lei Geral de Proteção de Dados - LGPD , dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
clause_of('c076_2023_main_00119','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',119,'CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','!.Eventual tratamento de dados em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei nº 13.709/2018 - Lei Geral de Proteção de Dados - LGPD , dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
contract_source_location('doc_ocs_076_2023',119,pages([13])).
contract_provenance('c076_2023_main_00119','doc_ocs_076_2023',paragraphs([119])).
contract_provenance_page('c076_2023_main_00119','doc_ocs_076_2023',pages([13])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00120','CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','li.O tratamento será limitado às atividades necessanas ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares , salvo nos casos em que a legislação dispense tal medida;').
clause_of('c076_2023_main_00120','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',120,'CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','li.O tratamento será limitado às atividades necessanas ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares , salvo nos casos em que a legislação dispense tal medida;').
contract_source_location('doc_ocs_076_2023',120,pages([13])).
contract_provenance('c076_2023_main_00120','doc_ocs_076_2023',paragraphs([120])).
contract_provenance_page('c076_2023_main_00120','doc_ocs_076_2023',pages([13])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00121','CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Ili.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais ;').
clause_of('c076_2023_main_00121','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',121,'CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Ili.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais ;').
contract_source_location('doc_ocs_076_2023',121,pages([13])).
contract_provenance('c076_2023_main_00121','doc_ocs_076_2023',paragraphs([121])).
contract_provenance_page('c076_2023_main_00121','doc_ocs_076_2023',pages([13])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00122','CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IV.O CONTRATADO se responsabilizará como "Controlador de dados" no caso do tratamento de dados para o cumprimento de suas obrigações legais ou regulatórias, devendo obedecer aos parâmetros previstos na legislação ;').
clause_of('c076_2023_main_00122','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',122,'CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IV.O CONTRATADO se responsabilizará como "Controlador de dados" no caso do tratamento de dados para o cumprimento de suas obrigações legais ou regulatórias, devendo obedecer aos parâmetros previstos na legislação ;').
contract_source_location('doc_ocs_076_2023',122,pages([13])).
contract_provenance('c076_2023_main_00122','doc_ocs_076_2023',paragraphs([122])).
contract_provenance_page('c076_2023_main_00122','doc_ocs_076_2023',pages([13])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00123','CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Contratante : BNDES').
clause_of('c076_2023_main_00123','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',123,'CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Contratante : BNDES').
contract_source_location('doc_ocs_076_2023',123,pages([13])).
contract_provenance('c076_2023_main_00123','doc_ocs_076_2023',paragraphs([123])).
contract_provenance_page('c076_2023_main_00123','doc_ocs_076_2023',pages([13])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00124','CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS',',..~ SNDfS Classificação: Documento Ostensivo (Lei n• 13.303/20 16) ·~ Unidade Gestora : AJ 1/JULICIGLIC3').
clause_of('c076_2023_main_00124','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',124,'CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS',',..~ SNDfS Classificação: Documento Ostensivo (Lei n• 13.303/20 16) ·~ Unidade Gestora : AJ 1/JULICIGLIC3').
contract_source_location('doc_ocs_076_2023',124,pages([14])).
contract_provenance('c076_2023_main_00124','doc_ocs_076_2023',paragraphs([124])).
contract_provenance_page('c076_2023_main_00124','doc_ocs_076_2023',pages([14])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00125','CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual , sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto ;').
clause_of('c076_2023_main_00125','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',125,'CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual , sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto ;').
contract_source_location('doc_ocs_076_2023',125,pages([14])).
contract_provenance('c076_2023_main_00125','doc_ocs_076_2023',paragraphs([125])).
contract_provenance_page('c076_2023_main_00125','doc_ocs_076_2023',pages([14])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00126','CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos;').
clause_of('c076_2023_main_00126','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',126,'CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos;').
contract_source_location('doc_ocs_076_2023',126,pages([14])).
contract_provenance('c076_2023_main_00126','doc_ocs_076_2023',paragraphs([126])).
contract_provenance_page('c076_2023_main_00126','doc_ocs_076_2023',pages([14])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00127','CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação.').
clause_of('c076_2023_main_00127','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',127,'CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação.').
contract_source_location('doc_ocs_076_2023',127,pages([14])).
contract_provenance('c076_2023_main_00127','doc_ocs_076_2023',paragraphs([127])).
contract_provenance_page('c076_2023_main_00127','doc_ocs_076_2023',pages([14])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00128','CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dlos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados.').
clause_of('c076_2023_main_00128','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',128,'CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dlos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados.').
contract_source_location('doc_ocs_076_2023',128,pages([14])).
contract_provenance('c076_2023_main_00128','doc_ocs_076_2023',paragraphs([128])).
contract_provenance_page('c076_2023_main_00128','doc_ocs_076_2023',pages([14])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00129','CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais;').
clause_of('c076_2023_main_00129','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',129,'CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais;').
contract_source_location('doc_ocs_076_2023',129,pages([14])).
contract_provenance('c076_2023_main_00129','doc_ocs_076_2023',paragraphs([129])).
contract_provenance_page('c076_2023_main_00129','doc_ocs_076_2023',pages([14])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00130','CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais.').
clause_of('c076_2023_main_00130','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',130,'CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais.').
contract_source_location('doc_ocs_076_2023',130,pages([14])).
contract_provenance('c076_2023_main_00130','doc_ocs_076_2023',paragraphs([130])).
contract_provenance_page('c076_2023_main_00130','doc_ocs_076_2023',pages([14])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00131','CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas.').
clause_of('c076_2023_main_00131','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',131,'CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas.').
contract_source_location('doc_ocs_076_2023',131,pages([14])).
contract_provenance('c076_2023_main_00131','doc_ocs_076_2023',paragraphs([131])).
contract_provenance_page('c076_2023_main_00131','doc_ocs_076_2023',pages([14])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00132','CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII , da Lei Gerail de Proteção de Dados Pessoais.').
clause_of('c076_2023_main_00132','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',132,'CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII , da Lei Gerail de Proteção de Dados Pessoais.').
contract_source_location('doc_ocs_076_2023',132,pages([14])).
contract_provenance('c076_2023_main_00132','doc_ocs_076_2023',paragraphs([132])).
contract_provenance_page('c076_2023_main_00132','doc_ocs_076_2023',pages([14])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00133','CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIII.Qualquer incidente que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo').
clause_of('c076_2023_main_00133','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',133,'CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIII.Qualquer incidente que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo').
contract_source_location('doc_ocs_076_2023',133,pages([14])).
contract_provenance('c076_2023_main_00133','doc_ocs_076_2023',paragraphs([133])).
contract_provenance_page('c076_2023_main_00133','doc_ocs_076_2023',pages([14])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00134','CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Contratante : BNDES').
clause_of('c076_2023_main_00134','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',134,'CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Contratante : BNDES').
contract_source_location('doc_ocs_076_2023',134,pages([14])).
contract_provenance('c076_2023_main_00134','doc_ocs_076_2023',paragraphs([134])).
contract_provenance_page('c076_2023_main_00134','doc_ocs_076_2023',pages([14])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00135','CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS',',..~ SNDfS Classificação: Documento Ostensivo (Lei n• 13.303/2016) ·~ Unidade Gesto ra: AJ1 /JU LICIGLIC3').
clause_of('c076_2023_main_00135','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',135,'CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS',',..~ SNDfS Classificação: Documento Ostensivo (Lei n• 13.303/2016) ·~ Unidade Gesto ra: AJ1 /JU LICIGLIC3').
contract_source_location('doc_ocs_076_2023',135,pages([15])).
contract_provenance('c076_2023_main_00135','doc_ocs_076_2023',paragraphs([135])).
contract_provenance_page('c076_2023_main_00135','doc_ocs_076_2023',pages([15])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00136','CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada.').
clause_of('c076_2023_main_00136','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',136,'CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada.').
contract_source_location('doc_ocs_076_2023',136,pages([15])).
contract_provenance('c076_2023_main_00136','doc_ocs_076_2023',paragraphs([136])).
contract_provenance_page('c076_2023_main_00136','doc_ocs_076_2023',pages([15])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00137','CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
clause_of('c076_2023_main_00137','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',137,'CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_076_2023',137,pages([15])).
contract_provenance('c076_2023_main_00137','doc_ocs_076_2023',paragraphs([137])).
contract_provenance_page('c076_2023_main_00137','doc_ocs_076_2023',pages([15])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00138','CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem , tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado "Controlador de Dados", e o CONTRATADO "Operador" ou "Processador de Dados", salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do IBNDES, será equiparado a "Controlador de Dados", inclusive para fins de sua responsabilização por eventuais danos causados .').
clause_of('c076_2023_main_00138','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',138,'CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem , tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado "Controlador de Dados", e o CONTRATADO "Operador" ou "Processador de Dados", salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do IBNDES, será equiparado a "Controlador de Dados", inclusive para fins de sua responsabilização por eventuais danos causados .').
contract_source_location('doc_ocs_076_2023',138,pages([15])).
contract_provenance('c076_2023_main_00138','doc_ocs_076_2023',paragraphs([138])).
contract_provenance_page('c076_2023_main_00138','doc_ocs_076_2023',pages([15])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00139','CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Segundo Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste contrato.').
clause_of('c076_2023_main_00139','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',139,'CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Segundo Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste contrato.').
contract_source_location('doc_ocs_076_2023',139,pages([15])).
contract_provenance('c076_2023_main_00139','doc_ocs_076_2023',paragraphs([139])).
contract_provenance_page('c076_2023_main_00139','doc_ocs_076_2023',pages([15])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00140','CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Terceiro A transferência internacional de dados deve se dar em caráter excepcional e na estrita observância da legislação, especialmente, dos artigos 33 a 36 da Lei nº 13.709/2018 e nos normativos do Banco Central do Brasil relativos ao processamento e armazenamento de dados das instituições financeiras, e dependerá de autorização prévia do BNDES ao CONTRATADO.').
clause_of('c076_2023_main_00140','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',140,'CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Terceiro A transferência internacional de dados deve se dar em caráter excepcional e na estrita observância da legislação, especialmente, dos artigos 33 a 36 da Lei nº 13.709/2018 e nos normativos do Banco Central do Brasil relativos ao processamento e armazenamento de dados das instituições financeiras, e dependerá de autorização prévia do BNDES ao CONTRATADO.').
contract_source_location('doc_ocs_076_2023',140,pages([15])).
contract_provenance('c076_2023_main_00140','doc_ocs_076_2023',paragraphs([140])).
contract_provenance_page('c076_2023_main_00140','doc_ocs_076_2023',pages([15])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00141','CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES , na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dadlos pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
clause_of('c076_2023_main_00141','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',141,'CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES , na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dadlos pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_076_2023',141,pages([15])).
contract_provenance('c076_2023_main_00141','doc_ocs_076_2023',paragraphs([141])).
contract_provenance_page('c076_2023_main_00141','doc_ocs_076_2023',pages([15])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00142','CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo , para fins de publicidade das').
clause_of('c076_2023_main_00142','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',142,'CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo , para fins de publicidade das').
contract_source_location('doc_ocs_076_2023',142,pages([15])).
contract_provenance('c076_2023_main_00142','doc_ocs_076_2023',paragraphs([142])).
contract_provenance_page('c076_2023_main_00142','doc_ocs_076_2023',pages([15])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00143','CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Contratante : BNDES').
clause_of('c076_2023_main_00143','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',143,'CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Contratante : BNDES').
contract_source_location('doc_ocs_076_2023',143,pages([15])).
contract_provenance('c076_2023_main_00143','doc_ocs_076_2023',paragraphs([143])).
contract_provenance_page('c076_2023_main_00143','doc_ocs_076_2023',pages([15])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00144','CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS',',..~ SNDfS Classificação: Documento Ostensivo (Lei n• 13.303/2016) ·~ Unidade Gesto ra: AJ1 /JU LICIGLIC3').
clause_of('c076_2023_main_00144','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',144,'CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS',',..~ SNDfS Classificação: Documento Ostensivo (Lei n• 13.303/2016) ·~ Unidade Gesto ra: AJ1 /JU LICIGLIC3').
contract_source_location('doc_ocs_076_2023',144,pages([16])).
contract_provenance('c076_2023_main_00144','doc_ocs_076_2023',paragraphs([144])).
contract_provenance_page('c076_2023_main_00144','doc_ocs_076_2023',pages([16])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00145','CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
clause_of('c076_2023_main_00145','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',145,'CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
contract_source_location('doc_ocs_076_2023',145,pages([16])).
contract_provenance('c076_2023_main_00145','doc_ocs_076_2023',paragraphs([145])).
contract_provenance_page('c076_2023_main_00145','doc_ocs_076_2023',pages([16])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00146','CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessano, conforme previsto na Lei no 13.709/2018 (Lei Geral de Proteção de Dados - LGPD) , bem como informar os titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
clause_of('c076_2023_main_00146','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',146,'CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessano, conforme previsto na Lei no 13.709/2018 (Lei Geral de Proteção de Dados - LGPD) , bem como informar os titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
contract_source_location('doc_ocs_076_2023',146,pages([16])).
contract_provenance('c076_2023_main_00146','doc_ocs_076_2023',paragraphs([146])).
contract_provenance_page('c076_2023_main_00146','doc_ocs_076_2023',pages([16])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00147','CLÁUSULA DÉCIMA QUINTA - OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES: 1. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato; li. designar, como Gestor do Contrato, Carlos Roberto Marques Junior, que atualmente exerce a função de coordenador da ATI/DEGAT/GPLAT, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigaçôes assumidas; Ili. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, Frederico Henrique Bohm Argolo que atualmente exerce a função de gerente da ATI/DEGAT/GPLAT.').
clause_of('c076_2023_main_00147','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',147,'CLÁUSULA DÉCIMA QUINTA - OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES: 1. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato; li. designar, como Gestor do Contrato, Carlos Roberto Marques Junior, que atualmente exerce a função de coordenador da ATI/DEGAT/GPLAT, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigaçôes assumidas; Ili. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, Frederico Henrique Bohm Argolo que atualmente exerce a função de gerente da ATI/DEGAT/GPLAT.').
contract_source_location('doc_ocs_076_2023',147,pages([16])).
contract_provenance('c076_2023_main_00147','doc_ocs_076_2023',paragraphs([147])).
contract_provenance_page('c076_2023_main_00147','doc_ocs_076_2023',pages([16])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00148','CLÁUSULA DÉCIMA QUINTA - OBRIGAÇÕES DO BNDES','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
clause_of('c076_2023_main_00148','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',148,'CLÁUSULA DÉCIMA QUINTA - OBRIGAÇÕES DO BNDES','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
contract_source_location('doc_ocs_076_2023',148,pages([16])).
contract_provenance('c076_2023_main_00148','doc_ocs_076_2023',paragraphs([148])).
contract_provenance_page('c076_2023_main_00148','doc_ocs_076_2023',pages([16])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00149','CLÁUSULA DÉCIMA QUINTA - OBRIGAÇÕES DO BNDES','V. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa Anticorrupção do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
clause_of('c076_2023_main_00149','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',149,'CLÁUSULA DÉCIMA QUINTA - OBRIGAÇÕES DO BNDES','V. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa Anticorrupção do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
contract_source_location('doc_ocs_076_2023',149,pages([16])).
contract_provenance('c076_2023_main_00149','doc_ocs_076_2023',paragraphs([149])).
contract_provenance_page('c076_2023_main_00149','doc_ocs_076_2023',pages([16])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00150','CLÁUSULA DÉCIMA QUINTA - OBRIGAÇÕES DO BNDES','VI. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato ; e').
clause_of('c076_2023_main_00150','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',150,'CLÁUSULA DÉCIMA QUINTA - OBRIGAÇÕES DO BNDES','VI. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato ; e').
contract_source_location('doc_ocs_076_2023',150,pages([16])).
contract_provenance('c076_2023_main_00150','doc_ocs_076_2023',paragraphs([150])).
contract_provenance_page('c076_2023_main_00150','doc_ocs_076_2023',pages([16])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00151','CLÁUSULA DÉCIMA QUINTA - OBRIGAÇÕES DO BNDES','VII. comunicar ao CONTRATADO , por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e e) a aplicação de eventual penalidade, nos termos deste Contrato.').
clause_of('c076_2023_main_00151','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',151,'CLÁUSULA DÉCIMA QUINTA - OBRIGAÇÕES DO BNDES','VII. comunicar ao CONTRATADO , por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e e) a aplicação de eventual penalidade, nos termos deste Contrato.').
contract_source_location('doc_ocs_076_2023',151,pages([16])).
contract_provenance('c076_2023_main_00151','doc_ocs_076_2023',paragraphs([151])).
contract_provenance_page('c076_2023_main_00151','doc_ocs_076_2023',pages([16])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00152','CLÁUSULA DÉCIMA SEXTA -                                   EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente , em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes,').
clause_of('c076_2023_main_00152','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',152,'CLÁUSULA DÉCIMA SEXTA -                                   EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente , em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes,').
contract_source_location('doc_ocs_076_2023',152,pages([16])).
contract_provenance('c076_2023_main_00152','doc_ocs_076_2023',paragraphs([152])).
contract_provenance_page('c076_2023_main_00152','doc_ocs_076_2023',pages([16])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00153','CLÁUSULA DÉCIMA SEXTA -                                   EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Contratante : BNDES').
clause_of('c076_2023_main_00153','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',153,'CLÁUSULA DÉCIMA SEXTA -                                   EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Contratante : BNDES').
contract_source_location('doc_ocs_076_2023',153,pages([16])).
contract_provenance('c076_2023_main_00153','doc_ocs_076_2023',paragraphs([153])).
contract_provenance_page('c076_2023_main_00153','doc_ocs_076_2023',pages([16])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00154','CLÁUSULA DÉCIMA SEXTA -                                   EQUIDADE DE GÊNERO E VALORIZAÇÃO DA',',..~ SNDfS Classificação: Documento Ostensivo (Lei n• 13.303/20 16) ·~ Unidade Gestora : AJ 1/JULICIGLIC3').
clause_of('c076_2023_main_00154','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',154,'CLÁUSULA DÉCIMA SEXTA -                                   EQUIDADE DE GÊNERO E VALORIZAÇÃO DA',',..~ SNDfS Classificação: Documento Ostensivo (Lei n• 13.303/20 16) ·~ Unidade Gestora : AJ 1/JULICIGLIC3').
contract_source_location('doc_ocs_076_2023',154,pages([17])).
contract_provenance('c076_2023_main_00154','doc_ocs_076_2023',paragraphs([154])).
contract_provenance_page('c076_2023_main_00154','doc_ocs_076_2023',pages([17])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00155','CLÁUSULA DÉCIMA SEXTA -                                   EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, trabalho infantil ou trabalho escravo, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
clause_of('c076_2023_main_00155','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',155,'CLÁUSULA DÉCIMA SEXTA -                                   EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, trabalho infantil ou trabalho escravo, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
contract_source_location('doc_ocs_076_2023',155,pages([17])).
contract_provenance('c076_2023_main_00155','doc_ocs_076_2023',paragraphs([155])).
contract_provenance_page('c076_2023_main_00155','doc_ocs_076_2023',pages([17])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00156','CLÁUSULA DÉCIMA SEXTA -                                   EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
clause_of('c076_2023_main_00156','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',156,'CLÁUSULA DÉCIMA SEXTA -                                   EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
contract_source_location('doc_ocs_076_2023',156,pages([17])).
contract_provenance('c076_2023_main_00156','doc_ocs_076_2023',paragraphs([156])).
contract_provenance_page('c076_2023_main_00156','doc_ocs_076_2023',pages([17])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00157','CLÁUSULA DÉCIMA SEXTA -                                   EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES - Sistema de Gerenciamento do Cadastro de Entidades (N02) , acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
clause_of('c076_2023_main_00157','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',157,'CLÁUSULA DÉCIMA SEXTA -                                   EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES - Sistema de Gerenciamento do Cadastro de Entidades (N02) , acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
contract_source_location('doc_ocs_076_2023',157,pages([17])).
contract_provenance('c076_2023_main_00157','doc_ocs_076_2023',paragraphs([157])).
contract_provenance_page('c076_2023_main_00157','doc_ocs_076_2023',pages([17])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00158','CLÁUSULA DÉCIMA SÉTIMA             CESSÃO DE CONTRATO OU DE CRÉDITO,','SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
clause_of('c076_2023_main_00158','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',158,'CLÁUSULA DÉCIMA SÉTIMA             CESSÃO DE CONTRATO OU DE CRÉDITO,','SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
contract_source_location('doc_ocs_076_2023',158,pages([17])).
contract_provenance('c076_2023_main_00158','doc_ocs_076_2023',paragraphs([158])).
contract_provenance_page('c076_2023_main_00158','doc_ocs_076_2023',pages([17])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00159','CLÁUSULA DÉCIMA SÉTIMA             CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos: 1. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e li. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
clause_of('c076_2023_main_00159','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',159,'CLÁUSULA DÉCIMA SÉTIMA             CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos: 1. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e li. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
contract_source_location('doc_ocs_076_2023',159,pages([17])).
contract_provenance('c076_2023_main_00159','doc_ocs_076_2023',paragraphs([159])).
contract_provenance_page('c076_2023_main_00159','doc_ocs_076_2023',pages([17])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00160','CLÁUSULA DÉCIMA SÉTIMA             CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
clause_of('c076_2023_main_00160','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',160,'CLÁUSULA DÉCIMA SÉTIMA             CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
contract_source_location('doc_ocs_076_2023',160,pages([17])).
contract_provenance('c076_2023_main_00160','doc_ocs_076_2023',paragraphs([160])).
contract_provenance_page('c076_2023_main_00160','doc_ocs_076_2023',pages([17])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00161','CLÁUSULA DÉCIMA SÉTIMA             CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
clause_of('c076_2023_main_00161','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',161,'CLÁUSULA DÉCIMA SÉTIMA             CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
contract_source_location('doc_ocs_076_2023',161,pages([17])).
contract_provenance('c076_2023_main_00161','doc_ocs_076_2023',paragraphs([161])).
contract_provenance_page('c076_2023_main_00161','doc_ocs_076_2023',pages([17])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00162','CLÁUSULA DÉCIMA SÉTIMA             CESSÃO DE CONTRATO OU DE CRÉDITO,','Contratante : BNDES').
clause_of('c076_2023_main_00162','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',162,'CLÁUSULA DÉCIMA SÉTIMA             CESSÃO DE CONTRATO OU DE CRÉDITO,','Contratante : BNDES').
contract_source_location('doc_ocs_076_2023',162,pages([17])).
contract_provenance('c076_2023_main_00162','doc_ocs_076_2023',paragraphs([162])).
contract_provenance_page('c076_2023_main_00162','doc_ocs_076_2023',pages([17])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00163','CLÁUSULA DÉCIMA SÉTIMA             CESSÃO DE CONTRATO OU DE CRÉDITO,',',..~ SNDfS Classificação: Documento Ostensivo (Lei n• 13.303/2016) ·~ Unidade Gestora : AJ1 /JULICIGLIC3').
clause_of('c076_2023_main_00163','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',163,'CLÁUSULA DÉCIMA SÉTIMA             CESSÃO DE CONTRATO OU DE CRÉDITO,',',..~ SNDfS Classificação: Documento Ostensivo (Lei n• 13.303/2016) ·~ Unidade Gestora : AJ1 /JULICIGLIC3').
contract_source_location('doc_ocs_076_2023',163,pages([18])).
contract_provenance('c076_2023_main_00163','doc_ocs_076_2023',paragraphs([163])).
contract_provenance_page('c076_2023_main_00163','doc_ocs_076_2023',pages([18])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00164','CLÁUSULA DÉCIMA OITAVA - PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades: 1. advertência; li. multa, de acordo com o Anexo 1(Termo de Referência); e Ili. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
clause_of('c076_2023_main_00164','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',164,'CLÁUSULA DÉCIMA OITAVA - PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades: 1. advertência; li. multa, de acordo com o Anexo 1(Termo de Referência); e Ili. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
contract_source_location('doc_ocs_076_2023',164,pages([18])).
contract_provenance('c076_2023_main_00164','doc_ocs_076_2023',paragraphs([164])).
contract_provenance_page('c076_2023_main_00164','doc_ocs_076_2023',pages([18])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00165','CLÁUSULA DÉCIMA OITAVA - PENALIDADES','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c076_2023_main_00165','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',165,'CLÁUSULA DÉCIMA OITAVA - PENALIDADES','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_076_2023',165,pages([18])).
contract_provenance('c076_2023_main_00165','doc_ocs_076_2023',paragraphs([165])).
contract_provenance_page('c076_2023_main_00165','doc_ocs_076_2023',pages([18])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00166','CLÁUSULA DÉCIMA OITAVA - PENALIDADES','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c076_2023_main_00166','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',166,'CLÁUSULA DÉCIMA OITAVA - PENALIDADES','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_076_2023',166,pages([18])).
contract_provenance('c076_2023_main_00166','doc_ocs_076_2023',paragraphs([166])).
contract_provenance_page('c076_2023_main_00166','doc_ocs_076_2023',pages([18])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00167','CLÁUSULA DÉCIMA OITAVA - PENALIDADES','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
clause_of('c076_2023_main_00167','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',167,'CLÁUSULA DÉCIMA OITAVA - PENALIDADES','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
contract_source_location('doc_ocs_076_2023',167,pages([18])).
contract_provenance('c076_2023_main_00167','doc_ocs_076_2023',paragraphs([167])).
contract_provenance_page('c076_2023_main_00167','doc_ocs_076_2023',pages([18])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00168','CLÁUSULA DÉCIMA OITAVA - PENALIDADES','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
clause_of('c076_2023_main_00168','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',168,'CLÁUSULA DÉCIMA OITAVA - PENALIDADES','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
contract_source_location('doc_ocs_076_2023',168,pages([18])).
contract_provenance('c076_2023_main_00168','doc_ocs_076_2023',paragraphs([168])).
contract_provenance_page('c076_2023_main_00168','doc_ocs_076_2023',pages([18])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00169','CLÁUSULA DÉCIMA OITAVA - PENALIDADES','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
clause_of('c076_2023_main_00169','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',169,'CLÁUSULA DÉCIMA OITAVA - PENALIDADES','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
contract_source_location('doc_ocs_076_2023',169,pages([18])).
contract_provenance('c076_2023_main_00169','doc_ocs_076_2023',paragraphs([169])).
contract_provenance_page('c076_2023_main_00169','doc_ocs_076_2023',pages([18])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00170','CLÁUSULA DÉCIMA OITAVA - PENALIDADES','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou es1trangeira, observar-se-ão os termos da Lei nº 12.846/2013.').
clause_of('c076_2023_main_00170','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',170,'CLÁUSULA DÉCIMA OITAVA - PENALIDADES','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou es1trangeira, observar-se-ão os termos da Lei nº 12.846/2013.').
contract_source_location('doc_ocs_076_2023',170,pages([18])).
contract_provenance('c076_2023_main_00170','doc_ocs_076_2023',paragraphs([170])).
contract_provenance_page('c076_2023_main_00170','doc_ocs_076_2023',pages([18])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00171','CLÁUSULA DÉCIMA OITAVA - PENALIDADES','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo 1(Termo de Referência).').
clause_of('c076_2023_main_00171','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',171,'CLÁUSULA DÉCIMA OITAVA - PENALIDADES','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo 1(Termo de Referência).').
contract_source_location('doc_ocs_076_2023',171,pages([18])).
contract_provenance('c076_2023_main_00171','doc_ocs_076_2023',paragraphs([171])).
contract_provenance_page('c076_2023_main_00171','doc_ocs_076_2023',pages([18])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00172','CLÁUSULA DÉCIMA OITAVA - PENALIDADES','Contratante : BNDES').
clause_of('c076_2023_main_00172','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',172,'CLÁUSULA DÉCIMA OITAVA - PENALIDADES','Contratante : BNDES').
contract_source_location('doc_ocs_076_2023',172,pages([18])).
contract_provenance('c076_2023_main_00172','doc_ocs_076_2023',paragraphs([172])).
contract_provenance_page('c076_2023_main_00172','doc_ocs_076_2023',pages([18])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00173','CLÁUSULA DÉCIMA OITAVA - PENALIDADES',',..~ SNDfS Classificação: Documento Ostensivo (Lei n• 13.303/2016) ·~ Unidade Gestora : AJ1 /JULICIGLIC3').
clause_of('c076_2023_main_00173','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',173,'CLÁUSULA DÉCIMA OITAVA - PENALIDADES',',..~ SNDfS Classificação: Documento Ostensivo (Lei n• 13.303/2016) ·~ Unidade Gestora : AJ1 /JULICIGLIC3').
contract_source_location('doc_ocs_076_2023',173,pages([19])).
contract_provenance('c076_2023_main_00173','doc_ocs_076_2023',paragraphs([173])).
contract_provenance_page('c076_2023_main_00173','doc_ocs_076_2023',pages([19])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00174','CLÁUSULA DÉCIMA OITAVA - PENALIDADES','Parágrafo Oitavo A sanção prevista no inciso Ili desta Cláusula também poderá ser aplicada às sociedades ou profissionais que: 1. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos; li. tenham praticado atos ilícitos visando frustrar os objetivos da licitação; Ili. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
clause_of('c076_2023_main_00174','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',174,'CLÁUSULA DÉCIMA OITAVA - PENALIDADES','Parágrafo Oitavo A sanção prevista no inciso Ili desta Cláusula também poderá ser aplicada às sociedades ou profissionais que: 1. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos; li. tenham praticado atos ilícitos visando frustrar os objetivos da licitação; Ili. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
contract_source_location('doc_ocs_076_2023',174,pages([19])).
contract_provenance('c076_2023_main_00174','doc_ocs_076_2023',paragraphs([174])).
contract_provenance_page('c076_2023_main_00174','doc_ocs_076_2023',pages([19])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00175','CLÁUSULA DÉCIMA NONA - ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que: 1. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e li. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
clause_of('c076_2023_main_00175','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',175,'CLÁUSULA DÉCIMA NONA - ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que: 1. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e li. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
contract_source_location('doc_ocs_076_2023',175,pages([19])).
contract_provenance('c076_2023_main_00175','doc_ocs_076_2023',paragraphs([175])).
contract_provenance_page('c076_2023_main_00175','doc_ocs_076_2023',pages([19])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00176','CLÁUSULA DÉCIMA NONA - ALTERAÇÕES CONTRATUAIS','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
clause_of('c076_2023_main_00176','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',176,'CLÁUSULA DÉCIMA NONA - ALTERAÇÕES CONTRATUAIS','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
contract_source_location('doc_ocs_076_2023',176,pages([19])).
contract_provenance('c076_2023_main_00176','doc_ocs_076_2023',paragraphs([176])).
contract_provenance_page('c076_2023_main_00176','doc_ocs_076_2023',pages([19])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00177','CLÁUSULA DÉCIMA NONA - ALTERAÇÕES CONTRATUAIS','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteraçáo contratual indicada no').
clause_of('c076_2023_main_00177','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',177,'CLÁUSULA DÉCIMA NONA - ALTERAÇÕES CONTRATUAIS','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteraçáo contratual indicada no').
contract_source_location('doc_ocs_076_2023',177,pages([19])).
contract_provenance('c076_2023_main_00177','doc_ocs_076_2023',paragraphs([177])).
contract_provenance_page('c076_2023_main_00177','doc_ocs_076_2023',pages([19])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00178','CLÁUSULA DÉCIMA NONA - ALTERAÇÕES CONTRATUAIS','Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
clause_of('c076_2023_main_00178','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',178,'CLÁUSULA DÉCIMA NONA - ALTERAÇÕES CONTRATUAIS','Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
contract_source_location('doc_ocs_076_2023',178,pages([19])).
contract_provenance('c076_2023_main_00178','doc_ocs_076_2023',paragraphs([178])).
contract_provenance_page('c076_2023_main_00178','doc_ocs_076_2023',pages([19])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00179','CLÁUSULA DÉCIMA NONA - ALTERAÇÕES CONTRATUAIS','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
clause_of('c076_2023_main_00179','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',179,'CLÁUSULA DÉCIMA NONA - ALTERAÇÕES CONTRATUAIS','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
contract_source_location('doc_ocs_076_2023',179,pages([19])).
contract_provenance('c076_2023_main_00179','doc_ocs_076_2023',paragraphs([179])).
contract_provenance_page('c076_2023_main_00179','doc_ocs_076_2023',pages([19])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00180','CLÁUSULA VIGÉSIMA - EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda: 1. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de').
clause_of('c076_2023_main_00180','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',180,'CLÁUSULA VIGÉSIMA - EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda: 1. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de').
contract_source_location('doc_ocs_076_2023',180,pages([19])).
contract_provenance('c076_2023_main_00180','doc_ocs_076_2023',paragraphs([180])).
contract_provenance_page('c076_2023_main_00180','doc_ocs_076_2023',pages([19])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00181','CLÁUSULA VIGÉSIMA - EXTINÇÃO DO CONTRATO','Contratante : BNDES').
clause_of('c076_2023_main_00181','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',181,'CLÁUSULA VIGÉSIMA - EXTINÇÃO DO CONTRATO','Contratante : BNDES').
contract_source_location('doc_ocs_076_2023',181,pages([19])).
contract_provenance('c076_2023_main_00181','doc_ocs_076_2023',paragraphs([181])).
contract_provenance_page('c076_2023_main_00181','doc_ocs_076_2023',pages([19])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00182','CLÁUSULA VIGÉSIMA - EXTINÇÃO DO CONTRATO',',..~ SNDfS Classificação: Documento Ostensivo (Lei n• 13.303/2016) ·~ Unidade Gestora : AJ1 /JULICIGLIC3').
clause_of('c076_2023_main_00182','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',182,'CLÁUSULA VIGÉSIMA - EXTINÇÃO DO CONTRATO',',..~ SNDfS Classificação: Documento Ostensivo (Lei n• 13.303/2016) ·~ Unidade Gestora : AJ1 /JULICIGLIC3').
contract_source_location('doc_ocs_076_2023',182,pages([20])).
contract_provenance('c076_2023_main_00182','doc_ocs_076_2023',paragraphs([182])).
contract_provenance_page('c076_2023_main_00182','doc_ocs_076_2023',pages([20])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00183','CLÁUSULA VIGÉSIMA - EXTINÇÃO DO CONTRATO','prazo menor a ser negociado pelas partes à época da rescisão; li. em razão do inadimplemento total ou parcial de qualquer de siuas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos; Ili. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
clause_of('c076_2023_main_00183','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',183,'CLÁUSULA VIGÉSIMA - EXTINÇÃO DO CONTRATO','prazo menor a ser negociado pelas partes à época da rescisão; li. em razão do inadimplemento total ou parcial de qualquer de siuas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos; Ili. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
contract_source_location('doc_ocs_076_2023',183,pages([20])).
contract_provenance('c076_2023_main_00183','doc_ocs_076_2023',paragraphs([183])).
contract_provenance_page('c076_2023_main_00183','doc_ocs_076_2023',pages([20])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00184','CLÁUSULA VIGÉSIMA - EXTINÇÃO DO CONTRATO','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
clause_of('c076_2023_main_00184','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',184,'CLÁUSULA VIGÉSIMA - EXTINÇÃO DO CONTRATO','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
contract_source_location('doc_ocs_076_2023',184,pages([20])).
contract_provenance('c076_2023_main_00184','doc_ocs_076_2023',paragraphs([184])).
contract_provenance_page('c076_2023_main_00184','doc_ocs_076_2023',pages([20])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00185','CLÁUSULA VIGÉSIMA - EXTINÇÃO DO CONTRATO','V. quando for decretada a falência do CONTRATADO;').
clause_of('c076_2023_main_00185','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',185,'CLÁUSULA VIGÉSIMA - EXTINÇÃO DO CONTRATO','V. quando for decretada a falência do CONTRATADO;').
contract_source_location('doc_ocs_076_2023',185,pages([20])).
contract_provenance('c076_2023_main_00185','doc_ocs_076_2023',paragraphs([185])).
contract_provenance_page('c076_2023_main_00185','doc_ocs_076_2023',pages([20])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00186','CLÁUSULA VIGÉSIMA - EXTINÇÃO DO CONTRATO','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
clause_of('c076_2023_main_00186','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',186,'CLÁUSULA VIGÉSIMA - EXTINÇÃO DO CONTRATO','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
contract_source_location('doc_ocs_076_2023',186,pages([20])).
contract_provenance('c076_2023_main_00186','doc_ocs_076_2023',paragraphs([186])).
contract_provenance_page('c076_2023_main_00186','doc_ocs_076_2023',pages([20])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00187','CLÁUSULA VIGÉSIMA - EXTINÇÃO DO CONTRATO','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
clause_of('c076_2023_main_00187','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',187,'CLÁUSULA VIGÉSIMA - EXTINÇÃO DO CONTRATO','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
contract_source_location('doc_ocs_076_2023',187,pages([20])).
contract_provenance('c076_2023_main_00187','doc_ocs_076_2023',paragraphs([187])).
contract_provenance_page('c076_2023_main_00187','doc_ocs_076_2023',pages([20])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00188','CLÁUSULA VIGÉSIMA - EXTINÇÃO DO CONTRATO','VIII. caso o CONTRATADO seja declarada inidônea pela Uniião, por Estado ou pelo Distrito Federal;').
clause_of('c076_2023_main_00188','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',188,'CLÁUSULA VIGÉSIMA - EXTINÇÃO DO CONTRATO','VIII. caso o CONTRATADO seja declarada inidônea pela Uniião, por Estado ou pelo Distrito Federal;').
contract_source_location('doc_ocs_076_2023',188,pages([20])).
contract_provenance('c076_2023_main_00188','doc_ocs_076_2023',paragraphs([188])).
contract_provenance_page('c076_2023_main_00188','doc_ocs_076_2023',pages([20])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00189','CLÁUSULA VIGÉSIMA - EXTINÇÃO DO CONTRATO','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
clause_of('c076_2023_main_00189','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',189,'CLÁUSULA VIGÉSIMA - EXTINÇÃO DO CONTRATO','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
contract_source_location('doc_ocs_076_2023',189,pages([20])).
contract_provenance('c076_2023_main_00189','doc_ocs_076_2023',paragraphs([189])).
contract_provenance_page('c076_2023_main_00189','doc_ocs_076_2023',pages([20])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00190','CLÁUSULA VIGÉSIMA - EXTINÇÃO DO CONTRATO','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
clause_of('c076_2023_main_00190','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',190,'CLÁUSULA VIGÉSIMA - EXTINÇÃO DO CONTRATO','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
contract_source_location('doc_ocs_076_2023',190,pages([20])).
contract_provenance('c076_2023_main_00190','doc_ocs_076_2023',paragraphs([190])).
contract_provenance_page('c076_2023_main_00190','doc_ocs_076_2023',pages([20])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00191','CLÁUSULA VIGÉSIMA - EXTINÇÃO DO CONTRATO','XI. em razão da dissolução do CONTRATADO;').
clause_of('c076_2023_main_00191','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',191,'CLÁUSULA VIGÉSIMA - EXTINÇÃO DO CONTRATO','XI. em razão da dissolução do CONTRATADO;').
contract_source_location('doc_ocs_076_2023',191,pages([20])).
contract_provenance('c076_2023_main_00191','doc_ocs_076_2023',paragraphs([191])).
contract_provenance_page('c076_2023_main_00191','doc_ocs_076_2023',pages([20])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00192','CLÁUSULA VIGÉSIMA - EXTINÇÃO DO CONTRATO','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato; e').
clause_of('c076_2023_main_00192','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',192,'CLÁUSULA VIGÉSIMA - EXTINÇÃO DO CONTRATO','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato; e').
contract_source_location('doc_ocs_076_2023',192,pages([20])).
contract_provenance('c076_2023_main_00192','doc_ocs_076_2023',paragraphs([192])).
contract_provenance_page('c076_2023_main_00192','doc_ocs_076_2023',pages([20])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00193','CLÁUSULA VIGÉSIMA - EXTINÇÃO DO CONTRATO','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
clause_of('c076_2023_main_00193','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',193,'CLÁUSULA VIGÉSIMA - EXTINÇÃO DO CONTRATO','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
contract_source_location('doc_ocs_076_2023',193,pages([20])).
contract_provenance('c076_2023_main_00193','doc_ocs_076_2023',paragraphs([193])).
contract_provenance_page('c076_2023_main_00193','doc_ocs_076_2023',pages([20])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00194','CLÁUSULA VIGÉSIMA - EXTINÇÃO DO CONTRATO','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
clause_of('c076_2023_main_00194','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',194,'CLÁUSULA VIGÉSIMA - EXTINÇÃO DO CONTRATO','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
contract_source_location('doc_ocs_076_2023',194,pages([20])).
contract_provenance('c076_2023_main_00194','doc_ocs_076_2023',paragraphs([194])).
contract_provenance_page('c076_2023_main_00194','doc_ocs_076_2023',pages([20])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00195','CLÁUSULA VIGÉSIMA PRIMEIRA- DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
clause_of('c076_2023_main_00195','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',195,'CLÁUSULA VIGÉSIMA PRIMEIRA- DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
contract_source_location('doc_ocs_076_2023',195,pages([20])).
contract_provenance('c076_2023_main_00195','doc_ocs_076_2023',paragraphs([195])).
contract_provenance_page('c076_2023_main_00195','doc_ocs_076_2023',pages([20])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00196','CLÁUSULA VIGÉSIMA PRIMEIRA- DISPOSIÇÕES FINAIS','Parágrafo Primeiro Integram o presente Contrato:').
clause_of('c076_2023_main_00196','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',196,'CLÁUSULA VIGÉSIMA PRIMEIRA- DISPOSIÇÕES FINAIS','Parágrafo Primeiro Integram o presente Contrato:').
contract_source_location('doc_ocs_076_2023',196,pages([20])).
contract_provenance('c076_2023_main_00196','doc_ocs_076_2023',paragraphs([196])).
contract_provenance_page('c076_2023_main_00196','doc_ocs_076_2023',pages([20])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00197','CLÁUSULA VIGÉSIMA PRIMEIRA- DISPOSIÇÕES FINAIS','Contratante : BNDES').
clause_of('c076_2023_main_00197','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',197,'CLÁUSULA VIGÉSIMA PRIMEIRA- DISPOSIÇÕES FINAIS','Contratante : BNDES').
contract_source_location('doc_ocs_076_2023',197,pages([20])).
contract_provenance('c076_2023_main_00197','doc_ocs_076_2023',paragraphs([197])).
contract_provenance_page('c076_2023_main_00197','doc_ocs_076_2023',pages([20])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00198','CLÁUSULA VIGÉSIMA PRIMEIRA- DISPOSIÇÕES FINAIS',',..~ SNDfS Classificação: Documento Ostensivo (Lei n• 13.303/20 16) ·~ Unidade Gestora : AJ 1/JULICIGLIC3').
clause_of('c076_2023_main_00198','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',198,'CLÁUSULA VIGÉSIMA PRIMEIRA- DISPOSIÇÕES FINAIS',',..~ SNDfS Classificação: Documento Ostensivo (Lei n• 13.303/20 16) ·~ Unidade Gestora : AJ 1/JULICIGLIC3').
contract_source_location('doc_ocs_076_2023',198,pages([21])).
contract_provenance('c076_2023_main_00198','doc_ocs_076_2023',paragraphs([198])).
contract_provenance_page('c076_2023_main_00198','doc_ocs_076_2023',pages([21])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00199','CLÁUSULA VIGÉSIMA PRIMEIRA- DISPOSIÇÕES FINAIS','Anexo 1 - Termo de Referência Anexo 11 - Proposta Anexo 111 - Matriz de Risco Anexo IV -Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais').
clause_of('c076_2023_main_00199','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',199,'CLÁUSULA VIGÉSIMA PRIMEIRA- DISPOSIÇÕES FINAIS','Anexo 1 - Termo de Referência Anexo 11 - Proposta Anexo 111 - Matriz de Risco Anexo IV -Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais').
contract_source_location('doc_ocs_076_2023',199,pages([21])).
contract_provenance('c076_2023_main_00199','doc_ocs_076_2023',paragraphs([199])).
contract_provenance_page('c076_2023_main_00199','doc_ocs_076_2023',pages([21])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00200','CLÁUSULA VIGÉSIMA PRIMEIRA- DISPOSIÇÕES FINAIS','Parágrafo Segundo A omissão ou tolerância quanto à ex1gencia do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou nevação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
clause_of('c076_2023_main_00200','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',200,'CLÁUSULA VIGÉSIMA PRIMEIRA- DISPOSIÇÕES FINAIS','Parágrafo Segundo A omissão ou tolerância quanto à ex1gencia do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou nevação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
contract_source_location('doc_ocs_076_2023',200,pages([21])).
contract_provenance('c076_2023_main_00200','doc_ocs_076_2023',paragraphs([200])).
contract_provenance_page('c076_2023_main_00200','doc_ocs_076_2023',pages([21])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00201','CLÁUSULA VIGÉSIMA SEGUNDA - FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
clause_of('c076_2023_main_00201','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',201,'CLÁUSULA VIGÉSIMA SEGUNDA - FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
contract_source_location('doc_ocs_076_2023',201,pages([21])).
contract_provenance('c076_2023_main_00201','doc_ocs_076_2023',paragraphs([201])).
contract_provenance_page('c076_2023_main_00201','doc_ocs_076_2023',pages([21])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00202','CLÁUSULA VIGÉSIMA SEGUNDA - FORO','As partes consideram , para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento.').
clause_of('c076_2023_main_00202','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',202,'CLÁUSULA VIGÉSIMA SEGUNDA - FORO','As partes consideram , para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento.').
contract_source_location('doc_ocs_076_2023',202,pages([21])).
contract_provenance('c076_2023_main_00202','doc_ocs_076_2023',paragraphs([202])).
contract_provenance_page('c076_2023_main_00202','doc_ocs_076_2023',pages([21])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00203','CLÁUSULA VIGÉSIMA SEGUNDA - FORO','As folhas deste contrato foram conferidas por Necesio Antonio l<rapp Tavares, advogado do BNDES, por autorização do representante legal que o assina.').
clause_of('c076_2023_main_00203','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',203,'CLÁUSULA VIGÉSIMA SEGUNDA - FORO','As folhas deste contrato foram conferidas por Necesio Antonio l<rapp Tavares, advogado do BNDES, por autorização do representante legal que o assina.').
contract_source_location('doc_ocs_076_2023',203,pages([21])).
contract_provenance('c076_2023_main_00203','doc_ocs_076_2023',paragraphs([203])).
contract_provenance_page('c076_2023_main_00203','doc_ocs_076_2023',pages([21])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00204','CLÁUSULA VIGÉSIMA SEGUNDA - FORO','BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES').
clause_of('c076_2023_main_00204','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',204,'CLÁUSULA VIGÉSIMA SEGUNDA - FORO','BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES').
contract_source_location('doc_ocs_076_2023',204,pages([21])).
contract_provenance('c076_2023_main_00204','doc_ocs_076_2023',paragraphs([204])).
contract_provenance_page('c076_2023_main_00204','doc_ocs_076_2023',pages([21])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00205','CLÁUSULA VIGÉSIMA SEGUNDA - FORO','VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
clause_of('c076_2023_main_00205','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',205,'CLÁUSULA VIGÉSIMA SEGUNDA - FORO','VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
contract_source_location('doc_ocs_076_2023',205,pages([21])).
contract_provenance('c076_2023_main_00205','doc_ocs_076_2023',paragraphs([205])).
contract_provenance_page('c076_2023_main_00205','doc_ocs_076_2023',pages([21])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00206','CLÁUSULA VIGÉSIMA SEGUNDA - FORO','Testemunhas:').
clause_of('c076_2023_main_00206','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',206,'CLÁUSULA VIGÉSIMA SEGUNDA - FORO','Testemunhas:').
contract_source_location('doc_ocs_076_2023',206,pages([21])).
contract_provenance('c076_2023_main_00206','doc_ocs_076_2023',paragraphs([206])).
contract_provenance_page('c076_2023_main_00206','doc_ocs_076_2023',pages([21])).
contract_clause('contrato_ocs_076_2023','c076_2023_main_00207','CLÁUSULA VIGÉSIMA SEGUNDA - FORO','Contratante : BNDES').
clause_of('c076_2023_main_00207','contrato_ocs_076_2023').
contract_source_unit('doc_ocs_076_2023',207,'CLÁUSULA VIGÉSIMA SEGUNDA - FORO','Contratante : BNDES').
contract_source_location('doc_ocs_076_2023',207,pages([21])).
contract_provenance('c076_2023_main_00207','doc_ocs_076_2023',paragraphs([207])).
contract_provenance_page('c076_2023_main_00207','doc_ocs_076_2023',pages([21])).
contract_clause('contrato_ocs_076_2023','c076_2023_et_00001','Preambulo','":"li BNDfS Classif icaçã o: Documento Ostensivo (Lei n'' 13.303/2016) ..... Unidade Gestora : AJ 1/JULI C/GLI C3').
clause_of('c076_2023_et_00001','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',1,'":"li BNDfS Classif icaçã o: Documento Ostensivo (Lei n'' 13.303/2016) ..... Unidade Gestora : AJ 1/JULI C/GLI C3').
et_source_item('et_ocs_076_2023',1,'pagina_22').
et_source_location('et_ocs_076_2023',1,pages([22])).
et_specification('et_ocs_076_2023',1,'ibm_integration_platform_technical_support_and_software_updates','documented_item','":"li BNDfS Classif icaçã o: Documento Ostensivo (Lei n'' 13.303/2016) ..... Unidade Gestora : AJ 1/JULI C/GLI C3').
et_provenance('c076_2023_et_00001','et_ocs_076_2023',paragraphs([1])).
et_provenance_page('c076_2023_et_00001','et_ocs_076_2023',pages([22])).
et_clause_scope('c076_2023_et_00001','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00002','Preambulo','.,.. ANEXO I - TERMO DE REFERENCIA').
clause_of('c076_2023_et_00002','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',2,'.,.. ANEXO I - TERMO DE REFERENCIA').
et_source_item('et_ocs_076_2023',2,'pagina_22').
et_source_location('et_ocs_076_2023',2,pages([22])).
et_specification('et_ocs_076_2023',2,'ibm_integration_platform_technical_support_and_software_updates','documented_item','.,.. ANEXO I - TERMO DE REFERENCIA').
et_provenance('c076_2023_et_00002','et_ocs_076_2023',paragraphs([2])).
et_provenance_page('c076_2023_et_00002','et_ocs_076_2023',pages([22])).
et_clause_scope('c076_2023_et_00002','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00003','Preambulo','á1 BNDES Unidade Gestora : AJ 1/JULI C/GLI C3').
clause_of('c076_2023_et_00003','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',3,'á1 BNDES Unidade Gestora : AJ 1/JULI C/GLI C3').
et_source_item('et_ocs_076_2023',3,'pagina_23').
et_source_location('et_ocs_076_2023',3,pages([23])).
et_specification('et_ocs_076_2023',3,'ibm_integration_platform_technical_support_and_software_updates','documented_item','á1 BNDES Unidade Gestora : AJ 1/JULI C/GLI C3').
et_provenance('c076_2023_et_00003','et_ocs_076_2023',paragraphs([3])).
et_provenance_page('c076_2023_et_00003','et_ocs_076_2023',pages([23])).
et_clause_scope('c076_2023_et_00003','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00004','Preambulo','ANEXO 1- TERMO DE REFERÊNCIA').
clause_of('c076_2023_et_00004','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',4,'ANEXO 1- TERMO DE REFERÊNCIA').
et_source_item('et_ocs_076_2023',4,'pagina_23').
et_source_location('et_ocs_076_2023',4,pages([23])).
et_specification('et_ocs_076_2023',4,'ibm_integration_platform_technical_support_and_software_updates','documented_item','ANEXO 1- TERMO DE REFERÊNCIA').
et_provenance('c076_2023_et_00004','et_ocs_076_2023',paragraphs([4])).
et_provenance_page('c076_2023_et_00004','et_ocs_076_2023',pages([23])).
et_clause_scope('c076_2023_et_00004','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00005','ET 1','1. OBJETO').
clause_of('c076_2023_et_00005','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',5,'1. OBJETO').
et_source_item('et_ocs_076_2023',5,'1').
et_source_location('et_ocs_076_2023',5,pages([23])).
et_specification('et_ocs_076_2023',5,'ibm_integration_platform_technical_support_and_software_updates','documented_item','1. OBJETO').
et_provenance('c076_2023_et_00005','et_ocs_076_2023',paragraphs([5])).
et_provenance_page('c076_2023_et_00005','et_ocs_076_2023',pages([23])).
et_clause_scope('c076_2023_et_00005','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00006','ET 1.1','1.1. A presente licitação tem por objeto a contratação do serviço de suporte técnico e atualização de software dos produtos que compõem a Plataforma de Integração Tecnológica do BNDES fabricados pela fornecedora IBM, por um período de 24 me- ses, conforme as especificações adiante descritas.').
clause_of('c076_2023_et_00006','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',6,'1.1. A presente licitação tem por objeto a contratação do serviço de suporte técnico e atualização de software dos produtos que compõem a Plataforma de Integração Tecnológica do BNDES fabricados pela fornecedora IBM, por um período de 24 me- ses, conforme as especificações adiante descritas.').
et_source_item('et_ocs_076_2023',6,'1.1').
et_source_location('et_ocs_076_2023',6,pages([23])).
et_specification('et_ocs_076_2023',6,'ibm_integration_platform_technical_support_and_software_updates','documented_item','1.1. A presente licitação tem por objeto a contratação do serviço de suporte técnico e atualização de software dos produtos que compõem a Plataforma de Integração Tecnológica do BNDES fabricados pela fornecedora IBM, por um período de 24 me- ses, conforme as especificações adiante descritas.').
et_provenance('c076_2023_et_00006','et_ocs_076_2023',paragraphs([6])).
et_provenance_page('c076_2023_et_00006','et_ocs_076_2023',pages([23])).
et_clause_scope('c076_2023_et_00006','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00007','ET 1.2','1.2. Os produtos objetos dessa licitação, assim como as respectivas quantidades, são detalhadas na tabela abaixo: Descrição Unidade Quantidade Total IBM lntegration Designer Usuário 20 IBM Business Automation Workflow Enterprise PVU 1.400 IBM Business Automation Workflow Enterprise Non- PVU 200 Production Estabeleci menta IBM WebSphere Adapter for SAP 1 (per Establi:shment) IBM Websphere Application Server Network Deploy- PVU 3.500 ment').
clause_of('c076_2023_et_00007','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',7,'1.2. Os produtos objetos dessa licitação, assim como as respectivas quantidades, são detalhadas na tabela abaixo: Descrição Unidade Quantidade Total IBM lntegration Designer Usuário 20 IBM Business Automation Workflow Enterprise PVU 1.400 IBM Business Automation Workflow Enterprise Non- PVU 200 Production Estabeleci menta IBM WebSphere Adapter for SAP 1 (per Establi:shment) IBM Websphere Application Server Network Deploy- PVU 3.500 ment').
et_source_item('et_ocs_076_2023',7,'1.2').
et_source_location('et_ocs_076_2023',7,pages([23])).
et_specification('et_ocs_076_2023',7,'ibm_integration_platform_technical_support_and_software_updates','documented_item','1.2. Os produtos objetos dessa licitação, assim como as respectivas quantidades, são detalhadas na tabela abaixo: Descrição Unidade Quantidade Total IBM lntegration Designer Usuário 20 IBM Business Automation Workflow Enterprise PVU 1.400 IBM Business Automation Workflow Enterprise Non- PVU 200 Production Estabeleci menta IBM WebSphere Adapter for SAP 1 (per Establi:shment) IBM Websphere Application Server Network Deploy- PVU 3.500 ment').
et_provenance('c076_2023_et_00007','et_ocs_076_2023',paragraphs([7])).
et_provenance_page('c076_2023_et_00007','et_ocs_076_2023',pages([23])).
et_clause_scope('c076_2023_et_00007','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00008','ET 2','2. GLOSSÁRIO').
clause_of('c076_2023_et_00008','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',8,'2. GLOSSÁRIO').
et_source_item('et_ocs_076_2023',8,'2').
et_source_location('et_ocs_076_2023',8,pages([23])).
et_specification('et_ocs_076_2023',8,'ibm_integration_platform_technical_support_and_software_updates','documented_item','2. GLOSSÁRIO').
et_provenance('c076_2023_et_00008','et_ocs_076_2023',paragraphs([8])).
et_provenance_page('c076_2023_et_00008','et_ocs_076_2023',pages([23])).
et_clause_scope('c076_2023_et_00008','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00009','ET 2.1','2.1. Plataforma de Integração - conjunto de softwares adquiridos pelo BNDES que se destinam a suportar o desenvolvimento das aplicações.').
clause_of('c076_2023_et_00009','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',9,'2.1. Plataforma de Integração - conjunto de softwares adquiridos pelo BNDES que se destinam a suportar o desenvolvimento das aplicações.').
et_source_item('et_ocs_076_2023',9,'2.1').
et_source_location('et_ocs_076_2023',9,pages([23])).
et_specification('et_ocs_076_2023',9,'ibm_integration_platform_technical_support_and_software_updates','documented_item','2.1. Plataforma de Integração - conjunto de softwares adquiridos pelo BNDES que se destinam a suportar o desenvolvimento das aplicações.').
et_provenance('c076_2023_et_00009','et_ocs_076_2023',paragraphs([9])).
et_provenance_page('c076_2023_et_00009','et_ocs_076_2023',pages([23])).
et_clause_scope('c076_2023_et_00009','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00010','ET 2.2','2.2. Incidente - Interrupção não planejada em um serviço de TI ou redução da qualidade de um serviço de TI.').
clause_of('c076_2023_et_00010','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',10,'2.2. Incidente - Interrupção não planejada em um serviço de TI ou redução da qualidade de um serviço de TI.').
et_source_item('et_ocs_076_2023',10,'2.2').
et_source_location('et_ocs_076_2023',10,pages([23])).
et_specification('et_ocs_076_2023',10,'ibm_integration_platform_technical_support_and_software_updates','documented_item','2.2. Incidente - Interrupção não planejada em um serviço de TI ou redução da qualidade de um serviço de TI.').
et_provenance('c076_2023_et_00010','et_ocs_076_2023',paragraphs([10])).
et_provenance_page('c076_2023_et_00010','et_ocs_076_2023',pages([23])).
et_clause_scope('c076_2023_et_00010','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00011','ET 2.3','2.3. Problema - A causa de um ou mais incidentes.').
clause_of('c076_2023_et_00011','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',11,'2.3. Problema - A causa de um ou mais incidentes.').
et_source_item('et_ocs_076_2023',11,'2.3').
et_source_location('et_ocs_076_2023',11,pages([23])).
et_specification('et_ocs_076_2023',11,'ibm_integration_platform_technical_support_and_software_updates','documented_item','2.3. Problema - A causa de um ou mais incidentes.').
et_provenance('c076_2023_et_00011','et_ocs_076_2023',paragraphs([11])).
et_provenance_page('c076_2023_et_00011','et_ocs_076_2023',pages([23])).
et_clause_scope('c076_2023_et_00011','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00012','ET 2.4','2.4. Solução de contorno - Solução temporária para um incidente ou problema para o qual ainda não existe uma solução definitiva.').
clause_of('c076_2023_et_00012','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',12,'2.4. Solução de contorno - Solução temporária para um incidente ou problema para o qual ainda não existe uma solução definitiva.').
et_source_item('et_ocs_076_2023',12,'2.4').
et_source_location('et_ocs_076_2023',12,pages([23])).
et_specification('et_ocs_076_2023',12,'ibm_integration_platform_technical_support_and_software_updates','documented_item','2.4. Solução de contorno - Solução temporária para um incidente ou problema para o qual ainda não existe uma solução definitiva.').
et_provenance('c076_2023_et_00012','et_ocs_076_2023',paragraphs([12])).
et_provenance_page('c076_2023_et_00012','et_ocs_076_2023',pages([23])).
et_clause_scope('c076_2023_et_00012','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00013','ET 2.5','2.5. Solução definitiva - ação tomada para reparar a causa raiz de um incidente, proble- ma ou substituir uma solução de contorno.').
clause_of('c076_2023_et_00013','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',13,'2.5. Solução definitiva - ação tomada para reparar a causa raiz de um incidente, proble- ma ou substituir uma solução de contorno.').
et_source_item('et_ocs_076_2023',13,'2.5').
et_source_location('et_ocs_076_2023',13,pages([23])).
et_specification('et_ocs_076_2023',13,'ibm_integration_platform_technical_support_and_software_updates','documented_item','2.5. Solução definitiva - ação tomada para reparar a causa raiz de um incidente, proble- ma ou substituir uma solução de contorno.').
et_provenance('c076_2023_et_00013','et_ocs_076_2023',paragraphs([13])).
et_provenance_page('c076_2023_et_00013','et_ocs_076_2023',pages([23])).
et_clause_scope('c076_2023_et_00013','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00014','ET 2.6','2.6. Chamado - ocorrência de incidente ou problema relatado formalmente pelo BNDES à CONTRATADA pela qual se espera uma solução definitiva ou solução de contorno acompanhada de uma justificativa para a impossibilidade dle solução definitiva. Tam- bém pode ser relativo a dúvidas simples.').
clause_of('c076_2023_et_00014','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',14,'2.6. Chamado - ocorrência de incidente ou problema relatado formalmente pelo BNDES à CONTRATADA pela qual se espera uma solução definitiva ou solução de contorno acompanhada de uma justificativa para a impossibilidade dle solução definitiva. Tam- bém pode ser relativo a dúvidas simples.').
et_source_item('et_ocs_076_2023',14,'2.6').
et_source_location('et_ocs_076_2023',14,pages([23])).
et_specification('et_ocs_076_2023',14,'ibm_integration_platform_technical_support_and_software_updates','documented_item','2.6. Chamado - ocorrência de incidente ou problema relatado formalmente pelo BNDES à CONTRATADA pela qual se espera uma solução definitiva ou solução de contorno acompanhada de uma justificativa para a impossibilidade dle solução definitiva. Tam- bém pode ser relativo a dúvidas simples.').
et_provenance('c076_2023_et_00014','et_ocs_076_2023',paragraphs([14])).
et_provenance_page('c076_2023_et_00014','et_ocs_076_2023',pages([23])).
et_clause_scope('c076_2023_et_00014','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00015','ET 2.7','2.7. Atendimento - qualquer comunicação que ocorra entre a CONTRATADA e o BNDES, relativa a algum chamado aberto.').
clause_of('c076_2023_et_00015','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',15,'2.7. Atendimento - qualquer comunicação que ocorra entre a CONTRATADA e o BNDES, relativa a algum chamado aberto.').
et_source_item('et_ocs_076_2023',15,'2.7').
et_source_location('et_ocs_076_2023',15,pages([23])).
et_specification('et_ocs_076_2023',15,'ibm_integration_platform_technical_support_and_software_updates','documented_item','2.7. Atendimento - qualquer comunicação que ocorra entre a CONTRATADA e o BNDES, relativa a algum chamado aberto.').
et_provenance('c076_2023_et_00015','et_ocs_076_2023',paragraphs([15])).
et_provenance_page('c076_2023_et_00015','et_ocs_076_2023',pages([23])).
et_clause_scope('c076_2023_et_00015','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00016','ET 2.7','":"li BNDfS Classificação: Documento Ostensivo (Lei n'' 13.303/2016) ..... Unidade Gestora : AJ 1/JULI C/GLI C3').
clause_of('c076_2023_et_00016','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',16,'":"li BNDfS Classificação: Documento Ostensivo (Lei n'' 13.303/2016) ..... Unidade Gestora : AJ 1/JULI C/GLI C3').
et_source_item('et_ocs_076_2023',16,'pagina_24').
et_source_location('et_ocs_076_2023',16,pages([24])).
et_specification('et_ocs_076_2023',16,'ibm_integration_platform_technical_support_and_software_updates','documented_item','":"li BNDfS Classificação: Documento Ostensivo (Lei n'' 13.303/2016) ..... Unidade Gestora : AJ 1/JULI C/GLI C3').
et_provenance('c076_2023_et_00016','et_ocs_076_2023',paragraphs([16])).
et_provenance_page('c076_2023_et_00016','et_ocs_076_2023',pages([24])).
et_clause_scope('c076_2023_et_00016','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00017','ET 3','3. CONSIDERAÇÕES SOBRE O RECEBIMENTO DOS SERVIÇOS').
clause_of('c076_2023_et_00017','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',17,'3. CONSIDERAÇÕES SOBRE O RECEBIMENTO DOS SERVIÇOS').
et_source_item('et_ocs_076_2023',17,'3').
et_source_location('et_ocs_076_2023',17,pages([24])).
et_specification('et_ocs_076_2023',17,'ibm_integration_platform_technical_support_and_software_updates','documented_item','3. CONSIDERAÇÕES SOBRE O RECEBIMENTO DOS SERVIÇOS').
et_provenance('c076_2023_et_00017','et_ocs_076_2023',paragraphs([17])).
et_provenance_page('c076_2023_et_00017','et_ocs_076_2023',pages([24])).
et_clause_scope('c076_2023_et_00017','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00018','ET 3.1','3.1. A CONTRATADA disporá do prazo máximo de 15 (quinze) dias úteis a partir da data de assinatura do contrato, para providenciar, junto a IBM , a emissão do documento de suporte das licenças associadas ao BNDES, Certificado de Prova de Titularidade (Proof of Entitlement Certificate), para ser arquivado junto ao contrato de forma a preservar o investimento e garantir que as condições contrntadas permaneçam inal- teradas durante toda vigência do contrato, mesmo que haja uma alteração unilateral no site do fabricante.').
clause_of('c076_2023_et_00018','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',18,'3.1. A CONTRATADA disporá do prazo máximo de 15 (quinze) dias úteis a partir da data de assinatura do contrato, para providenciar, junto a IBM , a emissão do documento de suporte das licenças associadas ao BNDES, Certificado de Prova de Titularidade (Proof of Entitlement Certificate), para ser arquivado junto ao contrato de forma a preservar o investimento e garantir que as condições contrntadas permaneçam inal- teradas durante toda vigência do contrato, mesmo que haja uma alteração unilateral no site do fabricante.').
et_source_item('et_ocs_076_2023',18,'3.1').
et_source_location('et_ocs_076_2023',18,pages([24])).
et_specification('et_ocs_076_2023',18,'ibm_integration_platform_technical_support_and_software_updates','documented_item','3.1. A CONTRATADA disporá do prazo máximo de 15 (quinze) dias úteis a partir da data de assinatura do contrato, para providenciar, junto a IBM , a emissão do documento de suporte das licenças associadas ao BNDES, Certificado de Prova de Titularidade (Proof of Entitlement Certificate), para ser arquivado junto ao contrato de forma a preservar o investimento e garantir que as condições contrntadas permaneçam inal- teradas durante toda vigência do contrato, mesmo que haja uma alteração unilateral no site do fabricante.').
et_provenance('c076_2023_et_00018','et_ocs_076_2023',paragraphs([18])).
et_provenance_page('c076_2023_et_00018','et_ocs_076_2023',pages([24])).
et_clause_scope('c076_2023_et_00018','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00019','ET 3.1.1','3.1 .1. O documento supracitado deverá ser enviado ao endereço de correio eletrô- nico do gestor do contrato .').
clause_of('c076_2023_et_00019','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',19,'3.1 .1. O documento supracitado deverá ser enviado ao endereço de correio eletrô- nico do gestor do contrato .').
et_source_item('et_ocs_076_2023',19,'3.1.1').
et_source_location('et_ocs_076_2023',19,pages([24])).
et_specification('et_ocs_076_2023',19,'ibm_integration_platform_technical_support_and_software_updates','documented_item','3.1 .1. O documento supracitado deverá ser enviado ao endereço de correio eletrô- nico do gestor do contrato .').
et_provenance('c076_2023_et_00019','et_ocs_076_2023',paragraphs([19])).
et_provenance_page('c076_2023_et_00019','et_ocs_076_2023',pages([24])).
et_clause_scope('c076_2023_et_00019','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00020','ET 4','4. DESCRIÇÃO DO SERVIÇO DE SUPORTE TÉCNICO E ATUA1LIZAÇÃO').
clause_of('c076_2023_et_00020','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',20,'4. DESCRIÇÃO DO SERVIÇO DE SUPORTE TÉCNICO E ATUA1LIZAÇÃO').
et_source_item('et_ocs_076_2023',20,'4').
et_source_location('et_ocs_076_2023',20,pages([24])).
et_specification('et_ocs_076_2023',20,'ibm_integration_platform_technical_support_and_software_updates','documented_item','4. DESCRIÇÃO DO SERVIÇO DE SUPORTE TÉCNICO E ATUA1LIZAÇÃO').
et_provenance('c076_2023_et_00020','et_ocs_076_2023',paragraphs([20])).
et_provenance_page('c076_2023_et_00020','et_ocs_076_2023',pages([24])).
et_clause_scope('c076_2023_et_00020','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00021','ET 4.1','4.1. Os serviços de suporte técnico e manutenção envolverão todas as atividades neces- sárias para garantir a operação contínua dos produtos descritos pelo Item 1.2. Desta forma, farão parte do escopo das atividades de suporte:').
clause_of('c076_2023_et_00021','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',21,'4.1. Os serviços de suporte técnico e manutenção envolverão todas as atividades neces- sárias para garantir a operação contínua dos produtos descritos pelo Item 1.2. Desta forma, farão parte do escopo das atividades de suporte:').
et_source_item('et_ocs_076_2023',21,'4.1').
et_source_location('et_ocs_076_2023',21,pages([24])).
et_specification('et_ocs_076_2023',21,'ibm_integration_platform_technical_support_and_software_updates','documented_item','4.1. Os serviços de suporte técnico e manutenção envolverão todas as atividades neces- sárias para garantir a operação contínua dos produtos descritos pelo Item 1.2. Desta forma, farão parte do escopo das atividades de suporte:').
et_provenance('c076_2023_et_00021','et_ocs_076_2023',paragraphs([21])).
et_provenance_page('c076_2023_et_00021','et_ocs_076_2023',pages([24])).
et_clause_scope('c076_2023_et_00021','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00022','ET 4.1.1','4.1 .1. Resolução de dúvidas e problemas, e esclarecimentos relativos à utilização e configuração das funcionalidades da solução;').
clause_of('c076_2023_et_00022','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',22,'4.1 .1. Resolução de dúvidas e problemas, e esclarecimentos relativos à utilização e configuração das funcionalidades da solução;').
et_source_item('et_ocs_076_2023',22,'4.1.1').
et_source_location('et_ocs_076_2023',22,pages([24])).
et_specification('et_ocs_076_2023',22,'ibm_integration_platform_technical_support_and_software_updates','documented_item','4.1 .1. Resolução de dúvidas e problemas, e esclarecimentos relativos à utilização e configuração das funcionalidades da solução;').
et_provenance('c076_2023_et_00022','et_ocs_076_2023',paragraphs([22])).
et_provenance_page('c076_2023_et_00022','et_ocs_076_2023',pages([24])).
et_clause_scope('c076_2023_et_00022','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00023','ET 4.1.2','4.1.2. Resolução de problemas de desempenho da solução;').
clause_of('c076_2023_et_00023','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',23,'4.1.2. Resolução de problemas de desempenho da solução;').
et_source_item('et_ocs_076_2023',23,'4.1.2').
et_source_location('et_ocs_076_2023',23,pages([24])).
et_specification('et_ocs_076_2023',23,'ibm_integration_platform_technical_support_and_software_updates','documented_item','4.1.2. Resolução de problemas de desempenho da solução;').
et_provenance('c076_2023_et_00023','et_ocs_076_2023',paragraphs([23])).
et_provenance_page('c076_2023_et_00023','et_ocs_076_2023',pages([24])).
et_clause_scope('c076_2023_et_00023','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00024','ET 4.1.3','4.1 .3. Resolução de problemas da solução que limitem ou impeçam o desenvolvi- mento e/ou execução das aplicações do BNDES que façam uso efetivo das suas funcionalidades;').
clause_of('c076_2023_et_00024','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',24,'4.1 .3. Resolução de problemas da solução que limitem ou impeçam o desenvolvi- mento e/ou execução das aplicações do BNDES que façam uso efetivo das suas funcionalidades;').
et_source_item('et_ocs_076_2023',24,'4.1.3').
et_source_location('et_ocs_076_2023',24,pages([24])).
et_specification('et_ocs_076_2023',24,'ibm_integration_platform_technical_support_and_software_updates','documented_item','4.1 .3. Resolução de problemas da solução que limitem ou impeçam o desenvolvi- mento e/ou execução das aplicações do BNDES que façam uso efetivo das suas funcionalidades;').
et_provenance('c076_2023_et_00024','et_ocs_076_2023',paragraphs([24])).
et_provenance_page('c076_2023_et_00024','et_ocs_076_2023',pages([24])).
et_clause_scope('c076_2023_et_00024','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00025','ET 4.1.4','4.1.4. Disponibilização de documentos técnicos do fabricante e de estrutura de pes- quisa em base de conhecimento para solução de problemas;').
clause_of('c076_2023_et_00025','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',25,'4.1.4. Disponibilização de documentos técnicos do fabricante e de estrutura de pes- quisa em base de conhecimento para solução de problemas;').
et_source_item('et_ocs_076_2023',25,'4.1.4').
et_source_location('et_ocs_076_2023',25,pages([24])).
et_specification('et_ocs_076_2023',25,'ibm_integration_platform_technical_support_and_software_updates','documented_item','4.1.4. Disponibilização de documentos técnicos do fabricante e de estrutura de pes- quisa em base de conhecimento para solução de problemas;').
et_provenance('c076_2023_et_00025','et_ocs_076_2023',paragraphs([25])).
et_provenance_page('c076_2023_et_00025','et_ocs_076_2023',pages([24])).
et_clause_scope('c076_2023_et_00025','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00026','ET 4.1.5','4.1 .5. Acesso às novas versões, atualizações e correções dos produtos IBM da so- lução, assim como suporte na implantação, caso solicitado.').
clause_of('c076_2023_et_00026','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',26,'4.1 .5. Acesso às novas versões, atualizações e correções dos produtos IBM da so- lução, assim como suporte na implantação, caso solicitado.').
et_source_item('et_ocs_076_2023',26,'4.1.5').
et_source_location('et_ocs_076_2023',26,pages([24])).
et_specification('et_ocs_076_2023',26,'ibm_integration_platform_technical_support_and_software_updates','documented_item','4.1 .5. Acesso às novas versões, atualizações e correções dos produtos IBM da so- lução, assim como suporte na implantação, caso solicitado.').
et_provenance('c076_2023_et_00026','et_ocs_076_2023',paragraphs([26])).
et_provenance_page('c076_2023_et_00026','et_ocs_076_2023',pages([24])).
et_clause_scope('c076_2023_et_00026','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00027','ET 4.2','4.2. Os serviços de suporte técnico e manutenção serão solicitados através da abertura de chamados via site Web ou correio eletrônico (e-mail).').
clause_of('c076_2023_et_00027','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',27,'4.2. Os serviços de suporte técnico e manutenção serão solicitados através da abertura de chamados via site Web ou correio eletrônico (e-mail).').
et_source_item('et_ocs_076_2023',27,'4.2').
et_source_location('et_ocs_076_2023',27,pages([24])).
et_specification('et_ocs_076_2023',27,'ibm_integration_platform_technical_support_and_software_updates','documented_item','4.2. Os serviços de suporte técnico e manutenção serão solicitados através da abertura de chamados via site Web ou correio eletrônico (e-mail).').
et_provenance('c076_2023_et_00027','et_ocs_076_2023',paragraphs([27])).
et_provenance_page('c076_2023_et_00027','et_ocs_076_2023',pages([24])).
et_clause_scope('c076_2023_et_00027','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00028','ET 4.3','4.3. A CONTRATADA deverá fornecer ao BNDES, em até 15 (quinze) dias úteis, a con- tar da solicitação do BNDES, um endereço de correio eletrônico (e-mail) e endereço do site Web que possibilite acionamento da sua central de suporte técnico, para fins de abertura e acompanhamento de chamados de suporte técnico.').
clause_of('c076_2023_et_00028','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',28,'4.3. A CONTRATADA deverá fornecer ao BNDES, em até 15 (quinze) dias úteis, a con- tar da solicitação do BNDES, um endereço de correio eletrônico (e-mail) e endereço do site Web que possibilite acionamento da sua central de suporte técnico, para fins de abertura e acompanhamento de chamados de suporte técnico.').
et_source_item('et_ocs_076_2023',28,'4.3').
et_source_location('et_ocs_076_2023',28,pages([24])).
et_specification('et_ocs_076_2023',28,'ibm_integration_platform_technical_support_and_software_updates','documented_item','4.3. A CONTRATADA deverá fornecer ao BNDES, em até 15 (quinze) dias úteis, a con- tar da solicitação do BNDES, um endereço de correio eletrônico (e-mail) e endereço do site Web que possibilite acionamento da sua central de suporte técnico, para fins de abertura e acompanhamento de chamados de suporte técnico.').
et_provenance('c076_2023_et_00028','et_ocs_076_2023',paragraphs([28])).
et_provenance_page('c076_2023_et_00028','et_ocs_076_2023',pages([24])).
et_clause_scope('c076_2023_et_00028','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00029','ET 4.4','4.4. O BNDES deverá ser comunicado de todas as vulnerabilidades críticas de segurança que venham a serem descobertas na solução implantada. A CONTRATADA terá até 2 (dois) dias úteis, a partir da data de anúncio da vulnerabilidade da solução, para realizar a comunicação. A comunicação se dará através de e-mail (ou ligação telefô- nica nos casos mais graves) para o Gestor do contrato e deverá conter o planeja- mento e ações para mitigar ou eliminar a vulnerabilidade . A comunicação deverá ocorrer no mesmo dia nos casos de falha de segurança grave e exploração em an- damento.').
clause_of('c076_2023_et_00029','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',29,'4.4. O BNDES deverá ser comunicado de todas as vulnerabilidades críticas de segurança que venham a serem descobertas na solução implantada. A CONTRATADA terá até 2 (dois) dias úteis, a partir da data de anúncio da vulnerabilidade da solução, para realizar a comunicação. A comunicação se dará através de e-mail (ou ligação telefô- nica nos casos mais graves) para o Gestor do contrato e deverá conter o planeja- mento e ações para mitigar ou eliminar a vulnerabilidade . A comunicação deverá ocorrer no mesmo dia nos casos de falha de segurança grave e exploração em an- damento.').
et_source_item('et_ocs_076_2023',29,'4.4').
et_source_location('et_ocs_076_2023',29,pages([24])).
et_specification('et_ocs_076_2023',29,'ibm_integration_platform_technical_support_and_software_updates','documented_item','4.4. O BNDES deverá ser comunicado de todas as vulnerabilidades críticas de segurança que venham a serem descobertas na solução implantada. A CONTRATADA terá até 2 (dois) dias úteis, a partir da data de anúncio da vulnerabilidade da solução, para realizar a comunicação. A comunicação se dará através de e-mail (ou ligação telefô- nica nos casos mais graves) para o Gestor do contrato e deverá conter o planeja- mento e ações para mitigar ou eliminar a vulnerabilidade . A comunicação deverá ocorrer no mesmo dia nos casos de falha de segurança grave e exploração em an- damento.').
et_provenance('c076_2023_et_00029','et_ocs_076_2023',paragraphs([29])).
et_provenance_page('c076_2023_et_00029','et_ocs_076_2023',pages([24])).
et_clause_scope('c076_2023_et_00029','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00030','ET 4.4','á1 BNDES Unidade Gestora : AJ1 /JULI C/GLI C3').
clause_of('c076_2023_et_00030','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',30,'á1 BNDES Unidade Gestora : AJ1 /JULI C/GLI C3').
et_source_item('et_ocs_076_2023',30,'pagina_25').
et_source_location('et_ocs_076_2023',30,pages([25])).
et_specification('et_ocs_076_2023',30,'ibm_integration_platform_technical_support_and_software_updates','documented_item','á1 BNDES Unidade Gestora : AJ1 /JULI C/GLI C3').
et_provenance('c076_2023_et_00030','et_ocs_076_2023',paragraphs([30])).
et_provenance_page('c076_2023_et_00030','et_ocs_076_2023',pages([25])).
et_clause_scope('c076_2023_et_00030','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00031','ET 4.5','4.5. O serviço de suporte deverá estar disponível para abertura e acompanhamento de chamados em tempo integral (24 horas por dia, sete dias por semana, todos os dias do ano, inclusive sábados, domingos e feriados), para todas as modalidades.').
clause_of('c076_2023_et_00031','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',31,'4.5. O serviço de suporte deverá estar disponível para abertura e acompanhamento de chamados em tempo integral (24 horas por dia, sete dias por semana, todos os dias do ano, inclusive sábados, domingos e feriados), para todas as modalidades.').
et_source_item('et_ocs_076_2023',31,'4.5').
et_source_location('et_ocs_076_2023',31,pages([25])).
et_specification('et_ocs_076_2023',31,'ibm_integration_platform_technical_support_and_software_updates','documented_item','4.5. O serviço de suporte deverá estar disponível para abertura e acompanhamento de chamados em tempo integral (24 horas por dia, sete dias por semana, todos os dias do ano, inclusive sábados, domingos e feriados), para todas as modalidades.').
et_provenance('c076_2023_et_00031','et_ocs_076_2023',paragraphs([31])).
et_provenance_page('c076_2023_et_00031','et_ocs_076_2023',pages([25])).
et_clause_scope('c076_2023_et_00031','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00032','ET 4.5.1','4.5.1 . Serão aceitas interrupções programadas (para manutenção) previamente co- municadas ao BNDES com uma antecedência mínima de 24 horas corridas.').
clause_of('c076_2023_et_00032','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',32,'4.5.1 . Serão aceitas interrupções programadas (para manutenção) previamente co- municadas ao BNDES com uma antecedência mínima de 24 horas corridas.').
et_source_item('et_ocs_076_2023',32,'4.5.1').
et_source_location('et_ocs_076_2023',32,pages([25])).
et_specification('et_ocs_076_2023',32,'ibm_integration_platform_technical_support_and_software_updates','documented_item','4.5.1 . Serão aceitas interrupções programadas (para manutenção) previamente co- municadas ao BNDES com uma antecedência mínima de 24 horas corridas.').
et_provenance('c076_2023_et_00032','et_ocs_076_2023',paragraphs([32])).
et_provenance_page('c076_2023_et_00032','et_ocs_076_2023',pages([25])).
et_clause_scope('c076_2023_et_00032','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00033','ET 4.6','4.6. O serviço de suporte deverá ser prestado no idioma portui~uês do Brasil, preferenci- almente, ou no idioma inglês.').
clause_of('c076_2023_et_00033','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',33,'4.6. O serviço de suporte deverá ser prestado no idioma portui~uês do Brasil, preferenci- almente, ou no idioma inglês.').
et_source_item('et_ocs_076_2023',33,'4.6').
et_source_location('et_ocs_076_2023',33,pages([25])).
et_specification('et_ocs_076_2023',33,'ibm_integration_platform_technical_support_and_software_updates','documented_item','4.6. O serviço de suporte deverá ser prestado no idioma portui~uês do Brasil, preferenci- almente, ou no idioma inglês.').
et_provenance('c076_2023_et_00033','et_ocs_076_2023',paragraphs([33])).
et_provenance_page('c076_2023_et_00033','et_ocs_076_2023',pages([25])).
et_clause_scope('c076_2023_et_00033','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00034','ET 4.7','4.7. O BNDES poderá realizar a abertura de tantos chamados técnicos quanto julgar ne- cessários durante a vigência do contrato.').
clause_of('c076_2023_et_00034','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',34,'4.7. O BNDES poderá realizar a abertura de tantos chamados técnicos quanto julgar ne- cessários durante a vigência do contrato.').
et_source_item('et_ocs_076_2023',34,'4.7').
et_source_location('et_ocs_076_2023',34,pages([25])).
et_specification('et_ocs_076_2023',34,'ibm_integration_platform_technical_support_and_software_updates','documented_item','4.7. O BNDES poderá realizar a abertura de tantos chamados técnicos quanto julgar ne- cessários durante a vigência do contrato.').
et_provenance('c076_2023_et_00034','et_ocs_076_2023',paragraphs([34])).
et_provenance_page('c076_2023_et_00034','et_ocs_076_2023',pages([25])).
et_clause_scope('c076_2023_et_00034','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00035','ET 4.8','4.8. Os chamados de suporte técnico abertos serão classificados em níveis de severida- de pelos profissionais do BNDES, no ato da abertura, de acordo com os critérios de- finidos na tabela do Item 4.9.').
clause_of('c076_2023_et_00035','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',35,'4.8. Os chamados de suporte técnico abertos serão classificados em níveis de severida- de pelos profissionais do BNDES, no ato da abertura, de acordo com os critérios de- finidos na tabela do Item 4.9.').
et_source_item('et_ocs_076_2023',35,'4.8').
et_source_location('et_ocs_076_2023',35,pages([25])).
et_specification('et_ocs_076_2023',35,'ibm_integration_platform_technical_support_and_software_updates','documented_item','4.8. Os chamados de suporte técnico abertos serão classificados em níveis de severida- de pelos profissionais do BNDES, no ato da abertura, de acordo com os critérios de- finidos na tabela do Item 4.9.').
et_provenance('c076_2023_et_00035','et_ocs_076_2023',paragraphs([35])).
et_provenance_page('c076_2023_et_00035','et_ocs_076_2023',pages([25])).
et_clause_scope('c076_2023_et_00035','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00036','ET 4.9','4.9. A tabela abaixo indica os níveis de severidade, o objetivo do suporte e o prazo para iniciar o atendimento. Prazo para iniciar Severidade Descrição da Severidade li atendimento O funcionamento , no ambiente de produção, de qualquer um dos produtos listados no Item 1.2 está impossibilitado ou severamente prejudicado , de tal forma que pelo menos um sistema de Severidade 1 2 horas corridas negócio do BNDES está indisponível, por exemplo, a lntranet do BNDES não abre a página principal. O funcionamento, no ambiente de produção, de qualquer um dos produtos listados no Item 1.2 está severamente degradado ou limitado, de tal forma que pelo menos uma funcionalidade Severidade 2 4 horas úteis importante de pelo menos um sistema de negócio do BNDES está indisponível , por exemplo, parte do conteúdo da lntranet do BNDES não é exibido. O funcionamento , em qualquer ambiente, de qualquer um dos produtos listados no Item 1.2 está prejudicado ou apresenta degradação significativa de desempenho qu,e ocasiona impacto à administração da Plataforma, ao desenvolvimento de sistemas ou à execução de sistemas; Severidade 3 8 horas úteis Ou O funcionamento , em qualquer ambiente, de qualquer um dos listados no Item 1.2 encontra-se funcionando com a implementação de uma solução de contorno. O BNDES requer informações, melhorias ou esclarecimentos relativos à documentação sem Severidade 4 16 horas úteis impacto imediato à PLATAFORMA DE INTEGRAÇÃO.').
clause_of('c076_2023_et_00036','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',36,'4.9. A tabela abaixo indica os níveis de severidade, o objetivo do suporte e o prazo para iniciar o atendimento. Prazo para iniciar Severidade Descrição da Severidade li atendimento O funcionamento , no ambiente de produção, de qualquer um dos produtos listados no Item 1.2 está impossibilitado ou severamente prejudicado , de tal forma que pelo menos um sistema de Severidade 1 2 horas corridas negócio do BNDES está indisponível, por exemplo, a lntranet do BNDES não abre a página principal. O funcionamento, no ambiente de produção, de qualquer um dos produtos listados no Item 1.2 está severamente degradado ou limitado, de tal forma que pelo menos uma funcionalidade Severidade 2 4 horas úteis importante de pelo menos um sistema de negócio do BNDES está indisponível , por exemplo, parte do conteúdo da lntranet do BNDES não é exibido. O funcionamento , em qualquer ambiente, de qualquer um dos produtos listados no Item 1.2 está prejudicado ou apresenta degradação significativa de desempenho qu,e ocasiona impacto à administração da Plataforma, ao desenvolvimento de sistemas ou à execução de sistemas; Severidade 3 8 horas úteis Ou O funcionamento , em qualquer ambiente, de qualquer um dos listados no Item 1.2 encontra-se funcionando com a implementação de uma solução de contorno. O BNDES requer informações, melhorias ou esclarecimentos relativos à documentação sem Severidade 4 16 horas úteis impacto imediato à PLATAFORMA DE INTEGRAÇÃO.').
et_source_item('et_ocs_076_2023',36,'4.9').
et_source_location('et_ocs_076_2023',36,pages([25])).
et_specification('et_ocs_076_2023',36,'ibm_integration_platform_technical_support_and_software_updates','documented_item','4.9. A tabela abaixo indica os níveis de severidade, o objetivo do suporte e o prazo para iniciar o atendimento. Prazo para iniciar Severidade Descrição da Severidade li atendimento O funcionamento , no ambiente de produção, de qualquer um dos produtos listados no Item 1.2 está impossibilitado ou severamente prejudicado , de tal forma que pelo menos um sistema de Severidade 1 2 horas corridas negócio do BNDES está indisponível, por exemplo, a lntranet do BNDES não abre a página principal. O funcionamento, no ambiente de produção, de qualquer um dos produtos listados no Item 1.2 está severamente degradado ou limitado, de tal forma que pelo menos uma funcionalidade Severidade 2 4 horas úteis importante de pelo menos um sistema de negócio do BNDES está indisponível , por exemplo, parte do conteúdo da lntranet do BNDES não é exibido. O funcionamento , em qualquer ambiente, de qualquer um dos produtos listados no Item 1.2 está prejudicado ou apresenta degradação significativa de desempenho qu,e ocasiona impacto à administração da Plataforma, ao desenvolvimento de sistemas ou à execução de sistemas; Severidade 3 8 horas úteis Ou O funcionamento , em qualquer ambiente, de qualquer um dos listados no Item 1.2 encontra-se funcionando com a implementação de uma solução de contorno. O BNDES requer informações, melhorias ou esclarecimentos relativos à documentação sem Severidade 4 16 horas úteis impacto imediato à PLATAFORMA DE INTEGRAÇÃO.').
et_provenance('c076_2023_et_00036','et_ocs_076_2023',paragraphs([36])).
et_provenance_page('c076_2023_et_00036','et_ocs_076_2023',pages([25])).
et_clause_scope('c076_2023_et_00036','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00037','ET 4.1','4.1O. Compreende-se como horário útil aquele entre as 9:00 e 18:00 de segunda a sexta- feira, exceto feriados.').
clause_of('c076_2023_et_00037','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',37,'4.1O. Compreende-se como horário útil aquele entre as 9:00 e 18:00 de segunda a sexta- feira, exceto feriados.').
et_source_item('et_ocs_076_2023',37,'4.1').
et_source_location('et_ocs_076_2023',37,pages([25])).
et_specification('et_ocs_076_2023',37,'ibm_integration_platform_technical_support_and_software_updates','documented_item','4.1O. Compreende-se como horário útil aquele entre as 9:00 e 18:00 de segunda a sexta- feira, exceto feriados.').
et_provenance('c076_2023_et_00037','et_ocs_076_2023',paragraphs([37])).
et_provenance_page('c076_2023_et_00037','et_ocs_076_2023',pages([25])).
et_clause_scope('c076_2023_et_00037','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00038','ET 4.11','4.11 . Compreende-se como horário corrido aquele que considera 24 horas contínuas, 7 dias por semana, incluindo feriados.').
clause_of('c076_2023_et_00038','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',38,'4.11 . Compreende-se como horário corrido aquele que considera 24 horas contínuas, 7 dias por semana, incluindo feriados.').
et_source_item('et_ocs_076_2023',38,'4.11').
et_source_location('et_ocs_076_2023',38,pages([25])).
et_specification('et_ocs_076_2023',38,'ibm_integration_platform_technical_support_and_software_updates','documented_item','4.11 . Compreende-se como horário corrido aquele que considera 24 horas contínuas, 7 dias por semana, incluindo feriados.').
et_provenance('c076_2023_et_00038','et_ocs_076_2023',paragraphs([38])).
et_provenance_page('c076_2023_et_00038','et_ocs_076_2023',pages([25])).
et_clause_scope('c076_2023_et_00038','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00039','ET 4.11','á1 BNDES Unidade Gestora : AJ 1/JULI C/GLI C3').
clause_of('c076_2023_et_00039','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',39,'á1 BNDES Unidade Gestora : AJ 1/JULI C/GLI C3').
et_source_item('et_ocs_076_2023',39,'pagina_26').
et_source_location('et_ocs_076_2023',39,pages([26])).
et_specification('et_ocs_076_2023',39,'ibm_integration_platform_technical_support_and_software_updates','documented_item','á1 BNDES Unidade Gestora : AJ 1/JULI C/GLI C3').
et_provenance('c076_2023_et_00039','et_ocs_076_2023',paragraphs([39])).
et_provenance_page('c076_2023_et_00039','et_ocs_076_2023',pages([26])).
et_clause_scope('c076_2023_et_00039','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00040','ET 4.12','4.12. Os chamados de suporte técnico de severidade 1, 2 e 3 só serão considerados en- cerrados quando for encontrada uma solução definitiva para o problema e com anuência formal do gestor de contrato ou do funcionário do BNDES responsável por sua abertura. Caso não seja possível encontrar uma soluçüo definitiva, serão aceitas soluções de contorno desde que a impossibilidade para a implementação de uma so- lução definitiva seja formalmente justificada ao final do chamado pela CONTRATA- DA.').
clause_of('c076_2023_et_00040','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',40,'4.12. Os chamados de suporte técnico de severidade 1, 2 e 3 só serão considerados en- cerrados quando for encontrada uma solução definitiva para o problema e com anuência formal do gestor de contrato ou do funcionário do BNDES responsável por sua abertura. Caso não seja possível encontrar uma soluçüo definitiva, serão aceitas soluções de contorno desde que a impossibilidade para a implementação de uma so- lução definitiva seja formalmente justificada ao final do chamado pela CONTRATA- DA.').
et_source_item('et_ocs_076_2023',40,'4.12').
et_source_location('et_ocs_076_2023',40,pages([26])).
et_specification('et_ocs_076_2023',40,'ibm_integration_platform_technical_support_and_software_updates','documented_item','4.12. Os chamados de suporte técnico de severidade 1, 2 e 3 só serão considerados en- cerrados quando for encontrada uma solução definitiva para o problema e com anuência formal do gestor de contrato ou do funcionário do BNDES responsável por sua abertura. Caso não seja possível encontrar uma soluçüo definitiva, serão aceitas soluções de contorno desde que a impossibilidade para a implementação de uma so- lução definitiva seja formalmente justificada ao final do chamado pela CONTRATA- DA.').
et_provenance('c076_2023_et_00040','et_ocs_076_2023',paragraphs([40])).
et_provenance_page('c076_2023_et_00040','et_ocs_076_2023',pages([26])).
et_clause_scope('c076_2023_et_00040','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00041','ET 4.12.1','4.12.1 . Essas justificativas poderão ou não ser aceitas pelo BNDES. O BNDES pode- rá a seu critério validar as justificativas da CONTA.ATADA com o fabricante, por exemplo, no caso mais comum , quando um bug no software for a justifica- tiva para a não implementação de uma solução definitiva por parte da CON- TRATADA. Caso o BNDES não aceite uma justificativa, a Contratada estará sujeita às penalidades previstas no Item 11.').
clause_of('c076_2023_et_00041','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',41,'4.12.1 . Essas justificativas poderão ou não ser aceitas pelo BNDES. O BNDES pode- rá a seu critério validar as justificativas da CONTA.ATADA com o fabricante, por exemplo, no caso mais comum , quando um bug no software for a justifica- tiva para a não implementação de uma solução definitiva por parte da CON- TRATADA. Caso o BNDES não aceite uma justificativa, a Contratada estará sujeita às penalidades previstas no Item 11.').
et_source_item('et_ocs_076_2023',41,'4.12.1').
et_source_location('et_ocs_076_2023',41,pages([26])).
et_specification('et_ocs_076_2023',41,'ibm_integration_platform_technical_support_and_software_updates','documented_item','4.12.1 . Essas justificativas poderão ou não ser aceitas pelo BNDES. O BNDES pode- rá a seu critério validar as justificativas da CONTA.ATADA com o fabricante, por exemplo, no caso mais comum , quando um bug no software for a justifica- tiva para a não implementação de uma solução definitiva por parte da CON- TRATADA. Caso o BNDES não aceite uma justificativa, a Contratada estará sujeita às penalidades previstas no Item 11.').
et_provenance('c076_2023_et_00041','et_ocs_076_2023',paragraphs([41])).
et_provenance_page('c076_2023_et_00041','et_ocs_076_2023',pages([26])).
et_clause_scope('c076_2023_et_00041','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00042','ET 4.13','4.13. A CONTRATADA deverá designar um profissional responsável pelo acompanha- mento das solicitações de suporte abertas pelo BNDES. Caberá a este profissional supervisionar os técnicos da CONTRATADA responsáveis pelo atendimento dos chamados abertos pelo BNDES. Este profissional será o contato oficial do BNDES com a CONTRATADA para assuntos relativos aos serviços de suporte técnico e ma- nutenção. A comunicação do BNDES com esse profissional será realizada obrigato- riamente em português do Brasil.').
clause_of('c076_2023_et_00042','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',42,'4.13. A CONTRATADA deverá designar um profissional responsável pelo acompanha- mento das solicitações de suporte abertas pelo BNDES. Caberá a este profissional supervisionar os técnicos da CONTRATADA responsáveis pelo atendimento dos chamados abertos pelo BNDES. Este profissional será o contato oficial do BNDES com a CONTRATADA para assuntos relativos aos serviços de suporte técnico e ma- nutenção. A comunicação do BNDES com esse profissional será realizada obrigato- riamente em português do Brasil.').
et_source_item('et_ocs_076_2023',42,'4.13').
et_source_location('et_ocs_076_2023',42,pages([26])).
et_specification('et_ocs_076_2023',42,'ibm_integration_platform_technical_support_and_software_updates','documented_item','4.13. A CONTRATADA deverá designar um profissional responsável pelo acompanha- mento das solicitações de suporte abertas pelo BNDES. Caberá a este profissional supervisionar os técnicos da CONTRATADA responsáveis pelo atendimento dos chamados abertos pelo BNDES. Este profissional será o contato oficial do BNDES com a CONTRATADA para assuntos relativos aos serviços de suporte técnico e ma- nutenção. A comunicação do BNDES com esse profissional será realizada obrigato- riamente em português do Brasil.').
et_provenance('c076_2023_et_00042','et_ocs_076_2023',paragraphs([42])).
et_provenance_page('c076_2023_et_00042','et_ocs_076_2023',pages([26])).
et_clause_scope('c076_2023_et_00042','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00043','ET 4.14','4.14. Durante a vigência contratual todos os eventuais erros ou falhas identificadas como decorrentes do funcionamento dos produtos listados no Item 1.2 deverão ser corrigi- dos pela CONTRATADA sem ônus adicionais para o BNDES.').
clause_of('c076_2023_et_00043','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',43,'4.14. Durante a vigência contratual todos os eventuais erros ou falhas identificadas como decorrentes do funcionamento dos produtos listados no Item 1.2 deverão ser corrigi- dos pela CONTRATADA sem ônus adicionais para o BNDES.').
et_source_item('et_ocs_076_2023',43,'4.14').
et_source_location('et_ocs_076_2023',43,pages([26])).
et_specification('et_ocs_076_2023',43,'ibm_integration_platform_technical_support_and_software_updates','documented_item','4.14. Durante a vigência contratual todos os eventuais erros ou falhas identificadas como decorrentes do funcionamento dos produtos listados no Item 1.2 deverão ser corrigi- dos pela CONTRATADA sem ônus adicionais para o BNDES.').
et_provenance('c076_2023_et_00043','et_ocs_076_2023',paragraphs([43])).
et_provenance_page('c076_2023_et_00043','et_ocs_076_2023',pages([26])).
et_clause_scope('c076_2023_et_00043','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00044','ET 4.15','4.15. Durante a vigência contratual, o BNDES terá direito a aplicar todas as atualizações de versão e release que forem lançadas nos softwares componentes dos produtos listados no Item 1.2, bem como a todo patch e hot fix que forem lançados.').
clause_of('c076_2023_et_00044','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',44,'4.15. Durante a vigência contratual, o BNDES terá direito a aplicar todas as atualizações de versão e release que forem lançadas nos softwares componentes dos produtos listados no Item 1.2, bem como a todo patch e hot fix que forem lançados.').
et_source_item('et_ocs_076_2023',44,'4.15').
et_source_location('et_ocs_076_2023',44,pages([26])).
et_specification('et_ocs_076_2023',44,'ibm_integration_platform_technical_support_and_software_updates','documented_item','4.15. Durante a vigência contratual, o BNDES terá direito a aplicar todas as atualizações de versão e release que forem lançadas nos softwares componentes dos produtos listados no Item 1.2, bem como a todo patch e hot fix que forem lançados.').
et_provenance('c076_2023_et_00044','et_ocs_076_2023',paragraphs([44])).
et_provenance_page('c076_2023_et_00044','et_ocs_076_2023',pages([26])).
et_clause_scope('c076_2023_et_00044','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00045','ET 4.16','4.16. As correções lançadas e seus roteiros de implantação deverão estar disponíveis ao BNDES para download, via Internet.').
clause_of('c076_2023_et_00045','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',45,'4.16. As correções lançadas e seus roteiros de implantação deverão estar disponíveis ao BNDES para download, via Internet.').
et_source_item('et_ocs_076_2023',45,'4.16').
et_source_location('et_ocs_076_2023',45,pages([26])).
et_specification('et_ocs_076_2023',45,'ibm_integration_platform_technical_support_and_software_updates','documented_item','4.16. As correções lançadas e seus roteiros de implantação deverão estar disponíveis ao BNDES para download, via Internet.').
et_provenance('c076_2023_et_00045','et_ocs_076_2023',paragraphs([45])).
et_provenance_page('c076_2023_et_00045','et_ocs_076_2023',pages([26])).
et_clause_scope('c076_2023_et_00045','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00046','ET 4.17','4.17. Ao final da vigência contratual , o BNDES continuará tendo as licenças de uso dos produtos listados no Item 1.2 por tempo indeterminado, na última versão disponível quando do término da vigência.').
clause_of('c076_2023_et_00046','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',46,'4.17. Ao final da vigência contratual , o BNDES continuará tendo as licenças de uso dos produtos listados no Item 1.2 por tempo indeterminado, na última versão disponível quando do término da vigência.').
et_source_item('et_ocs_076_2023',46,'4.17').
et_source_location('et_ocs_076_2023',46,pages([26])).
et_specification('et_ocs_076_2023',46,'ibm_integration_platform_technical_support_and_software_updates','documented_item','4.17. Ao final da vigência contratual , o BNDES continuará tendo as licenças de uso dos produtos listados no Item 1.2 por tempo indeterminado, na última versão disponível quando do término da vigência.').
et_provenance('c076_2023_et_00046','et_ocs_076_2023',paragraphs([46])).
et_provenance_page('c076_2023_et_00046','et_ocs_076_2023',pages([26])).
et_clause_scope('c076_2023_et_00046','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00047','ET 4.18','4.18. Caberá ao BNDES a decisão por migrar ou permanecer em determinada(s) ver- são(ões) ou (release(s)) de um ou mais dos componentes da lista de produtos do Item 1.2 com suporte ativo pela fornecedora, caso seja do seu entendimento que uma atualização possa vir a impactar o investimento realizado na versão a ser substi- tuída.').
clause_of('c076_2023_et_00047','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',47,'4.18. Caberá ao BNDES a decisão por migrar ou permanecer em determinada(s) ver- são(ões) ou (release(s)) de um ou mais dos componentes da lista de produtos do Item 1.2 com suporte ativo pela fornecedora, caso seja do seu entendimento que uma atualização possa vir a impactar o investimento realizado na versão a ser substi- tuída.').
et_source_item('et_ocs_076_2023',47,'4.18').
et_source_location('et_ocs_076_2023',47,pages([26])).
et_specification('et_ocs_076_2023',47,'ibm_integration_platform_technical_support_and_software_updates','documented_item','4.18. Caberá ao BNDES a decisão por migrar ou permanecer em determinada(s) ver- são(ões) ou (release(s)) de um ou mais dos componentes da lista de produtos do Item 1.2 com suporte ativo pela fornecedora, caso seja do seu entendimento que uma atualização possa vir a impactar o investimento realizado na versão a ser substi- tuída.').
et_provenance('c076_2023_et_00047','et_ocs_076_2023',paragraphs([47])).
et_provenance_page('c076_2023_et_00047','et_ocs_076_2023',pages([26])).
et_clause_scope('c076_2023_et_00047','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00048','ET 5','5. CONDIÇÕES PARA PAGAMENTO').
clause_of('c076_2023_et_00048','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',48,'5. CONDIÇÕES PARA PAGAMENTO').
et_source_item('et_ocs_076_2023',48,'5').
et_source_location('et_ocs_076_2023',48,pages([26])).
et_specification('et_ocs_076_2023',48,'ibm_integration_platform_technical_support_and_software_updates','documented_item','5. CONDIÇÕES PARA PAGAMENTO').
et_provenance('c076_2023_et_00048','et_ocs_076_2023',paragraphs([48])).
et_provenance_page('c076_2023_et_00048','et_ocs_076_2023',pages([26])).
et_clause_scope('c076_2023_et_00048','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00049','ET 5.1','5.1. O pagamento referente ao serviço de suporte técnico e atualização será efetuado em parcelas anuais, de forma antecipada, sendo que o início da efetiva prestação do serviço e, portanto, do seu pagamento, ocorrerá somente após a emissão do certifi-').
clause_of('c076_2023_et_00049','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',49,'5.1. O pagamento referente ao serviço de suporte técnico e atualização será efetuado em parcelas anuais, de forma antecipada, sendo que o início da efetiva prestação do serviço e, portanto, do seu pagamento, ocorrerá somente após a emissão do certifi-').
et_source_item('et_ocs_076_2023',49,'5.1').
et_source_location('et_ocs_076_2023',49,pages([26])).
et_specification('et_ocs_076_2023',49,'ibm_integration_platform_technical_support_and_software_updates','documented_item','5.1. O pagamento referente ao serviço de suporte técnico e atualização será efetuado em parcelas anuais, de forma antecipada, sendo que o início da efetiva prestação do serviço e, portanto, do seu pagamento, ocorrerá somente após a emissão do certifi-').
et_provenance('c076_2023_et_00049','et_ocs_076_2023',paragraphs([49])).
et_provenance_page('c076_2023_et_00049','et_ocs_076_2023',pages([26])).
et_clause_scope('c076_2023_et_00049','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00050','ET 5.1','á1 BNDES Unidade Gestora : AJ 1/JULI C/GLI C3').
clause_of('c076_2023_et_00050','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',50,'á1 BNDES Unidade Gestora : AJ 1/JULI C/GLI C3').
et_source_item('et_ocs_076_2023',50,'pagina_27').
et_source_location('et_ocs_076_2023',50,pages([27])).
et_specification('et_ocs_076_2023',50,'ibm_integration_platform_technical_support_and_software_updates','documented_item','á1 BNDES Unidade Gestora : AJ 1/JULI C/GLI C3').
et_provenance('c076_2023_et_00050','et_ocs_076_2023',paragraphs([50])).
et_provenance_page('c076_2023_et_00050','et_ocs_076_2023',pages([27])).
et_clause_scope('c076_2023_et_00050','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00051','ET 5.1','cada de Prova de Titularidade (Proof of Entitlement) emitida pela IBM em nome do BNDES.').
clause_of('c076_2023_et_00051','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',51,'cada de Prova de Titularidade (Proof of Entitlement) emitida pela IBM em nome do BNDES.').
et_source_item('et_ocs_076_2023',51,'pagina_27').
et_source_location('et_ocs_076_2023',51,pages([27])).
et_specification('et_ocs_076_2023',51,'ibm_integration_platform_technical_support_and_software_updates','documented_item','cada de Prova de Titularidade (Proof of Entitlement) emitida pela IBM em nome do BNDES.').
et_provenance('c076_2023_et_00051','et_ocs_076_2023',paragraphs([51])).
et_provenance_page('c076_2023_et_00051','et_ocs_076_2023',pages([27])).
et_clause_scope('c076_2023_et_00051','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00052','ET 5.1.1','5.1.1. A data base para o pagamento das faturas anuais será definida pelo BNDES, sendo os valores do primeiro e último ano de prestação do serviço cobrados proporcionalmente ao tempo de prestação do serviço naqueles meses.').
clause_of('c076_2023_et_00052','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',52,'5.1.1. A data base para o pagamento das faturas anuais será definida pelo BNDES, sendo os valores do primeiro e último ano de prestação do serviço cobrados proporcionalmente ao tempo de prestação do serviço naqueles meses.').
et_source_item('et_ocs_076_2023',52,'5.1.1').
et_source_location('et_ocs_076_2023',52,pages([27])).
et_specification('et_ocs_076_2023',52,'ibm_integration_platform_technical_support_and_software_updates','documented_item','5.1.1. A data base para o pagamento das faturas anuais será definida pelo BNDES, sendo os valores do primeiro e último ano de prestação do serviço cobrados proporcionalmente ao tempo de prestação do serviço naqueles meses.').
et_provenance('c076_2023_et_00052','et_ocs_076_2023',paragraphs([52])).
et_provenance_page('c076_2023_et_00052','et_ocs_076_2023',pages([27])).
et_clause_scope('c076_2023_et_00052','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00053','ET 5.1.2','5.1.2. O pagamento do serviço de atualização e suporte técnico estará condicionado à validação da regularidade do certificado de Prova de Titularidade, durante todo o período contratual.').
clause_of('c076_2023_et_00053','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',53,'5.1.2. O pagamento do serviço de atualização e suporte técnico estará condicionado à validação da regularidade do certificado de Prova de Titularidade, durante todo o período contratual.').
et_source_item('et_ocs_076_2023',53,'5.1.2').
et_source_location('et_ocs_076_2023',53,pages([27])).
et_specification('et_ocs_076_2023',53,'ibm_integration_platform_technical_support_and_software_updates','documented_item','5.1.2. O pagamento do serviço de atualização e suporte técnico estará condicionado à validação da regularidade do certificado de Prova de Titularidade, durante todo o período contratual.').
et_provenance('c076_2023_et_00053','et_ocs_076_2023',paragraphs([53])).
et_provenance_page('c076_2023_et_00053','et_ocs_076_2023',pages([27])).
et_clause_scope('c076_2023_et_00053','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00054','ET 5.2','5.2. As faturas serão analisadas pelo Gestor do Contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisão , cabendo à CONTRATADA, caso sejam en- contradas divergências, emitir novas faturas com o valor correto ou comprovar a cor- reção dos valores contestados pelo BNDES.').
clause_of('c076_2023_et_00054','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',54,'5.2. As faturas serão analisadas pelo Gestor do Contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisão , cabendo à CONTRATADA, caso sejam en- contradas divergências, emitir novas faturas com o valor correto ou comprovar a cor- reção dos valores contestados pelo BNDES.').
et_source_item('et_ocs_076_2023',54,'5.2').
et_source_location('et_ocs_076_2023',54,pages([27])).
et_specification('et_ocs_076_2023',54,'ibm_integration_platform_technical_support_and_software_updates','documented_item','5.2. As faturas serão analisadas pelo Gestor do Contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisão , cabendo à CONTRATADA, caso sejam en- contradas divergências, emitir novas faturas com o valor correto ou comprovar a cor- reção dos valores contestados pelo BNDES.').
et_provenance('c076_2023_et_00054','et_ocs_076_2023',paragraphs([54])).
et_provenance_page('c076_2023_et_00054','et_ocs_076_2023',pages([27])).
et_clause_scope('c076_2023_et_00054','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00055','ET 5.3','5.3. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 1O (dez) dias úteis, ou ainda as em que, nos casos de serem contestadas pelo BNDES, seja comprovada a correção dos valores, será facultado à Contratada emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 1O (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou , alternativamente, emitir documento que prorrogue a da- ta de pagamento da fatura enviada.').
clause_of('c076_2023_et_00055','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',55,'5.3. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 1O (dez) dias úteis, ou ainda as em que, nos casos de serem contestadas pelo BNDES, seja comprovada a correção dos valores, será facultado à Contratada emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 1O (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou , alternativamente, emitir documento que prorrogue a da- ta de pagamento da fatura enviada.').
et_source_item('et_ocs_076_2023',55,'5.3').
et_source_location('et_ocs_076_2023',55,pages([27])).
et_specification('et_ocs_076_2023',55,'ibm_integration_platform_technical_support_and_software_updates','documented_item','5.3. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 1O (dez) dias úteis, ou ainda as em que, nos casos de serem contestadas pelo BNDES, seja comprovada a correção dos valores, será facultado à Contratada emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 1O (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou , alternativamente, emitir documento que prorrogue a da- ta de pagamento da fatura enviada.').
et_provenance('c076_2023_et_00055','et_ocs_076_2023',paragraphs([55])).
et_provenance_page('c076_2023_et_00055','et_ocs_076_2023',pages([27])).
et_clause_scope('c076_2023_et_00055','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00056','ET 6','6. PRAZOS CONTRATUAIS').
clause_of('c076_2023_et_00056','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',56,'6. PRAZOS CONTRATUAIS').
et_source_item('et_ocs_076_2023',56,'6').
et_source_location('et_ocs_076_2023',56,pages([27])).
et_specification('et_ocs_076_2023',56,'ibm_integration_platform_technical_support_and_software_updates','documented_item','6. PRAZOS CONTRATUAIS').
et_provenance('c076_2023_et_00056','et_ocs_076_2023',paragraphs([56])).
et_provenance_page('c076_2023_et_00056','et_ocs_076_2023',pages([27])).
et_clause_scope('c076_2023_et_00056','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00057','ET 6.1','6.1. A vigência do Contrato será de 24 (vinte e quatro) meses, contados a partir da data de assinatura, prorrogáveis até o limite legal de 60 (sessenta meses) , para a presta- ção do serviço de suporte técnico e atualização das licenças.').
clause_of('c076_2023_et_00057','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',57,'6.1. A vigência do Contrato será de 24 (vinte e quatro) meses, contados a partir da data de assinatura, prorrogáveis até o limite legal de 60 (sessenta meses) , para a presta- ção do serviço de suporte técnico e atualização das licenças.').
et_source_item('et_ocs_076_2023',57,'6.1').
et_source_location('et_ocs_076_2023',57,pages([27])).
et_specification('et_ocs_076_2023',57,'ibm_integration_platform_technical_support_and_software_updates','documented_item','6.1. A vigência do Contrato será de 24 (vinte e quatro) meses, contados a partir da data de assinatura, prorrogáveis até o limite legal de 60 (sessenta meses) , para a presta- ção do serviço de suporte técnico e atualização das licenças.').
et_provenance('c076_2023_et_00057','et_ocs_076_2023',paragraphs([57])).
et_provenance_page('c076_2023_et_00057','et_ocs_076_2023',pages([27])).
et_clause_scope('c076_2023_et_00057','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00058','ET 7','7. REAJUSTE').
clause_of('c076_2023_et_00058','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',58,'7. REAJUSTE').
et_source_item('et_ocs_076_2023',58,'7').
et_source_location('et_ocs_076_2023',58,pages([27])).
et_specification('et_ocs_076_2023',58,'ibm_integration_platform_technical_support_and_software_updates','documented_item','7. REAJUSTE').
et_provenance('c076_2023_et_00058','et_ocs_076_2023',paragraphs([58])).
et_provenance_page('c076_2023_et_00058','et_ocs_076_2023',pages([27])).
et_clause_scope('c076_2023_et_00058','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00059','ET 7.1','7.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso , pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI , divulgado pelo Instituto de Pesquisa Econômica Aplicada - IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI.').
clause_of('c076_2023_et_00059','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',59,'7.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso , pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI , divulgado pelo Instituto de Pesquisa Econômica Aplicada - IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI.').
et_source_item('et_ocs_076_2023',59,'7.1').
et_source_location('et_ocs_076_2023',59,pages([27])).
et_specification('et_ocs_076_2023',59,'ibm_integration_platform_technical_support_and_software_updates','documented_item','7.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso , pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI , divulgado pelo Instituto de Pesquisa Econômica Aplicada - IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI.').
et_provenance('c076_2023_et_00059','et_ocs_076_2023',paragraphs([59])).
et_provenance_page('c076_2023_et_00059','et_ocs_076_2023',pages([27])).
et_clause_scope('c076_2023_et_00059','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00060','ET 8','8. OBRIGAÇÕES DA CONTRATADA').
clause_of('c076_2023_et_00060','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',60,'8. OBRIGAÇÕES DA CONTRATADA').
et_source_item('et_ocs_076_2023',60,'8').
et_source_location('et_ocs_076_2023',60,pages([27])).
et_specification('et_ocs_076_2023',60,'ibm_integration_platform_technical_support_and_software_updates','documented_item','8. OBRIGAÇÕES DA CONTRATADA').
et_provenance('c076_2023_et_00060','et_ocs_076_2023',paragraphs([60])).
et_provenance_page('c076_2023_et_00060','et_ocs_076_2023',pages([27])).
et_clause_scope('c076_2023_et_00060','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00061','ET 8.1','8.1. Ao final da vigência contratual , o BNDES continuará tendo as licenças de uso dos produtos listados no Item 1.2 por tempo indeterminado, na última versão disponível quando do término da vigência.').
clause_of('c076_2023_et_00061','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',61,'8.1. Ao final da vigência contratual , o BNDES continuará tendo as licenças de uso dos produtos listados no Item 1.2 por tempo indeterminado, na última versão disponível quando do término da vigência.').
et_source_item('et_ocs_076_2023',61,'8.1').
et_source_location('et_ocs_076_2023',61,pages([27])).
et_specification('et_ocs_076_2023',61,'ibm_integration_platform_technical_support_and_software_updates','documented_item','8.1. Ao final da vigência contratual , o BNDES continuará tendo as licenças de uso dos produtos listados no Item 1.2 por tempo indeterminado, na última versão disponível quando do término da vigência.').
et_provenance('c076_2023_et_00061','et_ocs_076_2023',paragraphs([61])).
et_provenance_page('c076_2023_et_00061','et_ocs_076_2023',pages([27])).
et_clause_scope('c076_2023_et_00061','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00062','ET 8.1','á1 BNDES Unidade Gestora : AJ 1/JULI C/GLI C3').
clause_of('c076_2023_et_00062','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',62,'á1 BNDES Unidade Gestora : AJ 1/JULI C/GLI C3').
et_source_item('et_ocs_076_2023',62,'pagina_28').
et_source_location('et_ocs_076_2023',62,pages([28])).
et_specification('et_ocs_076_2023',62,'ibm_integration_platform_technical_support_and_software_updates','documented_item','á1 BNDES Unidade Gestora : AJ 1/JULI C/GLI C3').
et_provenance('c076_2023_et_00062','et_ocs_076_2023',paragraphs([62])).
et_provenance_page('c076_2023_et_00062','et_ocs_076_2023',pages([28])).
et_clause_scope('c076_2023_et_00062','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00063','ET 8.2','8.2. Informar, em até 15 (dez) dias úteis após assinatura do contrato , endereço de correio eletrônico e endereço do site para abertura de chamados referentes ao suporte téc- nico.').
clause_of('c076_2023_et_00063','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',63,'8.2. Informar, em até 15 (dez) dias úteis após assinatura do contrato , endereço de correio eletrônico e endereço do site para abertura de chamados referentes ao suporte téc- nico.').
et_source_item('et_ocs_076_2023',63,'8.2').
et_source_location('et_ocs_076_2023',63,pages([28])).
et_specification('et_ocs_076_2023',63,'ibm_integration_platform_technical_support_and_software_updates','documented_item','8.2. Informar, em até 15 (dez) dias úteis após assinatura do contrato , endereço de correio eletrônico e endereço do site para abertura de chamados referentes ao suporte téc- nico.').
et_provenance('c076_2023_et_00063','et_ocs_076_2023',paragraphs([63])).
et_provenance_page('c076_2023_et_00063','et_ocs_076_2023',pages([28])).
et_clause_scope('c076_2023_et_00063','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00064','ET 9','9. GARANTIA CONTRATUAL').
clause_of('c076_2023_et_00064','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',64,'9. GARANTIA CONTRATUAL').
et_source_item('et_ocs_076_2023',64,'9').
et_source_location('et_ocs_076_2023',64,pages([28])).
et_specification('et_ocs_076_2023',64,'ibm_integration_platform_technical_support_and_software_updates','documented_item','9. GARANTIA CONTRATUAL').
et_provenance('c076_2023_et_00064','et_ocs_076_2023',paragraphs([64])).
et_provenance_page('c076_2023_et_00064','et_ocs_076_2023',pages([28])).
et_clause_scope('c076_2023_et_00064','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00065','ET 9.1','9.1. A vencedora CONTRATADA deverá prestar garantia contratual no valor equivalente a 5% (cinco por cento) sobre o valor total da contratação , na modalidade que vier a escolher, conforme previsto no art. 70, § 1º, da Lei 13.303/2016, no prazo de até 1O (dez) dias úteis a contar da solicitação pelo BNDES, prorrogável por igual período, a critério do BNDES. A garantia deverá cobrir todo o período de vigência contratual.').
clause_of('c076_2023_et_00065','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',65,'9.1. A vencedora CONTRATADA deverá prestar garantia contratual no valor equivalente a 5% (cinco por cento) sobre o valor total da contratação , na modalidade que vier a escolher, conforme previsto no art. 70, § 1º, da Lei 13.303/2016, no prazo de até 1O (dez) dias úteis a contar da solicitação pelo BNDES, prorrogável por igual período, a critério do BNDES. A garantia deverá cobrir todo o período de vigência contratual.').
et_source_item('et_ocs_076_2023',65,'9.1').
et_source_location('et_ocs_076_2023',65,pages([28])).
et_specification('et_ocs_076_2023',65,'ibm_integration_platform_technical_support_and_software_updates','documented_item','9.1. A vencedora CONTRATADA deverá prestar garantia contratual no valor equivalente a 5% (cinco por cento) sobre o valor total da contratação , na modalidade que vier a escolher, conforme previsto no art. 70, § 1º, da Lei 13.303/2016, no prazo de até 1O (dez) dias úteis a contar da solicitação pelo BNDES, prorrogável por igual período, a critério do BNDES. A garantia deverá cobrir todo o período de vigência contratual.').
et_provenance('c076_2023_et_00065','et_ocs_076_2023',paragraphs([65])).
et_provenance_page('c076_2023_et_00065','et_ocs_076_2023',pages([28])).
et_clause_scope('c076_2023_et_00065','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00066','ET 10','10. AJUSTES DE PAGAMENTO').
clause_of('c076_2023_et_00066','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',66,'10. AJUSTES DE PAGAMENTO').
et_source_item('et_ocs_076_2023',66,'10').
et_source_location('et_ocs_076_2023',66,pages([28])).
et_specification('et_ocs_076_2023',66,'ibm_integration_platform_technical_support_and_software_updates','documented_item','10. AJUSTES DE PAGAMENTO').
et_provenance('c076_2023_et_00066','et_ocs_076_2023',paragraphs([66])).
et_provenance_page('c076_2023_et_00066','et_ocs_076_2023',pages([28])).
et_clause_scope('c076_2023_et_00066','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00067','ET 10.1','10.1. Na hipótese de a CONTRATADA deixar de garantir os níveis para o serviço de su- porte técnico e atualização , previsto no Item 4.9, por problemas alheios ao BNDES, ficará(ão) sujeita(s) à aplicação de desconto de O,1% (um décimo por cento), para cada hora de atraso, na fatura anual do serviço de suporte técnico e atualização, cal- culado sobre seu valor.').
clause_of('c076_2023_et_00067','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',67,'10.1. Na hipótese de a CONTRATADA deixar de garantir os níveis para o serviço de su- porte técnico e atualização , previsto no Item 4.9, por problemas alheios ao BNDES, ficará(ão) sujeita(s) à aplicação de desconto de O,1% (um décimo por cento), para cada hora de atraso, na fatura anual do serviço de suporte técnico e atualização, cal- culado sobre seu valor.').
et_source_item('et_ocs_076_2023',67,'10.1').
et_source_location('et_ocs_076_2023',67,pages([28])).
et_specification('et_ocs_076_2023',67,'ibm_integration_platform_technical_support_and_software_updates','documented_item','10.1. Na hipótese de a CONTRATADA deixar de garantir os níveis para o serviço de su- porte técnico e atualização , previsto no Item 4.9, por problemas alheios ao BNDES, ficará(ão) sujeita(s) à aplicação de desconto de O,1% (um décimo por cento), para cada hora de atraso, na fatura anual do serviço de suporte técnico e atualização, cal- culado sobre seu valor.').
et_provenance('c076_2023_et_00067','et_ocs_076_2023',paragraphs([67])).
et_provenance_page('c076_2023_et_00067','et_ocs_076_2023',pages([28])).
et_clause_scope('c076_2023_et_00067','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00068','ET 10.1.1','10.1.1 . Para os ajustes de pagamentos dos atendimentos com severidade 1, serão consideradas horas corridas a partir da abertura do chamado, para as demais severidades será considerado conforme descrito na tabela do Item 4.9.').
clause_of('c076_2023_et_00068','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',68,'10.1.1 . Para os ajustes de pagamentos dos atendimentos com severidade 1, serão consideradas horas corridas a partir da abertura do chamado, para as demais severidades será considerado conforme descrito na tabela do Item 4.9.').
et_source_item('et_ocs_076_2023',68,'10.1.1').
et_source_location('et_ocs_076_2023',68,pages([28])).
et_specification('et_ocs_076_2023',68,'ibm_integration_platform_technical_support_and_software_updates','documented_item','10.1.1 . Para os ajustes de pagamentos dos atendimentos com severidade 1, serão consideradas horas corridas a partir da abertura do chamado, para as demais severidades será considerado conforme descrito na tabela do Item 4.9.').
et_provenance('c076_2023_et_00068','et_ocs_076_2023',paragraphs([68])).
et_provenance_page('c076_2023_et_00068','et_ocs_076_2023',pages([28])).
et_clause_scope('c076_2023_et_00068','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00069','ET 10.2','10.2. Em caso de frações de hora, os descontos estabelecidos no Item 10.1 serão calcula- dos proporcionalmente.').
clause_of('c076_2023_et_00069','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',69,'10.2. Em caso de frações de hora, os descontos estabelecidos no Item 10.1 serão calcula- dos proporcionalmente.').
et_source_item('et_ocs_076_2023',69,'10.2').
et_source_location('et_ocs_076_2023',69,pages([28])).
et_specification('et_ocs_076_2023',69,'ibm_integration_platform_technical_support_and_software_updates','documented_item','10.2. Em caso de frações de hora, os descontos estabelecidos no Item 10.1 serão calcula- dos proporcionalmente.').
et_provenance('c076_2023_et_00069','et_ocs_076_2023',paragraphs([69])).
et_provenance_page('c076_2023_et_00069','et_ocs_076_2023',pages([28])).
et_clause_scope('c076_2023_et_00069','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00070','ET 10.3','10.3. Os tempos para início de atendimento e, consequentemente, seus descontos serão aplicados de forma independente para cada um dos chamados, ainda que ocorram em intervalos de tempo concomitantes.').
clause_of('c076_2023_et_00070','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',70,'10.3. Os tempos para início de atendimento e, consequentemente, seus descontos serão aplicados de forma independente para cada um dos chamados, ainda que ocorram em intervalos de tempo concomitantes.').
et_source_item('et_ocs_076_2023',70,'10.3').
et_source_location('et_ocs_076_2023',70,pages([28])).
et_specification('et_ocs_076_2023',70,'ibm_integration_platform_technical_support_and_software_updates','documented_item','10.3. Os tempos para início de atendimento e, consequentemente, seus descontos serão aplicados de forma independente para cada um dos chamados, ainda que ocorram em intervalos de tempo concomitantes.').
et_provenance('c076_2023_et_00070','et_ocs_076_2023',paragraphs([70])).
et_provenance_page('c076_2023_et_00070','et_ocs_076_2023',pages([28])).
et_clause_scope('c076_2023_et_00070','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00071','ET 10.4','10.4. Os descontos serão efetuados na fatura anual correspondente à competência imedi- atamente posterior àquela da ocorrência de violação dos níveis de serviço exceto se ocorrerem no último ano de vigência do contrato, quando serão efetuados mediante aplicação de penalidade.').
clause_of('c076_2023_et_00071','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',71,'10.4. Os descontos serão efetuados na fatura anual correspondente à competência imedi- atamente posterior àquela da ocorrência de violação dos níveis de serviço exceto se ocorrerem no último ano de vigência do contrato, quando serão efetuados mediante aplicação de penalidade.').
et_source_item('et_ocs_076_2023',71,'10.4').
et_source_location('et_ocs_076_2023',71,pages([28])).
et_specification('et_ocs_076_2023',71,'ibm_integration_platform_technical_support_and_software_updates','documented_item','10.4. Os descontos serão efetuados na fatura anual correspondente à competência imedi- atamente posterior àquela da ocorrência de violação dos níveis de serviço exceto se ocorrerem no último ano de vigência do contrato, quando serão efetuados mediante aplicação de penalidade.').
et_provenance('c076_2023_et_00071','et_ocs_076_2023',paragraphs([71])).
et_provenance_page('c076_2023_et_00071','et_ocs_076_2023',pages([28])).
et_clause_scope('c076_2023_et_00071','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00072','ET 10.5','10.5. Os descontos efetuados na fatura anual do serviço serão limitados em 30% (trinta por cento) do valor da fatura. Na hipótese de a soma dos ajustes de pagamento ex- ceder esse limite, além da aplicação de desconto de 30% (trinta por cento), a CON- TRATADA estará sujeita às penalidades previstas no Item 11.').
clause_of('c076_2023_et_00072','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',72,'10.5. Os descontos efetuados na fatura anual do serviço serão limitados em 30% (trinta por cento) do valor da fatura. Na hipótese de a soma dos ajustes de pagamento ex- ceder esse limite, além da aplicação de desconto de 30% (trinta por cento), a CON- TRATADA estará sujeita às penalidades previstas no Item 11.').
et_source_item('et_ocs_076_2023',72,'10.5').
et_source_location('et_ocs_076_2023',72,pages([28])).
et_specification('et_ocs_076_2023',72,'ibm_integration_platform_technical_support_and_software_updates','documented_item','10.5. Os descontos efetuados na fatura anual do serviço serão limitados em 30% (trinta por cento) do valor da fatura. Na hipótese de a soma dos ajustes de pagamento ex- ceder esse limite, além da aplicação de desconto de 30% (trinta por cento), a CON- TRATADA estará sujeita às penalidades previstas no Item 11.').
et_provenance('c076_2023_et_00072','et_ocs_076_2023',paragraphs([72])).
et_provenance_page('c076_2023_et_00072','et_ocs_076_2023',pages([28])).
et_clause_scope('c076_2023_et_00072','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00073','ET 11','11. PENALIDADES').
clause_of('c076_2023_et_00073','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',73,'11. PENALIDADES').
et_source_item('et_ocs_076_2023',73,'11').
et_source_location('et_ocs_076_2023',73,pages([28])).
et_specification('et_ocs_076_2023',73,'ibm_integration_platform_technical_support_and_software_updates','documented_item','11. PENALIDADES').
et_provenance('c076_2023_et_00073','et_ocs_076_2023',paragraphs([73])).
et_provenance_page('c076_2023_et_00073','et_ocs_076_2023',pages([28])).
et_clause_scope('c076_2023_et_00073','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00074','ET 11.1','11 .1. Em caso de descumprimento das ex1gencias expressamente formuladas pelo BNDES ou inobservância de quaisquer obrigações contratuais e/ou legais, sem moti- vo justificado, a CONTRATADA ficará sujeita às seguintes penalidades:').
clause_of('c076_2023_et_00074','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',74,'11 .1. Em caso de descumprimento das ex1gencias expressamente formuladas pelo BNDES ou inobservância de quaisquer obrigações contratuais e/ou legais, sem moti- vo justificado, a CONTRATADA ficará sujeita às seguintes penalidades:').
et_source_item('et_ocs_076_2023',74,'11.1').
et_source_location('et_ocs_076_2023',74,pages([28])).
et_specification('et_ocs_076_2023',74,'ibm_integration_platform_technical_support_and_software_updates','documented_item','11 .1. Em caso de descumprimento das ex1gencias expressamente formuladas pelo BNDES ou inobservância de quaisquer obrigações contratuais e/ou legais, sem moti- vo justificado, a CONTRATADA ficará sujeita às seguintes penalidades:').
et_provenance('c076_2023_et_00074','et_ocs_076_2023',paragraphs([74])).
et_provenance_page('c076_2023_et_00074','et_ocs_076_2023',pages([28])).
et_clause_scope('c076_2023_et_00074','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00075','ET 11.1.1','11 .1.1 . Advertência ;').
clause_of('c076_2023_et_00075','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',75,'11 .1.1 . Advertência ;').
et_source_item('et_ocs_076_2023',75,'11.1.1').
et_source_location('et_ocs_076_2023',75,pages([28])).
et_specification('et_ocs_076_2023',75,'ibm_integration_platform_technical_support_and_software_updates','documented_item','11 .1.1 . Advertência ;').
et_provenance('c076_2023_et_00075','et_ocs_076_2023',paragraphs([75])).
et_provenance_page('c076_2023_et_00075','et_ocs_076_2023',pages([28])).
et_clause_scope('c076_2023_et_00075','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00076','ET 11.1.2','11.1.2. Multa decorrente de ajustes de pagamento por quebra do acordo de níveis de serviço no último ano de vigência do contrato, conforme previsto na Seção 1O;').
clause_of('c076_2023_et_00076','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',76,'11.1.2. Multa decorrente de ajustes de pagamento por quebra do acordo de níveis de serviço no último ano de vigência do contrato, conforme previsto na Seção 1O;').
et_source_item('et_ocs_076_2023',76,'11.1.2').
et_source_location('et_ocs_076_2023',76,pages([28])).
et_specification('et_ocs_076_2023',76,'ibm_integration_platform_technical_support_and_software_updates','documented_item','11.1.2. Multa decorrente de ajustes de pagamento por quebra do acordo de níveis de serviço no último ano de vigência do contrato, conforme previsto na Seção 1O;').
et_provenance('c076_2023_et_00076','et_ocs_076_2023',paragraphs([76])).
et_provenance_page('c076_2023_et_00076','et_ocs_076_2023',pages([28])).
et_clause_scope('c076_2023_et_00076','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00077','ET 11.1.2','á1 BNDES Unidade Gestora : AJ1 /JULI C/GLI C3').
clause_of('c076_2023_et_00077','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',77,'á1 BNDES Unidade Gestora : AJ1 /JULI C/GLI C3').
et_source_item('et_ocs_076_2023',77,'pagina_29').
et_source_location('et_ocs_076_2023',77,pages([29])).
et_specification('et_ocs_076_2023',77,'ibm_integration_platform_technical_support_and_software_updates','documented_item','á1 BNDES Unidade Gestora : AJ1 /JULI C/GLI C3').
et_provenance('c076_2023_et_00077','et_ocs_076_2023',paragraphs([77])).
et_provenance_page('c076_2023_et_00077','et_ocs_076_2023',pages([29])).
et_clause_scope('c076_2023_et_00077','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00078','ET 11.1.3','11.1.3. Multa de até 20% (vinte por cento) sobre a parcela contratual descumprida, a critério da autoridade competente do BNDES, caso o descumprimento dos prazos de nível de serviço estabelecidos enseje ajustes de pagamento supe- riores aos limites previstos para descontos;').
clause_of('c076_2023_et_00078','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',78,'11.1.3. Multa de até 20% (vinte por cento) sobre a parcela contratual descumprida, a critério da autoridade competente do BNDES, caso o descumprimento dos prazos de nível de serviço estabelecidos enseje ajustes de pagamento supe- riores aos limites previstos para descontos;').
et_source_item('et_ocs_076_2023',78,'11.1.3').
et_source_location('et_ocs_076_2023',78,pages([29])).
et_specification('et_ocs_076_2023',78,'ibm_integration_platform_technical_support_and_software_updates','documented_item','11.1.3. Multa de até 20% (vinte por cento) sobre a parcela contratual descumprida, a critério da autoridade competente do BNDES, caso o descumprimento dos prazos de nível de serviço estabelecidos enseje ajustes de pagamento supe- riores aos limites previstos para descontos;').
et_provenance('c076_2023_et_00078','et_ocs_076_2023',paragraphs([78])).
et_provenance_page('c076_2023_et_00078','et_ocs_076_2023',pages([29])).
et_clause_scope('c076_2023_et_00078','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00079','ET 11.1.4','11.1.4. Multa de até 10% (dez por cento), incidente sobre o valor global do Contrato, em virtude de qualquer descumprimento contratual não previsto nas alíneas anteriores, apurada de acordo com a gravidade da infração;').
clause_of('c076_2023_et_00079','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',79,'11.1.4. Multa de até 10% (dez por cento), incidente sobre o valor global do Contrato, em virtude de qualquer descumprimento contratual não previsto nas alíneas anteriores, apurada de acordo com a gravidade da infração;').
et_source_item('et_ocs_076_2023',79,'11.1.4').
et_source_location('et_ocs_076_2023',79,pages([29])).
et_specification('et_ocs_076_2023',79,'ibm_integration_platform_technical_support_and_software_updates','documented_item','11.1.4. Multa de até 10% (dez por cento), incidente sobre o valor global do Contrato, em virtude de qualquer descumprimento contratual não previsto nas alíneas anteriores, apurada de acordo com a gravidade da infração;').
et_provenance('c076_2023_et_00079','et_ocs_076_2023',paragraphs([79])).
et_provenance_page('c076_2023_et_00079','et_ocs_076_2023',pages([29])).
et_clause_scope('c076_2023_et_00079','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00080','ET 11.1.5','11 .1.5. Suspensão temporária de participação em licitação e impedimento de contra- tar com o BNDES, por prazo previsto na legislação, apurado de acordo com a gravidade da infração.').
clause_of('c076_2023_et_00080','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',80,'11 .1.5. Suspensão temporária de participação em licitação e impedimento de contra- tar com o BNDES, por prazo previsto na legislação, apurado de acordo com a gravidade da infração.').
et_source_item('et_ocs_076_2023',80,'11.1.5').
et_source_location('et_ocs_076_2023',80,pages([29])).
et_specification('et_ocs_076_2023',80,'ibm_integration_platform_technical_support_and_software_updates','documented_item','11 .1.5. Suspensão temporária de participação em licitação e impedimento de contra- tar com o BNDES, por prazo previsto na legislação, apurado de acordo com a gravidade da infração.').
et_provenance('c076_2023_et_00080','et_ocs_076_2023',paragraphs([80])).
et_provenance_page('c076_2023_et_00080','et_ocs_076_2023',pages([29])).
et_clause_scope('c076_2023_et_00080','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00081','ET 11.2','11.2. O total das multas aplicadas não poderá exceder o montante de 30% (trinta por cen- to) do valor global do contrato durante a vigência contratual.').
clause_of('c076_2023_et_00081','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',81,'11.2. O total das multas aplicadas não poderá exceder o montante de 30% (trinta por cen- to) do valor global do contrato durante a vigência contratual.').
et_source_item('et_ocs_076_2023',81,'11.2').
et_source_location('et_ocs_076_2023',81,pages([29])).
et_specification('et_ocs_076_2023',81,'ibm_integration_platform_technical_support_and_software_updates','documented_item','11.2. O total das multas aplicadas não poderá exceder o montante de 30% (trinta por cen- to) do valor global do contrato durante a vigência contratual.').
et_provenance('c076_2023_et_00081','et_ocs_076_2023',paragraphs([81])).
et_provenance_page('c076_2023_et_00081','et_ocs_076_2023',pages([29])).
et_clause_scope('c076_2023_et_00081','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00082','ET 12','12. VALOR ESTIMADO DA CONTRATAÇÃO').
clause_of('c076_2023_et_00082','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',82,'12. VALOR ESTIMADO DA CONTRATAÇÃO').
et_source_item('et_ocs_076_2023',82,'12').
et_source_location('et_ocs_076_2023',82,pages([29])).
et_specification('et_ocs_076_2023',82,'ibm_integration_platform_technical_support_and_software_updates','documented_item','12. VALOR ESTIMADO DA CONTRATAÇÃO').
et_provenance('c076_2023_et_00082','et_ocs_076_2023',paragraphs([82])).
et_provenance_page('c076_2023_et_00082','et_ocs_076_2023',pages([29])).
et_clause_scope('c076_2023_et_00082','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00083','ET 12.1','12.1 . O valor global máximo estimado para a contratação é de até R$ 1.603.254,74 (um milhão, seiscentos e três mil, duzentos e cinquenta e quatro reais e setenta e quatro centavos) (. Os valores máximos unitário e anual, bem como os valores máximos de cada part number são previstos na tabela a seguir. Part Valor Valor total Valor total paira 24 ITEM Quantidade Number estimado anual meses Usuário Autori- zado IBM lnte- E0BRLLL 20 829,17 16.583,40 33.166,80 gration Desig- ner IBM Business Automation E0P9JLL 1.400 292,99 410.186,00 820 .372,00 Workflow Enter- prise IBM Business Automation Workflow Enter- E0P9LLL 200 283,89 56.778,00 113.556,00 prise Non- Production Por Estabeleci- menta IBM WebSphere E01U0LL 1 73 .674,97 73 .674,97 147.349,94 Adapter for SAP (per establish- ment) PVU IBM Web- sphere Applica- tion Server E025SLL 3.500 69,83 244.405,00 488.810,00 Network De- ployment Valor global estimado 801.627,37 1.603.2S4,74').
clause_of('c076_2023_et_00083','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',83,'12.1 . O valor global máximo estimado para a contratação é de até R$ 1.603.254,74 (um milhão, seiscentos e três mil, duzentos e cinquenta e quatro reais e setenta e quatro centavos) (. Os valores máximos unitário e anual, bem como os valores máximos de cada part number são previstos na tabela a seguir. Part Valor Valor total Valor total paira 24 ITEM Quantidade Number estimado anual meses Usuário Autori- zado IBM lnte- E0BRLLL 20 829,17 16.583,40 33.166,80 gration Desig- ner IBM Business Automation E0P9JLL 1.400 292,99 410.186,00 820 .372,00 Workflow Enter- prise IBM Business Automation Workflow Enter- E0P9LLL 200 283,89 56.778,00 113.556,00 prise Non- Production Por Estabeleci- menta IBM WebSphere E01U0LL 1 73 .674,97 73 .674,97 147.349,94 Adapter for SAP (per establish- ment) PVU IBM Web- sphere Applica- tion Server E025SLL 3.500 69,83 244.405,00 488.810,00 Network De- ployment Valor global estimado 801.627,37 1.603.2S4,74').
et_source_item('et_ocs_076_2023',83,'12.1').
et_source_location('et_ocs_076_2023',83,pages([29])).
et_specification('et_ocs_076_2023',83,'ibm_integration_platform_technical_support_and_software_updates','documented_item','12.1 . O valor global máximo estimado para a contratação é de até R$ 1.603.254,74 (um milhão, seiscentos e três mil, duzentos e cinquenta e quatro reais e setenta e quatro centavos) (. Os valores máximos unitário e anual, bem como os valores máximos de cada part number são previstos na tabela a seguir. Part Valor Valor total Valor total paira 24 ITEM Quantidade Number estimado anual meses Usuário Autori- zado IBM lnte- E0BRLLL 20 829,17 16.583,40 33.166,80 gration Desig- ner IBM Business Automation E0P9JLL 1.400 292,99 410.186,00 820 .372,00 Workflow Enter- prise IBM Business Automation Workflow Enter- E0P9LLL 200 283,89 56.778,00 113.556,00 prise Non- Production Por Estabeleci- menta IBM WebSphere E01U0LL 1 73 .674,97 73 .674,97 147.349,94 Adapter for SAP (per establish- ment) PVU IBM Web- sphere Applica- tion Server E025SLL 3.500 69,83 244.405,00 488.810,00 Network De- ployment Valor global estimado 801.627,37 1.603.2S4,74').
et_provenance('c076_2023_et_00083','et_ocs_076_2023',paragraphs([83])).
et_provenance_page('c076_2023_et_00083','et_ocs_076_2023',pages([29])).
et_clause_scope('c076_2023_et_00083','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00084','ET 12.1','":"li BNDfS Classificação: Documento Ostensivo (Lei n'' 13.303/2016) ..... Unidade Gestora : AJ 1/JULI C/GLI C3').
clause_of('c076_2023_et_00084','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',84,'":"li BNDfS Classificação: Documento Ostensivo (Lei n'' 13.303/2016) ..... Unidade Gestora : AJ 1/JULI C/GLI C3').
et_source_item('et_ocs_076_2023',84,'pagina_30').
et_source_location('et_ocs_076_2023',84,pages([30])).
et_specification('et_ocs_076_2023',84,'ibm_integration_platform_technical_support_and_software_updates','documented_item','":"li BNDfS Classificação: Documento Ostensivo (Lei n'' 13.303/2016) ..... Unidade Gestora : AJ 1/JULI C/GLI C3').
et_provenance('c076_2023_et_00084','et_ocs_076_2023',paragraphs([84])).
et_provenance_page('c076_2023_et_00084','et_ocs_076_2023',pages([30])).
et_clause_scope('c076_2023_et_00084','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00085','ET 13','13. DOCUMENTOS PARA ACEITAÇÃO DA PROPOSTA').
clause_of('c076_2023_et_00085','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',85,'13. DOCUMENTOS PARA ACEITAÇÃO DA PROPOSTA').
et_source_item('et_ocs_076_2023',85,'13').
et_source_location('et_ocs_076_2023',85,pages([30])).
et_specification('et_ocs_076_2023',85,'ibm_integration_platform_technical_support_and_software_updates','documented_item','13. DOCUMENTOS PARA ACEITAÇÃO DA PROPOSTA').
et_provenance('c076_2023_et_00085','et_ocs_076_2023',paragraphs([85])).
et_provenance_page('c076_2023_et_00085','et_ocs_076_2023',pages([30])).
et_clause_scope('c076_2023_et_00085','general').
contract_clause('contrato_ocs_076_2023','c076_2023_et_00086','ET 13.1','13.1. Caso as licitantes não sejam o próprio fabricante, deverão apresentar, ainda, decla- ração das próprias Licitantes de que pertencem ao quadro de parceiros ou distribui- dores do fabricante para prestação do serviço de atualizaçào e suporte técnico corre- lato, e declaração do Licitante de que não houve registro de oportunidade. Caso o BNDES julgue necessário, poderá proceder diligência à fabricante ou consulta ao seu site visando a comprovação de que a licitante está autorizada a prestar o servi- ço.').
clause_of('c076_2023_et_00086','contrato_ocs_076_2023').
et_source_paragraph('et_ocs_076_2023',86,'13.1. Caso as licitantes não sejam o próprio fabricante, deverão apresentar, ainda, decla- ração das próprias Licitantes de que pertencem ao quadro de parceiros ou distribui- dores do fabricante para prestação do serviço de atualizaçào e suporte técnico corre- lato, e declaração do Licitante de que não houve registro de oportunidade. Caso o BNDES julgue necessário, poderá proceder diligência à fabricante ou consulta ao seu site visando a comprovação de que a licitante está autorizada a prestar o servi- ço.').
et_source_item('et_ocs_076_2023',86,'13.1').
et_source_location('et_ocs_076_2023',86,pages([30])).
et_specification('et_ocs_076_2023',86,'ibm_integration_platform_technical_support_and_software_updates','documented_item','13.1. Caso as licitantes não sejam o próprio fabricante, deverão apresentar, ainda, decla- ração das próprias Licitantes de que pertencem ao quadro de parceiros ou distribui- dores do fabricante para prestação do serviço de atualizaçào e suporte técnico corre- lato, e declaração do Licitante de que não houve registro de oportunidade. Caso o BNDES julgue necessário, poderá proceder diligência à fabricante ou consulta ao seu site visando a comprovação de que a licitante está autorizada a prestar o servi- ço.').
et_provenance('c076_2023_et_00086','et_ocs_076_2023',paragraphs([86])).
et_provenance_page('c076_2023_et_00086','et_ocs_076_2023',pages([30])).
et_clause_scope('c076_2023_et_00086','general').
et_document('et_ocs_076_2023','Contrato_OCS_076_2023.pdf','7800b74ded5c522bda78eb390be37477dcddc11153d5214d43cc154c648b3371').
et_document_for_contract('et_ocs_076_2023','contrato_ocs_076_2023').
et_document_pdf_pages('et_ocs_076_2023',[22,23,24,25,26,27,28,29,30]).
et_document_link('et_ocs_076_2023','contrato_ocs_076_2023','c076_2023_main_00005').
annex_document_status('contrato_ocs_076_2023',2,'contract_annex_document').
annex_source_unit('doc_ocs_076_2023',2,'page_31',[31],'Classificação: Documento Ostensivo (Lei n'' 13.303/2016) á1 BNDES Unidade Gestora : AJ 1/JULI C/GLI C3 ANEXO II-PROPOSTA 31').
annex_source_unit('doc_ocs_076_2023',2,'page_32',[32],'(41) 2118-7016 / 7035 41-i 0.4T.4 governo@vsdata .com .br / •••tv~s_ddQat;ta!,''.CQOº-Jm:nJ;.b2rr )li MATRIZ - Visconde do F/io Branco, 13 l O - Curitiba/ PR PREGÃO ELETRÔNICO PROPOSTA COMERCIAL Ao, Banco Nacional de Desenvolvimento Econômico e Social - BNDES A presente proposta tem como objeto o fornecimento dos itens abaixo discriminados, de acordo com as especificações constantes no Edital do PREGÃO ELETRÔNICO N''º 002/2023: Descrição do objeto: Contratação de serviços de atualização e suporte técnico de software dos produtos que compõem a Plataforma de Integração fornecidos pela mM . 1. DADOS DA PROPONENTE: NOME DA EMPRESA: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA ENDEREÇO: ROO . ANTONIO HEIL, 6250 - KM 06 GALPAOC MODULO 38 CIDADE: ITAJAI CEP: 88.318-112 ESTADO: se FONE/FAX DA EMPRESA: 41 2118-7035 FONE/FAXDOREPRESENTANTE:412118-7001 /412118-7016/7035 CNPJ Nº: 07.268.152/0004-6 l E-MAIL: governo@vsdata.com .br / @vsdata.com.br 2. RESPONSÁVEL PELA ASSINATURA DO CONTRATO/ PREPOSTO: Dados da autoridade competente que assinará o contrato: Nome: JULIO EDUARDO COSTA SANTOS Cargo: PRESIDENTE Documento de Identidade: no Órgão Expedidor: UF: CPF Nacionalidade: Profissão: - Estado Civil: ----- - e LO uo= RA E" ~~ A r= D'' D ~- =~''.~,~7 r~~ NUTANI>''~ ORACLE I Partner RedHat THALES V88AM').
annex_source_unit('doc_ocs_076_2023',2,'page_33',[33],'(41) 2118-7016 / 7035 41-i 0.4T.4 governo@vsdata .com .br / ■■■~@~vfJ.s~d!.çarrtQa_,_ç.c;;J02!mnJ.b~r MATRIZ - Visconde do F/io Branco, 13 l O - Curitiba/ PR 3. DO PREÇO OFERTADO AO OBJETO SOLICITADO: ITEM PARTNUMBER QUANTIDADE V~1LOR TOTAL ANUAL VALOR TOTAL PARA 24 MESES Usuário Autorizodo IBM lntegration EOBRLLL 20 R$ 773,2000 R$ 15.464,00 R$ 30.928,00 Designer IBM Business Automation EOP9 JLL 1.400 R$ 273 ,2100 R$ 382.494,00 R$ 764.988,00 Workflow Enterprise IBM Business Automation W orkflow Enterprise EOP9 LLL 200 R$ 26 4,7200 R$ 52.944,00 R$ 105.888,00 NonProduction Por Estabelecimento IBM WebSphere EOI U0LL 1 R$ 68.702,5900 R$ 68.702,59 R$ 137.405,18 Adapter for SAP PVU IBM Websphere Application E025S LL 3.500 R$ 65, 1200 R$ 227.920,00 R$ 455.840,00 Server Network Deployment VALOR TOTAL GLOBAL R$ 747.524,59 R$ 1.495.049,1B A) VALOR TOTAL ANUAL: R$ 747.524,59 (Setecentos e quarenta e sete mil quinhentos e vinte e quatro reais e cinquenta e nove centavos). 8) VALOR TOTAL PARA 24 MESES: R$ 1.495.049,18 (Um milhão quatrocentos e noventa e cinco mil quarenta e nove reais e dezoito centavos) 4. LINKS DE ACESSO PÚBLICO COM DESCRIÇÃO INTEGRAL DAS CARACTERÍSTICAS TÉCNICAS DO PRODUTO COTADO: a) https://www.ibm .com/docs/pt-br/bpm/8.5.7?topic=designer-getting-started-integration b) https://www.ibm.com/br-pt /products/business-automation-workflo e) https://www.ibm.com/ does/ en/bpm/8.5.6 ?topic=software-overview-websphere-ada pter -sa p d) https://www.ibm.com/docs/en/was-nd/8.5.5?topic=network-deployment-all-operating- systems-versio n-855 (MARCA: IBM) 5. CONDIÇÕES COMERCIAIS: A) Validade da Proposta: 60 (sessen ta) dias, a contar da data da c1bertura da sessão pública deste pregão eletrônico. B) Prazo de Entrega da solução: De acordo com o edital e seus respectivos anexos. C) Prazo de Pagamento: De acordo com o edital e seus respectivos anexos. D) Prazo de garantia do produto: De acordo com o edital e seus respectivos anexos. E) Declaramos que os preços acima indicados contemplam todos os custos diretos e indiretos incorridos na data de apresentação desta proposta incluindo, entre outros: tributos, encargos sociais, sa lários, recolhimentos previdenciários, fiscais, trabalhistas, ------ - e LO uo-= RA E" ~~ A r= D'' D ~- =~''.~,~7 r~~ NUTANI>''~ ORACLE I Partner RedHat THALES V88AM').
annex_source_unit('doc_ocs_076_2023',2,'page_34',[34],'(41) 2118-7016 / 7035 41-i 0.4T.4 governo@vsdata .com .br / ■■■1@0,1v~sd;;!iag_tJia1,_.cÇQorrm1_.bbrr MATRIZ - Visconde do F/io Branco, 13 l O - Curitiba/ PR materiais, transportes, despesas administrativas, seguro, frete , lucro e todos os custos pertinentes ao fornecimento contratado . F) Declaramos sob as penas da lei, que os produtos ofertados acima, bem como as condições de suporte e garantia atendem a todas as especificações exigidas neste anexo e instrumento convocatório, em sua integra. G) Declaração: Declaramos de forma expressa que temos plena ciência do conteúdo do Edital e Anexo{s) , e que atendemos a todas as condições estabelecidas para o presente Pregão; H) Concordamos com todas as exigências do Edital; 1) Declaramos que esta proposta foi elaborada de forma independente. J) Declaramos que não obtivemos vantagens comerciais junto ao fabricante {registro de oportunidade). Declara ainda, conforme disposto no Anexo I da Instrução Normativa SGD/ME nº 01 /2019 , baseada no Acórdão nº 2.569/2018 do Plenário do TCU , a não ocorrência de registro de oportunidade, em atenção à garantia dos princípios da isonomia e da seleção da proposta mais vantajosa. K) Declaramos que pertencemos ao quadro de parceiros do fabricante, sendo, portanto, autorizados a prestar o serviço objeto desta contratação , conforme modelo de declaração constante do Edital. L) O Licitante VS DATA declara ter ciência e aceitar todas as exigéncias do Edital do Pregão em referência , bem como todas as condições de execução do objeto, propondo sua execução pelo valor global de R$ 1.495.049,18, observado(s) o(s) valor(es) unitário(s) cotado(s) na(s) planilha(s) acima . 6. CONTAS BANCÁRIAS: VSDATA FILIAL se li BANCO CNPJ AGÊNCIA C/C ITAÚ 07.268.152/0004-6 l 0548 78012- l BANCO DO BRASIL 07.268.152/0004-6 l 3406-l 5832-7 CAIXA 07.268.152/0004-6 l 4267 405224-0 ----- - e LO uo= RA E" ~~ A r= D'' D ~- =~''.~,~7 r~~ NUTANI>''~ ORACLE I Partner RedHat THALES V88AM').
annex_source_unit('doc_ocs_076_2023',2,'page_35',[35],'(41) 2118-7016 / 7035 41-i 0.4T.4 govern o@vsd a ta .com .b r / ■■■~@~vfJ.s~d!.çarrtQa_,_ç.c;;Jo2tmnJ.b~r MATRIZ - Visconde do F/io Branco, 13 l O - Curitiba/ PR DADOS DA EMPRESA: Dados para Correspondência (envio de contrato, atas, ofício, eimpenho): VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA Rua Visconde do Rio Branco, 13 l O - 5° Andar - Centro - CEP. 80.420-2 l O- Curitiba - PR. Setor de Licitaç ão . Tel.: (41) 2118-7035 - E-mail: g overno@vsdato.com.br IT AJAI-SC , 15 de MARÇO de 2023. Assinado de forma digita l por JULIO JULIO EDUARDO COSTA EDUARDO COSTA SANTOS · --■ SANTOS,:11 Dados: 2023.03 .1S 12:18:08 -03''00'' VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA CNP J 07.268.152/0004-6 l Julio Eduardo Costa Santos (RG ) (CPF (Presidente) Para sua referência, o Contra to de Licença IBM para códigos de máquina e ma is instruções são explicadas no link abaixo: https://public.dhe .ibm.com/systems/support/warranty/pdfs/machcode/Zl 25-5468-06 09-2015 pi BR.pdf ----- - e LO uo-= RA E" ~~ A r= D'' D ~- =~''.~,~7 r~~ NUTANI>''~ ORACLE I Partner RedHat THALES V88AM').
annex_source_unit('doc_ocs_076_2023',2,'page_36',[36],'(41) 2118-7016 / 7035 41-i 0.4T.4 govern o@vsd a ta .com .b r / ■■■1@0,1v~sd;;!iag_tJia1,_.cÇQorrm1_.bbrr MATRIZ - Visconde do F/io Branco, 13 l O - Curitiba/ PR DECLARAÇÃO DE INEXISTÊNCIA DE IMPEDIMENTOS DE PARTICIPAÇÃO E DE CONTRATAÇÃO Ao, BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES PREGÃO ELETRÔNICO Nº 002/2023 - BNDES A empresa VS DATA COMÉRCIO E DISTRIBUIÇÃO LTDA, inscrita no CNP J sob nº 07.268.152/0004-6 l , por intermédio de seu representante legal infra-assinado, DECLARA , sob as penalidades da lei, a inexistência de impedimentos normativos à participação em licitação e/ou contratação com o BNDES ou suas subsidiárias (BNDES Participações S/ A - BNDESPAR e a Agência Especial de Financiamento Industrial - FINAME) , dentre os quais os previstos no art. 38 da Lei nº 13.303/2016, no Decreto nº 7.203/2010, na Política para Transações com Partes Relacionadas das Empresas do Sistema BNDES (Resolução DIR nº 3.567 /2019 - BNDES, atuolizada pela Decisão C.A. nº 67 /2020 - BNDES) e na Política de Equidade de Gênero e Valorização da Diversidade do BNDES, comprometendo-se , inclusive , a manter a inexistência de impedimentos em relação às normas que venham a substituí-los, 1) No tocante à inexistência de impedimentos para participação e contratação, declara que: (i) Não está declarado inidôneo para licitar ou contratar com a União Federal, ou não está cumprindo penalidade de impedimento de licitar e contratar com a União Federal; (ii) Não está cumprindo penalidade de suspensão temporária de pairticipação em licitação e impedimento de contratar com o Sistema BNDES; (iii) Não está proibido de licitar e contratar com a Administração Pública, bem como de receber incentivos, subsídios, subvenções, doações ou empréstimos de pessoas jurídicas de direito público ou de pessoas jurídicas controladas pelo Poder Público; (iv) Não possui administrador, diretor ou sócio / titular detentor de mais de 5% (cinco por cento) do capital social que esteja enquadrado nas hipótesesNprevistas no artigo 38 da Lei nº 13.303/2016; (v) Não possui administrador ou sócio / titular com poder de direção que seja cônjuge, companheiro ou parente em linha reta ou colateral , por consanguinidade ou afinidade, até o terceiro grau, de detentor de cargo em comissão ou função de confiança lotado na área do BNDES responsável pela demanda ou contratação ou de autoridade a ele hierarquicamente superior; ----- - e LO uo= RA E" ~~ A r= D'' D ~- =~''.~,~7 r~~ NUTANI>''~ ORACLE I Partner RedHat THALES V88AM').
annex_source_unit('doc_ocs_076_2023',2,'page_37',[37],'(41) 2118-7016 / 7035 41-i 0.4T.4 governo@vsdata .com .br / li■■■~@~vfJ.s~d!.çarrtQa_,_ç.c;;Jo2tmnJ.b~r MATRIZ - Visconde do F/io Branco, 13 l O - Curitiba/ PR (vi) Não designará, para a execução dos serviços ora contratados , profissionais que sejam cônjuge , companheiro(a) ou parente, em linha reta ou colateral , por consanguinidade ou afinidade, até o terceiro grau, de empregado ou dirigente do Sistema IBNDES; e (vii) Não emprega menor de dezoito anos em trabalho noturno, perigoso ou insalubre e não emprega menor de dezesseis anos, salvo na condição de aprendiz a partir dos quatorze anos. 11) Quanto à Política para Transações com Partes Relacionadas (Res. DIR 3567 /2019 - BNDES), declara que: (i) Não possui em seus quadros de Administração , Diretoria, Conselho ou Acionista/Catista/Sócio, pessoa que seja Superintendente, Diretor ou membro de Órgão Estatutário no Sistema BNDES, ou em relação a qualquer destes, cônjuge, companheiro , parente, consonguíneo ou afim, até o 2° grau; e (ii) não é controlada por qualquer pessoa referida no inciso (i) acima; (iii) Se compromete a observar as regras dispostas na Política paro Transações com Partes Relacionadas do BNDES e a informar ao BNDES, a qualquer tempo , a alteração das condições declarodas no toconte aos impedimentos de participoção e contratação. 111) Em observâncio à Política de Equidade de Gênero e Valoriização da Diversidade do BNDES (Res. CA 08/2020) , declara que: (i) inexiste decisão administrativa fina l sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pela sociedade ou por seus dirigentes, que importem em discriminação de raça ou gênero, trabalho infantil ou trabalho escravo, e/ou de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, ou ainda, de outros que caracterizem assédio moral ou sexual, ou importem em crime contra o meio ambiente. ----- - e LO uo= RA E" ~~ A r= D'' D ~- =~''.~,~7 r~~ NUTANI>''~ ORACLE I Partner RedHat THALES V88AM').
annex_source_unit('doc_ocs_076_2023',2,'page_38',[38],'(41) 2118-7016 / 7035 41-i 0.4T.4 governo@vsdata .com .br / ■■■~@~vfJ.s~d!.çarrtQa_,_ç.c;;Jo2tmnJ.b~r MATRIZ - Visconde do F/io Branco, 13 l O - Curitiba/ PR IV) Declara, por fim, que: (i) Disporá, no momento da contratação, de todos os recursos humanos e operacionais necessários à execução do objeto contratado; (ii) se compromete a informar ao BNDES, a qualquer tempo, a olteração das condições declaradas acima; (iii) Está plenamente ciente do teor e da extensão desta declaração e que detém plenos poderes e informações para firmá-la. ltajaí/SC, 15 de março de 2023. JULIO EDUARDO Assin ado de forma digital por JULIO _ SANTa.l EDUARDO __ COSTA COSTA SANTOS: Dados: 2023.03.15 12:1 8:31 -03 ''00'' VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA CNP J 07.268.152/0004-6 l Julio Eduardo Costa Santos (RG ) (CPF (Presidente) ----- - e LO uo-= RA E" ~~ A r= D'' D ~- =~''.~,~7 r~~ NUTANI>''~ ORACLE I Partner RedHat THALES V88AM').
annex_document_status('contrato_ocs_076_2023',3,'contract_annex_document').
annex_source_unit('doc_ocs_076_2023',3,'page_39',[39],'Classificação: Documento Ostensivo (Lei n'' 13.303/2016) á1 BNDES Unidade Gestora : AJ 1/JULI C/GLI C3 ANEXO III - MATRIZ DE, RISCO 39').
annex_source_unit('doc_ocs_076_2023',3,'page_40',[40],'Classificação: Documento Ostensivo (Lei n'' 13.303/2016) á1 BNDES Unidade Gestora : AJ1 /JULI C/GLI C3 ANEXO Ili- MATRIZ DE RISCOS Categoria Descrição Consequência Medidas Alocação do Ris- Mitigadoras do Ris- co co Atraso na execução Período sem caber- Dili11ência da Contratada do objeto contratual tura dos serviços Contratada na por culpa da Contra- de suporte e atuali- execução con- tada. zação, aplicação tratual. de penalidades e contingenciamento do suporte por equipe interna do BNDES. Fatos retardadores ou Período sem caber- Planejamento Contratada impeditivos da execu- tura dos serviços empresarial. ção do Contrato pró- de suporte e atuali- prios do risco ordinário zação, aplicação Risco Atinente da atividade empresa- de penalidades e Ao Tempo da rial ou da execução. contingenciamento Execução do suporte por equipe interna do BNDES. Atraso na execução Período sem caber- Cumprimento BNDES do objeto contratual tura dos serviços pelo BNDES por culpa do BNDES. de suporte e atuali- das atividades zação e necessárias a contingenciamento regular execu- do suporte por ção contratual. equipe interna do BNDES. Fatos retardadores ou Aumento do custo Revisão de BNDES impeditivos da execu- do produto e/ou do preço. ção do Contrato que serviço. não estejam na sua álea ordinária, tais como fatos do prínci- pe, caso fortuito ou de força maior, bem co- mo o retardamento determinado pelo BNDES, que compro- vadamente repercuta no preço contratado, observada a disciplina contratual. Alteração de enqua- Aumento ou dimi- Planejamento Contratada dramento tributário , nuição do lucro da tributário. em razão do resultado Contratada. ou de mudança da atividade empresarial , Risco da Ati- bem como por erro da vidade Em- Contratada na avalia- presaria! ção da hipótese de incidência tributária. 40').
annex_source_unit('doc_ocs_076_2023',3,'page_41',[41],'Classificação: Documento Ostensivo (Lei n'' 13.303/2016) á1 BNDES Unidade Gestora : AJ 1/JULI C/GLI C3 Variação da inflação Aumento ou dimi- Previsão de Contratada nuição do custo do reajuste. produto e/ou do serviço. Impossibilidade insta- Problemas na ope- Mapeamento BNDES lação de atualização ração do software. de customiza- e/ou correção forneci- ções e plane- da nos termos dos jamento na im- serviços de suporte, plementa-ção em decorrência de de melhorias do customização realiza- software. Risco Técnico da pelo BNDES e/ou e/ou Operaci- terceiro a seu serviço anal Descontinuidade de Período sem cober- Comunicação Contratada serviço de atualização tura dos serviços com antece- e suporte pelo fabri- de suporte e atuali- ciência mínima cante para determina- zação associados estipulada nas da(s) ferramenta(s) . à(s) ferramenta(s) Especificações afetada( s) , Técnicas do contingenciamento Edital. Supres- do suporte por são de valor de equipe interna do cobrança ao BNDES, e cobran- BNDES refe- ça indevida ao rente aos servi- BNDES por servi- ços de atuali- ços não realizados. zação e suporte associados à( s) ferramenta( s) afetada(s) . Riscos Responsabilização do Geração de Ressarcimen- Contratada Trabalhista e BNDES por verbas custos to , Previdenciário trabalhistas e trabalhistas e/ou pela Contra- previdenciárias dos previdenciários tada, profissionais da para o BNDES , ou retenção Contratada alocados além de na execução do eventuais de objeto contratual. honorários pagamento e advocatícios , compensação multas e verbas com valores a esta devidos , sucumbenciais . da quantia despendido pe- lo BNDES. Responsabilização do Débito ou Ressarcimento, Contratada BNDES por crédito tributário pela Contrata- recolhimento indevido ou fiscal (não da, em valor menor ou tributário). ou retenção de maior que o pagamento e Risco Tributário necessário, ou ainda compensação e Fiscal (não de ausência de com valores a tributário) . recolhimento , quando esta devidos , devido, sem que haja da culpa do BNDES. quantia despendido pe- lo BNDES. 41').
annex_document_status('contrato_ocs_076_2023',4,'named_term_signature_not_confirmed').
annex_source_unit('doc_ocs_076_2023',4,'page_42',[42],'":"li BNDfS Classif icaçã o: Documento Ostensivo (Lei n'' 13.303/2016) ..... Unidade Gestora : AJ 1/JULI C/GLI C3 ANEXO IV - TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL 42').
annex_source_unit('doc_ocs_076_2023',4,'page_43',[43],'~~ .... BNDfS Classificação: Documento Ostensivo (Lei n'' 13.303/2016) Unidade Gestora : AJ1 /JULIC/GLIC3 ANEXO IV-TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL TERMO DE CONFIDENCIALIDADE PARA CONTRATOS ADMINISTRATIVOS VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES - Contrato OCS nº 076/2023, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES , que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; 43').
annex_source_unit('doc_ocs_076_2023',4,'page_44',[44],'~~ .... BNDfS Classificação: Documento Osten sivo (Lei n'' 13.303/2016) Unidade Gestora : AJ1 /JULIC/GLIC3 II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeirn, administrativa, contábil e jurídica; V. Dados pessoais, especialmente de pessoa natural, independentemente do objeto do contrato envolver ou não o processamento de tais dados nos termos da Lei Geral de Proteção de Dados; VI. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 076/2023. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 076/2023, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 076/2023, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu 44').
annex_source_unit('doc_ocs_076_2023',4,'page_45',[45],'~~ .... BNDfS Classificação: Documento Osten sivo (Lei n'' 13.303/2016) Unidade Gestora : AJ1 /JULIC/GLIC3 controle ou posse seja de seus empregados, prepostos, prestadores de serviço seJa de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 076/2023, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA OITAVA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissiornais Terceirizados, de cada 45').
annex_source_unit('doc_ocs_076_2023',4,'page_46',[46],'~~ .... BNDfS Classificação: Documento Ostensivo (Lei n'' 13.303/2016) Unidade Gestora: AJ1 /JULIC/GLIC3 integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 076/2023. DE ACORDO, RESPONSÁVEL 46').
annex_document_status('contrato_ocs_076_2023',5,'template_only').
annex_source_unit('doc_ocs_076_2023',5,'page_47',[47],'":"li BNDfS Classif icaçã o: Documento Ostensivo (Lei n'' 13.303/2016) ..... Unidade Gestora : AJ 1/JULI C/GLI C3 ANEXO V - TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS 47').
annex_source_unit('doc_ocs_076_2023',5,'page_48',[48],'Classificação: Documento Ostensivo (Lei n'' 13.303/2016) á~ BNDES Unidade Gestora : AJ1 /JULIC/GLIC3 ANEXO V - TERMO DE CONFIDENCIALIDADE PAR.A PROFISSIONAIS TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS (identificação -Nome e CPF) doravante designado simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES - Contrato OCS nº 076/2023, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO SISTEMA BNDES; 48').
annex_source_unit('doc_ocs_076_2023',5,'page_49',[49],'Classificação: Documento Osten sivo (Lei n'' 13.303/2016) á~ BNDES Unidade Gestora : AJ1 /JULIC/GLIC3 II. Documentos relativos a estratégias econômicas, financeiras , de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeúra, administrativa, contábil e jurídica; V. Dados pessoais, especialmente de pessoa natural identificada ou identificável; VI. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 076/2023. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 076/2023, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 076/2023, para imediata devolução às EMPRESAS DO SISTEMA BNDES , todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa ou 49').
annex_source_unit('doc_ocs_076_2023',5,'page_50',[50],'Classificação: Documento Osten sivo (Lei n'' 13.303/2016) á~ BNDES Unidade Gestora : AJ1 /JULIC/GLIC3 confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº 076/2023, e abrangem as informações presentes e futuras . DE ACORDO, Rio de Janeiro, __ de _ _ _ _ _ _ _ _ _ _ de 2023 . RESPONSAVEL 50').
document_unit_parent('c076_2023_norm_0001','c076_2023_main_00005').
contract_provenance('c076_2023_norm_0001','doc_ocs_076_2023',paragraphs([5])).
contract_provenance_page('c076_2023_norm_0001','doc_ocs_076_2023',pages([1])).
contract_clause('contrato_ocs_076_2023','c076_2023_norm_0001','CLÁUSULA PRIMEIRA - OBJETO','O presente Contrato tem por objeto a prestação de serviços de atualização e suporte técnico de software dos produtos que compõem a Plataforma de Integração fornecidos pela IBM , conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 002/2023 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e li deste Contrato.').
clause_of('c076_2023_norm_0001','contrato_ocs_076_2023').
contract_legal_relation('c076_2023_norm_0001','duty_to_act','c076_2023_provider','perform_contracted_service','none','general').
contract_action_target('c076_2023_norm_0001','perform_contracted_service','ibm_integration_platform_technical_support_and_software_updates').
action_type('perform_contracted_service').
action_label('perform_contracted_service','perform contracted service').
instance_of('c076_2023_lm_0001','duty_to_act').
instance_of('c076_2023_lm_0001','hsp_burden_or_lack').
legal_moment_source('c076_2023_lm_0001','c076_2023_norm_0001').
legal_moment_bearer('c076_2023_lm_0001','c076_2023_provider').
legal_moment_action('c076_2023_lm_0001','perform_contracted_service').
legal_moment_condition('c076_2023_lm_0001','none').
legal_moment_part_of_agreement('c076_2023_lm_0001','contrato_ocs_076_2023').
legal_relation_instance('c076_2023_norm_0001','duty_to_act','c076_2023_provider','perform_contracted_service').
document_unit_parent('c076_2023_norm_0002','c076_2023_main_00147').
contract_provenance('c076_2023_norm_0002','doc_ocs_076_2023',paragraphs([147])).
contract_provenance_page('c076_2023_norm_0002','doc_ocs_076_2023',pages([16])).
contract_clause('contrato_ocs_076_2023','c076_2023_norm_0002','CLÁUSULA DÉCIMA QUINTA - OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES: 1. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato; li. designar, como Gestor do Contrato, Carlos Roberto Marques Junior, que atualmente exerce a função de coordenador da ATI/DEGAT/GPLAT, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigaçôes assumidas; Ili. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, Frederico Henrique Bohm Argolo que atualmente exerce a função de gerente da ATI/DEGAT/GPLAT.').
clause_of('c076_2023_norm_0002','contrato_ocs_076_2023').
contract_legal_relation('c076_2023_norm_0002','right_to_action','c076_2023_customer','audit_contract_execution','none','general').
contract_action_target('c076_2023_norm_0002','audit_contract_execution','contract_execution').
action_type('audit_contract_execution').
action_label('audit_contract_execution','audit contract execution').
instance_of('c076_2023_lm_0002','right_to_action').
instance_of('c076_2023_lm_0002','sc_entitlement').
legal_moment_source('c076_2023_lm_0002','c076_2023_norm_0002').
legal_moment_bearer('c076_2023_lm_0002','c076_2023_customer').
legal_moment_action('c076_2023_lm_0002','audit_contract_execution').
legal_moment_condition('c076_2023_lm_0002','none').
legal_moment_part_of_agreement('c076_2023_lm_0002','contrato_ocs_076_2023').
legal_relation_instance('c076_2023_norm_0002','right_to_action','c076_2023_customer','audit_contract_execution').
document_unit_parent('c076_2023_norm_0003','c076_2023_main_00117').
contract_provenance('c076_2023_norm_0003','doc_ocs_076_2023',paragraphs([117])).
contract_provenance_page('c076_2023_norm_0003','doc_ocs_076_2023',pages([13])).
contract_clause('contrato_ocs_076_2023','c076_2023_norm_0003','CLÁUSULA DÉCIMA TERCEIRA - SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c076_2023_norm_0003','contrato_ocs_076_2023').
contract_legal_relation('c076_2023_norm_0003','duty_to_act','c076_2023_provider','comply_with_signed_confidentiality_term','none','general').
contract_action_target('c076_2023_norm_0003','comply_with_signed_confidentiality_term','representative_confidentiality_term').
action_type('comply_with_signed_confidentiality_term').
action_label('comply_with_signed_confidentiality_term','comply with signed confidentiality term').
instance_of('c076_2023_lm_0003','duty_to_act').
instance_of('c076_2023_lm_0003','hsp_burden_or_lack').
legal_moment_source('c076_2023_lm_0003','c076_2023_norm_0003').
legal_moment_bearer('c076_2023_lm_0003','c076_2023_provider').
legal_moment_action('c076_2023_lm_0003','comply_with_signed_confidentiality_term').
legal_moment_condition('c076_2023_lm_0003','none').
legal_moment_part_of_agreement('c076_2023_lm_0003','contrato_ocs_076_2023').
legal_relation_instance('c076_2023_norm_0003','duty_to_act','c076_2023_provider','comply_with_signed_confidentiality_term').
document_unit_parent('c076_2023_norm_0004','c076_2023_main_00099').
contract_provenance('c076_2023_norm_0004','doc_ocs_076_2023',paragraphs([99])).
contract_provenance_page('c076_2023_norm_0004','doc_ocs_076_2023',pages([11])).
contract_clause('contrato_ocs_076_2023','c076_2023_norm_0004','CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRATADO','XIV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
clause_of('c076_2023_norm_0004','contrato_ocs_076_2023').
contract_legal_relation('c076_2023_norm_0004','duty_to_act','c076_2023_provider','return_customer_resources','at_contract_end_if_provided','general').
contract_action_target('c076_2023_norm_0004','return_customer_resources','customer_resources').
action_type('return_customer_resources').
action_label('return_customer_resources','return customer resources').
instance_of('c076_2023_lm_0004','duty_to_act').
instance_of('c076_2023_lm_0004','hsp_burden_or_lack').
legal_moment_source('c076_2023_lm_0004','c076_2023_norm_0004').
legal_moment_bearer('c076_2023_lm_0004','c076_2023_provider').
legal_moment_action('c076_2023_lm_0004','return_customer_resources').
legal_moment_condition('c076_2023_lm_0004','at_contract_end_if_provided').
legal_moment_part_of_agreement('c076_2023_lm_0004','contrato_ocs_076_2023').
document_unit_parent('c076_2023_norm_0005','c076_2023_main_00099').
contract_provenance('c076_2023_norm_0005','doc_ocs_076_2023',paragraphs([99])).
contract_provenance_page('c076_2023_norm_0005','doc_ocs_076_2023',pages([11])).
contract_clause('contrato_ocs_076_2023','c076_2023_norm_0005','CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRATADO','XIV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
clause_of('c076_2023_norm_0005','contrato_ocs_076_2023').
contract_legal_relation('c076_2023_norm_0005','duty_to_act','c076_2023_provider','revoke_professional_access_profiles','at_contract_end_if_existing','general').
contract_action_target('c076_2023_norm_0005','revoke_professional_access_profiles','provider_staff_access_profiles').
action_type('revoke_professional_access_profiles').
action_label('revoke_professional_access_profiles','revoke professional access profiles').
instance_of('c076_2023_lm_0005','duty_to_act').
instance_of('c076_2023_lm_0005','hsp_burden_or_lack').
legal_moment_source('c076_2023_lm_0005','c076_2023_norm_0005').
legal_moment_bearer('c076_2023_lm_0005','c076_2023_provider').
legal_moment_action('c076_2023_lm_0005','revoke_professional_access_profiles').
legal_moment_condition('c076_2023_lm_0005','at_contract_end_if_existing').
legal_moment_part_of_agreement('c076_2023_lm_0005','contrato_ocs_076_2023').
document_unit_parent('c076_2023_norm_0006','c076_2023_main_00099').
contract_provenance('c076_2023_norm_0006','doc_ocs_076_2023',paragraphs([99])).
contract_provenance_page('c076_2023_norm_0006','doc_ocs_076_2023',pages([11])).
contract_clause('contrato_ocs_076_2023','c076_2023_norm_0006','CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRATADO','XIV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
clause_of('c076_2023_norm_0006','contrato_ocs_076_2023').
contract_legal_relation('c076_2023_norm_0006','duty_to_act','c076_2023_provider','delete_professional_mailboxes','at_contract_end_if_existing','general').
contract_action_target('c076_2023_norm_0006','delete_professional_mailboxes','provider_staff_mailboxes').
action_type('delete_professional_mailboxes').
action_label('delete_professional_mailboxes','delete professional mailboxes').
instance_of('c076_2023_lm_0006','duty_to_act').
instance_of('c076_2023_lm_0006','hsp_burden_or_lack').
legal_moment_source('c076_2023_lm_0006','c076_2023_norm_0006').
legal_moment_bearer('c076_2023_lm_0006','c076_2023_provider').
legal_moment_action('c076_2023_lm_0006','delete_professional_mailboxes').
legal_moment_condition('c076_2023_lm_0006','at_contract_end_if_existing').
legal_moment_part_of_agreement('c076_2023_lm_0006','contrato_ocs_076_2023').
document_unit_parent('c076_2023_norm_0007','c076_2023_main_00005').
contract_provenance('c076_2023_norm_0007','doc_ocs_076_2023',paragraphs([5])).
contract_provenance_page('c076_2023_norm_0007','doc_ocs_076_2023',pages([1])).
contract_clause('contrato_ocs_076_2023','c076_2023_norm_0007','CLÁUSULA PRIMEIRA - OBJETO','O presente Contrato tem por objeto a prestação de serviços de atualização e suporte técnico de software dos produtos que compõem a Plataforma de Integração fornecidos pela IBM , conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 002/2023 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e li deste Contrato.').
clause_of('c076_2023_norm_0007','contrato_ocs_076_2023').
contract_legal_relation('c076_2023_norm_0007','duty_to_act','c076_2023_provider','provide_technical_support','none','general').
contract_action_target('c076_2023_norm_0007','provide_technical_support','customer_systems').
action_type('provide_technical_support').
action_label('provide_technical_support','provide technical support').
instance_of('c076_2023_lm_0007','duty_to_act').
instance_of('c076_2023_lm_0007','hsp_burden_or_lack').
legal_moment_source('c076_2023_lm_0007','c076_2023_norm_0007').
legal_moment_bearer('c076_2023_lm_0007','c076_2023_provider').
legal_moment_action('c076_2023_lm_0007','provide_technical_support').
legal_moment_condition('c076_2023_lm_0007','none').
legal_moment_part_of_agreement('c076_2023_lm_0007','contrato_ocs_076_2023').
legal_relation_instance('c076_2023_norm_0007','duty_to_act','c076_2023_provider','provide_technical_support').
document_unit_parent('c076_2023_norm_0008','c076_2023_et_00021').
et_provenance('c076_2023_norm_0008','et_ocs_076_2023',paragraphs([21])).
et_provenance_page('c076_2023_norm_0008','et_ocs_076_2023',pages([24])).
et_clause_scope('c076_2023_norm_0008','general').
contract_clause('contrato_ocs_076_2023','c076_2023_norm_0008','ET 4.1','4.1. Os serviços de suporte técnico e manutenção envolverão todas as atividades neces- sárias para garantir a operação contínua dos produtos descritos pelo Item 1.2. Desta forma, farão parte do escopo das atividades de suporte:').
clause_of('c076_2023_norm_0008','contrato_ocs_076_2023').
et_legal_relation('c076_2023_norm_0008','duty_to_act','c076_2023_provider','provide_technical_support','none','general').
et_action_target('c076_2023_norm_0008','provide_technical_support','customer_systems').
instance_of('c076_2023_lm_0008','duty_to_act').
instance_of('c076_2023_lm_0008','hsp_burden_or_lack').
legal_moment_source('c076_2023_lm_0008','c076_2023_norm_0008').
legal_moment_bearer('c076_2023_lm_0008','c076_2023_provider').
legal_moment_action('c076_2023_lm_0008','provide_technical_support').
legal_moment_condition('c076_2023_lm_0008','none').
legal_moment_part_of_agreement('c076_2023_lm_0008','contrato_ocs_076_2023').
legal_relation_instance('c076_2023_norm_0008','duty_to_act','c076_2023_provider','provide_technical_support').
document_unit_parent('c076_2023_norm_0009','c076_2023_et_00023').
et_provenance('c076_2023_norm_0009','et_ocs_076_2023',paragraphs([23])).
et_provenance_page('c076_2023_norm_0009','et_ocs_076_2023',pages([24])).
et_clause_scope('c076_2023_norm_0009','general').
contract_clause('contrato_ocs_076_2023','c076_2023_norm_0009','ET 4.1.2','4.1.2. Resolução de problemas de desempenho da solução;').
clause_of('c076_2023_norm_0009','contrato_ocs_076_2023').
et_legal_relation('c076_2023_norm_0009','duty_to_act','c076_2023_provider','resolve_platform_performance_problems','none','general').
et_action_target('c076_2023_norm_0009','resolve_platform_performance_problems','customer_integration_platform').
action_type('resolve_platform_performance_problems').
action_label('resolve_platform_performance_problems','resolve platform performance problems').
instance_of('c076_2023_lm_0009','duty_to_act').
instance_of('c076_2023_lm_0009','hsp_burden_or_lack').
legal_moment_source('c076_2023_lm_0009','c076_2023_norm_0009').
legal_moment_bearer('c076_2023_lm_0009','c076_2023_provider').
legal_moment_action('c076_2023_lm_0009','resolve_platform_performance_problems').
legal_moment_condition('c076_2023_lm_0009','none').
legal_moment_part_of_agreement('c076_2023_lm_0009','contrato_ocs_076_2023').
legal_relation_instance('c076_2023_norm_0009','duty_to_act','c076_2023_provider','resolve_platform_performance_problems').
document_unit_parent('c076_2023_norm_0010','c076_2023_et_00024').
et_provenance('c076_2023_norm_0010','et_ocs_076_2023',paragraphs([24])).
et_provenance_page('c076_2023_norm_0010','et_ocs_076_2023',pages([24])).
et_clause_scope('c076_2023_norm_0010','general').
contract_clause('contrato_ocs_076_2023','c076_2023_norm_0010','ET 4.1.3','4.1 .3. Resolução de problemas da solução que limitem ou impeçam o desenvolvi- mento e/ou execução das aplicações do BNDES que façam uso efetivo das suas funcionalidades;').
clause_of('c076_2023_norm_0010','contrato_ocs_076_2023').
et_legal_relation('c076_2023_norm_0010','duty_to_act','c076_2023_provider','resolve_problems_limiting_application_development_or_execution','none','general').
et_action_target('c076_2023_norm_0010','resolve_problems_limiting_application_development_or_execution','customer_integration_platform').
action_type('resolve_problems_limiting_application_development_or_execution').
action_label('resolve_problems_limiting_application_development_or_execution','resolve problems limiting application development or execution').
instance_of('c076_2023_lm_0010','duty_to_act').
instance_of('c076_2023_lm_0010','hsp_burden_or_lack').
legal_moment_source('c076_2023_lm_0010','c076_2023_norm_0010').
legal_moment_bearer('c076_2023_lm_0010','c076_2023_provider').
legal_moment_action('c076_2023_lm_0010','resolve_problems_limiting_application_development_or_execution').
legal_moment_condition('c076_2023_lm_0010','none').
legal_moment_part_of_agreement('c076_2023_lm_0010','contrato_ocs_076_2023').
legal_relation_instance('c076_2023_norm_0010','duty_to_act','c076_2023_provider','resolve_problems_limiting_application_development_or_execution').
document_unit_parent('c076_2023_norm_0011','c076_2023_et_00026').
et_provenance('c076_2023_norm_0011','et_ocs_076_2023',paragraphs([26])).
et_provenance_page('c076_2023_norm_0011','et_ocs_076_2023',pages([24])).
et_clause_scope('c076_2023_norm_0011','general').
contract_clause('contrato_ocs_076_2023','c076_2023_norm_0011','ET 4.1.5','4.1 .5. Acesso às novas versões, atualizações e correções dos produtos IBM da so- lução, assim como suporte na implantação, caso solicitado.').
clause_of('c076_2023_norm_0011','contrato_ocs_076_2023').
et_legal_relation('c076_2023_norm_0011','duty_to_act','c076_2023_provider','provide_software_updates_and_support','none','general').
et_action_target('c076_2023_norm_0011','provide_software_updates_and_support','customer_software_platform').
action_type('provide_software_updates_and_support').
action_label('provide_software_updates_and_support','provide software updates and support').
instance_of('c076_2023_lm_0011','duty_to_act').
instance_of('c076_2023_lm_0011','hsp_burden_or_lack').
legal_moment_source('c076_2023_lm_0011','c076_2023_norm_0011').
legal_moment_bearer('c076_2023_lm_0011','c076_2023_provider').
legal_moment_action('c076_2023_lm_0011','provide_software_updates_and_support').
legal_moment_condition('c076_2023_lm_0011','none').
legal_moment_part_of_agreement('c076_2023_lm_0011','contrato_ocs_076_2023').
legal_relation_instance('c076_2023_norm_0011','duty_to_act','c076_2023_provider','provide_software_updates_and_support').
document_unit_parent('c076_2023_norm_0012','c076_2023_et_00026').
et_provenance('c076_2023_norm_0012','et_ocs_076_2023',paragraphs([26])).
et_provenance_page('c076_2023_norm_0012','et_ocs_076_2023',pages([24])).
et_clause_scope('c076_2023_norm_0012','general').
contract_clause('contrato_ocs_076_2023','c076_2023_norm_0012','ET 4.1.5','4.1 .5. Acesso às novas versões, atualizações e correções dos produtos IBM da so- lução, assim como suporte na implantação, caso solicitado.').
clause_of('c076_2023_norm_0012','contrato_ocs_076_2023').
et_legal_relation('c076_2023_norm_0012','duty_to_act','c076_2023_provider','assist_software_deployment','upon_customer_request','general').
et_action_target('c076_2023_norm_0012','assist_software_deployment','customer_integration_platform').
action_type('assist_software_deployment').
action_label('assist_software_deployment','assist software deployment').
instance_of('c076_2023_lm_0012','duty_to_act').
instance_of('c076_2023_lm_0012','hsp_burden_or_lack').
legal_moment_source('c076_2023_lm_0012','c076_2023_norm_0012').
legal_moment_bearer('c076_2023_lm_0012','c076_2023_provider').
legal_moment_action('c076_2023_lm_0012','assist_software_deployment').
legal_moment_condition('c076_2023_lm_0012','upon_customer_request').
legal_moment_part_of_agreement('c076_2023_lm_0012','contrato_ocs_076_2023').
document_unit_parent('c076_2023_norm_0013','c076_2023_et_00029').
et_provenance('c076_2023_norm_0013','et_ocs_076_2023',paragraphs([29])).
et_provenance_page('c076_2023_norm_0013','et_ocs_076_2023',pages([24])).
et_clause_scope('c076_2023_norm_0013','general').
contract_clause('contrato_ocs_076_2023','c076_2023_norm_0013','ET 4.4','4.4. O BNDES deverá ser comunicado de todas as vulnerabilidades críticas de segurança que venham a serem descobertas na solução implantada. A CONTRATADA terá até 2 (dois) dias úteis, a partir da data de anúncio da vulnerabilidade da solução, para realizar a comunicação. A comunicação se dará através de e-mail (ou ligação telefô- nica nos casos mais graves) para o Gestor do contrato e deverá conter o planeja- mento e ações para mitigar ou eliminar a vulnerabilidade . A comunicação deverá ocorrer no mesmo dia nos casos de falha de segurança grave e exploração em an- damento.').
clause_of('c076_2023_norm_0013','contrato_ocs_076_2023').
et_legal_relation('c076_2023_norm_0013','duty_to_act','c076_2023_provider','notify_customer_of_critical_vulnerabilities_and_mitigation_plan','if_critical_vulnerability_discovered','general').
et_action_target('c076_2023_norm_0013','notify_customer_of_critical_vulnerabilities_and_mitigation_plan','customer_integration_platform').
action_type('notify_customer_of_critical_vulnerabilities_and_mitigation_plan').
action_label('notify_customer_of_critical_vulnerabilities_and_mitigation_plan','notify customer of critical vulnerabilities and mitigation plan').
instance_of('c076_2023_lm_0013','duty_to_act').
instance_of('c076_2023_lm_0013','hsp_burden_or_lack').
legal_moment_source('c076_2023_lm_0013','c076_2023_norm_0013').
legal_moment_bearer('c076_2023_lm_0013','c076_2023_provider').
legal_moment_action('c076_2023_lm_0013','notify_customer_of_critical_vulnerabilities_and_mitigation_plan').
legal_moment_condition('c076_2023_lm_0013','if_critical_vulnerability_discovered').
legal_moment_part_of_agreement('c076_2023_lm_0013','contrato_ocs_076_2023').
document_unit_parent('c076_2023_norm_0014','c076_2023_et_00031').
et_provenance('c076_2023_norm_0014','et_ocs_076_2023',paragraphs([31])).
et_provenance_page('c076_2023_norm_0014','et_ocs_076_2023',pages([25])).
et_clause_scope('c076_2023_norm_0014','general').
contract_clause('contrato_ocs_076_2023','c076_2023_norm_0014','ET 4.5','4.5. O serviço de suporte deverá estar disponível para abertura e acompanhamento de chamados em tempo integral (24 horas por dia, sete dias por semana, todos os dias do ano, inclusive sábados, domingos e feriados), para todas as modalidades.').
clause_of('c076_2023_norm_0014','contrato_ocs_076_2023').
et_legal_relation('c076_2023_norm_0014','duty_to_act','c076_2023_provider','provide_24x7_ticket_opening_and_tracking','none','general').
et_action_target('c076_2023_norm_0014','provide_24x7_ticket_opening_and_tracking','customer_integration_platform').
action_type('provide_24x7_ticket_opening_and_tracking').
action_label('provide_24x7_ticket_opening_and_tracking','provide 24x7 ticket opening and tracking').
instance_of('c076_2023_lm_0014','duty_to_act').
instance_of('c076_2023_lm_0014','hsp_burden_or_lack').
legal_moment_source('c076_2023_lm_0014','c076_2023_norm_0014').
legal_moment_bearer('c076_2023_lm_0014','c076_2023_provider').
legal_moment_action('c076_2023_lm_0014','provide_24x7_ticket_opening_and_tracking').
legal_moment_condition('c076_2023_lm_0014','none').
legal_moment_part_of_agreement('c076_2023_lm_0014','contrato_ocs_076_2023').
legal_relation_instance('c076_2023_norm_0014','duty_to_act','c076_2023_provider','provide_24x7_ticket_opening_and_tracking').
document_unit_parent('c076_2023_norm_0015','c076_2023_et_00043').
et_provenance('c076_2023_norm_0015','et_ocs_076_2023',paragraphs([43])).
et_provenance_page('c076_2023_norm_0015','et_ocs_076_2023',pages([26])).
et_clause_scope('c076_2023_norm_0015','general').
contract_clause('contrato_ocs_076_2023','c076_2023_norm_0015','ET 4.14','4.14. Durante a vigência contratual todos os eventuais erros ou falhas identificadas como decorrentes do funcionamento dos produtos listados no Item 1.2 deverão ser corrigi- dos pela CONTRATADA sem ônus adicionais para o BNDES.').
clause_of('c076_2023_norm_0015','contrato_ocs_076_2023').
et_legal_relation('c076_2023_norm_0015','duty_to_act','c076_2023_provider','correct_identified_product_errors_and_failures','if_product_error_or_failure_identified','general').
et_action_target('c076_2023_norm_0015','correct_identified_product_errors_and_failures','customer_integration_platform').
action_type('correct_identified_product_errors_and_failures').
action_label('correct_identified_product_errors_and_failures','correct identified product errors and failures').
instance_of('c076_2023_lm_0015','duty_to_act').
instance_of('c076_2023_lm_0015','hsp_burden_or_lack').
legal_moment_source('c076_2023_lm_0015','c076_2023_norm_0015').
legal_moment_bearer('c076_2023_lm_0015','c076_2023_provider').
legal_moment_action('c076_2023_lm_0015','correct_identified_product_errors_and_failures').
legal_moment_condition('c076_2023_lm_0015','if_product_error_or_failure_identified').
legal_moment_part_of_agreement('c076_2023_lm_0015','contrato_ocs_076_2023').
document_unit_parent('c076_2023_norm_0016','c076_2023_et_00044').
et_provenance('c076_2023_norm_0016','et_ocs_076_2023',paragraphs([44])).
et_provenance_page('c076_2023_norm_0016','et_ocs_076_2023',pages([26])).
et_clause_scope('c076_2023_norm_0016','general').
contract_clause('contrato_ocs_076_2023','c076_2023_norm_0016','ET 4.15','4.15. Durante a vigência contratual, o BNDES terá direito a aplicar todas as atualizações de versão e release que forem lançadas nos softwares componentes dos produtos listados no Item 1.2, bem como a todo patch e hot fix que forem lançados.').
clause_of('c076_2023_norm_0016','contrato_ocs_076_2023').
et_legal_relation('c076_2023_norm_0016','right_to_action','c076_2023_customer','apply_software_updates_and_patches','none','general').
et_action_target('c076_2023_norm_0016','apply_software_updates_and_patches','customer_integration_platform').
action_type('apply_software_updates_and_patches').
action_label('apply_software_updates_and_patches','apply software updates and patches').
instance_of('c076_2023_lm_0016','right_to_action').
instance_of('c076_2023_lm_0016','sc_entitlement').
legal_moment_source('c076_2023_lm_0016','c076_2023_norm_0016').
legal_moment_bearer('c076_2023_lm_0016','c076_2023_customer').
legal_moment_action('c076_2023_lm_0016','apply_software_updates_and_patches').
legal_moment_condition('c076_2023_lm_0016','none').
legal_moment_part_of_agreement('c076_2023_lm_0016','contrato_ocs_076_2023').
legal_relation_instance('c076_2023_norm_0016','right_to_action','c076_2023_customer','apply_software_updates_and_patches').
document_unit_parent('c076_2023_norm_0017','c076_2023_et_00045').
et_provenance('c076_2023_norm_0017','et_ocs_076_2023',paragraphs([45])).
et_provenance_page('c076_2023_norm_0017','et_ocs_076_2023',pages([26])).
et_clause_scope('c076_2023_norm_0017','general').
contract_clause('contrato_ocs_076_2023','c076_2023_norm_0017','ET 4.16','4.16. As correções lançadas e seus roteiros de implantação deverão estar disponíveis ao BNDES para download, via Internet.').
clause_of('c076_2023_norm_0017','contrato_ocs_076_2023').
et_legal_relation('c076_2023_norm_0017','duty_to_act','c076_2023_provider','make_software_corrections_and_deployment_instructions_available','none','general').
et_action_target('c076_2023_norm_0017','make_software_corrections_and_deployment_instructions_available','customer_integration_platform').
action_type('make_software_corrections_and_deployment_instructions_available').
action_label('make_software_corrections_and_deployment_instructions_available','make software corrections and deployment instructions available').
instance_of('c076_2023_lm_0017','duty_to_act').
instance_of('c076_2023_lm_0017','hsp_burden_or_lack').
legal_moment_source('c076_2023_lm_0017','c076_2023_norm_0017').
legal_moment_bearer('c076_2023_lm_0017','c076_2023_provider').
legal_moment_action('c076_2023_lm_0017','make_software_corrections_and_deployment_instructions_available').
legal_moment_condition('c076_2023_lm_0017','none').
legal_moment_part_of_agreement('c076_2023_lm_0017','contrato_ocs_076_2023').
legal_relation_instance('c076_2023_norm_0017','duty_to_act','c076_2023_provider','make_software_corrections_and_deployment_instructions_available').
document_unit_parent('c076_2023_norm_0018','c076_2023_main_00161').
contract_provenance('c076_2023_norm_0018','doc_ocs_076_2023',paragraphs([161])).
contract_provenance_page('c076_2023_norm_0018','doc_ocs_076_2023',pages([17])).
contract_clause('contrato_ocs_076_2023','c076_2023_norm_0018','CLÁUSULA DÉCIMA SÉTIMA             CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
clause_of('c076_2023_norm_0018','contrato_ocs_076_2023').
contract_legal_relation('c076_2023_norm_0018','duty_to_omit','c076_2023_provider','subcontract_contracted_services','none','general').
contract_action_target('c076_2023_norm_0018','subcontract_contracted_services','contracted_services').
action_type('subcontract_contracted_services').
action_label('subcontract_contracted_services','subcontract contracted services').
instance_of('c076_2023_lm_0018','duty_to_omit').
instance_of('c076_2023_lm_0018','hsp_burden_or_lack').
legal_moment_source('c076_2023_lm_0018','c076_2023_norm_0018').
legal_moment_bearer('c076_2023_lm_0018','c076_2023_provider').
legal_moment_action('c076_2023_lm_0018','subcontract_contracted_services').
legal_moment_condition('c076_2023_lm_0018','none').
legal_moment_part_of_agreement('c076_2023_lm_0018','contrato_ocs_076_2023').
legal_relation_instance('c076_2023_norm_0018','duty_to_omit','c076_2023_provider','subcontract_contracted_services').
contract_risk_allocation('contrato_ocs_076_2023','risk_076_2023_001','Risco Atinente ao Tempo da Execução','Atraso na execução do objeto contratual por culpa da Contra- tada.','Período sem caber- tura dos serviços de suporte e atuali- zação, aplicação de penalidades e contingenciamento do suporte por equipe interna do BNDES.','Dili11ência da Contratada na execução con- tratual.','Contratada').
contract_risk_allocation_source('risk_076_2023_001','doc_ocs_076_2023',40,102).
contract_risk_allocation('contrato_ocs_076_2023','risk_076_2023_002','Risco Atinente ao Tempo da Execução','Fatos retardadores ou impeditivos da execu- ção do Contrato pró- prios do risco ordinário da atividade empresa- rial ou da execução.','Período sem caber- tura dos serviços de suporte e atuali- zação, aplicação de penalidades e contingenciamento do suporte por equipe interna do BNDES.','Planejamento empresarial.','Contratada').
contract_risk_allocation_source('risk_076_2023_002','doc_ocs_076_2023',40,103).
contract_risk_allocation('contrato_ocs_076_2023','risk_076_2023_003','Risco Atinente ao Tempo da Execução','Atraso na execução do objeto contratual por culpa do BNDES.','Período sem caber- tura dos serviços de suporte e atuali- zação e contingenciamento do suporte por equipe interna do BNDES.','Cumprimento pelo BNDES das atividades necessárias a regular execu- ção contratual.','BNDES').
contract_risk_allocation_source('risk_076_2023_003','doc_ocs_076_2023',40,104).
contract_risk_allocation('contrato_ocs_076_2023','risk_076_2023_004','Risco Atinente ao Tempo da Execução','Fatos retardadores ou impeditivos da execu- ção do Contrato que não estejam na sua álea ordinária, tais como fatos do prínci- pe, caso fortuito ou de força maior, bem co- mo o retardamento determinado pelo BNDES, que compro- vadamente repercuta no preço contratado, observada a disciplina contratual.','Aumento do custo do produto e/ou do serviço.','Revisão de preço.','BNDES').
contract_risk_allocation_source('risk_076_2023_004','doc_ocs_076_2023',40,105).
contract_risk_allocation('contrato_ocs_076_2023','risk_076_2023_005','Risco da Atividade Empresarial','Alteração de enqua- dramento tributário, em razão do resultado ou de mudança da atividade empresarial, bem como por erro da Contratada na avalia- ção da hipótese de incidência tributária.','Aumento ou dimi- nuição do lucro da Contratada.','Planejamento tributário.','Contratada').
contract_risk_allocation_source('risk_076_2023_005','doc_ocs_076_2023',40,106).
contract_risk_allocation('contrato_ocs_076_2023','risk_076_2023_006','Risco da Atividade Empresarial','Variação da inflação','Aumento ou dimi- nuição do custo do produto e/ou do serviço.','Previsão de reajuste.','Contratada').
contract_risk_allocation_source('risk_076_2023_006','doc_ocs_076_2023',41,101).
contract_risk_allocation('contrato_ocs_076_2023','risk_076_2023_007','Risco Técnico e/ou Operacional','Impossibilidade insta- lação de atualização e/ou correção forneci- da nos termos dos serviços de suporte, em decorrência de customização realiza- da pelo BNDES e/ou terceiro a seu serviço','Problemas na ope- ração do software.','Mapeamento de customiza- ções e plane- jamento na im- plementa-ção de melhorias do software.','BNDES').
contract_risk_allocation_source('risk_076_2023_007','doc_ocs_076_2023',41,102).
contract_risk_allocation('contrato_ocs_076_2023','risk_076_2023_008','Risco Técnico e/ou Operacional','Descontinuidade de serviço de atualização e suporte pelo fabri- cante para determina- da(s) ferramenta(s).','Período sem cober- tura dos serviços de suporte e atuali- zação associados à(s) ferramenta(s) afetada( s), contingenciamento do suporte por equipe interna do BNDES, e cobran- ça indevida ao BNDES por servi- ços não realizados.','Comunicação com antece- ciência mínima estipulada nas Especificações Técnicas do Edital. Supres- são de valor de cobrança ao BNDES refe- rente aos servi- ços de atuali- zação e suporte associados à( s) ferramenta( s) afetada(s).','Contratada').
contract_risk_allocation_source('risk_076_2023_008','doc_ocs_076_2023',41,103).
contract_risk_allocation('contrato_ocs_076_2023','risk_076_2023_009','Riscos Trabalhista e Previdenciário','Responsabilização do BNDES por verbas trabalhistas e previdenciárias dos profissionais da Contratada alocados na execução do objeto contratual.','Geração de custos trabalhistas e/ou previdenciários para o BNDES, além de eventuais honorários advocatícios, multas e verbas sucumbenciais.','Ressarcimen- to, pela Contra- tada, ou retenção de pagamento e compensação com valores a esta devidos, da quantia despendido pe- lo BNDES.','Contratada').
contract_risk_allocation_source('risk_076_2023_009','doc_ocs_076_2023',41,104).
contract_risk_allocation('contrato_ocs_076_2023','risk_076_2023_010','Risco Tributário e Fiscal (não tributário)','Responsabilização do BNDES por recolhimento indevido em valor menor ou maior que o necessário, ou ainda de ausência de recolhimento, quando devido, sem que haja culpa do BNDES.','Débito ou crédito tributário ou fiscal (não tributário).','Ressarcimento, pela Contrata- da, ou retenção de pagamento e compensação com valores a esta devidos, da quantia despendido pe- lo BNDES.','Contratada').
contract_risk_allocation_source('risk_076_2023_010','doc_ocs_076_2023',41,105).
