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

% === ABox: OCS 150/2020 ===
% Fonte exclusiva: documento contratual e seus anexos; TBox congelada.
% Transcrição normalizada; OCR identificado por página. Posições reificadas selecionadas, não exaustivas.
onboarding_ontology('KOA_Service_Contract_TBox.pl','e2db51bbfa979f503f3566069a1d5c7614b84c4bb88cb116a30b46b8550f9e21').
onboarding_source('doc_ocs_150_2020','Contrato_OCS_150_2020.pdf','b8b646af87b63ad4b874166e5af27608a433398ff81af311c4222788c830c0b5',40).
fkm_document_for_contract('doc_ocs_150_2020','contrato_ocs_150_2020').
source_page('doc_ocs_150_2020',1,'Classificação: Documento Ostensivo (conforme Lei 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 OCS nº 150/2020 Contrato SRM nº 4400004294 CONTRATO OCS Nº 150/2020 CONTRATO SAP Nº 4400004294 CONTRATO DE PRESTAÇÃO DE SERVIÇO QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E BRQ SOLUÇÕES EM INFORMÁTICA S.A., NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília – DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n.° 100, CEP 20031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n.° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e BRQ SOLUÇÕES EM INFORMÁTICA S.A., com sede em Av. Copacabana nº 238 - CJ 2003 - Empresarial 18 do Forte - Barueri/SP, CEP 06465-903, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 36.542.025/0001-64, doravante denominada simplesmente CONTRATADA, neste ato representada na forma de seus atos constitutivos, em conformidade com o procedimento de Pregão Eletrônico nº 21/2020, autorizado em 29/05/2020, por intermédio IP ATI//DESET nº 014/2020, de 22/05/2020, conforme previsão orçamentária sob rubrica n° 3101700020, centro de custo nº BN00004000-CCTI1, observado o disposto na Lei nº 13.303/2016 e no Regulamento de Formalização, Execução e Fiscalização dos Contratos Administrativos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes: CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto a contratação de subscrição de serviços de atualização e suporte do sistema operacional Red Hat Enterprise Linux with Smart Management, conforme especificações constantes do Termo de Referência e da Proposta apresentada pela CONTRATADA, respectivamente, Anexos I e II deste Contrato. CLÁUSULA SEGUNDA – VIGÊNCIA O presente Contrato terá duração de 24 (vinte e quatro) meses, a contar da data de sua assinatura, podendo ser prorrogado, mediante aditivo contratual, por períodos sucessivos, até o limite total de 60 (sessenta) meses. 1 Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
source_page('doc_ocs_150_2020',2,'Classificação: Documento Ostensivo (conforme Lei 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 OCS nº 150/2020 Contrato SRM nº 4400004294 Parágrafo Primeiro Até 90 (noventa) dias antes do término de cada período de vigência contratual, cabe ao CONTRATADO comunicar ao Gestor do Contrato, por escrito, o seu propósito de não prorrogar a vigência por um novo período, sob pena de se presumir a sua anuência em celebrar o aditivo de prorrogação. Parágrafo Segundo Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato. CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO A execução do serviço respeitará as especificações constantes da Proposta apresentada pela CONTRATADA e do Termo de Referência, respectivamente, Anexos II e I deste Contrato. CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO O serviço contratado deverá ser executado de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, segundo as metas de nível de serviço descritas no Termo de Referência (Anexo I deste Contrato). Parágrafo Único O descumprimento de qualquer meta de nível de serviço pactuada acarretará a aplicação de índice de redução do preço previsto no Termo de Referência, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis. CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO O BNDES efetuará o recebimento do objeto, através do Gestor, mencionado na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Termo de Referência (Anexo I deste Contrato). CLÁUSULA SEXTA – PREÇO O BNDES pagará à CONTRATADA, pela execução do objeto contratado, o valor de até R$ R$ 1.975.247,04 (um milhão, novecentos e setenta e cinco mil, duzentos e quarenta e sete reais e quatro centavos reais), conforme Proposta apresentada (Anexo II deste Contrato), 2 Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
source_page('doc_ocs_150_2020',3,'Classificação: Documento Ostensivo (conforme Lei 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 OCS nº 150/2020 Contrato SRM nº 4400004294 observado o disposto na Cláusula de Pagamento deste Instrumento, e a seguinte composição: Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato. Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis. Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização à CONTRATADA. Parágrafo Quarto A CONTRATADA deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua Proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua Proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato. CLÁUSULA SÉTIMA – PAGAMENTO O BNDES efetuará o pagamento referente ao objeto deste Contrato, mensalmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (como nota fiscal, fatura, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações 3 Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
source_page('doc_ocs_150_2020',4,'Classificação: Documento Ostensivo (conforme Lei 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 OCS nº 150/2020 Contrato SRM nº 4400004294 contratuais assumidas pela CONTRATADA, observado o disposto no Termo de Referência (Anexo I deste Contrato). Parágrafo Primeiro Para toda efetivação de pagamento, a CONTRATADA deverá encaminhar 1 (uma) via do documento fiscal ou equivalente legal à caixa de e-mail nfe@bndes.gov.br, ou, quando emitido em papel, ao Protocolo do Edifício de Serviços do BNDES no Rio de Janeiro – EDSERJ, localizado na Avenida República do Chile nº 100, Térreo, Centro, Rio de Janeiro, CEP 20031-917, no período compreendido entre 10h e 18h. Parágrafo Segundo O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações: I. número da Ordem de Compra/Serviço – OCS; II. número SAP do Contrato; III. descrição detalhada do objeto executado e dos respectivos valores; IV. período de referência da execução do objeto; V. nome e número do CNPJ da CONTRATADA, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso; VI. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal; VII. nome e número do banco e da agência, bem como o número da conta corrente da CONTRATADA, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores; VIII. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES; IX. CNPJ do tomador do serviço: 33.657.248/0001-89; X. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso; XI. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento, bem como o código fiscal de operações e prestações (CFOP), se for o caso; e XII. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP). Parágrafo Terceiro Ao documento fiscal ou equivalente legal, deverão ser anexados: I. certidões de regularidade fiscal exigidas na fase de habilitação; II. comprovante de que a CONTRATADA é optante do Simples Nacional, se for o caso; 4 Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
source_page('doc_ocs_150_2020',5,'Classificação: Documento Ostensivo (conforme Lei 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 OCS nº 150/2020 Contrato SRM nº 4400004294 III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado; e V. comprovante de que a CONTRATADA recolheu para o Regime Geral de Previdência Social, no mês respectivo, sobre o limite máximo do salário-de- contribuição ou em valor inferior, se for o caso. Parágrafo Quarto Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal à CONTRATADA ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que esta providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES. Parágrafo Quinto Os pagamentos a serem efetuados em favor da CONTRATADA estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pela CONTRATADA. Parágrafo Sexto Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pela CONTRATADA. Parágrafo Sétimo Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível à CONTRATADA, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação. CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e a CONTRATADA têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços. Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 29/06/2020, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do 5 Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
source_page('doc_ocs_150_2020',6,'Classificação: Documento Ostensivo (conforme Lei 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 OCS nº 150/2020 Contrato SRM nº 4400004294 fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento. Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte: I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador; II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado. Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES. Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que: I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do 6 Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
source_page('doc_ocs_150_2020',7,'Classificação: Documento Ostensivo (conforme Lei 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 OCS nº 150/2020 Contrato SRM nº 4400004294 fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços; II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços; III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão. Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico-financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este: I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior. Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo. CLÁUSULA NONA – MATRIZ DE RISCOS O BNDES e a CONTRATADA, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato. 7 Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
source_page('doc_ocs_150_2020',8,'Classificação: Documento Ostensivo (conforme Lei 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 OCS nº 150/2020 Contrato SRM nº 4400004294 Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato. Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade da CONTRATADA. CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL A CONTRATADA prestará garantia contratual, no prazo de até 10 (dez) dias úteis, contados da convocação, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para a sua aceitação estipuladas nos incisos abaixo, no valor de R$ 98.762,35 (noventa e oito mil, setecentos e sessenta e dois reais e trinta e cinco centavos), correspondente a 5% (cinco por cento) do valor do presente Contrato, que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais. I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas por este; II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: 1. responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas à CONTRATADA; 2. vigência pelo prazo contratual; 3. prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento da CONTRATADA - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes. III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente: 1. renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; 2. vigência pelo prazo contratual; 8 Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
source_page('doc_ocs_150_2020',9,'Classificação: Documento Ostensivo (conforme Lei 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 OCS nº 150/2020 Contrato SRM nº 4400004294 3. prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento da CONTRATADA - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes. Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pela CONTRATADA durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES. Parágrafo Segundo Em caso de alteração do valor contratual, utilização total ou parcial da garantia pelo BNDES, ou em situações outras que impliquem em perda ou insuficiência da garantia, a CONTRATADA deverá providenciar a complementação ou substituição da garantia prestada no prazo determinado pelo BNDES ou pactuado em aditivo ou em apostilamento, observadas as condições originais para aceitação da garantia estipuladas nesta Cláusula. Parágrafo Terceiro Nos demais casos de alteração do Contrato, sempre que o mesmo for garantido por fiança bancária ou seguro garantia, a CONTRATADA deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe à CONTRATADA obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES. CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DA CONTRATADA Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações da CONTRATADA: I. manter durante a vigência deste Contrato todas as condições de habilitação e qualificação exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES; II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES; III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados; IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização 9 Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
source_page('doc_ocs_150_2020',10,'Classificação: Documento Ostensivo (conforme Lei 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 OCS nº 150/2020 Contrato SRM nº 4400004294 ou pelo acompanhamento da execução por parte do Gestor do Contrato; V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir da CONTRATADA a comprovação de sua regularidade; VI. providenciar, perante a Receita Federal do Brasil – RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se a CONTRATADA, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das exceções previstas no artigo 17 da Lei Complementar nº 123/2006; VII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato; VIII. obedecer às instruções e aos procedimentos estabelecidos pelo BNDES para a adequada execução do Contrato; IX. designar 1 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor da CONTRATADA, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento; X. permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017; XI. garantir que o objeto do Contrato não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo a CONTRATADA ser instada a intervir no processo; XII. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES; e XIII. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência do CONTRATO. CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DA CONTRATADA E DO BNDES A CONTRATADA e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta em preceitos éticos e, em especial, na sua responsabilidade socioambiental. 10 Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
source_page('doc_ocs_150_2020',11,'Classificação: Documento Ostensivo (conforme Lei 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 OCS nº 150/2020 Contrato SRM nº 4400004294 Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, a CONTRATADA obriga-se, inclusive, a: I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo; II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato; III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau; IV. observar o Código de Ética do Sistema BNDES vigente ao tempo da contratação, bem como a Política de Conduta e Integridade no âmbito das licitações e contratos administrativos e a Política Corporativa Anticorrupção do Sistema BNDES, assegurando-se de que seus representantes, administradores e todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios neles constantes; e V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição. Parágrafo Segundo O BNDES recomenda, à CONTRATADA, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção. Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete à CONTRATADA afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé. Parágrafo Quarto A CONTRATADA declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política de Conduta e Integridade no âmbito das licitações e contratos administrativos e da Política Corporativa Anticorrupção do Sistema BNDES, que poderão 11 Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
source_page('doc_ocs_150_2020',12,'Classificação: Documento Ostensivo (conforme Lei 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 OCS nº 150/2020 Contrato SRM nº 4400004294 ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato. Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307). CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES Cabe à CONTRATADA cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação do serviço: I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações; II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito; III. sempre que tiver acesso às informações mencionadas no Inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação do serviço objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação; IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato; V. apresentar, antes do início da prestação do serviço, Termos de Confidencialidade, conforme modelo anexo a este Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e 12 Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
source_page('doc_ocs_150_2020',13,'Classificação: Documento Ostensivo (conforme Lei 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 OCS nº 150/2020 Contrato SRM nº 4400004294 VI. observar o disposto no Termo de Confidencialidade assinado por seus representantes legais, anexo a este Contrato. CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis, vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES: I. realizar os pagamentos devidos à CONTRATADA, nas condições estabelecidas neste Contrato; II. designar, como Gestor do Contrato, Felipe Curty do Rego Pinto, que atualmente exerce a função de Coordenador de Serviços da ATI/DESET/GPRO, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução do serviço, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas; III. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita à CONTRATADA; IV. fornecer à CONTRATADA, quando solicitado ao Gestor do Contrato, cópia do Código de Ética do Sistema BNDES, da Política de Conduta e Integridade no âmbito das licitações e contratos administrativos, da Política Corporativa Anticorrupção do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES; V. colocar à disposição da CONTRATADA todas as informações necessárias à perfeita execução do serviço objeto deste Contrato; e VI. comunicar à CONTRATADA, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares da CONTRATADA, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato. CLÁUSULA DÉCIMA QUINTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte da CONTRATADA, de qualquer título de crédito em razão do mesmo. 13 Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
source_page('doc_ocs_150_2020',14,'Classificação: Documento Ostensivo (conforme Lei 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 OCS nº 150/2020 Contrato SRM nº 4400004294 Parágrafo Primeiro É vedada a sucessão contratual, salvo nas hipóteses em que a CONTRATADA realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos: I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e II. manutenção de todas as condições contratuais e requisitos de habilitação originais, previstos no Edital. Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes. Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato. CLÁUSULA DÉCIMA SEXTA – PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, a CONTRATADA ficará sujeita às seguintes penalidades: I. advertência; II. multa: a) de 1%, para o caso de ajuste de pagamento ultrapassar o limite do item 6.1.4 das Especificações Técnicas (Anexo I do Edital), por hora de atraso até o limite de 30% do valor global do contrato; b) de até 10 % (dez por cento), incidente sobre o valor total do Contrato, em virtude de qualquer descumprimento contratual não previsto na alínea anterior, apurada de acordo com a gravidade da infração; e III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. Parágrafo Primeiro As penalidades indicadas nesta Cláusula somente poderão ser aplicadas após procedimento administrativo, e desde que assegurados o contraditório e a ampla defesa, facultada à CONTRATADA a defesa prévia, no prazo de 10 (dez) dias úteis. 14 Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
source_page('doc_ocs_150_2020',15,'Classificação: Documento Ostensivo (conforme Lei 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 OCS nº 150/2020 Contrato SRM nº 4400004294 Parágrafo Segundo Contra a decisão de aplicação de penalidade, a CONTRATADA poderá interpor o recurso cabível, na forma e no prazo previstos no Regulamento de Formalização, Execução e Fiscalização de Contratos Administrativos do Sistema BNDES. Parágrafo Terceiro A imposição de sanção prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato. Parágrafo Quarto A multa prevista nesta Cláusula poderá ser aplicada juntamente com as demais penalidades. Parágrafo Quinto A multa aplicada à CONTRATADA e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ela devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos. Parágrafo Sexto No caso de uso indevido de informações sigilosas, observar-se-ão, no que couber, os termos da Lei nº 12.527/2011 e do Decreto nº 7.724/2012. Parágrafo Sétimo No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se-ão os termos da Lei nº 12.846/2013. Parágrafo Oitavo A sanção prevista no Inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que: I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos; II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação; III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados. CLÁUSULA DÉCIMA SÉTIMA – ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que: 15 Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
source_page('doc_ocs_150_2020',16,'Classificação: Documento Ostensivo (conforme Lei 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 OCS nº 150/2020 Contrato SRM nº 4400004294 I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato). Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar. Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente. Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento e os pequenos ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato, que poderão ser formalizados por meio epistolar. CLÁUSULA DÉCIMA OITAVA – EXTINÇÃO DO CONTRATO O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, convencionando-se, ainda, que é cabível a sua resolução: I. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos; II. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais; III. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo; IV. quando for decretada a falência da CONTRATADA; V. caso a CONTRATADA perca uma das condições de habilitação exigidas quando da contratação; VI. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação; 16 Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
source_page('doc_ocs_150_2020',17,'Classificação: Documento Ostensivo (conforme Lei 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 OCS nº 150/2020 Contrato SRM nº 4400004294 VII. caso a CONTRATADA seja declarada inidônea pela União, por Estado ou pelo Distrito Federal; VIII. em função da suspensão do direito de a CONTRATADA licitar ou contratar com o BNDES; IX. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei n.º 12.846/2013, cometido pela CONTRATADA no processo de contratação ou por ocasião da execução contratual; X. em razão da dissolução da CONTRATADA; e XI. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato. Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias. Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato e oportunidade de defesa, dispensada a necessidade de interpelação judicial. CLÁUSULA DÉCIMA NONA – DISPOSIÇÕES FINAIS Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto. Parágrafo Primeiro Integram este Contrato, o Termo de Referência, a Proposta da CONTRATADA, a Matriz de Riscos, e os Termos de Confidencialidade, respectivamente, Anexos I, II, III e IV ao presente Instrumento, no que com este não colidir, bem como com as disposições legais aplicáveis, observando-se que, ocorrendo conflitos de interpretação entre as disposições contratuais e de seus anexos, prevalecerá o disposto no Contrato e na legislação em vigor. Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo. CLÁUSULA VIGÉSIMA – FORO É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. 17 Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
source_page('doc_ocs_150_2020',18,'Classificação: Documento Ostensivo (conforme Lei 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 OCS nº 150/2020 Contrato SRM nº 4400004294 As folhas deste Contrato são conferidas por Marcio Oliveira da Rocha, advogado do BNDES, apenas para a conferência de sua redação, por autorização do representante legal que o assina. E, por estarem assim justos e contratados, firmam o presente Instrumento, redigido em 2 (duas) vias de igual teor e forma, para um só efeito, juntamente com as testemunhas abaixo. As partes consideram, para todos os efeitos, a data da última assinatura, como a da formalização jurídica deste instrumento. Rio de Janeiro, ____ de Julho de 2020. Assinado de forma digital Assinado de forma digital por FERNANDO PASSERI por FERNANDO PASSERI HERILMAR HERILMAR POMPERMAYER LAVRADO:00486757 LAVRADO:00486757765 POMPERMAYER FREIRE:00181257785 Dados: 2020.07.16 13:05:39 Dados: 2020.07.09 09:42:34 765 -03''00'' FREIRE:00181257785 -03''00'' __________________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES ANDREA RIBEIRO Assinado de forma digital por ANDREA RIBEIRO QUADROS:83919635787 QUADROS:83919635787 Dados: 2020.07.08 12:56:58 -03''00'' __________________________________________________________________________ BRQ SOLUÇÕES EM INFORMÁTICA S.A. Testemunhas: _________________________________ _________________________________ Nome/CPF: Nome/CPF: 18 Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
source_page('doc_ocs_150_2020',19,'Classificação: Documento Ostensivo (conforme Lei 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 OCS nº 150/2020 Contrato SRM nº 4400004294 CONTRATO Nº 150/2020 ANEXO I – TERMO DE REFERÊNCIA 1. OBJETO 1.1. Contratação de serviços de subscrições de serviços de atualização e suporte do sistema operacional Red Hat Enterprise Linux with Smart Management, nas quantidades e especificações descritas na tabela a seguir: Item Código Tipo de Subscrição Tipo de Resilient Qtd Suporte Storage RH00021F3 Virtual Datacenter Premium Sim 28 RH00006F3 Virtual Datacenter Premium Não 10 RH00022F3 Virtual Datacenter Standard Sim 10 RH00007F3 Virtual Datacenter Standard Não 4 RH00008F3 Physical/Virtual Nodes Premium Não 36 RH00009F3 Physical/Virtual Nodes Standard Não 6 2. DESCRIÇÃO DO OBJETO 2.1 Subscrições 2.1.1 As subscrições de serviços de atualização e suporte devem contar com recurso Smart Management, o qual deve permitir o gerenciamento dos servidores físicos licenciados além de todas as máquinas virtuais hospedadas nestes servidores. Essas subscrições também devem contemplar as ferramentas de gerenciamento Red Hat Satellite e Red Hat Insights. 19 Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
source_page('doc_ocs_150_2020',20,'Classificação: Documento Ostensivo (conforme Lei 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 OCS nº 150/2020 Contrato SRM nº 4400004294 2.1.2 O Red Hat Satellite deve permitir o gerenciamento de quantidade ilimitada de servidores físicos e virtuais, inclusive aqueles com sistemas operacionais compatíveis que não requerem subscrição de serviços de atualização e suporte, por exemplo, servidores com sistema operacional CentOS. 2.1.3 As subscrições de serviços de atualização e suporte do tipo Virtual Datacenter devem permitir a execução e licenciamento de quantidade ilimitada de servidores virtuais nos servidores físicos subscritos, observando que: 2.1.3.1 Cada subscrição deve permitir, no mínimo, o correto licenciamento de até dois processadores de um servidor físico (socket-pair), independentemente do número de núcleos (cores), quantidade de memória RAM, número de placas de rede e espaço de armazenamento. 2.1.4 As subscrições de serviços de atualização e suporte do tipo Physical/Virtual Nodes devem permitir a execução de um servidor virtual ou um servidor físico, observando que: 2.1.4.1 No caso da subscrição de servidores virtuais, cada subscrição deve permitir, no mínimo, o correto licenciamento de dois servidores virtuais, independentemente do servidor físico, número de processadores, número de núcleos (cores), quantidade de memória RAM, número de placas de rede e espaço de armazenamento; 2.1.4.2 No caso da subscrição de servidores físicos, cada subscrição deve permitir, no mínimo, o correto licenciamento de até dois processadores (socket-pair), independentemente do número de núcleos (cores), quantidade de memória RAM, número de placas de rede e espaço de armazenamento; e 2.1.4.3 As subscrições devem ser elegíveis para o uso em Nuvem. 2.1.5 As subscrições com suporte Premium ou Standard devem permitir o uso das mesmas funcionalidades, diferenciando-se apenas pelos horários de atendimento e níveis de serviços descritos, respectivamente, na Subseção 0 e Seção 4. 2.1.6 As subscrições com Resilient Storage devem permitir a configuração de cluster para garantir redundância e alta disponibilidade dos servidores. Todos os servidores virtuais hospedados em servidores com essa subscrição devem contar com os complementos Resilient Storage e High Availability. 2.1.7 A CONTRATADA deve disponibilizar ao BNDES acesso ao site oficial da Red Hat para download das versões do sistema operacional Red Hat Enterprise Linux, pacotes, atualizações e documentação, bem como o registro de atendimentos, gerenciamento das subscrições contratadas e acesso a base de conhecimento. 2.1.8 Ao final da vigência contratual, o BNDES manterá o direito de uso do software, por tempo indeterminado, na sua última versão em uso. 20 Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
source_page('doc_ocs_150_2020',21,'Classificação: Documento Ostensivo (conforme Lei 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 OCS nº 150/2020 Contrato SRM nº 4400004294 2.1.9 Caso as condições de subscrição do produto sejam alteradas, as funcionalidades e os quantitativos definidos na tabela do subitem 0 não deverão ser prejudicados, devendo a CONTRATADA comunicar ao BNDES e proceder com a atualização das subscrições, preservando os direitos decorrentes da relação contratual firmada; 2.2 Serviço de Suporte Técnico e Atualização 2.2.1 A subscrição de serviços de atualização e suporte do Red Hat Enterprise Linux deve incluir serviço de suporte técnico oficial da Red Hat e o serviço de atualização do sistema operacional, bem como acesso às bases de conhecimento do produto. 2.2.2 O serviço de suporte técnico para abertura e acompanhamento dos chamados técnicos deve ser prestado em regime de 24 horas por 7 dias (24x7), inclusive em feriados e finais de semana, para as subscrições licenciadas na modalidade Premium. 2.2.3 O serviço de suporte técnico para abertura e acompanhamento dos chamados técnicos deve ser prestado em regime de 9 horas por 5 dias (9x5) para as subscrições licenciadas na modalidade Standard. 2.2.4 O serviço de suporte técnico compreende, no mínimo, o suporte técnico do fabricante, prestado de modo remoto por telefone através de um número de tarifação reversa (tipo 0800) disponibilizado pela CONTRATADA e através da Internet para tratar incidentes e investigações de problemas relacionados aos respectivos softwares. 2.2.5 O serviço de suporte envolverá, ainda, a prestação das seguintes atividades necessárias para garantir a operação contínua do software: 2.2.5.1 Resolução de incidentes e problemas; 2.2.5.2 Resolução de problemas de desempenho; 2.2.5.3 Resolução de problemas que limitem ou impeçam o desenvolvimento e/ou execução das aplicações do BNDES que façam uso efetivo das funcionalidades do sistema operacional. 2.2.5.4 Esclarecimentos relativos à utilização e configuração de funcionalidades; 2.2.5.5 Esclarecimentos relativos à subscrição do software e conformidade do ambiente do BNDES em relação às regras definidas pelo fabricante; 2.2.5.6 Comunicado sobre a descoberta de erros (bugs) no software, seus possíveis impactos e respectivas correções (patches); 2.2.6 O atendimento deverá ser prestado em idioma português do Brasil ou Inglês. 2.2.7 Não será permitido acesso remoto a partir de redes externas ao BNDES para a execução do serviço de suporte técnico. Entretanto, em situações excepcionais onde haja o interesse e a autorização do BNDES, poderá ser utilizado este recurso, 21 Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
source_page('doc_ocs_150_2020',22,'Classificação: Documento Ostensivo (conforme Lei 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 OCS nº 150/2020 Contrato SRM nº 4400004294 estando este condicionado ao uso de ferramentas homologadas pelo BNDES e de controles por este estabelecidos. 2.2.8 O BNDES pode efetuar um número ilimitado de chamados de suporte durante a vigência do contrato para suprir suas necessidades de utilização do software. 2.2.9 O serviço de atualização compreende, no mínimo, a disponibilização dos conjuntos de correções de software, aprimoramentos funcionais (patches e fixes), novas versões e releases dos softwares, bem como a respectiva documentação. 3. VIGÊNCIA E PRAZOS E CONDIÇÕES DE ENTREGA 3.1 O serviço de subscrição de serviços de atualização e suporte do sistema operacional Red Hat Linux tem vigência de 24 meses, a contar da assinatura do contrato, podendo ser prorrogado até o limite legal de 60 meses. 3.2 As subscrições serão ativadas em dois lotes, sendo: 3.2.1 As subscrições do primeiro lote, listadas a seguir, devem ser ativadas a partir da data da assinatura do contrato: Item Código Tipo de Subscrição Tipo de Resilient Qtd Suporte Storage 1.1.1. RH00021F3 Virtual Datacenter Premium Sim 18 1.1.2. RH00006F3 Virtual Datacenter Premium Não 6 1.1.3. RH00022F3 Virtual Datacenter Standard Sim 10 1.1.4. RH00007F3 Virtual Datacenter Standard Não 4 1.1.5. RH00008F3 Physical/Virtual Nodes Premium Não 16 1.1.6. RH00009F3 Physical/Virtual Nodes Standard Não 6 3.2.1 As subscrições do segundo lote, listadas a seguir, devem ser ativadas a partir do dia 24/05/2021: Item Código Tipo de Subscrição Tipo de Resilient Qtd Suporte Storage 1.1.1. RH00021F3 Virtual Datacenter Premium Sim 10 1.1.2. RH00006F3 Virtual Datacenter Premium Não 4 22 Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
source_page('doc_ocs_150_2020',23,'Classificação: Documento Ostensivo (conforme Lei 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 OCS nº 150/2020 Contrato SRM nº 4400004294 1.1.5. RH00008F3 Physical/Virtual Nodes Premium Não 20 3.3 O serviço de subscrição de ambos os lotes termina no mesmo dia, no final da vigência do contrato, conforme definido no item 0. 3.4 Após a ativação das subscrições de serviços de atualização e suporte, o BNDES emitirá o Termo de Recebimento Provisório das subscrições ativadas. 3.5 Todas as subscrições de serviços de atualização e suporte do sistema operacional e componentes do objeto deverão ser fornecidas com a documentação comprobatória do direito de utilização em nome do BNDES. 3.6 A CONTRATADA deverá comprovar a autenticidade das subscrições por meio de Nota Fiscal ou Guia de Importação, ficando a critério do BNDES a comprovação junto ao fabricante. 3.7 A Comissão de Recebimento terá o prazo de até 10 dez dias corridos após emissão do Termo de Recebimento Provisório, para verificação da adequação da solução aos critérios definidos nestas Especificações Técnicas. Após tal verificação, será emitido o Termo de Recebimento Definitivo. 4 ACORDO DE NÍVEL DE SERVIÇO 4.1 Ao abrir um chamado, o BNDES deve classificá-lo de acordo com o seu nível de severidade, conforme apresentado na tabela a seguir: Severidade e Descrição Urgente Um problema que afeta gravemente o uso do software em um ambiente de produção (tal como a perda de dados de produção ou o não funcionamento dos sistemas de produção). A situação interrompe suas operações comerciais e não existe nenhuma solução alternativa. Alta Um problema em que o software continua funcionando, mas seu uso em um ambiente de produção está severamente reduzido. A situação está causando um alto impacto em algumas partes das suas operações comerciais e não existe nenhuma solução alternativa. 23 Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
source_page('doc_ocs_150_2020',24,'Classificação: Documento Ostensivo (conforme Lei 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 OCS nº 150/2020 Contrato SRM nº 4400004294 Severidade e Descrição Média Um problema que envolve a perda parcial e não crítica do uso do software em um ambiente de produção ou desenvolvimento. Tratando-se de ambientes de produção, o problema caracteriza-se quando há um impacto médio ou baixo nos seus negócios, mas suas atividades continuam em funcionamento, inclusive por meio do uso de uma solução alternativa. Tratando-se de ambientes de desenvolvimento, o problema caracteriza-se quando o projeto deixa de continuar ou de migrar para o ambiente de produção. Baixa Questões de uso geral, notificações de um erro de documentação ou recomendações para um futuro aperfeiçoamento ou modificação de produto. Para ambientes de produção, quando houver um impacto baixo para nulo nos seus negócios, ou no desempenho ou funcionalidade do seu sistema. Para ambientes de desenvolvimento, quando houver um impacto médio para baixo nos seus negócios, mas suas atividades continuarem em funcionamento, inclusive através de uma solução alternativa. 4.2 A CONTRATADA deve garantir os Níveis Mínimos de Serviço definidos na tabela abaixo, que serão apurados pelo BNDES durante a prestação do serviço de Suporte técnico na modalidade Premium: Severidade Regime Tempo para início de atendimento Urgente 24x7 1 hora Alta 24x7 2 horas Média 9x5 4 horas Baixa 9x5 8 horas 4.3 A CONTRATADA deve garantir os Níveis Mínimos de Serviço definidos na tabela abaixo, que serão apurados pelo BNDES durante a prestação do serviço de Suporte técnico na modalidade Standard: Severidade Regime Tempo para início de atendimento Urgente 9x5 1 hora Alta 9x5 4 horas Média 9x5 1 dia Baixa 9x5 2 dias 24 Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
source_page('doc_ocs_150_2020',25,'Classificação: Documento Ostensivo (conforme Lei 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 OCS nº 150/2020 Contrato SRM nº 4400004294 4.4 No Regime 24x7, o tempo para início do atendimento é contabilizado de forma ininterrupta, ou seja, os tempos serão computados normalmente, mesmo fora do horário comercial e em fins de semana e feriados. 4.5 No Regime 9x5, o tempo para início do atendimento compreende apenas o horário entre 9h e 18h, no horário de Brasília, em dias úteis. Desta forma, por exemplo, um chamado de severidade Alta aberto às 17h de uma segunda-feira, deverá ter seu atendimento iniciado até às 12h do dia seguinte. 4.6 A CONTRATADA deve seguir a classificação inicial realizada pelo BNDES, devendo observar os tempos de início de atendimento anteriormente elencados. 4.6.1 No decorrer do seu ciclo de vida, ou seja, até a sua resolução, o chamado poderá sofrer reclassificação pelo BNDES quanto à sua severidade no processo de diagnóstico. 4.6.2 A CONTRATADA poderá pleitear a reclassificação com base em evidências técnicas que justifiquem esta alteração, que deverão ser analisadas e aprovadas ou não pela equipe técnica do BNDES. 5 CONDIÇÕES DE PAGAMENTO 5.1 O pagamento do serviço de subscrição de serviços de atualização e suporte do sistema operacional será realizado mensalmente, a partir da ativação das subscrições, após a emissão do termo de recebimento definitivo e mediante a aprovação pelo Gestor do contrato. 5.2 O pagamento será calculado de acordo com número de subscrições ativas no mês de referência, considerando que: 5.2.1 O cálculo deve ser pró-rata para subscrições ativadas no meio do mês de referência. 5.2.2 O BNDES realizará pagamento apenas das subscrições ativas. 6 AJUSTES DE PAGAMENTO 6.1 O BNDES avaliará, ao final de cada mês, o cumprimento pela CONTRATADA dos níveis de serviço definidos na Seção 4. O não cumprimento desses níveis ensejará aplicação de desconto à CONTRATADA, podendo atingir até 30% sobre o valor total da fatura do mês correspondente, sendo calculados da seguinte maneira: 6.1.1 Para cada hora de atraso nas solicitações de Severidade urgente e alta será aplicado desconto de 5% sobre o valor da fatura do mês correspondente; 25 Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
source_page('doc_ocs_150_2020',26,'Classificação: Documento Ostensivo (conforme Lei 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 OCS nº 150/2020 Contrato SRM nº 4400004294 6.1.2 Para cada hora comercial de atraso nas solicitações de Severidade média e baixa será aplicado desconto de 0,5% sobre o valor da fatura do mês correspondente; 6.1.3 O desconto, caso o atraso se constitua em fração de hora, será aplicado conforme a seguinte tabela: Intervalo (em Fração de hora a ser minutos de atraso) considerada no desconto De 0 a 15 0,25 De 16 a 30 0,50 De 31 a 45 0,75 De 46 a 60 1 6.1.4 Caso os ajustes na fatura mensal ultrapassem o limite permitido no contrato, a CONTRATADA estará sujeita às penalidades descritas no Item 7. 6.2 Os ajustes serão aplicados sobre o valor da fatura mensal correspondente à competência posterior àquela da ocorrência de violação dos níveis de serviço, à exceção da última cobrança, quando o desconto deverá ser aplicado à fatura do mês de ocorrência. 7 PENALIDADES 7.1 Em descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer obrigações contratuais e/ou legais, sem motivo justificado, a CONTRATADA ficará sujeita às seguintes penalidades: 7.1.1 Advertência; 7.1.2 Multa de 1%, para o caso de ajuste de pagamento ultrapassar o limite do item 6.1.4, por hora de atraso até o limite de 30% do valor global do contrato; 7.1.3 Multa de até 10%, apurada de acordo com a gravidade da infração, incidente sobre o valor global do Contrato; e 7.1.4 Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a dois anos, apurado em razão da natureza e gravidade da infração cometida. 7.2 O valor da multa poderá ser descontado da Nota Fiscal/fatura ou de crédito existente em favor do BNDES em relação à CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei. 7.3 Em qualquer hipótese de aplicação de sanções serão assegurados à CONTRATADA o contraditório e a ampla defesa. 26 Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
source_page('doc_ocs_150_2020',27,'Classificação: Documento Ostensivo (conforme Lei 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 OCS nº 150/2020 Contrato SRM nº 4400004294 7.4 O total das multas aplicadas não poderá exceder a 30% do valor global do contrato. 7.5 A aplicação das sanções previstas não impede a extinção do Contrato pelo BNDES nas hipóteses legalmente previstas e conforme estabelecido naquele instrumento. 8 REAJUSTE 8.1 O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI. 9 DOCUMENTAÇÃO PARA ACEITAÇÃO DA PROPOSTA DE PREÇO 9.1 Os Licitantes deverão apresentar Planilha de Preços, observando o modelo a seguir, contendo valores unitários mensais e totais. 27 Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
source_page('doc_ocs_150_2020',28,'Classificação: Documento Ostensivo (conforme Lei 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 OCS nº 150/2020 Contrato SRM nº 4400004294 Item Código Tipo de Tipo de Resilient Qtd Valor Valor Mensal Subscrição Suporte Storage Unitário Mensal Virtual 1.1.1. RH00021F3 Premium Sim 28 Datacenter (A0) (A = 28 x A0) Virtual 1.1.2. RH00006F3 Premium Não 10 Datacenter (B0) (B = 10 x B0) Virtual 1.1.3. RH00022F3 Standard Sim 10 Datacenter (C0) (C = 10 x C0) Virtual 1.1.4. RH00007F3 Standard Não 4 Datacenter (D0) (D = 4 x D0) Physical/ 1.1.5. RH00008F3 Premium Não 36 Virtual Nodes (E0) (E = 36 x E0) Physical/ 1.1.6. RH00009F3 Standard Não 6 Virtual Nodes (F0) (F = 6 x F0) Total Mensal (T = Até A+B+C+D+E+F) Valor Global (Até T * 24) 9.2 Nos preços cotados devem estar incluídas todas as despesas com encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis, necessários ao integral cumprimento do objeto contratado. 9.3 Caso a LICITANTE VENCEDORA não seja o próprio fabricante da solução, deverá ser apresentada declaração da própria LICITANTE de que está autorizada pelo fabricante para comercializar as subscrições da solução integrante do objeto destas Especificações Técnicas, e de que não obteve vantagens comerciais junto ao fabricante (registro de oportunidade). 28 Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
source_page('doc_ocs_150_2020',29,'Classificação: Documento Ostensivo (conforme Lei 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 OCS nº 150/2020 Contrato SRM nº 4400004294 10 VALOR ESTIMADO DA LICITAÇÃO 10.1 O valor global máximo estimado para a contratação é de até R$ 1.981.193,76. Os valores máximos unitário e mensal, bem como os valor global máximo são apresentados na tabela a seguir. Valor Valor Total em 24 Tipo de Tipo de Resilient Unitário Mensal meses Subscrição Suporte Storage Qtd Mensal (R$) (R$) (R$) Virtual Datacenter Premium Sim 28 1.383,24 38.730,72 929.537,28 Virtual Datacenter Premium Não 10 1.298,20 12.982,00 311.568,00 Virtual Datacenter Standard Sim 10 1.074,83 10.748,30 257.959,20 Virtual Datacenter Standard Não 4 887,85 3.551,40 85.233,60 Physical/ Virtual Premium Não 36 411,69 14.820,84 355.700,16 Nodes Physical/ Virtual Standard Não 6 286,08 1.716,48 41.195,52 Nodes Total 82.549,74 1.981.193,76 10.2 Tanto o valor global da solução como o valor de cada item estimado constituem os máximos aceitáveis pelo BNDES. Os valores unitários acima deverão ser definidos como máximos admitidos na licitação, com o intuito de evitar a ocorrência da distribuição inadequada dos valores na planilha de preços dos Licitantes. 11 GARANTIA CONTRATUAL 11.1 A LICITANTE vencedora deverá prestar garantia contratual no valor equivalente a 5% (cinco por cento) sobre o valor do Contrato, na modalidade que vier a escolher, dentre as previstas no parágrafo primeiro do artigo 70, da Lei nº 13.303/2016, no prazo máximo de até 29 Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
source_page('doc_ocs_150_2020',30,'Classificação: Documento Ostensivo (conforme Lei 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 OCS nº 150/2020 Contrato SRM nº 4400004294 10 (dez) dias úteis, prorrogável por igual período, a critério do BNDES, contado a partir da convocação do BNDES. 30 Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
source_page('doc_ocs_150_2020',31,'Classificação: Documento Ostensivo (conforme Lei 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 OCS nº 150/2020 Contrato SRM nº 4400004294 CONTRATO OCS Nº 150/2020 - BNDES ANEXO II – PROPOSTA DA CONTRATADA 31 Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
source_page('doc_ocs_150_2020',32,'Classificação: Documento Ostensivo (conforme Lei 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 OCS nº 150/2020 Contrato SRM nº 4400004294 32 Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
source_page('doc_ocs_150_2020',33,'Classificação: Documento Ostensivo (conforme Lei 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 OCS nº 150/2020 Contrato SRM nº 4400004294 CONTRATO OCS Nº 150/2020 – BNDES ANEXO III – MATRIZ DE RISCO Categoria Descrição Consequência Medidas Alocação do Risco Mitigadoras do Risco Risco Atraso na execução do Aumento do Diligência do Contratado atinente objeto contratual por custo do produto Contratado ao Tempo culpa do Contratado. e/ou do serviço. na execução da Execução contratual. Fatos retardadores ou Aumento do Planejamento Contratado impeditivos da custo do produto empresarial. execução do Contrato e/ou do serviço. próprios do risco ordinário da atividade empresarial ou da execução. Fatos retardadores ou Aumento do Revisão de preço. BNDES impeditivos da custo do produto execução do Contrato e/ou do serviço. que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço do Contratado. Risco da Alteração de Aumento ou Planejamento Contratado Atividade enquadramento diminuição do tributário. Empresarial tributário, em razão do lucro do resultado ou de Contratado. mudança da atividade empresarial, bem como por erro do Contratado na avaliação da hipótese de incidência tributária. Variação da taxa de Aumento ou Instrumentos Contratado câmbio. diminuição do financeiros custo do produto de proteção e/ou do serviço. cambial (hedge). Elevação dos custos Aumento do Reajuste anual de BNDES operacionais para o custo do produto preço. desenvolvimento da e/ou do serviço. atividade empresarial em geral e para a execução do objeto em particular, tais como aumento de 33 Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
source_page('doc_ocs_150_2020',34,'Classificação: Documento Ostensivo (conforme Lei 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 OCS nº 150/2020 Contrato SRM nº 4400004294 preço de insumos, prestadores de serviço e mão de obra. Elevação dos custos Aumento do Planejamento Contratado operacionais definidos custo do produto empresarial. na linha anterior, e/ou do serviço. quando superior ao índice de reajuste previsto na Cláusula de Equilíbrio Econômico-Financeiro do Contrato. Riscos Responsabilização do Geração de Ressarcimento, Contratado Trabalhista BNDES por verbas custos pelo e trabalhistas e trabalhistas e/ou Contratado, ou Previdenciário previdenciárias dos previdenciários retenção de profissionais do para o BNDES, pagamento e Contratado alocados além de compensação com na execução do objeto eventuais valores a este contratual. honorários devidos, da advocatícios, quantia multas e verbas despendida pelo sucumbenciais. BNDES. Risco Responsabilização do Débito ou crédito Ressarcimento, Contratado Tributário BNDES por tributário ou pelo e Fiscal recolhimento indevido fiscal (não Contratado, ou (Não em valor menor ou tributário). retenção de Tributário). maior que o pagamento e necessário, ou ainda compensação com de ausência de valores a este recolhimento, quando devidos, da devido, sem que haja quantia culpa do BNDES. despendida pelo BNDES. 34 Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
source_page('doc_ocs_150_2020',35,'Classificação: Documento Ostensivo (conforme Lei 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 OCS nº 150/2020 Contrato SRM nº 4400004294 CONTRATO OCS Nº 150/2020 – BNDES ANEXO VI - MINUTA DE TERMO DE CONFIDENCIALIDADE MINUTA A TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL _____, por seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes Cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES (Contrato OCS nº 150/2020 - SRM 4400004294 celebrado em ___/___/___), estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal do BNDES, signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. listagens e documentações com informações confidenciais a que venha a ter acesso; II. documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. metodologias e ferramentas de desenvolvimento de produtos elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; 35 Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
source_page('doc_ocs_150_2020',36,'Classificação: Documento Ostensivo (conforme Lei 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 OCS nº 150/2020 Contrato SRM nº 4400004294 IV. valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; e V. documentos e informações utilizados na execução dos serviços do Contrato OCS nº 150/2020. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 150/2020, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 150/2020, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço, seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 150/2020, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua 36 Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
source_page('doc_ocs_150_2020',37,'Classificação: Documento Ostensivo (conforme Lei 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 OCS nº 150/2020 Contrato SRM nº 4400004294 ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará a responsabilidade civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA OITAVA O RESPONSÁVEL se compromete, no âmbito do CONTRATO objeto do presente Termo, a apresentar às EMPRESAS DO SISTEMA BNDES declaração individual de adesão e aceitação das Cláusulas do TERMO DE CONFIDENCIALIDADE para Profissionais, de cada integrante ou participante da Equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 150/2020. De Acordo, Rio de Janeiro, ___ de __________ de ___. Representante Legal do Contratado: ______________________________ Nome: ____________________________________ Cargo/Função: ___________________ CPF: ________________ Telefone: ______________ E-mail: ________________________ Documento de Identidade (número, data, emissor): ________________________________ 37 Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
source_page('doc_ocs_150_2020',38,'Classificação: Documento Ostensivo (conforme Lei 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 OCS nº 150/2020 Contrato SRM nº 4400004294 MINUTA B TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS _____, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes Cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES (Contrato OCS nº 150/2020 - SRM 4400004294, celebrado em ___/___/___), estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por sociedade que preste serviço às EMPRESAS DO SISTEMA BNDES; II. documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. metodologias e ferramentas de desenvolvimento de produtos e serviços, desenvolvidas pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; e 38 Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
source_page('doc_ocs_150_2020',39,'Classificação: Documento Ostensivo (conforme Lei 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 OCS nº 150/2020 Contrato SRM nº 4400004294 V. documentos e informações utilizados na execução dos serviços do Contrato OCS nº 150/2020. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 150/2020, a tratá-la diferentemente. Em hipótese alguma, a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 150/2020, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. 39 Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
source_page('doc_ocs_150_2020',40,'Classificação: Documento Ostensivo (conforme Lei 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 OCS nº 150/2020 Contrato SRM nº 4400004294 CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará a responsabilidade civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº 150/2020, e abrangem as informações presentes e futuras. De Acordo, Rio de Janeiro, ___ de __________ de ___. Profissionais da Equipe: ______________________________ Nome: ____________________________________ Cargo/Função: ___________________ CPF: ________________ Telefone: ______________ E-mail: ________________________ Documento de Identidade (número, data, emissor): ________________________________ 40 Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
instance_of('contrato_ocs_150_2020','legal_service_agreement').
instance_of('c150_2020_provider','agent').
instance_of('c150_2020_customer','agent').
contract('contrato_ocs_150_2020').
plays_role('c150_2020_provider','hired_service_provider_role','contrato_ocs_150_2020').
plays_role('c150_2020_customer','service_customer_role','contrato_ocs_150_2020').
contract_metadata('contrato_ocs_150_2020','numero_ocs','150/2020').
contract_metadata_source('contrato_ocs_150_2020','numero_ocs','doc_ocs_150_2020',1).
contract_metadata('contrato_ocs_150_2020','numero_sap','4400004294').
contract_metadata_source('contrato_ocs_150_2020','numero_sap','doc_ocs_150_2020',1).
contract_metadata('contrato_ocs_150_2020','contratado','BRQ SOLUÇÕES EM INFORMÁTICA S.A.').
contract_metadata_source('contrato_ocs_150_2020','contratado','doc_ocs_150_2020',1).
contract_metadata('contrato_ocs_150_2020','contratante','BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES').
contract_metadata_source('contrato_ocs_150_2020','contratante','doc_ocs_150_2020',1).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00001','Preambulo','OCS nº 150/2020 Contrato SRM nº 4400004294').
clause_of('c150_2020_main_00001','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',1,'Preambulo','OCS nº 150/2020 Contrato SRM nº 4400004294').
contract_source_location('doc_ocs_150_2020',1,pages([1])).
contract_provenance('c150_2020_main_00001','doc_ocs_150_2020',paragraphs([1])).
contract_provenance_page('c150_2020_main_00001','doc_ocs_150_2020',pages([1])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00002','Preambulo','CONTRATO SAP Nº 4400004294 CONTRATO DE PRESTAÇÃO DE SERVIÇO QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E BRQ SOLUÇÕES EM INFORMÁTICA S.A., NA FORMA ABAIXO:').
clause_of('c150_2020_main_00002','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',2,'Preambulo','CONTRATO SAP Nº 4400004294 CONTRATO DE PRESTAÇÃO DE SERVIÇO QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E BRQ SOLUÇÕES EM INFORMÁTICA S.A., NA FORMA ABAIXO:').
contract_source_location('doc_ocs_150_2020',2,pages([1])).
contract_provenance('c150_2020_main_00002','doc_ocs_150_2020',paragraphs([2])).
contract_provenance_page('c150_2020_main_00002','doc_ocs_150_2020',pages([1])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00003','Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília – DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n.° 100, CEP 20031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n.° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e BRQ SOLUÇÕES EM INFORMÁTICA S.A., com sede em Av. Copacabana nº 238 - CJ 2003 - Empresarial 18 do Forte - Barueri/SP, CEP 06465-903, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 36.542.025/0001-64, doravante denominada simplesmente CONTRATADA, neste ato representada na forma de seus atos constitutivos, em conformidade com o procedimento de Pregão Eletrônico nº 21/2020, autorizado em 29/05/2020, por intermédio IP ATI//DESET nº 014/2020, de 22/05/2020, conforme previsão orçamentária sob rubrica n° 3101700020, centro de custo nº BN00004000-CCTI1, observado o disposto na Lei nº 13.303/2016 e no Regulamento de Formalização, Execução e Fiscalização dos Contratos Administrativos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
clause_of('c150_2020_main_00003','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',3,'Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília – DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n.° 100, CEP 20031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n.° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e BRQ SOLUÇÕES EM INFORMÁTICA S.A., com sede em Av. Copacabana nº 238 - CJ 2003 - Empresarial 18 do Forte - Barueri/SP, CEP 06465-903, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 36.542.025/0001-64, doravante denominada simplesmente CONTRATADA, neste ato representada na forma de seus atos constitutivos, em conformidade com o procedimento de Pregão Eletrônico nº 21/2020, autorizado em 29/05/2020, por intermédio IP ATI//DESET nº 014/2020, de 22/05/2020, conforme previsão orçamentária sob rubrica n° 3101700020, centro de custo nº BN00004000-CCTI1, observado o disposto na Lei nº 13.303/2016 e no Regulamento de Formalização, Execução e Fiscalização dos Contratos Administrativos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
contract_source_location('doc_ocs_150_2020',3,pages([1])).
contract_provenance('c150_2020_main_00003','doc_ocs_150_2020',paragraphs([3])).
contract_provenance_page('c150_2020_main_00003','doc_ocs_150_2020',pages([1])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00004','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a contratação de subscrição de serviços de atualização e suporte do sistema operacional Red Hat Enterprise Linux with Smart Management, conforme especificações constantes do Termo de Referência e da Proposta apresentada pela CONTRATADA, respectivamente, Anexos I e II deste Contrato.').
clause_of('c150_2020_main_00004','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',4,'CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a contratação de subscrição de serviços de atualização e suporte do sistema operacional Red Hat Enterprise Linux with Smart Management, conforme especificações constantes do Termo de Referência e da Proposta apresentada pela CONTRATADA, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_150_2020',4,pages([1])).
contract_provenance('c150_2020_main_00004','doc_ocs_150_2020',paragraphs([4])).
contract_provenance_page('c150_2020_main_00004','doc_ocs_150_2020',pages([1])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00005','CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração de 24 (vinte e quatro) meses, a contar da data de sua assinatura, podendo ser prorrogado, mediante aditivo contratual, por períodos sucessivos, até o limite total de 60 (sessenta) meses.').
clause_of('c150_2020_main_00005','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',5,'CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração de 24 (vinte e quatro) meses, a contar da data de sua assinatura, podendo ser prorrogado, mediante aditivo contratual, por períodos sucessivos, até o limite total de 60 (sessenta) meses.').
contract_source_location('doc_ocs_150_2020',5,pages([1])).
contract_provenance('c150_2020_main_00005','doc_ocs_150_2020',paragraphs([5])).
contract_provenance_page('c150_2020_main_00005','doc_ocs_150_2020',pages([1])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00006','CLÁUSULA SEGUNDA – VIGÊNCIA','Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
clause_of('c150_2020_main_00006','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',6,'CLÁUSULA SEGUNDA – VIGÊNCIA','Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
contract_source_location('doc_ocs_150_2020',6,pages([1])).
contract_provenance('c150_2020_main_00006','doc_ocs_150_2020',paragraphs([6])).
contract_provenance_page('c150_2020_main_00006','doc_ocs_150_2020',pages([1])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00007','CLÁUSULA SEGUNDA – VIGÊNCIA','OCS nº 150/2020 Contrato SRM nº 4400004294').
clause_of('c150_2020_main_00007','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',7,'CLÁUSULA SEGUNDA – VIGÊNCIA','OCS nº 150/2020 Contrato SRM nº 4400004294').
contract_source_location('doc_ocs_150_2020',7,pages([2])).
contract_provenance('c150_2020_main_00007','doc_ocs_150_2020',paragraphs([7])).
contract_provenance_page('c150_2020_main_00007','doc_ocs_150_2020',pages([2])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00008','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Primeiro Até 90 (noventa) dias antes do término de cada período de vigência contratual, cabe ao CONTRATADO comunicar ao Gestor do Contrato, por escrito, o seu propósito de não prorrogar a vigência por um novo período, sob pena de se presumir a sua anuência em celebrar o aditivo de prorrogação.').
clause_of('c150_2020_main_00008','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',8,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Primeiro Até 90 (noventa) dias antes do término de cada período de vigência contratual, cabe ao CONTRATADO comunicar ao Gestor do Contrato, por escrito, o seu propósito de não prorrogar a vigência por um novo período, sob pena de se presumir a sua anuência em celebrar o aditivo de prorrogação.').
contract_source_location('doc_ocs_150_2020',8,pages([2])).
contract_provenance('c150_2020_main_00008','doc_ocs_150_2020',paragraphs([8])).
contract_provenance_page('c150_2020_main_00008','doc_ocs_150_2020',pages([2])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00009','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Segundo Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato.').
clause_of('c150_2020_main_00009','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',9,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Segundo Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato.').
contract_source_location('doc_ocs_150_2020',9,pages([2])).
contract_provenance('c150_2020_main_00009','doc_ocs_150_2020',paragraphs([9])).
contract_provenance_page('c150_2020_main_00009','doc_ocs_150_2020',pages([2])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00010','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO','A execução do serviço respeitará as especificações constantes da Proposta apresentada pela CONTRATADA e do Termo de Referência, respectivamente, Anexos II e I deste Contrato.').
clause_of('c150_2020_main_00010','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',10,'CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO','A execução do serviço respeitará as especificações constantes da Proposta apresentada pela CONTRATADA e do Termo de Referência, respectivamente, Anexos II e I deste Contrato.').
contract_source_location('doc_ocs_150_2020',10,pages([2])).
contract_provenance('c150_2020_main_00010','doc_ocs_150_2020',paragraphs([10])).
contract_provenance_page('c150_2020_main_00010','doc_ocs_150_2020',pages([2])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00011','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','O serviço contratado deverá ser executado de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, segundo as metas de nível de serviço descritas no Termo de Referência (Anexo I deste Contrato).').
clause_of('c150_2020_main_00011','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',11,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','O serviço contratado deverá ser executado de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, segundo as metas de nível de serviço descritas no Termo de Referência (Anexo I deste Contrato).').
contract_source_location('doc_ocs_150_2020',11,pages([2])).
contract_provenance('c150_2020_main_00011','doc_ocs_150_2020',paragraphs([11])).
contract_provenance_page('c150_2020_main_00011','doc_ocs_150_2020',pages([2])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00012','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Parágrafo Único O descumprimento de qualquer meta de nível de serviço pactuada acarretará a aplicação de índice de redução do preço previsto no Termo de Referência, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
clause_of('c150_2020_main_00012','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',12,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Parágrafo Único O descumprimento de qualquer meta de nível de serviço pactuada acarretará a aplicação de índice de redução do preço previsto no Termo de Referência, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
contract_source_location('doc_ocs_150_2020',12,pages([2])).
contract_provenance('c150_2020_main_00012','doc_ocs_150_2020',paragraphs([12])).
contract_provenance_page('c150_2020_main_00012','doc_ocs_150_2020',pages([2])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00013','CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através do Gestor, mencionado na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Termo de Referência (Anexo I deste Contrato).').
clause_of('c150_2020_main_00013','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',13,'CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através do Gestor, mencionado na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Termo de Referência (Anexo I deste Contrato).').
contract_source_location('doc_ocs_150_2020',13,pages([2])).
contract_provenance('c150_2020_main_00013','doc_ocs_150_2020',paragraphs([13])).
contract_provenance_page('c150_2020_main_00013','doc_ocs_150_2020',pages([2])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00014','CLÁUSULA SEXTA – PREÇO','O BNDES pagará à CONTRATADA, pela execução do objeto contratado, o valor de até R$ R$ 1.975.247,04 (um milhão, novecentos e setenta e cinco mil, duzentos e quarenta e sete reais e quatro centavos reais), conforme Proposta apresentada (Anexo II deste Contrato),').
clause_of('c150_2020_main_00014','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',14,'CLÁUSULA SEXTA – PREÇO','O BNDES pagará à CONTRATADA, pela execução do objeto contratado, o valor de até R$ R$ 1.975.247,04 (um milhão, novecentos e setenta e cinco mil, duzentos e quarenta e sete reais e quatro centavos reais), conforme Proposta apresentada (Anexo II deste Contrato),').
contract_source_location('doc_ocs_150_2020',14,pages([2])).
contract_provenance('c150_2020_main_00014','doc_ocs_150_2020',paragraphs([14])).
contract_provenance_page('c150_2020_main_00014','doc_ocs_150_2020',pages([2])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00015','CLÁUSULA SEXTA – PREÇO','Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
clause_of('c150_2020_main_00015','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',15,'CLÁUSULA SEXTA – PREÇO','Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
contract_source_location('doc_ocs_150_2020',15,pages([2])).
contract_provenance('c150_2020_main_00015','doc_ocs_150_2020',paragraphs([15])).
contract_provenance_page('c150_2020_main_00015','doc_ocs_150_2020',pages([2])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00016','CLÁUSULA SEXTA – PREÇO','OCS nº 150/2020 Contrato SRM nº 4400004294').
clause_of('c150_2020_main_00016','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',16,'CLÁUSULA SEXTA – PREÇO','OCS nº 150/2020 Contrato SRM nº 4400004294').
contract_source_location('doc_ocs_150_2020',16,pages([3])).
contract_provenance('c150_2020_main_00016','doc_ocs_150_2020',paragraphs([16])).
contract_provenance_page('c150_2020_main_00016','doc_ocs_150_2020',pages([3])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00017','CLÁUSULA SEXTA – PREÇO','observado o disposto na Cláusula de Pagamento deste Instrumento, e a seguinte composição:').
clause_of('c150_2020_main_00017','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',17,'CLÁUSULA SEXTA – PREÇO','observado o disposto na Cláusula de Pagamento deste Instrumento, e a seguinte composição:').
contract_source_location('doc_ocs_150_2020',17,pages([3])).
contract_provenance('c150_2020_main_00017','doc_ocs_150_2020',paragraphs([17])).
contract_provenance_page('c150_2020_main_00017','doc_ocs_150_2020',pages([3])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00018','CLÁUSULA SEXTA – PREÇO','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
clause_of('c150_2020_main_00018','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',18,'CLÁUSULA SEXTA – PREÇO','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
contract_source_location('doc_ocs_150_2020',18,pages([3])).
contract_provenance('c150_2020_main_00018','doc_ocs_150_2020',paragraphs([18])).
contract_provenance_page('c150_2020_main_00018','doc_ocs_150_2020',pages([3])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00019','CLÁUSULA SEXTA – PREÇO','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
clause_of('c150_2020_main_00019','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',19,'CLÁUSULA SEXTA – PREÇO','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
contract_source_location('doc_ocs_150_2020',19,pages([3])).
contract_provenance('c150_2020_main_00019','doc_ocs_150_2020',paragraphs([19])).
contract_provenance_page('c150_2020_main_00019','doc_ocs_150_2020',pages([3])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00020','CLÁUSULA SEXTA – PREÇO','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização à CONTRATADA.').
clause_of('c150_2020_main_00020','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',20,'CLÁUSULA SEXTA – PREÇO','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização à CONTRATADA.').
contract_source_location('doc_ocs_150_2020',20,pages([3])).
contract_provenance('c150_2020_main_00020','doc_ocs_150_2020',paragraphs([20])).
contract_provenance_page('c150_2020_main_00020','doc_ocs_150_2020',pages([3])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00021','CLÁUSULA SEXTA – PREÇO','Parágrafo Quarto A CONTRATADA deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua Proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua Proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
clause_of('c150_2020_main_00021','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',21,'CLÁUSULA SEXTA – PREÇO','Parágrafo Quarto A CONTRATADA deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua Proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua Proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
contract_source_location('doc_ocs_150_2020',21,pages([3])).
contract_provenance('c150_2020_main_00021','doc_ocs_150_2020',paragraphs([21])).
contract_provenance_page('c150_2020_main_00021','doc_ocs_150_2020',pages([3])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00022','CLÁUSULA SÉTIMA – PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, mensalmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (como nota fiscal, fatura, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
clause_of('c150_2020_main_00022','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',22,'CLÁUSULA SÉTIMA – PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, mensalmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (como nota fiscal, fatura, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
contract_source_location('doc_ocs_150_2020',22,pages([3])).
contract_provenance('c150_2020_main_00022','doc_ocs_150_2020',paragraphs([22])).
contract_provenance_page('c150_2020_main_00022','doc_ocs_150_2020',pages([3])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00023','CLÁUSULA SÉTIMA – PAGAMENTO','OCS nº 150/2020 Contrato SRM nº 4400004294').
clause_of('c150_2020_main_00023','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',23,'CLÁUSULA SÉTIMA – PAGAMENTO','OCS nº 150/2020 Contrato SRM nº 4400004294').
contract_source_location('doc_ocs_150_2020',23,pages([4])).
contract_provenance('c150_2020_main_00023','doc_ocs_150_2020',paragraphs([23])).
contract_provenance_page('c150_2020_main_00023','doc_ocs_150_2020',pages([4])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00024','CLÁUSULA SÉTIMA – PAGAMENTO','contratuais assumidas pela CONTRATADA, observado o disposto no Termo de Referência (Anexo I deste Contrato).').
clause_of('c150_2020_main_00024','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',24,'CLÁUSULA SÉTIMA – PAGAMENTO','contratuais assumidas pela CONTRATADA, observado o disposto no Termo de Referência (Anexo I deste Contrato).').
contract_source_location('doc_ocs_150_2020',24,pages([4])).
contract_provenance('c150_2020_main_00024','doc_ocs_150_2020',paragraphs([24])).
contract_provenance_page('c150_2020_main_00024','doc_ocs_150_2020',pages([4])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00025','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Primeiro Para toda efetivação de pagamento, a CONTRATADA deverá encaminhar 1 (uma) via do documento fiscal ou equivalente legal à caixa de e-mail nfe@bndes.gov.br, ou, quando emitido em papel, ao Protocolo do Edifício de Serviços do BNDES no Rio de Janeiro – EDSERJ, localizado na Avenida República do Chile nº 100, Térreo, Centro, Rio de Janeiro, CEP 20031-917, no período compreendido entre 10h e 18h.').
clause_of('c150_2020_main_00025','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',25,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Primeiro Para toda efetivação de pagamento, a CONTRATADA deverá encaminhar 1 (uma) via do documento fiscal ou equivalente legal à caixa de e-mail nfe@bndes.gov.br, ou, quando emitido em papel, ao Protocolo do Edifício de Serviços do BNDES no Rio de Janeiro – EDSERJ, localizado na Avenida República do Chile nº 100, Térreo, Centro, Rio de Janeiro, CEP 20031-917, no período compreendido entre 10h e 18h.').
contract_source_location('doc_ocs_150_2020',25,pages([4])).
contract_provenance('c150_2020_main_00025','doc_ocs_150_2020',paragraphs([25])).
contract_provenance_page('c150_2020_main_00025','doc_ocs_150_2020',pages([4])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00026','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Segundo O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
clause_of('c150_2020_main_00026','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',26,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Segundo O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
contract_source_location('doc_ocs_150_2020',26,pages([4])).
contract_provenance('c150_2020_main_00026','doc_ocs_150_2020',paragraphs([26])).
contract_provenance_page('c150_2020_main_00026','doc_ocs_150_2020',pages([4])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00027','CLÁUSULA SÉTIMA – PAGAMENTO','I. número da Ordem de Compra/Serviço – OCS;').
clause_of('c150_2020_main_00027','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',27,'CLÁUSULA SÉTIMA – PAGAMENTO','I. número da Ordem de Compra/Serviço – OCS;').
contract_source_location('doc_ocs_150_2020',27,pages([4])).
contract_provenance('c150_2020_main_00027','doc_ocs_150_2020',paragraphs([27])).
contract_provenance_page('c150_2020_main_00027','doc_ocs_150_2020',pages([4])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00028','CLÁUSULA SÉTIMA – PAGAMENTO','II. número SAP do Contrato;').
clause_of('c150_2020_main_00028','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',28,'CLÁUSULA SÉTIMA – PAGAMENTO','II. número SAP do Contrato;').
contract_source_location('doc_ocs_150_2020',28,pages([4])).
contract_provenance('c150_2020_main_00028','doc_ocs_150_2020',paragraphs([28])).
contract_provenance_page('c150_2020_main_00028','doc_ocs_150_2020',pages([4])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00029','CLÁUSULA SÉTIMA – PAGAMENTO','III. descrição detalhada do objeto executado e dos respectivos valores;').
clause_of('c150_2020_main_00029','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',29,'CLÁUSULA SÉTIMA – PAGAMENTO','III. descrição detalhada do objeto executado e dos respectivos valores;').
contract_source_location('doc_ocs_150_2020',29,pages([4])).
contract_provenance('c150_2020_main_00029','doc_ocs_150_2020',paragraphs([29])).
contract_provenance_page('c150_2020_main_00029','doc_ocs_150_2020',pages([4])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00030','CLÁUSULA SÉTIMA – PAGAMENTO','IV. período de referência da execução do objeto;').
clause_of('c150_2020_main_00030','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',30,'CLÁUSULA SÉTIMA – PAGAMENTO','IV. período de referência da execução do objeto;').
contract_source_location('doc_ocs_150_2020',30,pages([4])).
contract_provenance('c150_2020_main_00030','doc_ocs_150_2020',paragraphs([30])).
contract_provenance_page('c150_2020_main_00030','doc_ocs_150_2020',pages([4])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00031','CLÁUSULA SÉTIMA – PAGAMENTO','V. nome e número do CNPJ da CONTRATADA, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
clause_of('c150_2020_main_00031','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',31,'CLÁUSULA SÉTIMA – PAGAMENTO','V. nome e número do CNPJ da CONTRATADA, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
contract_source_location('doc_ocs_150_2020',31,pages([4])).
contract_provenance('c150_2020_main_00031','doc_ocs_150_2020',paragraphs([31])).
contract_provenance_page('c150_2020_main_00031','doc_ocs_150_2020',pages([4])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00032','CLÁUSULA SÉTIMA – PAGAMENTO','VI. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
clause_of('c150_2020_main_00032','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',32,'CLÁUSULA SÉTIMA – PAGAMENTO','VI. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_150_2020',32,pages([4])).
contract_provenance('c150_2020_main_00032','doc_ocs_150_2020',paragraphs([32])).
contract_provenance_page('c150_2020_main_00032','doc_ocs_150_2020',pages([4])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00033','CLÁUSULA SÉTIMA – PAGAMENTO','VII. nome e número do banco e da agência, bem como o número da conta corrente da CONTRATADA, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
clause_of('c150_2020_main_00033','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',33,'CLÁUSULA SÉTIMA – PAGAMENTO','VII. nome e número do banco e da agência, bem como o número da conta corrente da CONTRATADA, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
contract_source_location('doc_ocs_150_2020',33,pages([4])).
contract_provenance('c150_2020_main_00033','doc_ocs_150_2020',paragraphs([33])).
contract_provenance_page('c150_2020_main_00033','doc_ocs_150_2020',pages([4])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00034','CLÁUSULA SÉTIMA – PAGAMENTO','VIII. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
clause_of('c150_2020_main_00034','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',34,'CLÁUSULA SÉTIMA – PAGAMENTO','VIII. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
contract_source_location('doc_ocs_150_2020',34,pages([4])).
contract_provenance('c150_2020_main_00034','doc_ocs_150_2020',paragraphs([34])).
contract_provenance_page('c150_2020_main_00034','doc_ocs_150_2020',pages([4])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00035','CLÁUSULA SÉTIMA – PAGAMENTO','IX. CNPJ do tomador do serviço: 33.657.248/0001-89;').
clause_of('c150_2020_main_00035','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',35,'CLÁUSULA SÉTIMA – PAGAMENTO','IX. CNPJ do tomador do serviço: 33.657.248/0001-89;').
contract_source_location('doc_ocs_150_2020',35,pages([4])).
contract_provenance('c150_2020_main_00035','doc_ocs_150_2020',paragraphs([35])).
contract_provenance_page('c150_2020_main_00035','doc_ocs_150_2020',pages([4])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00036','CLÁUSULA SÉTIMA – PAGAMENTO','X. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
clause_of('c150_2020_main_00036','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',36,'CLÁUSULA SÉTIMA – PAGAMENTO','X. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
contract_source_location('doc_ocs_150_2020',36,pages([4])).
contract_provenance('c150_2020_main_00036','doc_ocs_150_2020',paragraphs([36])).
contract_provenance_page('c150_2020_main_00036','doc_ocs_150_2020',pages([4])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00037','CLÁUSULA SÉTIMA – PAGAMENTO','XI. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento, bem como o código fiscal de operações e prestações (CFOP), se for o caso; e').
clause_of('c150_2020_main_00037','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',37,'CLÁUSULA SÉTIMA – PAGAMENTO','XI. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento, bem como o código fiscal de operações e prestações (CFOP), se for o caso; e').
contract_source_location('doc_ocs_150_2020',37,pages([4])).
contract_provenance('c150_2020_main_00037','doc_ocs_150_2020',paragraphs([37])).
contract_provenance_page('c150_2020_main_00037','doc_ocs_150_2020',pages([4])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00038','CLÁUSULA SÉTIMA – PAGAMENTO','XII. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP).').
clause_of('c150_2020_main_00038','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',38,'CLÁUSULA SÉTIMA – PAGAMENTO','XII. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP).').
contract_source_location('doc_ocs_150_2020',38,pages([4])).
contract_provenance('c150_2020_main_00038','doc_ocs_150_2020',paragraphs([38])).
contract_provenance_page('c150_2020_main_00038','doc_ocs_150_2020',pages([4])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00039','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Terceiro Ao documento fiscal ou equivalente legal, deverão ser anexados:').
clause_of('c150_2020_main_00039','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',39,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Terceiro Ao documento fiscal ou equivalente legal, deverão ser anexados:').
contract_source_location('doc_ocs_150_2020',39,pages([4])).
contract_provenance('c150_2020_main_00039','doc_ocs_150_2020',paragraphs([39])).
contract_provenance_page('c150_2020_main_00039','doc_ocs_150_2020',pages([4])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00040','CLÁUSULA SÉTIMA – PAGAMENTO','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
clause_of('c150_2020_main_00040','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',40,'CLÁUSULA SÉTIMA – PAGAMENTO','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
contract_source_location('doc_ocs_150_2020',40,pages([4])).
contract_provenance('c150_2020_main_00040','doc_ocs_150_2020',paragraphs([40])).
contract_provenance_page('c150_2020_main_00040','doc_ocs_150_2020',pages([4])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00041','CLÁUSULA SÉTIMA – PAGAMENTO','II. comprovante de que a CONTRATADA é optante do Simples Nacional, se for o caso; Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
clause_of('c150_2020_main_00041','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',41,'CLÁUSULA SÉTIMA – PAGAMENTO','II. comprovante de que a CONTRATADA é optante do Simples Nacional, se for o caso; Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
contract_source_location('doc_ocs_150_2020',41,pages([4])).
contract_provenance('c150_2020_main_00041','doc_ocs_150_2020',paragraphs([41])).
contract_provenance_page('c150_2020_main_00041','doc_ocs_150_2020',pages([4])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00042','CLÁUSULA SÉTIMA – PAGAMENTO','OCS nº 150/2020 Contrato SRM nº 4400004294').
clause_of('c150_2020_main_00042','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',42,'CLÁUSULA SÉTIMA – PAGAMENTO','OCS nº 150/2020 Contrato SRM nº 4400004294').
contract_source_location('doc_ocs_150_2020',42,pages([5])).
contract_provenance('c150_2020_main_00042','doc_ocs_150_2020',paragraphs([42])).
contract_provenance_page('c150_2020_main_00042','doc_ocs_150_2020',pages([5])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00043','CLÁUSULA SÉTIMA – PAGAMENTO','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade;').
clause_of('c150_2020_main_00043','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',43,'CLÁUSULA SÉTIMA – PAGAMENTO','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade;').
contract_source_location('doc_ocs_150_2020',43,pages([5])).
contract_provenance('c150_2020_main_00043','doc_ocs_150_2020',paragraphs([43])).
contract_provenance_page('c150_2020_main_00043','doc_ocs_150_2020',pages([5])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00044','CLÁUSULA SÉTIMA – PAGAMENTO','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado; e').
clause_of('c150_2020_main_00044','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',44,'CLÁUSULA SÉTIMA – PAGAMENTO','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado; e').
contract_source_location('doc_ocs_150_2020',44,pages([5])).
contract_provenance('c150_2020_main_00044','doc_ocs_150_2020',paragraphs([44])).
contract_provenance_page('c150_2020_main_00044','doc_ocs_150_2020',pages([5])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00045','CLÁUSULA SÉTIMA – PAGAMENTO','V. comprovante de que a CONTRATADA recolheu para o Regime Geral de Previdência Social, no mês respectivo, sobre o limite máximo do salário-de- contribuição ou em valor inferior, se for o caso.').
clause_of('c150_2020_main_00045','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',45,'CLÁUSULA SÉTIMA – PAGAMENTO','V. comprovante de que a CONTRATADA recolheu para o Regime Geral de Previdência Social, no mês respectivo, sobre o limite máximo do salário-de- contribuição ou em valor inferior, se for o caso.').
contract_source_location('doc_ocs_150_2020',45,pages([5])).
contract_provenance('c150_2020_main_00045','doc_ocs_150_2020',paragraphs([45])).
contract_provenance_page('c150_2020_main_00045','doc_ocs_150_2020',pages([5])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00046','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quarto Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal à CONTRATADA ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que esta providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
clause_of('c150_2020_main_00046','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',46,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quarto Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal à CONTRATADA ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que esta providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
contract_source_location('doc_ocs_150_2020',46,pages([5])).
contract_provenance('c150_2020_main_00046','doc_ocs_150_2020',paragraphs([46])).
contract_provenance_page('c150_2020_main_00046','doc_ocs_150_2020',pages([5])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00047','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quinto Os pagamentos a serem efetuados em favor da CONTRATADA estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pela CONTRATADA.').
clause_of('c150_2020_main_00047','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',47,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quinto Os pagamentos a serem efetuados em favor da CONTRATADA estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pela CONTRATADA.').
contract_source_location('doc_ocs_150_2020',47,pages([5])).
contract_provenance('c150_2020_main_00047','doc_ocs_150_2020',paragraphs([47])).
contract_provenance_page('c150_2020_main_00047','doc_ocs_150_2020',pages([5])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00048','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sexto Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pela CONTRATADA.').
clause_of('c150_2020_main_00048','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',48,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sexto Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pela CONTRATADA.').
contract_source_location('doc_ocs_150_2020',48,pages([5])).
contract_provenance('c150_2020_main_00048','doc_ocs_150_2020',paragraphs([48])).
contract_provenance_page('c150_2020_main_00048','doc_ocs_150_2020',pages([5])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00049','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sétimo Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível à CONTRATADA, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
clause_of('c150_2020_main_00049','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',49,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sétimo Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível à CONTRATADA, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
contract_source_location('doc_ocs_150_2020',49,pages([5])).
contract_provenance('c150_2020_main_00049','doc_ocs_150_2020',paragraphs([49])).
contract_provenance_page('c150_2020_main_00049','doc_ocs_150_2020',pages([5])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00050','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e a CONTRATADA têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
clause_of('c150_2020_main_00050','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',50,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e a CONTRATADA têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
contract_source_location('doc_ocs_150_2020',50,pages([5])).
contract_provenance('c150_2020_main_00050','doc_ocs_150_2020',paragraphs([50])).
contract_provenance_page('c150_2020_main_00050','doc_ocs_150_2020',pages([5])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00051','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 29/06/2020, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
clause_of('c150_2020_main_00051','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',51,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 29/06/2020, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
contract_source_location('doc_ocs_150_2020',51,pages([5])).
contract_provenance('c150_2020_main_00051','doc_ocs_150_2020',paragraphs([51])).
contract_provenance_page('c150_2020_main_00051','doc_ocs_150_2020',pages([5])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00052','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','OCS nº 150/2020 Contrato SRM nº 4400004294').
clause_of('c150_2020_main_00052','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',52,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','OCS nº 150/2020 Contrato SRM nº 4400004294').
contract_source_location('doc_ocs_150_2020',52,pages([6])).
contract_provenance('c150_2020_main_00052','doc_ocs_150_2020',paragraphs([52])).
contract_provenance_page('c150_2020_main_00052','doc_ocs_150_2020',pages([6])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00053','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento.').
clause_of('c150_2020_main_00053','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',53,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento.').
contract_source_location('doc_ocs_150_2020',53,pages([6])).
contract_provenance('c150_2020_main_00053','doc_ocs_150_2020',paragraphs([53])).
contract_provenance_page('c150_2020_main_00053','doc_ocs_150_2020',pages([6])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00054','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
clause_of('c150_2020_main_00054','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',54,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
contract_source_location('doc_ocs_150_2020',54,pages([6])).
contract_provenance('c150_2020_main_00054','doc_ocs_150_2020',paragraphs([54])).
contract_provenance_page('c150_2020_main_00054','doc_ocs_150_2020',pages([6])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00055','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
clause_of('c150_2020_main_00055','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',55,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
contract_source_location('doc_ocs_150_2020',55,pages([6])).
contract_provenance('c150_2020_main_00055','doc_ocs_150_2020',paragraphs([55])).
contract_provenance_page('c150_2020_main_00055','doc_ocs_150_2020',pages([6])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00056','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
clause_of('c150_2020_main_00056','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',56,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
contract_source_location('doc_ocs_150_2020',56,pages([6])).
contract_provenance('c150_2020_main_00056','doc_ocs_150_2020',paragraphs([56])).
contract_provenance_page('c150_2020_main_00056','doc_ocs_150_2020',pages([6])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00057','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
clause_of('c150_2020_main_00057','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',57,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
contract_source_location('doc_ocs_150_2020',57,pages([6])).
contract_provenance('c150_2020_main_00057','doc_ocs_150_2020',paragraphs([57])).
contract_provenance_page('c150_2020_main_00057','doc_ocs_150_2020',pages([6])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00058','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
clause_of('c150_2020_main_00058','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',58,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
contract_source_location('doc_ocs_150_2020',58,pages([6])).
contract_provenance('c150_2020_main_00058','doc_ocs_150_2020',paragraphs([58])).
contract_provenance_page('c150_2020_main_00058','doc_ocs_150_2020',pages([6])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00059','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
clause_of('c150_2020_main_00059','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',59,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
contract_source_location('doc_ocs_150_2020',59,pages([6])).
contract_provenance('c150_2020_main_00059','doc_ocs_150_2020',paragraphs([59])).
contract_provenance_page('c150_2020_main_00059','doc_ocs_150_2020',pages([6])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00060','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do').
clause_of('c150_2020_main_00060','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',60,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do').
contract_source_location('doc_ocs_150_2020',60,pages([6])).
contract_provenance('c150_2020_main_00060','doc_ocs_150_2020',paragraphs([60])).
contract_provenance_page('c150_2020_main_00060','doc_ocs_150_2020',pages([6])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00061','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
clause_of('c150_2020_main_00061','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',61,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
contract_source_location('doc_ocs_150_2020',61,pages([6])).
contract_provenance('c150_2020_main_00061','doc_ocs_150_2020',paragraphs([61])).
contract_provenance_page('c150_2020_main_00061','doc_ocs_150_2020',pages([6])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00062','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','OCS nº 150/2020 Contrato SRM nº 4400004294').
clause_of('c150_2020_main_00062','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',62,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','OCS nº 150/2020 Contrato SRM nº 4400004294').
contract_source_location('doc_ocs_150_2020',62,pages([7])).
contract_provenance('c150_2020_main_00062','doc_ocs_150_2020',paragraphs([62])).
contract_provenance_page('c150_2020_main_00062','doc_ocs_150_2020',pages([7])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00063','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
clause_of('c150_2020_main_00063','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',63,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
contract_source_location('doc_ocs_150_2020',63,pages([7])).
contract_provenance('c150_2020_main_00063','doc_ocs_150_2020',paragraphs([63])).
contract_provenance_page('c150_2020_main_00063','doc_ocs_150_2020',pages([7])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00064','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
clause_of('c150_2020_main_00064','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',64,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
contract_source_location('doc_ocs_150_2020',64,pages([7])).
contract_provenance('c150_2020_main_00064','doc_ocs_150_2020',paragraphs([64])).
contract_provenance_page('c150_2020_main_00064','doc_ocs_150_2020',pages([7])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00065','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
clause_of('c150_2020_main_00065','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',65,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
contract_source_location('doc_ocs_150_2020',65,pages([7])).
contract_provenance('c150_2020_main_00065','doc_ocs_150_2020',paragraphs([65])).
contract_provenance_page('c150_2020_main_00065','doc_ocs_150_2020',pages([7])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00066','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
clause_of('c150_2020_main_00066','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',66,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
contract_source_location('doc_ocs_150_2020',66,pages([7])).
contract_provenance('c150_2020_main_00066','doc_ocs_150_2020',paragraphs([66])).
contract_provenance_page('c150_2020_main_00066','doc_ocs_150_2020',pages([7])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00067','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico-financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este:').
clause_of('c150_2020_main_00067','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',67,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico-financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este:').
contract_source_location('doc_ocs_150_2020',67,pages([7])).
contract_provenance('c150_2020_main_00067','doc_ocs_150_2020',paragraphs([67])).
contract_provenance_page('c150_2020_main_00067','doc_ocs_150_2020',pages([7])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00068','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou').
clause_of('c150_2020_main_00068','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',68,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou').
contract_source_location('doc_ocs_150_2020',68,pages([7])).
contract_provenance('c150_2020_main_00068','doc_ocs_150_2020',paragraphs([68])).
contract_provenance_page('c150_2020_main_00068','doc_ocs_150_2020',pages([7])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00069','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior.').
clause_of('c150_2020_main_00069','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',69,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior.').
contract_source_location('doc_ocs_150_2020',69,pages([7])).
contract_provenance('c150_2020_main_00069','doc_ocs_150_2020',paragraphs([69])).
contract_provenance_page('c150_2020_main_00069','doc_ocs_150_2020',pages([7])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00070','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo.').
clause_of('c150_2020_main_00070','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',70,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo.').
contract_source_location('doc_ocs_150_2020',70,pages([7])).
contract_provenance('c150_2020_main_00070','doc_ocs_150_2020',paragraphs([70])).
contract_provenance_page('c150_2020_main_00070','doc_ocs_150_2020',pages([7])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00071','CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e a CONTRATADA, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
clause_of('c150_2020_main_00071','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',71,'CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e a CONTRATADA, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
contract_source_location('doc_ocs_150_2020',71,pages([7])).
contract_provenance('c150_2020_main_00071','doc_ocs_150_2020',paragraphs([71])).
contract_provenance_page('c150_2020_main_00071','doc_ocs_150_2020',pages([7])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00072','CLÁUSULA NONA – MATRIZ DE RISCOS','Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
clause_of('c150_2020_main_00072','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',72,'CLÁUSULA NONA – MATRIZ DE RISCOS','Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
contract_source_location('doc_ocs_150_2020',72,pages([7])).
contract_provenance('c150_2020_main_00072','doc_ocs_150_2020',paragraphs([72])).
contract_provenance_page('c150_2020_main_00072','doc_ocs_150_2020',pages([7])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00073','CLÁUSULA NONA – MATRIZ DE RISCOS','OCS nº 150/2020 Contrato SRM nº 4400004294').
clause_of('c150_2020_main_00073','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',73,'CLÁUSULA NONA – MATRIZ DE RISCOS','OCS nº 150/2020 Contrato SRM nº 4400004294').
contract_source_location('doc_ocs_150_2020',73,pages([8])).
contract_provenance('c150_2020_main_00073','doc_ocs_150_2020',paragraphs([73])).
contract_provenance_page('c150_2020_main_00073','doc_ocs_150_2020',pages([8])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00074','CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
clause_of('c150_2020_main_00074','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',74,'CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
contract_source_location('doc_ocs_150_2020',74,pages([8])).
contract_provenance('c150_2020_main_00074','doc_ocs_150_2020',paragraphs([74])).
contract_provenance_page('c150_2020_main_00074','doc_ocs_150_2020',pages([8])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00075','CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade da CONTRATADA.').
clause_of('c150_2020_main_00075','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',75,'CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade da CONTRATADA.').
contract_source_location('doc_ocs_150_2020',75,pages([8])).
contract_provenance('c150_2020_main_00075','doc_ocs_150_2020',paragraphs([75])).
contract_provenance_page('c150_2020_main_00075','doc_ocs_150_2020',pages([8])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00076','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','A CONTRATADA prestará garantia contratual, no prazo de até 10 (dez) dias úteis, contados da convocação, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para a sua aceitação estipuladas nos incisos abaixo, no valor de R$ 98.762,35 (noventa e oito mil, setecentos e sessenta e dois reais e trinta e cinco centavos), correspondente a 5% (cinco por cento) do valor do presente Contrato, que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
clause_of('c150_2020_main_00076','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',76,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','A CONTRATADA prestará garantia contratual, no prazo de até 10 (dez) dias úteis, contados da convocação, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para a sua aceitação estipuladas nos incisos abaixo, no valor de R$ 98.762,35 (noventa e oito mil, setecentos e sessenta e dois reais e trinta e cinco centavos), correspondente a 5% (cinco por cento) do valor do presente Contrato, que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
contract_source_location('doc_ocs_150_2020',76,pages([8])).
contract_provenance('c150_2020_main_00076','doc_ocs_150_2020',paragraphs([76])).
contract_provenance_page('c150_2020_main_00076','doc_ocs_150_2020',pages([8])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00077','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas por este;').
clause_of('c150_2020_main_00077','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',77,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas por este;').
contract_source_location('doc_ocs_150_2020',77,pages([8])).
contract_provenance('c150_2020_main_00077','doc_ocs_150_2020',paragraphs([77])).
contract_provenance_page('c150_2020_main_00077','doc_ocs_150_2020',pages([8])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00078','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: 1. responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas à CONTRATADA; 2. vigência pelo prazo contratual; 3. prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento da CONTRATADA - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes.').
clause_of('c150_2020_main_00078','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',78,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: 1. responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas à CONTRATADA; 2. vigência pelo prazo contratual; 3. prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento da CONTRATADA - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes.').
contract_source_location('doc_ocs_150_2020',78,pages([8])).
contract_provenance('c150_2020_main_00078','doc_ocs_150_2020',paragraphs([78])).
contract_provenance_page('c150_2020_main_00078','doc_ocs_150_2020',pages([8])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00079','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente: 1. renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; 2. vigência pelo prazo contratual; Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
clause_of('c150_2020_main_00079','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',79,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente: 1. renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; 2. vigência pelo prazo contratual; Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
contract_source_location('doc_ocs_150_2020',79,pages([8])).
contract_provenance('c150_2020_main_00079','doc_ocs_150_2020',paragraphs([79])).
contract_provenance_page('c150_2020_main_00079','doc_ocs_150_2020',pages([8])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00080','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','OCS nº 150/2020 Contrato SRM nº 4400004294').
clause_of('c150_2020_main_00080','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',80,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','OCS nº 150/2020 Contrato SRM nº 4400004294').
contract_source_location('doc_ocs_150_2020',80,pages([9])).
contract_provenance('c150_2020_main_00080','doc_ocs_150_2020',paragraphs([80])).
contract_provenance_page('c150_2020_main_00080','doc_ocs_150_2020',pages([9])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00081','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','3. prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento da CONTRATADA - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
clause_of('c150_2020_main_00081','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',81,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','3. prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento da CONTRATADA - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
contract_source_location('doc_ocs_150_2020',81,pages([9])).
contract_provenance('c150_2020_main_00081','doc_ocs_150_2020',paragraphs([81])).
contract_provenance_page('c150_2020_main_00081','doc_ocs_150_2020',pages([9])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00082','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pela CONTRATADA durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
clause_of('c150_2020_main_00082','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',82,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pela CONTRATADA durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
contract_source_location('doc_ocs_150_2020',82,pages([9])).
contract_provenance('c150_2020_main_00082','doc_ocs_150_2020',paragraphs([82])).
contract_provenance_page('c150_2020_main_00082','doc_ocs_150_2020',pages([9])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00083','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Segundo Em caso de alteração do valor contratual, utilização total ou parcial da garantia pelo BNDES, ou em situações outras que impliquem em perda ou insuficiência da garantia, a CONTRATADA deverá providenciar a complementação ou substituição da garantia prestada no prazo determinado pelo BNDES ou pactuado em aditivo ou em apostilamento, observadas as condições originais para aceitação da garantia estipuladas nesta Cláusula.').
clause_of('c150_2020_main_00083','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',83,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Segundo Em caso de alteração do valor contratual, utilização total ou parcial da garantia pelo BNDES, ou em situações outras que impliquem em perda ou insuficiência da garantia, a CONTRATADA deverá providenciar a complementação ou substituição da garantia prestada no prazo determinado pelo BNDES ou pactuado em aditivo ou em apostilamento, observadas as condições originais para aceitação da garantia estipuladas nesta Cláusula.').
contract_source_location('doc_ocs_150_2020',83,pages([9])).
contract_provenance('c150_2020_main_00083','doc_ocs_150_2020',paragraphs([83])).
contract_provenance_page('c150_2020_main_00083','doc_ocs_150_2020',pages([9])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00084','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Terceiro Nos demais casos de alteração do Contrato, sempre que o mesmo for garantido por fiança bancária ou seguro garantia, a CONTRATADA deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe à CONTRATADA obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.').
clause_of('c150_2020_main_00084','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',84,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Terceiro Nos demais casos de alteração do Contrato, sempre que o mesmo for garantido por fiança bancária ou seguro garantia, a CONTRATADA deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe à CONTRATADA obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.').
contract_source_location('doc_ocs_150_2020',84,pages([9])).
contract_provenance('c150_2020_main_00084','doc_ocs_150_2020',paragraphs([84])).
contract_provenance_page('c150_2020_main_00084','doc_ocs_150_2020',pages([9])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00085','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DA CONTRATADA','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações da CONTRATADA:').
clause_of('c150_2020_main_00085','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',85,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DA CONTRATADA','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações da CONTRATADA:').
contract_source_location('doc_ocs_150_2020',85,pages([9])).
contract_provenance('c150_2020_main_00085','doc_ocs_150_2020',paragraphs([85])).
contract_provenance_page('c150_2020_main_00085','doc_ocs_150_2020',pages([9])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00086','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DA CONTRATADA','I. manter durante a vigência deste Contrato todas as condições de habilitação e qualificação exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of('c150_2020_main_00086','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',86,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DA CONTRATADA','I. manter durante a vigência deste Contrato todas as condições de habilitação e qualificação exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
contract_source_location('doc_ocs_150_2020',86,pages([9])).
contract_provenance('c150_2020_main_00086','doc_ocs_150_2020',paragraphs([86])).
contract_provenance_page('c150_2020_main_00086','doc_ocs_150_2020',pages([9])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00087','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DA CONTRATADA','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES;').
clause_of('c150_2020_main_00087','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',87,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DA CONTRATADA','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES;').
contract_source_location('doc_ocs_150_2020',87,pages([9])).
contract_provenance('c150_2020_main_00087','doc_ocs_150_2020',paragraphs([87])).
contract_provenance_page('c150_2020_main_00087','doc_ocs_150_2020',pages([9])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00088','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DA CONTRATADA','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
clause_of('c150_2020_main_00088','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',88,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DA CONTRATADA','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
contract_source_location('doc_ocs_150_2020',88,pages([9])).
contract_provenance('c150_2020_main_00088','doc_ocs_150_2020',paragraphs([88])).
contract_provenance_page('c150_2020_main_00088','doc_ocs_150_2020',pages([9])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00089','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DA CONTRATADA','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
clause_of('c150_2020_main_00089','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',89,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DA CONTRATADA','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
contract_source_location('doc_ocs_150_2020',89,pages([9])).
contract_provenance('c150_2020_main_00089','doc_ocs_150_2020',paragraphs([89])).
contract_provenance_page('c150_2020_main_00089','doc_ocs_150_2020',pages([9])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00090','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DA CONTRATADA','OCS nº 150/2020 Contrato SRM nº 4400004294').
clause_of('c150_2020_main_00090','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',90,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DA CONTRATADA','OCS nº 150/2020 Contrato SRM nº 4400004294').
contract_source_location('doc_ocs_150_2020',90,pages([10])).
contract_provenance('c150_2020_main_00090','doc_ocs_150_2020',paragraphs([90])).
contract_provenance_page('c150_2020_main_00090','doc_ocs_150_2020',pages([10])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00091','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DA CONTRATADA','ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
clause_of('c150_2020_main_00091','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',91,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DA CONTRATADA','ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
contract_source_location('doc_ocs_150_2020',91,pages([10])).
contract_provenance('c150_2020_main_00091','doc_ocs_150_2020',paragraphs([91])).
contract_provenance_page('c150_2020_main_00091','doc_ocs_150_2020',pages([10])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00092','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DA CONTRATADA','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir da CONTRATADA a comprovação de sua regularidade;').
clause_of('c150_2020_main_00092','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',92,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DA CONTRATADA','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir da CONTRATADA a comprovação de sua regularidade;').
contract_source_location('doc_ocs_150_2020',92,pages([10])).
contract_provenance('c150_2020_main_00092','doc_ocs_150_2020',paragraphs([92])).
contract_provenance_page('c150_2020_main_00092','doc_ocs_150_2020',pages([10])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00093','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DA CONTRATADA','VI. providenciar, perante a Receita Federal do Brasil – RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se a CONTRATADA, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das exceções previstas no artigo 17 da Lei Complementar nº 123/2006;').
clause_of('c150_2020_main_00093','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',93,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DA CONTRATADA','VI. providenciar, perante a Receita Federal do Brasil – RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se a CONTRATADA, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das exceções previstas no artigo 17 da Lei Complementar nº 123/2006;').
contract_source_location('doc_ocs_150_2020',93,pages([10])).
contract_provenance('c150_2020_main_00093','doc_ocs_150_2020',paragraphs([93])).
contract_provenance_page('c150_2020_main_00093','doc_ocs_150_2020',pages([10])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00094','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DA CONTRATADA','VII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
clause_of('c150_2020_main_00094','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',94,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DA CONTRATADA','VII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
contract_source_location('doc_ocs_150_2020',94,pages([10])).
contract_provenance('c150_2020_main_00094','doc_ocs_150_2020',paragraphs([94])).
contract_provenance_page('c150_2020_main_00094','doc_ocs_150_2020',pages([10])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00095','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DA CONTRATADA','VIII. obedecer às instruções e aos procedimentos estabelecidos pelo BNDES para a adequada execução do Contrato;').
clause_of('c150_2020_main_00095','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',95,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DA CONTRATADA','VIII. obedecer às instruções e aos procedimentos estabelecidos pelo BNDES para a adequada execução do Contrato;').
contract_source_location('doc_ocs_150_2020',95,pages([10])).
contract_provenance('c150_2020_main_00095','doc_ocs_150_2020',paragraphs([95])).
contract_provenance_page('c150_2020_main_00095','doc_ocs_150_2020',pages([10])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00096','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DA CONTRATADA','IX. designar 1 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor da CONTRATADA, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
clause_of('c150_2020_main_00096','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',96,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DA CONTRATADA','IX. designar 1 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor da CONTRATADA, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
contract_source_location('doc_ocs_150_2020',96,pages([10])).
contract_provenance('c150_2020_main_00096','doc_ocs_150_2020',paragraphs([96])).
contract_provenance_page('c150_2020_main_00096','doc_ocs_150_2020',pages([10])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00097','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DA CONTRATADA','X. permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017;').
clause_of('c150_2020_main_00097','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',97,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DA CONTRATADA','X. permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017;').
contract_source_location('doc_ocs_150_2020',97,pages([10])).
contract_provenance('c150_2020_main_00097','doc_ocs_150_2020',paragraphs([97])).
contract_provenance_page('c150_2020_main_00097','doc_ocs_150_2020',pages([10])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00098','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DA CONTRATADA','XI. garantir que o objeto do Contrato não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo a CONTRATADA ser instada a intervir no processo;').
clause_of('c150_2020_main_00098','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',98,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DA CONTRATADA','XI. garantir que o objeto do Contrato não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo a CONTRATADA ser instada a intervir no processo;').
contract_source_location('doc_ocs_150_2020',98,pages([10])).
contract_provenance('c150_2020_main_00098','doc_ocs_150_2020',paragraphs([98])).
contract_provenance_page('c150_2020_main_00098','doc_ocs_150_2020',pages([10])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00099','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DA CONTRATADA','XII. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES; e').
clause_of('c150_2020_main_00099','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',99,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DA CONTRATADA','XII. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES; e').
contract_source_location('doc_ocs_150_2020',99,pages([10])).
contract_provenance('c150_2020_main_00099','doc_ocs_150_2020',paragraphs([99])).
contract_provenance_page('c150_2020_main_00099','doc_ocs_150_2020',pages([10])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00100','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DA CONTRATADA','XIII. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência do CONTRATO.').
clause_of('c150_2020_main_00100','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',100,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DA CONTRATADA','XIII. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência do CONTRATO.').
contract_source_location('doc_ocs_150_2020',100,pages([10])).
contract_provenance('c150_2020_main_00100','doc_ocs_150_2020',paragraphs([100])).
contract_provenance_page('c150_2020_main_00100','doc_ocs_150_2020',pages([10])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00101','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DA CONTRATADA E DO BNDES','A CONTRATADA e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta em preceitos éticos e, em especial, na sua responsabilidade socioambiental.').
clause_of('c150_2020_main_00101','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',101,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DA CONTRATADA E DO BNDES','A CONTRATADA e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta em preceitos éticos e, em especial, na sua responsabilidade socioambiental.').
contract_source_location('doc_ocs_150_2020',101,pages([10])).
contract_provenance('c150_2020_main_00101','doc_ocs_150_2020',paragraphs([101])).
contract_provenance_page('c150_2020_main_00101','doc_ocs_150_2020',pages([10])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00102','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DA CONTRATADA E DO BNDES','Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
clause_of('c150_2020_main_00102','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',102,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DA CONTRATADA E DO BNDES','Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
contract_source_location('doc_ocs_150_2020',102,pages([10])).
contract_provenance('c150_2020_main_00102','doc_ocs_150_2020',paragraphs([102])).
contract_provenance_page('c150_2020_main_00102','doc_ocs_150_2020',pages([10])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00103','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DA CONTRATADA E DO BNDES','OCS nº 150/2020 Contrato SRM nº 4400004294').
clause_of('c150_2020_main_00103','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',103,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DA CONTRATADA E DO BNDES','OCS nº 150/2020 Contrato SRM nº 4400004294').
contract_source_location('doc_ocs_150_2020',103,pages([11])).
contract_provenance('c150_2020_main_00103','doc_ocs_150_2020',paragraphs([103])).
contract_provenance_page('c150_2020_main_00103','doc_ocs_150_2020',pages([11])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00104','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DA CONTRATADA E DO BNDES','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, a CONTRATADA obriga-se, inclusive, a:').
clause_of('c150_2020_main_00104','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',104,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DA CONTRATADA E DO BNDES','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, a CONTRATADA obriga-se, inclusive, a:').
contract_source_location('doc_ocs_150_2020',104,pages([11])).
contract_provenance('c150_2020_main_00104','doc_ocs_150_2020',paragraphs([104])).
contract_provenance_page('c150_2020_main_00104','doc_ocs_150_2020',pages([11])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00105','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DA CONTRATADA E DO BNDES','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
clause_of('c150_2020_main_00105','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',105,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DA CONTRATADA E DO BNDES','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
contract_source_location('doc_ocs_150_2020',105,pages([11])).
contract_provenance('c150_2020_main_00105','doc_ocs_150_2020',paragraphs([105])).
contract_provenance_page('c150_2020_main_00105','doc_ocs_150_2020',pages([11])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00106','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DA CONTRATADA E DO BNDES','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
clause_of('c150_2020_main_00106','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',106,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DA CONTRATADA E DO BNDES','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
contract_source_location('doc_ocs_150_2020',106,pages([11])).
contract_provenance('c150_2020_main_00106','doc_ocs_150_2020',paragraphs([106])).
contract_provenance_page('c150_2020_main_00106','doc_ocs_150_2020',pages([11])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00107','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DA CONTRATADA E DO BNDES','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
clause_of('c150_2020_main_00107','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',107,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DA CONTRATADA E DO BNDES','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
contract_source_location('doc_ocs_150_2020',107,pages([11])).
contract_provenance('c150_2020_main_00107','doc_ocs_150_2020',paragraphs([107])).
contract_provenance_page('c150_2020_main_00107','doc_ocs_150_2020',pages([11])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00108','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DA CONTRATADA E DO BNDES','IV. observar o Código de Ética do Sistema BNDES vigente ao tempo da contratação, bem como a Política de Conduta e Integridade no âmbito das licitações e contratos administrativos e a Política Corporativa Anticorrupção do Sistema BNDES, assegurando-se de que seus representantes, administradores e todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios neles constantes; e').
clause_of('c150_2020_main_00108','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',108,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DA CONTRATADA E DO BNDES','IV. observar o Código de Ética do Sistema BNDES vigente ao tempo da contratação, bem como a Política de Conduta e Integridade no âmbito das licitações e contratos administrativos e a Política Corporativa Anticorrupção do Sistema BNDES, assegurando-se de que seus representantes, administradores e todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios neles constantes; e').
contract_source_location('doc_ocs_150_2020',108,pages([11])).
contract_provenance('c150_2020_main_00108','doc_ocs_150_2020',paragraphs([108])).
contract_provenance_page('c150_2020_main_00108','doc_ocs_150_2020',pages([11])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00109','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DA CONTRATADA E DO BNDES','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição.').
clause_of('c150_2020_main_00109','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',109,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DA CONTRATADA E DO BNDES','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição.').
contract_source_location('doc_ocs_150_2020',109,pages([11])).
contract_provenance('c150_2020_main_00109','doc_ocs_150_2020',paragraphs([109])).
contract_provenance_page('c150_2020_main_00109','doc_ocs_150_2020',pages([11])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00110','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DA CONTRATADA E DO BNDES','Parágrafo Segundo O BNDES recomenda, à CONTRATADA, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
clause_of('c150_2020_main_00110','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',110,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DA CONTRATADA E DO BNDES','Parágrafo Segundo O BNDES recomenda, à CONTRATADA, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
contract_source_location('doc_ocs_150_2020',110,pages([11])).
contract_provenance('c150_2020_main_00110','doc_ocs_150_2020',paragraphs([110])).
contract_provenance_page('c150_2020_main_00110','doc_ocs_150_2020',pages([11])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00111','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DA CONTRATADA E DO BNDES','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete à CONTRATADA afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
clause_of('c150_2020_main_00111','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',111,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DA CONTRATADA E DO BNDES','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete à CONTRATADA afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
contract_source_location('doc_ocs_150_2020',111,pages([11])).
contract_provenance('c150_2020_main_00111','doc_ocs_150_2020',paragraphs([111])).
contract_provenance_page('c150_2020_main_00111','doc_ocs_150_2020',pages([11])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00112','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DA CONTRATADA E DO BNDES','Parágrafo Quarto A CONTRATADA declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política de Conduta e Integridade no âmbito das licitações e contratos administrativos e da Política Corporativa Anticorrupção do Sistema BNDES, que poderão').
clause_of('c150_2020_main_00112','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',112,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DA CONTRATADA E DO BNDES','Parágrafo Quarto A CONTRATADA declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política de Conduta e Integridade no âmbito das licitações e contratos administrativos e da Política Corporativa Anticorrupção do Sistema BNDES, que poderão').
contract_source_location('doc_ocs_150_2020',112,pages([11])).
contract_provenance('c150_2020_main_00112','doc_ocs_150_2020',paragraphs([112])).
contract_provenance_page('c150_2020_main_00112','doc_ocs_150_2020',pages([11])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00113','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DA CONTRATADA E DO BNDES','Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
clause_of('c150_2020_main_00113','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',113,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DA CONTRATADA E DO BNDES','Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
contract_source_location('doc_ocs_150_2020',113,pages([11])).
contract_provenance('c150_2020_main_00113','doc_ocs_150_2020',paragraphs([113])).
contract_provenance_page('c150_2020_main_00113','doc_ocs_150_2020',pages([11])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00114','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DA CONTRATADA E DO BNDES','OCS nº 150/2020 Contrato SRM nº 4400004294').
clause_of('c150_2020_main_00114','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',114,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DA CONTRATADA E DO BNDES','OCS nº 150/2020 Contrato SRM nº 4400004294').
contract_source_location('doc_ocs_150_2020',114,pages([12])).
contract_provenance('c150_2020_main_00114','doc_ocs_150_2020',paragraphs([114])).
contract_provenance_page('c150_2020_main_00114','doc_ocs_150_2020',pages([12])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00115','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DA CONTRATADA E DO BNDES','ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
clause_of('c150_2020_main_00115','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',115,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DA CONTRATADA E DO BNDES','ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
contract_source_location('doc_ocs_150_2020',115,pages([12])).
contract_provenance('c150_2020_main_00115','doc_ocs_150_2020',paragraphs([115])).
contract_provenance_page('c150_2020_main_00115','doc_ocs_150_2020',pages([12])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00116','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DA CONTRATADA E DO BNDES','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
clause_of('c150_2020_main_00116','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',116,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DA CONTRATADA E DO BNDES','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
contract_source_location('doc_ocs_150_2020',116,pages([12])).
contract_provenance('c150_2020_main_00116','doc_ocs_150_2020',paragraphs([116])).
contract_provenance_page('c150_2020_main_00116','doc_ocs_150_2020',pages([12])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00117','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','Cabe à CONTRATADA cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação do serviço:').
clause_of('c150_2020_main_00117','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',117,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','Cabe à CONTRATADA cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação do serviço:').
contract_source_location('doc_ocs_150_2020',117,pages([12])).
contract_provenance('c150_2020_main_00117','doc_ocs_150_2020',paragraphs([117])).
contract_provenance_page('c150_2020_main_00117','doc_ocs_150_2020',pages([12])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00118','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
clause_of('c150_2020_main_00118','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',118,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
contract_source_location('doc_ocs_150_2020',118,pages([12])).
contract_provenance('c150_2020_main_00118','doc_ocs_150_2020',paragraphs([118])).
contract_provenance_page('c150_2020_main_00118','doc_ocs_150_2020',pages([12])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00119','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
clause_of('c150_2020_main_00119','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',119,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
contract_source_location('doc_ocs_150_2020',119,pages([12])).
contract_provenance('c150_2020_main_00119','doc_ocs_150_2020',paragraphs([119])).
contract_provenance_page('c150_2020_main_00119','doc_ocs_150_2020',pages([12])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00120','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','III. sempre que tiver acesso às informações mencionadas no Inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação do serviço objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
clause_of('c150_2020_main_00120','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',120,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','III. sempre que tiver acesso às informações mencionadas no Inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação do serviço objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
contract_source_location('doc_ocs_150_2020',120,pages([12])).
contract_provenance('c150_2020_main_00120','doc_ocs_150_2020',paragraphs([120])).
contract_provenance_page('c150_2020_main_00120','doc_ocs_150_2020',pages([12])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00121','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
clause_of('c150_2020_main_00121','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',121,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
contract_source_location('doc_ocs_150_2020',121,pages([12])).
contract_provenance('c150_2020_main_00121','doc_ocs_150_2020',paragraphs([121])).
contract_provenance_page('c150_2020_main_00121','doc_ocs_150_2020',pages([12])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00122','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','V. apresentar, antes do início da prestação do serviço, Termos de Confidencialidade, conforme modelo anexo a este Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
clause_of('c150_2020_main_00122','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',122,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','V. apresentar, antes do início da prestação do serviço, Termos de Confidencialidade, conforme modelo anexo a este Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
contract_source_location('doc_ocs_150_2020',122,pages([12])).
contract_provenance('c150_2020_main_00122','doc_ocs_150_2020',paragraphs([122])).
contract_provenance_page('c150_2020_main_00122','doc_ocs_150_2020',pages([12])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00123','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
clause_of('c150_2020_main_00123','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',123,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
contract_source_location('doc_ocs_150_2020',123,pages([12])).
contract_provenance('c150_2020_main_00123','doc_ocs_150_2020',paragraphs([123])).
contract_provenance_page('c150_2020_main_00123','doc_ocs_150_2020',pages([12])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00124','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','OCS nº 150/2020 Contrato SRM nº 4400004294').
clause_of('c150_2020_main_00124','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',124,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','OCS nº 150/2020 Contrato SRM nº 4400004294').
contract_source_location('doc_ocs_150_2020',124,pages([13])).
contract_provenance('c150_2020_main_00124','doc_ocs_150_2020',paragraphs([124])).
contract_provenance_page('c150_2020_main_00124','doc_ocs_150_2020',pages([13])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00125','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seus representantes legais, anexo a este Contrato.').
clause_of('c150_2020_main_00125','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',125,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seus representantes legais, anexo a este Contrato.').
contract_source_location('doc_ocs_150_2020',125,pages([13])).
contract_provenance('c150_2020_main_00125','doc_ocs_150_2020',paragraphs([125])).
contract_provenance_page('c150_2020_main_00125','doc_ocs_150_2020',pages([13])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00126','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis, vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
clause_of('c150_2020_main_00126','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',126,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis, vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
contract_source_location('doc_ocs_150_2020',126,pages([13])).
contract_provenance('c150_2020_main_00126','doc_ocs_150_2020',paragraphs([126])).
contract_provenance_page('c150_2020_main_00126','doc_ocs_150_2020',pages([13])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00127','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','I. realizar os pagamentos devidos à CONTRATADA, nas condições estabelecidas neste Contrato;').
clause_of('c150_2020_main_00127','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',127,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','I. realizar os pagamentos devidos à CONTRATADA, nas condições estabelecidas neste Contrato;').
contract_source_location('doc_ocs_150_2020',127,pages([13])).
contract_provenance('c150_2020_main_00127','doc_ocs_150_2020',paragraphs([127])).
contract_provenance_page('c150_2020_main_00127','doc_ocs_150_2020',pages([13])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00128','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, Felipe Curty do Rego Pinto, que atualmente exerce a função de Coordenador de Serviços da ATI/DESET/GPRO, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução do serviço, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c150_2020_main_00128','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',128,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, Felipe Curty do Rego Pinto, que atualmente exerce a função de Coordenador de Serviços da ATI/DESET/GPRO, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução do serviço, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
contract_source_location('doc_ocs_150_2020',128,pages([13])).
contract_provenance('c150_2020_main_00128','doc_ocs_150_2020',paragraphs([128])).
contract_provenance_page('c150_2020_main_00128','doc_ocs_150_2020',pages([13])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00129','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','III. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita à CONTRATADA;').
clause_of('c150_2020_main_00129','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',129,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','III. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita à CONTRATADA;').
contract_source_location('doc_ocs_150_2020',129,pages([13])).
contract_provenance('c150_2020_main_00129','doc_ocs_150_2020',paragraphs([129])).
contract_provenance_page('c150_2020_main_00129','doc_ocs_150_2020',pages([13])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00130','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','IV. fornecer à CONTRATADA, quando solicitado ao Gestor do Contrato, cópia do Código de Ética do Sistema BNDES, da Política de Conduta e Integridade no âmbito das licitações e contratos administrativos, da Política Corporativa Anticorrupção do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
clause_of('c150_2020_main_00130','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',130,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','IV. fornecer à CONTRATADA, quando solicitado ao Gestor do Contrato, cópia do Código de Ética do Sistema BNDES, da Política de Conduta e Integridade no âmbito das licitações e contratos administrativos, da Política Corporativa Anticorrupção do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
contract_source_location('doc_ocs_150_2020',130,pages([13])).
contract_provenance('c150_2020_main_00130','doc_ocs_150_2020',paragraphs([130])).
contract_provenance_page('c150_2020_main_00130','doc_ocs_150_2020',pages([13])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00131','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','V. colocar à disposição da CONTRATADA todas as informações necessárias à perfeita execução do serviço objeto deste Contrato; e').
clause_of('c150_2020_main_00131','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',131,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','V. colocar à disposição da CONTRATADA todas as informações necessárias à perfeita execução do serviço objeto deste Contrato; e').
contract_source_location('doc_ocs_150_2020',131,pages([13])).
contract_provenance('c150_2020_main_00131','doc_ocs_150_2020',paragraphs([131])).
contract_provenance_page('c150_2020_main_00131','doc_ocs_150_2020',pages([13])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00132','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','VI. comunicar à CONTRATADA, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares da CONTRATADA, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato.').
clause_of('c150_2020_main_00132','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',132,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','VI. comunicar à CONTRATADA, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares da CONTRATADA, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato.').
contract_source_location('doc_ocs_150_2020',132,pages([13])).
contract_provenance('c150_2020_main_00132','doc_ocs_150_2020',paragraphs([132])).
contract_provenance_page('c150_2020_main_00132','doc_ocs_150_2020',pages([13])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00133','CLÁUSULA DÉCIMA QUINTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte da CONTRATADA, de qualquer título de crédito em razão do mesmo.').
clause_of('c150_2020_main_00133','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',133,'CLÁUSULA DÉCIMA QUINTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte da CONTRATADA, de qualquer título de crédito em razão do mesmo.').
contract_source_location('doc_ocs_150_2020',133,pages([13])).
contract_provenance('c150_2020_main_00133','doc_ocs_150_2020',paragraphs([133])).
contract_provenance_page('c150_2020_main_00133','doc_ocs_150_2020',pages([13])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00134','CLÁUSULA DÉCIMA QUINTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
clause_of('c150_2020_main_00134','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',134,'CLÁUSULA DÉCIMA QUINTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
contract_source_location('doc_ocs_150_2020',134,pages([13])).
contract_provenance('c150_2020_main_00134','doc_ocs_150_2020',paragraphs([134])).
contract_provenance_page('c150_2020_main_00134','doc_ocs_150_2020',pages([13])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00135','CLÁUSULA DÉCIMA QUINTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','OCS nº 150/2020 Contrato SRM nº 4400004294').
clause_of('c150_2020_main_00135','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',135,'CLÁUSULA DÉCIMA QUINTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','OCS nº 150/2020 Contrato SRM nº 4400004294').
contract_source_location('doc_ocs_150_2020',135,pages([14])).
contract_provenance('c150_2020_main_00135','doc_ocs_150_2020',paragraphs([135])).
contract_provenance_page('c150_2020_main_00135','doc_ocs_150_2020',pages([14])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00136','CLÁUSULA DÉCIMA QUINTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','Parágrafo Primeiro É vedada a sucessão contratual, salvo nas hipóteses em que a CONTRATADA realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
clause_of('c150_2020_main_00136','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',136,'CLÁUSULA DÉCIMA QUINTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','Parágrafo Primeiro É vedada a sucessão contratual, salvo nas hipóteses em que a CONTRATADA realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
contract_source_location('doc_ocs_150_2020',136,pages([14])).
contract_provenance('c150_2020_main_00136','doc_ocs_150_2020',paragraphs([136])).
contract_provenance_page('c150_2020_main_00136','doc_ocs_150_2020',pages([14])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00137','CLÁUSULA DÉCIMA QUINTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
clause_of('c150_2020_main_00137','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',137,'CLÁUSULA DÉCIMA QUINTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
contract_source_location('doc_ocs_150_2020',137,pages([14])).
contract_provenance('c150_2020_main_00137','doc_ocs_150_2020',paragraphs([137])).
contract_provenance_page('c150_2020_main_00137','doc_ocs_150_2020',pages([14])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00138','CLÁUSULA DÉCIMA QUINTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','II. manutenção de todas as condições contratuais e requisitos de habilitação originais, previstos no Edital.').
clause_of('c150_2020_main_00138','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',138,'CLÁUSULA DÉCIMA QUINTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','II. manutenção de todas as condições contratuais e requisitos de habilitação originais, previstos no Edital.').
contract_source_location('doc_ocs_150_2020',138,pages([14])).
contract_provenance('c150_2020_main_00138','doc_ocs_150_2020',paragraphs([138])).
contract_provenance_page('c150_2020_main_00138','doc_ocs_150_2020',pages([14])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00139','CLÁUSULA DÉCIMA QUINTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
clause_of('c150_2020_main_00139','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',139,'CLÁUSULA DÉCIMA QUINTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
contract_source_location('doc_ocs_150_2020',139,pages([14])).
contract_provenance('c150_2020_main_00139','doc_ocs_150_2020',paragraphs([139])).
contract_provenance_page('c150_2020_main_00139','doc_ocs_150_2020',pages([14])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00140','CLÁUSULA DÉCIMA QUINTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
clause_of('c150_2020_main_00140','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',140,'CLÁUSULA DÉCIMA QUINTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
contract_source_location('doc_ocs_150_2020',140,pages([14])).
contract_provenance('c150_2020_main_00140','doc_ocs_150_2020',paragraphs([140])).
contract_provenance_page('c150_2020_main_00140','doc_ocs_150_2020',pages([14])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00141','CLÁUSULA DÉCIMA SEXTA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, a CONTRATADA ficará sujeita às seguintes penalidades:').
clause_of('c150_2020_main_00141','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',141,'CLÁUSULA DÉCIMA SEXTA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, a CONTRATADA ficará sujeita às seguintes penalidades:').
contract_source_location('doc_ocs_150_2020',141,pages([14])).
contract_provenance('c150_2020_main_00141','doc_ocs_150_2020',paragraphs([141])).
contract_provenance_page('c150_2020_main_00141','doc_ocs_150_2020',pages([14])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00142','CLÁUSULA DÉCIMA SEXTA – PENALIDADES','I. advertência;').
clause_of('c150_2020_main_00142','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',142,'CLÁUSULA DÉCIMA SEXTA – PENALIDADES','I. advertência;').
contract_source_location('doc_ocs_150_2020',142,pages([14])).
contract_provenance('c150_2020_main_00142','doc_ocs_150_2020',paragraphs([142])).
contract_provenance_page('c150_2020_main_00142','doc_ocs_150_2020',pages([14])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00143','CLÁUSULA DÉCIMA SEXTA – PENALIDADES','II. multa: a) de 1%, para o caso de ajuste de pagamento ultrapassar o limite do item 6.1.4 das Especificações Técnicas (Anexo I do Edital), por hora de atraso até o limite de 30% do valor global do contrato; b) de até 10 % (dez por cento), incidente sobre o valor total do Contrato, em virtude de qualquer descumprimento contratual não previsto na alínea anterior, apurada de acordo com a gravidade da infração; e').
clause_of('c150_2020_main_00143','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',143,'CLÁUSULA DÉCIMA SEXTA – PENALIDADES','II. multa: a) de 1%, para o caso de ajuste de pagamento ultrapassar o limite do item 6.1.4 das Especificações Técnicas (Anexo I do Edital), por hora de atraso até o limite de 30% do valor global do contrato; b) de até 10 % (dez por cento), incidente sobre o valor total do Contrato, em virtude de qualquer descumprimento contratual não previsto na alínea anterior, apurada de acordo com a gravidade da infração; e').
contract_source_location('doc_ocs_150_2020',143,pages([14])).
contract_provenance('c150_2020_main_00143','doc_ocs_150_2020',paragraphs([143])).
contract_provenance_page('c150_2020_main_00143','doc_ocs_150_2020',pages([14])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00144','CLÁUSULA DÉCIMA SEXTA – PENALIDADES','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
clause_of('c150_2020_main_00144','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',144,'CLÁUSULA DÉCIMA SEXTA – PENALIDADES','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
contract_source_location('doc_ocs_150_2020',144,pages([14])).
contract_provenance('c150_2020_main_00144','doc_ocs_150_2020',paragraphs([144])).
contract_provenance_page('c150_2020_main_00144','doc_ocs_150_2020',pages([14])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00145','CLÁUSULA DÉCIMA SEXTA – PENALIDADES','Parágrafo Primeiro As penalidades indicadas nesta Cláusula somente poderão ser aplicadas após procedimento administrativo, e desde que assegurados o contraditório e a ampla defesa, facultada à CONTRATADA a defesa prévia, no prazo de 10 (dez) dias úteis.').
clause_of('c150_2020_main_00145','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',145,'CLÁUSULA DÉCIMA SEXTA – PENALIDADES','Parágrafo Primeiro As penalidades indicadas nesta Cláusula somente poderão ser aplicadas após procedimento administrativo, e desde que assegurados o contraditório e a ampla defesa, facultada à CONTRATADA a defesa prévia, no prazo de 10 (dez) dias úteis.').
contract_source_location('doc_ocs_150_2020',145,pages([14])).
contract_provenance('c150_2020_main_00145','doc_ocs_150_2020',paragraphs([145])).
contract_provenance_page('c150_2020_main_00145','doc_ocs_150_2020',pages([14])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00146','CLÁUSULA DÉCIMA SEXTA – PENALIDADES','Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
clause_of('c150_2020_main_00146','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',146,'CLÁUSULA DÉCIMA SEXTA – PENALIDADES','Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
contract_source_location('doc_ocs_150_2020',146,pages([14])).
contract_provenance('c150_2020_main_00146','doc_ocs_150_2020',paragraphs([146])).
contract_provenance_page('c150_2020_main_00146','doc_ocs_150_2020',pages([14])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00147','CLÁUSULA DÉCIMA SEXTA – PENALIDADES','OCS nº 150/2020 Contrato SRM nº 4400004294').
clause_of('c150_2020_main_00147','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',147,'CLÁUSULA DÉCIMA SEXTA – PENALIDADES','OCS nº 150/2020 Contrato SRM nº 4400004294').
contract_source_location('doc_ocs_150_2020',147,pages([15])).
contract_provenance('c150_2020_main_00147','doc_ocs_150_2020',paragraphs([147])).
contract_provenance_page('c150_2020_main_00147','doc_ocs_150_2020',pages([15])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00148','CLÁUSULA DÉCIMA SEXTA – PENALIDADES','Parágrafo Segundo Contra a decisão de aplicação de penalidade, a CONTRATADA poderá interpor o recurso cabível, na forma e no prazo previstos no Regulamento de Formalização, Execução e Fiscalização de Contratos Administrativos do Sistema BNDES.').
clause_of('c150_2020_main_00148','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',148,'CLÁUSULA DÉCIMA SEXTA – PENALIDADES','Parágrafo Segundo Contra a decisão de aplicação de penalidade, a CONTRATADA poderá interpor o recurso cabível, na forma e no prazo previstos no Regulamento de Formalização, Execução e Fiscalização de Contratos Administrativos do Sistema BNDES.').
contract_source_location('doc_ocs_150_2020',148,pages([15])).
contract_provenance('c150_2020_main_00148','doc_ocs_150_2020',paragraphs([148])).
contract_provenance_page('c150_2020_main_00148','doc_ocs_150_2020',pages([15])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00149','CLÁUSULA DÉCIMA SEXTA – PENALIDADES','Parágrafo Terceiro A imposição de sanção prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
clause_of('c150_2020_main_00149','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',149,'CLÁUSULA DÉCIMA SEXTA – PENALIDADES','Parágrafo Terceiro A imposição de sanção prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
contract_source_location('doc_ocs_150_2020',149,pages([15])).
contract_provenance('c150_2020_main_00149','doc_ocs_150_2020',paragraphs([149])).
contract_provenance_page('c150_2020_main_00149','doc_ocs_150_2020',pages([15])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00150','CLÁUSULA DÉCIMA SEXTA – PENALIDADES','Parágrafo Quarto A multa prevista nesta Cláusula poderá ser aplicada juntamente com as demais penalidades.').
clause_of('c150_2020_main_00150','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',150,'CLÁUSULA DÉCIMA SEXTA – PENALIDADES','Parágrafo Quarto A multa prevista nesta Cláusula poderá ser aplicada juntamente com as demais penalidades.').
contract_source_location('doc_ocs_150_2020',150,pages([15])).
contract_provenance('c150_2020_main_00150','doc_ocs_150_2020',paragraphs([150])).
contract_provenance_page('c150_2020_main_00150','doc_ocs_150_2020',pages([15])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00151','CLÁUSULA DÉCIMA SEXTA – PENALIDADES','Parágrafo Quinto A multa aplicada à CONTRATADA e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ela devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
clause_of('c150_2020_main_00151','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',151,'CLÁUSULA DÉCIMA SEXTA – PENALIDADES','Parágrafo Quinto A multa aplicada à CONTRATADA e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ela devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
contract_source_location('doc_ocs_150_2020',151,pages([15])).
contract_provenance('c150_2020_main_00151','doc_ocs_150_2020',paragraphs([151])).
contract_provenance_page('c150_2020_main_00151','doc_ocs_150_2020',pages([15])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00152','CLÁUSULA DÉCIMA SEXTA – PENALIDADES','Parágrafo Sexto No caso de uso indevido de informações sigilosas, observar-se-ão, no que couber, os termos da Lei nº 12.527/2011 e do Decreto nº 7.724/2012.').
clause_of('c150_2020_main_00152','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',152,'CLÁUSULA DÉCIMA SEXTA – PENALIDADES','Parágrafo Sexto No caso de uso indevido de informações sigilosas, observar-se-ão, no que couber, os termos da Lei nº 12.527/2011 e do Decreto nº 7.724/2012.').
contract_source_location('doc_ocs_150_2020',152,pages([15])).
contract_provenance('c150_2020_main_00152','doc_ocs_150_2020',paragraphs([152])).
contract_provenance_page('c150_2020_main_00152','doc_ocs_150_2020',pages([15])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00153','CLÁUSULA DÉCIMA SEXTA – PENALIDADES','Parágrafo Sétimo No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se-ão os termos da Lei nº 12.846/2013.').
clause_of('c150_2020_main_00153','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',153,'CLÁUSULA DÉCIMA SEXTA – PENALIDADES','Parágrafo Sétimo No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se-ão os termos da Lei nº 12.846/2013.').
contract_source_location('doc_ocs_150_2020',153,pages([15])).
contract_provenance('c150_2020_main_00153','doc_ocs_150_2020',paragraphs([153])).
contract_provenance_page('c150_2020_main_00153','doc_ocs_150_2020',pages([15])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00154','CLÁUSULA DÉCIMA SEXTA – PENALIDADES','Parágrafo Oitavo A sanção prevista no Inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
clause_of('c150_2020_main_00154','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',154,'CLÁUSULA DÉCIMA SEXTA – PENALIDADES','Parágrafo Oitavo A sanção prevista no Inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
contract_source_location('doc_ocs_150_2020',154,pages([15])).
contract_provenance('c150_2020_main_00154','doc_ocs_150_2020',paragraphs([154])).
contract_provenance_page('c150_2020_main_00154','doc_ocs_150_2020',pages([15])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00155','CLÁUSULA DÉCIMA SEXTA – PENALIDADES','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
clause_of('c150_2020_main_00155','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',155,'CLÁUSULA DÉCIMA SEXTA – PENALIDADES','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
contract_source_location('doc_ocs_150_2020',155,pages([15])).
contract_provenance('c150_2020_main_00155','doc_ocs_150_2020',paragraphs([155])).
contract_provenance_page('c150_2020_main_00155','doc_ocs_150_2020',pages([15])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00156','CLÁUSULA DÉCIMA SEXTA – PENALIDADES','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
clause_of('c150_2020_main_00156','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',156,'CLÁUSULA DÉCIMA SEXTA – PENALIDADES','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
contract_source_location('doc_ocs_150_2020',156,pages([15])).
contract_provenance('c150_2020_main_00156','doc_ocs_150_2020',paragraphs([156])).
contract_provenance_page('c150_2020_main_00156','doc_ocs_150_2020',pages([15])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00157','CLÁUSULA DÉCIMA SEXTA – PENALIDADES','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
clause_of('c150_2020_main_00157','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',157,'CLÁUSULA DÉCIMA SEXTA – PENALIDADES','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
contract_source_location('doc_ocs_150_2020',157,pages([15])).
contract_provenance('c150_2020_main_00157','doc_ocs_150_2020',paragraphs([157])).
contract_provenance_page('c150_2020_main_00157','doc_ocs_150_2020',pages([15])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00158','CLÁUSULA DÉCIMA SÉTIMA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que: Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
clause_of('c150_2020_main_00158','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',158,'CLÁUSULA DÉCIMA SÉTIMA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que: Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
contract_source_location('doc_ocs_150_2020',158,pages([15])).
contract_provenance('c150_2020_main_00158','doc_ocs_150_2020',paragraphs([158])).
contract_provenance_page('c150_2020_main_00158','doc_ocs_150_2020',pages([15])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00159','CLÁUSULA DÉCIMA SÉTIMA – ALTERAÇÕES CONTRATUAIS','OCS nº 150/2020 Contrato SRM nº 4400004294').
clause_of('c150_2020_main_00159','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',159,'CLÁUSULA DÉCIMA SÉTIMA – ALTERAÇÕES CONTRATUAIS','OCS nº 150/2020 Contrato SRM nº 4400004294').
contract_source_location('doc_ocs_150_2020',159,pages([16])).
contract_provenance('c150_2020_main_00159','doc_ocs_150_2020',paragraphs([159])).
contract_provenance_page('c150_2020_main_00159','doc_ocs_150_2020',pages([16])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00160','CLÁUSULA DÉCIMA SÉTIMA – ALTERAÇÕES CONTRATUAIS','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
clause_of('c150_2020_main_00160','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',160,'CLÁUSULA DÉCIMA SÉTIMA – ALTERAÇÕES CONTRATUAIS','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
contract_source_location('doc_ocs_150_2020',160,pages([16])).
contract_provenance('c150_2020_main_00160','doc_ocs_150_2020',paragraphs([160])).
contract_provenance_page('c150_2020_main_00160','doc_ocs_150_2020',pages([16])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00161','CLÁUSULA DÉCIMA SÉTIMA – ALTERAÇÕES CONTRATUAIS','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
clause_of('c150_2020_main_00161','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',161,'CLÁUSULA DÉCIMA SÉTIMA – ALTERAÇÕES CONTRATUAIS','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
contract_source_location('doc_ocs_150_2020',161,pages([16])).
contract_provenance('c150_2020_main_00161','doc_ocs_150_2020',paragraphs([161])).
contract_provenance_page('c150_2020_main_00161','doc_ocs_150_2020',pages([16])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00162','CLÁUSULA DÉCIMA SÉTIMA – ALTERAÇÕES CONTRATUAIS','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
clause_of('c150_2020_main_00162','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',162,'CLÁUSULA DÉCIMA SÉTIMA – ALTERAÇÕES CONTRATUAIS','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
contract_source_location('doc_ocs_150_2020',162,pages([16])).
contract_provenance('c150_2020_main_00162','doc_ocs_150_2020',paragraphs([162])).
contract_provenance_page('c150_2020_main_00162','doc_ocs_150_2020',pages([16])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00163','CLÁUSULA DÉCIMA SÉTIMA – ALTERAÇÕES CONTRATUAIS','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no').
clause_of('c150_2020_main_00163','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',163,'CLÁUSULA DÉCIMA SÉTIMA – ALTERAÇÕES CONTRATUAIS','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no').
contract_source_location('doc_ocs_150_2020',163,pages([16])).
contract_provenance('c150_2020_main_00163','doc_ocs_150_2020',paragraphs([163])).
contract_provenance_page('c150_2020_main_00163','doc_ocs_150_2020',pages([16])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00164','CLÁUSULA DÉCIMA SÉTIMA – ALTERAÇÕES CONTRATUAIS','Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
clause_of('c150_2020_main_00164','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',164,'CLÁUSULA DÉCIMA SÉTIMA – ALTERAÇÕES CONTRATUAIS','Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
contract_source_location('doc_ocs_150_2020',164,pages([16])).
contract_provenance('c150_2020_main_00164','doc_ocs_150_2020',paragraphs([164])).
contract_provenance_page('c150_2020_main_00164','doc_ocs_150_2020',pages([16])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00165','CLÁUSULA DÉCIMA SÉTIMA – ALTERAÇÕES CONTRATUAIS','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento e os pequenos ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato, que poderão ser formalizados por meio epistolar.').
clause_of('c150_2020_main_00165','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',165,'CLÁUSULA DÉCIMA SÉTIMA – ALTERAÇÕES CONTRATUAIS','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento e os pequenos ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato, que poderão ser formalizados por meio epistolar.').
contract_source_location('doc_ocs_150_2020',165,pages([16])).
contract_provenance('c150_2020_main_00165','doc_ocs_150_2020',paragraphs([165])).
contract_provenance_page('c150_2020_main_00165','doc_ocs_150_2020',pages([16])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00166','CLÁUSULA DÉCIMA OITAVA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, convencionando-se, ainda, que é cabível a sua resolução:').
clause_of('c150_2020_main_00166','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',166,'CLÁUSULA DÉCIMA OITAVA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, convencionando-se, ainda, que é cabível a sua resolução:').
contract_source_location('doc_ocs_150_2020',166,pages([16])).
contract_provenance('c150_2020_main_00166','doc_ocs_150_2020',paragraphs([166])).
contract_provenance_page('c150_2020_main_00166','doc_ocs_150_2020',pages([16])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00167','CLÁUSULA DÉCIMA OITAVA – EXTINÇÃO DO CONTRATO','I. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
clause_of('c150_2020_main_00167','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',167,'CLÁUSULA DÉCIMA OITAVA – EXTINÇÃO DO CONTRATO','I. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
contract_source_location('doc_ocs_150_2020',167,pages([16])).
contract_provenance('c150_2020_main_00167','doc_ocs_150_2020',paragraphs([167])).
contract_provenance_page('c150_2020_main_00167','doc_ocs_150_2020',pages([16])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00168','CLÁUSULA DÉCIMA OITAVA – EXTINÇÃO DO CONTRATO','II. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
clause_of('c150_2020_main_00168','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',168,'CLÁUSULA DÉCIMA OITAVA – EXTINÇÃO DO CONTRATO','II. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
contract_source_location('doc_ocs_150_2020',168,pages([16])).
contract_provenance('c150_2020_main_00168','doc_ocs_150_2020',paragraphs([168])).
contract_provenance_page('c150_2020_main_00168','doc_ocs_150_2020',pages([16])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00169','CLÁUSULA DÉCIMA OITAVA – EXTINÇÃO DO CONTRATO','III. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
clause_of('c150_2020_main_00169','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',169,'CLÁUSULA DÉCIMA OITAVA – EXTINÇÃO DO CONTRATO','III. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
contract_source_location('doc_ocs_150_2020',169,pages([16])).
contract_provenance('c150_2020_main_00169','doc_ocs_150_2020',paragraphs([169])).
contract_provenance_page('c150_2020_main_00169','doc_ocs_150_2020',pages([16])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00170','CLÁUSULA DÉCIMA OITAVA – EXTINÇÃO DO CONTRATO','IV. quando for decretada a falência da CONTRATADA;').
clause_of('c150_2020_main_00170','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',170,'CLÁUSULA DÉCIMA OITAVA – EXTINÇÃO DO CONTRATO','IV. quando for decretada a falência da CONTRATADA;').
contract_source_location('doc_ocs_150_2020',170,pages([16])).
contract_provenance('c150_2020_main_00170','doc_ocs_150_2020',paragraphs([170])).
contract_provenance_page('c150_2020_main_00170','doc_ocs_150_2020',pages([16])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00171','CLÁUSULA DÉCIMA OITAVA – EXTINÇÃO DO CONTRATO','V. caso a CONTRATADA perca uma das condições de habilitação exigidas quando da contratação;').
clause_of('c150_2020_main_00171','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',171,'CLÁUSULA DÉCIMA OITAVA – EXTINÇÃO DO CONTRATO','V. caso a CONTRATADA perca uma das condições de habilitação exigidas quando da contratação;').
contract_source_location('doc_ocs_150_2020',171,pages([16])).
contract_provenance('c150_2020_main_00171','doc_ocs_150_2020',paragraphs([171])).
contract_provenance_page('c150_2020_main_00171','doc_ocs_150_2020',pages([16])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00172','CLÁUSULA DÉCIMA OITAVA – EXTINÇÃO DO CONTRATO','VI. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação; Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
clause_of('c150_2020_main_00172','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',172,'CLÁUSULA DÉCIMA OITAVA – EXTINÇÃO DO CONTRATO','VI. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação; Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
contract_source_location('doc_ocs_150_2020',172,pages([16])).
contract_provenance('c150_2020_main_00172','doc_ocs_150_2020',paragraphs([172])).
contract_provenance_page('c150_2020_main_00172','doc_ocs_150_2020',pages([16])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00173','CLÁUSULA DÉCIMA OITAVA – EXTINÇÃO DO CONTRATO','OCS nº 150/2020 Contrato SRM nº 4400004294').
clause_of('c150_2020_main_00173','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',173,'CLÁUSULA DÉCIMA OITAVA – EXTINÇÃO DO CONTRATO','OCS nº 150/2020 Contrato SRM nº 4400004294').
contract_source_location('doc_ocs_150_2020',173,pages([17])).
contract_provenance('c150_2020_main_00173','doc_ocs_150_2020',paragraphs([173])).
contract_provenance_page('c150_2020_main_00173','doc_ocs_150_2020',pages([17])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00174','CLÁUSULA DÉCIMA OITAVA – EXTINÇÃO DO CONTRATO','VII. caso a CONTRATADA seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
clause_of('c150_2020_main_00174','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',174,'CLÁUSULA DÉCIMA OITAVA – EXTINÇÃO DO CONTRATO','VII. caso a CONTRATADA seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
contract_source_location('doc_ocs_150_2020',174,pages([17])).
contract_provenance('c150_2020_main_00174','doc_ocs_150_2020',paragraphs([174])).
contract_provenance_page('c150_2020_main_00174','doc_ocs_150_2020',pages([17])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00175','CLÁUSULA DÉCIMA OITAVA – EXTINÇÃO DO CONTRATO','VIII. em função da suspensão do direito de a CONTRATADA licitar ou contratar com o BNDES;').
clause_of('c150_2020_main_00175','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',175,'CLÁUSULA DÉCIMA OITAVA – EXTINÇÃO DO CONTRATO','VIII. em função da suspensão do direito de a CONTRATADA licitar ou contratar com o BNDES;').
contract_source_location('doc_ocs_150_2020',175,pages([17])).
contract_provenance('c150_2020_main_00175','doc_ocs_150_2020',paragraphs([175])).
contract_provenance_page('c150_2020_main_00175','doc_ocs_150_2020',pages([17])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00176','CLÁUSULA DÉCIMA OITAVA – EXTINÇÃO DO CONTRATO','IX. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei n.º 12.846/2013, cometido pela CONTRATADA no processo de contratação ou por ocasião da execução contratual;').
clause_of('c150_2020_main_00176','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',176,'CLÁUSULA DÉCIMA OITAVA – EXTINÇÃO DO CONTRATO','IX. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei n.º 12.846/2013, cometido pela CONTRATADA no processo de contratação ou por ocasião da execução contratual;').
contract_source_location('doc_ocs_150_2020',176,pages([17])).
contract_provenance('c150_2020_main_00176','doc_ocs_150_2020',paragraphs([176])).
contract_provenance_page('c150_2020_main_00176','doc_ocs_150_2020',pages([17])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00177','CLÁUSULA DÉCIMA OITAVA – EXTINÇÃO DO CONTRATO','X. em razão da dissolução da CONTRATADA; e').
clause_of('c150_2020_main_00177','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',177,'CLÁUSULA DÉCIMA OITAVA – EXTINÇÃO DO CONTRATO','X. em razão da dissolução da CONTRATADA; e').
contract_source_location('doc_ocs_150_2020',177,pages([17])).
contract_provenance('c150_2020_main_00177','doc_ocs_150_2020',paragraphs([177])).
contract_provenance_page('c150_2020_main_00177','doc_ocs_150_2020',pages([17])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00178','CLÁUSULA DÉCIMA OITAVA – EXTINÇÃO DO CONTRATO','XI. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
clause_of('c150_2020_main_00178','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',178,'CLÁUSULA DÉCIMA OITAVA – EXTINÇÃO DO CONTRATO','XI. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
contract_source_location('doc_ocs_150_2020',178,pages([17])).
contract_provenance('c150_2020_main_00178','doc_ocs_150_2020',paragraphs([178])).
contract_provenance_page('c150_2020_main_00178','doc_ocs_150_2020',pages([17])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00179','CLÁUSULA DÉCIMA OITAVA – EXTINÇÃO DO CONTRATO','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
clause_of('c150_2020_main_00179','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',179,'CLÁUSULA DÉCIMA OITAVA – EXTINÇÃO DO CONTRATO','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
contract_source_location('doc_ocs_150_2020',179,pages([17])).
contract_provenance('c150_2020_main_00179','doc_ocs_150_2020',paragraphs([179])).
contract_provenance_page('c150_2020_main_00179','doc_ocs_150_2020',pages([17])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00180','CLÁUSULA DÉCIMA OITAVA – EXTINÇÃO DO CONTRATO','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato e oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
clause_of('c150_2020_main_00180','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',180,'CLÁUSULA DÉCIMA OITAVA – EXTINÇÃO DO CONTRATO','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato e oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
contract_source_location('doc_ocs_150_2020',180,pages([17])).
contract_provenance('c150_2020_main_00180','doc_ocs_150_2020',paragraphs([180])).
contract_provenance_page('c150_2020_main_00180','doc_ocs_150_2020',pages([17])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00181','CLÁUSULA DÉCIMA NONA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
clause_of('c150_2020_main_00181','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',181,'CLÁUSULA DÉCIMA NONA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
contract_source_location('doc_ocs_150_2020',181,pages([17])).
contract_provenance('c150_2020_main_00181','doc_ocs_150_2020',paragraphs([181])).
contract_provenance_page('c150_2020_main_00181','doc_ocs_150_2020',pages([17])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00182','CLÁUSULA DÉCIMA NONA – DISPOSIÇÕES FINAIS','Parágrafo Primeiro Integram este Contrato, o Termo de Referência, a Proposta da CONTRATADA, a Matriz de Riscos, e os Termos de Confidencialidade, respectivamente, Anexos I, II, III e IV ao presente Instrumento, no que com este não colidir, bem como com as disposições legais aplicáveis, observando-se que, ocorrendo conflitos de interpretação entre as disposições contratuais e de seus anexos, prevalecerá o disposto no Contrato e na legislação em vigor.').
clause_of('c150_2020_main_00182','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',182,'CLÁUSULA DÉCIMA NONA – DISPOSIÇÕES FINAIS','Parágrafo Primeiro Integram este Contrato, o Termo de Referência, a Proposta da CONTRATADA, a Matriz de Riscos, e os Termos de Confidencialidade, respectivamente, Anexos I, II, III e IV ao presente Instrumento, no que com este não colidir, bem como com as disposições legais aplicáveis, observando-se que, ocorrendo conflitos de interpretação entre as disposições contratuais e de seus anexos, prevalecerá o disposto no Contrato e na legislação em vigor.').
contract_source_location('doc_ocs_150_2020',182,pages([17])).
contract_provenance('c150_2020_main_00182','doc_ocs_150_2020',paragraphs([182])).
contract_provenance_page('c150_2020_main_00182','doc_ocs_150_2020',pages([17])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00183','CLÁUSULA DÉCIMA NONA – DISPOSIÇÕES FINAIS','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
clause_of('c150_2020_main_00183','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',183,'CLÁUSULA DÉCIMA NONA – DISPOSIÇÕES FINAIS','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
contract_source_location('doc_ocs_150_2020',183,pages([17])).
contract_provenance('c150_2020_main_00183','doc_ocs_150_2020',paragraphs([183])).
contract_provenance_page('c150_2020_main_00183','doc_ocs_150_2020',pages([17])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00184','CLÁUSULA VIGÉSIMA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
clause_of('c150_2020_main_00184','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',184,'CLÁUSULA VIGÉSIMA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
contract_source_location('doc_ocs_150_2020',184,pages([17])).
contract_provenance('c150_2020_main_00184','doc_ocs_150_2020',paragraphs([184])).
contract_provenance_page('c150_2020_main_00184','doc_ocs_150_2020',pages([17])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00185','CLÁUSULA VIGÉSIMA – FORO','Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
clause_of('c150_2020_main_00185','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',185,'CLÁUSULA VIGÉSIMA – FORO','Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
contract_source_location('doc_ocs_150_2020',185,pages([17])).
contract_provenance('c150_2020_main_00185','doc_ocs_150_2020',paragraphs([185])).
contract_provenance_page('c150_2020_main_00185','doc_ocs_150_2020',pages([17])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00186','CLÁUSULA VIGÉSIMA – FORO','OCS nº 150/2020 Contrato SRM nº 4400004294').
clause_of('c150_2020_main_00186','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',186,'CLÁUSULA VIGÉSIMA – FORO','OCS nº 150/2020 Contrato SRM nº 4400004294').
contract_source_location('doc_ocs_150_2020',186,pages([18])).
contract_provenance('c150_2020_main_00186','doc_ocs_150_2020',paragraphs([186])).
contract_provenance_page('c150_2020_main_00186','doc_ocs_150_2020',pages([18])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00187','CLÁUSULA VIGÉSIMA – FORO','As folhas deste Contrato são conferidas por Marcio Oliveira da Rocha, advogado do BNDES, apenas para a conferência de sua redação, por autorização do representante legal que o assina.').
clause_of('c150_2020_main_00187','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',187,'CLÁUSULA VIGÉSIMA – FORO','As folhas deste Contrato são conferidas por Marcio Oliveira da Rocha, advogado do BNDES, apenas para a conferência de sua redação, por autorização do representante legal que o assina.').
contract_source_location('doc_ocs_150_2020',187,pages([18])).
contract_provenance('c150_2020_main_00187','doc_ocs_150_2020',paragraphs([187])).
contract_provenance_page('c150_2020_main_00187','doc_ocs_150_2020',pages([18])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00188','CLÁUSULA VIGÉSIMA – FORO','E, por estarem assim justos e contratados, firmam o presente Instrumento, redigido em 2 (duas) vias de igual teor e forma, para um só efeito, juntamente com as testemunhas abaixo.').
clause_of('c150_2020_main_00188','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',188,'CLÁUSULA VIGÉSIMA – FORO','E, por estarem assim justos e contratados, firmam o presente Instrumento, redigido em 2 (duas) vias de igual teor e forma, para um só efeito, juntamente com as testemunhas abaixo.').
contract_source_location('doc_ocs_150_2020',188,pages([18])).
contract_provenance('c150_2020_main_00188','doc_ocs_150_2020',paragraphs([188])).
contract_provenance_page('c150_2020_main_00188','doc_ocs_150_2020',pages([18])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00189','CLÁUSULA VIGÉSIMA – FORO','As partes consideram, para todos os efeitos, a data da última assinatura, como a da formalização jurídica deste instrumento.').
clause_of('c150_2020_main_00189','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',189,'CLÁUSULA VIGÉSIMA – FORO','As partes consideram, para todos os efeitos, a data da última assinatura, como a da formalização jurídica deste instrumento.').
contract_source_location('doc_ocs_150_2020',189,pages([18])).
contract_provenance('c150_2020_main_00189','doc_ocs_150_2020',paragraphs([189])).
contract_provenance_page('c150_2020_main_00189','doc_ocs_150_2020',pages([18])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00190','CLÁUSULA VIGÉSIMA – FORO','Rio de Janeiro, ____ de Julho de 2020. Assinado de forma digital Assinado de forma digital por FERNANDO PASSERI por FERNANDO PASSERI HERILMAR HERILMAR POMPERMAYER LAVRADO:00486757 LAVRADO:00486757765 POMPERMAYER FREIRE:00181257785 Dados: 2020.07.16 13:05:39 Dados: 2020.07.09 09:42:34 -03''00'' FREIRE:00181257785 -03''00'' __________________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
clause_of('c150_2020_main_00190','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',190,'CLÁUSULA VIGÉSIMA – FORO','Rio de Janeiro, ____ de Julho de 2020. Assinado de forma digital Assinado de forma digital por FERNANDO PASSERI por FERNANDO PASSERI HERILMAR HERILMAR POMPERMAYER LAVRADO:00486757 LAVRADO:00486757765 POMPERMAYER FREIRE:00181257785 Dados: 2020.07.16 13:05:39 Dados: 2020.07.09 09:42:34 -03''00'' FREIRE:00181257785 -03''00'' __________________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
contract_source_location('doc_ocs_150_2020',190,pages([18])).
contract_provenance('c150_2020_main_00190','doc_ocs_150_2020',paragraphs([190])).
contract_provenance_page('c150_2020_main_00190','doc_ocs_150_2020',pages([18])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00191','CLÁUSULA VIGÉSIMA – FORO','ANDREA RIBEIRO Assinado de forma digital por ANDREA RIBEIRO QUADROS:83919635787 QUADROS:83919635787 Dados: 2020.07.08 12:56:58 -03''00'' __________________________________________________________________________ BRQ SOLUÇÕES EM INFORMÁTICA S.A.').
clause_of('c150_2020_main_00191','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',191,'CLÁUSULA VIGÉSIMA – FORO','ANDREA RIBEIRO Assinado de forma digital por ANDREA RIBEIRO QUADROS:83919635787 QUADROS:83919635787 Dados: 2020.07.08 12:56:58 -03''00'' __________________________________________________________________________ BRQ SOLUÇÕES EM INFORMÁTICA S.A.').
contract_source_location('doc_ocs_150_2020',191,pages([18])).
contract_provenance('c150_2020_main_00191','doc_ocs_150_2020',paragraphs([191])).
contract_provenance_page('c150_2020_main_00191','doc_ocs_150_2020',pages([18])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00192','CLÁUSULA VIGÉSIMA – FORO','Testemunhas:').
clause_of('c150_2020_main_00192','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',192,'CLÁUSULA VIGÉSIMA – FORO','Testemunhas:').
contract_source_location('doc_ocs_150_2020',192,pages([18])).
contract_provenance('c150_2020_main_00192','doc_ocs_150_2020',paragraphs([192])).
contract_provenance_page('c150_2020_main_00192','doc_ocs_150_2020',pages([18])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00193','CLÁUSULA VIGÉSIMA – FORO','_________________________________ _________________________________ Nome/CPF: Nome/CPF:').
clause_of('c150_2020_main_00193','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',193,'CLÁUSULA VIGÉSIMA – FORO','_________________________________ _________________________________ Nome/CPF: Nome/CPF:').
contract_source_location('doc_ocs_150_2020',193,pages([18])).
contract_provenance('c150_2020_main_00193','doc_ocs_150_2020',paragraphs([193])).
contract_provenance_page('c150_2020_main_00193','doc_ocs_150_2020',pages([18])).
contract_clause('contrato_ocs_150_2020','c150_2020_main_00194','CLÁUSULA VIGÉSIMA – FORO','Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
clause_of('c150_2020_main_00194','contrato_ocs_150_2020').
contract_source_unit('doc_ocs_150_2020',194,'CLÁUSULA VIGÉSIMA – FORO','Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
contract_source_location('doc_ocs_150_2020',194,pages([18])).
contract_provenance('c150_2020_main_00194','doc_ocs_150_2020',paragraphs([194])).
contract_provenance_page('c150_2020_main_00194','doc_ocs_150_2020',pages([18])).
contract_clause('contrato_ocs_150_2020','c150_2020_et_00001','Preambulo','OCS nº 150/2020 Contrato SRM nº 4400004294').
clause_of('c150_2020_et_00001','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',1,'OCS nº 150/2020 Contrato SRM nº 4400004294').
et_source_item('et_ocs_150_2020',1,'pagina_19').
et_source_location('et_ocs_150_2020',1,pages([19])).
et_specification('et_ocs_150_2020',1,'red_hat_linux_subscription_and_support','documented_item','OCS nº 150/2020 Contrato SRM nº 4400004294').
et_provenance('c150_2020_et_00001','et_ocs_150_2020',paragraphs([1])).
et_provenance_page('c150_2020_et_00001','et_ocs_150_2020',pages([19])).
et_clause_scope('c150_2020_et_00001','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00002','Preambulo','CONTRATO Nº 150/2020 ANEXO I – TERMO DE REFERÊNCIA').
clause_of('c150_2020_et_00002','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',2,'CONTRATO Nº 150/2020 ANEXO I – TERMO DE REFERÊNCIA').
et_source_item('et_ocs_150_2020',2,'pagina_19').
et_source_location('et_ocs_150_2020',2,pages([19])).
et_specification('et_ocs_150_2020',2,'red_hat_linux_subscription_and_support','documented_item','CONTRATO Nº 150/2020 ANEXO I – TERMO DE REFERÊNCIA').
et_provenance('c150_2020_et_00002','et_ocs_150_2020',paragraphs([2])).
et_provenance_page('c150_2020_et_00002','et_ocs_150_2020',pages([19])).
et_clause_scope('c150_2020_et_00002','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00003','ET 1','1. OBJETO').
clause_of('c150_2020_et_00003','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',3,'1. OBJETO').
et_source_item('et_ocs_150_2020',3,'1').
et_source_location('et_ocs_150_2020',3,pages([19])).
et_specification('et_ocs_150_2020',3,'red_hat_linux_subscription_and_support','documented_item','1. OBJETO').
et_provenance('c150_2020_et_00003','et_ocs_150_2020',paragraphs([3])).
et_provenance_page('c150_2020_et_00003','et_ocs_150_2020',pages([19])).
et_clause_scope('c150_2020_et_00003','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00004','ET 1.1','1.1. Contratação de serviços de subscrições de serviços de atualização e suporte do sistema operacional Red Hat Enterprise Linux with Smart Management, nas quantidades e especificações descritas na tabela a seguir: Item Código Tipo de Subscrição Tipo de Resilient Qtd Suporte Storage RH00021F3 Virtual Datacenter Premium Sim 28 RH00006F3 Virtual Datacenter Premium Não 10 RH00022F3 Virtual Datacenter Standard Sim 10 RH00007F3 Virtual Datacenter Standard Não 4 RH00008F3 Physical/Virtual Nodes Premium Não 36 RH00009F3 Physical/Virtual Nodes Standard Não 6').
clause_of('c150_2020_et_00004','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',4,'1.1. Contratação de serviços de subscrições de serviços de atualização e suporte do sistema operacional Red Hat Enterprise Linux with Smart Management, nas quantidades e especificações descritas na tabela a seguir: Item Código Tipo de Subscrição Tipo de Resilient Qtd Suporte Storage RH00021F3 Virtual Datacenter Premium Sim 28 RH00006F3 Virtual Datacenter Premium Não 10 RH00022F3 Virtual Datacenter Standard Sim 10 RH00007F3 Virtual Datacenter Standard Não 4 RH00008F3 Physical/Virtual Nodes Premium Não 36 RH00009F3 Physical/Virtual Nodes Standard Não 6').
et_source_item('et_ocs_150_2020',4,'1.1').
et_source_location('et_ocs_150_2020',4,pages([19])).
et_specification('et_ocs_150_2020',4,'red_hat_linux_subscription_and_support','documented_item','1.1. Contratação de serviços de subscrições de serviços de atualização e suporte do sistema operacional Red Hat Enterprise Linux with Smart Management, nas quantidades e especificações descritas na tabela a seguir: Item Código Tipo de Subscrição Tipo de Resilient Qtd Suporte Storage RH00021F3 Virtual Datacenter Premium Sim 28 RH00006F3 Virtual Datacenter Premium Não 10 RH00022F3 Virtual Datacenter Standard Sim 10 RH00007F3 Virtual Datacenter Standard Não 4 RH00008F3 Physical/Virtual Nodes Premium Não 36 RH00009F3 Physical/Virtual Nodes Standard Não 6').
et_provenance('c150_2020_et_00004','et_ocs_150_2020',paragraphs([4])).
et_provenance_page('c150_2020_et_00004','et_ocs_150_2020',pages([19])).
et_clause_scope('c150_2020_et_00004','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00005','ET 2','2. DESCRIÇÃO DO OBJETO').
clause_of('c150_2020_et_00005','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',5,'2. DESCRIÇÃO DO OBJETO').
et_source_item('et_ocs_150_2020',5,'2').
et_source_location('et_ocs_150_2020',5,pages([19])).
et_specification('et_ocs_150_2020',5,'red_hat_linux_subscription_and_support','documented_item','2. DESCRIÇÃO DO OBJETO').
et_provenance('c150_2020_et_00005','et_ocs_150_2020',paragraphs([5])).
et_provenance_page('c150_2020_et_00005','et_ocs_150_2020',pages([19])).
et_clause_scope('c150_2020_et_00005','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00006','ET 2.1','2.1 Subscrições').
clause_of('c150_2020_et_00006','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',6,'2.1 Subscrições').
et_source_item('et_ocs_150_2020',6,'2.1').
et_source_location('et_ocs_150_2020',6,pages([19])).
et_specification('et_ocs_150_2020',6,'red_hat_linux_subscription_and_support','documented_item','2.1 Subscrições').
et_provenance('c150_2020_et_00006','et_ocs_150_2020',paragraphs([6])).
et_provenance_page('c150_2020_et_00006','et_ocs_150_2020',pages([19])).
et_clause_scope('c150_2020_et_00006','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00007','ET 2.1.1','2.1.1 As subscrições de serviços de atualização e suporte devem contar com recurso Smart Management, o qual deve permitir o gerenciamento dos servidores físicos licenciados além de todas as máquinas virtuais hospedadas nestes servidores. Essas subscrições também devem contemplar as ferramentas de gerenciamento Red Hat Satellite e Red Hat Insights. Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
clause_of('c150_2020_et_00007','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',7,'2.1.1 As subscrições de serviços de atualização e suporte devem contar com recurso Smart Management, o qual deve permitir o gerenciamento dos servidores físicos licenciados além de todas as máquinas virtuais hospedadas nestes servidores. Essas subscrições também devem contemplar as ferramentas de gerenciamento Red Hat Satellite e Red Hat Insights. Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
et_source_item('et_ocs_150_2020',7,'2.1.1').
et_source_location('et_ocs_150_2020',7,pages([19])).
et_specification('et_ocs_150_2020',7,'red_hat_linux_subscription_and_support','documented_item','2.1.1 As subscrições de serviços de atualização e suporte devem contar com recurso Smart Management, o qual deve permitir o gerenciamento dos servidores físicos licenciados além de todas as máquinas virtuais hospedadas nestes servidores. Essas subscrições também devem contemplar as ferramentas de gerenciamento Red Hat Satellite e Red Hat Insights. Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
et_provenance('c150_2020_et_00007','et_ocs_150_2020',paragraphs([7])).
et_provenance_page('c150_2020_et_00007','et_ocs_150_2020',pages([19])).
et_clause_scope('c150_2020_et_00007','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00008','ET 2.1.1','OCS nº 150/2020 Contrato SRM nº 4400004294').
clause_of('c150_2020_et_00008','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',8,'OCS nº 150/2020 Contrato SRM nº 4400004294').
et_source_item('et_ocs_150_2020',8,'pagina_20').
et_source_location('et_ocs_150_2020',8,pages([20])).
et_specification('et_ocs_150_2020',8,'red_hat_linux_subscription_and_support','documented_item','OCS nº 150/2020 Contrato SRM nº 4400004294').
et_provenance('c150_2020_et_00008','et_ocs_150_2020',paragraphs([8])).
et_provenance_page('c150_2020_et_00008','et_ocs_150_2020',pages([20])).
et_clause_scope('c150_2020_et_00008','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00009','ET 2.1.2','2.1.2 O Red Hat Satellite deve permitir o gerenciamento de quantidade ilimitada de servidores físicos e virtuais, inclusive aqueles com sistemas operacionais compatíveis que não requerem subscrição de serviços de atualização e suporte, por exemplo, servidores com sistema operacional CentOS.').
clause_of('c150_2020_et_00009','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',9,'2.1.2 O Red Hat Satellite deve permitir o gerenciamento de quantidade ilimitada de servidores físicos e virtuais, inclusive aqueles com sistemas operacionais compatíveis que não requerem subscrição de serviços de atualização e suporte, por exemplo, servidores com sistema operacional CentOS.').
et_source_item('et_ocs_150_2020',9,'2.1.2').
et_source_location('et_ocs_150_2020',9,pages([20])).
et_specification('et_ocs_150_2020',9,'red_hat_linux_subscription_and_support','documented_item','2.1.2 O Red Hat Satellite deve permitir o gerenciamento de quantidade ilimitada de servidores físicos e virtuais, inclusive aqueles com sistemas operacionais compatíveis que não requerem subscrição de serviços de atualização e suporte, por exemplo, servidores com sistema operacional CentOS.').
et_provenance('c150_2020_et_00009','et_ocs_150_2020',paragraphs([9])).
et_provenance_page('c150_2020_et_00009','et_ocs_150_2020',pages([20])).
et_clause_scope('c150_2020_et_00009','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00010','ET 2.1.3','2.1.3 As subscrições de serviços de atualização e suporte do tipo Virtual Datacenter devem permitir a execução e licenciamento de quantidade ilimitada de servidores virtuais nos servidores físicos subscritos, observando que:').
clause_of('c150_2020_et_00010','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',10,'2.1.3 As subscrições de serviços de atualização e suporte do tipo Virtual Datacenter devem permitir a execução e licenciamento de quantidade ilimitada de servidores virtuais nos servidores físicos subscritos, observando que:').
et_source_item('et_ocs_150_2020',10,'2.1.3').
et_source_location('et_ocs_150_2020',10,pages([20])).
et_specification('et_ocs_150_2020',10,'red_hat_linux_subscription_and_support','documented_item','2.1.3 As subscrições de serviços de atualização e suporte do tipo Virtual Datacenter devem permitir a execução e licenciamento de quantidade ilimitada de servidores virtuais nos servidores físicos subscritos, observando que:').
et_provenance('c150_2020_et_00010','et_ocs_150_2020',paragraphs([10])).
et_provenance_page('c150_2020_et_00010','et_ocs_150_2020',pages([20])).
et_clause_scope('c150_2020_et_00010','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00011','ET 2.1.3.1','2.1.3.1 Cada subscrição deve permitir, no mínimo, o correto licenciamento de até dois processadores de um servidor físico (socket-pair), independentemente do número de núcleos (cores), quantidade de memória RAM, número de placas de rede e espaço de armazenamento.').
clause_of('c150_2020_et_00011','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',11,'2.1.3.1 Cada subscrição deve permitir, no mínimo, o correto licenciamento de até dois processadores de um servidor físico (socket-pair), independentemente do número de núcleos (cores), quantidade de memória RAM, número de placas de rede e espaço de armazenamento.').
et_source_item('et_ocs_150_2020',11,'2.1.3.1').
et_source_location('et_ocs_150_2020',11,pages([20])).
et_specification('et_ocs_150_2020',11,'red_hat_linux_subscription_and_support','documented_item','2.1.3.1 Cada subscrição deve permitir, no mínimo, o correto licenciamento de até dois processadores de um servidor físico (socket-pair), independentemente do número de núcleos (cores), quantidade de memória RAM, número de placas de rede e espaço de armazenamento.').
et_provenance('c150_2020_et_00011','et_ocs_150_2020',paragraphs([11])).
et_provenance_page('c150_2020_et_00011','et_ocs_150_2020',pages([20])).
et_clause_scope('c150_2020_et_00011','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00012','ET 2.1.4','2.1.4 As subscrições de serviços de atualização e suporte do tipo Physical/Virtual Nodes devem permitir a execução de um servidor virtual ou um servidor físico, observando que:').
clause_of('c150_2020_et_00012','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',12,'2.1.4 As subscrições de serviços de atualização e suporte do tipo Physical/Virtual Nodes devem permitir a execução de um servidor virtual ou um servidor físico, observando que:').
et_source_item('et_ocs_150_2020',12,'2.1.4').
et_source_location('et_ocs_150_2020',12,pages([20])).
et_specification('et_ocs_150_2020',12,'red_hat_linux_subscription_and_support','documented_item','2.1.4 As subscrições de serviços de atualização e suporte do tipo Physical/Virtual Nodes devem permitir a execução de um servidor virtual ou um servidor físico, observando que:').
et_provenance('c150_2020_et_00012','et_ocs_150_2020',paragraphs([12])).
et_provenance_page('c150_2020_et_00012','et_ocs_150_2020',pages([20])).
et_clause_scope('c150_2020_et_00012','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00013','ET 2.1.4.1','2.1.4.1 No caso da subscrição de servidores virtuais, cada subscrição deve permitir, no mínimo, o correto licenciamento de dois servidores virtuais, independentemente do servidor físico, número de processadores, número de núcleos (cores), quantidade de memória RAM, número de placas de rede e espaço de armazenamento;').
clause_of('c150_2020_et_00013','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',13,'2.1.4.1 No caso da subscrição de servidores virtuais, cada subscrição deve permitir, no mínimo, o correto licenciamento de dois servidores virtuais, independentemente do servidor físico, número de processadores, número de núcleos (cores), quantidade de memória RAM, número de placas de rede e espaço de armazenamento;').
et_source_item('et_ocs_150_2020',13,'2.1.4.1').
et_source_location('et_ocs_150_2020',13,pages([20])).
et_specification('et_ocs_150_2020',13,'red_hat_linux_subscription_and_support','documented_item','2.1.4.1 No caso da subscrição de servidores virtuais, cada subscrição deve permitir, no mínimo, o correto licenciamento de dois servidores virtuais, independentemente do servidor físico, número de processadores, número de núcleos (cores), quantidade de memória RAM, número de placas de rede e espaço de armazenamento;').
et_provenance('c150_2020_et_00013','et_ocs_150_2020',paragraphs([13])).
et_provenance_page('c150_2020_et_00013','et_ocs_150_2020',pages([20])).
et_clause_scope('c150_2020_et_00013','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00014','ET 2.1.4.2','2.1.4.2 No caso da subscrição de servidores físicos, cada subscrição deve permitir, no mínimo, o correto licenciamento de até dois processadores (socket-pair), independentemente do número de núcleos (cores), quantidade de memória RAM, número de placas de rede e espaço de armazenamento; e').
clause_of('c150_2020_et_00014','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',14,'2.1.4.2 No caso da subscrição de servidores físicos, cada subscrição deve permitir, no mínimo, o correto licenciamento de até dois processadores (socket-pair), independentemente do número de núcleos (cores), quantidade de memória RAM, número de placas de rede e espaço de armazenamento; e').
et_source_item('et_ocs_150_2020',14,'2.1.4.2').
et_source_location('et_ocs_150_2020',14,pages([20])).
et_specification('et_ocs_150_2020',14,'red_hat_linux_subscription_and_support','documented_item','2.1.4.2 No caso da subscrição de servidores físicos, cada subscrição deve permitir, no mínimo, o correto licenciamento de até dois processadores (socket-pair), independentemente do número de núcleos (cores), quantidade de memória RAM, número de placas de rede e espaço de armazenamento; e').
et_provenance('c150_2020_et_00014','et_ocs_150_2020',paragraphs([14])).
et_provenance_page('c150_2020_et_00014','et_ocs_150_2020',pages([20])).
et_clause_scope('c150_2020_et_00014','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00015','ET 2.1.4.3','2.1.4.3 As subscrições devem ser elegíveis para o uso em Nuvem.').
clause_of('c150_2020_et_00015','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',15,'2.1.4.3 As subscrições devem ser elegíveis para o uso em Nuvem.').
et_source_item('et_ocs_150_2020',15,'2.1.4.3').
et_source_location('et_ocs_150_2020',15,pages([20])).
et_specification('et_ocs_150_2020',15,'red_hat_linux_subscription_and_support','documented_item','2.1.4.3 As subscrições devem ser elegíveis para o uso em Nuvem.').
et_provenance('c150_2020_et_00015','et_ocs_150_2020',paragraphs([15])).
et_provenance_page('c150_2020_et_00015','et_ocs_150_2020',pages([20])).
et_clause_scope('c150_2020_et_00015','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00016','ET 2.1.5','2.1.5 As subscrições com suporte Premium ou Standard devem permitir o uso das mesmas funcionalidades, diferenciando-se apenas pelos horários de atendimento e níveis de serviços descritos, respectivamente, na Subseção 0 e Seção 4.').
clause_of('c150_2020_et_00016','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',16,'2.1.5 As subscrições com suporte Premium ou Standard devem permitir o uso das mesmas funcionalidades, diferenciando-se apenas pelos horários de atendimento e níveis de serviços descritos, respectivamente, na Subseção 0 e Seção 4.').
et_source_item('et_ocs_150_2020',16,'2.1.5').
et_source_location('et_ocs_150_2020',16,pages([20])).
et_specification('et_ocs_150_2020',16,'red_hat_linux_subscription_and_support','documented_item','2.1.5 As subscrições com suporte Premium ou Standard devem permitir o uso das mesmas funcionalidades, diferenciando-se apenas pelos horários de atendimento e níveis de serviços descritos, respectivamente, na Subseção 0 e Seção 4.').
et_provenance('c150_2020_et_00016','et_ocs_150_2020',paragraphs([16])).
et_provenance_page('c150_2020_et_00016','et_ocs_150_2020',pages([20])).
et_clause_scope('c150_2020_et_00016','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00017','ET 2.1.6','2.1.6 As subscrições com Resilient Storage devem permitir a configuração de cluster para garantir redundância e alta disponibilidade dos servidores. Todos os servidores virtuais hospedados em servidores com essa subscrição devem contar com os complementos Resilient Storage e High Availability.').
clause_of('c150_2020_et_00017','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',17,'2.1.6 As subscrições com Resilient Storage devem permitir a configuração de cluster para garantir redundância e alta disponibilidade dos servidores. Todos os servidores virtuais hospedados em servidores com essa subscrição devem contar com os complementos Resilient Storage e High Availability.').
et_source_item('et_ocs_150_2020',17,'2.1.6').
et_source_location('et_ocs_150_2020',17,pages([20])).
et_specification('et_ocs_150_2020',17,'red_hat_linux_subscription_and_support','documented_item','2.1.6 As subscrições com Resilient Storage devem permitir a configuração de cluster para garantir redundância e alta disponibilidade dos servidores. Todos os servidores virtuais hospedados em servidores com essa subscrição devem contar com os complementos Resilient Storage e High Availability.').
et_provenance('c150_2020_et_00017','et_ocs_150_2020',paragraphs([17])).
et_provenance_page('c150_2020_et_00017','et_ocs_150_2020',pages([20])).
et_clause_scope('c150_2020_et_00017','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00018','ET 2.1.7','2.1.7 A CONTRATADA deve disponibilizar ao BNDES acesso ao site oficial da Red Hat para download das versões do sistema operacional Red Hat Enterprise Linux, pacotes, atualizações e documentação, bem como o registro de atendimentos, gerenciamento das subscrições contratadas e acesso a base de conhecimento.').
clause_of('c150_2020_et_00018','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',18,'2.1.7 A CONTRATADA deve disponibilizar ao BNDES acesso ao site oficial da Red Hat para download das versões do sistema operacional Red Hat Enterprise Linux, pacotes, atualizações e documentação, bem como o registro de atendimentos, gerenciamento das subscrições contratadas e acesso a base de conhecimento.').
et_source_item('et_ocs_150_2020',18,'2.1.7').
et_source_location('et_ocs_150_2020',18,pages([20])).
et_specification('et_ocs_150_2020',18,'red_hat_linux_subscription_and_support','documented_item','2.1.7 A CONTRATADA deve disponibilizar ao BNDES acesso ao site oficial da Red Hat para download das versões do sistema operacional Red Hat Enterprise Linux, pacotes, atualizações e documentação, bem como o registro de atendimentos, gerenciamento das subscrições contratadas e acesso a base de conhecimento.').
et_provenance('c150_2020_et_00018','et_ocs_150_2020',paragraphs([18])).
et_provenance_page('c150_2020_et_00018','et_ocs_150_2020',pages([20])).
et_clause_scope('c150_2020_et_00018','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00019','ET 2.1.8','2.1.8 Ao final da vigência contratual, o BNDES manterá o direito de uso do software, por tempo indeterminado, na sua última versão em uso. Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
clause_of('c150_2020_et_00019','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',19,'2.1.8 Ao final da vigência contratual, o BNDES manterá o direito de uso do software, por tempo indeterminado, na sua última versão em uso. Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
et_source_item('et_ocs_150_2020',19,'2.1.8').
et_source_location('et_ocs_150_2020',19,pages([20])).
et_specification('et_ocs_150_2020',19,'red_hat_linux_subscription_and_support','documented_item','2.1.8 Ao final da vigência contratual, o BNDES manterá o direito de uso do software, por tempo indeterminado, na sua última versão em uso. Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
et_provenance('c150_2020_et_00019','et_ocs_150_2020',paragraphs([19])).
et_provenance_page('c150_2020_et_00019','et_ocs_150_2020',pages([20])).
et_clause_scope('c150_2020_et_00019','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00020','ET 2.1.8','OCS nº 150/2020 Contrato SRM nº 4400004294').
clause_of('c150_2020_et_00020','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',20,'OCS nº 150/2020 Contrato SRM nº 4400004294').
et_source_item('et_ocs_150_2020',20,'pagina_21').
et_source_location('et_ocs_150_2020',20,pages([21])).
et_specification('et_ocs_150_2020',20,'red_hat_linux_subscription_and_support','documented_item','OCS nº 150/2020 Contrato SRM nº 4400004294').
et_provenance('c150_2020_et_00020','et_ocs_150_2020',paragraphs([20])).
et_provenance_page('c150_2020_et_00020','et_ocs_150_2020',pages([21])).
et_clause_scope('c150_2020_et_00020','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00021','ET 2.1.9','2.1.9 Caso as condições de subscrição do produto sejam alteradas, as funcionalidades e os quantitativos definidos na tabela do subitem 0 não deverão ser prejudicados, devendo a CONTRATADA comunicar ao BNDES e proceder com a atualização das subscrições, preservando os direitos decorrentes da relação contratual firmada;').
clause_of('c150_2020_et_00021','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',21,'2.1.9 Caso as condições de subscrição do produto sejam alteradas, as funcionalidades e os quantitativos definidos na tabela do subitem 0 não deverão ser prejudicados, devendo a CONTRATADA comunicar ao BNDES e proceder com a atualização das subscrições, preservando os direitos decorrentes da relação contratual firmada;').
et_source_item('et_ocs_150_2020',21,'2.1.9').
et_source_location('et_ocs_150_2020',21,pages([21])).
et_specification('et_ocs_150_2020',21,'red_hat_linux_subscription_and_support','documented_item','2.1.9 Caso as condições de subscrição do produto sejam alteradas, as funcionalidades e os quantitativos definidos na tabela do subitem 0 não deverão ser prejudicados, devendo a CONTRATADA comunicar ao BNDES e proceder com a atualização das subscrições, preservando os direitos decorrentes da relação contratual firmada;').
et_provenance('c150_2020_et_00021','et_ocs_150_2020',paragraphs([21])).
et_provenance_page('c150_2020_et_00021','et_ocs_150_2020',pages([21])).
et_clause_scope('c150_2020_et_00021','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00022','ET 2.2','2.2 Serviço de Suporte Técnico e Atualização').
clause_of('c150_2020_et_00022','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',22,'2.2 Serviço de Suporte Técnico e Atualização').
et_source_item('et_ocs_150_2020',22,'2.2').
et_source_location('et_ocs_150_2020',22,pages([21])).
et_specification('et_ocs_150_2020',22,'red_hat_linux_subscription_and_support','documented_item','2.2 Serviço de Suporte Técnico e Atualização').
et_provenance('c150_2020_et_00022','et_ocs_150_2020',paragraphs([22])).
et_provenance_page('c150_2020_et_00022','et_ocs_150_2020',pages([21])).
et_clause_scope('c150_2020_et_00022','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00023','ET 2.2.1','2.2.1 A subscrição de serviços de atualização e suporte do Red Hat Enterprise Linux deve incluir serviço de suporte técnico oficial da Red Hat e o serviço de atualização do sistema operacional, bem como acesso às bases de conhecimento do produto.').
clause_of('c150_2020_et_00023','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',23,'2.2.1 A subscrição de serviços de atualização e suporte do Red Hat Enterprise Linux deve incluir serviço de suporte técnico oficial da Red Hat e o serviço de atualização do sistema operacional, bem como acesso às bases de conhecimento do produto.').
et_source_item('et_ocs_150_2020',23,'2.2.1').
et_source_location('et_ocs_150_2020',23,pages([21])).
et_specification('et_ocs_150_2020',23,'red_hat_linux_subscription_and_support','documented_item','2.2.1 A subscrição de serviços de atualização e suporte do Red Hat Enterprise Linux deve incluir serviço de suporte técnico oficial da Red Hat e o serviço de atualização do sistema operacional, bem como acesso às bases de conhecimento do produto.').
et_provenance('c150_2020_et_00023','et_ocs_150_2020',paragraphs([23])).
et_provenance_page('c150_2020_et_00023','et_ocs_150_2020',pages([21])).
et_clause_scope('c150_2020_et_00023','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00024','ET 2.2.2','2.2.2 O serviço de suporte técnico para abertura e acompanhamento dos chamados técnicos deve ser prestado em regime de 24 horas por 7 dias (24x7), inclusive em feriados e finais de semana, para as subscrições licenciadas na modalidade Premium.').
clause_of('c150_2020_et_00024','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',24,'2.2.2 O serviço de suporte técnico para abertura e acompanhamento dos chamados técnicos deve ser prestado em regime de 24 horas por 7 dias (24x7), inclusive em feriados e finais de semana, para as subscrições licenciadas na modalidade Premium.').
et_source_item('et_ocs_150_2020',24,'2.2.2').
et_source_location('et_ocs_150_2020',24,pages([21])).
et_specification('et_ocs_150_2020',24,'red_hat_linux_subscription_and_support','documented_item','2.2.2 O serviço de suporte técnico para abertura e acompanhamento dos chamados técnicos deve ser prestado em regime de 24 horas por 7 dias (24x7), inclusive em feriados e finais de semana, para as subscrições licenciadas na modalidade Premium.').
et_provenance('c150_2020_et_00024','et_ocs_150_2020',paragraphs([24])).
et_provenance_page('c150_2020_et_00024','et_ocs_150_2020',pages([21])).
et_clause_scope('c150_2020_et_00024','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00025','ET 2.2.3','2.2.3 O serviço de suporte técnico para abertura e acompanhamento dos chamados técnicos deve ser prestado em regime de 9 horas por 5 dias (9x5) para as subscrições licenciadas na modalidade Standard.').
clause_of('c150_2020_et_00025','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',25,'2.2.3 O serviço de suporte técnico para abertura e acompanhamento dos chamados técnicos deve ser prestado em regime de 9 horas por 5 dias (9x5) para as subscrições licenciadas na modalidade Standard.').
et_source_item('et_ocs_150_2020',25,'2.2.3').
et_source_location('et_ocs_150_2020',25,pages([21])).
et_specification('et_ocs_150_2020',25,'red_hat_linux_subscription_and_support','documented_item','2.2.3 O serviço de suporte técnico para abertura e acompanhamento dos chamados técnicos deve ser prestado em regime de 9 horas por 5 dias (9x5) para as subscrições licenciadas na modalidade Standard.').
et_provenance('c150_2020_et_00025','et_ocs_150_2020',paragraphs([25])).
et_provenance_page('c150_2020_et_00025','et_ocs_150_2020',pages([21])).
et_clause_scope('c150_2020_et_00025','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00026','ET 2.2.4','2.2.4 O serviço de suporte técnico compreende, no mínimo, o suporte técnico do fabricante, prestado de modo remoto por telefone através de um número de tarifação reversa (tipo 0800) disponibilizado pela CONTRATADA e através da Internet para tratar incidentes e investigações de problemas relacionados aos respectivos softwares.').
clause_of('c150_2020_et_00026','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',26,'2.2.4 O serviço de suporte técnico compreende, no mínimo, o suporte técnico do fabricante, prestado de modo remoto por telefone através de um número de tarifação reversa (tipo 0800) disponibilizado pela CONTRATADA e através da Internet para tratar incidentes e investigações de problemas relacionados aos respectivos softwares.').
et_source_item('et_ocs_150_2020',26,'2.2.4').
et_source_location('et_ocs_150_2020',26,pages([21])).
et_specification('et_ocs_150_2020',26,'red_hat_linux_subscription_and_support','documented_item','2.2.4 O serviço de suporte técnico compreende, no mínimo, o suporte técnico do fabricante, prestado de modo remoto por telefone através de um número de tarifação reversa (tipo 0800) disponibilizado pela CONTRATADA e através da Internet para tratar incidentes e investigações de problemas relacionados aos respectivos softwares.').
et_provenance('c150_2020_et_00026','et_ocs_150_2020',paragraphs([26])).
et_provenance_page('c150_2020_et_00026','et_ocs_150_2020',pages([21])).
et_clause_scope('c150_2020_et_00026','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00027','ET 2.2.5','2.2.5 O serviço de suporte envolverá, ainda, a prestação das seguintes atividades necessárias para garantir a operação contínua do software:').
clause_of('c150_2020_et_00027','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',27,'2.2.5 O serviço de suporte envolverá, ainda, a prestação das seguintes atividades necessárias para garantir a operação contínua do software:').
et_source_item('et_ocs_150_2020',27,'2.2.5').
et_source_location('et_ocs_150_2020',27,pages([21])).
et_specification('et_ocs_150_2020',27,'red_hat_linux_subscription_and_support','documented_item','2.2.5 O serviço de suporte envolverá, ainda, a prestação das seguintes atividades necessárias para garantir a operação contínua do software:').
et_provenance('c150_2020_et_00027','et_ocs_150_2020',paragraphs([27])).
et_provenance_page('c150_2020_et_00027','et_ocs_150_2020',pages([21])).
et_clause_scope('c150_2020_et_00027','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00028','ET 2.2.5.1','2.2.5.1 Resolução de incidentes e problemas;').
clause_of('c150_2020_et_00028','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',28,'2.2.5.1 Resolução de incidentes e problemas;').
et_source_item('et_ocs_150_2020',28,'2.2.5.1').
et_source_location('et_ocs_150_2020',28,pages([21])).
et_specification('et_ocs_150_2020',28,'red_hat_linux_subscription_and_support','documented_item','2.2.5.1 Resolução de incidentes e problemas;').
et_provenance('c150_2020_et_00028','et_ocs_150_2020',paragraphs([28])).
et_provenance_page('c150_2020_et_00028','et_ocs_150_2020',pages([21])).
et_clause_scope('c150_2020_et_00028','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00029','ET 2.2.5.2','2.2.5.2 Resolução de problemas de desempenho;').
clause_of('c150_2020_et_00029','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',29,'2.2.5.2 Resolução de problemas de desempenho;').
et_source_item('et_ocs_150_2020',29,'2.2.5.2').
et_source_location('et_ocs_150_2020',29,pages([21])).
et_specification('et_ocs_150_2020',29,'red_hat_linux_subscription_and_support','documented_item','2.2.5.2 Resolução de problemas de desempenho;').
et_provenance('c150_2020_et_00029','et_ocs_150_2020',paragraphs([29])).
et_provenance_page('c150_2020_et_00029','et_ocs_150_2020',pages([21])).
et_clause_scope('c150_2020_et_00029','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00030','ET 2.2.5.3','2.2.5.3 Resolução de problemas que limitem ou impeçam o desenvolvimento e/ou execução das aplicações do BNDES que façam uso efetivo das funcionalidades do sistema operacional.').
clause_of('c150_2020_et_00030','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',30,'2.2.5.3 Resolução de problemas que limitem ou impeçam o desenvolvimento e/ou execução das aplicações do BNDES que façam uso efetivo das funcionalidades do sistema operacional.').
et_source_item('et_ocs_150_2020',30,'2.2.5.3').
et_source_location('et_ocs_150_2020',30,pages([21])).
et_specification('et_ocs_150_2020',30,'red_hat_linux_subscription_and_support','documented_item','2.2.5.3 Resolução de problemas que limitem ou impeçam o desenvolvimento e/ou execução das aplicações do BNDES que façam uso efetivo das funcionalidades do sistema operacional.').
et_provenance('c150_2020_et_00030','et_ocs_150_2020',paragraphs([30])).
et_provenance_page('c150_2020_et_00030','et_ocs_150_2020',pages([21])).
et_clause_scope('c150_2020_et_00030','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00031','ET 2.2.5.4','2.2.5.4 Esclarecimentos relativos à utilização e configuração de funcionalidades;').
clause_of('c150_2020_et_00031','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',31,'2.2.5.4 Esclarecimentos relativos à utilização e configuração de funcionalidades;').
et_source_item('et_ocs_150_2020',31,'2.2.5.4').
et_source_location('et_ocs_150_2020',31,pages([21])).
et_specification('et_ocs_150_2020',31,'red_hat_linux_subscription_and_support','documented_item','2.2.5.4 Esclarecimentos relativos à utilização e configuração de funcionalidades;').
et_provenance('c150_2020_et_00031','et_ocs_150_2020',paragraphs([31])).
et_provenance_page('c150_2020_et_00031','et_ocs_150_2020',pages([21])).
et_clause_scope('c150_2020_et_00031','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00032','ET 2.2.5.5','2.2.5.5 Esclarecimentos relativos à subscrição do software e conformidade do ambiente do BNDES em relação às regras definidas pelo fabricante;').
clause_of('c150_2020_et_00032','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',32,'2.2.5.5 Esclarecimentos relativos à subscrição do software e conformidade do ambiente do BNDES em relação às regras definidas pelo fabricante;').
et_source_item('et_ocs_150_2020',32,'2.2.5.5').
et_source_location('et_ocs_150_2020',32,pages([21])).
et_specification('et_ocs_150_2020',32,'red_hat_linux_subscription_and_support','documented_item','2.2.5.5 Esclarecimentos relativos à subscrição do software e conformidade do ambiente do BNDES em relação às regras definidas pelo fabricante;').
et_provenance('c150_2020_et_00032','et_ocs_150_2020',paragraphs([32])).
et_provenance_page('c150_2020_et_00032','et_ocs_150_2020',pages([21])).
et_clause_scope('c150_2020_et_00032','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00033','ET 2.2.5.6','2.2.5.6 Comunicado sobre a descoberta de erros (bugs) no software, seus possíveis impactos e respectivas correções (patches);').
clause_of('c150_2020_et_00033','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',33,'2.2.5.6 Comunicado sobre a descoberta de erros (bugs) no software, seus possíveis impactos e respectivas correções (patches);').
et_source_item('et_ocs_150_2020',33,'2.2.5.6').
et_source_location('et_ocs_150_2020',33,pages([21])).
et_specification('et_ocs_150_2020',33,'red_hat_linux_subscription_and_support','documented_item','2.2.5.6 Comunicado sobre a descoberta de erros (bugs) no software, seus possíveis impactos e respectivas correções (patches);').
et_provenance('c150_2020_et_00033','et_ocs_150_2020',paragraphs([33])).
et_provenance_page('c150_2020_et_00033','et_ocs_150_2020',pages([21])).
et_clause_scope('c150_2020_et_00033','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00034','ET 2.2.6','2.2.6 O atendimento deverá ser prestado em idioma português do Brasil ou Inglês.').
clause_of('c150_2020_et_00034','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',34,'2.2.6 O atendimento deverá ser prestado em idioma português do Brasil ou Inglês.').
et_source_item('et_ocs_150_2020',34,'2.2.6').
et_source_location('et_ocs_150_2020',34,pages([21])).
et_specification('et_ocs_150_2020',34,'red_hat_linux_subscription_and_support','documented_item','2.2.6 O atendimento deverá ser prestado em idioma português do Brasil ou Inglês.').
et_provenance('c150_2020_et_00034','et_ocs_150_2020',paragraphs([34])).
et_provenance_page('c150_2020_et_00034','et_ocs_150_2020',pages([21])).
et_clause_scope('c150_2020_et_00034','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00035','ET 2.2.7','2.2.7 Não será permitido acesso remoto a partir de redes externas ao BNDES para a execução do serviço de suporte técnico. Entretanto, em situações excepcionais onde haja o interesse e a autorização do BNDES, poderá ser utilizado este recurso, Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
clause_of('c150_2020_et_00035','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',35,'2.2.7 Não será permitido acesso remoto a partir de redes externas ao BNDES para a execução do serviço de suporte técnico. Entretanto, em situações excepcionais onde haja o interesse e a autorização do BNDES, poderá ser utilizado este recurso, Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
et_source_item('et_ocs_150_2020',35,'2.2.7').
et_source_location('et_ocs_150_2020',35,pages([21])).
et_specification('et_ocs_150_2020',35,'red_hat_linux_subscription_and_support','documented_item','2.2.7 Não será permitido acesso remoto a partir de redes externas ao BNDES para a execução do serviço de suporte técnico. Entretanto, em situações excepcionais onde haja o interesse e a autorização do BNDES, poderá ser utilizado este recurso, Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
et_provenance('c150_2020_et_00035','et_ocs_150_2020',paragraphs([35])).
et_provenance_page('c150_2020_et_00035','et_ocs_150_2020',pages([21])).
et_clause_scope('c150_2020_et_00035','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00036','ET 2.2.7','OCS nº 150/2020 Contrato SRM nº 4400004294').
clause_of('c150_2020_et_00036','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',36,'OCS nº 150/2020 Contrato SRM nº 4400004294').
et_source_item('et_ocs_150_2020',36,'pagina_22').
et_source_location('et_ocs_150_2020',36,pages([22])).
et_specification('et_ocs_150_2020',36,'red_hat_linux_subscription_and_support','documented_item','OCS nº 150/2020 Contrato SRM nº 4400004294').
et_provenance('c150_2020_et_00036','et_ocs_150_2020',paragraphs([36])).
et_provenance_page('c150_2020_et_00036','et_ocs_150_2020',pages([22])).
et_clause_scope('c150_2020_et_00036','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00037','ET 2.2.7','estando este condicionado ao uso de ferramentas homologadas pelo BNDES e de controles por este estabelecidos.').
clause_of('c150_2020_et_00037','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',37,'estando este condicionado ao uso de ferramentas homologadas pelo BNDES e de controles por este estabelecidos.').
et_source_item('et_ocs_150_2020',37,'pagina_22').
et_source_location('et_ocs_150_2020',37,pages([22])).
et_specification('et_ocs_150_2020',37,'red_hat_linux_subscription_and_support','documented_item','estando este condicionado ao uso de ferramentas homologadas pelo BNDES e de controles por este estabelecidos.').
et_provenance('c150_2020_et_00037','et_ocs_150_2020',paragraphs([37])).
et_provenance_page('c150_2020_et_00037','et_ocs_150_2020',pages([22])).
et_clause_scope('c150_2020_et_00037','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00038','ET 2.2.8','2.2.8 O BNDES pode efetuar um número ilimitado de chamados de suporte durante a vigência do contrato para suprir suas necessidades de utilização do software.').
clause_of('c150_2020_et_00038','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',38,'2.2.8 O BNDES pode efetuar um número ilimitado de chamados de suporte durante a vigência do contrato para suprir suas necessidades de utilização do software.').
et_source_item('et_ocs_150_2020',38,'2.2.8').
et_source_location('et_ocs_150_2020',38,pages([22])).
et_specification('et_ocs_150_2020',38,'red_hat_linux_subscription_and_support','documented_item','2.2.8 O BNDES pode efetuar um número ilimitado de chamados de suporte durante a vigência do contrato para suprir suas necessidades de utilização do software.').
et_provenance('c150_2020_et_00038','et_ocs_150_2020',paragraphs([38])).
et_provenance_page('c150_2020_et_00038','et_ocs_150_2020',pages([22])).
et_clause_scope('c150_2020_et_00038','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00039','ET 2.2.9','2.2.9 O serviço de atualização compreende, no mínimo, a disponibilização dos conjuntos de correções de software, aprimoramentos funcionais (patches e fixes), novas versões e releases dos softwares, bem como a respectiva documentação.').
clause_of('c150_2020_et_00039','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',39,'2.2.9 O serviço de atualização compreende, no mínimo, a disponibilização dos conjuntos de correções de software, aprimoramentos funcionais (patches e fixes), novas versões e releases dos softwares, bem como a respectiva documentação.').
et_source_item('et_ocs_150_2020',39,'2.2.9').
et_source_location('et_ocs_150_2020',39,pages([22])).
et_specification('et_ocs_150_2020',39,'red_hat_linux_subscription_and_support','documented_item','2.2.9 O serviço de atualização compreende, no mínimo, a disponibilização dos conjuntos de correções de software, aprimoramentos funcionais (patches e fixes), novas versões e releases dos softwares, bem como a respectiva documentação.').
et_provenance('c150_2020_et_00039','et_ocs_150_2020',paragraphs([39])).
et_provenance_page('c150_2020_et_00039','et_ocs_150_2020',pages([22])).
et_clause_scope('c150_2020_et_00039','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00040','ET 3','3. VIGÊNCIA E PRAZOS E CONDIÇÕES DE ENTREGA').
clause_of('c150_2020_et_00040','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',40,'3. VIGÊNCIA E PRAZOS E CONDIÇÕES DE ENTREGA').
et_source_item('et_ocs_150_2020',40,'3').
et_source_location('et_ocs_150_2020',40,pages([22])).
et_specification('et_ocs_150_2020',40,'red_hat_linux_subscription_and_support','documented_item','3. VIGÊNCIA E PRAZOS E CONDIÇÕES DE ENTREGA').
et_provenance('c150_2020_et_00040','et_ocs_150_2020',paragraphs([40])).
et_provenance_page('c150_2020_et_00040','et_ocs_150_2020',pages([22])).
et_clause_scope('c150_2020_et_00040','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00041','ET 3.1','3.1 O serviço de subscrição de serviços de atualização e suporte do sistema operacional Red Hat Linux tem vigência de 24 meses, a contar da assinatura do contrato, podendo ser prorrogado até o limite legal de 60 meses.').
clause_of('c150_2020_et_00041','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',41,'3.1 O serviço de subscrição de serviços de atualização e suporte do sistema operacional Red Hat Linux tem vigência de 24 meses, a contar da assinatura do contrato, podendo ser prorrogado até o limite legal de 60 meses.').
et_source_item('et_ocs_150_2020',41,'3.1').
et_source_location('et_ocs_150_2020',41,pages([22])).
et_specification('et_ocs_150_2020',41,'red_hat_linux_subscription_and_support','documented_item','3.1 O serviço de subscrição de serviços de atualização e suporte do sistema operacional Red Hat Linux tem vigência de 24 meses, a contar da assinatura do contrato, podendo ser prorrogado até o limite legal de 60 meses.').
et_provenance('c150_2020_et_00041','et_ocs_150_2020',paragraphs([41])).
et_provenance_page('c150_2020_et_00041','et_ocs_150_2020',pages([22])).
et_clause_scope('c150_2020_et_00041','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00042','ET 3.2','3.2 As subscrições serão ativadas em dois lotes, sendo:').
clause_of('c150_2020_et_00042','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',42,'3.2 As subscrições serão ativadas em dois lotes, sendo:').
et_source_item('et_ocs_150_2020',42,'3.2').
et_source_location('et_ocs_150_2020',42,pages([22])).
et_specification('et_ocs_150_2020',42,'red_hat_linux_subscription_and_support','documented_item','3.2 As subscrições serão ativadas em dois lotes, sendo:').
et_provenance('c150_2020_et_00042','et_ocs_150_2020',paragraphs([42])).
et_provenance_page('c150_2020_et_00042','et_ocs_150_2020',pages([22])).
et_clause_scope('c150_2020_et_00042','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00043','ET 3.2.1','3.2.1 As subscrições do primeiro lote, listadas a seguir, devem ser ativadas a partir da data da assinatura do contrato: Item Código Tipo de Subscrição Tipo de Resilient Qtd Suporte Storage').
clause_of('c150_2020_et_00043','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',43,'3.2.1 As subscrições do primeiro lote, listadas a seguir, devem ser ativadas a partir da data da assinatura do contrato: Item Código Tipo de Subscrição Tipo de Resilient Qtd Suporte Storage').
et_source_item('et_ocs_150_2020',43,'3.2.1').
et_source_location('et_ocs_150_2020',43,pages([22])).
et_specification('et_ocs_150_2020',43,'red_hat_linux_subscription_and_support','documented_item','3.2.1 As subscrições do primeiro lote, listadas a seguir, devem ser ativadas a partir da data da assinatura do contrato: Item Código Tipo de Subscrição Tipo de Resilient Qtd Suporte Storage').
et_provenance('c150_2020_et_00043','et_ocs_150_2020',paragraphs([43])).
et_provenance_page('c150_2020_et_00043','et_ocs_150_2020',pages([22])).
et_clause_scope('c150_2020_et_00043','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00044','ET 1.1.1','1.1.1. RH00021F3 Virtual Datacenter Premium Sim 18').
clause_of('c150_2020_et_00044','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',44,'1.1.1. RH00021F3 Virtual Datacenter Premium Sim 18').
et_source_item('et_ocs_150_2020',44,'1.1.1').
et_source_location('et_ocs_150_2020',44,pages([22])).
et_specification('et_ocs_150_2020',44,'red_hat_linux_subscription_and_support','documented_item','1.1.1. RH00021F3 Virtual Datacenter Premium Sim 18').
et_provenance('c150_2020_et_00044','et_ocs_150_2020',paragraphs([44])).
et_provenance_page('c150_2020_et_00044','et_ocs_150_2020',pages([22])).
et_clause_scope('c150_2020_et_00044','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00045','ET 1.1.2','1.1.2. RH00006F3 Virtual Datacenter Premium Não 6').
clause_of('c150_2020_et_00045','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',45,'1.1.2. RH00006F3 Virtual Datacenter Premium Não 6').
et_source_item('et_ocs_150_2020',45,'1.1.2').
et_source_location('et_ocs_150_2020',45,pages([22])).
et_specification('et_ocs_150_2020',45,'red_hat_linux_subscription_and_support','documented_item','1.1.2. RH00006F3 Virtual Datacenter Premium Não 6').
et_provenance('c150_2020_et_00045','et_ocs_150_2020',paragraphs([45])).
et_provenance_page('c150_2020_et_00045','et_ocs_150_2020',pages([22])).
et_clause_scope('c150_2020_et_00045','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00046','ET 1.1.3','1.1.3. RH00022F3 Virtual Datacenter Standard Sim 10').
clause_of('c150_2020_et_00046','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',46,'1.1.3. RH00022F3 Virtual Datacenter Standard Sim 10').
et_source_item('et_ocs_150_2020',46,'1.1.3').
et_source_location('et_ocs_150_2020',46,pages([22])).
et_specification('et_ocs_150_2020',46,'red_hat_linux_subscription_and_support','documented_item','1.1.3. RH00022F3 Virtual Datacenter Standard Sim 10').
et_provenance('c150_2020_et_00046','et_ocs_150_2020',paragraphs([46])).
et_provenance_page('c150_2020_et_00046','et_ocs_150_2020',pages([22])).
et_clause_scope('c150_2020_et_00046','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00047','ET 1.1.4','1.1.4. RH00007F3 Virtual Datacenter Standard Não 4').
clause_of('c150_2020_et_00047','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',47,'1.1.4. RH00007F3 Virtual Datacenter Standard Não 4').
et_source_item('et_ocs_150_2020',47,'1.1.4').
et_source_location('et_ocs_150_2020',47,pages([22])).
et_specification('et_ocs_150_2020',47,'red_hat_linux_subscription_and_support','documented_item','1.1.4. RH00007F3 Virtual Datacenter Standard Não 4').
et_provenance('c150_2020_et_00047','et_ocs_150_2020',paragraphs([47])).
et_provenance_page('c150_2020_et_00047','et_ocs_150_2020',pages([22])).
et_clause_scope('c150_2020_et_00047','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00048','ET 1.1.5','1.1.5. RH00008F3 Physical/Virtual Nodes Premium Não 16').
clause_of('c150_2020_et_00048','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',48,'1.1.5. RH00008F3 Physical/Virtual Nodes Premium Não 16').
et_source_item('et_ocs_150_2020',48,'1.1.5').
et_source_location('et_ocs_150_2020',48,pages([22])).
et_specification('et_ocs_150_2020',48,'red_hat_linux_subscription_and_support','documented_item','1.1.5. RH00008F3 Physical/Virtual Nodes Premium Não 16').
et_provenance('c150_2020_et_00048','et_ocs_150_2020',paragraphs([48])).
et_provenance_page('c150_2020_et_00048','et_ocs_150_2020',pages([22])).
et_clause_scope('c150_2020_et_00048','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00049','ET 1.1.6','1.1.6. RH00009F3 Physical/Virtual Nodes Standard Não 6').
clause_of('c150_2020_et_00049','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',49,'1.1.6. RH00009F3 Physical/Virtual Nodes Standard Não 6').
et_source_item('et_ocs_150_2020',49,'1.1.6').
et_source_location('et_ocs_150_2020',49,pages([22])).
et_specification('et_ocs_150_2020',49,'red_hat_linux_subscription_and_support','documented_item','1.1.6. RH00009F3 Physical/Virtual Nodes Standard Não 6').
et_provenance('c150_2020_et_00049','et_ocs_150_2020',paragraphs([49])).
et_provenance_page('c150_2020_et_00049','et_ocs_150_2020',pages([22])).
et_clause_scope('c150_2020_et_00049','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00050','ET 3.2.1','3.2.1 As subscrições do segundo lote, listadas a seguir, devem ser ativadas a partir do dia 24/05/2021: Item Código Tipo de Subscrição Tipo de Resilient Qtd Suporte Storage').
clause_of('c150_2020_et_00050','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',50,'3.2.1 As subscrições do segundo lote, listadas a seguir, devem ser ativadas a partir do dia 24/05/2021: Item Código Tipo de Subscrição Tipo de Resilient Qtd Suporte Storage').
et_source_item('et_ocs_150_2020',50,'3.2.1').
et_source_location('et_ocs_150_2020',50,pages([22])).
et_specification('et_ocs_150_2020',50,'red_hat_linux_subscription_and_support','documented_item','3.2.1 As subscrições do segundo lote, listadas a seguir, devem ser ativadas a partir do dia 24/05/2021: Item Código Tipo de Subscrição Tipo de Resilient Qtd Suporte Storage').
et_provenance('c150_2020_et_00050','et_ocs_150_2020',paragraphs([50])).
et_provenance_page('c150_2020_et_00050','et_ocs_150_2020',pages([22])).
et_clause_scope('c150_2020_et_00050','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00051','ET 1.1.1','1.1.1. RH00021F3 Virtual Datacenter Premium Sim 10').
clause_of('c150_2020_et_00051','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',51,'1.1.1. RH00021F3 Virtual Datacenter Premium Sim 10').
et_source_item('et_ocs_150_2020',51,'1.1.1').
et_source_location('et_ocs_150_2020',51,pages([22])).
et_specification('et_ocs_150_2020',51,'red_hat_linux_subscription_and_support','documented_item','1.1.1. RH00021F3 Virtual Datacenter Premium Sim 10').
et_provenance('c150_2020_et_00051','et_ocs_150_2020',paragraphs([51])).
et_provenance_page('c150_2020_et_00051','et_ocs_150_2020',pages([22])).
et_clause_scope('c150_2020_et_00051','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00052','ET 1.1.2','1.1.2. RH00006F3 Virtual Datacenter Premium Não 4 Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
clause_of('c150_2020_et_00052','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',52,'1.1.2. RH00006F3 Virtual Datacenter Premium Não 4 Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
et_source_item('et_ocs_150_2020',52,'1.1.2').
et_source_location('et_ocs_150_2020',52,pages([22])).
et_specification('et_ocs_150_2020',52,'red_hat_linux_subscription_and_support','documented_item','1.1.2. RH00006F3 Virtual Datacenter Premium Não 4 Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
et_provenance('c150_2020_et_00052','et_ocs_150_2020',paragraphs([52])).
et_provenance_page('c150_2020_et_00052','et_ocs_150_2020',pages([22])).
et_clause_scope('c150_2020_et_00052','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00053','ET 1.1.2','OCS nº 150/2020 Contrato SRM nº 4400004294').
clause_of('c150_2020_et_00053','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',53,'OCS nº 150/2020 Contrato SRM nº 4400004294').
et_source_item('et_ocs_150_2020',53,'pagina_23').
et_source_location('et_ocs_150_2020',53,pages([23])).
et_specification('et_ocs_150_2020',53,'red_hat_linux_subscription_and_support','documented_item','OCS nº 150/2020 Contrato SRM nº 4400004294').
et_provenance('c150_2020_et_00053','et_ocs_150_2020',paragraphs([53])).
et_provenance_page('c150_2020_et_00053','et_ocs_150_2020',pages([23])).
et_clause_scope('c150_2020_et_00053','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00054','ET 1.1.5','1.1.5. RH00008F3 Physical/Virtual Nodes Premium Não 20').
clause_of('c150_2020_et_00054','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',54,'1.1.5. RH00008F3 Physical/Virtual Nodes Premium Não 20').
et_source_item('et_ocs_150_2020',54,'1.1.5').
et_source_location('et_ocs_150_2020',54,pages([23])).
et_specification('et_ocs_150_2020',54,'red_hat_linux_subscription_and_support','documented_item','1.1.5. RH00008F3 Physical/Virtual Nodes Premium Não 20').
et_provenance('c150_2020_et_00054','et_ocs_150_2020',paragraphs([54])).
et_provenance_page('c150_2020_et_00054','et_ocs_150_2020',pages([23])).
et_clause_scope('c150_2020_et_00054','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00055','ET 3.3','3.3 O serviço de subscrição de ambos os lotes termina no mesmo dia, no final da vigência do contrato, conforme definido no item 0.').
clause_of('c150_2020_et_00055','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',55,'3.3 O serviço de subscrição de ambos os lotes termina no mesmo dia, no final da vigência do contrato, conforme definido no item 0.').
et_source_item('et_ocs_150_2020',55,'3.3').
et_source_location('et_ocs_150_2020',55,pages([23])).
et_specification('et_ocs_150_2020',55,'red_hat_linux_subscription_and_support','documented_item','3.3 O serviço de subscrição de ambos os lotes termina no mesmo dia, no final da vigência do contrato, conforme definido no item 0.').
et_provenance('c150_2020_et_00055','et_ocs_150_2020',paragraphs([55])).
et_provenance_page('c150_2020_et_00055','et_ocs_150_2020',pages([23])).
et_clause_scope('c150_2020_et_00055','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00056','ET 3.4','3.4 Após a ativação das subscrições de serviços de atualização e suporte, o BNDES emitirá o Termo de Recebimento Provisório das subscrições ativadas.').
clause_of('c150_2020_et_00056','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',56,'3.4 Após a ativação das subscrições de serviços de atualização e suporte, o BNDES emitirá o Termo de Recebimento Provisório das subscrições ativadas.').
et_source_item('et_ocs_150_2020',56,'3.4').
et_source_location('et_ocs_150_2020',56,pages([23])).
et_specification('et_ocs_150_2020',56,'red_hat_linux_subscription_and_support','documented_item','3.4 Após a ativação das subscrições de serviços de atualização e suporte, o BNDES emitirá o Termo de Recebimento Provisório das subscrições ativadas.').
et_provenance('c150_2020_et_00056','et_ocs_150_2020',paragraphs([56])).
et_provenance_page('c150_2020_et_00056','et_ocs_150_2020',pages([23])).
et_clause_scope('c150_2020_et_00056','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00057','ET 3.5','3.5 Todas as subscrições de serviços de atualização e suporte do sistema operacional e componentes do objeto deverão ser fornecidas com a documentação comprobatória do direito de utilização em nome do BNDES.').
clause_of('c150_2020_et_00057','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',57,'3.5 Todas as subscrições de serviços de atualização e suporte do sistema operacional e componentes do objeto deverão ser fornecidas com a documentação comprobatória do direito de utilização em nome do BNDES.').
et_source_item('et_ocs_150_2020',57,'3.5').
et_source_location('et_ocs_150_2020',57,pages([23])).
et_specification('et_ocs_150_2020',57,'red_hat_linux_subscription_and_support','documented_item','3.5 Todas as subscrições de serviços de atualização e suporte do sistema operacional e componentes do objeto deverão ser fornecidas com a documentação comprobatória do direito de utilização em nome do BNDES.').
et_provenance('c150_2020_et_00057','et_ocs_150_2020',paragraphs([57])).
et_provenance_page('c150_2020_et_00057','et_ocs_150_2020',pages([23])).
et_clause_scope('c150_2020_et_00057','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00058','ET 3.6','3.6 A CONTRATADA deverá comprovar a autenticidade das subscrições por meio de Nota Fiscal ou Guia de Importação, ficando a critério do BNDES a comprovação junto ao fabricante.').
clause_of('c150_2020_et_00058','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',58,'3.6 A CONTRATADA deverá comprovar a autenticidade das subscrições por meio de Nota Fiscal ou Guia de Importação, ficando a critério do BNDES a comprovação junto ao fabricante.').
et_source_item('et_ocs_150_2020',58,'3.6').
et_source_location('et_ocs_150_2020',58,pages([23])).
et_specification('et_ocs_150_2020',58,'red_hat_linux_subscription_and_support','documented_item','3.6 A CONTRATADA deverá comprovar a autenticidade das subscrições por meio de Nota Fiscal ou Guia de Importação, ficando a critério do BNDES a comprovação junto ao fabricante.').
et_provenance('c150_2020_et_00058','et_ocs_150_2020',paragraphs([58])).
et_provenance_page('c150_2020_et_00058','et_ocs_150_2020',pages([23])).
et_clause_scope('c150_2020_et_00058','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00059','ET 3.7','3.7 A Comissão de Recebimento terá o prazo de até 10 dez dias corridos após emissão do Termo de Recebimento Provisório, para verificação da adequação da solução aos critérios definidos nestas Especificações Técnicas. Após tal verificação, será emitido o Termo de Recebimento Definitivo. 4 ACORDO DE NÍVEL DE SERVIÇO').
clause_of('c150_2020_et_00059','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',59,'3.7 A Comissão de Recebimento terá o prazo de até 10 dez dias corridos após emissão do Termo de Recebimento Provisório, para verificação da adequação da solução aos critérios definidos nestas Especificações Técnicas. Após tal verificação, será emitido o Termo de Recebimento Definitivo. 4 ACORDO DE NÍVEL DE SERVIÇO').
et_source_item('et_ocs_150_2020',59,'3.7').
et_source_location('et_ocs_150_2020',59,pages([23])).
et_specification('et_ocs_150_2020',59,'red_hat_linux_subscription_and_support','documented_item','3.7 A Comissão de Recebimento terá o prazo de até 10 dez dias corridos após emissão do Termo de Recebimento Provisório, para verificação da adequação da solução aos critérios definidos nestas Especificações Técnicas. Após tal verificação, será emitido o Termo de Recebimento Definitivo. 4 ACORDO DE NÍVEL DE SERVIÇO').
et_provenance('c150_2020_et_00059','et_ocs_150_2020',paragraphs([59])).
et_provenance_page('c150_2020_et_00059','et_ocs_150_2020',pages([23])).
et_clause_scope('c150_2020_et_00059','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00060','ET 4.1','4.1 Ao abrir um chamado, o BNDES deve classificá-lo de acordo com o seu nível de severidade, conforme apresentado na tabela a seguir: Severidade e Descrição Urgente Um problema que afeta gravemente o uso do software em um ambiente de produção (tal como a perda de dados de produção ou o não funcionamento dos sistemas de produção). A situação interrompe suas operações comerciais e não existe nenhuma solução alternativa. Alta Um problema em que o software continua funcionando, mas seu uso em um ambiente de produção está severamente reduzido. A situação está causando um alto impacto em algumas partes das suas operações comerciais e não existe nenhuma solução alternativa. Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
clause_of('c150_2020_et_00060','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',60,'4.1 Ao abrir um chamado, o BNDES deve classificá-lo de acordo com o seu nível de severidade, conforme apresentado na tabela a seguir: Severidade e Descrição Urgente Um problema que afeta gravemente o uso do software em um ambiente de produção (tal como a perda de dados de produção ou o não funcionamento dos sistemas de produção). A situação interrompe suas operações comerciais e não existe nenhuma solução alternativa. Alta Um problema em que o software continua funcionando, mas seu uso em um ambiente de produção está severamente reduzido. A situação está causando um alto impacto em algumas partes das suas operações comerciais e não existe nenhuma solução alternativa. Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
et_source_item('et_ocs_150_2020',60,'4.1').
et_source_location('et_ocs_150_2020',60,pages([23])).
et_specification('et_ocs_150_2020',60,'red_hat_linux_subscription_and_support','documented_item','4.1 Ao abrir um chamado, o BNDES deve classificá-lo de acordo com o seu nível de severidade, conforme apresentado na tabela a seguir: Severidade e Descrição Urgente Um problema que afeta gravemente o uso do software em um ambiente de produção (tal como a perda de dados de produção ou o não funcionamento dos sistemas de produção). A situação interrompe suas operações comerciais e não existe nenhuma solução alternativa. Alta Um problema em que o software continua funcionando, mas seu uso em um ambiente de produção está severamente reduzido. A situação está causando um alto impacto em algumas partes das suas operações comerciais e não existe nenhuma solução alternativa. Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
et_provenance('c150_2020_et_00060','et_ocs_150_2020',paragraphs([60])).
et_provenance_page('c150_2020_et_00060','et_ocs_150_2020',pages([23])).
et_clause_scope('c150_2020_et_00060','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00061','ET 4.1','OCS nº 150/2020 Contrato SRM nº 4400004294').
clause_of('c150_2020_et_00061','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',61,'OCS nº 150/2020 Contrato SRM nº 4400004294').
et_source_item('et_ocs_150_2020',61,'pagina_24').
et_source_location('et_ocs_150_2020',61,pages([24])).
et_specification('et_ocs_150_2020',61,'red_hat_linux_subscription_and_support','documented_item','OCS nº 150/2020 Contrato SRM nº 4400004294').
et_provenance('c150_2020_et_00061','et_ocs_150_2020',paragraphs([61])).
et_provenance_page('c150_2020_et_00061','et_ocs_150_2020',pages([24])).
et_clause_scope('c150_2020_et_00061','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00062','ET 4.1','Severidade e Descrição Média Um problema que envolve a perda parcial e não crítica do uso do software em um ambiente de produção ou desenvolvimento. Tratando-se de ambientes de produção, o problema caracteriza-se quando há um impacto médio ou baixo nos seus negócios, mas suas atividades continuam em funcionamento, inclusive por meio do uso de uma solução alternativa. Tratando-se de ambientes de desenvolvimento, o problema caracteriza-se quando o projeto deixa de continuar ou de migrar para o ambiente de produção. Baixa Questões de uso geral, notificações de um erro de documentação ou recomendações para um futuro aperfeiçoamento ou modificação de produto. Para ambientes de produção, quando houver um impacto baixo para nulo nos seus negócios, ou no desempenho ou funcionalidade do seu sistema. Para ambientes de desenvolvimento, quando houver um impacto médio para baixo nos seus negócios, mas suas atividades continuarem em funcionamento, inclusive através de uma solução alternativa.').
clause_of('c150_2020_et_00062','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',62,'Severidade e Descrição Média Um problema que envolve a perda parcial e não crítica do uso do software em um ambiente de produção ou desenvolvimento. Tratando-se de ambientes de produção, o problema caracteriza-se quando há um impacto médio ou baixo nos seus negócios, mas suas atividades continuam em funcionamento, inclusive por meio do uso de uma solução alternativa. Tratando-se de ambientes de desenvolvimento, o problema caracteriza-se quando o projeto deixa de continuar ou de migrar para o ambiente de produção. Baixa Questões de uso geral, notificações de um erro de documentação ou recomendações para um futuro aperfeiçoamento ou modificação de produto. Para ambientes de produção, quando houver um impacto baixo para nulo nos seus negócios, ou no desempenho ou funcionalidade do seu sistema. Para ambientes de desenvolvimento, quando houver um impacto médio para baixo nos seus negócios, mas suas atividades continuarem em funcionamento, inclusive através de uma solução alternativa.').
et_source_item('et_ocs_150_2020',62,'pagina_24').
et_source_location('et_ocs_150_2020',62,pages([24])).
et_specification('et_ocs_150_2020',62,'red_hat_linux_subscription_and_support','documented_item','Severidade e Descrição Média Um problema que envolve a perda parcial e não crítica do uso do software em um ambiente de produção ou desenvolvimento. Tratando-se de ambientes de produção, o problema caracteriza-se quando há um impacto médio ou baixo nos seus negócios, mas suas atividades continuam em funcionamento, inclusive por meio do uso de uma solução alternativa. Tratando-se de ambientes de desenvolvimento, o problema caracteriza-se quando o projeto deixa de continuar ou de migrar para o ambiente de produção. Baixa Questões de uso geral, notificações de um erro de documentação ou recomendações para um futuro aperfeiçoamento ou modificação de produto. Para ambientes de produção, quando houver um impacto baixo para nulo nos seus negócios, ou no desempenho ou funcionalidade do seu sistema. Para ambientes de desenvolvimento, quando houver um impacto médio para baixo nos seus negócios, mas suas atividades continuarem em funcionamento, inclusive através de uma solução alternativa.').
et_provenance('c150_2020_et_00062','et_ocs_150_2020',paragraphs([62])).
et_provenance_page('c150_2020_et_00062','et_ocs_150_2020',pages([24])).
et_clause_scope('c150_2020_et_00062','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00063','ET 4.2','4.2 A CONTRATADA deve garantir os Níveis Mínimos de Serviço definidos na tabela abaixo, que serão apurados pelo BNDES durante a prestação do serviço de Suporte técnico na modalidade Premium: Severidade Regime Tempo para início de atendimento Urgente 24x7 1 hora Alta 24x7 2 horas Média 9x5 4 horas Baixa 9x5 8 horas').
clause_of('c150_2020_et_00063','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',63,'4.2 A CONTRATADA deve garantir os Níveis Mínimos de Serviço definidos na tabela abaixo, que serão apurados pelo BNDES durante a prestação do serviço de Suporte técnico na modalidade Premium: Severidade Regime Tempo para início de atendimento Urgente 24x7 1 hora Alta 24x7 2 horas Média 9x5 4 horas Baixa 9x5 8 horas').
et_source_item('et_ocs_150_2020',63,'4.2').
et_source_location('et_ocs_150_2020',63,pages([24])).
et_specification('et_ocs_150_2020',63,'red_hat_linux_subscription_and_support','documented_item','4.2 A CONTRATADA deve garantir os Níveis Mínimos de Serviço definidos na tabela abaixo, que serão apurados pelo BNDES durante a prestação do serviço de Suporte técnico na modalidade Premium: Severidade Regime Tempo para início de atendimento Urgente 24x7 1 hora Alta 24x7 2 horas Média 9x5 4 horas Baixa 9x5 8 horas').
et_provenance('c150_2020_et_00063','et_ocs_150_2020',paragraphs([63])).
et_provenance_page('c150_2020_et_00063','et_ocs_150_2020',pages([24])).
et_clause_scope('c150_2020_et_00063','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00064','ET 4.3','4.3 A CONTRATADA deve garantir os Níveis Mínimos de Serviço definidos na tabela abaixo, que serão apurados pelo BNDES durante a prestação do serviço de Suporte técnico na modalidade Standard: Severidade Regime Tempo para início de atendimento Urgente 9x5 1 hora Alta 9x5 4 horas Média 9x5 1 dia Baixa 9x5 2 dias Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
clause_of('c150_2020_et_00064','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',64,'4.3 A CONTRATADA deve garantir os Níveis Mínimos de Serviço definidos na tabela abaixo, que serão apurados pelo BNDES durante a prestação do serviço de Suporte técnico na modalidade Standard: Severidade Regime Tempo para início de atendimento Urgente 9x5 1 hora Alta 9x5 4 horas Média 9x5 1 dia Baixa 9x5 2 dias Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
et_source_item('et_ocs_150_2020',64,'4.3').
et_source_location('et_ocs_150_2020',64,pages([24])).
et_specification('et_ocs_150_2020',64,'red_hat_linux_subscription_and_support','documented_item','4.3 A CONTRATADA deve garantir os Níveis Mínimos de Serviço definidos na tabela abaixo, que serão apurados pelo BNDES durante a prestação do serviço de Suporte técnico na modalidade Standard: Severidade Regime Tempo para início de atendimento Urgente 9x5 1 hora Alta 9x5 4 horas Média 9x5 1 dia Baixa 9x5 2 dias Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
et_provenance('c150_2020_et_00064','et_ocs_150_2020',paragraphs([64])).
et_provenance_page('c150_2020_et_00064','et_ocs_150_2020',pages([24])).
et_clause_scope('c150_2020_et_00064','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00065','ET 4.3','OCS nº 150/2020 Contrato SRM nº 4400004294').
clause_of('c150_2020_et_00065','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',65,'OCS nº 150/2020 Contrato SRM nº 4400004294').
et_source_item('et_ocs_150_2020',65,'pagina_25').
et_source_location('et_ocs_150_2020',65,pages([25])).
et_specification('et_ocs_150_2020',65,'red_hat_linux_subscription_and_support','documented_item','OCS nº 150/2020 Contrato SRM nº 4400004294').
et_provenance('c150_2020_et_00065','et_ocs_150_2020',paragraphs([65])).
et_provenance_page('c150_2020_et_00065','et_ocs_150_2020',pages([25])).
et_clause_scope('c150_2020_et_00065','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00066','ET 4.4','4.4 No Regime 24x7, o tempo para início do atendimento é contabilizado de forma ininterrupta, ou seja, os tempos serão computados normalmente, mesmo fora do horário comercial e em fins de semana e feriados.').
clause_of('c150_2020_et_00066','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',66,'4.4 No Regime 24x7, o tempo para início do atendimento é contabilizado de forma ininterrupta, ou seja, os tempos serão computados normalmente, mesmo fora do horário comercial e em fins de semana e feriados.').
et_source_item('et_ocs_150_2020',66,'4.4').
et_source_location('et_ocs_150_2020',66,pages([25])).
et_specification('et_ocs_150_2020',66,'red_hat_linux_subscription_and_support','documented_item','4.4 No Regime 24x7, o tempo para início do atendimento é contabilizado de forma ininterrupta, ou seja, os tempos serão computados normalmente, mesmo fora do horário comercial e em fins de semana e feriados.').
et_provenance('c150_2020_et_00066','et_ocs_150_2020',paragraphs([66])).
et_provenance_page('c150_2020_et_00066','et_ocs_150_2020',pages([25])).
et_clause_scope('c150_2020_et_00066','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00067','ET 4.5','4.5 No Regime 9x5, o tempo para início do atendimento compreende apenas o horário entre 9h e 18h, no horário de Brasília, em dias úteis. Desta forma, por exemplo, um chamado de severidade Alta aberto às 17h de uma segunda-feira, deverá ter seu atendimento iniciado até às 12h do dia seguinte.').
clause_of('c150_2020_et_00067','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',67,'4.5 No Regime 9x5, o tempo para início do atendimento compreende apenas o horário entre 9h e 18h, no horário de Brasília, em dias úteis. Desta forma, por exemplo, um chamado de severidade Alta aberto às 17h de uma segunda-feira, deverá ter seu atendimento iniciado até às 12h do dia seguinte.').
et_source_item('et_ocs_150_2020',67,'4.5').
et_source_location('et_ocs_150_2020',67,pages([25])).
et_specification('et_ocs_150_2020',67,'red_hat_linux_subscription_and_support','documented_item','4.5 No Regime 9x5, o tempo para início do atendimento compreende apenas o horário entre 9h e 18h, no horário de Brasília, em dias úteis. Desta forma, por exemplo, um chamado de severidade Alta aberto às 17h de uma segunda-feira, deverá ter seu atendimento iniciado até às 12h do dia seguinte.').
et_provenance('c150_2020_et_00067','et_ocs_150_2020',paragraphs([67])).
et_provenance_page('c150_2020_et_00067','et_ocs_150_2020',pages([25])).
et_clause_scope('c150_2020_et_00067','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00068','ET 4.6','4.6 A CONTRATADA deve seguir a classificação inicial realizada pelo BNDES, devendo observar os tempos de início de atendimento anteriormente elencados.').
clause_of('c150_2020_et_00068','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',68,'4.6 A CONTRATADA deve seguir a classificação inicial realizada pelo BNDES, devendo observar os tempos de início de atendimento anteriormente elencados.').
et_source_item('et_ocs_150_2020',68,'4.6').
et_source_location('et_ocs_150_2020',68,pages([25])).
et_specification('et_ocs_150_2020',68,'red_hat_linux_subscription_and_support','documented_item','4.6 A CONTRATADA deve seguir a classificação inicial realizada pelo BNDES, devendo observar os tempos de início de atendimento anteriormente elencados.').
et_provenance('c150_2020_et_00068','et_ocs_150_2020',paragraphs([68])).
et_provenance_page('c150_2020_et_00068','et_ocs_150_2020',pages([25])).
et_clause_scope('c150_2020_et_00068','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00069','ET 4.6.1','4.6.1 No decorrer do seu ciclo de vida, ou seja, até a sua resolução, o chamado poderá sofrer reclassificação pelo BNDES quanto à sua severidade no processo de diagnóstico.').
clause_of('c150_2020_et_00069','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',69,'4.6.1 No decorrer do seu ciclo de vida, ou seja, até a sua resolução, o chamado poderá sofrer reclassificação pelo BNDES quanto à sua severidade no processo de diagnóstico.').
et_source_item('et_ocs_150_2020',69,'4.6.1').
et_source_location('et_ocs_150_2020',69,pages([25])).
et_specification('et_ocs_150_2020',69,'red_hat_linux_subscription_and_support','documented_item','4.6.1 No decorrer do seu ciclo de vida, ou seja, até a sua resolução, o chamado poderá sofrer reclassificação pelo BNDES quanto à sua severidade no processo de diagnóstico.').
et_provenance('c150_2020_et_00069','et_ocs_150_2020',paragraphs([69])).
et_provenance_page('c150_2020_et_00069','et_ocs_150_2020',pages([25])).
et_clause_scope('c150_2020_et_00069','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00070','ET 4.6.2','4.6.2 A CONTRATADA poderá pleitear a reclassificação com base em evidências técnicas que justifiquem esta alteração, que deverão ser analisadas e aprovadas ou não pela equipe técnica do BNDES. 5 CONDIÇÕES DE PAGAMENTO').
clause_of('c150_2020_et_00070','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',70,'4.6.2 A CONTRATADA poderá pleitear a reclassificação com base em evidências técnicas que justifiquem esta alteração, que deverão ser analisadas e aprovadas ou não pela equipe técnica do BNDES. 5 CONDIÇÕES DE PAGAMENTO').
et_source_item('et_ocs_150_2020',70,'4.6.2').
et_source_location('et_ocs_150_2020',70,pages([25])).
et_specification('et_ocs_150_2020',70,'red_hat_linux_subscription_and_support','documented_item','4.6.2 A CONTRATADA poderá pleitear a reclassificação com base em evidências técnicas que justifiquem esta alteração, que deverão ser analisadas e aprovadas ou não pela equipe técnica do BNDES. 5 CONDIÇÕES DE PAGAMENTO').
et_provenance('c150_2020_et_00070','et_ocs_150_2020',paragraphs([70])).
et_provenance_page('c150_2020_et_00070','et_ocs_150_2020',pages([25])).
et_clause_scope('c150_2020_et_00070','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00071','ET 5.1','5.1 O pagamento do serviço de subscrição de serviços de atualização e suporte do sistema operacional será realizado mensalmente, a partir da ativação das subscrições, após a emissão do termo de recebimento definitivo e mediante a aprovação pelo Gestor do contrato.').
clause_of('c150_2020_et_00071','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',71,'5.1 O pagamento do serviço de subscrição de serviços de atualização e suporte do sistema operacional será realizado mensalmente, a partir da ativação das subscrições, após a emissão do termo de recebimento definitivo e mediante a aprovação pelo Gestor do contrato.').
et_source_item('et_ocs_150_2020',71,'5.1').
et_source_location('et_ocs_150_2020',71,pages([25])).
et_specification('et_ocs_150_2020',71,'red_hat_linux_subscription_and_support','documented_item','5.1 O pagamento do serviço de subscrição de serviços de atualização e suporte do sistema operacional será realizado mensalmente, a partir da ativação das subscrições, após a emissão do termo de recebimento definitivo e mediante a aprovação pelo Gestor do contrato.').
et_provenance('c150_2020_et_00071','et_ocs_150_2020',paragraphs([71])).
et_provenance_page('c150_2020_et_00071','et_ocs_150_2020',pages([25])).
et_clause_scope('c150_2020_et_00071','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00072','ET 5.2','5.2 O pagamento será calculado de acordo com número de subscrições ativas no mês de referência, considerando que:').
clause_of('c150_2020_et_00072','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',72,'5.2 O pagamento será calculado de acordo com número de subscrições ativas no mês de referência, considerando que:').
et_source_item('et_ocs_150_2020',72,'5.2').
et_source_location('et_ocs_150_2020',72,pages([25])).
et_specification('et_ocs_150_2020',72,'red_hat_linux_subscription_and_support','documented_item','5.2 O pagamento será calculado de acordo com número de subscrições ativas no mês de referência, considerando que:').
et_provenance('c150_2020_et_00072','et_ocs_150_2020',paragraphs([72])).
et_provenance_page('c150_2020_et_00072','et_ocs_150_2020',pages([25])).
et_clause_scope('c150_2020_et_00072','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00073','ET 5.2.1','5.2.1 O cálculo deve ser pró-rata para subscrições ativadas no meio do mês de referência.').
clause_of('c150_2020_et_00073','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',73,'5.2.1 O cálculo deve ser pró-rata para subscrições ativadas no meio do mês de referência.').
et_source_item('et_ocs_150_2020',73,'5.2.1').
et_source_location('et_ocs_150_2020',73,pages([25])).
et_specification('et_ocs_150_2020',73,'red_hat_linux_subscription_and_support','documented_item','5.2.1 O cálculo deve ser pró-rata para subscrições ativadas no meio do mês de referência.').
et_provenance('c150_2020_et_00073','et_ocs_150_2020',paragraphs([73])).
et_provenance_page('c150_2020_et_00073','et_ocs_150_2020',pages([25])).
et_clause_scope('c150_2020_et_00073','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00074','ET 5.2.2','5.2.2 O BNDES realizará pagamento apenas das subscrições ativas. 6 AJUSTES DE PAGAMENTO').
clause_of('c150_2020_et_00074','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',74,'5.2.2 O BNDES realizará pagamento apenas das subscrições ativas. 6 AJUSTES DE PAGAMENTO').
et_source_item('et_ocs_150_2020',74,'5.2.2').
et_source_location('et_ocs_150_2020',74,pages([25])).
et_specification('et_ocs_150_2020',74,'red_hat_linux_subscription_and_support','documented_item','5.2.2 O BNDES realizará pagamento apenas das subscrições ativas. 6 AJUSTES DE PAGAMENTO').
et_provenance('c150_2020_et_00074','et_ocs_150_2020',paragraphs([74])).
et_provenance_page('c150_2020_et_00074','et_ocs_150_2020',pages([25])).
et_clause_scope('c150_2020_et_00074','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00075','ET 6.1','6.1 O BNDES avaliará, ao final de cada mês, o cumprimento pela CONTRATADA dos níveis de serviço definidos na Seção 4. O não cumprimento desses níveis ensejará aplicação de desconto à CONTRATADA, podendo atingir até 30% sobre o valor total da fatura do mês correspondente, sendo calculados da seguinte maneira:').
clause_of('c150_2020_et_00075','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',75,'6.1 O BNDES avaliará, ao final de cada mês, o cumprimento pela CONTRATADA dos níveis de serviço definidos na Seção 4. O não cumprimento desses níveis ensejará aplicação de desconto à CONTRATADA, podendo atingir até 30% sobre o valor total da fatura do mês correspondente, sendo calculados da seguinte maneira:').
et_source_item('et_ocs_150_2020',75,'6.1').
et_source_location('et_ocs_150_2020',75,pages([25])).
et_specification('et_ocs_150_2020',75,'red_hat_linux_subscription_and_support','documented_item','6.1 O BNDES avaliará, ao final de cada mês, o cumprimento pela CONTRATADA dos níveis de serviço definidos na Seção 4. O não cumprimento desses níveis ensejará aplicação de desconto à CONTRATADA, podendo atingir até 30% sobre o valor total da fatura do mês correspondente, sendo calculados da seguinte maneira:').
et_provenance('c150_2020_et_00075','et_ocs_150_2020',paragraphs([75])).
et_provenance_page('c150_2020_et_00075','et_ocs_150_2020',pages([25])).
et_clause_scope('c150_2020_et_00075','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00076','ET 6.1.1','6.1.1 Para cada hora de atraso nas solicitações de Severidade urgente e alta será aplicado desconto de 5% sobre o valor da fatura do mês correspondente; Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
clause_of('c150_2020_et_00076','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',76,'6.1.1 Para cada hora de atraso nas solicitações de Severidade urgente e alta será aplicado desconto de 5% sobre o valor da fatura do mês correspondente; Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
et_source_item('et_ocs_150_2020',76,'6.1.1').
et_source_location('et_ocs_150_2020',76,pages([25])).
et_specification('et_ocs_150_2020',76,'red_hat_linux_subscription_and_support','documented_item','6.1.1 Para cada hora de atraso nas solicitações de Severidade urgente e alta será aplicado desconto de 5% sobre o valor da fatura do mês correspondente; Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
et_provenance('c150_2020_et_00076','et_ocs_150_2020',paragraphs([76])).
et_provenance_page('c150_2020_et_00076','et_ocs_150_2020',pages([25])).
et_clause_scope('c150_2020_et_00076','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00077','ET 6.1.1','OCS nº 150/2020 Contrato SRM nº 4400004294').
clause_of('c150_2020_et_00077','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',77,'OCS nº 150/2020 Contrato SRM nº 4400004294').
et_source_item('et_ocs_150_2020',77,'pagina_26').
et_source_location('et_ocs_150_2020',77,pages([26])).
et_specification('et_ocs_150_2020',77,'red_hat_linux_subscription_and_support','documented_item','OCS nº 150/2020 Contrato SRM nº 4400004294').
et_provenance('c150_2020_et_00077','et_ocs_150_2020',paragraphs([77])).
et_provenance_page('c150_2020_et_00077','et_ocs_150_2020',pages([26])).
et_clause_scope('c150_2020_et_00077','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00078','ET 6.1.2','6.1.2 Para cada hora comercial de atraso nas solicitações de Severidade média e baixa será aplicado desconto de 0,5% sobre o valor da fatura do mês correspondente;').
clause_of('c150_2020_et_00078','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',78,'6.1.2 Para cada hora comercial de atraso nas solicitações de Severidade média e baixa será aplicado desconto de 0,5% sobre o valor da fatura do mês correspondente;').
et_source_item('et_ocs_150_2020',78,'6.1.2').
et_source_location('et_ocs_150_2020',78,pages([26])).
et_specification('et_ocs_150_2020',78,'red_hat_linux_subscription_and_support','documented_item','6.1.2 Para cada hora comercial de atraso nas solicitações de Severidade média e baixa será aplicado desconto de 0,5% sobre o valor da fatura do mês correspondente;').
et_provenance('c150_2020_et_00078','et_ocs_150_2020',paragraphs([78])).
et_provenance_page('c150_2020_et_00078','et_ocs_150_2020',pages([26])).
et_clause_scope('c150_2020_et_00078','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00079','ET 6.1.3','6.1.3 O desconto, caso o atraso se constitua em fração de hora, será aplicado conforme a seguinte tabela: Intervalo (em Fração de hora a ser minutos de atraso) considerada no desconto De 0 a 15 0,25 De 16 a 30 0,50 De 31 a 45 0,75 De 46 a 60 1').
clause_of('c150_2020_et_00079','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',79,'6.1.3 O desconto, caso o atraso se constitua em fração de hora, será aplicado conforme a seguinte tabela: Intervalo (em Fração de hora a ser minutos de atraso) considerada no desconto De 0 a 15 0,25 De 16 a 30 0,50 De 31 a 45 0,75 De 46 a 60 1').
et_source_item('et_ocs_150_2020',79,'6.1.3').
et_source_location('et_ocs_150_2020',79,pages([26])).
et_specification('et_ocs_150_2020',79,'red_hat_linux_subscription_and_support','documented_item','6.1.3 O desconto, caso o atraso se constitua em fração de hora, será aplicado conforme a seguinte tabela: Intervalo (em Fração de hora a ser minutos de atraso) considerada no desconto De 0 a 15 0,25 De 16 a 30 0,50 De 31 a 45 0,75 De 46 a 60 1').
et_provenance('c150_2020_et_00079','et_ocs_150_2020',paragraphs([79])).
et_provenance_page('c150_2020_et_00079','et_ocs_150_2020',pages([26])).
et_clause_scope('c150_2020_et_00079','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00080','ET 6.1.4','6.1.4 Caso os ajustes na fatura mensal ultrapassem o limite permitido no contrato, a CONTRATADA estará sujeita às penalidades descritas no Item 7.').
clause_of('c150_2020_et_00080','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',80,'6.1.4 Caso os ajustes na fatura mensal ultrapassem o limite permitido no contrato, a CONTRATADA estará sujeita às penalidades descritas no Item 7.').
et_source_item('et_ocs_150_2020',80,'6.1.4').
et_source_location('et_ocs_150_2020',80,pages([26])).
et_specification('et_ocs_150_2020',80,'red_hat_linux_subscription_and_support','documented_item','6.1.4 Caso os ajustes na fatura mensal ultrapassem o limite permitido no contrato, a CONTRATADA estará sujeita às penalidades descritas no Item 7.').
et_provenance('c150_2020_et_00080','et_ocs_150_2020',paragraphs([80])).
et_provenance_page('c150_2020_et_00080','et_ocs_150_2020',pages([26])).
et_clause_scope('c150_2020_et_00080','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00081','ET 6.2','6.2 Os ajustes serão aplicados sobre o valor da fatura mensal correspondente à competência posterior àquela da ocorrência de violação dos níveis de serviço, à exceção da última cobrança, quando o desconto deverá ser aplicado à fatura do mês de ocorrência. 7 PENALIDADES').
clause_of('c150_2020_et_00081','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',81,'6.2 Os ajustes serão aplicados sobre o valor da fatura mensal correspondente à competência posterior àquela da ocorrência de violação dos níveis de serviço, à exceção da última cobrança, quando o desconto deverá ser aplicado à fatura do mês de ocorrência. 7 PENALIDADES').
et_source_item('et_ocs_150_2020',81,'6.2').
et_source_location('et_ocs_150_2020',81,pages([26])).
et_specification('et_ocs_150_2020',81,'red_hat_linux_subscription_and_support','documented_item','6.2 Os ajustes serão aplicados sobre o valor da fatura mensal correspondente à competência posterior àquela da ocorrência de violação dos níveis de serviço, à exceção da última cobrança, quando o desconto deverá ser aplicado à fatura do mês de ocorrência. 7 PENALIDADES').
et_provenance('c150_2020_et_00081','et_ocs_150_2020',paragraphs([81])).
et_provenance_page('c150_2020_et_00081','et_ocs_150_2020',pages([26])).
et_clause_scope('c150_2020_et_00081','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00082','ET 7.1','7.1 Em descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer obrigações contratuais e/ou legais, sem motivo justificado, a CONTRATADA ficará sujeita às seguintes penalidades:').
clause_of('c150_2020_et_00082','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',82,'7.1 Em descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer obrigações contratuais e/ou legais, sem motivo justificado, a CONTRATADA ficará sujeita às seguintes penalidades:').
et_source_item('et_ocs_150_2020',82,'7.1').
et_source_location('et_ocs_150_2020',82,pages([26])).
et_specification('et_ocs_150_2020',82,'red_hat_linux_subscription_and_support','documented_item','7.1 Em descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer obrigações contratuais e/ou legais, sem motivo justificado, a CONTRATADA ficará sujeita às seguintes penalidades:').
et_provenance('c150_2020_et_00082','et_ocs_150_2020',paragraphs([82])).
et_provenance_page('c150_2020_et_00082','et_ocs_150_2020',pages([26])).
et_clause_scope('c150_2020_et_00082','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00083','ET 7.1.1','7.1.1 Advertência;').
clause_of('c150_2020_et_00083','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',83,'7.1.1 Advertência;').
et_source_item('et_ocs_150_2020',83,'7.1.1').
et_source_location('et_ocs_150_2020',83,pages([26])).
et_specification('et_ocs_150_2020',83,'red_hat_linux_subscription_and_support','documented_item','7.1.1 Advertência;').
et_provenance('c150_2020_et_00083','et_ocs_150_2020',paragraphs([83])).
et_provenance_page('c150_2020_et_00083','et_ocs_150_2020',pages([26])).
et_clause_scope('c150_2020_et_00083','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00084','ET 7.1.2','7.1.2 Multa de 1%, para o caso de ajuste de pagamento ultrapassar o limite do item 6.1.4, por hora de atraso até o limite de 30% do valor global do contrato;').
clause_of('c150_2020_et_00084','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',84,'7.1.2 Multa de 1%, para o caso de ajuste de pagamento ultrapassar o limite do item 6.1.4, por hora de atraso até o limite de 30% do valor global do contrato;').
et_source_item('et_ocs_150_2020',84,'7.1.2').
et_source_location('et_ocs_150_2020',84,pages([26])).
et_specification('et_ocs_150_2020',84,'red_hat_linux_subscription_and_support','documented_item','7.1.2 Multa de 1%, para o caso de ajuste de pagamento ultrapassar o limite do item 6.1.4, por hora de atraso até o limite de 30% do valor global do contrato;').
et_provenance('c150_2020_et_00084','et_ocs_150_2020',paragraphs([84])).
et_provenance_page('c150_2020_et_00084','et_ocs_150_2020',pages([26])).
et_clause_scope('c150_2020_et_00084','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00085','ET 7.1.3','7.1.3 Multa de até 10%, apurada de acordo com a gravidade da infração, incidente sobre o valor global do Contrato; e').
clause_of('c150_2020_et_00085','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',85,'7.1.3 Multa de até 10%, apurada de acordo com a gravidade da infração, incidente sobre o valor global do Contrato; e').
et_source_item('et_ocs_150_2020',85,'7.1.3').
et_source_location('et_ocs_150_2020',85,pages([26])).
et_specification('et_ocs_150_2020',85,'red_hat_linux_subscription_and_support','documented_item','7.1.3 Multa de até 10%, apurada de acordo com a gravidade da infração, incidente sobre o valor global do Contrato; e').
et_provenance('c150_2020_et_00085','et_ocs_150_2020',paragraphs([85])).
et_provenance_page('c150_2020_et_00085','et_ocs_150_2020',pages([26])).
et_clause_scope('c150_2020_et_00085','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00086','ET 7.1.4','7.1.4 Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a dois anos, apurado em razão da natureza e gravidade da infração cometida.').
clause_of('c150_2020_et_00086','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',86,'7.1.4 Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a dois anos, apurado em razão da natureza e gravidade da infração cometida.').
et_source_item('et_ocs_150_2020',86,'7.1.4').
et_source_location('et_ocs_150_2020',86,pages([26])).
et_specification('et_ocs_150_2020',86,'red_hat_linux_subscription_and_support','documented_item','7.1.4 Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a dois anos, apurado em razão da natureza e gravidade da infração cometida.').
et_provenance('c150_2020_et_00086','et_ocs_150_2020',paragraphs([86])).
et_provenance_page('c150_2020_et_00086','et_ocs_150_2020',pages([26])).
et_clause_scope('c150_2020_et_00086','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00087','ET 7.2','7.2 O valor da multa poderá ser descontado da Nota Fiscal/fatura ou de crédito existente em favor do BNDES em relação à CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei.').
clause_of('c150_2020_et_00087','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',87,'7.2 O valor da multa poderá ser descontado da Nota Fiscal/fatura ou de crédito existente em favor do BNDES em relação à CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei.').
et_source_item('et_ocs_150_2020',87,'7.2').
et_source_location('et_ocs_150_2020',87,pages([26])).
et_specification('et_ocs_150_2020',87,'red_hat_linux_subscription_and_support','documented_item','7.2 O valor da multa poderá ser descontado da Nota Fiscal/fatura ou de crédito existente em favor do BNDES em relação à CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei.').
et_provenance('c150_2020_et_00087','et_ocs_150_2020',paragraphs([87])).
et_provenance_page('c150_2020_et_00087','et_ocs_150_2020',pages([26])).
et_clause_scope('c150_2020_et_00087','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00088','ET 7.3','7.3 Em qualquer hipótese de aplicação de sanções serão assegurados à CONTRATADA o contraditório e a ampla defesa. Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
clause_of('c150_2020_et_00088','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',88,'7.3 Em qualquer hipótese de aplicação de sanções serão assegurados à CONTRATADA o contraditório e a ampla defesa. Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
et_source_item('et_ocs_150_2020',88,'7.3').
et_source_location('et_ocs_150_2020',88,pages([26])).
et_specification('et_ocs_150_2020',88,'red_hat_linux_subscription_and_support','documented_item','7.3 Em qualquer hipótese de aplicação de sanções serão assegurados à CONTRATADA o contraditório e a ampla defesa. Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
et_provenance('c150_2020_et_00088','et_ocs_150_2020',paragraphs([88])).
et_provenance_page('c150_2020_et_00088','et_ocs_150_2020',pages([26])).
et_clause_scope('c150_2020_et_00088','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00089','ET 7.3','OCS nº 150/2020 Contrato SRM nº 4400004294').
clause_of('c150_2020_et_00089','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',89,'OCS nº 150/2020 Contrato SRM nº 4400004294').
et_source_item('et_ocs_150_2020',89,'pagina_27').
et_source_location('et_ocs_150_2020',89,pages([27])).
et_specification('et_ocs_150_2020',89,'red_hat_linux_subscription_and_support','documented_item','OCS nº 150/2020 Contrato SRM nº 4400004294').
et_provenance('c150_2020_et_00089','et_ocs_150_2020',paragraphs([89])).
et_provenance_page('c150_2020_et_00089','et_ocs_150_2020',pages([27])).
et_clause_scope('c150_2020_et_00089','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00090','ET 7.4','7.4 O total das multas aplicadas não poderá exceder a 30% do valor global do contrato.').
clause_of('c150_2020_et_00090','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',90,'7.4 O total das multas aplicadas não poderá exceder a 30% do valor global do contrato.').
et_source_item('et_ocs_150_2020',90,'7.4').
et_source_location('et_ocs_150_2020',90,pages([27])).
et_specification('et_ocs_150_2020',90,'red_hat_linux_subscription_and_support','documented_item','7.4 O total das multas aplicadas não poderá exceder a 30% do valor global do contrato.').
et_provenance('c150_2020_et_00090','et_ocs_150_2020',paragraphs([90])).
et_provenance_page('c150_2020_et_00090','et_ocs_150_2020',pages([27])).
et_clause_scope('c150_2020_et_00090','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00091','ET 7.5','7.5 A aplicação das sanções previstas não impede a extinção do Contrato pelo BNDES nas hipóteses legalmente previstas e conforme estabelecido naquele instrumento. 8 REAJUSTE').
clause_of('c150_2020_et_00091','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',91,'7.5 A aplicação das sanções previstas não impede a extinção do Contrato pelo BNDES nas hipóteses legalmente previstas e conforme estabelecido naquele instrumento. 8 REAJUSTE').
et_source_item('et_ocs_150_2020',91,'7.5').
et_source_location('et_ocs_150_2020',91,pages([27])).
et_specification('et_ocs_150_2020',91,'red_hat_linux_subscription_and_support','documented_item','7.5 A aplicação das sanções previstas não impede a extinção do Contrato pelo BNDES nas hipóteses legalmente previstas e conforme estabelecido naquele instrumento. 8 REAJUSTE').
et_provenance('c150_2020_et_00091','et_ocs_150_2020',paragraphs([91])).
et_provenance_page('c150_2020_et_00091','et_ocs_150_2020',pages([27])).
et_clause_scope('c150_2020_et_00091','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00092','ET 8.1','8.1 O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI. 9 DOCUMENTAÇÃO PARA ACEITAÇÃO DA PROPOSTA DE PREÇO').
clause_of('c150_2020_et_00092','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',92,'8.1 O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI. 9 DOCUMENTAÇÃO PARA ACEITAÇÃO DA PROPOSTA DE PREÇO').
et_source_item('et_ocs_150_2020',92,'8.1').
et_source_location('et_ocs_150_2020',92,pages([27])).
et_specification('et_ocs_150_2020',92,'red_hat_linux_subscription_and_support','documented_item','8.1 O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI. 9 DOCUMENTAÇÃO PARA ACEITAÇÃO DA PROPOSTA DE PREÇO').
et_provenance('c150_2020_et_00092','et_ocs_150_2020',paragraphs([92])).
et_provenance_page('c150_2020_et_00092','et_ocs_150_2020',pages([27])).
et_clause_scope('c150_2020_et_00092','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00093','ET 9.1','9.1 Os Licitantes deverão apresentar Planilha de Preços, observando o modelo a seguir, contendo valores unitários mensais e totais. Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
clause_of('c150_2020_et_00093','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',93,'9.1 Os Licitantes deverão apresentar Planilha de Preços, observando o modelo a seguir, contendo valores unitários mensais e totais. Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
et_source_item('et_ocs_150_2020',93,'9.1').
et_source_location('et_ocs_150_2020',93,pages([27])).
et_specification('et_ocs_150_2020',93,'red_hat_linux_subscription_and_support','documented_item','9.1 Os Licitantes deverão apresentar Planilha de Preços, observando o modelo a seguir, contendo valores unitários mensais e totais. Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
et_provenance('c150_2020_et_00093','et_ocs_150_2020',paragraphs([93])).
et_provenance_page('c150_2020_et_00093','et_ocs_150_2020',pages([27])).
et_clause_scope('c150_2020_et_00093','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00094','ET 9.1','OCS nº 150/2020 Contrato SRM nº 4400004294').
clause_of('c150_2020_et_00094','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',94,'OCS nº 150/2020 Contrato SRM nº 4400004294').
et_source_item('et_ocs_150_2020',94,'pagina_28').
et_source_location('et_ocs_150_2020',94,pages([28])).
et_specification('et_ocs_150_2020',94,'red_hat_linux_subscription_and_support','documented_item','OCS nº 150/2020 Contrato SRM nº 4400004294').
et_provenance('c150_2020_et_00094','et_ocs_150_2020',paragraphs([94])).
et_provenance_page('c150_2020_et_00094','et_ocs_150_2020',pages([28])).
et_clause_scope('c150_2020_et_00094','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00095','ET 9.1','Item Código Tipo de Tipo de Resilient Qtd Valor Valor Mensal Subscrição Suporte Storage Unitário Mensal').
clause_of('c150_2020_et_00095','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',95,'Item Código Tipo de Tipo de Resilient Qtd Valor Valor Mensal Subscrição Suporte Storage Unitário Mensal').
et_source_item('et_ocs_150_2020',95,'pagina_28').
et_source_location('et_ocs_150_2020',95,pages([28])).
et_specification('et_ocs_150_2020',95,'red_hat_linux_subscription_and_support','documented_item','Item Código Tipo de Tipo de Resilient Qtd Valor Valor Mensal Subscrição Suporte Storage Unitário Mensal').
et_provenance('c150_2020_et_00095','et_ocs_150_2020',paragraphs([95])).
et_provenance_page('c150_2020_et_00095','et_ocs_150_2020',pages([28])).
et_clause_scope('c150_2020_et_00095','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00096','ET 9.1','Virtual').
clause_of('c150_2020_et_00096','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',96,'Virtual').
et_source_item('et_ocs_150_2020',96,'pagina_28').
et_source_location('et_ocs_150_2020',96,pages([28])).
et_specification('et_ocs_150_2020',96,'red_hat_linux_subscription_and_support','documented_item','Virtual').
et_provenance('c150_2020_et_00096','et_ocs_150_2020',paragraphs([96])).
et_provenance_page('c150_2020_et_00096','et_ocs_150_2020',pages([28])).
et_clause_scope('c150_2020_et_00096','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00097','ET 1.1.1','1.1.1. RH00021F3 Premium Sim 28 Datacenter (A0) (A = 28 x A0) Virtual').
clause_of('c150_2020_et_00097','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',97,'1.1.1. RH00021F3 Premium Sim 28 Datacenter (A0) (A = 28 x A0) Virtual').
et_source_item('et_ocs_150_2020',97,'1.1.1').
et_source_location('et_ocs_150_2020',97,pages([28])).
et_specification('et_ocs_150_2020',97,'red_hat_linux_subscription_and_support','documented_item','1.1.1. RH00021F3 Premium Sim 28 Datacenter (A0) (A = 28 x A0) Virtual').
et_provenance('c150_2020_et_00097','et_ocs_150_2020',paragraphs([97])).
et_provenance_page('c150_2020_et_00097','et_ocs_150_2020',pages([28])).
et_clause_scope('c150_2020_et_00097','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00098','ET 1.1.2','1.1.2. RH00006F3 Premium Não 10 Datacenter (B0) (B = 10 x B0) Virtual').
clause_of('c150_2020_et_00098','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',98,'1.1.2. RH00006F3 Premium Não 10 Datacenter (B0) (B = 10 x B0) Virtual').
et_source_item('et_ocs_150_2020',98,'1.1.2').
et_source_location('et_ocs_150_2020',98,pages([28])).
et_specification('et_ocs_150_2020',98,'red_hat_linux_subscription_and_support','documented_item','1.1.2. RH00006F3 Premium Não 10 Datacenter (B0) (B = 10 x B0) Virtual').
et_provenance('c150_2020_et_00098','et_ocs_150_2020',paragraphs([98])).
et_provenance_page('c150_2020_et_00098','et_ocs_150_2020',pages([28])).
et_clause_scope('c150_2020_et_00098','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00099','ET 1.1.3','1.1.3. RH00022F3 Standard Sim 10 Datacenter (C0) (C = 10 x C0) Virtual').
clause_of('c150_2020_et_00099','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',99,'1.1.3. RH00022F3 Standard Sim 10 Datacenter (C0) (C = 10 x C0) Virtual').
et_source_item('et_ocs_150_2020',99,'1.1.3').
et_source_location('et_ocs_150_2020',99,pages([28])).
et_specification('et_ocs_150_2020',99,'red_hat_linux_subscription_and_support','documented_item','1.1.3. RH00022F3 Standard Sim 10 Datacenter (C0) (C = 10 x C0) Virtual').
et_provenance('c150_2020_et_00099','et_ocs_150_2020',paragraphs([99])).
et_provenance_page('c150_2020_et_00099','et_ocs_150_2020',pages([28])).
et_clause_scope('c150_2020_et_00099','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00100','ET 1.1.4','1.1.4. RH00007F3 Standard Não 4 Datacenter (D0) (D = 4 x D0) Physical/').
clause_of('c150_2020_et_00100','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',100,'1.1.4. RH00007F3 Standard Não 4 Datacenter (D0) (D = 4 x D0) Physical/').
et_source_item('et_ocs_150_2020',100,'1.1.4').
et_source_location('et_ocs_150_2020',100,pages([28])).
et_specification('et_ocs_150_2020',100,'red_hat_linux_subscription_and_support','documented_item','1.1.4. RH00007F3 Standard Não 4 Datacenter (D0) (D = 4 x D0) Physical/').
et_provenance('c150_2020_et_00100','et_ocs_150_2020',paragraphs([100])).
et_provenance_page('c150_2020_et_00100','et_ocs_150_2020',pages([28])).
et_clause_scope('c150_2020_et_00100','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00101','ET 1.1.5','1.1.5. RH00008F3 Premium Não 36 Virtual Nodes (E0) (E = 36 x E0) Physical/').
clause_of('c150_2020_et_00101','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',101,'1.1.5. RH00008F3 Premium Não 36 Virtual Nodes (E0) (E = 36 x E0) Physical/').
et_source_item('et_ocs_150_2020',101,'1.1.5').
et_source_location('et_ocs_150_2020',101,pages([28])).
et_specification('et_ocs_150_2020',101,'red_hat_linux_subscription_and_support','documented_item','1.1.5. RH00008F3 Premium Não 36 Virtual Nodes (E0) (E = 36 x E0) Physical/').
et_provenance('c150_2020_et_00101','et_ocs_150_2020',paragraphs([101])).
et_provenance_page('c150_2020_et_00101','et_ocs_150_2020',pages([28])).
et_clause_scope('c150_2020_et_00101','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00102','ET 1.1.6','1.1.6. RH00009F3 Standard Não 6 Virtual Nodes (F0) (F = 6 x F0) Total Mensal (T = Até A+B+C+D+E+F) Valor Global (Até T * 24)').
clause_of('c150_2020_et_00102','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',102,'1.1.6. RH00009F3 Standard Não 6 Virtual Nodes (F0) (F = 6 x F0) Total Mensal (T = Até A+B+C+D+E+F) Valor Global (Até T * 24)').
et_source_item('et_ocs_150_2020',102,'1.1.6').
et_source_location('et_ocs_150_2020',102,pages([28])).
et_specification('et_ocs_150_2020',102,'red_hat_linux_subscription_and_support','documented_item','1.1.6. RH00009F3 Standard Não 6 Virtual Nodes (F0) (F = 6 x F0) Total Mensal (T = Até A+B+C+D+E+F) Valor Global (Até T * 24)').
et_provenance('c150_2020_et_00102','et_ocs_150_2020',paragraphs([102])).
et_provenance_page('c150_2020_et_00102','et_ocs_150_2020',pages([28])).
et_clause_scope('c150_2020_et_00102','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00103','ET 9.2','9.2 Nos preços cotados devem estar incluídas todas as despesas com encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis, necessários ao integral cumprimento do objeto contratado.').
clause_of('c150_2020_et_00103','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',103,'9.2 Nos preços cotados devem estar incluídas todas as despesas com encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis, necessários ao integral cumprimento do objeto contratado.').
et_source_item('et_ocs_150_2020',103,'9.2').
et_source_location('et_ocs_150_2020',103,pages([28])).
et_specification('et_ocs_150_2020',103,'red_hat_linux_subscription_and_support','documented_item','9.2 Nos preços cotados devem estar incluídas todas as despesas com encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis, necessários ao integral cumprimento do objeto contratado.').
et_provenance('c150_2020_et_00103','et_ocs_150_2020',paragraphs([103])).
et_provenance_page('c150_2020_et_00103','et_ocs_150_2020',pages([28])).
et_clause_scope('c150_2020_et_00103','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00104','ET 9.3','9.3 Caso a LICITANTE VENCEDORA não seja o próprio fabricante da solução, deverá ser apresentada declaração da própria LICITANTE de que está autorizada pelo fabricante para comercializar as subscrições da solução integrante do objeto destas Especificações Técnicas, e de que não obteve vantagens comerciais junto ao fabricante (registro de oportunidade). Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
clause_of('c150_2020_et_00104','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',104,'9.3 Caso a LICITANTE VENCEDORA não seja o próprio fabricante da solução, deverá ser apresentada declaração da própria LICITANTE de que está autorizada pelo fabricante para comercializar as subscrições da solução integrante do objeto destas Especificações Técnicas, e de que não obteve vantagens comerciais junto ao fabricante (registro de oportunidade). Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
et_source_item('et_ocs_150_2020',104,'9.3').
et_source_location('et_ocs_150_2020',104,pages([28])).
et_specification('et_ocs_150_2020',104,'red_hat_linux_subscription_and_support','documented_item','9.3 Caso a LICITANTE VENCEDORA não seja o próprio fabricante da solução, deverá ser apresentada declaração da própria LICITANTE de que está autorizada pelo fabricante para comercializar as subscrições da solução integrante do objeto destas Especificações Técnicas, e de que não obteve vantagens comerciais junto ao fabricante (registro de oportunidade). Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
et_provenance('c150_2020_et_00104','et_ocs_150_2020',paragraphs([104])).
et_provenance_page('c150_2020_et_00104','et_ocs_150_2020',pages([28])).
et_clause_scope('c150_2020_et_00104','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00105','ET 9.3','OCS nº 150/2020 Contrato SRM nº 4400004294').
clause_of('c150_2020_et_00105','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',105,'OCS nº 150/2020 Contrato SRM nº 4400004294').
et_source_item('et_ocs_150_2020',105,'pagina_29').
et_source_location('et_ocs_150_2020',105,pages([29])).
et_specification('et_ocs_150_2020',105,'red_hat_linux_subscription_and_support','documented_item','OCS nº 150/2020 Contrato SRM nº 4400004294').
et_provenance('c150_2020_et_00105','et_ocs_150_2020',paragraphs([105])).
et_provenance_page('c150_2020_et_00105','et_ocs_150_2020',pages([29])).
et_clause_scope('c150_2020_et_00105','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00106','ET 9.3','10 VALOR ESTIMADO DA LICITAÇÃO').
clause_of('c150_2020_et_00106','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',106,'10 VALOR ESTIMADO DA LICITAÇÃO').
et_source_item('et_ocs_150_2020',106,'pagina_29').
et_source_location('et_ocs_150_2020',106,pages([29])).
et_specification('et_ocs_150_2020',106,'red_hat_linux_subscription_and_support','documented_item','10 VALOR ESTIMADO DA LICITAÇÃO').
et_provenance('c150_2020_et_00106','et_ocs_150_2020',paragraphs([106])).
et_provenance_page('c150_2020_et_00106','et_ocs_150_2020',pages([29])).
et_clause_scope('c150_2020_et_00106','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00107','ET 10.1','10.1 O valor global máximo estimado para a contratação é de até R$ 1.981.193,76. Os valores máximos unitário e mensal, bem como os valor global máximo são apresentados na tabela a seguir. Valor Valor Total em 24 Tipo de Tipo de Resilient Unitário Mensal meses Subscrição Suporte Storage Qtd Mensal (R$) (R$) (R$) Virtual Datacenter Premium Sim 28 1.383,24 38.730,72 929.537,28 Virtual Datacenter Premium Não 10 1.298,20 12.982,00 311.568,00 Virtual Datacenter Standard Sim 10 1.074,83 10.748,30 257.959,20 Virtual Datacenter Standard Não 4 887,85 3.551,40 85.233,60 Physical/ Virtual Premium Não 36 411,69 14.820,84 355.700,16 Nodes Physical/ Virtual Standard Não 6 286,08 1.716,48 41.195,52 Nodes Total 82.549,74 1.981.193,76').
clause_of('c150_2020_et_00107','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',107,'10.1 O valor global máximo estimado para a contratação é de até R$ 1.981.193,76. Os valores máximos unitário e mensal, bem como os valor global máximo são apresentados na tabela a seguir. Valor Valor Total em 24 Tipo de Tipo de Resilient Unitário Mensal meses Subscrição Suporte Storage Qtd Mensal (R$) (R$) (R$) Virtual Datacenter Premium Sim 28 1.383,24 38.730,72 929.537,28 Virtual Datacenter Premium Não 10 1.298,20 12.982,00 311.568,00 Virtual Datacenter Standard Sim 10 1.074,83 10.748,30 257.959,20 Virtual Datacenter Standard Não 4 887,85 3.551,40 85.233,60 Physical/ Virtual Premium Não 36 411,69 14.820,84 355.700,16 Nodes Physical/ Virtual Standard Não 6 286,08 1.716,48 41.195,52 Nodes Total 82.549,74 1.981.193,76').
et_source_item('et_ocs_150_2020',107,'10.1').
et_source_location('et_ocs_150_2020',107,pages([29])).
et_specification('et_ocs_150_2020',107,'red_hat_linux_subscription_and_support','documented_item','10.1 O valor global máximo estimado para a contratação é de até R$ 1.981.193,76. Os valores máximos unitário e mensal, bem como os valor global máximo são apresentados na tabela a seguir. Valor Valor Total em 24 Tipo de Tipo de Resilient Unitário Mensal meses Subscrição Suporte Storage Qtd Mensal (R$) (R$) (R$) Virtual Datacenter Premium Sim 28 1.383,24 38.730,72 929.537,28 Virtual Datacenter Premium Não 10 1.298,20 12.982,00 311.568,00 Virtual Datacenter Standard Sim 10 1.074,83 10.748,30 257.959,20 Virtual Datacenter Standard Não 4 887,85 3.551,40 85.233,60 Physical/ Virtual Premium Não 36 411,69 14.820,84 355.700,16 Nodes Physical/ Virtual Standard Não 6 286,08 1.716,48 41.195,52 Nodes Total 82.549,74 1.981.193,76').
et_provenance('c150_2020_et_00107','et_ocs_150_2020',paragraphs([107])).
et_provenance_page('c150_2020_et_00107','et_ocs_150_2020',pages([29])).
et_clause_scope('c150_2020_et_00107','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00108','ET 10.2','10.2 Tanto o valor global da solução como o valor de cada item estimado constituem os máximos aceitáveis pelo BNDES. Os valores unitários acima deverão ser definidos como máximos admitidos na licitação, com o intuito de evitar a ocorrência da distribuição inadequada dos valores na planilha de preços dos Licitantes. 11 GARANTIA CONTRATUAL').
clause_of('c150_2020_et_00108','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',108,'10.2 Tanto o valor global da solução como o valor de cada item estimado constituem os máximos aceitáveis pelo BNDES. Os valores unitários acima deverão ser definidos como máximos admitidos na licitação, com o intuito de evitar a ocorrência da distribuição inadequada dos valores na planilha de preços dos Licitantes. 11 GARANTIA CONTRATUAL').
et_source_item('et_ocs_150_2020',108,'10.2').
et_source_location('et_ocs_150_2020',108,pages([29])).
et_specification('et_ocs_150_2020',108,'red_hat_linux_subscription_and_support','documented_item','10.2 Tanto o valor global da solução como o valor de cada item estimado constituem os máximos aceitáveis pelo BNDES. Os valores unitários acima deverão ser definidos como máximos admitidos na licitação, com o intuito de evitar a ocorrência da distribuição inadequada dos valores na planilha de preços dos Licitantes. 11 GARANTIA CONTRATUAL').
et_provenance('c150_2020_et_00108','et_ocs_150_2020',paragraphs([108])).
et_provenance_page('c150_2020_et_00108','et_ocs_150_2020',pages([29])).
et_clause_scope('c150_2020_et_00108','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00109','ET 11.1','11.1 A LICITANTE vencedora deverá prestar garantia contratual no valor equivalente a 5% (cinco por cento) sobre o valor do Contrato, na modalidade que vier a escolher, dentre as previstas no parágrafo primeiro do artigo 70, da Lei nº 13.303/2016, no prazo máximo de até Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
clause_of('c150_2020_et_00109','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',109,'11.1 A LICITANTE vencedora deverá prestar garantia contratual no valor equivalente a 5% (cinco por cento) sobre o valor do Contrato, na modalidade que vier a escolher, dentre as previstas no parágrafo primeiro do artigo 70, da Lei nº 13.303/2016, no prazo máximo de até Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
et_source_item('et_ocs_150_2020',109,'11.1').
et_source_location('et_ocs_150_2020',109,pages([29])).
et_specification('et_ocs_150_2020',109,'red_hat_linux_subscription_and_support','documented_item','11.1 A LICITANTE vencedora deverá prestar garantia contratual no valor equivalente a 5% (cinco por cento) sobre o valor do Contrato, na modalidade que vier a escolher, dentre as previstas no parágrafo primeiro do artigo 70, da Lei nº 13.303/2016, no prazo máximo de até Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
et_provenance('c150_2020_et_00109','et_ocs_150_2020',paragraphs([109])).
et_provenance_page('c150_2020_et_00109','et_ocs_150_2020',pages([29])).
et_clause_scope('c150_2020_et_00109','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00110','ET 11.1','OCS nº 150/2020 Contrato SRM nº 4400004294').
clause_of('c150_2020_et_00110','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',110,'OCS nº 150/2020 Contrato SRM nº 4400004294').
et_source_item('et_ocs_150_2020',110,'pagina_30').
et_source_location('et_ocs_150_2020',110,pages([30])).
et_specification('et_ocs_150_2020',110,'red_hat_linux_subscription_and_support','documented_item','OCS nº 150/2020 Contrato SRM nº 4400004294').
et_provenance('c150_2020_et_00110','et_ocs_150_2020',paragraphs([110])).
et_provenance_page('c150_2020_et_00110','et_ocs_150_2020',pages([30])).
et_clause_scope('c150_2020_et_00110','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00111','ET 11.1','10 (dez) dias úteis, prorrogável por igual período, a critério do BNDES, contado a partir da convocação do BNDES.').
clause_of('c150_2020_et_00111','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',111,'10 (dez) dias úteis, prorrogável por igual período, a critério do BNDES, contado a partir da convocação do BNDES.').
et_source_item('et_ocs_150_2020',111,'pagina_30').
et_source_location('et_ocs_150_2020',111,pages([30])).
et_specification('et_ocs_150_2020',111,'red_hat_linux_subscription_and_support','documented_item','10 (dez) dias úteis, prorrogável por igual período, a critério do BNDES, contado a partir da convocação do BNDES.').
et_provenance('c150_2020_et_00111','et_ocs_150_2020',paragraphs([111])).
et_provenance_page('c150_2020_et_00111','et_ocs_150_2020',pages([30])).
et_clause_scope('c150_2020_et_00111','general').
contract_clause('contrato_ocs_150_2020','c150_2020_et_00112','ET 11.1','Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
clause_of('c150_2020_et_00112','contrato_ocs_150_2020').
et_source_paragraph('et_ocs_150_2020',112,'Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
et_source_item('et_ocs_150_2020',112,'pagina_30').
et_source_location('et_ocs_150_2020',112,pages([30])).
et_specification('et_ocs_150_2020',112,'red_hat_linux_subscription_and_support','documented_item','Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
et_provenance('c150_2020_et_00112','et_ocs_150_2020',paragraphs([112])).
et_provenance_page('c150_2020_et_00112','et_ocs_150_2020',pages([30])).
et_clause_scope('c150_2020_et_00112','general').
et_document('et_ocs_150_2020','Contrato_OCS_150_2020.pdf','b8b646af87b63ad4b874166e5af27608a433398ff81af311c4222788c830c0b5').
et_document_for_contract('et_ocs_150_2020','contrato_ocs_150_2020').
et_document_pdf_pages('et_ocs_150_2020',[19,20,21,22,23,24,25,26,27,28,29,30]).
et_document_link('et_ocs_150_2020','contrato_ocs_150_2020','c150_2020_main_00004').
annex_document_status('contrato_ocs_150_2020',2,'contract_annex_document').
annex_source_unit('doc_ocs_150_2020',2,'page_31',[31],'Classificação: Documento Ostensivo (conforme Lei 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 OCS nº 150/2020 Contrato SRM nº 4400004294 CONTRATO OCS Nº 150/2020 - BNDES ANEXO II – PROPOSTA DA CONTRATADA 31 Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
annex_source_unit('doc_ocs_150_2020',2,'page_32',[32],'Classificação: Documento Ostensivo (conforme Lei 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 OCS nº 150/2020 Contrato SRM nº 4400004294 32 Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
annex_document_status('contrato_ocs_150_2020',3,'contract_annex_document').
annex_source_unit('doc_ocs_150_2020',3,'page_33',[33],'Classificação: Documento Ostensivo (conforme Lei 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 OCS nº 150/2020 Contrato SRM nº 4400004294 CONTRATO OCS Nº 150/2020 – BNDES ANEXO III – MATRIZ DE RISCO Categoria Descrição Consequência Medidas Alocação do Risco Mitigadoras do Risco Risco Atraso na execução do Aumento do Diligência do Contratado atinente objeto contratual por custo do produto Contratado ao Tempo culpa do Contratado. e/ou do serviço. na execução da Execução contratual. Fatos retardadores ou Aumento do Planejamento Contratado impeditivos da custo do produto empresarial. execução do Contrato e/ou do serviço. próprios do risco ordinário da atividade empresarial ou da execução. Fatos retardadores ou Aumento do Revisão de preço. BNDES impeditivos da custo do produto execução do Contrato e/ou do serviço. que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço do Contratado. Risco da Alteração de Aumento ou Planejamento Contratado Atividade enquadramento diminuição do tributário. Empresarial tributário, em razão do lucro do resultado ou de Contratado. mudança da atividade empresarial, bem como por erro do Contratado na avaliação da hipótese de incidência tributária. Variação da taxa de Aumento ou Instrumentos Contratado câmbio. diminuição do financeiros custo do produto de proteção e/ou do serviço. cambial (hedge). Elevação dos custos Aumento do Reajuste anual de BNDES operacionais para o custo do produto preço. desenvolvimento da e/ou do serviço. atividade empresarial em geral e para a execução do objeto em particular, tais como aumento de 33 Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
annex_source_unit('doc_ocs_150_2020',3,'page_34',[34],'Classificação: Documento Ostensivo (conforme Lei 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 OCS nº 150/2020 Contrato SRM nº 4400004294 preço de insumos, prestadores de serviço e mão de obra. Elevação dos custos Aumento do Planejamento Contratado operacionais definidos custo do produto empresarial. na linha anterior, e/ou do serviço. quando superior ao índice de reajuste previsto na Cláusula de Equilíbrio Econômico-Financeiro do Contrato. Riscos Responsabilização do Geração de Ressarcimento, Contratado Trabalhista BNDES por verbas custos pelo e trabalhistas e trabalhistas e/ou Contratado, ou Previdenciário previdenciárias dos previdenciários retenção de profissionais do para o BNDES, pagamento e Contratado alocados além de compensação com na execução do objeto eventuais valores a este contratual. honorários devidos, da advocatícios, quantia multas e verbas despendida pelo sucumbenciais. BNDES. Risco Responsabilização do Débito ou crédito Ressarcimento, Contratado Tributário BNDES por tributário ou pelo e Fiscal recolhimento indevido fiscal (não Contratado, ou (Não em valor menor ou tributário). retenção de Tributário). maior que o pagamento e necessário, ou ainda compensação com de ausência de valores a este recolhimento, quando devidos, da devido, sem que haja quantia culpa do BNDES. despendida pelo BNDES. 34 Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
annex_document_status('contrato_ocs_150_2020',6,'template_only').
annex_source_unit('doc_ocs_150_2020',6,'page_35',[35],'Classificação: Documento Ostensivo (conforme Lei 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 OCS nº 150/2020 Contrato SRM nº 4400004294 CONTRATO OCS Nº 150/2020 – BNDES ANEXO VI - MINUTA DE TERMO DE CONFIDENCIALIDADE MINUTA A TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL _____, por seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes Cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES (Contrato OCS nº 150/2020 - SRM 4400004294 celebrado em ___/___/___), estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal do BNDES, signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. listagens e documentações com informações confidenciais a que venha a ter acesso; II. documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. metodologias e ferramentas de desenvolvimento de produtos elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; 35 Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
annex_source_unit('doc_ocs_150_2020',6,'page_36',[36],'Classificação: Documento Ostensivo (conforme Lei 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 OCS nº 150/2020 Contrato SRM nº 4400004294 IV. valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; e V. documentos e informações utilizados na execução dos serviços do Contrato OCS nº 150/2020. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 150/2020, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 150/2020, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço, seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 150/2020, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua 36 Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
annex_source_unit('doc_ocs_150_2020',6,'page_37',[37],'Classificação: Documento Ostensivo (conforme Lei 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 OCS nº 150/2020 Contrato SRM nº 4400004294 ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará a responsabilidade civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA OITAVA O RESPONSÁVEL se compromete, no âmbito do CONTRATO objeto do presente Termo, a apresentar às EMPRESAS DO SISTEMA BNDES declaração individual de adesão e aceitação das Cláusulas do TERMO DE CONFIDENCIALIDADE para Profissionais, de cada integrante ou participante da Equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 150/2020. De Acordo, Rio de Janeiro, ___ de __________ de ___. Representante Legal do Contratado: ______________________________ Nome: ____________________________________ Cargo/Função: ___________________ CPF: ________________ Telefone: ______________ E-mail: ________________________ Documento de Identidade (número, data, emissor): ________________________________ 37 Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
annex_source_unit('doc_ocs_150_2020',6,'page_38',[38],'Classificação: Documento Ostensivo (conforme Lei 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 OCS nº 150/2020 Contrato SRM nº 4400004294 MINUTA B TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS _____, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes Cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES (Contrato OCS nº 150/2020 - SRM 4400004294, celebrado em ___/___/___), estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por sociedade que preste serviço às EMPRESAS DO SISTEMA BNDES; II. documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. metodologias e ferramentas de desenvolvimento de produtos e serviços, desenvolvidas pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; e 38 Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
annex_source_unit('doc_ocs_150_2020',6,'page_39',[39],'Classificação: Documento Ostensivo (conforme Lei 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 OCS nº 150/2020 Contrato SRM nº 4400004294 V. documentos e informações utilizados na execução dos serviços do Contrato OCS nº 150/2020. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 150/2020, a tratá-la diferentemente. Em hipótese alguma, a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 150/2020, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. 39 Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
annex_source_unit('doc_ocs_150_2020',6,'page_40',[40],'Classificação: Documento Ostensivo (conforme Lei 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 OCS nº 150/2020 Contrato SRM nº 4400004294 CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará a responsabilidade civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº 150/2020, e abrangem as informações presentes e futuras. De Acordo, Rio de Janeiro, ___ de __________ de ___. Profissionais da Equipe: ______________________________ Nome: ____________________________________ Cargo/Função: ___________________ CPF: ________________ Telefone: ______________ E-mail: ________________________ Documento de Identidade (número, data, emissor): ________________________________ 40 Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
document_unit_parent('c150_2020_norm_0001','c150_2020_main_00004').
contract_provenance('c150_2020_norm_0001','doc_ocs_150_2020',paragraphs([4])).
contract_provenance_page('c150_2020_norm_0001','doc_ocs_150_2020',pages([1])).
contract_clause('contrato_ocs_150_2020','c150_2020_norm_0001','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a contratação de subscrição de serviços de atualização e suporte do sistema operacional Red Hat Enterprise Linux with Smart Management, conforme especificações constantes do Termo de Referência e da Proposta apresentada pela CONTRATADA, respectivamente, Anexos I e II deste Contrato.').
clause_of('c150_2020_norm_0001','contrato_ocs_150_2020').
contract_legal_relation('c150_2020_norm_0001','duty_to_act','c150_2020_provider','perform_contracted_service','none','general').
contract_action_target('c150_2020_norm_0001','perform_contracted_service','red_hat_linux_subscription_and_support').
action_type('perform_contracted_service').
action_label('perform_contracted_service','perform contracted service').
instance_of('c150_2020_lm_0001','duty_to_act').
instance_of('c150_2020_lm_0001','hsp_burden_or_lack').
legal_moment_source('c150_2020_lm_0001','c150_2020_norm_0001').
legal_moment_bearer('c150_2020_lm_0001','c150_2020_provider').
legal_moment_action('c150_2020_lm_0001','perform_contracted_service').
legal_moment_condition('c150_2020_lm_0001','none').
legal_moment_part_of_agreement('c150_2020_lm_0001','contrato_ocs_150_2020').
legal_relation_instance('c150_2020_norm_0001','duty_to_act','c150_2020_provider','perform_contracted_service').
document_unit_parent('c150_2020_norm_0002','c150_2020_main_00128').
contract_provenance('c150_2020_norm_0002','doc_ocs_150_2020',paragraphs([128])).
contract_provenance_page('c150_2020_norm_0002','doc_ocs_150_2020',pages([13])).
contract_clause('contrato_ocs_150_2020','c150_2020_norm_0002','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, Felipe Curty do Rego Pinto, que atualmente exerce a função de Coordenador de Serviços da ATI/DESET/GPRO, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução do serviço, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c150_2020_norm_0002','contrato_ocs_150_2020').
contract_legal_relation('c150_2020_norm_0002','right_to_action','c150_2020_customer','audit_contract_execution','none','general').
contract_action_target('c150_2020_norm_0002','audit_contract_execution','contract_execution').
action_type('audit_contract_execution').
action_label('audit_contract_execution','audit contract execution').
instance_of('c150_2020_lm_0002','right_to_action').
instance_of('c150_2020_lm_0002','sc_entitlement').
legal_moment_source('c150_2020_lm_0002','c150_2020_norm_0002').
legal_moment_bearer('c150_2020_lm_0002','c150_2020_customer').
legal_moment_action('c150_2020_lm_0002','audit_contract_execution').
legal_moment_condition('c150_2020_lm_0002','none').
legal_moment_part_of_agreement('c150_2020_lm_0002','contrato_ocs_150_2020').
legal_relation_instance('c150_2020_norm_0002','right_to_action','c150_2020_customer','audit_contract_execution').
document_unit_parent('c150_2020_norm_0003','c150_2020_main_00125').
contract_provenance('c150_2020_norm_0003','doc_ocs_150_2020',paragraphs([125])).
contract_provenance_page('c150_2020_norm_0003','doc_ocs_150_2020',pages([13])).
contract_clause('contrato_ocs_150_2020','c150_2020_norm_0003','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seus representantes legais, anexo a este Contrato.').
clause_of('c150_2020_norm_0003','contrato_ocs_150_2020').
contract_legal_relation('c150_2020_norm_0003','duty_to_act','c150_2020_provider','comply_with_signed_confidentiality_term','none','general').
contract_action_target('c150_2020_norm_0003','comply_with_signed_confidentiality_term','representative_confidentiality_term').
action_type('comply_with_signed_confidentiality_term').
action_label('comply_with_signed_confidentiality_term','comply with signed confidentiality term').
instance_of('c150_2020_lm_0003','duty_to_act').
instance_of('c150_2020_lm_0003','hsp_burden_or_lack').
legal_moment_source('c150_2020_lm_0003','c150_2020_norm_0003').
legal_moment_bearer('c150_2020_lm_0003','c150_2020_provider').
legal_moment_action('c150_2020_lm_0003','comply_with_signed_confidentiality_term').
legal_moment_condition('c150_2020_lm_0003','none').
legal_moment_part_of_agreement('c150_2020_lm_0003','contrato_ocs_150_2020').
legal_relation_instance('c150_2020_norm_0003','duty_to_act','c150_2020_provider','comply_with_signed_confidentiality_term').
document_unit_parent('c150_2020_norm_0004','c150_2020_main_00100').
contract_provenance('c150_2020_norm_0004','doc_ocs_150_2020',paragraphs([100])).
contract_provenance_page('c150_2020_norm_0004','doc_ocs_150_2020',pages([10])).
contract_clause('contrato_ocs_150_2020','c150_2020_norm_0004','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DA CONTRATADA','XIII. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência do CONTRATO.').
clause_of('c150_2020_norm_0004','contrato_ocs_150_2020').
contract_legal_relation('c150_2020_norm_0004','duty_to_act','c150_2020_provider','return_customer_resources','at_contract_end_if_provided','general').
contract_action_target('c150_2020_norm_0004','return_customer_resources','customer_resources').
action_type('return_customer_resources').
action_label('return_customer_resources','return customer resources').
instance_of('c150_2020_lm_0004','duty_to_act').
instance_of('c150_2020_lm_0004','hsp_burden_or_lack').
legal_moment_source('c150_2020_lm_0004','c150_2020_norm_0004').
legal_moment_bearer('c150_2020_lm_0004','c150_2020_provider').
legal_moment_action('c150_2020_lm_0004','return_customer_resources').
legal_moment_condition('c150_2020_lm_0004','at_contract_end_if_provided').
legal_moment_part_of_agreement('c150_2020_lm_0004','contrato_ocs_150_2020').
document_unit_parent('c150_2020_norm_0005','c150_2020_main_00100').
contract_provenance('c150_2020_norm_0005','doc_ocs_150_2020',paragraphs([100])).
contract_provenance_page('c150_2020_norm_0005','doc_ocs_150_2020',pages([10])).
contract_clause('contrato_ocs_150_2020','c150_2020_norm_0005','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DA CONTRATADA','XIII. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência do CONTRATO.').
clause_of('c150_2020_norm_0005','contrato_ocs_150_2020').
contract_legal_relation('c150_2020_norm_0005','duty_to_act','c150_2020_provider','revoke_professional_access_profiles','at_contract_end_if_existing','general').
contract_action_target('c150_2020_norm_0005','revoke_professional_access_profiles','provider_staff_access_profiles').
action_type('revoke_professional_access_profiles').
action_label('revoke_professional_access_profiles','revoke professional access profiles').
instance_of('c150_2020_lm_0005','duty_to_act').
instance_of('c150_2020_lm_0005','hsp_burden_or_lack').
legal_moment_source('c150_2020_lm_0005','c150_2020_norm_0005').
legal_moment_bearer('c150_2020_lm_0005','c150_2020_provider').
legal_moment_action('c150_2020_lm_0005','revoke_professional_access_profiles').
legal_moment_condition('c150_2020_lm_0005','at_contract_end_if_existing').
legal_moment_part_of_agreement('c150_2020_lm_0005','contrato_ocs_150_2020').
document_unit_parent('c150_2020_norm_0006','c150_2020_main_00100').
contract_provenance('c150_2020_norm_0006','doc_ocs_150_2020',paragraphs([100])).
contract_provenance_page('c150_2020_norm_0006','doc_ocs_150_2020',pages([10])).
contract_clause('contrato_ocs_150_2020','c150_2020_norm_0006','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DA CONTRATADA','XIII. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência do CONTRATO.').
clause_of('c150_2020_norm_0006','contrato_ocs_150_2020').
contract_legal_relation('c150_2020_norm_0006','duty_to_act','c150_2020_provider','delete_professional_mailboxes','at_contract_end_if_existing','general').
contract_action_target('c150_2020_norm_0006','delete_professional_mailboxes','provider_staff_mailboxes').
action_type('delete_professional_mailboxes').
action_label('delete_professional_mailboxes','delete professional mailboxes').
instance_of('c150_2020_lm_0006','duty_to_act').
instance_of('c150_2020_lm_0006','hsp_burden_or_lack').
legal_moment_source('c150_2020_lm_0006','c150_2020_norm_0006').
legal_moment_bearer('c150_2020_lm_0006','c150_2020_provider').
legal_moment_action('c150_2020_lm_0006','delete_professional_mailboxes').
legal_moment_condition('c150_2020_lm_0006','at_contract_end_if_existing').
legal_moment_part_of_agreement('c150_2020_lm_0006','contrato_ocs_150_2020').
document_unit_parent('c150_2020_norm_0007','c150_2020_et_00023').
et_provenance('c150_2020_norm_0007','et_ocs_150_2020',paragraphs([23])).
et_provenance_page('c150_2020_norm_0007','et_ocs_150_2020',pages([21])).
et_clause_scope('c150_2020_norm_0007','general').
contract_clause('contrato_ocs_150_2020','c150_2020_norm_0007','ET 2.2.1','2.2.1 A subscrição de serviços de atualização e suporte do Red Hat Enterprise Linux deve incluir serviço de suporte técnico oficial da Red Hat e o serviço de atualização do sistema operacional, bem como acesso às bases de conhecimento do produto.').
clause_of('c150_2020_norm_0007','contrato_ocs_150_2020').
et_legal_relation('c150_2020_norm_0007','duty_to_act','c150_2020_provider','provide_software_updates_and_support','none','general').
et_action_target('c150_2020_norm_0007','provide_software_updates_and_support','customer_software_platform').
action_type('provide_software_updates_and_support').
action_label('provide_software_updates_and_support','provide software updates and support').
instance_of('c150_2020_lm_0007','duty_to_act').
instance_of('c150_2020_lm_0007','hsp_burden_or_lack').
legal_moment_source('c150_2020_lm_0007','c150_2020_norm_0007').
legal_moment_bearer('c150_2020_lm_0007','c150_2020_provider').
legal_moment_action('c150_2020_lm_0007','provide_software_updates_and_support').
legal_moment_condition('c150_2020_lm_0007','none').
legal_moment_part_of_agreement('c150_2020_lm_0007','contrato_ocs_150_2020').
legal_relation_instance('c150_2020_norm_0007','duty_to_act','c150_2020_provider','provide_software_updates_and_support').
document_unit_parent('c150_2020_norm_0008','c150_2020_et_00026').
et_provenance('c150_2020_norm_0008','et_ocs_150_2020',paragraphs([26])).
et_provenance_page('c150_2020_norm_0008','et_ocs_150_2020',pages([21])).
et_clause_scope('c150_2020_norm_0008','general').
contract_clause('contrato_ocs_150_2020','c150_2020_norm_0008','ET 2.2.4','2.2.4 O serviço de suporte técnico compreende, no mínimo, o suporte técnico do fabricante, prestado de modo remoto por telefone através de um número de tarifação reversa (tipo 0800) disponibilizado pela CONTRATADA e através da Internet para tratar incidentes e investigações de problemas relacionados aos respectivos softwares.').
clause_of('c150_2020_norm_0008','contrato_ocs_150_2020').
et_legal_relation('c150_2020_norm_0008','duty_to_act','c150_2020_provider','provide_technical_support','none','general').
et_action_target('c150_2020_norm_0008','provide_technical_support','customer_systems').
action_type('provide_technical_support').
action_label('provide_technical_support','provide technical support').
instance_of('c150_2020_lm_0008','duty_to_act').
instance_of('c150_2020_lm_0008','hsp_burden_or_lack').
legal_moment_source('c150_2020_lm_0008','c150_2020_norm_0008').
legal_moment_bearer('c150_2020_lm_0008','c150_2020_provider').
legal_moment_action('c150_2020_lm_0008','provide_technical_support').
legal_moment_condition('c150_2020_lm_0008','none').
legal_moment_part_of_agreement('c150_2020_lm_0008','contrato_ocs_150_2020').
legal_relation_instance('c150_2020_norm_0008','duty_to_act','c150_2020_provider','provide_technical_support').
document_unit_parent('c150_2020_norm_0009','c150_2020_et_00030').
et_provenance('c150_2020_norm_0009','et_ocs_150_2020',paragraphs([30])).
et_provenance_page('c150_2020_norm_0009','et_ocs_150_2020',pages([21])).
et_clause_scope('c150_2020_norm_0009','general').
contract_clause('contrato_ocs_150_2020','c150_2020_norm_0009','ET 2.2.5.3','2.2.5.3 Resolução de problemas que limitem ou impeçam o desenvolvimento e/ou execução das aplicações do BNDES que façam uso efetivo das funcionalidades do sistema operacional.').
clause_of('c150_2020_norm_0009','contrato_ocs_150_2020').
et_legal_relation('c150_2020_norm_0009','duty_to_act','c150_2020_provider','resolve_application_execution_issues','none','general').
et_action_target('c150_2020_norm_0009','resolve_application_execution_issues','customer_operating_systems').
action_type('resolve_application_execution_issues').
action_label('resolve_application_execution_issues','resolve application execution issues').
instance_of('c150_2020_lm_0009','duty_to_act').
instance_of('c150_2020_lm_0009','hsp_burden_or_lack').
legal_moment_source('c150_2020_lm_0009','c150_2020_norm_0009').
legal_moment_bearer('c150_2020_lm_0009','c150_2020_provider').
legal_moment_action('c150_2020_lm_0009','resolve_application_execution_issues').
legal_moment_condition('c150_2020_lm_0009','none').
legal_moment_part_of_agreement('c150_2020_lm_0009','contrato_ocs_150_2020').
legal_relation_instance('c150_2020_norm_0009','duty_to_act','c150_2020_provider','resolve_application_execution_issues').
document_unit_parent('c150_2020_norm_0010','c150_2020_et_00035').
et_provenance('c150_2020_norm_0010','et_ocs_150_2020',paragraphs([35])).
et_provenance_page('c150_2020_norm_0010','et_ocs_150_2020',pages([21])).
et_clause_scope('c150_2020_norm_0010','general').
contract_clause('contrato_ocs_150_2020','c150_2020_norm_0010','ET 2.2.7','2.2.7 Não será permitido acesso remoto a partir de redes externas ao BNDES para a execução do serviço de suporte técnico. Entretanto, em situações excepcionais onde haja o interesse e a autorização do BNDES, poderá ser utilizado este recurso, Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3').
clause_of('c150_2020_norm_0010','contrato_ocs_150_2020').
et_legal_relation('c150_2020_norm_0010','duty_to_omit','c150_2020_provider','access_remotely_from_external_networks','unless_exception_authorized_by_bndes','general').
et_action_target('c150_2020_norm_0010','access_remotely_from_external_networks','customer_systems').
action_type('access_remotely_from_external_networks').
action_label('access_remotely_from_external_networks','access remotely from external networks').
instance_of('c150_2020_lm_0010','duty_to_omit').
instance_of('c150_2020_lm_0010','hsp_burden_or_lack').
legal_moment_source('c150_2020_lm_0010','c150_2020_norm_0010').
legal_moment_bearer('c150_2020_lm_0010','c150_2020_provider').
legal_moment_action('c150_2020_lm_0010','access_remotely_from_external_networks').
legal_moment_condition('c150_2020_lm_0010','unless_exception_authorized_by_bndes').
legal_moment_part_of_agreement('c150_2020_lm_0010','contrato_ocs_150_2020').
document_unit_parent('c150_2020_norm_0011','c150_2020_et_00035').
document_unit_parent('c150_2020_norm_0011','c150_2020_et_00037').
et_provenance('c150_2020_norm_0011','et_ocs_150_2020',paragraphs([35,37])).
et_provenance_page('c150_2020_norm_0011','et_ocs_150_2020',pages([21,22])).
et_clause_scope('c150_2020_norm_0011','general').
contract_clause('contrato_ocs_150_2020','c150_2020_norm_0011','ET 2.2.7','2.2.7 Não será permitido acesso remoto a partir de redes externas ao BNDES para a execução do serviço de suporte técnico. Entretanto, em situações excepcionais onde haja o interesse e a autorização do BNDES, poderá ser utilizado este recurso, Márcio Oliveira da Rocha OAB/RJ 139.195 Advogado - AJ1/JULIC/GLIC3 estando este condicionado ao uso de ferramentas homologadas pelo BNDES e de controles por este estabelecidos.').
clause_of('c150_2020_norm_0011','contrato_ocs_150_2020').
et_legal_relation('c150_2020_norm_0011','permission_to_act','c150_2020_provider','access_remotely_from_external_networks','if_exception_authorized_and_homologated_tools_used','general').
et_action_target('c150_2020_norm_0011','access_remotely_from_external_networks','customer_systems').
instance_of('c150_2020_lm_0011','permission_to_act').
instance_of('c150_2020_lm_0011','hsp_entitlement').
legal_moment_source('c150_2020_lm_0011','c150_2020_norm_0011').
legal_moment_bearer('c150_2020_lm_0011','c150_2020_provider').
legal_moment_action('c150_2020_lm_0011','access_remotely_from_external_networks').
legal_moment_condition('c150_2020_lm_0011','if_exception_authorized_and_homologated_tools_used').
legal_moment_part_of_agreement('c150_2020_lm_0011','contrato_ocs_150_2020').
document_unit_parent('c150_2020_norm_0012','c150_2020_et_00039').
et_provenance('c150_2020_norm_0012','et_ocs_150_2020',paragraphs([39])).
et_provenance_page('c150_2020_norm_0012','et_ocs_150_2020',pages([22])).
et_clause_scope('c150_2020_norm_0012','general').
contract_clause('contrato_ocs_150_2020','c150_2020_norm_0012','ET 2.2.9','2.2.9 O serviço de atualização compreende, no mínimo, a disponibilização dos conjuntos de correções de software, aprimoramentos funcionais (patches e fixes), novas versões e releases dos softwares, bem como a respectiva documentação.').
clause_of('c150_2020_norm_0012','contrato_ocs_150_2020').
et_legal_relation('c150_2020_norm_0012','duty_to_act','c150_2020_provider','make_software_patches_and_releases_available','none','general').
et_action_target('c150_2020_norm_0012','make_software_patches_and_releases_available','customer_operating_systems').
action_type('make_software_patches_and_releases_available').
action_label('make_software_patches_and_releases_available','make software patches and releases available').
instance_of('c150_2020_lm_0012','duty_to_act').
instance_of('c150_2020_lm_0012','hsp_burden_or_lack').
legal_moment_source('c150_2020_lm_0012','c150_2020_norm_0012').
legal_moment_bearer('c150_2020_lm_0012','c150_2020_provider').
legal_moment_action('c150_2020_lm_0012','make_software_patches_and_releases_available').
legal_moment_condition('c150_2020_lm_0012','none').
legal_moment_part_of_agreement('c150_2020_lm_0012','contrato_ocs_150_2020').
legal_relation_instance('c150_2020_norm_0012','duty_to_act','c150_2020_provider','make_software_patches_and_releases_available').
contract_risk_allocation('contrato_ocs_150_2020','risk_150_2020_001','Risco Atinente ao Tempo da Execução','Atraso na execução do objeto contratual por culpa do Contratado.','Aumento do custo do produto e/ou do serviço.','Diligência do Contratado na execução contratual.','Contratado').
contract_risk_allocation_source('risk_150_2020_001','doc_ocs_150_2020',33,204).
contract_risk_allocation('contrato_ocs_150_2020','risk_150_2020_002','Risco Atinente ao Tempo da Execução','Fatos retardadores ou impeditivos da execução do Contrato próprios do risco ordinário da atividade empresarial ou da execução.','Aumento do custo do produto e/ou do serviço.','Planejamento empresarial.','Contratado').
contract_risk_allocation_source('risk_150_2020_002','doc_ocs_150_2020',33,208).
contract_risk_allocation('contrato_ocs_150_2020','risk_150_2020_003','Risco Atinente ao Tempo da Execução','Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço do Contratado.','Aumento do custo do produto e/ou do serviço.','Revisão de preço.','BNDES').
contract_risk_allocation_source('risk_150_2020_003','doc_ocs_150_2020',33,215).
contract_risk_allocation('contrato_ocs_150_2020','risk_150_2020_004','Risco da Atividade Empresarial','Alteração de enquadramento tributário, em razão do resultado ou de mudança da atividade empresarial, bem como por erro do Contratado na avaliação da hipótese de incidência tributária.','Aumento ou diminuição do lucro do Contratado.','Planejamento tributário.','Contratado').
contract_risk_allocation_source('risk_150_2020_004','doc_ocs_150_2020',33,229).
contract_risk_allocation('contrato_ocs_150_2020','risk_150_2020_005','Risco da Atividade Empresarial','Variação da taxa de câmbio.','Aumento ou diminuição do custo do produto e/ou do serviço.','Instrumentos financeiros de proteção cambial (hedge).','Contratado').
contract_risk_allocation_source('risk_150_2020_005','doc_ocs_150_2020',33,240).
contract_risk_allocation('contrato_ocs_150_2020','risk_150_2020_006','Risco da Atividade Empresarial','Elevação dos custos operacionais definidos na linha anterior, quando superior ao índice de reajuste previsto na Cláusula de Equilíbrio Econômico-Financeiro do Contrato.','Aumento do custo do produto e/ou do serviço.','Planejamento empresarial.','Contratado').
contract_risk_allocation_source('risk_150_2020_006','doc_ocs_150_2020',34,204).
contract_risk_allocation('contrato_ocs_150_2020','risk_150_2020_007','Riscos Trabalhista e Previdenciário','Responsabilização do BNDES por verbas trabalhistas e previdenciárias dos profissionais do Contratado alocados na execução do objeto contratual.','Geração de custos trabalhistas e/ou previdenciários para o BNDES, além de eventuais honorários advocatícios, multas e verbas sucumbenciais.','Ressarcimento, pelo Contratado, ou retenção de pagamento e compensação com valores a este devidos, da quantia despendida pelo BNDES.','Contratado').
contract_risk_allocation_source('risk_150_2020_007','doc_ocs_150_2020',34,213).
contract_risk_allocation('contrato_ocs_150_2020','risk_150_2020_008','Risco Tributário e Fiscal (não tributário)','Responsabilização do BNDES por recolhimento indevido em valor menor ou maior que o necessário, ou ainda de ausência de recolhimento, quando devido, sem que haja culpa do BNDES.','Débito ou crédito tributário ou fiscal (não tributário).','Ressarcimento, pelo Contratado, ou retenção de pagamento e compensação com valores a este devidos, da quantia despendida pelo BNDES.','Contratado').
contract_risk_allocation_source('risk_150_2020_008','doc_ocs_150_2020',34,224).
