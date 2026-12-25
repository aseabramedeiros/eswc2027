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

% === ABox: OCS 042/2025 ===
% Fonte exclusiva: documento contratual e seus anexos; TBox congelada.
% Transcrição normalizada; OCR identificado por página. Posições reificadas selecionadas, não exaustivas.
onboarding_ontology('KOA_Service_Contract_TBox.pl','e2db51bbfa979f503f3566069a1d5c7614b84c4bb88cb116a30b46b8550f9e21').
onboarding_source('doc_ocs_042_2025','Contrato_OCS_042_2025.pdf','96dae35ed9d5c07dec21fcfa5008a76cea5a2025679a9ab1c579e5244e37a998',59).
fkm_document_for_contract('doc_ocs_042_2025','contrato_ocs_042_2025').
source_page('doc_ocs_042_2025',1,'Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3 CONTRATO OCS N? 042/2025 CONTRATO SAP N? 4400006288 CONTRATO DE PRESTACAO DE SERVIGOS QUE ENTRE SI CELEBRAM fe) BANCO NACIONAL DE DESENVOLVIMENTO ECONOMICO E SOCIAL — BNDES E RTM - REDE DE TELECOMUNICAGOES PARA fe) MERCADO LTDA, NA FORMA ABAIXO: © BANCO NACIONAL DE DESENVOLVIMENTO ECONOMICO E SOCIAL - BNDES, empresa publica federal, com sede em Brasilia - DF e servigos no Rio de Janeiro — RJ, na Av. Republica do Chile, n° 100, CEP n° 20.031-917, inscrito no Cadastro Nacional de Pessoas Juridicas sob 0 n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e RTM — REDE DE TELECOMUNICAGOES PARA O MERCADO LTDA., com sede na Rua Libero Badaré, n° 377, 112 e 22° andares, Centro, Sao Paulo - SP, CEP n° 01009-000, inscrito no Cadastro nacional de Pessoas Juridicas sob o n° 03.341541/0001-71 e filial na Avenida Republica do Chile 230, 12° andar, Centro - RJ, CEP n° 20031-170, inscrito no Cadastro nacional de Pessoas Juridicas sob o n® 03.341.541/0002-52, doravante denominado simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento de Inexigibilidade de Licitagao n° 007/2025, com fundamento no artigo 30, da Lei n° 13.303/2016, autorizado em 20/12/2024, por intermédio da IP ATI/DESET n° 020/2024, de 03/12/2024, conforme previsao orgamentaria sob rubrica n° 3102200020, centro de custo n* BN30005000 ATI/DESET, observado o disposto na Lei n° 13.303/2016 e no Regulamento Licitag6es e Contratos do Sistema BNDES, tém, entre si, justo e contratado o que se contém nas Clausulas seguintes: CLAUSULA PRIMEIRA - OBJETO O presente Contrato tem por objeto a prestagao de servico de acesso a Rede Financeira RTM (FinancialNet) por meio de 2 (dois) enlaces, sendo um enlace primario e outro de contingéncia, para acesso aos provedores ANBIMA, B3, CETIP e SELIC, além do servigo de remanejamento e suporte e gerenciamento para os citados links, conforme especificagdes constantes do Projeto Basico e da Proposta apresentada pela CONTRATADA, respectivamente, Anexos I e Il deste Contrato.').
source_page('doc_ocs_042_2025',2,'Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3 CLAUSULA SEGUNDA - VIGENCIA O presente Contrato tera duragdo de 5 (cinco) anos, a partir de 27/02/2025. CLAUSULA TERCEIRA — LOCAL, PRAZO E CONDIGOES DE EXECUGAO DO OBJETO A execugao do objeto contratado respeitara as especificagdes constantes do Projeto Basico (Anexo | deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos | e Il deste Contrato. CLAUSULA QUARTA - NiVEIS DE SERVICO Os servigos contratados deverao ser executados de acordo com os padrées de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os niveis de servigo descritos no Anexo | (Projeto Basico) deste Contrato. Paragrafo Unico O descumprimento dos niveis de servico acarretara a aplicagao dos indices de redugdo do prego previstos no Anexo | (Projeto Basico) deste Contrato, sem prejuizo da aplicagao das penalidades previstas neste Contrato, quando cabiveis. CLAUSULA QUINTA — RECEBIMENTO DO OBJETO O BNDES efetuara 0 recebimento do objeto, através do Gestor do Contrato, com o apoio do Fiscal do Contrato, mencionado na Clausula de Obrigagdes do BNDES deste Contrato, observado o disposto no Projeto Basico (Anexo | deste Contrato). CLAUSULA SEXTA - PREGO O BNDES pagara ao CONTRATADO, pela execugao do objeto contratado, o valor de até R$ 664.705,60 (seiscentos e sessenta e quatro mil, setecentos e cinco reais e sessenta centavos), conforme proposta apresentada (Anexo II deste Contrato), observado 0 disposto na Clausula de Pagamento deste Instrumento. Paragrafo Primeiro No valor ajustado no caput desta Clausula estao incluidos todos os insumos, encargos trabalhistas e tributos, inclusive contribuig6es fiscais e parafiscais, bem como quaisquer outras despesas necessarias a execugao deste Contrato. Paragrafo Segundo Caso o BNDES nao demande o total do objeto previsto neste Contrato, nao sera devida indenizagao ao CONTRATADO.').
source_page('doc_ocs_042_2025',3,'Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3 CLAUSULA SETIMA - PAGAMENTO O BNDES efetuara o pagamento referente ao objeto deste Contrato, mensalmente, por meio de boleto bancario, em até 10 (dez) dias Uteis a contar da data de apresentagao do documento fiscal ou equivalente legal (como nota fiscal, fatura, recibo de pagamento a aut6énomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigagdes contratuais assumidas pela CONTRATADA, observado o disposto no Projeto Basico (Anexo | deste Contrato) e na Proposta Comercial da Contratada (Anexo II deste Contrato). Paragrafo Primeiro O documento fiscal ou equivalente legal devera ser apresentado ao BNDES no més de sua emissao e até o dia 25 (vinte e cinco) do mesmo — ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislagao tributaria municipal incidente assim exigir — possibilitando o cumprimento, pelo BNDES, das obrigagées fiscais principais e acessdrias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal devera ser apresentado até o primeiro dia Util do més seguinte da prestagao do servigo/fornecimento do bem. Paragrafo Segundo A apresentagao do documento de cobranga fora do prazo previsto nesta clausula podera implicar em sua rejeigaéo e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributaria incidente pelo atraso. Paragrafo Terceiro O primeiro documento fiscal ou equivalente legal tera como objeto de cobranga o periodo compreendido entre o dia de inicio da prestagao dos servicos e o ultimo dia desse més, e os documentos fiscais ou equivalentes legais subsequentes terao como referéncia o periodo compreendido entre o primeiro e o ultimo dia de cada més. O ultimo documento fiscal ou equivalente legal, por seu turno, referir-se-a ao periodo compreendido entre o primeiro dia do Ultimo més da prestagao dos servicos e o Ultimo dia de servico prestado. Em todos os casos, o documento fiscal ou equivalente legal so podera ser emitido e apresentado ao BNDES apés a efetiva prestagao do servigo, respeitado o disposto no Paragrafo anterior. Paragrafo Quarto Para toda efetivagao de pagamento, o Contratado devera encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrénica ou protocolar em sistema eletrénico proprio do BNDES, considerando as orientagdes do Contratante vigentes na ocasiao do pagamento. No caso de emissao de documento fiscal exclusivamente em meio fisico o mesmo devera ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
source_page('doc_ocs_042_2025',4,'Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3 Paragrafo Quinto O documento fiscal ou equivalente legal devera respeitar a legislagao tributaria e conter, minimamente, as seguintes informagées: I. numero da Ordem de Compra/Servico — OCS; Il numero SAP do Contrato; Ill. nUmero do pedido SAP, a ser informado pelo Gestor do Contrato; IV. numero da Folha de Registro de Servigos (FRS), a ser informado pelo Gestor do Contrato; V. descrigao detalhada do objeto executado e dos respectivos valores; VI. periodo de referéncia da execugao do objeto; VII. nome e numero do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitagao, bem como o numero de inscrigao na Fazenda Municipal e/ou Estadual, conforme o caso; Vill.nome, telefone e e-mail do responsavel pelo documento fiscal ou equivalente legal; IX. nome e numero do banco e da agéncia, bem como o numero da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos digitos verificadores; X. tomador do servigo: Banco Nacional de Desenvolvimento Econdémico e Social — BNDES; XI. CNPJ do tomador do servigo: 33.657.248/0001-89; XII. local de execugao do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Municipio em que o servigo seja prestado, se for 0 caso; XIll.cédigo do servigo, nos termos da lista anexa a Lei Complementar n° 116/2003, em concordancia com as informagées inseridas na Declaragao de Informagées para Fornecimento - DIF; XIV. numero de inscrigao do contribuinte individual valido junto ao INSS (NIT ou PIS/PASEP); e XV. destaque das reteng6es tributarias aplicaveis, conforme estabelecido na DIF. Paragrafo Quinto Os pagamentos a serem efetuados em favor do CONTRATADO estarao sujeitos, no que couber, as retengdes de tributos, nos termos da legislagao tributaria e com base nas informagées prestadas pelo CONTRATADO. Em casos de dispensa ou beneficio fiscal que implique em redugao ou eliminagao da retengao de tributos, 0 CONTRATADO fornecera todos os documentos comprobatorios. Paragrafo Sexto Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Municipio diferente daquele onde se localiza o estabelecimento do BNDES tomador do servigo e destinatario da cobranga, devera providenciar o cadastro junto a Secretaria Municipal de Fazenda ou 6rgao equivalente do Municipio do estabelecimento tomador, salvo quando se aplicar uma das excegdes constantes dos incisos do artigo 3° da Lei Complementar Federal n° 116/03. A inexisténcia desse cadastro ou 0 cadastro em item diverso do faturado nao constitui impeditivo ao processo de pagamento, mas um 6nus a ser suportado pelo CONTRATADO, 4').
source_page('doc_ocs_042_2025',5,'Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3 uma vez que o BNDES esta obrigado a reter na fonte a quantia equivalente ao ISS dos servicos faturados, conforme legislagao aplicavel. Paragrafo Sétimo O documento fiscal ou equivalente legal emitido pelo CONTRATADO devera estar em conformidade com a legislagao do Municipio onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na etapa de habilitagao, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange a retengao de tributos, sob pena de devolugao do documento e interrupg¢ao do prazo para pagamento. Paragrafo Oitavo Ao documento fiscal ou equivalente legal deverao ser anexados: I. certid6es de regularidade fiscal exigidas na fase de habilitagao; Il. comprovante de que o CONTRATADO 6 optante do Simples Nacional, se for o caso; Ill. em caso de isengao/imunidade tributaria, documentos comprobatérios com a indicagao do dispositivo legal que ampara a isengao/imunidade; e IV. demais documentos solicitados pelo Gestor do Contrato, necessarios ao pagamento do objeto contratado; Paragrafo Nono Caso sejam verificadas divergéncias, o BNDES devolvera 0 documento fiscal ou equivalente legal ao CONTRATADO ou solicitara a emissao de carta de corregao, quando cabivel, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a corregao dos dados contestados pelo BNDES. Paragrafo Décimo Além de outras hipdédteses previstas em lei ou no Contrato, o BNDES podera descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizag6es apuradas em processo administrativo, bem como qualquer obrigagao que decorra do descumprimento da legislagao pelo CONTRATADO. Paragrafo Décimo Primeiro Caso o BNDES nao efetue 0 pagamento na forma prevista nesta Clausula, em decorréncia de fato nao atribuivel aa CONTRATADO, aos valores devidos serao acrescidos juros de mora de 0,5% (meio por cento) ao més, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidagao. Paragrafo Décimo Segundo Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por forga deste Contrato ou de outro contrato mantido com o').
source_page('doc_ocs_042_2025',6,'Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3 BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade. CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO O BNDES e o CONTRATADO tém direito ao equilibrio econémico-financeiro do Contrato, em consonancia com o inciso XXI, do artigo 37, da Constituigao Federal, a ser realizado mediante reajuste ou revisao de precos. Paragrafo Primeiro O reajuste de precos, na forma prevista na legislagao, podera ser requerido pelo CONTRATADO a cada periodo de 12 (doze) meses, sendo o primeiro contado do dia 27/02/2025, data do inicio da prestagao dos servicos, conforme solicitado pela Contratada, e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicagdo do indice Nacional de Pregos ao Consumidor Amplo (IPCA), ou outro indice que vier a substitui-lo, acumulado no respectivo periodo, sobre o prego referido na Clausula de Prego deste Instrumento. Paragrafo Segundo A revisao de pregos podera ser realizada por iniciativa do BNDES ou mediante solicitagado do CONTRATADO, quando ocorrer fato imprevisivel ou previsivel, porém, de consequéncias incalculaveis, retardador ou impeditivo da execugao do Contrato, ou ainda em caso de forga maior, caso fortuito ou fato do principe, configurando alea econémica extraordinaria e extracontratual, que onere ou desonere as obrigagdes pactuadas no presente Instrumento, sendo, porém, vedada nas hipédteses em que o risco seja alocado ao CONTRATADO nos termos da Clausula de Matriz de Riscos, respeitando-se 0 seguinte: I. o CONTRATADO devera formular ao BNDES requerimento para a revisao do Contrato, comprovando a ocorréncia do fato gerador; Il. a comprovagao sera realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de prego de fabricantes, notas fiscais de aquisigao de matérias-primas, de transporte de mercadorias, alusivas a época da elaboragao da proposta ou do ultimo reajuste e do momento do pedido de revisao; e II. com o requerimento, o CONTRATADO devera apresentar planilhas de custos unitarios, comparativas entre a data da formulagao da proposta ou do ultimo reajuste e o momento do pedido de revisao, contemplando os custos unitarios envolvidos e evidenciando o quanto o aumento de precos ocorrido repercute no valor pactuado. Paragrafo Terceiro Independentemente de solicitagéo, o BNDES podera convocar o CONTRATADO para negociar a reducao dos precos, mantendo o mesmo objeto contratado, na quantidade e nas especificag6es indicadas na proposta, em virtude da redugao dos').
source_page('doc_ocs_042_2025',7,'Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3 precgos de mercado, ou de itens que compdem o custo, cabendo ao CONTRATADO apresentar as informag6es solicitadas pelo BNDES. Paragrafo Quarto O CONTRATADO devera solicitar o reajuste e/ou a revisdo de precos até o encerramento do Contrato, hipdtese em que os efeitos financeiros serao concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que: I. caso o fato gerador do reajuste e/ou da revisao de pregos ou a divulgagao do indice de reajuste ocorra com antecedéncia inferior a 60 (sessenta) dias do encerramento do Contrato, o CONTRATADO tera 0 prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulga¢ao do indice, para solicitar o reajuste e/ou a revisao de precos; Il. caso a divulgagao do indice de reajuste ocorra apds o encerramento do Contrato, o CONTRATADO tera 0 prazo de 60 (sessenta) dias, a contar da data de divulgagao do indice, para solicitar 0 reajuste de precos; Ill. o BNDES devera analisar 0 pedido de reajuste e/ou revisao de precos em até 60 (sessenta) dias, contados da solicitagao e da entrega pelo CONTRATADO dos comprovantes de variagdo dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO nado apresentar a documentaga@o solicitada para a comprovagao da variagao de custos; e IV. caso o CONTRATADO nado solicite 0 reajuste e/ou revisao de precos nos prazos fixados acima, operar-se-a a renuncia a eventual direito ao reajuste e/ou a revisao. CLAUSULA NONA - MATRIZ DE RISCOS O BNDES e 0 CONTRATADO, tendo como premissa a obtengao do melhor custo contratual mediante a alocagao do risco a parte com maior capacidade para geri-lo e absorvé-lo, identificam os riscos decorrentes da relacao contratual e, sem prejuizo de outras previs6es contratuais, estabelecem os respectivos responsaveis na Matriz de Riscos constante do Anexo III deste Contrato. Paragrafo Primeiro O reajuste de prego aludido na Matriz de Riscos deve respeitar o disposto na Clausula de Equilibrio Econémico-Financeiro deste Contrato. Paragrafo Segundo E vedada a celebracdo de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO. CLAUSULA DECIMA — GARANTIA CONTRATUAL O CONTRATADO prestara, no prazo de até 10 (dez) dias Uteis, contados da convocagao, garantia contratual, sob pena de aplicagao de penalidade nos termos deste Contrato, observadas as condigdes para sua aceitagdo estipuladas nos incisos abaixo, no valor de R$ 33.235,28 (trinta e trés mil, duzentos e trinta e cinco 7').
source_page('doc_ocs_042_2025',8,'Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3 reais e vinte e oito centavos), que lhe sera devolvida apds a verificagao do cumprimento fiel, correto e integral dos termos contratuais. I. Caugao em dinheiro: devera ser depositada em favor do BNDES, de acordo com as orientagdes que serao fornecidas quando da referida convocagao; Il. Seguro Garantia: a Apdlice de Seguro devera ser emitida por Instituigado autorizada pela SUSEP a operar no mercado securitario, que nao se encontre sob regime de Diregao Fiscal, Intervengao, Liquidagao Extrajudicial ou Fiscalizagao Especial, e que nao esteja cumprindo penalidade de suspensao imposta pela SUSEP; a) O Instrumento de Apdlice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de carater sancionatdrio aplicadas ao CONTRATADO; a.2) vigéncia pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigéncia contratual, para apuragado de _ eventual inadimplemento do CONTRATADO - ocorrido durante a vigéncia contratual -, e para a comunicagao da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes. lll. Fianga Bancaria: a Carta de Fianga devera ser emitida por Instituigao Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que nao se encontre em processo de liquidagao extrajudicial ou de intervengao do BACEN. a) O Instrumento de Fianga deve prever expressamente: a.1) renuncia expressa, pelo fiador, ao beneficio de ordem disposto no artigo 827 do Cédigo Civil; a.2) vigéncia pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigéncia contratual, para apuragao de_ eventual inadimplemento do CONTRATADO - ocorrido durante a vigéncia contratual -, e para a comunicagao do inadimplemento a Instituigao Financeira, observados os prazos prescricionais pertinentes. Paragrafo Primeiro O prazo previsto para a apresentagdo da garantia podera ser prorrogado, por igual periodo, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES. Paragrafo Segundo Havendo majoracgao do prego contratado, decorrente de reajuste, repactuagao ou revisdo de pregos causada por alteragdes na legislagao tributaria, fica dispensada a atualizagao da garantia, salvo se o valor da atualizagao for igual ou superior ao').
source_page('doc_ocs_042_2025',9,'Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3 patamar referenciado no inciso II do artigo 91 do Regulamento de Licitagées e Contratos do SISTEMA BNDES. Paragrafo Terceiro Nos demais casos que demandem a complementacgao ou renovacao da garantia, tais como alteragao do objeto (aditivo quantitativo ou qualitativo), prorrogagao contratual, dentre outros, o CONTRATADO devera providencia-la no prazo estipulado pelo BNDES. Paragrafo Quarto Sempre que o contrato for garantido por fianga bancaria ou seguro garantia, o CONTRATADO deve obter do garantidor anuéncia em relagao a manutengao da garantia, no prazo de 10 (dez) dias uteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogavel por igual periodo a critério do BNDES. Paragrafo Quinto A garantia contratual devera cobrir: I. todas as obrigagdes decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento; Il. todas as obrigagdes relacionadas ao objeto principal, ainda que decorrentes de sua manutengado e/ou refazimento, bem como das medidas necessdrias a prevengao ordinaria de sinistros, prejuizos e danos em geral; Ill. prejuizos decorrentes de atos de corrupg¢ao praticados sem participagao dolosa do BNDES ou de seus representantes; IV. prejuizos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execugao do Contrato; V. multas moratdrias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO; VI. obrigagées trabalhistas e previdenciarias de qualquer natureza, nao adimplidas pelo CONTRATADO, quando 0 objeto contratual demandar cessao de mao de obra com dedicag¢ao exclusiva. Paragrafo Sexto Em caso de prorrogagao da vigéncia ou alteragao do objeto contratual, o CONTRATADO devera notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias Uteis, contados da formalizagao do respectivo Instrumento Contratual. Paragrafo Sétimo Por se tratar de garantia contratual prestada em beneficio de uma Estatal, caso os documentos de caugao, fianga ou seguro fagam referéncia a Lei n° 8.666/1993 e/ou a Lei n° 14.133/2021, aplicam-se as disposigdes respectivas da Lei n° 13.303/2016, no que couber.').
source_page('doc_ocs_042_2025',10,'Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3 CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO Além de outras obrigagdes estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei n° 13.303/2016, ou que entrarem em vigor, constituem obrigag6es do CONTRATADO: I. manter durante a vigéncia deste Contrato todas as condigées de habilitagao e a auséncia de impedimentos exigidas quando da contratagao, comprovando-as sempre que solicitado pelo BNDES; Il. comunicar a imposigao de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitagao; Ill. reparar, corrigir, remover, reconstruir ou substituir, As suas expensas, no total ou em parte, 0 objeto do Contrato em que se verificarem vicios, defeitos ou incorregées decorrentes da execugao; IV. reparar todos os danos e prejuizos causados ao BNDES ou a terceiros, nao restando excluida ou reduzida esta responsabilidade pela presenga de fiscalizagao ou pelo acompanhamento da execugao por parte do Gestor do Contrato; V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovagao de sua regularidade; VI. assumir a responsabilidade integral por quaisquer 6nus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislagao aplicavel; VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusdo obrigatéria do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar n° 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3° da Lei Complementar n° 123/2006, ao longo da vigéncia deste Contrato; ou b) enquadrar-se em alguma das situagdes previstas no artigo 17 da Lei Complementar n° 123/2006; VIll. permitir vistorias e acompanhamento da execugao do objeto pelo Gestor do Contrato; IX. obedecer as instrugdes e aos procedimentos, estabelecidos pelo BNDES, para a adequada execug¢ao do Contrato; X. designar 01 (um) preposto como responsavel pelo Contrato firmado com o BNDES, para participar de eventuais reunides e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigagées previstas neste Instrumento; XI. fornecer informagées para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climatico, relacionados ao objeto do contrato. XII. apresentar, em até 10 (dez) dias Uteis apds a convocagao, a Declaragao de Informagdes para Fornecimento - DIF, adequadamente preenchida, sob pena de 10').
source_page('doc_ocs_042_2025',11,'Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3 instauragao de procedimento punitivo para aplicagao de penalidade, e de retencao tributaria, pelo BNDES, nos casos previstos em lei, da aliquota que entender adequada; a) as informacées inseridas na Declaragao de Informagées para Fornecimento — DIF nao deverao divergir das constantes do documento fiscal ou equivalente legal; XIll. garantir que o objeto do Contrato nao infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsavel pelos prejuizos, inclusive honorarios de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusagao da espécie, podendo o CONTRATADO ser instado a intervir no processo; XIV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providéncias aplicaveis ao término da vigéncia deste Contrato; XV. Além das obrigagd6es usualmente aplicadas a CONTRATADA, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informagées atinentes aos servicos prestados, bem como as suas dependéncias, nos termos do § 1° do artigo 33 da Resolugao CMN n° 4.557/2017. XVI. Nao efetuar a compilagao reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por forga do servico; XVII. Nao usar, copiar, duplicar ou de alguma outra forma reproduzir ou reter todas ou quaisquer informagdes do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES; XVIII. Notificar prontamente ao BNDES qualquer divulgagao ou uso nao autorizado de informagées que porventura tomar conhecimento, adotando todas as medidas recomendadas pelo BNDES para remediar qualquer divulgagao ou uso; XIX. Garantir que as pessoas com acesso a qualquer parte das informagdes do BNDES estejam avisadas de sua natureza confidencial e das obrigagées relacionadas a este fato; XX. Cumprir e obedecer a Politica Corporativa de Seguranga da Informagao do BNDES, cuja copia sera disponibilizada para a CONTRATADA apos a assinatura do CONTRATO e dos devidos Termos de Confidencialidade; XXI. Indicar seus dados de enderego, telefone, fax e e-mail, mantendo-os atualizados perante o BNDES durante toda a vigéncia do CONTRATO; XXII. Notificar ao BNDES, por escrito, quaisquer fatos que possam pdr em risco a execucao do presente objeto; XXIII. Observar, durante a execugao dos servigos contratados, o fiel cumprimento das leis federais, estaduais e municipais vigentes ou que venham a viger, sendo a Unica responsavel pelas infrag6es que venham a ser cometidas; 11').
source_page('doc_ocs_042_2025',12,'Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3 XXIV. Limitar o acesso as informagdes aos seus gerentes, diretores, empregados e outros profissionais que estejam desempenhando ou supervisionando os trabalhos decorrentes do CONTRATO; XXV. Adotar medidas de seguranga adequadas, no ambito das atividades sob seu controle, para a manutengao do sigilo referido no subitem anterior desta Clausula; XXVI. Apresentar, antes do inicio da prestagao dos servigos, Termo de Confidencialidade - Representante, cuja minuta é apresentada no TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL, assinado por seus representantes legais; CLAUSULA DECIMA SEGUNDA - CONDUTA ETICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relagdes publico-privadas, agindo de boa-fé e de acordo com os principios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental. Paragrafo Primeiro Em atendimento ao disposto no caput desta Clausula, o CONTRATADO obriga-se, inclusive, a: I. nao oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniaria ou de outra natureza, consistente em fraude, ato de corrupgao ou qualquer outra violagao de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazé-lo; IL. impedir o favorecimento ou a participagao de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiarias) na execugao do objeto do presente Contrato; Ill. providenciar para que nao sejam alocados, na execug¢ao dos servicos, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar 0 c6njuge, © companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau; IV. observar a Politica para Transagdes com Partes Relacionadas e o Cddigo de Etica do Sistema BNDES vigentes ao tempo da contratagdo, bem como a Politica Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execugao do objeto e eventuais subcontratados pautem seu comportamento e sua atuagao pelos principios neles constantes; V. adotar, na execugao dos servigos, boas praticas de sustentabilidade ambiental, de otimizagao de recursos, de redugao de desperdicios e de redugao da poluigao; 12').
source_page('doc_ocs_042_2025',13,'Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3 VI. informar imediatamente ao BNDES a ocorréncia de potencial situagao de conflito de interesses, comunicando na mesma oportunidade as medidas que serao adotadas para o tratamento da questao; e VII. notificar imediatamente o BNDES sobre qualquer investigagao ou procedimento iniciado por autoridade governamental relacionado a violagao de Leis Anticorrupgao (nacional ou estrangeira) e/ou de obrigagdes da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu servico, incluindo subcontratados, referentes a este Contrato. Paragrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas praticas de gestao a implantagao de programa de integridade estruturado, voltado a prevengao, deteccgao e remediagao da ocorréncia de fraudes e atos de corrupgao. Paragrafo Terceiro Verificada uma das situagdes mencionadas nos incisos Il e Ill do Paragrafo Primeiro desta Clausula, compete ao CONTRATADO afastar imediatamente da execugao do Contrato os agentes que impliquem a ocorréncia dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuizo de apuragao de sua responsabilidade, caso tenha agido de ma-fé. Paragrafo Quarto O CONTRATADO deciara ter conhecimento do Codigo de Etica do Sistema BNDES, bem como da Politica Corporativa de Integridade do Sistema BNDES, que poderao ser consultados por intermédio do sitio eletr6nico www.bndes.gov.br ou requisitados ao Gestor do Contrato. Paragrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislagao vigente podem ser denunciados a Ouvidoria por qualquer cidadao através dos seguintes canais: pagina na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro — Ru); e telefone (0800 702 6307). CLAUSULA DECIMA TERCEIRA — SIGILO DAS INFORMAGOES Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitagao e adesao as mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestagao do objeto deste Contrato, as quais perdurarao, inclusive, apdés a cessagao do vinculo contratual e da prestagao dos servicos: Il. cumprir as diretrizes e normas da Politica Corporativa de Seguranga da Informagao do BNDES, necessarias para assegurar a integridade e o sigilo das informagées; 13').
source_page('doc_ocs_042_2025',14,'Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3 Il n&o acessar informagées sigilosas do BNDES, salvo quando previamente autorizado por escrito; Ill. sempre que tiver acesso as informagdes mencionadas no inciso anterior: a) manter sigilo dessas informagdes, nado podendo copia-las, reproduzi-las, reté-las ou praticar qualquer outra forma de uso que nao seja imprescindivel para a adequada presta¢ao do objeto deste Contrato; b) limitar 0 acesso as informagées aos profissionais envolvidos na prestagao dos servigos objeto deste Contrato, os quais deverao estar cientes da natureza sigilosa das informagées e das obrigagées e responsabilidades decorrentes do uso dessas informagées; e c) informar imediatamente ao BNDES qualquer violagao das regras de sigilo ora estabelecidas que tenha ocorrido por sua agao ou omissao, independentemente da existéncia de dolo, bem como dos profissionais envolvidos, adotando todas as orientagdes do BNDES para remediar a violagao; IV. entregar ao BNDES, ao término da vigéncia deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de nao utilizar qualquer informagao sigilosa a que teve acesso no ambito deste Contrato; V. apresentar, antes do inicio da prestagdo dos servigos, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarao informagées sigilosas, devendo referida obrigagado ser também cumprida por ocasiao de substituicao desses profissionais; e VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato. CLAUSULA DECIMA QUARTA — ACESSO E PROTEGAO DE DADOS PESSOAIS As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios fisicos e digitais, devendo, para tanto, adotar medidas de boa governanga sob o aspecto técnico, juridico e administrativo, inclusive de seguranga, e observar que: |.Eventual tratamento de dados pessoais em razao do presente Contrato devera ser realizado conforme os parametros previstos na legislagdo, especialmente na Lei n° 13.709/2018 — Lei Geral de Protegao de Dados Pessoais - LGPD, dentro de propésitos legitimos, especificos, explicitos e informados ao titular; ILO tratamento sera limitado as atividades necessarias ao atingimento das finalidades contratuais e, caso seja necessario, ao cumprimento de suas 14').
source_page('doc_ocs_042_2025',15,'Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3 obrigagdes legais ou regulatorias, sejam de ordem principal ou acesséria, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta sera realizada mediante prévia aprovagao do BNDES, responsabilizando-se o CONTRATADO por obter 0 consentimento dos titulares, salvo nos casos em que a legislagao dispense tal medida; ILO CONTRATADO devera seguir as instrugées recebidas do BNDES em relagao ao tratamento de dados pessoais; IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigagdes legais ou para atendimento de suas prdprias finalidades, o BNDES nd@o sera considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO; V.Os dados coletados somente poderao ser utilizados pelas partes, seus representantes, empregados e prestadores de servicos diretamente alocados na execu¢ao contratual, sendo que, em hipdtese alguma, poderao ser compartilhados ou utilizados para outros fins, sem a prévia autorizagao do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razao do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessarias, visando assegurar a protegao dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nivel apropriado de seguranga e a prevengao e mitigagao de eventuais riscos; VIl.Os dados deverao ser armazenados de maneira segura pelo CONTRATADO, que utilizara recursos de seguranga da informagao e tecnologia adequados, inclusive quanto a mecanismos de detecgao e prevengao de ataques cibernéticos e incidentes de seguranga da informagao. VIILO CONTRATADO dara conhecimento formal para seus empregados e/ou prestadores de servigo acerca das disposigées previstas nesta Clausula e na Clausula de Sigilo das Informagées, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados. IX.O0 BNDES possui direito de regresso em face do CONTRATADO em razao de eventuais danos causados por este em decorréncia do descumprimento das responsabilidades e obrigagées previstas no ambito deste contrato e da Lei Geral de Protegao de Dados Pessoais; X.0 CONTRATADO devera disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duragao do tratamento e a integralidade de seus dados pessoais. 15').
source_page('doc_ocs_042_2025',16,'Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3 XI.0 CONTRATADO cevera informar imediatamente ao BNDES todas as solicitagées recebidas em razao do exercicio dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientagées fixadas pelo BNDES e pela legislagao em vigor para o adequado enderegamento das demandas. XIIl.0 CONTRATADO devera manter registro de todas as operagées de tratamento de dados pessoais que realizar no Ambito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informagdes necessarias a produgao do Relatério de Impacto de Dados Pessoais, disposto no artigo 5°, XVII, da Lei Geral de Protegao de Dados Pessoais. XIII_Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violagao ou risco de violagao ou vazamento de dados pessoais devera ser prontamente comunicado ao BNDES, informando-se também todas as providéncias adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informagées e documentos solicitados e colaborar com qualquer investigagao ou auditoria que venha a ser realizada. XIV.Ao final da vigéncia do Contrato, o CONTRATADO devera eliminar de sua base de informagées todo e qualquer dado pessoal que tenha tido acesso em razao da execuc¢ao do objeto contratado, salvo quando tenha que manter a informagao para o cumprimento de obrigagao legal. Paragrafo Primeiro As Partes reconhecem que, se durante a execucao do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislagao vigente aplicavel, o BNDES sera considerado “Controlador de Dados”, e 0 CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situagdes expressas em contrario nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigagées prevista na legislagao de protegao de dados ou as instrugdes do BNDES, sera equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilizagao por eventuais danos causados. Paragrafo Segundo Cada uma das Partes sera controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operagdes de tratamento, em relagao aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operacgao de tratamento se dé com base em suas prdéprias decisdes; (ii) oriundos de suas prdéprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionarios e/ou prepostos envolvidos para a regular execugao deste Contrato. Paragrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigagdes no caput desta Clausula, deve se responsabilizar por eventuais danos que o BNDES 16').
source_page('doc_ocs_042_2025',17,'Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3 venha a sofrer em decorréncia de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de seguranga técnica e administrativa, descumprimento de regras previstas na legislagao de protecao a privacidade e dados pessoais, e das orientagdes do BNDES, sem prejuizo das penalidades deste Contrato. Paragrafo Quarto A assinatura deste Contrato importa na manifestagao de inequivoco consentimento do titular, seja ele pessoa fisica direta ou indiretamente relacionada ao CONTRATADO, inclusive sécios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados publicos como condigao para participagao na licitagao e para contratagao, para tratamento pelo BNDES, na forma da Lei n° 13.709/2018. Poderao ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar 0 cumprimento de obrigag¢ao legal. Paragrafo Quinto Os representantes legais signatarios do presente autorizam a divulgagao dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitagao, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratagdes administrativas no site institucional do BNDES e em cumprimento a Lei n° 12.527/ 2011 (Lei de Acesso a Informagao). Paragrafo Sexto As partes comprometem-se a coletar 0 consentimento, quando necessario, conforme previsto na Lei n° 13.709/2018 (Lei Geral de Protegao de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no paragrafo acima. CLAUSULA DECIMA QUINTA - OBRIGAGOES DO BNDES Além de outras obrigagées estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei n° 13.303/2016, ou que entrarem em vigor, constituem obrigagdes do BNDES: I. realizar os pagamentos devidos ao CONTRATADO, nas condigées estabelecidas neste Contrato; Il. designar, como Gestor do Contrato, David Silva Boeacht, a quem cabera o acompanhamento, a fiscalizagao e a avaliagdo da execugao dos servicos, bem como a liquidagao da despesa e o atestado de cumprimento das obrigagées assumidas; Ill. designar, como substituto do Gestor do Contrato, José Maciel Franco Junior para atuar em sua eventual auséncia; IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicacao escrita ao CONTRATADO; 17').
source_page('doc_ocs_042_2025',18,'Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3 V. designar o Fiscal do Contrato que auxiliara o Gestor do Contrato no acompanhamento, na fiscalizagao e na avaliagao da execuc¢ao do objeto; VI. designar a Comissao de Recebimento, a quem cabera o recebimento do objeto, em conjunto com o Gestor do Contrato; VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Cédigo de Etica do Sistema BNDES, da Politica Corporativa de Integridade do Sistema BNDES e da Politica Corporativa de Seguranga da Informagao do BNDES; Vill. colocar a disposigao do CONTRATADO todas as informagées necessarias a perfeita execugao dos servigos objeto deste Contrato; e IX. comunicar ao CONTRATADO, por escrito: a) quaisquer instrugédes ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuragao de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicagao de eventual penalidade, nos termos deste Contrato. CLAUSULA DECIMA SEXTA — EQUIDADE DE GENERO E VALORIZAGAO DA DIVERSIDADE O CONTRATADO devera comprovar, sempre que solicitado pelo BNDES, a inexisténcia de decisao administrativa final sancionadora, exarada por autoridade ou 6rgao competente, em razao da pratica de atos, pelo préprio CONTRATADO ou dirigentes, administradores ou sdécios majoritarios, que importem em discriminagao de raga ou género, explorag¢ao irregular, ilegal ou criminosa do trabalho infantil ou pratica relacionada ao trabalho em condigées andlogas a escravidao, e de sentenca condenat6ria transitada em julgado, proferida em decorréncia dos referidos atos, e, se for 0 caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente. Paragrafo Primeiro Na hipétese de ter havido decisao administrativa e/ou sentenga condenatéria, nos termos referidos no caput desta Clausula, a execugao do objeto contratual podera ser suspensa pelo BNDES até a comprovagado do cumprimento da reparagao imposta ou da reabilitaga4o do CONTRATADO ou de seus dirigentes, conforme o caso. Paragrafo Segundo A comprovagaéo a que se refere 0 caput desta Clausula sera realizada por meio de declaragao, sem prejuizo da verificagao do sistema informativo interno do BNDES — Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexisténcia 18').
source_page('doc_ocs_042_2025',19,'Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3 de sangao em face do CONTRATADO e/ou de seus dirigentes, administradores ou sdcios majoritarios que impega a contratacao. CLAUSULA DECIMA SETIMA — CESSAO DE CONTRATO OU DE CREDITO, SUCESSAO CONTRATUAL E SUBCONTRATAGAO E vedada a cessdo deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissao, por parte do CONTRATADO, de qualquer titulo de crédito em razao do mesmo. Paragrafo Primeiro E admitida a sucessao contratual nas hipoteses em que o CONTRATADO realizar as operagées societarias de fusao, cisao ou incorporagao, condicionada aos seguintes requisitos: I. aquiescéncia prévia do BNDES, que analisara eventuais riscos ou prejuizos decorrentes de tal alteragao contratual; e Il. manutengao de todas as condigédes contratuais e requisitos de habilitagao originais. Paragrafo Segundo Caso ocorra a sucessao contratual admitida no Paragrafo anterior, o sucessor assumira integralmente a posicao do sucedido, passando a ser responsavel pela execugao do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes. Paragrafo Terceiro E vedada a subcontratagao para a execugao do objeto deste Contrato. CLAUSULA DECIMA OITAVA - PENALIDADES Em caso de inexecugao total ou parcial do Contrato, inclusive de descumprimento de exigéncia expressamente formulada pelo BNDES ou de inobservancia de qualquer obrigagao legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficara sujeito as seguintes penalidades: I. adverténcia; Il. multa, de acordo com o Anexo | (Projeto Basico); e Ill. suspensao temporaria de participagao em licitagao e impedimento de contratar com o BNDES, por prazo nao superior a 2 (dois) anos, apurado de acordo com a gravidade da infragao. Paragrafo Primeiro As penalidades serao aplicadas observadas as normas do Regulamento de Licitagd6es e Contratos do SISTEMA BNDES. 19').
source_page('doc_ocs_042_2025',20,'Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3 Paragrafo Segundo Contra a decisdo de aplicagao de penalidade, o CONTRATADO podera requerer a reconsideragao para a decisdo de adverténcia, ou interpor o recurso cabivel para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitagdes e Contratos do SISTEMA BNDES. Paragrafo Terceiro A imposigao de penalidade prevista nesta Clausula nao impede a extingao do Contrato pelo BNDES, nos termos da legislagao aplicavel e da Clausula de Extingao do Contrato. Paragrafo Quarto A multa podera ser aplicada juntamente com as demais penalidades. Paragrafo Quinto A multa aplicada ao CONTRATADO e os prejuizos causados ao BNDES serao deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrang¢a judicial da diferengca eventualmente nao coberta pelos mencionados créditos. Paragrafo Sexto No caso de atos lesivos a Administragao Publica, nacional ou estrangeira, observar- se-do os termos da Lei n° 12.846/2013. Paragrafo Sétimo A celebragao de Termo de Ajustamento de Conduta prevista no Regulamento de Licitagdes e Contratos do Sistema BNDES nao importa em rentncia as penalidades prevista neste Contrato e no Anexo | (Termo de Referéncia). Paragrafo Oitavo A sangao prevista no inciso Ill desta Clausula também podera ser aplicada as sociedades ou profissionais que: I. tenham sofrido condenagao definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos; Il. tenham praticado atos ilicitos visando frustrar os objetivos da licitagao; Ill. demonstrem nao possuir idoneidade para contratar com o BNDES em virtude de atos ilicitos praticados. CLAUSULA DECIMA NONA — ALTERAGOES CONTRATUAIS O presente Contrato podera ser alterado, por acordo entre as partes, nas hipdteses disciplinadas no art. 81 da Lei n° 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que: I. as alterag6es devem preservar o equilibrio econdmico-financeiro do Contrato; e 20').
source_page('doc_ocs_042_2025',21,'Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) A Unidade Gestora: AJI/JULIC/GLIC3 Il. 6 vedada a modificagao contratual que desnature o objeto da contratagao ou afete as condigées essenciais previstas no Projeto Basico (Anexo | deste Contrato). Paragrafo Primeiro Em atengao aos principios que regem as relagédes contratuais, nas hipdteses em que for imprescindivel a alteragao deste Contrato para viabilizar sua plena execugao, conforme demonstrado em processo administrativo, nao cabera a recusa das partes a respectiva formalizagao, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar. Paragrafo Segundo A parte que, injustificadamente, se recusar a promover a alteragao contratual indicada no Paragrafo anterior, devera responder pelos danos eventualmente causados, sem prejuizo das demais consequéncias previstas neste Instrumento e na legislagao vigente. Paragrafo Terceiro As alteragdes contratuais serao formalizadas mediante instrumento aditivo, ressalvadas as hipdteses legais que admitem a alteragao por apostilamento, os ajustes necessarios a eventual corregao de erros materiais ou a alteragao de dados acessorios do Contrato e alteragdes de precos decorrentes decorrente de reajuste, repactuagao ou revisao de precos causada por alteragdes na legislagao tributaria, que poderao ser celebrados por meio epistolar. CLAUSULA VIGESIMA — EXTINGAO DO CONTRATO O presente Contrato podera ser extinto de acordo com as hipdteses previstas na legislagao, e ainda: I. consensualmente, formalizada em autorizagao escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedéncia minima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes a época da rescisao; Il. em razao do inadimplemento total ou parcial de qualquer de suas obrigagdes, cabendo a parte inocente notificar a outra por escrito, assinalando-lhe prazo razoavel para o cumprimento das obrigagdes, quando o mesmo nao for previamente fixado neste instrumento ou em seus anexos; Il. na auséncia de liberagdo, por parte do BNDES, de area, local ou objeto necessario para a sua execugao, nos prazos contratuais; IV. em virtude da suspensao da execugao do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspens6es que totalizem o mesmo prazo; V. quando for decretada a faléncia do CONTRATADO; VI. caso o CONTRATADO perca uma das condigées de habilitagao exigidas quando da contratagao; 21').
source_page('doc_ocs_042_2025',22,'Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3 VIL. na hipdtese de descumprimento do previsto na Clausula de Cessdo de Contrato ou de Crédito, Sucessao Contratual e Subcontratagao; Vill. caso o CONTRATADO seja declarada inid6énea pela Uniao, por Estado ou pelo Distrito Federal; IX. em fungao da suspensao do direito de o CONTRATADO licitar ou contratar com o BNDES; X. na hipdtese de caracterizagao de ato lesivo a Administragao Publica, nos termos da Lei n° 12.846/2013, cometido pelo CONTRATADO no processo de contratagao ou por ocasiao da execugao conitratual; XI. em razao da dissolugao do CONTRATADO; XII. quando da ocorréncia de caso fortuito ou de forga maior, regularmente comprovado, impeditivo da execugao do Contrato. Paragrafo Primeiro Caracteriza inadimplemento das obrigagdes de pagamento pecuniario do presente Contrato, a mora superior a 90 (noventa) dias. Paragrafo Segundo Os casos de extingao contratual convencionados no caput desta Clausula deverao ser precedidos de notificagao escrita a outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelagao judicial. CLAUSULA VIGESIMA PRIMEIRA — DISPOSICGOES FINAIS Este Contrato representa todo o acordo entre as partes com relagao ao objeto nele previsto. Paragrafo Primeiro Integram o presente Contrato: Anexo | — Projeto Basico Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Termo de Confidencialidade para Profissionais Paragrafo Segundo A omiss4o ou tolerancia quanto a exigéncia do estrito cumprimento das obrigagdes contratuais ou ao exercicio de prerrogativa decorrente deste Contrato nao constituira renuncia ou novagéo nem impedira as partes de exercerem os seus direitos a qualquer tempo. 22').
source_page('doc_ocs_042_2025',23,'Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3 CLAUSULA VIGESIMA SEGUNDA — FORO E competente o foro da cidade do Rio de Janeiro para solucionar eventuais litigios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. As partes consideram, para todos os efeitos, a data da Ultima assinatura digital como a data de formalizagao juridica deste instrumento. As folhas deste contrato foram conferidas por Marcio Oliveira da Rocha, advogado do BNDES, por autorizagao do representante legal que o assina. BANCO NACIONAL DE DESENVOLVIMENTO ECONOMICO E SOCIAL — BNDES RTM — REDE DE TELECOMUNICAGOES Testemunhas: 23').
source_page('doc_ocs_042_2025',24,'@) BNDES Classificagdo: Documento Ostensivo (Lei n® 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO | —- PROJETO BASICO 24').
source_page('doc_ocs_042_2025',25,'Classificagao: Documento Controlado - Sigilo Empresarial até a data da contratagao; apds, >| BNDES ostensivo 1. Objeto Restrigao de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET Especificagdées Técnicas 1.1.Contratagao para prestagao dos servigos de acesso a Financial Net, extranet do mercado financeiro, por meio de 2 (dois) enlaces de dados, sendo um enlace primario e outro de contingéncia, com acesso aos provedores ANBIMA, B3, CETIP e SELIC; além do servigo de remanejamento e suporte e gerenciamento para os citados enlaces. 2. Especificagaéo do Objeto 2.1.Acesso a RTM Rede Financeira Completo 2.1.1. 2.1.2. 2.1.4. A CONTRATADA devera fornecer dois enlaces de 2 Mbps de banda garantida'', com equipamentos exclusivos para cada enlace. Os enlaces deverao permitir uma redundancia do tipo ativo-ativo. Ou seja, ambos os enlaces deverao estar permanentemente ativos, permitindo que o BNDES possa utilizar qualquer um dos enlaces a qualquer momento para acessar os servigos da RTM Rede Financeira Completo. Os enlaces objeto desta contratagao estado instalados, conforme tabela abaixo, sendo obrigatoria a prestagao dos servigos de suporte e gerenciamento nas referidas localidades. Endereco de/DC1 Circuito 1 Rio de Janeiro (datacenter principal) EDSER\\ - Edificio de Servigos do BNDES Avenida Republica do Chile 100 Centro CEP: 20031-917 — Rio de Janeiro — RJ Enderego de|DC2 Circuito 2 Rio de Janeiro (datacenter alternativo) Estrada dos Bandeirantes 10.916 Vargem Pequena CEP: 22783-111 — Rio de Janeiro - RJ O BNDES podera solicitar a CONTRATADA, a qualquer tempo e por até duas vezes, por circuito, ao longo da vigéncia contratual, a alteragao do local de instalagao dos equipamentos e canais de comunicagao fornecidos para atendimento. 1 Capacidade de transmissao minima que devera ser garantida pela operadora. No caso em questao, essa capacidade é igual a capacidade CONTRATADA, ou seja, a operadora devera garantir o fornecimento de 100% da largura de banda CONTRATADA durante todo o periodo do CONTRATO. 25').
source_page('doc_ocs_042_2025',26,'@)BNDES Classificagao: Documento Controlado - Sigilo Empresarial até a data da contratagao; apds, ostensivo Restrigao de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET 2.1.4.1. 2.1.4.2. 2.1.4.3. 2.1.4.4. 2.1.4.5. O pedido sera feito por escrito pelo Gestor do CONTRATO e a CONTRATADA tera 120 (cento e vinte) dias a contar do recebimento da comunicagao para executar a instalagao do enlace na nova localidade, sem interrup¢ao do servigo por periodo superior a 1 (uma) hora, e em data acordada com o BNDES. Os enlaces a serem instalados na_ regiao metropolitana do Rio de Janeiro, deverao ser entregues obrigatoriamente através de fibra dtica. Os equipamentos empregados pela CONTRATADA para o servigo de comunicagao deverdao ser instalados em racks de 19’ de largura - padrao EIA-310-D - fornecidos pelo BNDES, com alimentagao elétrica em 220 Volts (Corrente Alternada, fase-fase) bifasica com frequéncia de 60 Hz e temperatura estabilizada entre 24 e 28 graus Celsius. 2.1.4.2.1. A ativagdo e configuragao dos equipamentos nao ocorrera durante o horario de funcionamento do mercado financeiro. A CONTRATADA devera fornecer os CPEs (Customer Premises Equipments) e a sua manutengao, a fim de garantir os niveis de servico. O preco devera contemplar o fornecimento e a manutengado dos equipamentos. A CONTRATADA devera fornecer como CPE equipamento descrito conforme a proposta comercial. As interfaces para interligagao com a rede interna do BNDES deverao ser duas, em agregac¢ao ou outro esquema tolerante a falhas, do tipo Fast Ethernet. O preco referente ao servico de remanejamento devera contemplar todos os servigos necessarios para a correta instalagao do cabeamento até o datacenter do BNDES. A atividade de remanejamento sera remunerada, em conjunto com o faturamento mensal, apds a execugao, de acordo com o valor estipulado no item correspondente da Proposta de Prego. Todos os enderecos IP/NATs a serem utilizados pela CONTRATADA deverao ser previamente aprovados pelo BNDES a fim de se evitar possiveis conflitos com enderecos IP ja utilizados em suas redes locais. A CONTRATADA devera permitir ao BNDES acesso de leitura através do protocolo SNMPv1 ou v2c (Simple Network Management Protocol) aos CPEs instalados no BNDES para prestagao do servigo. 26').
source_page('doc_ocs_042_2025',27,'Classificagao: Documento Controlado - Sigilo Empresarial até a data da contratagao; apds, >| BNDES ostensivo Restrigao de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET 2.1.7. Os enlaces contratados deverao permitir, no minimo, o acesso a todos os provedores de servigos e informagdes mencionados na tabela abaixo: ANBIMA - Assoc. Bras. das Entidades dos Mercados Financeiro e de Capitais Banco Central do Brasil — SELIC CETIP — Titulos e Valores Mobilidrios B3 — Brasil Bolsa Balcao (BMF/BOVESPA) NUCLEA SISBACEN BM&F CIP 3. Requisitos de Suporte 3.1.A CONTRATADA devera disponibilizar Central de Atendimento no regime 24 horas por 7 dias da semana, incluindo feriados, através de chamadas franqueadas, 0800, ou locais para o Rio de Janeiro, bem como servicgo de correio eletrénico, para recebimento de mensagens a qualquer dia e hora a fim de que o BNDES possa fazer a abertura de chamados técnicos. 3.1.1. Sera responsabilidade da CONTRATADA disponibilizar, sem onus adicional, atendimento técnico através da sua Central de Atendimento, cooperando com o BNDES na solugao de problemas que afetem a disponibilidade do servigo e na implantagao de melhorias ao servico prestado. 3.1.2. A implantagao de mudangas ao servico prestado devera ser sempre previamente acordada entre o BNDES e a CONTRATADA. 3.2.Durante a vigéncia do CONTRATO, todas as despesas que se fizerem necessarias para a correcao de problemas técnicos e indisponibilidades do servigo contratado, causados por falhas de_ responsabilidade da CONTRATADA, correrao por sua conta e sob sua exclusiva responsabilidade. 3.3.A CONTRATADA devera emitir notificagao de atendimento técnico contendo a hora de abertura do chamado, a hora do seu fechamento, as causas do problema ocorrido e as agdes tomadas para a sua solugao. 3.3.1. A notificagao de abertura e acompanhamento do atendimento técnico devera ser enviado ao gestor do CONTRATO, ou a outro empregado do BNDES indicado por aquele, através de correio eletrénico, em até 24 (vinte e quatro) horas apds os eventos de abertura, mudanga de estado e fechamento do chamado. 27').
source_page('doc_ocs_042_2025',28,'Classificagao: Documento Controlado - Sigilo Empresarial até a data da contratagao; apds, >| BNDES ostensivo Restrigao de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET 4. Recebimento e Condicées de Entrega 4.1. A CONTRATADA devera manter os acessos ja instalados no ambito da OCS n° 060/2020. O Termo de Recebimento Definitivo pelo BNDES sera emitido na data de encerramento do referido CONTRATO quando sera iniciada a vigéncia do atual. 5. Niveis Minimos de Servico 5.1.Limitagdes 5.1.1. A contagem do tempo de atendimento do chamado, para efeito de cOmputo dos niveis de servico definidos nestas Especificagées Técnicas, s6 podera ser abonada pelo BNDES quando for decorrente de uma das seguintes ocorréncias, descritas a seguir: 5.1.1.1. Falha em algum equipamento de propriedade do BNDES; 5.1.1.2. Falha decorrente de procedimentos operacionais do BNDES; 5.1.1.3. Falha de qualquer equipamento da CONTRATADA que nao possa ser corrigida por inacessibilidade causada pelo BNDES; 5.1.1.4. Eventual interrupgao programada, quando necessaria ao aprimoramento e a implantagao de adequagées do servico, desde que previamente negociada entre as partes. 5.2. Os servigos contratados deverao estar disponiveis 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, inclusive em feriados. Caso haja necessidade de interrupgao, a CONTRATADA devera comunicar aos usuarios com antecedéncia minima de 7 (sete) dias. 5.3. A rede da CONTRATADA devera possuir meios fisicos de transmissao de dados e equipamentos redundantes, de forma a garantir os niveis de servico estabelecidos a seguir: 5.3.1. Disponibilidade mensal de cada enlace superior a 99,3% (noventa e nove inteiros e trés décimos por cento). 5.3.2. Disponibilidade mensal do servigo de acesso, incluindo seu enlace redundante devera ser superior a 99,6% (noventa e nove inteiros e seis décimos por cento). 5.4.0 circuito de comunicagao (enlace) sera considerado indisponivel para fins da disponibilidade indicada no item 5.3.1 durante o tempo em que ocorrer qualquer um dos problemas abaixo: 5.4.1. Opercentual de pacotes com erros (PPE) for superior a 2% (dois pontos percentuais) do total de pacotes trafegados em cada direcao. 28').
source_page('doc_ocs_042_2025',29,'Classificagao: Documento Controlado - Sigilo Empresarial até a data da contratagao; apds, >| BNDES ostensivo Restrigao de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET 5.4.2. O tempo de retardo de ida e volta (RTT) for superior a 80ms (oitenta milissegundos). 5.4.3. O percentual de descarte de pacotes for superior a 2% (dois pontos percentuais) do total de pacotes trafegados em cada diregao. 5.5.0 servico sera considerado indisponivel para fins do disposto no item 5.3.2 caso os dois circuitos de comunicagao apresentem algum dos problemas identificados no item 5.4 simultaneamente. 5.6.0 prazo maximo para a solugao de problemas que impossibilitem a utilizagao do servigo, nos termos do item 5.5, causados por falhas de responsabilidade da CONTRATADA, sera de 2 (duas) horas contadas a partir do momento de abertura do chamado técnico junto a central de atendimento da CONTRATADA. 5.7.0 prazo maximo para a solugao de problemas causados por falhas de responsabilidade da CONTRATADA, desde que os mesmos nao impossibilitem a utilizagao do servigo, nos termos do item 5.5, sera de 4 (quatro) horas, contados a partir do momento de abertura do chamado técnico junto a central de atendimento da CONTRATADA. 6. Ajustes de Pagamento 6.1. Na hipdtese de a CONTRATADA deixar de garantir os niveis de servigo minimos previstos no item 5, por problemas alheios ao BNDES, ficara sujeita a aplicagao dos seguintes descontos na fatura mensal, calculados sobre o valor da mesma. Descrigao Ajuste Aplicavel Até 0,5% (cinco décimos por cento) sobre o valor global Disponibilidade inferior a 99,3% ao més (item \\do CONTRATO, para cada hora de indisponibilidade que| 5.3.1) lexceda os 0,7% (sete décimos por cento) mensais| tolerados. IAté 0,5% (cinco décimos por cento) sobre o valor global Disponibilidade inferior a 99,6% ao més (item \\do CONTRATO, para cada hora de indisponibilidade que| 5.3.2) lexceda os 0,4% (quatro décimos por cento) mensais| jtolerados. Solugao de problemas que impossibilitem o |Até 0,5% (cinco décimos por cento) sobre o valor global luso do servigo, acima do prazo estipulado do CONTRATO, para cada hora acima do prazo de| (detalhado no item 5.6) lsolugao. Solugao de problemas que nao impossibilitem |Até 0,5% (cinco décimos por cento) sobre o valor globall lo uso do servigo, acima do prazo estipulado jdo CONTRATO, para cada hora acima do prazo de (detalhado no item 5.7) isolugao. 6.2.Em caso de fragdes de horas, os descontos estabelecidos na tabela acima 29').
source_page('doc_ocs_042_2025',30,'Classificagao: Documento Controlado - Sigilo Empresarial até a data da contratagao; apds, >| BNDES ostensivo Restrigao de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET serao calculados proporcionalmente. 6.3.Os prazos de solugao serao contados de forma independente para cada um dos chamados abertos, desde que referentes a incidentes diversos, ainda que os chamados ocorram em intervalos de tempo concomitantes. Da mesma forma, os percentuais de descontos na fatura serao aplicados considerando cada prazo descumprido para a conclusao de um chamado, ainda que tenham ocorrido em intervalos de tempo concomitantes. 6.4.0s descontos poderao ser efetuados na fatura mensal que corresponde a competéncia imediatamente posterior aquela da ocorréncia de violagao dos niveis de servigo ou em faturas posteriores, a critério do BNDES, a excegao da cobranga referente a violagao ocorrida no Ultimo més de vigéncia do CONTRATO de prestagao do servigo, quando o desconto devera ser aplicado a fatura do més de ocorréncia da violagao. 6.5.Caso o somatdrio dos percentuais de desconto ultrapasse 30% (trinta por cento) do valor mensal da fatura/nota fiscal referente ao més que tenham ocorrido os incidentes, a CONTRATADA estara sujeita, além dos ajustes de pagamentos, a aplicagao das penalidades previstas nos itens 8.3 e 8.4, conforme o caso, de acordo com a avaliagado do Gestor do CONTRATO considerando os seguintes fatores individualmente ou em grupo: 6.5.1. O prejuizo causado ao BNDES tenha superado a esfera potencial; 6.5.2. A CONTRATADA venha durante 3 (trés) meses consecutivos ou nao, dentro de um periodo de avaliagao de 6 (seis) meses, superado 0 desconto maximo de 30% (trinta por cento) estabelecido no caput sem apresentar um plano de agao, aprovado pelo Gestor do CONTRATO, para ajustes do servigo prestado. 6.6.A contagem do tempo de atendimento do chamado podera ser abonada com a anuéncia do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES. 6.7.A extensao do tempo de atendimento do chamado podera ser autorizada, a critério do BNDES, também apés justificativas formais da CONTRATADA. 6.8.0 BNDES também podera suspender a contagem dos prazos nos casos em que entender que o servico nao se encontra degradado ou prejudicando as atividades do BNDES. . Pagamento 7.1.0 pagamento dos servicos sera realizado apds a emissao do Termo de Recebimento Definitivo de cada circuito, conforme os pregos individualizados apresentados na proposta comercial da CONTRATADA subtraido de 30').
source_page('doc_ocs_042_2025',31,'Classificagao: Documento Controlado - Sigilo Empresarial até a data da contratagao; apds, >| BNDES ostensivo Restrigao de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET eventuais ajustes (descontos) em fungao do nao cumprimento dos Niveis Minimos de Servigo estabelecidos no item 5 destas especificagédes, a saber: 7.1.1. Acesso e suporte e gerenciamento: 0 pagamento sera efetuado em parcelas mensais, no més subsequente a prestagao do servigo; 7.1.2. Remanejamento: 0 pagamento sera efetuado ao término da efetiva prestacao do servicgo, previamente solicitado pelo BNDES. 7.2.A data base para o pagamento das faturas mensais sera definida pelo BNDES, sendo o valor do primeiro més cobrado proporcionalmente ao tempo utilizado para o servico. 7.3.Qualquer pagamento somente podera ser realizado mediante atendimento expresso das condigdes de prestagado dos servicos, estipuladas no CONTRATO e€ em seus anexos. 7.4. Para toda efetivagao de pagamento, a CONTRATADA devera apresentar a via original do documento fiscal, quando emitido em papel, ao Protocolo do Edificio de Servigos do BNDES no Rio de Janeiro — EDSERv, localizado na Avenida Republica do Chile n° 100, Térreo, Centro, Rio de Janeiro, CEP 20031-917, no periodo compreendido entre 10:00 e 18:00 horas, ou encaminhar o documento fiscal, quando emitido eletronicamente, a caixa de e-mail nfe@bndes.gov.br. O documento fiscal devera ser apresentado com antecedéncia minima de 10 (dez) dias Uteis contados da data de seu vencimento e conter sempre o numero do CONTRATO. 7.5.As faturas serao analisadas pelo Gestor do CONTRATO ou por membros da Equipe Técnica do BNDES, sob sua supervisao, cabendo a CONTRATADA, caso sejam encontradas divergéncias, emitir novas faturas com o valor correto ou comprovar a corregao dos valores contestados pelo BNDES dentro do més de competéncia do faturamento. 7.6.No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias Uteis, ou ainda as em que, nos casos de serem contestadas pelo BNDES, seja comprovada a corregao dos valores, sera facultado a CONTRATADA emitir novo documento de cobranga, dentro do més de competéncia do faturamento, com nova data para pagamento, respeitando 0 prazo minimo de 10 (dez) dias Uteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada. 7.7. Havendo erro na nota fiscal/fatura ou circunstancia que impeg¢a a liquidagao da despesa, aquela sera devolvida a CONTRATADA e o pagamento ficara pendente até que a mesma providencie as medidas saneadoras. Nesta hipdtese, o prazo para pagamento iniciar-se-a apds a regularizagao da situagao ou reapresentagao do documento fiscal, nado acarretando qualquer énus para 31').
source_page('doc_ocs_042_2025',32,'Classificagao: Documento Controlado - Sigilo Empresarial até a data da contratagao; apds, >| BNDES ostensivo Restrigao de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET o BNDES. 8. Penalidades 8.1.Em caso de descumprimento parcial ou total do CONTRATO, a CONTRATADA ficara sujeita as seguintes penalidades, garantida a prévia defesa no prazo de 5 (cinco) dias Uteis contados da notificagao do BNDES: 8.1.1. Adverténcia; 8.1.2. Multa de até 0,5% (zero virgula cinco por cento), por dia de indisponibilidade do servigo conforme previsto no item 5.5, calculada sobre o valor mensal do servigo de acesso e limitada a 10% (dez por cento) do valor global do CONTRATO, no caso de serem excedidos os limites previstos no item 6.5, na hipdtese de descumprimento do item 5.3.2; 8.1.3. Multa de até 0,5% (zero virgula cinco por cento), por dia de atraso referente ao servico de remanejamento, calculada sobre o valor unitario do referido servico e limitada a 10% (dez por cento) do valor global do CONTRATO, na hipotese de descumprimento do item 2.1.4.; 8.1.4. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infragao, incidente sobre o valor total do CONTRATO, para o descumprimento de outras obrigagdes contratuais, que nao estejam previstas nos itens 8.1.2 e 8.1.3, inclusive para o descumprimento dos itens 5.3.1,5.6e5.7;e 8.1.5. Suspensao do direito de licitar e contratar com o BNDES pelo prazo de até 2 (dois) anos. 8.2.Em qualquer hipdtese de aplicagao de penalidades serao assegurados a CONTRATADA o contraditério e a ampla defesa. 8.3.0 total das multas aplicadas nao podera exceder a 10% (dez por cento) do valor global do CONTRATO. 9. Obrigacdes da CONTRATADA 9.1.Além de outras obrigagdes estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei n° 13.303/2016, ou que entrarem em vigor, constituem obrigagdes da CONTRATADA: 9.2.Manter durante a vigéncia deste CONTRATO todas as condigdes de habilitagao exigidas quando da contratagao, comprovando-as sempre que solicitado pelo BNDES; 9.3. Comunicar a imposigao de penalidade que acarrete o impedimento de contratar 32').
source_page('doc_ocs_042_2025',33,'Classificagao: Documento Controlado - Sigilo Empresarial até a data da contratagao; apds, >| BNDES ostensivo Restrigao de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET com o BNDES, bem como a eventual perda dos pressupostos para a inexigibilidade de licitagao; 9.4. Reparar, corrigir, remover, reconstruir ou substituir, As suas expensas, no total ou em parte, o objeto do CONTRATO em aque se verificarem vicios, defeitos ou incorregdes decorrentes da execugao; 9.5. Reparar todos os danos e prejuizos causados ao BNDES, decorrentes de sua culpa ou dolo, nao restando excluida ou reduzida esta responsabilidade pela presenga de fiscalizagao ou pelo acompanhamento da execugao por parte do Gestor do CONTRATO; 9.6. Pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste CONTRATO, podendo o BNDES, a qualquer momento, exigir da CONTRATADA a comprovagao de sua regularidade; 9.7.Permitir vistorias e acompanhamento da execugao do objeto pelo Gestor do CONTRATO; 9.8. Obedecer as instrugdes e aos procedimentos estabelecidos pelo BNDES para a adequada execugao do CONTRATO; 9.9. Designar 1 (um) preposto como responsavel pelo CONTRATO firmado com o BNDES, para participar de eventuais reunides e ser o interlocutor da CONTRATADA, zelando pelo fiel cumprimento das obrigagées previstas neste Instrumento; 9.10. Impedir a participagao, direta ou indireta, de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiarias) na execugao do objeto do presente CONTRATO; 9.11. Observar 0 Codigo de Etica do Sistema BNDES vigente ao tempo da contratagao, o qual devera ser consultado por intermédio do sitio eletrénico www.bndes.gov.br ou requisitado ao Gestor do CONTRATO, assegurando- se de que seus representantes legais e que todos os profissionais envolvidos na execugao do objeto pautem seu comportamento e sua atuacao pelos principios nele constantes; 9.12. Garantir que 0 objeto do CONTRATO nao infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsavel pelos prejuizos, inclusive honorarios de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusagao da espécie, podendo a CONTRATADA ser instada a intervir no processo ; 9.13. Devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providéncias 33').
source_page('doc_ocs_042_2025',34,'Classificagao: Documento Controlado - Sigilo Empresarial até a data da contratagao; apds, >| BNDES ostensivo 9.14. 9.15. 9.16. 9.17. 9.18. 9.19. 9.20. 9.21. 9.22. 9.23. 9.24. Restrigao de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET aplicaveis ao término da vigéncia do CONTRATO. Assumir inteira responsabilidade técnica e administrativa em relagao ao objeto contratado, nao podendo, sob qualquer hipdtese, transferir a outras empresas a responsabilidade por problemas na prestacgao dos servicos; Implantar, de forma adequada, a supervisao permanente dos servigos, de modo a obter uma operagao correta e eficaz; Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificagées técnicas ou comerciais, nao tornadas publicas pelo BNDES, de que venha a ter conhecimento em virtude da contratagao, bem como a respeito da execucgao e resultados obtidos na prestagao de servicgos, inclusive apds o término do prazo de vigéncia do CONTRATO, sendo vedada a divulgagao dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicagao publicos e/ou privados; Adotar medidas de seguranga adequadas, no ambito das atividades sob seu controle, para a manutengao do sigilo referido no subitem anterior desta Clausula; Apresentar, antes do inicio da prestagaéo dos servicos, Termo de Confidencialidade - Representante, cuja minuta 6 apresentada no TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL anexo a estas especificagdes, assinado por seus representantes legais; Limitar 0 acesso as informag6es aos seus gerentes, diretores, empregados e outros profissionais que estejam desempenhando ou supervisionando os trabalhos decorrentes do CONTRATO; Notificar prontamente ao BNDES qualquer divulgagao ou uso nao autorizado de informag6des que porventura tomar conhecimento, adotando todas as medidas recomendadas pelo BNDES para remediar qualquer divulgagao ou uso; Garantir que as pessoas com acesso a qualquer parte das informagées do BNDES estejam avisadas de sua natureza confidencial e das obrigacées relacionadas a este fato; Cumprir e obedecer a Politica Corporativa de Seguranga da Informagao do BNDES, cuja cépia sera disponibilizada para a CONTRATADA apés a assinatura do CONTRATO e dos devidos Termos de Confidencialidade; Nao usar, copiar, duplicar ou de alguma outra forma reproduzir ou reter todas ou quaisquer informagédes do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES; Nao efetuar a compilagao reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter 34').
source_page('doc_ocs_042_2025',35,'Classificagao: Documento Controlado - Sigilo Empresarial até a data da contratagao; apds, >| BNDES ostensivo Restrigao de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET acesso por forga do servico; 9.25. Devolver, impreterivelmente, ao término do CONTRATO, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha lhe fornecido; 9.26. Indicar seus dados de endereco, telefone, fax e e-mail, mantendo-os atualizados perante o BNDES durante toda a vigéncia do CONTRATO; 9.27. Notificar ao BNDES, por escrito, quaisquer fatos que possam pér em risco a execugao do presente objeto; 9.28. Observar, durante a execugao dos servicgos contratados, o fiel cumprimento das leis federais, estaduais e municipais vigentes ou que venham a viger, sendo a Unica responsavel pelas infragdes que venham a ser cometidas; 9.29. Ser responsavel por quaisquer encargos de natureza civil, fiscal, comercial, trabalhista ou previdenciaria, decorrentes da execugdo dos servicos contratados, cumprindo ao BNDES, tao somente, 0 pagamento do prego na forma ajustada. 9.30. Além das obrigagdes usualmente aplicadas 4 CONTRATADA, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informagdes atinentes aos servigos prestados, bem como as suas dependéncias, nos termos do § 1° do artigo 33 da Resolugao CMN n? 4.557/2017. 10. Vigéncia Contratual 10.1. Conforme previsto no art. 71 da Lei n® 13.303/2016, a vigéncia do CONTRATO sera de 60 (sessenta) meses contados a partir de 27/02/2025 ou da data de assinatura do CONTRATO, o que ocorrer por Ultimo. 11.Reajuste 11.1.0 CONTRATO podera ser reajustado anualmente, como forma de compensagao dos efeitos das variagdes dos custos, decorridos 12 (doze) meses a contar da data de ativagdo/liberagao do servigo, a qual coincidira com o Termo de Recebimento Definitivo, conforme acordado com a Empresa. O reajuste do prego contratado decorrera da aplicagao do IPCA, ou outro indice que vier a substitui-lo. 12. Garantia Contratual 12.1. A Contratada devera prestar garantia contratual, no prazo de até 10 dias Uteis a contar da assinatura do Contrato, prorrogavel a critério do BNDES, no valor equivalente a 5% (cinco por cento) sobre o valor global do contrato, na 35').
source_page('doc_ocs_042_2025',36,'Classificagao: Documento Controlado - Sigilo Empresarial até a data da contratagao; apds, >| BNDES ostensivo Restrigao de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET modalidade que vier a escolher, dentre as previstas no artigo 70, § 1°, da Lei n° 13.303/2016. 12.2. A finalidade da exigéncia de prestagado de garantia 6 assegurar que a CONTRATADA efetivamente cumpra as obrigagées contratuais assumidas, tornando possivel ao BNDES a rapida reposigao de eventuais prejuizos que possa vir a sofrer em caso de inadimplemento, por exemplo, a prestagao deficiente do servico com niveis de servigo muito abaixo dos exigidos nas Especificagdes Técnicas. 12.3. A garantia nao precisara abranger débitos trabalhistas e previdenciarios, pois a contratagao nao envolve a alocagao de profissionais no BNDES. 13.Hipdteses de Extingao Contratual 13.1. O CONTRATO a ser celebrado podera ser extinto de acordo com as hipdteses previstas na legislagao, convencionando-se, ainda, que é cabivel a sua resolugao: Vi. VIL. em razao do inadimplemento total ou parcial de qualquer de suas obrigagdes, cabendo a parte inocente notificar a outra por escrito, assinalando-lhe prazo razoavel para o cumprimento das obrigagées, quando o mesmo nao for previamente fixado neste instrumento ou em seus anexos; na auséncia de liberagao, por parte do BNDES, de area, local ou objeto necessario para a Sua execugao, nos prazos contratuais; em virtude da suspensao da execucao do CONTRATO, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensdes que totalizem o mesmo prazo; . quando for decretada a faléncia da CONTRATADA; caso a CONTRATADA perca uma das condigées de habilitagao exigidas quando da contrata¢ao; na hipétese de descumprimento do previsto na Clausula de Cessao de CONTRATO ou Créditos, Sucess4o Contratual e Subcontratagao; caso a CONTRATADA seja declarada inidénea pela Unido, por Estado ou pelo Distrito Federal; 36').
source_page('doc_ocs_042_2025',37,'Classificagao: Documento Controlado - Sigilo Empresarial até a data da contratagao; apds, >| BNDES ostensivo 13.2. 13.3. Restrigao de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET VIII. em fungao da suspensao do direito de a CONTRATADA licitar ou contratar com o BNDES; IX. na hipdtese de caracterizacao de ato lesivo a Administragao Publica, nos termos da Lei n.° 12.846/2013, cometido pela CONTRATADA no processo de contratagao ou por ocasiao da execugao contratual; X. em razao da dissolugao da CONTRATADA; e XI. quando da ocorréncia de caso fortuito ou de forga maior, regularmente comprovado, impeditivo da execugao do CONTRATO; e XIl. em decorréncia de atraso, lentidao ou paralisagao injustificaveis da execugao do objeto do CONTRATO, que caracterize a impossibilidade de sua conclusao no prazo pactuado. Caracteriza inadimplemento das obrigagdes de pagamento pecuniario do presente CONTRATO, a mora superior a 90 (noventa) dias. Os casos de extingao contratual convencionadas no caput desta Clausula deverao ser precedidos de notificagao escrita a outra parte do CONTRATO e oportunidade de defesa, dispensada a necessidade de interpelacao judicial. 37').
source_page('doc_ocs_042_2025',38,'Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) )A Unidade Gestora: AJI/JULIC/GLIC3 ANEXO II —- PROPOSTA 38').
source_page('doc_ocs_042_2025',39,'Docusign Envelope ID: 9C32F970-5692-49C8-BFF6-886B665C661B DICOM N° COM 012074/24 Sao Paulo, 27 de fevereiro de 2025. BANCO NACIONAL DE DESENVOLVIMENTO ECONOMICO E SOCIAL Proposta | Renovacao Contratual RTM Rede Financeira rtm www.rtm.net.br < > Rua Libero Badaro, 377 + 11° e 22° ar Centro * CEP 01009-000 = Tel.: (11) 2102-7860 Av. Republica do Chile, 230+ 7° anc ntro » CEP 20031-1770 » Tel.: (21) 2102-7860').
source_page('doc_ocs_042_2025',40,'Docusign Envelope ID: 9C32F970-5692-49C8-BFF6-886B665C661B 1. RTM O hub integrador do mercado financeiro A RTM @ a maior provedora de servicos para integragdo do mercado financeiro brasileiro, oferecendo infraestrutura de telecomunicagdes e solugdes de tecnologia em ambiente de nuvem privada com total seguranca e alta taxa de disponibilidade. Em parceria com a Embratel, fornece a estrutura de gerenciamento da RSFN, que é a Rede do Sistema de Pagamentos Brasileiro, que conecta todos os bancos. Com uma visdo abrangente de negdcios, a RTM aposta no modelo de inovacdo aberta, estimulando a criatividade e 0 empreendedorismo através de iniciativas e projetos compartilhados entre parceiros, clientes e startups. O relacionamento é 0 principal diferencial da empresa, que busca sempre estar proxima dos seus clientes, antecipando e atendendo as suas demandas. Empresa da Solucées peo ® (8) customizadas Trafego de dados Stewrenca, confiabilidade e disponibilidade | OW ob Me Atendimento 24x7x365 Relacionamento Reducdo de custos').
source_page('doc_ocs_042_2025',41,'Docusign Envelope ID: 9C32F970-5692-49C8-BFF6-886B665C661B O hub integrador do mercado financeiro 2. Objetivo A Proposta foi elaborada considerando as informacgées obtidas em nossos Ultimos contatos, com o objetivo de renovar o acesso a Rede Financeira através da RTM - Rede de Telecomunicagées para o Mercado. E importante lembrar que qualquer condicdo que nao esteja contida nesta Proposta devera ser objeto de analise posterior. A solucdo consiste no fornecimento de: 3. Acesso Dedicado Principal A conex€o entre a instituigdo e a RTM, é solicitado pelos times técnicos da RTM junto as operadoras, que providenciaram a instalacdo, testes e liberagdo da conexdo, juntamente com técnicos da RTM, levando em consideragdéo condicgdes ambientais e facilidades para o funcionamento adequado. Provedores anmiaea (By # suseP p Qe rtm @Q “« s- ; a Cliente 9) x. Dasac mA a Para as instituigdes que ja possuem conexdo dedicada, a RTM disponibiliza varias formas de contingéncia do link principal, que podem ser ativadas automaticamente quando ocorrer a queda do link principal ou manualmente, mediante acionamento do usuario ou area técnica da instituigdo, conforme descricéo a seguir. E importante ressaltar que a RTM possui uma estrutura totalmente contingenciada em seu backbone para garantir alta disponibilidade no acesso a Extranet Financeira, e recomenda expressamente a contratacado de contingéncia entre o site da instituigdo e o né da Rede (ultima milha), de forma a evitar problemas de acesso aos provedores e servicos disponibilizados. Acesso Dedicado Stand By Nesse caso, a instituigdo podera contratar um segundo link com a mesma capacidade que o de seu acesso principal, ou n&o, que permanecera instalado em estado de ‘repouso’ ou inativo, sendo utilizado automaticamente apenas no caso de queda do link principal. Nesse tipo de contingéncia, os links chegaraéo em roteadores distintos da nuvem IP/MPLS, garantindo um maior nivel de redundancia.').
source_page('doc_ocs_042_2025',42,'Docusign Envelope ID: 9C32F970-5692-49C8-BFF6-886B665C661B O hub integrador do mercado financeiro Provedores ‘ [p) #susep une ANBSIMA rtm « oa ~~ 2. ae & Cliente ty ‘) ies Dace Cie = CERES 3.1. Tipo de Rede Utilizada MPLS (Multiprotocol Label Switching): Tecnologia de encaminhamento de pacotes baseada em rétulos (labels), o MPLS funciona, basicamente, com a adicgdo de um rotulo nos pacotes IP na entrada da rede da Embratel. Dessa forma, todo 0 encaminhamento pelo backbone passa a ser feito com base neste rétulo e nao mais no endereco IP, aumentando o desempenho do encaminhamento de pacotes, simplificando e agilizando 0 processo de roteamento e facilitando a implementacgao da Qualidade de Servico (QoS). O MPLS permite a criagdéo de Redes Virtuais Privativas (VPN), garantindo um isolamento completo do trafego com a criacdo de tabelas de labels (usadas para roteamento) exclusivas de cada VPN. Junto com o QoS (Qualidade de Servico), é possivel oferecer maior garantia e seguranca nas aplicagdes IP, uma vez que o trafego de aplicagdes avancadas passa a ter prioridade sobre aplicacdes tradicionais (ex.: voz sobre IP, video sobre IP). 4. Provedores da RTM Rede Financeira 4.1, Caracteristicas e Servicos O servigco RTM Rede Financeira permite que 4 instituigdo/usudrio acesse 25 provedores de servicos/informagdes em um Unico ambiente operacional. Sao agéncias de noticias, orgdaos governamentais, entidades do setor financeiro, empresas de seguridade e consultoria, entre outros. A RTM providencia a infraestrutura de acesso a cada um dos provedores, integrando-os em uma plataforma Unica, centralizando o gerenciamento e monitoramento em uma equipe técnica especializada. Além da economia de escala e otimizacgdo de recursos, opera a partir de rigidos critérios de seguranca e alta disponibilidade, garantindo maior confiabilidade para servicgos de miss@o critica no dia a dia das instituigdes. A RTM oferece diversas opcgdes de acesso, de acordo com o volume e caracteristicas de utilizagdo de cada instituigdo. Além dos provedores, poderao trafegar pelo mesmo link, servigos para a comunicacao de voz, video, conexées corporativas, acesso a vendors entre outros, sendo necessario somente a solicitagao de um projeto a area Comercial. A RTM é€ 0 meio de acesso aos provedores, sendo a integridade das informacgdes oferecidas, de responsabilidade do respectivo provedor. Por isso é importante relacionar alguns provedores que possuem caracteristicas especificas e que devem ser destacadas para melhor compreensdo do escopo da proposta.').
source_page('doc_ocs_042_2025',43,'Docusign Envelope ID: 9C32F970-5692-49C8-BFF6-886B665C661B O hub integrador do mercado financeiro Provedor Servicos do Provedor ABBC - Associac&o Brasileira de Bancos Servico de transferéncia de arquivos para compensagao bancaria. ANBIMA - Assoc. Bras. das Entidades dos Mercados Financeiro e de Capitais Publicagdes_ diversas, Guias e Banco de Dados Estatisticos. Sumulas eletrénicas, ANS - Agéncia Nacional de Saude Suplementar Site Web com consulta a dados e informagdes sobre o setor de satide complementar. Banco Central do Brasil — | Acesso ao sistema de registro e liquidagdo (OFPUB, Demab etc.), bem como as SELIC consultas disponiveis. Banco Central do Brasil - . . SISBACEN* Sisbacen, PSTAW10 e site Web. Boa Vista = x halt SCPC Solucgdes para Gestdo de Crédito. B3 - POS TRADE E a Plataforma de negocios da B3 que reune, em uma Unica ferramenta, os servicos de negociacao eletrénica, pré-registro e consulta a negocios e precos. BS - UTVM Registro de operacées de Ativos, Valores Mobilidrios, Titulos e Derivativos no mercado de balcao. B? - UFIN* Registro eletrénico das garantias sobre veiculos automotores no SNG (Sistema Nacional de Gravames). CERTA - Central de Registro de Titulos e * Registro de titulos e ativos financeiros (CDB, RDB, LC, LCA, LCI) CERC - Recebiveis* Central de Registradora especializada em recebiveis CIP - Camara Interbancaria de Pagamentos C3 - Central de Cesséo de Crédito e SGC - Garantias. Cadastro Positivo - O servico contempla a “Entrega dos Dados dos Bancos para os GBDs (Gestores de Banco de Dados) e dos GBDs para os Bancos. O sistema fara as validagdes de seguranga dos arquivos com relacdo a criptografia e assinatura. . SLC - Sistema de Liquidacdo de Cartédes - E um sistema que efetua a liquidagao interbancaria de cartao de débito, crédito e antecipagao de recebiveis. Sistema de Controle de CNSeg Site WEB. CVM - Comissao de Valores Mobiliarios Site Web com informagées e servicos CVM. Nacional de Previdéncia Complementar Vergas Fundacao Getulio Dados, Informag6es e Servicos da FGV e parceiros. A Especializada em consultoria financeira, oferecer aos usuarios, a custos Integral - Trust Servicos . . . = . : reduzidos, hospedados no ambiente protegido da extranet, servicos em gestao Financeiros 5 de risco. Previc - Superintendéncia Site Web e envio do Sicad. Serasa Experian* Produtos e servicos nas areas de crédito e cobranga. Sistema Galgo Padroniza e centraliza a transferéncia de informacao de fundos de investimento e carteiras administradas. Sistema Reune Tem como objetivo facilitar o processo de formacaéo de precos e, consequentemente, dar mais transparéncia e liquidez ao mercado de debéntures. STN - Secretaria do Tesouro Nacional Servigos de Videoconferéncia com Dealers. Site para acesso aos Servicos STN. SUSEP - Superintendéncia de Seguros Privados Site Web. SWIFT SCRL Servigos de Bureau e RTM Connection para acesso a rede mundial de mensagens. *Para o acesso a estes provedores a instituigdo deve contratar a conexdo separadamente.').
source_page('doc_ocs_042_2025',44,'Docusign Envelope ID: 9C32F970-5692-49C8-BFF6-886B665C661B O hub integrador do mercado financeiro 4.2. RTM Rede Financeira Completo Inclui todos os provedores de servicos/informagdes mencionados na tabela acima. 4.3. Sisbacen O valor de acesso ao Sisbacen é vinculado e devido por CNPJ. Seguindo determinacao do Banco Central, a RTM prové acesso ao Sisabcen através de uma conexdo privada, segura, utilizando o protocolo SSH. A RTM indica o emulador PUTTY, por se tratar de um emulador gratuito e popular no mercado. Observagao: Caso seja comprovada a utilizagdo de CNPJ adicional, sem prévia comunicacao a RTM, serdo repassadas 4s instituigdes multas no valor de R$ 2.550,00 por CNPJ utilizado indevidamente, multiplicado pelo numero de meses em que for comprovado esse uso. 5. Descrigao da Proposta > 1 - PRINCIPAL - ACESSO 2MBPS + GERENCIA FNET + ROUTER - DESIGNAGAO: RJO/IP/04379. > 2 - ADICIONAL - ACESSO 2MBPS + GERENCIA FNET ADICIONAL + ROUTER - DESIGNAGAO: 500228245 | 81-2XHO093. Endereco de instalagao (Principal): Av. Republica do Chile, 100 - Centro, Rio de Janeiro/RJ - CEP: 20031-917. CNPJ do Local de Instalagao: 33.657.248/0001-89. Endereco de instalagao (Adicional): Estrada dos Bandeirantes, 10.916 - Vargem Pequena, Rio de Janeiro/RJ - CEP: 22783-111. CNPJ do Local de Instalagao: 07.073.027/0010-44. 6. Condicgées Comerciais Prazo | Prazo ich Contratual Contratual Taxa de Descricao = Atual +60 meses Hise fo PRINCIPAL - ACESSO 2MBPS + GERENCIA FNET + ROUTER R$ 5.993,07 R$ 5.993,07 N/A ADICIONAL - ACESSO 2MBPS + GERENCIA FNET ADICIONAL + ROUTER R$ 4.863,69 R$ 4.863,69 N/A Total | R$ 10.856,76 R$ 10.856,76 N/A *Trata-se de uma renovacao contratual. *Servicos ja estao ativos. *Valores mensais com impostos. OBS.: Inicio da vigéncia sera a partir de 27/02/2025 ou da data de assinatura do contrato, o que ocorrer por ultimo.').
source_page('doc_ocs_042_2025',45,'Docusign Envelope ID: 9C32F970-5692-49C8-BFF6-886B665C661B O hub integrador do mercado financeiro OBS.: Em caso de um possivel remanejamento, o valor considerado para mudanga sera de R$ 13.300* (R$ 6.650,00 * para cada Link) *Os valores estao sujeitos a alteragdo conforme viabilidade do local de entrega, valores com impostos. 6.1. Reajuste de Valores Os valores dos servicos prestados pela RTM poderdo sofrer reajustes a cada periodo de 12 meses ou menor periodicidade, permitida em lei, pela variac&o positiva do IPCA - indice Nacional de Pregos ao Consumidor Amplo, ou outro indice que vier a substitui-lo. Em funcdo da necessidade de confirmacgao dos pedidos de viabilidades com as operadoras, o que devera ocorrer no prazo maximo de 15 (quinze) dias do aceite final e formal do cliente, o prego do servicgo de acesso informado nesta Proposta podera sofrer alteragao até a finalizagdo do processo de contratagdo com a assinatura dos contratos. 7. Atendimento e disponibilidade 7.1. Operagao O cliente podera contatar o Network Operations Center (NOC) da RTM, que funciona em regime 24 x 7 x 365, formado por profissionais especializados, treinados para solucionar as demandas técnicas do servico. 7.2, Atendimento Especializado O usuario pode solicitar suporte especializado de técnicos da RTM para a realizacéo de servicos nao previstos nesta proposta, devendo, para tanto, observar os requisitos necessdrios e os custos que serao apresentados via proposta adicional. Caso o cliente necessite de servicos técnicos fora das dependéncias da RT, o valor da visita técnica sera cobrado adicionalmente, de acordo com tratativa comercial adicional. 7.3. Horas adicionais de suporte, ativacgado e/ou configuracao. O usuario pode solicitar suporte especializado de técnicos da RTM para a realizagdo de servicos ndo previstos nesta proposta, devendo, para tanto, observar os requisitos necessdrios e os custos que serao apresentados via proposta adicional. Caso o cliente necessite de servicos técnicos fora das dependéncias da RT, o valor da visita técnica sera cobrado adicionalmente, de acordo com tratativa comercial adicional. 8. SLA - Qualidade de Servico Fornecer servicos com disponibilidade anual de 99,6%. No caso de a instituigdo ter apenas 1 (um) acesso para RTM, o SLA dessa parte do servico sera de 99,3%. Eventuais falhas néo deveraéo superar 240 (duzentos e quarenta) minutos, incluindo deslocamento, diagndéstico, solugdo e normalizagao. Para fins de medicdo da disponibilidade anual referida acima, ndo serao levadas em consideragdao as paralisacdes relacionadas com: > Caso fortuito ou de forga maior; 9 Caso de falha no provedor;').
source_page('doc_ocs_042_2025',46,'Docusign Envelope ID: 9C32F970-5692-49C8-BFF6-886B665C661B O hub integrador do mercado financeiro % = Operacdo inadequada, falha por mau funcionamento de equipamentos e acesso ao local quando nao mantidos ou providos pela RTM; > Falha de equipamento da RTM ocasionada pela Contratante; 9 Falha na infraestrutura da Contratante; > Realizac&o de teste, ajustes ou, por qualquer motivo, acesso do pessoal técnico da RTM ao estabelecimento onde estejam localizados os equipamentos da RTM ou por ela mantidos; e 9 Interrupcdes devidas aos efeitos da cintilagdo ionosférica ou de interfer€ncia solar nos circuitos via satélite. Caso a RTM nao atenda ao indice de disponibilidade previsto acima, ficara obrigada ao reembolso de uma fragdo do valor mensal do(s) circuito(s) afetado(s), na proporgao do tempo de interrupcao, a partir do nao cumprimento da disponibilidade acordada. Independentemente das penalidades previstas neste item, o valor a ser pago pela RTM referente ao reembolso ficara limitado a 10% (dez por cento) do valor da mensalidade do(s) usuario(s) afetado(s). 9. Disposigées Gerais Qualquer condigao nao contida nesta Proposta devera ser objeto de andlise, para posterior informacao. A Contratante, desde ja, se declara ciente de que o nao atendimento aos dois requisitos solicitados nas letras "a" e "b", abaixo, ensejara o direito imediato da RTM de proceder a cobranca sem a ativagao do servico, considerando-o, para todos os efeitos, comercialmente ativado. a. Entrega dos Anexos devidamente assinados; e b. Requisitos técnicos e operacionais sob sua responsabilidade necessarios a ativacao do servico, ao término do prazo determinado, conforme solicitado pela RTM, e acrescido de um prazo adicional maximo de 5 (cinco) dias, contados da disponibilizagéo do acesso. A efetiva contratagéo do servigo sera considerada quando dos Anexos, devidamente assinados pelo(s) responsavel(is) legal(is) da instituicgado. Caso a RTM nao atenda ao indice de disponibilidade previsto acima, ficara obrigada ao reembolso de uma fragdo do valor mensal do(s) circuito(s) afetado(s) na proporgdo do tempo de interrupg¢do, a partir do ndo cumprimento da disponibilidade acordada. Independentemente das penalidades previstas neste item, o valor a ser pago pela RTM referente ao reembolso ficara limitado a 10% (dez por cento) do valor da mensalidade do(s) usuario(s) afetado(s). Em caso de visita de técnicos da RTM, previamente agendadas, para ativacdo, alteragéo de versdo ou qualquer outro servicgo nao efetivado ou concluido completamente em fungdo de problemas atribuidos ao usuario, a CONTRATANTE devera reembolsar 4 RTM na exata proporcado das despesas, ocorridas mediante comprovantes, e das visitas posteriores que sejam necessdarias para acertar os problemas ou completar alteragées. A Proposta e os Anexos devem ser preenchidos e assinados em duas vias originais. Uma via ficara com a RTM ea outra com a instituicdo. Rubricar todas as paginas, especificar a data e assinar no campo apropriado da Proposta, Anexo "empresa" e "testemunha", respeitando as condigées estipuladas no Estatuto/Contrato Social para a pratica de atos desta natureza.').
source_page('doc_ocs_042_2025',47,'Docusign Envelope ID: 9C32F970-5692-49C8-BFF6-886B665C661B O hub integrador do mercado financeiro E obrigatorio o envio, junto com as vias dos Anexos, de uma cépia autenticada da documentacao societaria da empresa (Contrato Social ou Estatuto Social) que comprove os poderes especificos de quem assina, ou outorga os poderes para assinatura a um procurador, sendo necessaria, neste caso, a procuracdéo especifica. As assinaturas devem, obrigatoriamente, ser feitas por pessoas com poderes especificos para fazé-las em nome da instituigdéo, bem como deverdo vir acompanhadas do carimbo identificador desta. Vale ressaltar, ainda, que as obrigatoriedades acima destacadas sdéo complementares entre si; e 0 nado atendimento a essas condigdes impede o fluxo da prestagdo do servico, por nado estarem de acordo com as normas legais para prestagdo de servico, podendo gerar problemas para ambas as partes. Independentemente da escolha inicial da descrita, a conexdo podera ser expandida mediante a assinatura de novo Anexo. 9.1, Cancelamento Caso o cliente cancele os servicgos contratados antes da ativagdo dos mesmos, ficara obrigado a ressarcir a RTM o valor integral de 1 (uma) mensalidade, tendo em vista as despesas incorridas para a prestacdo dos servicos ou, quando for o caso, para a prestacdo daquele circuito especificamente cancelado. 10. Validade da Proposta A validade das condicgdes comerciais contidas nesta Proposta é de 15 dias corridos. Este prazo é contado entre a data em que esta for enviada ao cliente e a data na qual o consequente contrato for assinado. Apéos este periodo, as condicdes comerciais teraéo que ser revalidadas. Para obter mais esclarecimentos, favor entrar em contato com Eliane Brito de Sa (eliane.sa@rtm.net.br), pelo telefone (21) 97616-2408 e/ou (21)2102-6770. Atenciosamente, ‘Assinado por: Koraldo Moura 5F43D65829434BF. nRonaigo Moura Diretor Comercial e de Produtos De acordo, / / . BANCO NACIONAL DE DESENVOLVIMENTO ECONOMICO E SOCIAL: Nome/cargo:').
source_page('doc_ocs_042_2025',48,'Anexo Ill - Matriz de Risco MATRIZ DE RISCO Tabela 7- Matriz de risco Categoria do a Ani Medidas Alocagao Risco [SSA HELE Conseeende Mitigadoras do Risco Atraso na troca Atraso na | de we execugao do | equipamentos eugene na objeto contratual | e degradacao ceowagee na | Contratada por culpa da na_ prestagao contratual Contratada. de servigo de . tecnologia. Fatos retardadores ou impeditivos da frase na troca execugao do . Pa equipamentos : Contrato prdprios = Planejamento do risco ordinario | © degradagao empresarial. Contratada da atividade | "@ prestagao . de servigo de empresarial ou da . = tecnologia. execugao. Atraso na troca | Cumprimento Atraso na | de pelo BNDES execugao do | equipamentos das _ atividades Fiiges objeto contratual | e degradagdo | necessarias a | BNDES Atinente Ao | Po culpa do | na_ prestagao | regular BNDES de servigo de | execucao Trent eka tecnologia contratual Execugao gia. - Fatos retardadores ou impeditivos da execugao do Contrato que nao estejam na sua alea ordinaria, tais como fatos do principe, caso fortuito ou de forga Aumento do P custo do | Revisao de major, bem como 0 produto e/oudo | prego. BNDES determinado pelo Servico. BNDES, que comprovadamente repercuta no prego contratado, observada a disciplina contratual. 48').
source_page('doc_ocs_042_2025',49,'Alteracao de enquadramento tributario, em razao do resultado ou de mudan¢a da atividade Aumento ou diminuigao do Planejamento cone pers neta lucro da | tributario. Contratada Contratada na Contratada. avaliagao da hipdtese de incidéncia tributaria. Instrumentos Variagao da taxa cute So financeiros de cambio produto e/ou do ae ee Contratada servigo. (hedge). Elevagao dos custos operacionais para o desenvolvimento isos ee) on re nen Atividade ark e@ para a Aumento do Empresarial execugao p do custo do | Reajuste anual BNDES objeto em produto e/ou do de prego. particular, tais go. como aumento de prego de insumos, prestadores de servigo e mao de obra. Elevagao dos custos operacionais definidos na linha anterior, quando superior ao indice . de reajuste Aumento do Planejamento Contratada previsto na custo do | empresarial. Clausula de produto e/ou do Equilibrio go. Econémico- Financeiro do Contrato. Responsabilizagaéo | Geracgao de | Ressarcimento, do BNDES por | custos pela Riscos verbas trabalhistas | trabalhistas Contratada, ou Trabalhista e | e previdenciarias | e/ou retengao de | Contratada Previdenciario dos __profissionais da Contratada alocados na previdenciarios para o BNDES, além de pagamento e compensac¢ao com valores a 49').
source_page('doc_ocs_042_2025',50,'execugao do objeto contratual. eventuais honorarios advocaticios, multas e verbas sucumbenciais. esta devidos, da quantia despendida pelo BNDES. Risco Tributario e Fiscal (nao tributario). Responsabilizagao do BNDES por recolhimento indevido em valor menor ou maior que o necessario, ou ainda de auséncia de recolhimento, quando —_ devido, sem que haja culpa do BNDES. Débito ou crédito tributario ou fiscal (nao tributario). Ressarcimento, pela Contratada, ou retencgao de pagamento e compensagao com valores a esta devidos, da quantia despendida pelo BNDES. Contratada 50').
source_page('doc_ocs_042_2025',51,'ANEXO IV - TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS PARA CONTRATOS ADMINISTRATIVOS RTM - REDE DE TELECOMUNICACOES PARA O MERCADO LTDA, por intermédio de seu representante legal, doravante designado simplesmente RESPONSAVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a nao divulgar sem autorizac4o quaisquer informacées de propriedade do Banco Nacional de Desenvolvimento Econémico e Social - BNDES e de suas Subsididrias BNDES Participagdes S.A. - BNDESPAR e Agéncia Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cléusulas e condic6es: CLAUSULA PRIMEIRA O RESPONSAVEL reconhece que, em razdo da sua prestagao de servicos 4s EMPRESAS DO SISTEMA BNDES - Contrato OCS n° 042/2025, estabelece contato com informacées privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indtistria ou de negécio. Estas informacgdes devem ser tratadas confidencialmente sob qualquer condigéo e nao podem ser divulgadas a terceiros nao autorizados, af se incluindo os préprios empregados das EMPRESAS DO SISTEMA BNDES ec do RESPONSAVEL, sem a expressa e escrita autorizagao do representante legal signatario do Contrato ora referido. CLAUSULA SEGUNDA As informagdes a serem tratadas confidencialmente sao aquelas assim consideradas no Ambito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, nfo sio ou nao deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentacées com informagées sigilosas ou confidenciais a que venha a ter acesso; 51').
source_page('doc_ocs_042_2025',52,'II. Documentos relativos a estratégias econémicas, financeiras, de investimentos, de captagdes de recursos, de marketing, de clientes e respectivas informagées, armazenadas sob qualquer forma, inclusive informatizadas; Ill. Metodologias e ferramentas de desenvolvimento de produtos e servigos elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informag6es de natureza operacional, financeira, administrativa, contabil e juridica; V. Documentos e informagées utilizados na execugao dos servigos do contrato OCS n° 042/2025. CLAUSULA TERCEIRA O RESPONSAVEL reconhece que as referéncias dos incisos I a V da Clausula Segunda deste Termo sfo meramente exemplificativas, e que outras hipdéteses de confidencialidade que ja existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Paragrafo Unico Em caso de dtivida acerca da natureza confidencial de determinada informag4o, o RESPONSAVEL deverd manté-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatario do Contrato OCS n° 042/2025, a tratd-la diferentemente. Em hipdtese alguma a auséncia de manifestagéo expressa das EMPRESAS DO SISTEMA BNDES podera ser interpretada como liberagao de qualquer dos compromissos ora assumidos. CLAUSULA QUARTA O RESPONSAVEL tecolher4, ao término do Contrato OCS n° 042/2025, para imediata devolugio as EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de servico seja de fornecedores, com vinculo empregaticio ou eventual com o RESPONSAVEL, assumindo 0 compromisso de n4o utilizar qualquer informacao sigilosa 52').
source_page('doc_ocs_042_2025',53,'ou confidencial, dado pessoal a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Paragrafo Unico O RESPONSAVEL determinara a todos os seus empregados, prepostos e prestadores de servi¢o que estejam, direta ou indiretamente, envolvidos com a prestagdo de servicos objeto do Contrato OCS n° 042/2025, a observancia do presente Termo, adotando todas as precaugdes e medidas para que as obrigac6es oriundas do presente instrumento sejam efetivamente observadas. CLAUSULA QUINTA O RESPONSAVEL obriga-se a informar imediatamente 4s EMPRESAS DO SISTEMA BNDES qualquer violagao das regras de sigilo ora estabelecidas que tenha ocorrido por sua ac4o ou omissao, independentemente da existéncia de dolo, bem como de seus empregados, prepostos e prestadores de servigo. CLAUSULA SEXTA O RESPONSAVEL obriga-se a tratar os dados pessoais que tiver acesso em razdo de seu relacionamento com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situacdes previstas no art. 7° ou 11 da LGPD, observando a Politica Corporativa de Protecao de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Seguranga da Informacao do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como 0 seguinte: a) Os dados pessoais sensiveis s6 poderéo ser compartilhados com terceiros nas hipoteses previstas na legislago de protec4o de dados pessoais, quando houver, por exemplo, 0 consentimento especifico do titular de dados pessoais, quando necessdrio ao cumprimento de obrigagao legal ou regulatdria, 4 execucio de politica publica, ao exercicio regular de direito e para garantia da prevencdo a fraude e da seguranga do titular de dados pessoais. a.1) Sao entendidos como dados pessoais sensiveis, nos termos do inciso III do artigo 7° da LGPD, os dados pessoais sobre origem racial ou étnica, convicgado 53').
source_page('doc_ocs_042_2025',54,'religiosa, opiniao politica, filiagdo a sindicato ou a organizacao de carater religioso, filosdfico ou politico, dado referente 4 satide ou a vida sexual, dado genético ou biométrico; e b) O RESPONSAVEL deve comunicar, sem prejuizo de tomar outras medidas indicadas na PCSI, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razio da assinatura deste Termo, inclusive sobre 0 vazamento de dados pessoais. CLAUSULA SETIMA O descumprimento de quaisquer das clausulas do presente Termo acarretara responsabilizagaéo civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violagado, bem como do RESPONSAVEL, no que for cabivel. CLAUSULA OITAVA As obrigagGes a que alude este instrumento perdurarao inclusive apés a cessacdo do vinculo contratual entre 0 RESPONSAVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informacGes presentes e futuras. CLAUSULA NONA O RESPONSAVEL se compromete no Ambito do Contrato objeto do presente Termo, a apresentar 4s EMPRESAS DO BNDES declaragao individual de adesao e aceitagao das clausulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os servigos especificados no Contrato OCS n° 042/2025. DE ACORDO, RESPONSAVEL 54').
source_page('doc_ocs_042_2025',55,'ANEXO V - TERMO DE _- CONFIDENCIALIDADE- E TRATAMENTO DE DADOS PESSOAIS PARA PROFISSIONAIS TERCEIRIZADOS (identificagdo — Nome e CPF) doravante designado simplesmente RESPONSAVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a nao divulgar sem autorizagio quaisquer informagdes de propriedade do Banco Nacional de Desenvolvimento Econémico e Social - BNDES e de suas Subsididrias BNDES Participacgdes S.A. - BNDESPAR e Agéncia Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes clausulas e condicdes: CLAUSULA PRIMEIRA O RESPONSAVEL reconhece que, em razio da sua prestagio de servicos as EMPRESAS DO SISTEMA BNDES - Contrato OCS n° 042/2025, estabelece contato com informagées privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indtistria ou de negécio. Estas informagdes devem ser tratadas confidencialmente sob qualquer condigéo e nfo podem ser divulgadas a terceiros nao autorizados, af se incluindo os prdéprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSAVEL, sem a expressa e escrita autorizagao do representante legal signatario do Contrato ora referido. CLAUSULA SEGUNDA As informagées a serem tratadas confidencialmente sfo aquelas assim consideradas no Aambito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, nio so ou nao deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentagdes com informagées sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste servigo as EMPRESAS DO SISTEMA BNDES; 55').
source_page('doc_ocs_042_2025',56,'II. Documentos relativos a estratégias econdémicas, financeiras, de investimentos, de captagdes de recursos, de marketing, de clientes e respectivas informagGes, armazenadas sob qualquer forma, inclusive informatizadas; Ill. Metodologias e ferramentas de desenvolvimento de produtos e servigos elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informagées de natureza operacional, financeira, administrativa, contabil e juridica; V. Documentos e informagées utilizados na execucio dos servicgos do contrato OCS n° 042/2025. CLAUSULA TERCEIRA O RESPONSAVEL reconhece que as referéncias dos incisos I a V da Clausula Segunda deste Termo séo meramente exemplificativas, e que outras hipdteses de confidencialidade que ja existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Paragrafo Unico Em caso de dtivida acerca da natureza confidencial de determinada informagido, o RESPONSAVEL deveré manté-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatario do Contrato OCS n° 042/2025, a trata-la diferentemente. Em hipdtese alguma a auséncia de manifestacio expressa das EMPRESAS DO SISTEMA BNDES podera ser interpretada como liberag4o de qualquer dos compromissos ora assumidos. CLAUSULA QUARTA O RESPONSAVEL recolhera, ao término do Contrato OCS n° 042/2025, para imediata devolugéo 4s EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo 0 compromisso 56').
source_page('doc_ocs_042_2025',57,'de nao utilizar qualquer informagio sigilosa ou confidencial e dados pessoais a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Paragrafo Unico O RESPONSAVEL adotaré todas as precaucGdes e medidas para que as obrigacdes oriundas do presente instrumento sejam efetivamente observadas. CLAUSULA QUINTA O RESPONSAVEL obriga-se a informar imediatamente 4s EMPRESAS DO SISTEMA BNDES qualquer violagio das regras de sigilo ora estabelecidas que tenha ocorrido por sua ag4o ou omissdo, independentemente da existéncia de dolo. CLAUSULA SEXTA O RESPONSAVEL obriga-se a tratar os dados pessoais a que tiver acesso em raziio do Contrato OCS n° 042/2025, com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situagdes previstas no art. 7° ou 11 da LGPD, observando a Politica Corporativa de Protecfo de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurancga da Informa¢ao do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como 0 seguinte: a) Os dados pessoais sensiveis s6 poderao ser compartilhados com terceiros nas hipdteses previstas na legislagdo de protegdo de dados pessoais, quando houver, por exemplo, 0 consentimento especifico do titular de dados pessoais, quando necessdrio ao cumprimento de obrigacg4o legal ou regulatéria, 4 execugio de politica publica, ao exercicio regular de direito e para garantia da prevencao a fraude e da seguranga do titular de dados pessoais. a.1) Sio entendidos como dados pessoais sensiveis, nos termos do inciso III do artigo 7° da LGPD, os dados pessoais sobre origem racial ou étnica, conviccdo religiosa, opinido politica, filiagdo a sindicato ou a organizagio de cardter religioso, filosdfico ou politico, dado referente 4 satide ou 4 vida sexual, dado genético ou biométrico; e 57').
source_page('doc_ocs_042_2025',58,'b) O RESPONSAVEL deve comunicar, sem prejuizo de tomar outras medidas indicadas na PCSI, as EMPRESAS DO SISTEMA BNDES, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razio da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. CLAUSULA SETIMA O descumprimento de quaisquer das clausulas do presente Termo acarretara responsabilizacao civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violag¢io. CLAUSULA OITAVA As obrigagGes a que alude este instrumento perdurarao inclusive apds a cessagaéo da prestacao de servicos objeto do Contrato OCS n° 042/2025, e abrangem as informagées presentes e futuras. DE ACORDO, Rio de Janeiro, de de 20 RESPONSAVEL 58').
source_page('doc_ocs_042_2025',59,'Lista de Assinaturas Assinado por: JOSEANE LIMA DA SILVA, 072.***.***—"*, assinado em: 14/02/2025 Papel: Testemunha Assinado por: RONALDO CESAR DE MOURA, 139.***.***-**, assinado em: 14/02/2025 Papel: Representante Legal da Empresa ‘Assinado por: MARCELO HENRIQUES DE CASTRO, 871.***.*****, assinado em: 18/02/2025 Papel: Representante Legal da Empresa Assinado por: EMMANUEL COUTO SILVA, 013.***.**-"*, assinado em: 18/02/2025 Fungo: Coordenador de Servico Papel: Testemunha Assinado por: DIOGO MORENO PEREIRA GOMES, 092.***.***-**, assinado em: 19/02/2025 Fungao: Chefe de Departamento Papel: Chefe de Departamento BNDES ‘Assinado por: FERNANDO PASSERI LAVRADO, 004.***,*****, assinado em: 20/02/2025 Fungo: Superintendente Papel: Superintendente BNDES Sistema SMD / Tramite: 163459').
source_page_extraction_method('doc_ocs_042_2025',1,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_042_2025',2,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_042_2025',3,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_042_2025',4,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_042_2025',5,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_042_2025',6,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_042_2025',7,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_042_2025',8,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_042_2025',9,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_042_2025',10,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_042_2025',11,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_042_2025',12,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_042_2025',13,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_042_2025',14,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_042_2025',15,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_042_2025',16,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_042_2025',17,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_042_2025',18,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_042_2025',19,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_042_2025',20,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_042_2025',21,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_042_2025',22,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_042_2025',23,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_042_2025',24,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_042_2025',25,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_042_2025',26,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_042_2025',27,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_042_2025',28,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_042_2025',29,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_042_2025',30,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_042_2025',31,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_042_2025',32,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_042_2025',33,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_042_2025',34,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_042_2025',35,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_042_2025',36,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_042_2025',37,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_042_2025',38,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_042_2025',39,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_042_2025',40,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_042_2025',41,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_042_2025',42,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_042_2025',43,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_042_2025',44,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_042_2025',45,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_042_2025',46,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_042_2025',47,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_042_2025',48,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_042_2025',49,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_042_2025',50,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_042_2025',51,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_042_2025',52,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_042_2025',53,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_042_2025',54,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_042_2025',55,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_042_2025',56,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_042_2025',57,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_042_2025',58,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_042_2025',59,'ocr_english_language_model_portuguese_document').
instance_of('contrato_ocs_042_2025','legal_service_agreement').
instance_of('c042_2025_provider','agent').
instance_of('c042_2025_customer','agent').
contract('contrato_ocs_042_2025').
plays_role('c042_2025_provider','hired_service_provider_role','contrato_ocs_042_2025').
plays_role('c042_2025_customer','service_customer_role','contrato_ocs_042_2025').
contract_metadata('contrato_ocs_042_2025','numero_ocs','042/2025').
contract_metadata_source('contrato_ocs_042_2025','numero_ocs','doc_ocs_042_2025',1).
contract_metadata('contrato_ocs_042_2025','numero_sap','4400006288').
contract_metadata_source('contrato_ocs_042_2025','numero_sap','doc_ocs_042_2025',1).
contract_metadata('contrato_ocs_042_2025','contratado','RTM - REDE DE TELECOMUNICAÇÕES PARA O MERCADO LTDA').
contract_metadata_source('contrato_ocs_042_2025','contratado','doc_ocs_042_2025',1).
contract_metadata('contrato_ocs_042_2025','contratante','BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES').
contract_metadata_source('contrato_ocs_042_2025','contratante','doc_ocs_042_2025',1).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00001','Preambulo','Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3').
clause_of('c042_2025_main_00001','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',1,'Preambulo','Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3').
contract_source_location('doc_ocs_042_2025',1,pages([1])).
contract_provenance('c042_2025_main_00001','doc_ocs_042_2025',paragraphs([1])).
contract_provenance_page('c042_2025_main_00001','doc_ocs_042_2025',pages([1])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00002','Preambulo','CONTRATO OCS N? 042/2025 CONTRATO SAP N? 4400006288').
clause_of('c042_2025_main_00002','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',2,'Preambulo','CONTRATO OCS N? 042/2025 CONTRATO SAP N? 4400006288').
contract_source_location('doc_ocs_042_2025',2,pages([1])).
contract_provenance('c042_2025_main_00002','doc_ocs_042_2025',paragraphs([2])).
contract_provenance_page('c042_2025_main_00002','doc_ocs_042_2025',pages([1])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00003','Preambulo','CONTRATO DE PRESTACAO DE SERVIGOS QUE ENTRE SI CELEBRAM fe) BANCO NACIONAL DE DESENVOLVIMENTO ECONOMICO E SOCIAL — BNDES E RTM - REDE DE TELECOMUNICAGOES PARA fe) MERCADO LTDA, NA FORMA ABAIXO:').
clause_of('c042_2025_main_00003','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',3,'Preambulo','CONTRATO DE PRESTACAO DE SERVIGOS QUE ENTRE SI CELEBRAM fe) BANCO NACIONAL DE DESENVOLVIMENTO ECONOMICO E SOCIAL — BNDES E RTM - REDE DE TELECOMUNICAGOES PARA fe) MERCADO LTDA, NA FORMA ABAIXO:').
contract_source_location('doc_ocs_042_2025',3,pages([1])).
contract_provenance('c042_2025_main_00003','doc_ocs_042_2025',paragraphs([3])).
contract_provenance_page('c042_2025_main_00003','doc_ocs_042_2025',pages([1])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00004','Preambulo','© BANCO NACIONAL DE DESENVOLVIMENTO ECONOMICO E SOCIAL - BNDES, empresa publica federal, com sede em Brasilia - DF e servigos no Rio de Janeiro — RJ, na Av. Republica do Chile, n° 100, CEP n° 20.031-917, inscrito no Cadastro Nacional de Pessoas Juridicas sob 0 n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e RTM — REDE DE TELECOMUNICAGOES PARA O MERCADO LTDA., com sede na Rua Libero Badaré, n° 377, 112 e 22° andares, Centro, Sao Paulo - SP, CEP n° 01009-000, inscrito no Cadastro nacional de Pessoas Juridicas sob o n° 03.341541/0001-71 e filial na Avenida Republica do Chile 230, 12° andar, Centro - RJ, CEP n° 20031-170, inscrito no Cadastro nacional de Pessoas Juridicas sob o n® 03.341.541/0002-52, doravante denominado simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento de Inexigibilidade de Licitagao n° 007/2025, com fundamento no artigo 30, da Lei n° 13.303/2016, autorizado em 20/12/2024, por intermédio da IP ATI/DESET n° 020/2024, de 03/12/2024, conforme previsao orgamentaria sob rubrica n° 3102200020, centro de custo n* BN30005000 ATI/DESET, observado o disposto na Lei n° 13.303/2016 e no Regulamento Licitag6es e Contratos do Sistema BNDES, tém, entre si, justo e contratado o que se contém nas Clausulas seguintes:').
clause_of('c042_2025_main_00004','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',4,'Preambulo','© BANCO NACIONAL DE DESENVOLVIMENTO ECONOMICO E SOCIAL - BNDES, empresa publica federal, com sede em Brasilia - DF e servigos no Rio de Janeiro — RJ, na Av. Republica do Chile, n° 100, CEP n° 20.031-917, inscrito no Cadastro Nacional de Pessoas Juridicas sob 0 n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e RTM — REDE DE TELECOMUNICAGOES PARA O MERCADO LTDA., com sede na Rua Libero Badaré, n° 377, 112 e 22° andares, Centro, Sao Paulo - SP, CEP n° 01009-000, inscrito no Cadastro nacional de Pessoas Juridicas sob o n° 03.341541/0001-71 e filial na Avenida Republica do Chile 230, 12° andar, Centro - RJ, CEP n° 20031-170, inscrito no Cadastro nacional de Pessoas Juridicas sob o n® 03.341.541/0002-52, doravante denominado simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento de Inexigibilidade de Licitagao n° 007/2025, com fundamento no artigo 30, da Lei n° 13.303/2016, autorizado em 20/12/2024, por intermédio da IP ATI/DESET n° 020/2024, de 03/12/2024, conforme previsao orgamentaria sob rubrica n° 3102200020, centro de custo n* BN30005000 ATI/DESET, observado o disposto na Lei n° 13.303/2016 e no Regulamento Licitag6es e Contratos do Sistema BNDES, tém, entre si, justo e contratado o que se contém nas Clausulas seguintes:').
contract_source_location('doc_ocs_042_2025',4,pages([1])).
contract_provenance('c042_2025_main_00004','doc_ocs_042_2025',paragraphs([4])).
contract_provenance_page('c042_2025_main_00004','doc_ocs_042_2025',pages([1])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00005','CLAUSULA PRIMEIRA - OBJETO','O presente Contrato tem por objeto a prestagao de servico de acesso a Rede Financeira RTM (FinancialNet) por meio de 2 (dois) enlaces, sendo um enlace primario e outro de contingéncia, para acesso aos provedores ANBIMA, B3, CETIP e SELIC, além do servigo de remanejamento e suporte e gerenciamento para os citados links, conforme especificagdes constantes do Projeto Basico e da Proposta apresentada pela CONTRATADA, respectivamente, Anexos I e Il deste Contrato.').
clause_of('c042_2025_main_00005','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',5,'CLAUSULA PRIMEIRA - OBJETO','O presente Contrato tem por objeto a prestagao de servico de acesso a Rede Financeira RTM (FinancialNet) por meio de 2 (dois) enlaces, sendo um enlace primario e outro de contingéncia, para acesso aos provedores ANBIMA, B3, CETIP e SELIC, além do servigo de remanejamento e suporte e gerenciamento para os citados links, conforme especificagdes constantes do Projeto Basico e da Proposta apresentada pela CONTRATADA, respectivamente, Anexos I e Il deste Contrato.').
contract_source_location('doc_ocs_042_2025',5,pages([1])).
contract_provenance('c042_2025_main_00005','doc_ocs_042_2025',paragraphs([5])).
contract_provenance_page('c042_2025_main_00005','doc_ocs_042_2025',pages([1])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00006','CLAUSULA PRIMEIRA - OBJETO','Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3').
clause_of('c042_2025_main_00006','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',6,'CLAUSULA PRIMEIRA - OBJETO','Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3').
contract_source_location('doc_ocs_042_2025',6,pages([2])).
contract_provenance('c042_2025_main_00006','doc_ocs_042_2025',paragraphs([6])).
contract_provenance_page('c042_2025_main_00006','doc_ocs_042_2025',pages([2])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00007','CLAUSULA SEGUNDA - VIGENCIA','O presente Contrato tera duragdo de 5 (cinco) anos, a partir de 27/02/2025.').
clause_of('c042_2025_main_00007','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',7,'CLAUSULA SEGUNDA - VIGENCIA','O presente Contrato tera duragdo de 5 (cinco) anos, a partir de 27/02/2025.').
contract_source_location('doc_ocs_042_2025',7,pages([2])).
contract_provenance('c042_2025_main_00007','doc_ocs_042_2025',paragraphs([7])).
contract_provenance_page('c042_2025_main_00007','doc_ocs_042_2025',pages([2])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00008','CLAUSULA TERCEIRA — LOCAL, PRAZO E CONDIGOES DE EXECUGAO DO','OBJETO').
clause_of('c042_2025_main_00008','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',8,'CLAUSULA TERCEIRA — LOCAL, PRAZO E CONDIGOES DE EXECUGAO DO','OBJETO').
contract_source_location('doc_ocs_042_2025',8,pages([2])).
contract_provenance('c042_2025_main_00008','doc_ocs_042_2025',paragraphs([8])).
contract_provenance_page('c042_2025_main_00008','doc_ocs_042_2025',pages([2])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00009','CLAUSULA TERCEIRA — LOCAL, PRAZO E CONDIGOES DE EXECUGAO DO','A execugao do objeto contratado respeitara as especificagdes constantes do Projeto Basico (Anexo | deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos | e Il deste Contrato.').
clause_of('c042_2025_main_00009','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',9,'CLAUSULA TERCEIRA — LOCAL, PRAZO E CONDIGOES DE EXECUGAO DO','A execugao do objeto contratado respeitara as especificagdes constantes do Projeto Basico (Anexo | deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos | e Il deste Contrato.').
contract_source_location('doc_ocs_042_2025',9,pages([2])).
contract_provenance('c042_2025_main_00009','doc_ocs_042_2025',paragraphs([9])).
contract_provenance_page('c042_2025_main_00009','doc_ocs_042_2025',pages([2])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00010','CLAUSULA QUARTA - NiVEIS DE SERVICO','Os servigos contratados deverao ser executados de acordo com os padrées de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os niveis de servigo descritos no Anexo | (Projeto Basico) deste Contrato.').
clause_of('c042_2025_main_00010','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',10,'CLAUSULA QUARTA - NiVEIS DE SERVICO','Os servigos contratados deverao ser executados de acordo com os padrées de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os niveis de servigo descritos no Anexo | (Projeto Basico) deste Contrato.').
contract_source_location('doc_ocs_042_2025',10,pages([2])).
contract_provenance('c042_2025_main_00010','doc_ocs_042_2025',paragraphs([10])).
contract_provenance_page('c042_2025_main_00010','doc_ocs_042_2025',pages([2])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00011','CLAUSULA QUARTA - NiVEIS DE SERVICO','Paragrafo Unico').
clause_of('c042_2025_main_00011','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',11,'CLAUSULA QUARTA - NiVEIS DE SERVICO','Paragrafo Unico').
contract_source_location('doc_ocs_042_2025',11,pages([2])).
contract_provenance('c042_2025_main_00011','doc_ocs_042_2025',paragraphs([11])).
contract_provenance_page('c042_2025_main_00011','doc_ocs_042_2025',pages([2])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00012','CLAUSULA QUARTA - NiVEIS DE SERVICO','O descumprimento dos niveis de servico acarretara a aplicagao dos indices de redugdo do prego previstos no Anexo | (Projeto Basico) deste Contrato, sem prejuizo da aplicagao das penalidades previstas neste Contrato, quando cabiveis.').
clause_of('c042_2025_main_00012','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',12,'CLAUSULA QUARTA - NiVEIS DE SERVICO','O descumprimento dos niveis de servico acarretara a aplicagao dos indices de redugdo do prego previstos no Anexo | (Projeto Basico) deste Contrato, sem prejuizo da aplicagao das penalidades previstas neste Contrato, quando cabiveis.').
contract_source_location('doc_ocs_042_2025',12,pages([2])).
contract_provenance('c042_2025_main_00012','doc_ocs_042_2025',paragraphs([12])).
contract_provenance_page('c042_2025_main_00012','doc_ocs_042_2025',pages([2])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00013','CLAUSULA QUINTA — RECEBIMENTO DO OBJETO','O BNDES efetuara 0 recebimento do objeto, através do Gestor do Contrato, com o apoio do Fiscal do Contrato, mencionado na Clausula de Obrigagdes do BNDES deste Contrato, observado o disposto no Projeto Basico (Anexo | deste Contrato).').
clause_of('c042_2025_main_00013','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',13,'CLAUSULA QUINTA — RECEBIMENTO DO OBJETO','O BNDES efetuara 0 recebimento do objeto, através do Gestor do Contrato, com o apoio do Fiscal do Contrato, mencionado na Clausula de Obrigagdes do BNDES deste Contrato, observado o disposto no Projeto Basico (Anexo | deste Contrato).').
contract_source_location('doc_ocs_042_2025',13,pages([2])).
contract_provenance('c042_2025_main_00013','doc_ocs_042_2025',paragraphs([13])).
contract_provenance_page('c042_2025_main_00013','doc_ocs_042_2025',pages([2])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00014','CLAUSULA SEXTA - PREGO','O BNDES pagara ao CONTRATADO, pela execugao do objeto contratado, o valor de até R$ 664.705,60 (seiscentos e sessenta e quatro mil, setecentos e cinco reais e sessenta centavos), conforme proposta apresentada (Anexo II deste Contrato), observado 0 disposto na Clausula de Pagamento deste Instrumento.').
clause_of('c042_2025_main_00014','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',14,'CLAUSULA SEXTA - PREGO','O BNDES pagara ao CONTRATADO, pela execugao do objeto contratado, o valor de até R$ 664.705,60 (seiscentos e sessenta e quatro mil, setecentos e cinco reais e sessenta centavos), conforme proposta apresentada (Anexo II deste Contrato), observado 0 disposto na Clausula de Pagamento deste Instrumento.').
contract_source_location('doc_ocs_042_2025',14,pages([2])).
contract_provenance('c042_2025_main_00014','doc_ocs_042_2025',paragraphs([14])).
contract_provenance_page('c042_2025_main_00014','doc_ocs_042_2025',pages([2])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00015','CLAUSULA SEXTA - PREGO','Paragrafo Primeiro').
clause_of('c042_2025_main_00015','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',15,'CLAUSULA SEXTA - PREGO','Paragrafo Primeiro').
contract_source_location('doc_ocs_042_2025',15,pages([2])).
contract_provenance('c042_2025_main_00015','doc_ocs_042_2025',paragraphs([15])).
contract_provenance_page('c042_2025_main_00015','doc_ocs_042_2025',pages([2])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00016','CLAUSULA SEXTA - PREGO','No valor ajustado no caput desta Clausula estao incluidos todos os insumos, encargos trabalhistas e tributos, inclusive contribuig6es fiscais e parafiscais, bem como quaisquer outras despesas necessarias a execugao deste Contrato.').
clause_of('c042_2025_main_00016','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',16,'CLAUSULA SEXTA - PREGO','No valor ajustado no caput desta Clausula estao incluidos todos os insumos, encargos trabalhistas e tributos, inclusive contribuig6es fiscais e parafiscais, bem como quaisquer outras despesas necessarias a execugao deste Contrato.').
contract_source_location('doc_ocs_042_2025',16,pages([2])).
contract_provenance('c042_2025_main_00016','doc_ocs_042_2025',paragraphs([16])).
contract_provenance_page('c042_2025_main_00016','doc_ocs_042_2025',pages([2])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00017','CLAUSULA SEXTA - PREGO','Paragrafo Segundo Caso o BNDES nao demande o total do objeto previsto neste Contrato, nao sera devida indenizagao ao CONTRATADO.').
clause_of('c042_2025_main_00017','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',17,'CLAUSULA SEXTA - PREGO','Paragrafo Segundo Caso o BNDES nao demande o total do objeto previsto neste Contrato, nao sera devida indenizagao ao CONTRATADO.').
contract_source_location('doc_ocs_042_2025',17,pages([2])).
contract_provenance('c042_2025_main_00017','doc_ocs_042_2025',paragraphs([17])).
contract_provenance_page('c042_2025_main_00017','doc_ocs_042_2025',pages([2])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00018','CLAUSULA SEXTA - PREGO','Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3').
clause_of('c042_2025_main_00018','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',18,'CLAUSULA SEXTA - PREGO','Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3').
contract_source_location('doc_ocs_042_2025',18,pages([3])).
contract_provenance('c042_2025_main_00018','doc_ocs_042_2025',paragraphs([18])).
contract_provenance_page('c042_2025_main_00018','doc_ocs_042_2025',pages([3])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00019','CLAUSULA SETIMA - PAGAMENTO','O BNDES efetuara o pagamento referente ao objeto deste Contrato, mensalmente, por meio de boleto bancario, em até 10 (dez) dias Uteis a contar da data de apresentagao do documento fiscal ou equivalente legal (como nota fiscal, fatura, recibo de pagamento a aut6énomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigagdes contratuais assumidas pela CONTRATADA, observado o disposto no Projeto Basico (Anexo | deste Contrato) e na Proposta Comercial da Contratada (Anexo II deste Contrato).').
clause_of('c042_2025_main_00019','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',19,'CLAUSULA SETIMA - PAGAMENTO','O BNDES efetuara o pagamento referente ao objeto deste Contrato, mensalmente, por meio de boleto bancario, em até 10 (dez) dias Uteis a contar da data de apresentagao do documento fiscal ou equivalente legal (como nota fiscal, fatura, recibo de pagamento a aut6énomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigagdes contratuais assumidas pela CONTRATADA, observado o disposto no Projeto Basico (Anexo | deste Contrato) e na Proposta Comercial da Contratada (Anexo II deste Contrato).').
contract_source_location('doc_ocs_042_2025',19,pages([3])).
contract_provenance('c042_2025_main_00019','doc_ocs_042_2025',paragraphs([19])).
contract_provenance_page('c042_2025_main_00019','doc_ocs_042_2025',pages([3])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00020','CLAUSULA SETIMA - PAGAMENTO','Paragrafo Primeiro').
clause_of('c042_2025_main_00020','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',20,'CLAUSULA SETIMA - PAGAMENTO','Paragrafo Primeiro').
contract_source_location('doc_ocs_042_2025',20,pages([3])).
contract_provenance('c042_2025_main_00020','doc_ocs_042_2025',paragraphs([20])).
contract_provenance_page('c042_2025_main_00020','doc_ocs_042_2025',pages([3])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00021','CLAUSULA SETIMA - PAGAMENTO','O documento fiscal ou equivalente legal devera ser apresentado ao BNDES no més de sua emissao e até o dia 25 (vinte e cinco) do mesmo — ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislagao tributaria municipal incidente assim exigir — possibilitando o cumprimento, pelo BNDES, das obrigagées fiscais principais e acessdrias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal devera ser apresentado até o primeiro dia Util do més seguinte da prestagao do servigo/fornecimento do bem.').
clause_of('c042_2025_main_00021','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',21,'CLAUSULA SETIMA - PAGAMENTO','O documento fiscal ou equivalente legal devera ser apresentado ao BNDES no més de sua emissao e até o dia 25 (vinte e cinco) do mesmo — ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislagao tributaria municipal incidente assim exigir — possibilitando o cumprimento, pelo BNDES, das obrigagées fiscais principais e acessdrias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal devera ser apresentado até o primeiro dia Util do més seguinte da prestagao do servigo/fornecimento do bem.').
contract_source_location('doc_ocs_042_2025',21,pages([3])).
contract_provenance('c042_2025_main_00021','doc_ocs_042_2025',paragraphs([21])).
contract_provenance_page('c042_2025_main_00021','doc_ocs_042_2025',pages([3])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00022','CLAUSULA SETIMA - PAGAMENTO','Paragrafo Segundo').
clause_of('c042_2025_main_00022','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',22,'CLAUSULA SETIMA - PAGAMENTO','Paragrafo Segundo').
contract_source_location('doc_ocs_042_2025',22,pages([3])).
contract_provenance('c042_2025_main_00022','doc_ocs_042_2025',paragraphs([22])).
contract_provenance_page('c042_2025_main_00022','doc_ocs_042_2025',pages([3])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00023','CLAUSULA SETIMA - PAGAMENTO','A apresentagao do documento de cobranga fora do prazo previsto nesta clausula podera implicar em sua rejeigaéo e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributaria incidente pelo atraso.').
clause_of('c042_2025_main_00023','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',23,'CLAUSULA SETIMA - PAGAMENTO','A apresentagao do documento de cobranga fora do prazo previsto nesta clausula podera implicar em sua rejeigaéo e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributaria incidente pelo atraso.').
contract_source_location('doc_ocs_042_2025',23,pages([3])).
contract_provenance('c042_2025_main_00023','doc_ocs_042_2025',paragraphs([23])).
contract_provenance_page('c042_2025_main_00023','doc_ocs_042_2025',pages([3])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00024','CLAUSULA SETIMA - PAGAMENTO','Paragrafo Terceiro').
clause_of('c042_2025_main_00024','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',24,'CLAUSULA SETIMA - PAGAMENTO','Paragrafo Terceiro').
contract_source_location('doc_ocs_042_2025',24,pages([3])).
contract_provenance('c042_2025_main_00024','doc_ocs_042_2025',paragraphs([24])).
contract_provenance_page('c042_2025_main_00024','doc_ocs_042_2025',pages([3])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00025','CLAUSULA SETIMA - PAGAMENTO','O primeiro documento fiscal ou equivalente legal tera como objeto de cobranga o periodo compreendido entre o dia de inicio da prestagao dos servicos e o ultimo dia desse més, e os documentos fiscais ou equivalentes legais subsequentes terao como referéncia o periodo compreendido entre o primeiro e o ultimo dia de cada més. O ultimo documento fiscal ou equivalente legal, por seu turno, referir-se-a ao periodo compreendido entre o primeiro dia do Ultimo més da prestagao dos servicos e o Ultimo dia de servico prestado. Em todos os casos, o documento fiscal ou equivalente legal so podera ser emitido e apresentado ao BNDES apés a efetiva prestagao do servigo, respeitado o disposto no Paragrafo anterior.').
clause_of('c042_2025_main_00025','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',25,'CLAUSULA SETIMA - PAGAMENTO','O primeiro documento fiscal ou equivalente legal tera como objeto de cobranga o periodo compreendido entre o dia de inicio da prestagao dos servicos e o ultimo dia desse més, e os documentos fiscais ou equivalentes legais subsequentes terao como referéncia o periodo compreendido entre o primeiro e o ultimo dia de cada més. O ultimo documento fiscal ou equivalente legal, por seu turno, referir-se-a ao periodo compreendido entre o primeiro dia do Ultimo més da prestagao dos servicos e o Ultimo dia de servico prestado. Em todos os casos, o documento fiscal ou equivalente legal so podera ser emitido e apresentado ao BNDES apés a efetiva prestagao do servigo, respeitado o disposto no Paragrafo anterior.').
contract_source_location('doc_ocs_042_2025',25,pages([3])).
contract_provenance('c042_2025_main_00025','doc_ocs_042_2025',paragraphs([25])).
contract_provenance_page('c042_2025_main_00025','doc_ocs_042_2025',pages([3])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00026','CLAUSULA SETIMA - PAGAMENTO','Paragrafo Quarto').
clause_of('c042_2025_main_00026','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',26,'CLAUSULA SETIMA - PAGAMENTO','Paragrafo Quarto').
contract_source_location('doc_ocs_042_2025',26,pages([3])).
contract_provenance('c042_2025_main_00026','doc_ocs_042_2025',paragraphs([26])).
contract_provenance_page('c042_2025_main_00026','doc_ocs_042_2025',pages([3])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00027','CLAUSULA SETIMA - PAGAMENTO','Para toda efetivagao de pagamento, o Contratado devera encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrénica ou protocolar em sistema eletrénico proprio do BNDES, considerando as orientagdes do Contratante vigentes na ocasiao do pagamento. No caso de emissao de documento fiscal exclusivamente em meio fisico o mesmo devera ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
clause_of('c042_2025_main_00027','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',27,'CLAUSULA SETIMA - PAGAMENTO','Para toda efetivagao de pagamento, o Contratado devera encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrénica ou protocolar em sistema eletrénico proprio do BNDES, considerando as orientagdes do Contratante vigentes na ocasiao do pagamento. No caso de emissao de documento fiscal exclusivamente em meio fisico o mesmo devera ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
contract_source_location('doc_ocs_042_2025',27,pages([3])).
contract_provenance('c042_2025_main_00027','doc_ocs_042_2025',paragraphs([27])).
contract_provenance_page('c042_2025_main_00027','doc_ocs_042_2025',pages([3])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00028','CLAUSULA SETIMA - PAGAMENTO','Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3').
clause_of('c042_2025_main_00028','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',28,'CLAUSULA SETIMA - PAGAMENTO','Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3').
contract_source_location('doc_ocs_042_2025',28,pages([4])).
contract_provenance('c042_2025_main_00028','doc_ocs_042_2025',paragraphs([28])).
contract_provenance_page('c042_2025_main_00028','doc_ocs_042_2025',pages([4])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00029','CLAUSULA SETIMA - PAGAMENTO','Paragrafo Quinto').
clause_of('c042_2025_main_00029','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',29,'CLAUSULA SETIMA - PAGAMENTO','Paragrafo Quinto').
contract_source_location('doc_ocs_042_2025',29,pages([4])).
contract_provenance('c042_2025_main_00029','doc_ocs_042_2025',paragraphs([29])).
contract_provenance_page('c042_2025_main_00029','doc_ocs_042_2025',pages([4])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00030','CLAUSULA SETIMA - PAGAMENTO','O documento fiscal ou equivalente legal devera respeitar a legislagao tributaria e conter, minimamente, as seguintes informagées:').
clause_of('c042_2025_main_00030','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',30,'CLAUSULA SETIMA - PAGAMENTO','O documento fiscal ou equivalente legal devera respeitar a legislagao tributaria e conter, minimamente, as seguintes informagées:').
contract_source_location('doc_ocs_042_2025',30,pages([4])).
contract_provenance('c042_2025_main_00030','doc_ocs_042_2025',paragraphs([30])).
contract_provenance_page('c042_2025_main_00030','doc_ocs_042_2025',pages([4])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00031','CLAUSULA SETIMA - PAGAMENTO','I. numero da Ordem de Compra/Servico — OCS;').
clause_of('c042_2025_main_00031','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',31,'CLAUSULA SETIMA - PAGAMENTO','I. numero da Ordem de Compra/Servico — OCS;').
contract_source_location('doc_ocs_042_2025',31,pages([4])).
contract_provenance('c042_2025_main_00031','doc_ocs_042_2025',paragraphs([31])).
contract_provenance_page('c042_2025_main_00031','doc_ocs_042_2025',pages([4])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00032','CLAUSULA SETIMA - PAGAMENTO','Il numero SAP do Contrato;').
clause_of('c042_2025_main_00032','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',32,'CLAUSULA SETIMA - PAGAMENTO','Il numero SAP do Contrato;').
contract_source_location('doc_ocs_042_2025',32,pages([4])).
contract_provenance('c042_2025_main_00032','doc_ocs_042_2025',paragraphs([32])).
contract_provenance_page('c042_2025_main_00032','doc_ocs_042_2025',pages([4])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00033','CLAUSULA SETIMA - PAGAMENTO','Ill. nUmero do pedido SAP, a ser informado pelo Gestor do Contrato;').
clause_of('c042_2025_main_00033','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',33,'CLAUSULA SETIMA - PAGAMENTO','Ill. nUmero do pedido SAP, a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_042_2025',33,pages([4])).
contract_provenance('c042_2025_main_00033','doc_ocs_042_2025',paragraphs([33])).
contract_provenance_page('c042_2025_main_00033','doc_ocs_042_2025',pages([4])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00034','CLAUSULA SETIMA - PAGAMENTO','IV. numero da Folha de Registro de Servigos (FRS), a ser informado pelo Gestor do Contrato;').
clause_of('c042_2025_main_00034','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',34,'CLAUSULA SETIMA - PAGAMENTO','IV. numero da Folha de Registro de Servigos (FRS), a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_042_2025',34,pages([4])).
contract_provenance('c042_2025_main_00034','doc_ocs_042_2025',paragraphs([34])).
contract_provenance_page('c042_2025_main_00034','doc_ocs_042_2025',pages([4])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00035','CLAUSULA SETIMA - PAGAMENTO','V. descrigao detalhada do objeto executado e dos respectivos valores;').
clause_of('c042_2025_main_00035','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',35,'CLAUSULA SETIMA - PAGAMENTO','V. descrigao detalhada do objeto executado e dos respectivos valores;').
contract_source_location('doc_ocs_042_2025',35,pages([4])).
contract_provenance('c042_2025_main_00035','doc_ocs_042_2025',paragraphs([35])).
contract_provenance_page('c042_2025_main_00035','doc_ocs_042_2025',pages([4])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00036','CLAUSULA SETIMA - PAGAMENTO','VI. periodo de referéncia da execugao do objeto;').
clause_of('c042_2025_main_00036','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',36,'CLAUSULA SETIMA - PAGAMENTO','VI. periodo de referéncia da execugao do objeto;').
contract_source_location('doc_ocs_042_2025',36,pages([4])).
contract_provenance('c042_2025_main_00036','doc_ocs_042_2025',paragraphs([36])).
contract_provenance_page('c042_2025_main_00036','doc_ocs_042_2025',pages([4])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00037','CLAUSULA SETIMA - PAGAMENTO','VII. nome e numero do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitagao, bem como o numero de inscrigao na Fazenda Municipal e/ou Estadual, conforme o caso;').
clause_of('c042_2025_main_00037','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',37,'CLAUSULA SETIMA - PAGAMENTO','VII. nome e numero do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitagao, bem como o numero de inscrigao na Fazenda Municipal e/ou Estadual, conforme o caso;').
contract_source_location('doc_ocs_042_2025',37,pages([4])).
contract_provenance('c042_2025_main_00037','doc_ocs_042_2025',paragraphs([37])).
contract_provenance_page('c042_2025_main_00037','doc_ocs_042_2025',pages([4])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00038','CLAUSULA SETIMA - PAGAMENTO','Vill.nome, telefone e e-mail do responsavel pelo documento fiscal ou equivalente legal;').
clause_of('c042_2025_main_00038','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',38,'CLAUSULA SETIMA - PAGAMENTO','Vill.nome, telefone e e-mail do responsavel pelo documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_042_2025',38,pages([4])).
contract_provenance('c042_2025_main_00038','doc_ocs_042_2025',paragraphs([38])).
contract_provenance_page('c042_2025_main_00038','doc_ocs_042_2025',pages([4])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00039','CLAUSULA SETIMA - PAGAMENTO','IX. nome e numero do banco e da agéncia, bem como o numero da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos digitos verificadores;').
clause_of('c042_2025_main_00039','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',39,'CLAUSULA SETIMA - PAGAMENTO','IX. nome e numero do banco e da agéncia, bem como o numero da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos digitos verificadores;').
contract_source_location('doc_ocs_042_2025',39,pages([4])).
contract_provenance('c042_2025_main_00039','doc_ocs_042_2025',paragraphs([39])).
contract_provenance_page('c042_2025_main_00039','doc_ocs_042_2025',pages([4])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00040','CLAUSULA SETIMA - PAGAMENTO','X. tomador do servigo: Banco Nacional de Desenvolvimento Econdémico e Social — BNDES;').
clause_of('c042_2025_main_00040','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',40,'CLAUSULA SETIMA - PAGAMENTO','X. tomador do servigo: Banco Nacional de Desenvolvimento Econdémico e Social — BNDES;').
contract_source_location('doc_ocs_042_2025',40,pages([4])).
contract_provenance('c042_2025_main_00040','doc_ocs_042_2025',paragraphs([40])).
contract_provenance_page('c042_2025_main_00040','doc_ocs_042_2025',pages([4])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00041','CLAUSULA SETIMA - PAGAMENTO','XI. CNPJ do tomador do servigo: 33.657.248/0001-89;').
clause_of('c042_2025_main_00041','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',41,'CLAUSULA SETIMA - PAGAMENTO','XI. CNPJ do tomador do servigo: 33.657.248/0001-89;').
contract_source_location('doc_ocs_042_2025',41,pages([4])).
contract_provenance('c042_2025_main_00041','doc_ocs_042_2025',paragraphs([41])).
contract_provenance_page('c042_2025_main_00041','doc_ocs_042_2025',pages([4])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00042','CLAUSULA SETIMA - PAGAMENTO','XII. local de execugao do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Municipio em que o servigo seja prestado, se for 0 caso; XIll.cédigo do servigo, nos termos da lista anexa a Lei Complementar n° 116/2003, em concordancia com as informagées inseridas na Declaragao de Informagées para Fornecimento - DIF;').
clause_of('c042_2025_main_00042','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',42,'CLAUSULA SETIMA - PAGAMENTO','XII. local de execugao do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Municipio em que o servigo seja prestado, se for 0 caso; XIll.cédigo do servigo, nos termos da lista anexa a Lei Complementar n° 116/2003, em concordancia com as informagées inseridas na Declaragao de Informagées para Fornecimento - DIF;').
contract_source_location('doc_ocs_042_2025',42,pages([4])).
contract_provenance('c042_2025_main_00042','doc_ocs_042_2025',paragraphs([42])).
contract_provenance_page('c042_2025_main_00042','doc_ocs_042_2025',pages([4])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00043','CLAUSULA SETIMA - PAGAMENTO','XIV. numero de inscrigao do contribuinte individual valido junto ao INSS (NIT ou PIS/PASEP); e').
clause_of('c042_2025_main_00043','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',43,'CLAUSULA SETIMA - PAGAMENTO','XIV. numero de inscrigao do contribuinte individual valido junto ao INSS (NIT ou PIS/PASEP); e').
contract_source_location('doc_ocs_042_2025',43,pages([4])).
contract_provenance('c042_2025_main_00043','doc_ocs_042_2025',paragraphs([43])).
contract_provenance_page('c042_2025_main_00043','doc_ocs_042_2025',pages([4])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00044','CLAUSULA SETIMA - PAGAMENTO','XV. destaque das reteng6es tributarias aplicaveis, conforme estabelecido na DIF.').
clause_of('c042_2025_main_00044','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',44,'CLAUSULA SETIMA - PAGAMENTO','XV. destaque das reteng6es tributarias aplicaveis, conforme estabelecido na DIF.').
contract_source_location('doc_ocs_042_2025',44,pages([4])).
contract_provenance('c042_2025_main_00044','doc_ocs_042_2025',paragraphs([44])).
contract_provenance_page('c042_2025_main_00044','doc_ocs_042_2025',pages([4])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00045','CLAUSULA SETIMA - PAGAMENTO','Paragrafo Quinto').
clause_of('c042_2025_main_00045','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',45,'CLAUSULA SETIMA - PAGAMENTO','Paragrafo Quinto').
contract_source_location('doc_ocs_042_2025',45,pages([4])).
contract_provenance('c042_2025_main_00045','doc_ocs_042_2025',paragraphs([45])).
contract_provenance_page('c042_2025_main_00045','doc_ocs_042_2025',pages([4])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00046','CLAUSULA SETIMA - PAGAMENTO','Os pagamentos a serem efetuados em favor do CONTRATADO estarao sujeitos, no que couber, as retengdes de tributos, nos termos da legislagao tributaria e com base nas informagées prestadas pelo CONTRATADO. Em casos de dispensa ou beneficio fiscal que implique em redugao ou eliminagao da retengao de tributos, 0 CONTRATADO fornecera todos os documentos comprobatorios.').
clause_of('c042_2025_main_00046','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',46,'CLAUSULA SETIMA - PAGAMENTO','Os pagamentos a serem efetuados em favor do CONTRATADO estarao sujeitos, no que couber, as retengdes de tributos, nos termos da legislagao tributaria e com base nas informagées prestadas pelo CONTRATADO. Em casos de dispensa ou beneficio fiscal que implique em redugao ou eliminagao da retengao de tributos, 0 CONTRATADO fornecera todos os documentos comprobatorios.').
contract_source_location('doc_ocs_042_2025',46,pages([4])).
contract_provenance('c042_2025_main_00046','doc_ocs_042_2025',paragraphs([46])).
contract_provenance_page('c042_2025_main_00046','doc_ocs_042_2025',pages([4])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00047','CLAUSULA SETIMA - PAGAMENTO','Paragrafo Sexto').
clause_of('c042_2025_main_00047','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',47,'CLAUSULA SETIMA - PAGAMENTO','Paragrafo Sexto').
contract_source_location('doc_ocs_042_2025',47,pages([4])).
contract_provenance('c042_2025_main_00047','doc_ocs_042_2025',paragraphs([47])).
contract_provenance_page('c042_2025_main_00047','doc_ocs_042_2025',pages([4])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00048','CLAUSULA SETIMA - PAGAMENTO','Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Municipio diferente daquele onde se localiza o estabelecimento do BNDES tomador do servigo e destinatario da cobranga, devera providenciar o cadastro junto a Secretaria Municipal de Fazenda ou 6rgao equivalente do Municipio do estabelecimento tomador, salvo quando se aplicar uma das excegdes constantes dos incisos do artigo 3° da Lei Complementar Federal n° 116/03. A inexisténcia desse cadastro ou 0 cadastro em item diverso do faturado nao constitui impeditivo ao processo de pagamento, mas um 6nus a ser suportado pelo CONTRATADO,').
clause_of('c042_2025_main_00048','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',48,'CLAUSULA SETIMA - PAGAMENTO','Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Municipio diferente daquele onde se localiza o estabelecimento do BNDES tomador do servigo e destinatario da cobranga, devera providenciar o cadastro junto a Secretaria Municipal de Fazenda ou 6rgao equivalente do Municipio do estabelecimento tomador, salvo quando se aplicar uma das excegdes constantes dos incisos do artigo 3° da Lei Complementar Federal n° 116/03. A inexisténcia desse cadastro ou 0 cadastro em item diverso do faturado nao constitui impeditivo ao processo de pagamento, mas um 6nus a ser suportado pelo CONTRATADO,').
contract_source_location('doc_ocs_042_2025',48,pages([4])).
contract_provenance('c042_2025_main_00048','doc_ocs_042_2025',paragraphs([48])).
contract_provenance_page('c042_2025_main_00048','doc_ocs_042_2025',pages([4])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00049','CLAUSULA SETIMA - PAGAMENTO','Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3').
clause_of('c042_2025_main_00049','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',49,'CLAUSULA SETIMA - PAGAMENTO','Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3').
contract_source_location('doc_ocs_042_2025',49,pages([5])).
contract_provenance('c042_2025_main_00049','doc_ocs_042_2025',paragraphs([49])).
contract_provenance_page('c042_2025_main_00049','doc_ocs_042_2025',pages([5])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00050','CLAUSULA SETIMA - PAGAMENTO','uma vez que o BNDES esta obrigado a reter na fonte a quantia equivalente ao ISS dos servicos faturados, conforme legislagao aplicavel.').
clause_of('c042_2025_main_00050','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',50,'CLAUSULA SETIMA - PAGAMENTO','uma vez que o BNDES esta obrigado a reter na fonte a quantia equivalente ao ISS dos servicos faturados, conforme legislagao aplicavel.').
contract_source_location('doc_ocs_042_2025',50,pages([5])).
contract_provenance('c042_2025_main_00050','doc_ocs_042_2025',paragraphs([50])).
contract_provenance_page('c042_2025_main_00050','doc_ocs_042_2025',pages([5])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00051','CLAUSULA SETIMA - PAGAMENTO','Paragrafo Sétimo').
clause_of('c042_2025_main_00051','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',51,'CLAUSULA SETIMA - PAGAMENTO','Paragrafo Sétimo').
contract_source_location('doc_ocs_042_2025',51,pages([5])).
contract_provenance('c042_2025_main_00051','doc_ocs_042_2025',paragraphs([51])).
contract_provenance_page('c042_2025_main_00051','doc_ocs_042_2025',pages([5])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00052','CLAUSULA SETIMA - PAGAMENTO','O documento fiscal ou equivalente legal emitido pelo CONTRATADO devera estar em conformidade com a legislagao do Municipio onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na etapa de habilitagao, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange a retengao de tributos, sob pena de devolugao do documento e interrupg¢ao do prazo para pagamento.').
clause_of('c042_2025_main_00052','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',52,'CLAUSULA SETIMA - PAGAMENTO','O documento fiscal ou equivalente legal emitido pelo CONTRATADO devera estar em conformidade com a legislagao do Municipio onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na etapa de habilitagao, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange a retengao de tributos, sob pena de devolugao do documento e interrupg¢ao do prazo para pagamento.').
contract_source_location('doc_ocs_042_2025',52,pages([5])).
contract_provenance('c042_2025_main_00052','doc_ocs_042_2025',paragraphs([52])).
contract_provenance_page('c042_2025_main_00052','doc_ocs_042_2025',pages([5])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00053','CLAUSULA SETIMA - PAGAMENTO','Paragrafo Oitavo Ao documento fiscal ou equivalente legal deverao ser anexados:').
clause_of('c042_2025_main_00053','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',53,'CLAUSULA SETIMA - PAGAMENTO','Paragrafo Oitavo Ao documento fiscal ou equivalente legal deverao ser anexados:').
contract_source_location('doc_ocs_042_2025',53,pages([5])).
contract_provenance('c042_2025_main_00053','doc_ocs_042_2025',paragraphs([53])).
contract_provenance_page('c042_2025_main_00053','doc_ocs_042_2025',pages([5])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00054','CLAUSULA SETIMA - PAGAMENTO','I. certid6es de regularidade fiscal exigidas na fase de habilitagao;').
clause_of('c042_2025_main_00054','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',54,'CLAUSULA SETIMA - PAGAMENTO','I. certid6es de regularidade fiscal exigidas na fase de habilitagao;').
contract_source_location('doc_ocs_042_2025',54,pages([5])).
contract_provenance('c042_2025_main_00054','doc_ocs_042_2025',paragraphs([54])).
contract_provenance_page('c042_2025_main_00054','doc_ocs_042_2025',pages([5])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00055','CLAUSULA SETIMA - PAGAMENTO','Il. comprovante de que o CONTRATADO 6 optante do Simples Nacional, se for o caso;').
clause_of('c042_2025_main_00055','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',55,'CLAUSULA SETIMA - PAGAMENTO','Il. comprovante de que o CONTRATADO 6 optante do Simples Nacional, se for o caso;').
contract_source_location('doc_ocs_042_2025',55,pages([5])).
contract_provenance('c042_2025_main_00055','doc_ocs_042_2025',paragraphs([55])).
contract_provenance_page('c042_2025_main_00055','doc_ocs_042_2025',pages([5])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00056','CLAUSULA SETIMA - PAGAMENTO','Ill. em caso de isengao/imunidade tributaria, documentos comprobatérios com a indicagao do dispositivo legal que ampara a isengao/imunidade; e').
clause_of('c042_2025_main_00056','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',56,'CLAUSULA SETIMA - PAGAMENTO','Ill. em caso de isengao/imunidade tributaria, documentos comprobatérios com a indicagao do dispositivo legal que ampara a isengao/imunidade; e').
contract_source_location('doc_ocs_042_2025',56,pages([5])).
contract_provenance('c042_2025_main_00056','doc_ocs_042_2025',paragraphs([56])).
contract_provenance_page('c042_2025_main_00056','doc_ocs_042_2025',pages([5])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00057','CLAUSULA SETIMA - PAGAMENTO','IV. demais documentos solicitados pelo Gestor do Contrato, necessarios ao pagamento do objeto contratado;').
clause_of('c042_2025_main_00057','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',57,'CLAUSULA SETIMA - PAGAMENTO','IV. demais documentos solicitados pelo Gestor do Contrato, necessarios ao pagamento do objeto contratado;').
contract_source_location('doc_ocs_042_2025',57,pages([5])).
contract_provenance('c042_2025_main_00057','doc_ocs_042_2025',paragraphs([57])).
contract_provenance_page('c042_2025_main_00057','doc_ocs_042_2025',pages([5])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00058','CLAUSULA SETIMA - PAGAMENTO','Paragrafo Nono').
clause_of('c042_2025_main_00058','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',58,'CLAUSULA SETIMA - PAGAMENTO','Paragrafo Nono').
contract_source_location('doc_ocs_042_2025',58,pages([5])).
contract_provenance('c042_2025_main_00058','doc_ocs_042_2025',paragraphs([58])).
contract_provenance_page('c042_2025_main_00058','doc_ocs_042_2025',pages([5])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00059','CLAUSULA SETIMA - PAGAMENTO','Caso sejam verificadas divergéncias, o BNDES devolvera 0 documento fiscal ou equivalente legal ao CONTRATADO ou solicitara a emissao de carta de corregao, quando cabivel, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a corregao dos dados contestados pelo BNDES.').
clause_of('c042_2025_main_00059','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',59,'CLAUSULA SETIMA - PAGAMENTO','Caso sejam verificadas divergéncias, o BNDES devolvera 0 documento fiscal ou equivalente legal ao CONTRATADO ou solicitara a emissao de carta de corregao, quando cabivel, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a corregao dos dados contestados pelo BNDES.').
contract_source_location('doc_ocs_042_2025',59,pages([5])).
contract_provenance('c042_2025_main_00059','doc_ocs_042_2025',paragraphs([59])).
contract_provenance_page('c042_2025_main_00059','doc_ocs_042_2025',pages([5])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00060','CLAUSULA SETIMA - PAGAMENTO','Paragrafo Décimo').
clause_of('c042_2025_main_00060','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',60,'CLAUSULA SETIMA - PAGAMENTO','Paragrafo Décimo').
contract_source_location('doc_ocs_042_2025',60,pages([5])).
contract_provenance('c042_2025_main_00060','doc_ocs_042_2025',paragraphs([60])).
contract_provenance_page('c042_2025_main_00060','doc_ocs_042_2025',pages([5])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00061','CLAUSULA SETIMA - PAGAMENTO','Além de outras hipdédteses previstas em lei ou no Contrato, o BNDES podera descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizag6es apuradas em processo administrativo, bem como qualquer obrigagao que decorra do descumprimento da legislagao pelo CONTRATADO.').
clause_of('c042_2025_main_00061','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',61,'CLAUSULA SETIMA - PAGAMENTO','Além de outras hipdédteses previstas em lei ou no Contrato, o BNDES podera descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizag6es apuradas em processo administrativo, bem como qualquer obrigagao que decorra do descumprimento da legislagao pelo CONTRATADO.').
contract_source_location('doc_ocs_042_2025',61,pages([5])).
contract_provenance('c042_2025_main_00061','doc_ocs_042_2025',paragraphs([61])).
contract_provenance_page('c042_2025_main_00061','doc_ocs_042_2025',pages([5])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00062','CLAUSULA SETIMA - PAGAMENTO','Paragrafo Décimo Primeiro').
clause_of('c042_2025_main_00062','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',62,'CLAUSULA SETIMA - PAGAMENTO','Paragrafo Décimo Primeiro').
contract_source_location('doc_ocs_042_2025',62,pages([5])).
contract_provenance('c042_2025_main_00062','doc_ocs_042_2025',paragraphs([62])).
contract_provenance_page('c042_2025_main_00062','doc_ocs_042_2025',pages([5])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00063','CLAUSULA SETIMA - PAGAMENTO','Caso o BNDES nao efetue 0 pagamento na forma prevista nesta Clausula, em decorréncia de fato nao atribuivel aa CONTRATADO, aos valores devidos serao acrescidos juros de mora de 0,5% (meio por cento) ao més, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidagao.').
clause_of('c042_2025_main_00063','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',63,'CLAUSULA SETIMA - PAGAMENTO','Caso o BNDES nao efetue 0 pagamento na forma prevista nesta Clausula, em decorréncia de fato nao atribuivel aa CONTRATADO, aos valores devidos serao acrescidos juros de mora de 0,5% (meio por cento) ao més, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidagao.').
contract_source_location('doc_ocs_042_2025',63,pages([5])).
contract_provenance('c042_2025_main_00063','doc_ocs_042_2025',paragraphs([63])).
contract_provenance_page('c042_2025_main_00063','doc_ocs_042_2025',pages([5])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00064','CLAUSULA SETIMA - PAGAMENTO','Paragrafo Décimo Segundo Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por forga deste Contrato ou de outro contrato mantido com o').
clause_of('c042_2025_main_00064','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',64,'CLAUSULA SETIMA - PAGAMENTO','Paragrafo Décimo Segundo Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por forga deste Contrato ou de outro contrato mantido com o').
contract_source_location('doc_ocs_042_2025',64,pages([5])).
contract_provenance('c042_2025_main_00064','doc_ocs_042_2025',paragraphs([64])).
contract_provenance_page('c042_2025_main_00064','doc_ocs_042_2025',pages([5])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00065','CLAUSULA SETIMA - PAGAMENTO','Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3').
clause_of('c042_2025_main_00065','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',65,'CLAUSULA SETIMA - PAGAMENTO','Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3').
contract_source_location('doc_ocs_042_2025',65,pages([6])).
contract_provenance('c042_2025_main_00065','doc_ocs_042_2025',paragraphs([65])).
contract_provenance_page('c042_2025_main_00065','doc_ocs_042_2025',pages([6])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00066','CLAUSULA SETIMA - PAGAMENTO','BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
clause_of('c042_2025_main_00066','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',66,'CLAUSULA SETIMA - PAGAMENTO','BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
contract_source_location('doc_ocs_042_2025',66,pages([6])).
contract_provenance('c042_2025_main_00066','doc_ocs_042_2025',paragraphs([66])).
contract_provenance_page('c042_2025_main_00066','doc_ocs_042_2025',pages([6])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00067','CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO tém direito ao equilibrio econémico-financeiro do Contrato, em consonancia com o inciso XXI, do artigo 37, da Constituigao Federal, a ser realizado mediante reajuste ou revisao de precos.').
clause_of('c042_2025_main_00067','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',67,'CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO tém direito ao equilibrio econémico-financeiro do Contrato, em consonancia com o inciso XXI, do artigo 37, da Constituigao Federal, a ser realizado mediante reajuste ou revisao de precos.').
contract_source_location('doc_ocs_042_2025',67,pages([6])).
contract_provenance('c042_2025_main_00067','doc_ocs_042_2025',paragraphs([67])).
contract_provenance_page('c042_2025_main_00067','doc_ocs_042_2025',pages([6])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00068','CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','Paragrafo Primeiro').
clause_of('c042_2025_main_00068','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',68,'CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','Paragrafo Primeiro').
contract_source_location('doc_ocs_042_2025',68,pages([6])).
contract_provenance('c042_2025_main_00068','doc_ocs_042_2025',paragraphs([68])).
contract_provenance_page('c042_2025_main_00068','doc_ocs_042_2025',pages([6])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00069','CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','O reajuste de precos, na forma prevista na legislagao, podera ser requerido pelo CONTRATADO a cada periodo de 12 (doze) meses, sendo o primeiro contado do dia 27/02/2025, data do inicio da prestagao dos servicos, conforme solicitado pela Contratada, e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicagdo do indice Nacional de Pregos ao Consumidor Amplo (IPCA), ou outro indice que vier a substitui-lo, acumulado no respectivo periodo, sobre o prego referido na Clausula de Prego deste Instrumento.').
clause_of('c042_2025_main_00069','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',69,'CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','O reajuste de precos, na forma prevista na legislagao, podera ser requerido pelo CONTRATADO a cada periodo de 12 (doze) meses, sendo o primeiro contado do dia 27/02/2025, data do inicio da prestagao dos servicos, conforme solicitado pela Contratada, e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicagdo do indice Nacional de Pregos ao Consumidor Amplo (IPCA), ou outro indice que vier a substitui-lo, acumulado no respectivo periodo, sobre o prego referido na Clausula de Prego deste Instrumento.').
contract_source_location('doc_ocs_042_2025',69,pages([6])).
contract_provenance('c042_2025_main_00069','doc_ocs_042_2025',paragraphs([69])).
contract_provenance_page('c042_2025_main_00069','doc_ocs_042_2025',pages([6])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00070','CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','Paragrafo Segundo').
clause_of('c042_2025_main_00070','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',70,'CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','Paragrafo Segundo').
contract_source_location('doc_ocs_042_2025',70,pages([6])).
contract_provenance('c042_2025_main_00070','doc_ocs_042_2025',paragraphs([70])).
contract_provenance_page('c042_2025_main_00070','doc_ocs_042_2025',pages([6])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00071','CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','A revisao de pregos podera ser realizada por iniciativa do BNDES ou mediante solicitagado do CONTRATADO, quando ocorrer fato imprevisivel ou previsivel, porém, de consequéncias incalculaveis, retardador ou impeditivo da execugao do Contrato, ou ainda em caso de forga maior, caso fortuito ou fato do principe, configurando alea econémica extraordinaria e extracontratual, que onere ou desonere as obrigagdes pactuadas no presente Instrumento, sendo, porém, vedada nas hipédteses em que o risco seja alocado ao CONTRATADO nos termos da').
clause_of('c042_2025_main_00071','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',71,'CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','A revisao de pregos podera ser realizada por iniciativa do BNDES ou mediante solicitagado do CONTRATADO, quando ocorrer fato imprevisivel ou previsivel, porém, de consequéncias incalculaveis, retardador ou impeditivo da execugao do Contrato, ou ainda em caso de forga maior, caso fortuito ou fato do principe, configurando alea econémica extraordinaria e extracontratual, que onere ou desonere as obrigagdes pactuadas no presente Instrumento, sendo, porém, vedada nas hipédteses em que o risco seja alocado ao CONTRATADO nos termos da').
contract_source_location('doc_ocs_042_2025',71,pages([6])).
contract_provenance('c042_2025_main_00071','doc_ocs_042_2025',paragraphs([71])).
contract_provenance_page('c042_2025_main_00071','doc_ocs_042_2025',pages([6])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00072','Clausula de Matriz de Riscos, respeitando-se 0 seguinte:','I. o CONTRATADO devera formular ao BNDES requerimento para a revisao do Contrato, comprovando a ocorréncia do fato gerador;').
clause_of('c042_2025_main_00072','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',72,'Clausula de Matriz de Riscos, respeitando-se 0 seguinte:','I. o CONTRATADO devera formular ao BNDES requerimento para a revisao do Contrato, comprovando a ocorréncia do fato gerador;').
contract_source_location('doc_ocs_042_2025',72,pages([6])).
contract_provenance('c042_2025_main_00072','doc_ocs_042_2025',paragraphs([72])).
contract_provenance_page('c042_2025_main_00072','doc_ocs_042_2025',pages([6])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00073','Clausula de Matriz de Riscos, respeitando-se 0 seguinte:','Il. a comprovagao sera realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de prego de fabricantes, notas fiscais de aquisigao de matérias-primas, de transporte de mercadorias, alusivas a época da elaboragao da proposta ou do ultimo reajuste e do momento do pedido de revisao; e').
clause_of('c042_2025_main_00073','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',73,'Clausula de Matriz de Riscos, respeitando-se 0 seguinte:','Il. a comprovagao sera realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de prego de fabricantes, notas fiscais de aquisigao de matérias-primas, de transporte de mercadorias, alusivas a época da elaboragao da proposta ou do ultimo reajuste e do momento do pedido de revisao; e').
contract_source_location('doc_ocs_042_2025',73,pages([6])).
contract_provenance('c042_2025_main_00073','doc_ocs_042_2025',paragraphs([73])).
contract_provenance_page('c042_2025_main_00073','doc_ocs_042_2025',pages([6])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00074','Clausula de Matriz de Riscos, respeitando-se 0 seguinte:','II. com o requerimento, o CONTRATADO devera apresentar planilhas de custos unitarios, comparativas entre a data da formulagao da proposta ou do ultimo reajuste e o momento do pedido de revisao, contemplando os custos unitarios envolvidos e evidenciando o quanto o aumento de precos ocorrido repercute no valor pactuado.').
clause_of('c042_2025_main_00074','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',74,'Clausula de Matriz de Riscos, respeitando-se 0 seguinte:','II. com o requerimento, o CONTRATADO devera apresentar planilhas de custos unitarios, comparativas entre a data da formulagao da proposta ou do ultimo reajuste e o momento do pedido de revisao, contemplando os custos unitarios envolvidos e evidenciando o quanto o aumento de precos ocorrido repercute no valor pactuado.').
contract_source_location('doc_ocs_042_2025',74,pages([6])).
contract_provenance('c042_2025_main_00074','doc_ocs_042_2025',paragraphs([74])).
contract_provenance_page('c042_2025_main_00074','doc_ocs_042_2025',pages([6])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00075','Clausula de Matriz de Riscos, respeitando-se 0 seguinte:','Paragrafo Terceiro').
clause_of('c042_2025_main_00075','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',75,'Clausula de Matriz de Riscos, respeitando-se 0 seguinte:','Paragrafo Terceiro').
contract_source_location('doc_ocs_042_2025',75,pages([6])).
contract_provenance('c042_2025_main_00075','doc_ocs_042_2025',paragraphs([75])).
contract_provenance_page('c042_2025_main_00075','doc_ocs_042_2025',pages([6])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00076','Clausula de Matriz de Riscos, respeitando-se 0 seguinte:','Independentemente de solicitagéo, o BNDES podera convocar o CONTRATADO para negociar a reducao dos precos, mantendo o mesmo objeto contratado, na quantidade e nas especificag6es indicadas na proposta, em virtude da redugao dos').
clause_of('c042_2025_main_00076','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',76,'Clausula de Matriz de Riscos, respeitando-se 0 seguinte:','Independentemente de solicitagéo, o BNDES podera convocar o CONTRATADO para negociar a reducao dos precos, mantendo o mesmo objeto contratado, na quantidade e nas especificag6es indicadas na proposta, em virtude da redugao dos').
contract_source_location('doc_ocs_042_2025',76,pages([6])).
contract_provenance('c042_2025_main_00076','doc_ocs_042_2025',paragraphs([76])).
contract_provenance_page('c042_2025_main_00076','doc_ocs_042_2025',pages([6])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00077','Clausula de Matriz de Riscos, respeitando-se 0 seguinte:','Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3').
clause_of('c042_2025_main_00077','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',77,'Clausula de Matriz de Riscos, respeitando-se 0 seguinte:','Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3').
contract_source_location('doc_ocs_042_2025',77,pages([7])).
contract_provenance('c042_2025_main_00077','doc_ocs_042_2025',paragraphs([77])).
contract_provenance_page('c042_2025_main_00077','doc_ocs_042_2025',pages([7])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00078','Clausula de Matriz de Riscos, respeitando-se 0 seguinte:','precgos de mercado, ou de itens que compdem o custo, cabendo ao CONTRATADO apresentar as informag6es solicitadas pelo BNDES.').
clause_of('c042_2025_main_00078','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',78,'Clausula de Matriz de Riscos, respeitando-se 0 seguinte:','precgos de mercado, ou de itens que compdem o custo, cabendo ao CONTRATADO apresentar as informag6es solicitadas pelo BNDES.').
contract_source_location('doc_ocs_042_2025',78,pages([7])).
contract_provenance('c042_2025_main_00078','doc_ocs_042_2025',paragraphs([78])).
contract_provenance_page('c042_2025_main_00078','doc_ocs_042_2025',pages([7])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00079','Clausula de Matriz de Riscos, respeitando-se 0 seguinte:','Paragrafo Quarto').
clause_of('c042_2025_main_00079','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',79,'Clausula de Matriz de Riscos, respeitando-se 0 seguinte:','Paragrafo Quarto').
contract_source_location('doc_ocs_042_2025',79,pages([7])).
contract_provenance('c042_2025_main_00079','doc_ocs_042_2025',paragraphs([79])).
contract_provenance_page('c042_2025_main_00079','doc_ocs_042_2025',pages([7])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00080','Clausula de Matriz de Riscos, respeitando-se 0 seguinte:','O CONTRATADO devera solicitar o reajuste e/ou a revisdo de precos até o encerramento do Contrato, hipdtese em que os efeitos financeiros serao concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
clause_of('c042_2025_main_00080','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',80,'Clausula de Matriz de Riscos, respeitando-se 0 seguinte:','O CONTRATADO devera solicitar o reajuste e/ou a revisdo de precos até o encerramento do Contrato, hipdtese em que os efeitos financeiros serao concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
contract_source_location('doc_ocs_042_2025',80,pages([7])).
contract_provenance('c042_2025_main_00080','doc_ocs_042_2025',paragraphs([80])).
contract_provenance_page('c042_2025_main_00080','doc_ocs_042_2025',pages([7])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00081','Clausula de Matriz de Riscos, respeitando-se 0 seguinte:','I. caso o fato gerador do reajuste e/ou da revisao de pregos ou a divulgagao do indice de reajuste ocorra com antecedéncia inferior a 60 (sessenta) dias do encerramento do Contrato, o CONTRATADO tera 0 prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulga¢ao do indice, para solicitar o reajuste e/ou a revisao de precos;').
clause_of('c042_2025_main_00081','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',81,'Clausula de Matriz de Riscos, respeitando-se 0 seguinte:','I. caso o fato gerador do reajuste e/ou da revisao de pregos ou a divulgagao do indice de reajuste ocorra com antecedéncia inferior a 60 (sessenta) dias do encerramento do Contrato, o CONTRATADO tera 0 prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulga¢ao do indice, para solicitar o reajuste e/ou a revisao de precos;').
contract_source_location('doc_ocs_042_2025',81,pages([7])).
contract_provenance('c042_2025_main_00081','doc_ocs_042_2025',paragraphs([81])).
contract_provenance_page('c042_2025_main_00081','doc_ocs_042_2025',pages([7])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00082','Clausula de Matriz de Riscos, respeitando-se 0 seguinte:','Il. caso a divulgagao do indice de reajuste ocorra apds o encerramento do Contrato, o CONTRATADO tera 0 prazo de 60 (sessenta) dias, a contar da data de divulgagao do indice, para solicitar 0 reajuste de precos;').
clause_of('c042_2025_main_00082','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',82,'Clausula de Matriz de Riscos, respeitando-se 0 seguinte:','Il. caso a divulgagao do indice de reajuste ocorra apds o encerramento do Contrato, o CONTRATADO tera 0 prazo de 60 (sessenta) dias, a contar da data de divulgagao do indice, para solicitar 0 reajuste de precos;').
contract_source_location('doc_ocs_042_2025',82,pages([7])).
contract_provenance('c042_2025_main_00082','doc_ocs_042_2025',paragraphs([82])).
contract_provenance_page('c042_2025_main_00082','doc_ocs_042_2025',pages([7])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00083','Clausula de Matriz de Riscos, respeitando-se 0 seguinte:','Ill. o BNDES devera analisar 0 pedido de reajuste e/ou revisao de precos em até 60 (sessenta) dias, contados da solicitagao e da entrega pelo CONTRATADO dos comprovantes de variagdo dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO nado apresentar a documentaga@o solicitada para a comprovagao da variagao de custos; e').
clause_of('c042_2025_main_00083','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',83,'Clausula de Matriz de Riscos, respeitando-se 0 seguinte:','Ill. o BNDES devera analisar 0 pedido de reajuste e/ou revisao de precos em até 60 (sessenta) dias, contados da solicitagao e da entrega pelo CONTRATADO dos comprovantes de variagdo dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO nado apresentar a documentaga@o solicitada para a comprovagao da variagao de custos; e').
contract_source_location('doc_ocs_042_2025',83,pages([7])).
contract_provenance('c042_2025_main_00083','doc_ocs_042_2025',paragraphs([83])).
contract_provenance_page('c042_2025_main_00083','doc_ocs_042_2025',pages([7])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00084','Clausula de Matriz de Riscos, respeitando-se 0 seguinte:','IV. caso o CONTRATADO nado solicite 0 reajuste e/ou revisao de precos nos prazos fixados acima, operar-se-a a renuncia a eventual direito ao reajuste e/ou a revisao.').
clause_of('c042_2025_main_00084','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',84,'Clausula de Matriz de Riscos, respeitando-se 0 seguinte:','IV. caso o CONTRATADO nado solicite 0 reajuste e/ou revisao de precos nos prazos fixados acima, operar-se-a a renuncia a eventual direito ao reajuste e/ou a revisao.').
contract_source_location('doc_ocs_042_2025',84,pages([7])).
contract_provenance('c042_2025_main_00084','doc_ocs_042_2025',paragraphs([84])).
contract_provenance_page('c042_2025_main_00084','doc_ocs_042_2025',pages([7])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00085','CLAUSULA NONA - MATRIZ DE RISCOS','O BNDES e 0 CONTRATADO, tendo como premissa a obtengao do melhor custo contratual mediante a alocagao do risco a parte com maior capacidade para geri-lo e absorvé-lo, identificam os riscos decorrentes da relacao contratual e, sem prejuizo de outras previs6es contratuais, estabelecem os respectivos responsaveis na Matriz de Riscos constante do Anexo III deste Contrato.').
clause_of('c042_2025_main_00085','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',85,'CLAUSULA NONA - MATRIZ DE RISCOS','O BNDES e 0 CONTRATADO, tendo como premissa a obtengao do melhor custo contratual mediante a alocagao do risco a parte com maior capacidade para geri-lo e absorvé-lo, identificam os riscos decorrentes da relacao contratual e, sem prejuizo de outras previs6es contratuais, estabelecem os respectivos responsaveis na Matriz de Riscos constante do Anexo III deste Contrato.').
contract_source_location('doc_ocs_042_2025',85,pages([7])).
contract_provenance('c042_2025_main_00085','doc_ocs_042_2025',paragraphs([85])).
contract_provenance_page('c042_2025_main_00085','doc_ocs_042_2025',pages([7])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00086','CLAUSULA NONA - MATRIZ DE RISCOS','Paragrafo Primeiro O reajuste de prego aludido na Matriz de Riscos deve respeitar o disposto na').
clause_of('c042_2025_main_00086','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',86,'CLAUSULA NONA - MATRIZ DE RISCOS','Paragrafo Primeiro O reajuste de prego aludido na Matriz de Riscos deve respeitar o disposto na').
contract_source_location('doc_ocs_042_2025',86,pages([7])).
contract_provenance('c042_2025_main_00086','doc_ocs_042_2025',paragraphs([86])).
contract_provenance_page('c042_2025_main_00086','doc_ocs_042_2025',pages([7])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00087','Clausula de Equilibrio Econémico-Financeiro deste Contrato.','Paragrafo Segundo E vedada a celebracdo de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
clause_of('c042_2025_main_00087','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',87,'Clausula de Equilibrio Econémico-Financeiro deste Contrato.','Paragrafo Segundo E vedada a celebracdo de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
contract_source_location('doc_ocs_042_2025',87,pages([7])).
contract_provenance('c042_2025_main_00087','doc_ocs_042_2025',paragraphs([87])).
contract_provenance_page('c042_2025_main_00087','doc_ocs_042_2025',pages([7])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00088','CLAUSULA DECIMA — GARANTIA CONTRATUAL','O CONTRATADO prestara, no prazo de até 10 (dez) dias Uteis, contados da convocagao, garantia contratual, sob pena de aplicagao de penalidade nos termos deste Contrato, observadas as condigdes para sua aceitagdo estipuladas nos incisos abaixo, no valor de R$ 33.235,28 (trinta e trés mil, duzentos e trinta e cinco').
clause_of('c042_2025_main_00088','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',88,'CLAUSULA DECIMA — GARANTIA CONTRATUAL','O CONTRATADO prestara, no prazo de até 10 (dez) dias Uteis, contados da convocagao, garantia contratual, sob pena de aplicagao de penalidade nos termos deste Contrato, observadas as condigdes para sua aceitagdo estipuladas nos incisos abaixo, no valor de R$ 33.235,28 (trinta e trés mil, duzentos e trinta e cinco').
contract_source_location('doc_ocs_042_2025',88,pages([7])).
contract_provenance('c042_2025_main_00088','doc_ocs_042_2025',paragraphs([88])).
contract_provenance_page('c042_2025_main_00088','doc_ocs_042_2025',pages([7])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00089','CLAUSULA DECIMA — GARANTIA CONTRATUAL','Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3').
clause_of('c042_2025_main_00089','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',89,'CLAUSULA DECIMA — GARANTIA CONTRATUAL','Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3').
contract_source_location('doc_ocs_042_2025',89,pages([8])).
contract_provenance('c042_2025_main_00089','doc_ocs_042_2025',paragraphs([89])).
contract_provenance_page('c042_2025_main_00089','doc_ocs_042_2025',pages([8])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00090','CLAUSULA DECIMA — GARANTIA CONTRATUAL','reais e vinte e oito centavos), que lhe sera devolvida apds a verificagao do cumprimento fiel, correto e integral dos termos contratuais.').
clause_of('c042_2025_main_00090','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',90,'CLAUSULA DECIMA — GARANTIA CONTRATUAL','reais e vinte e oito centavos), que lhe sera devolvida apds a verificagao do cumprimento fiel, correto e integral dos termos contratuais.').
contract_source_location('doc_ocs_042_2025',90,pages([8])).
contract_provenance('c042_2025_main_00090','doc_ocs_042_2025',paragraphs([90])).
contract_provenance_page('c042_2025_main_00090','doc_ocs_042_2025',pages([8])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00091','CLAUSULA DECIMA — GARANTIA CONTRATUAL','I. Caugao em dinheiro: devera ser depositada em favor do BNDES, de acordo com as orientagdes que serao fornecidas quando da referida convocagao;').
clause_of('c042_2025_main_00091','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',91,'CLAUSULA DECIMA — GARANTIA CONTRATUAL','I. Caugao em dinheiro: devera ser depositada em favor do BNDES, de acordo com as orientagdes que serao fornecidas quando da referida convocagao;').
contract_source_location('doc_ocs_042_2025',91,pages([8])).
contract_provenance('c042_2025_main_00091','doc_ocs_042_2025',paragraphs([91])).
contract_provenance_page('c042_2025_main_00091','doc_ocs_042_2025',pages([8])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00092','CLAUSULA DECIMA — GARANTIA CONTRATUAL','Il. Seguro Garantia: a Apdlice de Seguro devera ser emitida por Instituigado autorizada pela SUSEP a operar no mercado securitario, que nao se encontre sob regime de Diregao Fiscal, Intervengao, Liquidagao Extrajudicial ou Fiscalizagao Especial, e que nao esteja cumprindo penalidade de suspensao imposta pela SUSEP;').
clause_of('c042_2025_main_00092','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',92,'CLAUSULA DECIMA — GARANTIA CONTRATUAL','Il. Seguro Garantia: a Apdlice de Seguro devera ser emitida por Instituigado autorizada pela SUSEP a operar no mercado securitario, que nao se encontre sob regime de Diregao Fiscal, Intervengao, Liquidagao Extrajudicial ou Fiscalizagao Especial, e que nao esteja cumprindo penalidade de suspensao imposta pela SUSEP;').
contract_source_location('doc_ocs_042_2025',92,pages([8])).
contract_provenance('c042_2025_main_00092','doc_ocs_042_2025',paragraphs([92])).
contract_provenance_page('c042_2025_main_00092','doc_ocs_042_2025',pages([8])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00093','CLAUSULA DECIMA — GARANTIA CONTRATUAL','a) O Instrumento de Apdlice de Seguro deve prever expressamente:').
clause_of('c042_2025_main_00093','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',93,'CLAUSULA DECIMA — GARANTIA CONTRATUAL','a) O Instrumento de Apdlice de Seguro deve prever expressamente:').
contract_source_location('doc_ocs_042_2025',93,pages([8])).
contract_provenance('c042_2025_main_00093','doc_ocs_042_2025',paragraphs([93])).
contract_provenance_page('c042_2025_main_00093','doc_ocs_042_2025',pages([8])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00094','CLAUSULA DECIMA — GARANTIA CONTRATUAL','a.1) responsabilidade da seguradora por todas e quaisquer multas de carater sancionatdrio aplicadas ao CONTRATADO;').
clause_of('c042_2025_main_00094','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',94,'CLAUSULA DECIMA — GARANTIA CONTRATUAL','a.1) responsabilidade da seguradora por todas e quaisquer multas de carater sancionatdrio aplicadas ao CONTRATADO;').
contract_source_location('doc_ocs_042_2025',94,pages([8])).
contract_provenance('c042_2025_main_00094','doc_ocs_042_2025',paragraphs([94])).
contract_provenance_page('c042_2025_main_00094','doc_ocs_042_2025',pages([8])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00095','CLAUSULA DECIMA — GARANTIA CONTRATUAL','a.2) vigéncia pelo prazo contratual;').
clause_of('c042_2025_main_00095','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',95,'CLAUSULA DECIMA — GARANTIA CONTRATUAL','a.2) vigéncia pelo prazo contratual;').
contract_source_location('doc_ocs_042_2025',95,pages([8])).
contract_provenance('c042_2025_main_00095','doc_ocs_042_2025',paragraphs([95])).
contract_provenance_page('c042_2025_main_00095','doc_ocs_042_2025',pages([8])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00096','CLAUSULA DECIMA — GARANTIA CONTRATUAL','a.3) prazo de 90 (noventa) dias, contados a partir do término da vigéncia contratual, para apuragado de _ eventual inadimplemento do CONTRATADO - ocorrido durante a vigéncia contratual -, e para a comunicagao da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes.').
clause_of('c042_2025_main_00096','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',96,'CLAUSULA DECIMA — GARANTIA CONTRATUAL','a.3) prazo de 90 (noventa) dias, contados a partir do término da vigéncia contratual, para apuragado de _ eventual inadimplemento do CONTRATADO - ocorrido durante a vigéncia contratual -, e para a comunicagao da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes.').
contract_source_location('doc_ocs_042_2025',96,pages([8])).
contract_provenance('c042_2025_main_00096','doc_ocs_042_2025',paragraphs([96])).
contract_provenance_page('c042_2025_main_00096','doc_ocs_042_2025',pages([8])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00097','CLAUSULA DECIMA — GARANTIA CONTRATUAL','lll. Fianga Bancaria: a Carta de Fianga devera ser emitida por Instituigao Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que nao se encontre em processo de liquidagao extrajudicial ou de intervengao do BACEN.').
clause_of('c042_2025_main_00097','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',97,'CLAUSULA DECIMA — GARANTIA CONTRATUAL','lll. Fianga Bancaria: a Carta de Fianga devera ser emitida por Instituigao Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que nao se encontre em processo de liquidagao extrajudicial ou de intervengao do BACEN.').
contract_source_location('doc_ocs_042_2025',97,pages([8])).
contract_provenance('c042_2025_main_00097','doc_ocs_042_2025',paragraphs([97])).
contract_provenance_page('c042_2025_main_00097','doc_ocs_042_2025',pages([8])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00098','CLAUSULA DECIMA — GARANTIA CONTRATUAL','a) O Instrumento de Fianga deve prever expressamente:').
clause_of('c042_2025_main_00098','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',98,'CLAUSULA DECIMA — GARANTIA CONTRATUAL','a) O Instrumento de Fianga deve prever expressamente:').
contract_source_location('doc_ocs_042_2025',98,pages([8])).
contract_provenance('c042_2025_main_00098','doc_ocs_042_2025',paragraphs([98])).
contract_provenance_page('c042_2025_main_00098','doc_ocs_042_2025',pages([8])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00099','CLAUSULA DECIMA — GARANTIA CONTRATUAL','a.1) renuncia expressa, pelo fiador, ao beneficio de ordem disposto no artigo 827 do Cédigo Civil;').
clause_of('c042_2025_main_00099','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',99,'CLAUSULA DECIMA — GARANTIA CONTRATUAL','a.1) renuncia expressa, pelo fiador, ao beneficio de ordem disposto no artigo 827 do Cédigo Civil;').
contract_source_location('doc_ocs_042_2025',99,pages([8])).
contract_provenance('c042_2025_main_00099','doc_ocs_042_2025',paragraphs([99])).
contract_provenance_page('c042_2025_main_00099','doc_ocs_042_2025',pages([8])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00100','CLAUSULA DECIMA — GARANTIA CONTRATUAL','a.2) vigéncia pelo prazo contratual;').
clause_of('c042_2025_main_00100','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',100,'CLAUSULA DECIMA — GARANTIA CONTRATUAL','a.2) vigéncia pelo prazo contratual;').
contract_source_location('doc_ocs_042_2025',100,pages([8])).
contract_provenance('c042_2025_main_00100','doc_ocs_042_2025',paragraphs([100])).
contract_provenance_page('c042_2025_main_00100','doc_ocs_042_2025',pages([8])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00101','CLAUSULA DECIMA — GARANTIA CONTRATUAL','a.3) prazo de 90 (noventa) dias, contados a partir do término da vigéncia contratual, para apuragao de_ eventual inadimplemento do CONTRATADO - ocorrido durante a vigéncia contratual -, e para a comunicagao do inadimplemento a Instituigao Financeira, observados os prazos prescricionais pertinentes.').
clause_of('c042_2025_main_00101','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',101,'CLAUSULA DECIMA — GARANTIA CONTRATUAL','a.3) prazo de 90 (noventa) dias, contados a partir do término da vigéncia contratual, para apuragao de_ eventual inadimplemento do CONTRATADO - ocorrido durante a vigéncia contratual -, e para a comunicagao do inadimplemento a Instituigao Financeira, observados os prazos prescricionais pertinentes.').
contract_source_location('doc_ocs_042_2025',101,pages([8])).
contract_provenance('c042_2025_main_00101','doc_ocs_042_2025',paragraphs([101])).
contract_provenance_page('c042_2025_main_00101','doc_ocs_042_2025',pages([8])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00102','CLAUSULA DECIMA — GARANTIA CONTRATUAL','Paragrafo Primeiro').
clause_of('c042_2025_main_00102','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',102,'CLAUSULA DECIMA — GARANTIA CONTRATUAL','Paragrafo Primeiro').
contract_source_location('doc_ocs_042_2025',102,pages([8])).
contract_provenance('c042_2025_main_00102','doc_ocs_042_2025',paragraphs([102])).
contract_provenance_page('c042_2025_main_00102','doc_ocs_042_2025',pages([8])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00103','CLAUSULA DECIMA — GARANTIA CONTRATUAL','O prazo previsto para a apresentagdo da garantia podera ser prorrogado, por igual periodo, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
clause_of('c042_2025_main_00103','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',103,'CLAUSULA DECIMA — GARANTIA CONTRATUAL','O prazo previsto para a apresentagdo da garantia podera ser prorrogado, por igual periodo, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
contract_source_location('doc_ocs_042_2025',103,pages([8])).
contract_provenance('c042_2025_main_00103','doc_ocs_042_2025',paragraphs([103])).
contract_provenance_page('c042_2025_main_00103','doc_ocs_042_2025',pages([8])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00104','CLAUSULA DECIMA — GARANTIA CONTRATUAL','Paragrafo Segundo').
clause_of('c042_2025_main_00104','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',104,'CLAUSULA DECIMA — GARANTIA CONTRATUAL','Paragrafo Segundo').
contract_source_location('doc_ocs_042_2025',104,pages([8])).
contract_provenance('c042_2025_main_00104','doc_ocs_042_2025',paragraphs([104])).
contract_provenance_page('c042_2025_main_00104','doc_ocs_042_2025',pages([8])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00105','CLAUSULA DECIMA — GARANTIA CONTRATUAL','Havendo majoracgao do prego contratado, decorrente de reajuste, repactuagao ou revisdo de pregos causada por alteragdes na legislagao tributaria, fica dispensada a atualizagao da garantia, salvo se o valor da atualizagao for igual ou superior ao').
clause_of('c042_2025_main_00105','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',105,'CLAUSULA DECIMA — GARANTIA CONTRATUAL','Havendo majoracgao do prego contratado, decorrente de reajuste, repactuagao ou revisdo de pregos causada por alteragdes na legislagao tributaria, fica dispensada a atualizagao da garantia, salvo se o valor da atualizagao for igual ou superior ao').
contract_source_location('doc_ocs_042_2025',105,pages([8])).
contract_provenance('c042_2025_main_00105','doc_ocs_042_2025',paragraphs([105])).
contract_provenance_page('c042_2025_main_00105','doc_ocs_042_2025',pages([8])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00106','CLAUSULA DECIMA — GARANTIA CONTRATUAL','Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3').
clause_of('c042_2025_main_00106','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',106,'CLAUSULA DECIMA — GARANTIA CONTRATUAL','Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3').
contract_source_location('doc_ocs_042_2025',106,pages([9])).
contract_provenance('c042_2025_main_00106','doc_ocs_042_2025',paragraphs([106])).
contract_provenance_page('c042_2025_main_00106','doc_ocs_042_2025',pages([9])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00107','CLAUSULA DECIMA — GARANTIA CONTRATUAL','patamar referenciado no inciso II do artigo 91 do Regulamento de Licitagées e Contratos do SISTEMA BNDES.').
clause_of('c042_2025_main_00107','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',107,'CLAUSULA DECIMA — GARANTIA CONTRATUAL','patamar referenciado no inciso II do artigo 91 do Regulamento de Licitagées e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_042_2025',107,pages([9])).
contract_provenance('c042_2025_main_00107','doc_ocs_042_2025',paragraphs([107])).
contract_provenance_page('c042_2025_main_00107','doc_ocs_042_2025',pages([9])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00108','CLAUSULA DECIMA — GARANTIA CONTRATUAL','Paragrafo Terceiro').
clause_of('c042_2025_main_00108','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',108,'CLAUSULA DECIMA — GARANTIA CONTRATUAL','Paragrafo Terceiro').
contract_source_location('doc_ocs_042_2025',108,pages([9])).
contract_provenance('c042_2025_main_00108','doc_ocs_042_2025',paragraphs([108])).
contract_provenance_page('c042_2025_main_00108','doc_ocs_042_2025',pages([9])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00109','CLAUSULA DECIMA — GARANTIA CONTRATUAL','Nos demais casos que demandem a complementacgao ou renovacao da garantia, tais como alteragao do objeto (aditivo quantitativo ou qualitativo), prorrogagao contratual, dentre outros, o CONTRATADO devera providencia-la no prazo estipulado pelo BNDES.').
clause_of('c042_2025_main_00109','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',109,'CLAUSULA DECIMA — GARANTIA CONTRATUAL','Nos demais casos que demandem a complementacgao ou renovacao da garantia, tais como alteragao do objeto (aditivo quantitativo ou qualitativo), prorrogagao contratual, dentre outros, o CONTRATADO devera providencia-la no prazo estipulado pelo BNDES.').
contract_source_location('doc_ocs_042_2025',109,pages([9])).
contract_provenance('c042_2025_main_00109','doc_ocs_042_2025',paragraphs([109])).
contract_provenance_page('c042_2025_main_00109','doc_ocs_042_2025',pages([9])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00110','CLAUSULA DECIMA — GARANTIA CONTRATUAL','Paragrafo Quarto').
clause_of('c042_2025_main_00110','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',110,'CLAUSULA DECIMA — GARANTIA CONTRATUAL','Paragrafo Quarto').
contract_source_location('doc_ocs_042_2025',110,pages([9])).
contract_provenance('c042_2025_main_00110','doc_ocs_042_2025',paragraphs([110])).
contract_provenance_page('c042_2025_main_00110','doc_ocs_042_2025',pages([9])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00111','CLAUSULA DECIMA — GARANTIA CONTRATUAL','Sempre que o contrato for garantido por fianga bancaria ou seguro garantia, o CONTRATADO deve obter do garantidor anuéncia em relagao a manutengao da garantia, no prazo de 10 (dez) dias uteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogavel por igual periodo a critério do BNDES.').
clause_of('c042_2025_main_00111','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',111,'CLAUSULA DECIMA — GARANTIA CONTRATUAL','Sempre que o contrato for garantido por fianga bancaria ou seguro garantia, o CONTRATADO deve obter do garantidor anuéncia em relagao a manutengao da garantia, no prazo de 10 (dez) dias uteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogavel por igual periodo a critério do BNDES.').
contract_source_location('doc_ocs_042_2025',111,pages([9])).
contract_provenance('c042_2025_main_00111','doc_ocs_042_2025',paragraphs([111])).
contract_provenance_page('c042_2025_main_00111','doc_ocs_042_2025',pages([9])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00112','CLAUSULA DECIMA — GARANTIA CONTRATUAL','Paragrafo Quinto').
clause_of('c042_2025_main_00112','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',112,'CLAUSULA DECIMA — GARANTIA CONTRATUAL','Paragrafo Quinto').
contract_source_location('doc_ocs_042_2025',112,pages([9])).
contract_provenance('c042_2025_main_00112','doc_ocs_042_2025',paragraphs([112])).
contract_provenance_page('c042_2025_main_00112','doc_ocs_042_2025',pages([9])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00113','CLAUSULA DECIMA — GARANTIA CONTRATUAL','A garantia contratual devera cobrir:').
clause_of('c042_2025_main_00113','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',113,'CLAUSULA DECIMA — GARANTIA CONTRATUAL','A garantia contratual devera cobrir:').
contract_source_location('doc_ocs_042_2025',113,pages([9])).
contract_provenance('c042_2025_main_00113','doc_ocs_042_2025',paragraphs([113])).
contract_provenance_page('c042_2025_main_00113','doc_ocs_042_2025',pages([9])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00114','CLAUSULA DECIMA — GARANTIA CONTRATUAL','I. todas as obrigagdes decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento;').
clause_of('c042_2025_main_00114','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',114,'CLAUSULA DECIMA — GARANTIA CONTRATUAL','I. todas as obrigagdes decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento;').
contract_source_location('doc_ocs_042_2025',114,pages([9])).
contract_provenance('c042_2025_main_00114','doc_ocs_042_2025',paragraphs([114])).
contract_provenance_page('c042_2025_main_00114','doc_ocs_042_2025',pages([9])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00115','CLAUSULA DECIMA — GARANTIA CONTRATUAL','Il. todas as obrigagdes relacionadas ao objeto principal, ainda que decorrentes de sua manutengado e/ou refazimento, bem como das medidas necessdrias a prevengao ordinaria de sinistros, prejuizos e danos em geral;').
clause_of('c042_2025_main_00115','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',115,'CLAUSULA DECIMA — GARANTIA CONTRATUAL','Il. todas as obrigagdes relacionadas ao objeto principal, ainda que decorrentes de sua manutengado e/ou refazimento, bem como das medidas necessdrias a prevengao ordinaria de sinistros, prejuizos e danos em geral;').
contract_source_location('doc_ocs_042_2025',115,pages([9])).
contract_provenance('c042_2025_main_00115','doc_ocs_042_2025',paragraphs([115])).
contract_provenance_page('c042_2025_main_00115','doc_ocs_042_2025',pages([9])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00116','CLAUSULA DECIMA — GARANTIA CONTRATUAL','Ill. prejuizos decorrentes de atos de corrupg¢ao praticados sem participagao dolosa do BNDES ou de seus representantes;').
clause_of('c042_2025_main_00116','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',116,'CLAUSULA DECIMA — GARANTIA CONTRATUAL','Ill. prejuizos decorrentes de atos de corrupg¢ao praticados sem participagao dolosa do BNDES ou de seus representantes;').
contract_source_location('doc_ocs_042_2025',116,pages([9])).
contract_provenance('c042_2025_main_00116','doc_ocs_042_2025',paragraphs([116])).
contract_provenance_page('c042_2025_main_00116','doc_ocs_042_2025',pages([9])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00117','CLAUSULA DECIMA — GARANTIA CONTRATUAL','IV. prejuizos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execugao do Contrato;').
clause_of('c042_2025_main_00117','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',117,'CLAUSULA DECIMA — GARANTIA CONTRATUAL','IV. prejuizos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execugao do Contrato;').
contract_source_location('doc_ocs_042_2025',117,pages([9])).
contract_provenance('c042_2025_main_00117','doc_ocs_042_2025',paragraphs([117])).
contract_provenance_page('c042_2025_main_00117','doc_ocs_042_2025',pages([9])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00118','CLAUSULA DECIMA — GARANTIA CONTRATUAL','V. multas moratdrias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO;').
clause_of('c042_2025_main_00118','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',118,'CLAUSULA DECIMA — GARANTIA CONTRATUAL','V. multas moratdrias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO;').
contract_source_location('doc_ocs_042_2025',118,pages([9])).
contract_provenance('c042_2025_main_00118','doc_ocs_042_2025',paragraphs([118])).
contract_provenance_page('c042_2025_main_00118','doc_ocs_042_2025',pages([9])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00119','CLAUSULA DECIMA — GARANTIA CONTRATUAL','VI. obrigagées trabalhistas e previdenciarias de qualquer natureza, nao adimplidas pelo CONTRATADO, quando 0 objeto contratual demandar cessao de mao de obra com dedicag¢ao exclusiva.').
clause_of('c042_2025_main_00119','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',119,'CLAUSULA DECIMA — GARANTIA CONTRATUAL','VI. obrigagées trabalhistas e previdenciarias de qualquer natureza, nao adimplidas pelo CONTRATADO, quando 0 objeto contratual demandar cessao de mao de obra com dedicag¢ao exclusiva.').
contract_source_location('doc_ocs_042_2025',119,pages([9])).
contract_provenance('c042_2025_main_00119','doc_ocs_042_2025',paragraphs([119])).
contract_provenance_page('c042_2025_main_00119','doc_ocs_042_2025',pages([9])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00120','CLAUSULA DECIMA — GARANTIA CONTRATUAL','Paragrafo Sexto').
clause_of('c042_2025_main_00120','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',120,'CLAUSULA DECIMA — GARANTIA CONTRATUAL','Paragrafo Sexto').
contract_source_location('doc_ocs_042_2025',120,pages([9])).
contract_provenance('c042_2025_main_00120','doc_ocs_042_2025',paragraphs([120])).
contract_provenance_page('c042_2025_main_00120','doc_ocs_042_2025',pages([9])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00121','CLAUSULA DECIMA — GARANTIA CONTRATUAL','Em caso de prorrogagao da vigéncia ou alteragao do objeto contratual, o CONTRATADO devera notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias Uteis, contados da formalizagao do respectivo Instrumento Contratual.').
clause_of('c042_2025_main_00121','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',121,'CLAUSULA DECIMA — GARANTIA CONTRATUAL','Em caso de prorrogagao da vigéncia ou alteragao do objeto contratual, o CONTRATADO devera notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias Uteis, contados da formalizagao do respectivo Instrumento Contratual.').
contract_source_location('doc_ocs_042_2025',121,pages([9])).
contract_provenance('c042_2025_main_00121','doc_ocs_042_2025',paragraphs([121])).
contract_provenance_page('c042_2025_main_00121','doc_ocs_042_2025',pages([9])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00122','CLAUSULA DECIMA — GARANTIA CONTRATUAL','Paragrafo Sétimo').
clause_of('c042_2025_main_00122','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',122,'CLAUSULA DECIMA — GARANTIA CONTRATUAL','Paragrafo Sétimo').
contract_source_location('doc_ocs_042_2025',122,pages([9])).
contract_provenance('c042_2025_main_00122','doc_ocs_042_2025',paragraphs([122])).
contract_provenance_page('c042_2025_main_00122','doc_ocs_042_2025',pages([9])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00123','CLAUSULA DECIMA — GARANTIA CONTRATUAL','Por se tratar de garantia contratual prestada em beneficio de uma Estatal, caso os documentos de caugao, fianga ou seguro fagam referéncia a Lei n° 8.666/1993 e/ou a Lei n° 14.133/2021, aplicam-se as disposigdes respectivas da Lei n° 13.303/2016, no que couber.').
clause_of('c042_2025_main_00123','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',123,'CLAUSULA DECIMA — GARANTIA CONTRATUAL','Por se tratar de garantia contratual prestada em beneficio de uma Estatal, caso os documentos de caugao, fianga ou seguro fagam referéncia a Lei n° 8.666/1993 e/ou a Lei n° 14.133/2021, aplicam-se as disposigdes respectivas da Lei n° 13.303/2016, no que couber.').
contract_source_location('doc_ocs_042_2025',123,pages([9])).
contract_provenance('c042_2025_main_00123','doc_ocs_042_2025',paragraphs([123])).
contract_provenance_page('c042_2025_main_00123','doc_ocs_042_2025',pages([9])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00124','CLAUSULA DECIMA — GARANTIA CONTRATUAL','Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3').
clause_of('c042_2025_main_00124','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',124,'CLAUSULA DECIMA — GARANTIA CONTRATUAL','Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3').
contract_source_location('doc_ocs_042_2025',124,pages([10])).
contract_provenance('c042_2025_main_00124','doc_ocs_042_2025',paragraphs([124])).
contract_provenance_page('c042_2025_main_00124','doc_ocs_042_2025',pages([10])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00125','CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','Além de outras obrigagdes estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei n° 13.303/2016, ou que entrarem em vigor, constituem obrigag6es do CONTRATADO:').
clause_of('c042_2025_main_00125','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',125,'CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','Além de outras obrigagdes estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei n° 13.303/2016, ou que entrarem em vigor, constituem obrigag6es do CONTRATADO:').
contract_source_location('doc_ocs_042_2025',125,pages([10])).
contract_provenance('c042_2025_main_00125','doc_ocs_042_2025',paragraphs([125])).
contract_provenance_page('c042_2025_main_00125','doc_ocs_042_2025',pages([10])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00126','CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','I. manter durante a vigéncia deste Contrato todas as condigées de habilitagao e a auséncia de impedimentos exigidas quando da contratagao, comprovando-as sempre que solicitado pelo BNDES;').
clause_of('c042_2025_main_00126','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',126,'CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','I. manter durante a vigéncia deste Contrato todas as condigées de habilitagao e a auséncia de impedimentos exigidas quando da contratagao, comprovando-as sempre que solicitado pelo BNDES;').
contract_source_location('doc_ocs_042_2025',126,pages([10])).
contract_provenance('c042_2025_main_00126','doc_ocs_042_2025',paragraphs([126])).
contract_provenance_page('c042_2025_main_00126','doc_ocs_042_2025',pages([10])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00127','CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','Il. comunicar a imposigao de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitagao;').
clause_of('c042_2025_main_00127','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',127,'CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','Il. comunicar a imposigao de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitagao;').
contract_source_location('doc_ocs_042_2025',127,pages([10])).
contract_provenance('c042_2025_main_00127','doc_ocs_042_2025',paragraphs([127])).
contract_provenance_page('c042_2025_main_00127','doc_ocs_042_2025',pages([10])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00128','CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','Ill. reparar, corrigir, remover, reconstruir ou substituir, As suas expensas, no total ou em parte, 0 objeto do Contrato em que se verificarem vicios, defeitos ou incorregées decorrentes da execugao;').
clause_of('c042_2025_main_00128','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',128,'CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','Ill. reparar, corrigir, remover, reconstruir ou substituir, As suas expensas, no total ou em parte, 0 objeto do Contrato em que se verificarem vicios, defeitos ou incorregées decorrentes da execugao;').
contract_source_location('doc_ocs_042_2025',128,pages([10])).
contract_provenance('c042_2025_main_00128','doc_ocs_042_2025',paragraphs([128])).
contract_provenance_page('c042_2025_main_00128','doc_ocs_042_2025',pages([10])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00129','CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','IV. reparar todos os danos e prejuizos causados ao BNDES ou a terceiros, nao restando excluida ou reduzida esta responsabilidade pela presenga de fiscalizagao ou pelo acompanhamento da execugao por parte do Gestor do Contrato;').
clause_of('c042_2025_main_00129','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',129,'CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','IV. reparar todos os danos e prejuizos causados ao BNDES ou a terceiros, nao restando excluida ou reduzida esta responsabilidade pela presenga de fiscalizagao ou pelo acompanhamento da execugao por parte do Gestor do Contrato;').
contract_source_location('doc_ocs_042_2025',129,pages([10])).
contract_provenance('c042_2025_main_00129','doc_ocs_042_2025',paragraphs([129])).
contract_provenance_page('c042_2025_main_00129','doc_ocs_042_2025',pages([10])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00130','CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovagao de sua regularidade;').
clause_of('c042_2025_main_00130','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',130,'CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovagao de sua regularidade;').
contract_source_location('doc_ocs_042_2025',130,pages([10])).
contract_provenance('c042_2025_main_00130','doc_ocs_042_2025',paragraphs([130])).
contract_provenance_page('c042_2025_main_00130','doc_ocs_042_2025',pages([10])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00131','CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','VI. assumir a responsabilidade integral por quaisquer 6nus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislagao aplicavel;').
clause_of('c042_2025_main_00131','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',131,'CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','VI. assumir a responsabilidade integral por quaisquer 6nus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislagao aplicavel;').
contract_source_location('doc_ocs_042_2025',131,pages([10])).
contract_provenance('c042_2025_main_00131','doc_ocs_042_2025',paragraphs([131])).
contract_provenance_page('c042_2025_main_00131','doc_ocs_042_2025',pages([10])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00132','CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusdo obrigatéria do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar n° 123/2006, se o CONTRATADO, quando optante:').
clause_of('c042_2025_main_00132','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',132,'CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusdo obrigatéria do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar n° 123/2006, se o CONTRATADO, quando optante:').
contract_source_location('doc_ocs_042_2025',132,pages([10])).
contract_provenance('c042_2025_main_00132','doc_ocs_042_2025',paragraphs([132])).
contract_provenance_page('c042_2025_main_00132','doc_ocs_042_2025',pages([10])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00133','CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','a) extrapolar o limite de receita bruta anual previsto no artigo 3° da Lei Complementar n° 123/2006, ao longo da vigéncia deste Contrato; ou').
clause_of('c042_2025_main_00133','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',133,'CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','a) extrapolar o limite de receita bruta anual previsto no artigo 3° da Lei Complementar n° 123/2006, ao longo da vigéncia deste Contrato; ou').
contract_source_location('doc_ocs_042_2025',133,pages([10])).
contract_provenance('c042_2025_main_00133','doc_ocs_042_2025',paragraphs([133])).
contract_provenance_page('c042_2025_main_00133','doc_ocs_042_2025',pages([10])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00134','CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','b) enquadrar-se em alguma das situagdes previstas no artigo 17 da Lei Complementar n° 123/2006;').
clause_of('c042_2025_main_00134','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',134,'CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','b) enquadrar-se em alguma das situagdes previstas no artigo 17 da Lei Complementar n° 123/2006;').
contract_source_location('doc_ocs_042_2025',134,pages([10])).
contract_provenance('c042_2025_main_00134','doc_ocs_042_2025',paragraphs([134])).
contract_provenance_page('c042_2025_main_00134','doc_ocs_042_2025',pages([10])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00135','CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','VIll. permitir vistorias e acompanhamento da execugao do objeto pelo Gestor do Contrato;').
clause_of('c042_2025_main_00135','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',135,'CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','VIll. permitir vistorias e acompanhamento da execugao do objeto pelo Gestor do Contrato;').
contract_source_location('doc_ocs_042_2025',135,pages([10])).
contract_provenance('c042_2025_main_00135','doc_ocs_042_2025',paragraphs([135])).
contract_provenance_page('c042_2025_main_00135','doc_ocs_042_2025',pages([10])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00136','CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','IX. obedecer as instrugdes e aos procedimentos, estabelecidos pelo BNDES, para a adequada execug¢ao do Contrato;').
clause_of('c042_2025_main_00136','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',136,'CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','IX. obedecer as instrugdes e aos procedimentos, estabelecidos pelo BNDES, para a adequada execug¢ao do Contrato;').
contract_source_location('doc_ocs_042_2025',136,pages([10])).
contract_provenance('c042_2025_main_00136','doc_ocs_042_2025',paragraphs([136])).
contract_provenance_page('c042_2025_main_00136','doc_ocs_042_2025',pages([10])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00137','CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','X. designar 01 (um) preposto como responsavel pelo Contrato firmado com o BNDES, para participar de eventuais reunides e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigagées previstas neste Instrumento;').
clause_of('c042_2025_main_00137','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',137,'CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','X. designar 01 (um) preposto como responsavel pelo Contrato firmado com o BNDES, para participar de eventuais reunides e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigagées previstas neste Instrumento;').
contract_source_location('doc_ocs_042_2025',137,pages([10])).
contract_provenance('c042_2025_main_00137','doc_ocs_042_2025',paragraphs([137])).
contract_provenance_page('c042_2025_main_00137','doc_ocs_042_2025',pages([10])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00138','CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','XI. fornecer informagées para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climatico, relacionados ao objeto do contrato.').
clause_of('c042_2025_main_00138','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',138,'CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','XI. fornecer informagées para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climatico, relacionados ao objeto do contrato.').
contract_source_location('doc_ocs_042_2025',138,pages([10])).
contract_provenance('c042_2025_main_00138','doc_ocs_042_2025',paragraphs([138])).
contract_provenance_page('c042_2025_main_00138','doc_ocs_042_2025',pages([10])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00139','CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','XII. apresentar, em até 10 (dez) dias Uteis apds a convocagao, a Declaragao de Informagdes para Fornecimento - DIF, adequadamente preenchida, sob pena de').
clause_of('c042_2025_main_00139','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',139,'CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','XII. apresentar, em até 10 (dez) dias Uteis apds a convocagao, a Declaragao de Informagdes para Fornecimento - DIF, adequadamente preenchida, sob pena de').
contract_source_location('doc_ocs_042_2025',139,pages([10])).
contract_provenance('c042_2025_main_00139','doc_ocs_042_2025',paragraphs([139])).
contract_provenance_page('c042_2025_main_00139','doc_ocs_042_2025',pages([10])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00140','CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3').
clause_of('c042_2025_main_00140','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',140,'CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3').
contract_source_location('doc_ocs_042_2025',140,pages([11])).
contract_provenance('c042_2025_main_00140','doc_ocs_042_2025',paragraphs([140])).
contract_provenance_page('c042_2025_main_00140','doc_ocs_042_2025',pages([11])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00141','CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','instauragao de procedimento punitivo para aplicagao de penalidade, e de retencao tributaria, pelo BNDES, nos casos previstos em lei, da aliquota que entender adequada;').
clause_of('c042_2025_main_00141','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',141,'CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','instauragao de procedimento punitivo para aplicagao de penalidade, e de retencao tributaria, pelo BNDES, nos casos previstos em lei, da aliquota que entender adequada;').
contract_source_location('doc_ocs_042_2025',141,pages([11])).
contract_provenance('c042_2025_main_00141','doc_ocs_042_2025',paragraphs([141])).
contract_provenance_page('c042_2025_main_00141','doc_ocs_042_2025',pages([11])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00142','CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','a) as informacées inseridas na Declaragao de Informagées para Fornecimento — DIF nao deverao divergir das constantes do documento fiscal ou equivalente legal;').
clause_of('c042_2025_main_00142','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',142,'CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','a) as informacées inseridas na Declaragao de Informagées para Fornecimento — DIF nao deverao divergir das constantes do documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_042_2025',142,pages([11])).
contract_provenance('c042_2025_main_00142','doc_ocs_042_2025',paragraphs([142])).
contract_provenance_page('c042_2025_main_00142','doc_ocs_042_2025',pages([11])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00143','CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','XIll. garantir que o objeto do Contrato nao infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsavel pelos prejuizos, inclusive honorarios de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusagao da espécie, podendo o CONTRATADO ser instado a intervir no processo;').
clause_of('c042_2025_main_00143','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',143,'CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','XIll. garantir que o objeto do Contrato nao infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsavel pelos prejuizos, inclusive honorarios de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusagao da espécie, podendo o CONTRATADO ser instado a intervir no processo;').
contract_source_location('doc_ocs_042_2025',143,pages([11])).
contract_provenance('c042_2025_main_00143','doc_ocs_042_2025',paragraphs([143])).
contract_provenance_page('c042_2025_main_00143','doc_ocs_042_2025',pages([11])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00144','CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','XIV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providéncias aplicaveis ao término da vigéncia deste Contrato;').
clause_of('c042_2025_main_00144','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',144,'CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','XIV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providéncias aplicaveis ao término da vigéncia deste Contrato;').
contract_source_location('doc_ocs_042_2025',144,pages([11])).
contract_provenance('c042_2025_main_00144','doc_ocs_042_2025',paragraphs([144])).
contract_provenance_page('c042_2025_main_00144','doc_ocs_042_2025',pages([11])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00145','CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','XV. Além das obrigagd6es usualmente aplicadas a CONTRATADA, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informagées atinentes aos servicos prestados, bem como as suas dependéncias, nos termos do § 1° do artigo 33 da Resolugao CMN n° 4.557/2017.').
clause_of('c042_2025_main_00145','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',145,'CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','XV. Além das obrigagd6es usualmente aplicadas a CONTRATADA, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informagées atinentes aos servicos prestados, bem como as suas dependéncias, nos termos do § 1° do artigo 33 da Resolugao CMN n° 4.557/2017.').
contract_source_location('doc_ocs_042_2025',145,pages([11])).
contract_provenance('c042_2025_main_00145','doc_ocs_042_2025',paragraphs([145])).
contract_provenance_page('c042_2025_main_00145','doc_ocs_042_2025',pages([11])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00146','CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','XVI. Nao efetuar a compilagao reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por forga do servico;').
clause_of('c042_2025_main_00146','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',146,'CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','XVI. Nao efetuar a compilagao reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por forga do servico;').
contract_source_location('doc_ocs_042_2025',146,pages([11])).
contract_provenance('c042_2025_main_00146','doc_ocs_042_2025',paragraphs([146])).
contract_provenance_page('c042_2025_main_00146','doc_ocs_042_2025',pages([11])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00147','CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','XVII. Nao usar, copiar, duplicar ou de alguma outra forma reproduzir ou reter todas ou quaisquer informagdes do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES;').
clause_of('c042_2025_main_00147','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',147,'CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','XVII. Nao usar, copiar, duplicar ou de alguma outra forma reproduzir ou reter todas ou quaisquer informagdes do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES;').
contract_source_location('doc_ocs_042_2025',147,pages([11])).
contract_provenance('c042_2025_main_00147','doc_ocs_042_2025',paragraphs([147])).
contract_provenance_page('c042_2025_main_00147','doc_ocs_042_2025',pages([11])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00148','CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','XVIII. Notificar prontamente ao BNDES qualquer divulgagao ou uso nao autorizado de informagées que porventura tomar conhecimento, adotando todas as medidas recomendadas pelo BNDES para remediar qualquer divulgagao ou uso;').
clause_of('c042_2025_main_00148','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',148,'CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','XVIII. Notificar prontamente ao BNDES qualquer divulgagao ou uso nao autorizado de informagées que porventura tomar conhecimento, adotando todas as medidas recomendadas pelo BNDES para remediar qualquer divulgagao ou uso;').
contract_source_location('doc_ocs_042_2025',148,pages([11])).
contract_provenance('c042_2025_main_00148','doc_ocs_042_2025',paragraphs([148])).
contract_provenance_page('c042_2025_main_00148','doc_ocs_042_2025',pages([11])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00149','CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','XIX. Garantir que as pessoas com acesso a qualquer parte das informagdes do BNDES estejam avisadas de sua natureza confidencial e das obrigagées relacionadas a este fato;').
clause_of('c042_2025_main_00149','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',149,'CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','XIX. Garantir que as pessoas com acesso a qualquer parte das informagdes do BNDES estejam avisadas de sua natureza confidencial e das obrigagées relacionadas a este fato;').
contract_source_location('doc_ocs_042_2025',149,pages([11])).
contract_provenance('c042_2025_main_00149','doc_ocs_042_2025',paragraphs([149])).
contract_provenance_page('c042_2025_main_00149','doc_ocs_042_2025',pages([11])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00150','CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','XX. Cumprir e obedecer a Politica Corporativa de Seguranga da Informagao do BNDES, cuja copia sera disponibilizada para a CONTRATADA apos a assinatura do CONTRATO e dos devidos Termos de Confidencialidade;').
clause_of('c042_2025_main_00150','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',150,'CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','XX. Cumprir e obedecer a Politica Corporativa de Seguranga da Informagao do BNDES, cuja copia sera disponibilizada para a CONTRATADA apos a assinatura do CONTRATO e dos devidos Termos de Confidencialidade;').
contract_source_location('doc_ocs_042_2025',150,pages([11])).
contract_provenance('c042_2025_main_00150','doc_ocs_042_2025',paragraphs([150])).
contract_provenance_page('c042_2025_main_00150','doc_ocs_042_2025',pages([11])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00151','CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','XXI. Indicar seus dados de enderego, telefone, fax e e-mail, mantendo-os atualizados perante o BNDES durante toda a vigéncia do CONTRATO;').
clause_of('c042_2025_main_00151','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',151,'CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','XXI. Indicar seus dados de enderego, telefone, fax e e-mail, mantendo-os atualizados perante o BNDES durante toda a vigéncia do CONTRATO;').
contract_source_location('doc_ocs_042_2025',151,pages([11])).
contract_provenance('c042_2025_main_00151','doc_ocs_042_2025',paragraphs([151])).
contract_provenance_page('c042_2025_main_00151','doc_ocs_042_2025',pages([11])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00152','CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','XXII. Notificar ao BNDES, por escrito, quaisquer fatos que possam pdr em risco a execucao do presente objeto;').
clause_of('c042_2025_main_00152','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',152,'CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','XXII. Notificar ao BNDES, por escrito, quaisquer fatos que possam pdr em risco a execucao do presente objeto;').
contract_source_location('doc_ocs_042_2025',152,pages([11])).
contract_provenance('c042_2025_main_00152','doc_ocs_042_2025',paragraphs([152])).
contract_provenance_page('c042_2025_main_00152','doc_ocs_042_2025',pages([11])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00153','CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','XXIII. Observar, durante a execugao dos servigos contratados, o fiel cumprimento das leis federais, estaduais e municipais vigentes ou que venham a viger, sendo a Unica responsavel pelas infrag6es que venham a ser cometidas;').
clause_of('c042_2025_main_00153','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',153,'CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','XXIII. Observar, durante a execugao dos servigos contratados, o fiel cumprimento das leis federais, estaduais e municipais vigentes ou que venham a viger, sendo a Unica responsavel pelas infrag6es que venham a ser cometidas;').
contract_source_location('doc_ocs_042_2025',153,pages([11])).
contract_provenance('c042_2025_main_00153','doc_ocs_042_2025',paragraphs([153])).
contract_provenance_page('c042_2025_main_00153','doc_ocs_042_2025',pages([11])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00154','CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3').
clause_of('c042_2025_main_00154','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',154,'CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3').
contract_source_location('doc_ocs_042_2025',154,pages([12])).
contract_provenance('c042_2025_main_00154','doc_ocs_042_2025',paragraphs([154])).
contract_provenance_page('c042_2025_main_00154','doc_ocs_042_2025',pages([12])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00155','CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','XXIV. Limitar o acesso as informagdes aos seus gerentes, diretores, empregados e outros profissionais que estejam desempenhando ou supervisionando os trabalhos decorrentes do CONTRATO;').
clause_of('c042_2025_main_00155','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',155,'CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','XXIV. Limitar o acesso as informagdes aos seus gerentes, diretores, empregados e outros profissionais que estejam desempenhando ou supervisionando os trabalhos decorrentes do CONTRATO;').
contract_source_location('doc_ocs_042_2025',155,pages([12])).
contract_provenance('c042_2025_main_00155','doc_ocs_042_2025',paragraphs([155])).
contract_provenance_page('c042_2025_main_00155','doc_ocs_042_2025',pages([12])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00156','CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','XXV. Adotar medidas de seguranga adequadas, no ambito das atividades sob seu controle, para a manutengao do sigilo referido no subitem anterior desta Clausula;').
clause_of('c042_2025_main_00156','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',156,'CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','XXV. Adotar medidas de seguranga adequadas, no ambito das atividades sob seu controle, para a manutengao do sigilo referido no subitem anterior desta Clausula;').
contract_source_location('doc_ocs_042_2025',156,pages([12])).
contract_provenance('c042_2025_main_00156','doc_ocs_042_2025',paragraphs([156])).
contract_provenance_page('c042_2025_main_00156','doc_ocs_042_2025',pages([12])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00157','CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','XXVI. Apresentar, antes do inicio da prestagao dos servigos, Termo de Confidencialidade - Representante, cuja minuta é apresentada no TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL, assinado por seus representantes legais;').
clause_of('c042_2025_main_00157','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',157,'CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','XXVI. Apresentar, antes do inicio da prestagao dos servigos, Termo de Confidencialidade - Representante, cuja minuta é apresentada no TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL, assinado por seus representantes legais;').
contract_source_location('doc_ocs_042_2025',157,pages([12])).
contract_provenance('c042_2025_main_00157','doc_ocs_042_2025',paragraphs([157])).
contract_provenance_page('c042_2025_main_00157','doc_ocs_042_2025',pages([12])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00158','CLAUSULA DECIMA SEGUNDA - CONDUTA ETICA DO CONTRATADO E DO','BNDES').
clause_of('c042_2025_main_00158','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',158,'CLAUSULA DECIMA SEGUNDA - CONDUTA ETICA DO CONTRATADO E DO','BNDES').
contract_source_location('doc_ocs_042_2025',158,pages([12])).
contract_provenance('c042_2025_main_00158','doc_ocs_042_2025',paragraphs([158])).
contract_provenance_page('c042_2025_main_00158','doc_ocs_042_2025',pages([12])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00159','CLAUSULA DECIMA SEGUNDA - CONDUTA ETICA DO CONTRATADO E DO','O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relagdes publico-privadas, agindo de boa-fé e de acordo com os principios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
clause_of('c042_2025_main_00159','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',159,'CLAUSULA DECIMA SEGUNDA - CONDUTA ETICA DO CONTRATADO E DO','O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relagdes publico-privadas, agindo de boa-fé e de acordo com os principios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
contract_source_location('doc_ocs_042_2025',159,pages([12])).
contract_provenance('c042_2025_main_00159','doc_ocs_042_2025',paragraphs([159])).
contract_provenance_page('c042_2025_main_00159','doc_ocs_042_2025',pages([12])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00160','CLAUSULA DECIMA SEGUNDA - CONDUTA ETICA DO CONTRATADO E DO','Paragrafo Primeiro Em atendimento ao disposto no caput desta Clausula, o CONTRATADO obriga-se, inclusive, a:').
clause_of('c042_2025_main_00160','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',160,'CLAUSULA DECIMA SEGUNDA - CONDUTA ETICA DO CONTRATADO E DO','Paragrafo Primeiro Em atendimento ao disposto no caput desta Clausula, o CONTRATADO obriga-se, inclusive, a:').
contract_source_location('doc_ocs_042_2025',160,pages([12])).
contract_provenance('c042_2025_main_00160','doc_ocs_042_2025',paragraphs([160])).
contract_provenance_page('c042_2025_main_00160','doc_ocs_042_2025',pages([12])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00161','CLAUSULA DECIMA SEGUNDA - CONDUTA ETICA DO CONTRATADO E DO','I. nao oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniaria ou de outra natureza, consistente em fraude, ato de corrupgao ou qualquer outra violagao de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazé-lo;').
clause_of('c042_2025_main_00161','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',161,'CLAUSULA DECIMA SEGUNDA - CONDUTA ETICA DO CONTRATADO E DO','I. nao oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniaria ou de outra natureza, consistente em fraude, ato de corrupgao ou qualquer outra violagao de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazé-lo;').
contract_source_location('doc_ocs_042_2025',161,pages([12])).
contract_provenance('c042_2025_main_00161','doc_ocs_042_2025',paragraphs([161])).
contract_provenance_page('c042_2025_main_00161','doc_ocs_042_2025',pages([12])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00162','CLAUSULA DECIMA SEGUNDA - CONDUTA ETICA DO CONTRATADO E DO','IL. impedir o favorecimento ou a participagao de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiarias) na execugao do objeto do presente Contrato;').
clause_of('c042_2025_main_00162','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',162,'CLAUSULA DECIMA SEGUNDA - CONDUTA ETICA DO CONTRATADO E DO','IL. impedir o favorecimento ou a participagao de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiarias) na execugao do objeto do presente Contrato;').
contract_source_location('doc_ocs_042_2025',162,pages([12])).
contract_provenance('c042_2025_main_00162','doc_ocs_042_2025',paragraphs([162])).
contract_provenance_page('c042_2025_main_00162','doc_ocs_042_2025',pages([12])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00163','CLAUSULA DECIMA SEGUNDA - CONDUTA ETICA DO CONTRATADO E DO','Ill. providenciar para que nao sejam alocados, na execug¢ao dos servicos, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar 0 c6njuge, © companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
clause_of('c042_2025_main_00163','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',163,'CLAUSULA DECIMA SEGUNDA - CONDUTA ETICA DO CONTRATADO E DO','Ill. providenciar para que nao sejam alocados, na execug¢ao dos servicos, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar 0 c6njuge, © companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
contract_source_location('doc_ocs_042_2025',163,pages([12])).
contract_provenance('c042_2025_main_00163','doc_ocs_042_2025',paragraphs([163])).
contract_provenance_page('c042_2025_main_00163','doc_ocs_042_2025',pages([12])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00164','CLAUSULA DECIMA SEGUNDA - CONDUTA ETICA DO CONTRATADO E DO','IV. observar a Politica para Transagdes com Partes Relacionadas e o Cddigo de Etica do Sistema BNDES vigentes ao tempo da contratagdo, bem como a Politica Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execugao do objeto e eventuais subcontratados pautem seu comportamento e sua atuagao pelos principios neles constantes;').
clause_of('c042_2025_main_00164','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',164,'CLAUSULA DECIMA SEGUNDA - CONDUTA ETICA DO CONTRATADO E DO','IV. observar a Politica para Transagdes com Partes Relacionadas e o Cddigo de Etica do Sistema BNDES vigentes ao tempo da contratagdo, bem como a Politica Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execugao do objeto e eventuais subcontratados pautem seu comportamento e sua atuagao pelos principios neles constantes;').
contract_source_location('doc_ocs_042_2025',164,pages([12])).
contract_provenance('c042_2025_main_00164','doc_ocs_042_2025',paragraphs([164])).
contract_provenance_page('c042_2025_main_00164','doc_ocs_042_2025',pages([12])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00165','CLAUSULA DECIMA SEGUNDA - CONDUTA ETICA DO CONTRATADO E DO','V. adotar, na execugao dos servigos, boas praticas de sustentabilidade ambiental, de otimizagao de recursos, de redugao de desperdicios e de redugao da poluigao;').
clause_of('c042_2025_main_00165','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',165,'CLAUSULA DECIMA SEGUNDA - CONDUTA ETICA DO CONTRATADO E DO','V. adotar, na execugao dos servigos, boas praticas de sustentabilidade ambiental, de otimizagao de recursos, de redugao de desperdicios e de redugao da poluigao;').
contract_source_location('doc_ocs_042_2025',165,pages([12])).
contract_provenance('c042_2025_main_00165','doc_ocs_042_2025',paragraphs([165])).
contract_provenance_page('c042_2025_main_00165','doc_ocs_042_2025',pages([12])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00166','CLAUSULA DECIMA SEGUNDA - CONDUTA ETICA DO CONTRATADO E DO','Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3').
clause_of('c042_2025_main_00166','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',166,'CLAUSULA DECIMA SEGUNDA - CONDUTA ETICA DO CONTRATADO E DO','Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3').
contract_source_location('doc_ocs_042_2025',166,pages([13])).
contract_provenance('c042_2025_main_00166','doc_ocs_042_2025',paragraphs([166])).
contract_provenance_page('c042_2025_main_00166','doc_ocs_042_2025',pages([13])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00167','CLAUSULA DECIMA SEGUNDA - CONDUTA ETICA DO CONTRATADO E DO','VI. informar imediatamente ao BNDES a ocorréncia de potencial situagao de conflito de interesses, comunicando na mesma oportunidade as medidas que serao adotadas para o tratamento da questao; e').
clause_of('c042_2025_main_00167','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',167,'CLAUSULA DECIMA SEGUNDA - CONDUTA ETICA DO CONTRATADO E DO','VI. informar imediatamente ao BNDES a ocorréncia de potencial situagao de conflito de interesses, comunicando na mesma oportunidade as medidas que serao adotadas para o tratamento da questao; e').
contract_source_location('doc_ocs_042_2025',167,pages([13])).
contract_provenance('c042_2025_main_00167','doc_ocs_042_2025',paragraphs([167])).
contract_provenance_page('c042_2025_main_00167','doc_ocs_042_2025',pages([13])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00168','CLAUSULA DECIMA SEGUNDA - CONDUTA ETICA DO CONTRATADO E DO','VII. notificar imediatamente o BNDES sobre qualquer investigagao ou procedimento iniciado por autoridade governamental relacionado a violagao de Leis Anticorrupgao (nacional ou estrangeira) e/ou de obrigagdes da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu servico, incluindo subcontratados, referentes a este Contrato.').
clause_of('c042_2025_main_00168','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',168,'CLAUSULA DECIMA SEGUNDA - CONDUTA ETICA DO CONTRATADO E DO','VII. notificar imediatamente o BNDES sobre qualquer investigagao ou procedimento iniciado por autoridade governamental relacionado a violagao de Leis Anticorrupgao (nacional ou estrangeira) e/ou de obrigagdes da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu servico, incluindo subcontratados, referentes a este Contrato.').
contract_source_location('doc_ocs_042_2025',168,pages([13])).
contract_provenance('c042_2025_main_00168','doc_ocs_042_2025',paragraphs([168])).
contract_provenance_page('c042_2025_main_00168','doc_ocs_042_2025',pages([13])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00169','CLAUSULA DECIMA SEGUNDA - CONDUTA ETICA DO CONTRATADO E DO','Paragrafo Segundo').
clause_of('c042_2025_main_00169','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',169,'CLAUSULA DECIMA SEGUNDA - CONDUTA ETICA DO CONTRATADO E DO','Paragrafo Segundo').
contract_source_location('doc_ocs_042_2025',169,pages([13])).
contract_provenance('c042_2025_main_00169','doc_ocs_042_2025',paragraphs([169])).
contract_provenance_page('c042_2025_main_00169','doc_ocs_042_2025',pages([13])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00170','CLAUSULA DECIMA SEGUNDA - CONDUTA ETICA DO CONTRATADO E DO','O BNDES recomenda, ao CONTRATADO, considerar em suas praticas de gestao a implantagao de programa de integridade estruturado, voltado a prevengao, deteccgao e remediagao da ocorréncia de fraudes e atos de corrupgao.').
clause_of('c042_2025_main_00170','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',170,'CLAUSULA DECIMA SEGUNDA - CONDUTA ETICA DO CONTRATADO E DO','O BNDES recomenda, ao CONTRATADO, considerar em suas praticas de gestao a implantagao de programa de integridade estruturado, voltado a prevengao, deteccgao e remediagao da ocorréncia de fraudes e atos de corrupgao.').
contract_source_location('doc_ocs_042_2025',170,pages([13])).
contract_provenance('c042_2025_main_00170','doc_ocs_042_2025',paragraphs([170])).
contract_provenance_page('c042_2025_main_00170','doc_ocs_042_2025',pages([13])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00171','CLAUSULA DECIMA SEGUNDA - CONDUTA ETICA DO CONTRATADO E DO','Paragrafo Terceiro').
clause_of('c042_2025_main_00171','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',171,'CLAUSULA DECIMA SEGUNDA - CONDUTA ETICA DO CONTRATADO E DO','Paragrafo Terceiro').
contract_source_location('doc_ocs_042_2025',171,pages([13])).
contract_provenance('c042_2025_main_00171','doc_ocs_042_2025',paragraphs([171])).
contract_provenance_page('c042_2025_main_00171','doc_ocs_042_2025',pages([13])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00172','CLAUSULA DECIMA SEGUNDA - CONDUTA ETICA DO CONTRATADO E DO','Verificada uma das situagdes mencionadas nos incisos Il e Ill do Paragrafo Primeiro desta Clausula, compete ao CONTRATADO afastar imediatamente da execugao do Contrato os agentes que impliquem a ocorréncia dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuizo de apuragao de sua responsabilidade, caso tenha agido de ma-fé.').
clause_of('c042_2025_main_00172','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',172,'CLAUSULA DECIMA SEGUNDA - CONDUTA ETICA DO CONTRATADO E DO','Verificada uma das situagdes mencionadas nos incisos Il e Ill do Paragrafo Primeiro desta Clausula, compete ao CONTRATADO afastar imediatamente da execugao do Contrato os agentes que impliquem a ocorréncia dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuizo de apuragao de sua responsabilidade, caso tenha agido de ma-fé.').
contract_source_location('doc_ocs_042_2025',172,pages([13])).
contract_provenance('c042_2025_main_00172','doc_ocs_042_2025',paragraphs([172])).
contract_provenance_page('c042_2025_main_00172','doc_ocs_042_2025',pages([13])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00173','CLAUSULA DECIMA SEGUNDA - CONDUTA ETICA DO CONTRATADO E DO','Paragrafo Quarto').
clause_of('c042_2025_main_00173','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',173,'CLAUSULA DECIMA SEGUNDA - CONDUTA ETICA DO CONTRATADO E DO','Paragrafo Quarto').
contract_source_location('doc_ocs_042_2025',173,pages([13])).
contract_provenance('c042_2025_main_00173','doc_ocs_042_2025',paragraphs([173])).
contract_provenance_page('c042_2025_main_00173','doc_ocs_042_2025',pages([13])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00174','CLAUSULA DECIMA SEGUNDA - CONDUTA ETICA DO CONTRATADO E DO','O CONTRATADO deciara ter conhecimento do Codigo de Etica do Sistema BNDES, bem como da Politica Corporativa de Integridade do Sistema BNDES, que poderao ser consultados por intermédio do sitio eletr6nico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
clause_of('c042_2025_main_00174','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',174,'CLAUSULA DECIMA SEGUNDA - CONDUTA ETICA DO CONTRATADO E DO','O CONTRATADO deciara ter conhecimento do Codigo de Etica do Sistema BNDES, bem como da Politica Corporativa de Integridade do Sistema BNDES, que poderao ser consultados por intermédio do sitio eletr6nico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
contract_source_location('doc_ocs_042_2025',174,pages([13])).
contract_provenance('c042_2025_main_00174','doc_ocs_042_2025',paragraphs([174])).
contract_provenance_page('c042_2025_main_00174','doc_ocs_042_2025',pages([13])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00175','CLAUSULA DECIMA SEGUNDA - CONDUTA ETICA DO CONTRATADO E DO','Paragrafo Quinto').
clause_of('c042_2025_main_00175','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',175,'CLAUSULA DECIMA SEGUNDA - CONDUTA ETICA DO CONTRATADO E DO','Paragrafo Quinto').
contract_source_location('doc_ocs_042_2025',175,pages([13])).
contract_provenance('c042_2025_main_00175','doc_ocs_042_2025',paragraphs([175])).
contract_provenance_page('c042_2025_main_00175','doc_ocs_042_2025',pages([13])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00176','CLAUSULA DECIMA SEGUNDA - CONDUTA ETICA DO CONTRATADO E DO','Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislagao vigente podem ser denunciados a Ouvidoria por qualquer cidadao através dos seguintes canais: pagina na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro — Ru); e telefone (0800 702 6307).').
clause_of('c042_2025_main_00176','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',176,'CLAUSULA DECIMA SEGUNDA - CONDUTA ETICA DO CONTRATADO E DO','Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislagao vigente podem ser denunciados a Ouvidoria por qualquer cidadao através dos seguintes canais: pagina na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro — Ru); e telefone (0800 702 6307).').
contract_source_location('doc_ocs_042_2025',176,pages([13])).
contract_provenance('c042_2025_main_00176','doc_ocs_042_2025',paragraphs([176])).
contract_provenance_page('c042_2025_main_00176','doc_ocs_042_2025',pages([13])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00177','CLAUSULA DECIMA TERCEIRA — SIGILO DAS INFORMAGOES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitagao e adesao as mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestagao do objeto deste Contrato, as quais perdurarao, inclusive, apdés a cessagao do vinculo contratual e da prestagao dos servicos:').
clause_of('c042_2025_main_00177','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',177,'CLAUSULA DECIMA TERCEIRA — SIGILO DAS INFORMAGOES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitagao e adesao as mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestagao do objeto deste Contrato, as quais perdurarao, inclusive, apdés a cessagao do vinculo contratual e da prestagao dos servicos:').
contract_source_location('doc_ocs_042_2025',177,pages([13])).
contract_provenance('c042_2025_main_00177','doc_ocs_042_2025',paragraphs([177])).
contract_provenance_page('c042_2025_main_00177','doc_ocs_042_2025',pages([13])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00178','CLAUSULA DECIMA TERCEIRA — SIGILO DAS INFORMAGOES','Il. cumprir as diretrizes e normas da Politica Corporativa de Seguranga da Informagao do BNDES, necessarias para assegurar a integridade e o sigilo das informagées;').
clause_of('c042_2025_main_00178','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',178,'CLAUSULA DECIMA TERCEIRA — SIGILO DAS INFORMAGOES','Il. cumprir as diretrizes e normas da Politica Corporativa de Seguranga da Informagao do BNDES, necessarias para assegurar a integridade e o sigilo das informagées;').
contract_source_location('doc_ocs_042_2025',178,pages([13])).
contract_provenance('c042_2025_main_00178','doc_ocs_042_2025',paragraphs([178])).
contract_provenance_page('c042_2025_main_00178','doc_ocs_042_2025',pages([13])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00179','CLAUSULA DECIMA TERCEIRA — SIGILO DAS INFORMAGOES','Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3').
clause_of('c042_2025_main_00179','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',179,'CLAUSULA DECIMA TERCEIRA — SIGILO DAS INFORMAGOES','Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3').
contract_source_location('doc_ocs_042_2025',179,pages([14])).
contract_provenance('c042_2025_main_00179','doc_ocs_042_2025',paragraphs([179])).
contract_provenance_page('c042_2025_main_00179','doc_ocs_042_2025',pages([14])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00180','CLAUSULA DECIMA TERCEIRA — SIGILO DAS INFORMAGOES','Il n&o acessar informagées sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
clause_of('c042_2025_main_00180','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',180,'CLAUSULA DECIMA TERCEIRA — SIGILO DAS INFORMAGOES','Il n&o acessar informagées sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
contract_source_location('doc_ocs_042_2025',180,pages([14])).
contract_provenance('c042_2025_main_00180','doc_ocs_042_2025',paragraphs([180])).
contract_provenance_page('c042_2025_main_00180','doc_ocs_042_2025',pages([14])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00181','CLAUSULA DECIMA TERCEIRA — SIGILO DAS INFORMAGOES','Ill. sempre que tiver acesso as informagdes mencionadas no inciso anterior:').
clause_of('c042_2025_main_00181','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',181,'CLAUSULA DECIMA TERCEIRA — SIGILO DAS INFORMAGOES','Ill. sempre que tiver acesso as informagdes mencionadas no inciso anterior:').
contract_source_location('doc_ocs_042_2025',181,pages([14])).
contract_provenance('c042_2025_main_00181','doc_ocs_042_2025',paragraphs([181])).
contract_provenance_page('c042_2025_main_00181','doc_ocs_042_2025',pages([14])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00182','CLAUSULA DECIMA TERCEIRA — SIGILO DAS INFORMAGOES','a) manter sigilo dessas informagdes, nado podendo copia-las, reproduzi-las, reté-las ou praticar qualquer outra forma de uso que nao seja imprescindivel para a adequada presta¢ao do objeto deste Contrato;').
clause_of('c042_2025_main_00182','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',182,'CLAUSULA DECIMA TERCEIRA — SIGILO DAS INFORMAGOES','a) manter sigilo dessas informagdes, nado podendo copia-las, reproduzi-las, reté-las ou praticar qualquer outra forma de uso que nao seja imprescindivel para a adequada presta¢ao do objeto deste Contrato;').
contract_source_location('doc_ocs_042_2025',182,pages([14])).
contract_provenance('c042_2025_main_00182','doc_ocs_042_2025',paragraphs([182])).
contract_provenance_page('c042_2025_main_00182','doc_ocs_042_2025',pages([14])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00183','CLAUSULA DECIMA TERCEIRA — SIGILO DAS INFORMAGOES','b) limitar 0 acesso as informagées aos profissionais envolvidos na prestagao dos servigos objeto deste Contrato, os quais deverao estar cientes da natureza sigilosa das informagées e das obrigagées e responsabilidades decorrentes do uso dessas informagées; e').
clause_of('c042_2025_main_00183','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',183,'CLAUSULA DECIMA TERCEIRA — SIGILO DAS INFORMAGOES','b) limitar 0 acesso as informagées aos profissionais envolvidos na prestagao dos servigos objeto deste Contrato, os quais deverao estar cientes da natureza sigilosa das informagées e das obrigagées e responsabilidades decorrentes do uso dessas informagées; e').
contract_source_location('doc_ocs_042_2025',183,pages([14])).
contract_provenance('c042_2025_main_00183','doc_ocs_042_2025',paragraphs([183])).
contract_provenance_page('c042_2025_main_00183','doc_ocs_042_2025',pages([14])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00184','CLAUSULA DECIMA TERCEIRA — SIGILO DAS INFORMAGOES','c) informar imediatamente ao BNDES qualquer violagao das regras de sigilo ora estabelecidas que tenha ocorrido por sua agao ou omissao, independentemente da existéncia de dolo, bem como dos profissionais envolvidos, adotando todas as orientagdes do BNDES para remediar a violagao;').
clause_of('c042_2025_main_00184','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',184,'CLAUSULA DECIMA TERCEIRA — SIGILO DAS INFORMAGOES','c) informar imediatamente ao BNDES qualquer violagao das regras de sigilo ora estabelecidas que tenha ocorrido por sua agao ou omissao, independentemente da existéncia de dolo, bem como dos profissionais envolvidos, adotando todas as orientagdes do BNDES para remediar a violagao;').
contract_source_location('doc_ocs_042_2025',184,pages([14])).
contract_provenance('c042_2025_main_00184','doc_ocs_042_2025',paragraphs([184])).
contract_provenance_page('c042_2025_main_00184','doc_ocs_042_2025',pages([14])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00185','CLAUSULA DECIMA TERCEIRA — SIGILO DAS INFORMAGOES','IV. entregar ao BNDES, ao término da vigéncia deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de nao utilizar qualquer informagao sigilosa a que teve acesso no ambito deste Contrato;').
clause_of('c042_2025_main_00185','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',185,'CLAUSULA DECIMA TERCEIRA — SIGILO DAS INFORMAGOES','IV. entregar ao BNDES, ao término da vigéncia deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de nao utilizar qualquer informagao sigilosa a que teve acesso no ambito deste Contrato;').
contract_source_location('doc_ocs_042_2025',185,pages([14])).
contract_provenance('c042_2025_main_00185','doc_ocs_042_2025',paragraphs([185])).
contract_provenance_page('c042_2025_main_00185','doc_ocs_042_2025',pages([14])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00186','CLAUSULA DECIMA TERCEIRA — SIGILO DAS INFORMAGOES','V. apresentar, antes do inicio da prestagdo dos servigos, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarao informagées sigilosas, devendo referida obrigagado ser também cumprida por ocasiao de substituicao desses profissionais; e').
clause_of('c042_2025_main_00186','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',186,'CLAUSULA DECIMA TERCEIRA — SIGILO DAS INFORMAGOES','V. apresentar, antes do inicio da prestagdo dos servigos, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarao informagées sigilosas, devendo referida obrigagado ser também cumprida por ocasiao de substituicao desses profissionais; e').
contract_source_location('doc_ocs_042_2025',186,pages([14])).
contract_provenance('c042_2025_main_00186','doc_ocs_042_2025',paragraphs([186])).
contract_provenance_page('c042_2025_main_00186','doc_ocs_042_2025',pages([14])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00187','CLAUSULA DECIMA TERCEIRA — SIGILO DAS INFORMAGOES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c042_2025_main_00187','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',187,'CLAUSULA DECIMA TERCEIRA — SIGILO DAS INFORMAGOES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
contract_source_location('doc_ocs_042_2025',187,pages([14])).
contract_provenance('c042_2025_main_00187','doc_ocs_042_2025',paragraphs([187])).
contract_provenance_page('c042_2025_main_00187','doc_ocs_042_2025',pages([14])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00188','CLAUSULA DECIMA QUARTA — ACESSO E PROTEGAO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios fisicos e digitais, devendo, para tanto, adotar medidas de boa governanga sob o aspecto técnico, juridico e administrativo, inclusive de seguranga, e observar que:').
clause_of('c042_2025_main_00188','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',188,'CLAUSULA DECIMA QUARTA — ACESSO E PROTEGAO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios fisicos e digitais, devendo, para tanto, adotar medidas de boa governanga sob o aspecto técnico, juridico e administrativo, inclusive de seguranga, e observar que:').
contract_source_location('doc_ocs_042_2025',188,pages([14])).
contract_provenance('c042_2025_main_00188','doc_ocs_042_2025',paragraphs([188])).
contract_provenance_page('c042_2025_main_00188','doc_ocs_042_2025',pages([14])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00189','CLAUSULA DECIMA QUARTA — ACESSO E PROTEGAO DE DADOS PESSOAIS','|.Eventual tratamento de dados pessoais em razao do presente Contrato devera ser realizado conforme os parametros previstos na legislagdo, especialmente na Lei n° 13.709/2018 — Lei Geral de Protegao de Dados Pessoais - LGPD, dentro de propésitos legitimos, especificos, explicitos e informados ao titular;').
clause_of('c042_2025_main_00189','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',189,'CLAUSULA DECIMA QUARTA — ACESSO E PROTEGAO DE DADOS PESSOAIS','|.Eventual tratamento de dados pessoais em razao do presente Contrato devera ser realizado conforme os parametros previstos na legislagdo, especialmente na Lei n° 13.709/2018 — Lei Geral de Protegao de Dados Pessoais - LGPD, dentro de propésitos legitimos, especificos, explicitos e informados ao titular;').
contract_source_location('doc_ocs_042_2025',189,pages([14])).
contract_provenance('c042_2025_main_00189','doc_ocs_042_2025',paragraphs([189])).
contract_provenance_page('c042_2025_main_00189','doc_ocs_042_2025',pages([14])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00190','CLAUSULA DECIMA QUARTA — ACESSO E PROTEGAO DE DADOS PESSOAIS','ILO tratamento sera limitado as atividades necessarias ao atingimento das finalidades contratuais e, caso seja necessario, ao cumprimento de suas').
clause_of('c042_2025_main_00190','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',190,'CLAUSULA DECIMA QUARTA — ACESSO E PROTEGAO DE DADOS PESSOAIS','ILO tratamento sera limitado as atividades necessarias ao atingimento das finalidades contratuais e, caso seja necessario, ao cumprimento de suas').
contract_source_location('doc_ocs_042_2025',190,pages([14])).
contract_provenance('c042_2025_main_00190','doc_ocs_042_2025',paragraphs([190])).
contract_provenance_page('c042_2025_main_00190','doc_ocs_042_2025',pages([14])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00191','CLAUSULA DECIMA QUARTA — ACESSO E PROTEGAO DE DADOS PESSOAIS','Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3').
clause_of('c042_2025_main_00191','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',191,'CLAUSULA DECIMA QUARTA — ACESSO E PROTEGAO DE DADOS PESSOAIS','Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3').
contract_source_location('doc_ocs_042_2025',191,pages([15])).
contract_provenance('c042_2025_main_00191','doc_ocs_042_2025',paragraphs([191])).
contract_provenance_page('c042_2025_main_00191','doc_ocs_042_2025',pages([15])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00192','CLAUSULA DECIMA QUARTA — ACESSO E PROTEGAO DE DADOS PESSOAIS','obrigagdes legais ou regulatorias, sejam de ordem principal ou acesséria, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta sera realizada mediante prévia aprovagao do BNDES, responsabilizando-se o CONTRATADO por obter 0 consentimento dos titulares, salvo nos casos em que a legislagao dispense tal medida;').
clause_of('c042_2025_main_00192','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',192,'CLAUSULA DECIMA QUARTA — ACESSO E PROTEGAO DE DADOS PESSOAIS','obrigagdes legais ou regulatorias, sejam de ordem principal ou acesséria, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta sera realizada mediante prévia aprovagao do BNDES, responsabilizando-se o CONTRATADO por obter 0 consentimento dos titulares, salvo nos casos em que a legislagao dispense tal medida;').
contract_source_location('doc_ocs_042_2025',192,pages([15])).
contract_provenance('c042_2025_main_00192','doc_ocs_042_2025',paragraphs([192])).
contract_provenance_page('c042_2025_main_00192','doc_ocs_042_2025',pages([15])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00193','CLAUSULA DECIMA QUARTA — ACESSO E PROTEGAO DE DADOS PESSOAIS','ILO CONTRATADO devera seguir as instrugées recebidas do BNDES em relagao ao tratamento de dados pessoais;').
clause_of('c042_2025_main_00193','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',193,'CLAUSULA DECIMA QUARTA — ACESSO E PROTEGAO DE DADOS PESSOAIS','ILO CONTRATADO devera seguir as instrugées recebidas do BNDES em relagao ao tratamento de dados pessoais;').
contract_source_location('doc_ocs_042_2025',193,pages([15])).
contract_provenance('c042_2025_main_00193','doc_ocs_042_2025',paragraphs([193])).
contract_provenance_page('c042_2025_main_00193','doc_ocs_042_2025',pages([15])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00194','CLAUSULA DECIMA QUARTA — ACESSO E PROTEGAO DE DADOS PESSOAIS','IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigagdes legais ou para atendimento de suas prdprias finalidades, o BNDES nd@o sera considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO;').
clause_of('c042_2025_main_00194','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',194,'CLAUSULA DECIMA QUARTA — ACESSO E PROTEGAO DE DADOS PESSOAIS','IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigagdes legais ou para atendimento de suas prdprias finalidades, o BNDES nd@o sera considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO;').
contract_source_location('doc_ocs_042_2025',194,pages([15])).
contract_provenance('c042_2025_main_00194','doc_ocs_042_2025',paragraphs([194])).
contract_provenance_page('c042_2025_main_00194','doc_ocs_042_2025',pages([15])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00195','CLAUSULA DECIMA QUARTA — ACESSO E PROTEGAO DE DADOS PESSOAIS','V.Os dados coletados somente poderao ser utilizados pelas partes, seus representantes, empregados e prestadores de servicos diretamente alocados na execu¢ao contratual, sendo que, em hipdtese alguma, poderao ser compartilhados ou utilizados para outros fins, sem a prévia autorizagao do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto;').
clause_of('c042_2025_main_00195','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',195,'CLAUSULA DECIMA QUARTA — ACESSO E PROTEGAO DE DADOS PESSOAIS','V.Os dados coletados somente poderao ser utilizados pelas partes, seus representantes, empregados e prestadores de servicos diretamente alocados na execu¢ao contratual, sendo que, em hipdtese alguma, poderao ser compartilhados ou utilizados para outros fins, sem a prévia autorizagao do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto;').
contract_source_location('doc_ocs_042_2025',195,pages([15])).
contract_provenance('c042_2025_main_00195','doc_ocs_042_2025',paragraphs([195])).
contract_provenance_page('c042_2025_main_00195','doc_ocs_042_2025',pages([15])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00196','CLAUSULA DECIMA QUARTA — ACESSO E PROTEGAO DE DADOS PESSOAIS','VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razao do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessarias, visando assegurar a protegao dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nivel apropriado de seguranga e a prevengao e mitigagao de eventuais riscos;').
clause_of('c042_2025_main_00196','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',196,'CLAUSULA DECIMA QUARTA — ACESSO E PROTEGAO DE DADOS PESSOAIS','VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razao do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessarias, visando assegurar a protegao dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nivel apropriado de seguranga e a prevengao e mitigagao de eventuais riscos;').
contract_source_location('doc_ocs_042_2025',196,pages([15])).
contract_provenance('c042_2025_main_00196','doc_ocs_042_2025',paragraphs([196])).
contract_provenance_page('c042_2025_main_00196','doc_ocs_042_2025',pages([15])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00197','CLAUSULA DECIMA QUARTA — ACESSO E PROTEGAO DE DADOS PESSOAIS','VIl.Os dados deverao ser armazenados de maneira segura pelo CONTRATADO, que utilizara recursos de seguranga da informagao e tecnologia adequados, inclusive quanto a mecanismos de detecgao e prevengao de ataques cibernéticos e incidentes de seguranga da informagao.').
clause_of('c042_2025_main_00197','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',197,'CLAUSULA DECIMA QUARTA — ACESSO E PROTEGAO DE DADOS PESSOAIS','VIl.Os dados deverao ser armazenados de maneira segura pelo CONTRATADO, que utilizara recursos de seguranga da informagao e tecnologia adequados, inclusive quanto a mecanismos de detecgao e prevengao de ataques cibernéticos e incidentes de seguranga da informagao.').
contract_source_location('doc_ocs_042_2025',197,pages([15])).
contract_provenance('c042_2025_main_00197','doc_ocs_042_2025',paragraphs([197])).
contract_provenance_page('c042_2025_main_00197','doc_ocs_042_2025',pages([15])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00198','CLAUSULA DECIMA QUARTA — ACESSO E PROTEGAO DE DADOS PESSOAIS','VIILO CONTRATADO dara conhecimento formal para seus empregados e/ou prestadores de servigo acerca das disposigées previstas nesta Clausula e na').
clause_of('c042_2025_main_00198','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',198,'CLAUSULA DECIMA QUARTA — ACESSO E PROTEGAO DE DADOS PESSOAIS','VIILO CONTRATADO dara conhecimento formal para seus empregados e/ou prestadores de servigo acerca das disposigées previstas nesta Clausula e na').
contract_source_location('doc_ocs_042_2025',198,pages([15])).
contract_provenance('c042_2025_main_00198','doc_ocs_042_2025',paragraphs([198])).
contract_provenance_page('c042_2025_main_00198','doc_ocs_042_2025',pages([15])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00199','Clausula de Sigilo das Informagées, responsabilizando-se por eventual uso','indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados.').
clause_of('c042_2025_main_00199','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',199,'Clausula de Sigilo das Informagées, responsabilizando-se por eventual uso','indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados.').
contract_source_location('doc_ocs_042_2025',199,pages([15])).
contract_provenance('c042_2025_main_00199','doc_ocs_042_2025',paragraphs([199])).
contract_provenance_page('c042_2025_main_00199','doc_ocs_042_2025',pages([15])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00200','Clausula de Sigilo das Informagées, responsabilizando-se por eventual uso','IX.O0 BNDES possui direito de regresso em face do CONTRATADO em razao de eventuais danos causados por este em decorréncia do descumprimento das responsabilidades e obrigagées previstas no ambito deste contrato e da Lei Geral de Protegao de Dados Pessoais;').
clause_of('c042_2025_main_00200','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',200,'Clausula de Sigilo das Informagées, responsabilizando-se por eventual uso','IX.O0 BNDES possui direito de regresso em face do CONTRATADO em razao de eventuais danos causados por este em decorréncia do descumprimento das responsabilidades e obrigagées previstas no ambito deste contrato e da Lei Geral de Protegao de Dados Pessoais;').
contract_source_location('doc_ocs_042_2025',200,pages([15])).
contract_provenance('c042_2025_main_00200','doc_ocs_042_2025',paragraphs([200])).
contract_provenance_page('c042_2025_main_00200','doc_ocs_042_2025',pages([15])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00201','Clausula de Sigilo das Informagées, responsabilizando-se por eventual uso','X.0 CONTRATADO devera disponibilizar ao titular do dado um canal ou sistema em').
clause_of('c042_2025_main_00201','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',201,'Clausula de Sigilo das Informagées, responsabilizando-se por eventual uso','X.0 CONTRATADO devera disponibilizar ao titular do dado um canal ou sistema em').
contract_source_location('doc_ocs_042_2025',201,pages([15])).
contract_provenance('c042_2025_main_00201','doc_ocs_042_2025',paragraphs([201])).
contract_provenance_page('c042_2025_main_00201','doc_ocs_042_2025',pages([15])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00202','Clausula de Sigilo das Informagées, responsabilizando-se por eventual uso','que seja garantida consulta facilitada e gratuita sobre a forma, a duragao do tratamento e a integralidade de seus dados pessoais.').
clause_of('c042_2025_main_00202','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',202,'Clausula de Sigilo das Informagées, responsabilizando-se por eventual uso','que seja garantida consulta facilitada e gratuita sobre a forma, a duragao do tratamento e a integralidade de seus dados pessoais.').
contract_source_location('doc_ocs_042_2025',202,pages([15])).
contract_provenance('c042_2025_main_00202','doc_ocs_042_2025',paragraphs([202])).
contract_provenance_page('c042_2025_main_00202','doc_ocs_042_2025',pages([15])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00203','Clausula de Sigilo das Informagées, responsabilizando-se por eventual uso','Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3').
clause_of('c042_2025_main_00203','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',203,'Clausula de Sigilo das Informagées, responsabilizando-se por eventual uso','Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3').
contract_source_location('doc_ocs_042_2025',203,pages([16])).
contract_provenance('c042_2025_main_00203','doc_ocs_042_2025',paragraphs([203])).
contract_provenance_page('c042_2025_main_00203','doc_ocs_042_2025',pages([16])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00204','Clausula de Sigilo das Informagées, responsabilizando-se por eventual uso','XI.0 CONTRATADO cevera informar imediatamente ao BNDES todas as solicitagées recebidas em razao do exercicio dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientagées fixadas pelo BNDES e pela legislagao em vigor para o adequado enderegamento das demandas.').
clause_of('c042_2025_main_00204','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',204,'Clausula de Sigilo das Informagées, responsabilizando-se por eventual uso','XI.0 CONTRATADO cevera informar imediatamente ao BNDES todas as solicitagées recebidas em razao do exercicio dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientagées fixadas pelo BNDES e pela legislagao em vigor para o adequado enderegamento das demandas.').
contract_source_location('doc_ocs_042_2025',204,pages([16])).
contract_provenance('c042_2025_main_00204','doc_ocs_042_2025',paragraphs([204])).
contract_provenance_page('c042_2025_main_00204','doc_ocs_042_2025',pages([16])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00205','Clausula de Sigilo das Informagées, responsabilizando-se por eventual uso','XIIl.0 CONTRATADO devera manter registro de todas as operagées de tratamento de dados pessoais que realizar no Ambito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informagdes necessarias a produgao do Relatério de Impacto de Dados Pessoais, disposto no artigo 5°, XVII, da Lei Geral de Protegao de Dados Pessoais.').
clause_of('c042_2025_main_00205','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',205,'Clausula de Sigilo das Informagées, responsabilizando-se por eventual uso','XIIl.0 CONTRATADO devera manter registro de todas as operagées de tratamento de dados pessoais que realizar no Ambito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informagdes necessarias a produgao do Relatério de Impacto de Dados Pessoais, disposto no artigo 5°, XVII, da Lei Geral de Protegao de Dados Pessoais.').
contract_source_location('doc_ocs_042_2025',205,pages([16])).
contract_provenance('c042_2025_main_00205','doc_ocs_042_2025',paragraphs([205])).
contract_provenance_page('c042_2025_main_00205','doc_ocs_042_2025',pages([16])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00206','Clausula de Sigilo das Informagées, responsabilizando-se por eventual uso','XIII_Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violagao ou risco de violagao ou vazamento de dados pessoais devera ser prontamente comunicado ao BNDES, informando-se também todas as providéncias adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informagées e documentos solicitados e colaborar com qualquer investigagao ou auditoria que venha a ser realizada.').
clause_of('c042_2025_main_00206','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',206,'Clausula de Sigilo das Informagées, responsabilizando-se por eventual uso','XIII_Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violagao ou risco de violagao ou vazamento de dados pessoais devera ser prontamente comunicado ao BNDES, informando-se também todas as providéncias adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informagées e documentos solicitados e colaborar com qualquer investigagao ou auditoria que venha a ser realizada.').
contract_source_location('doc_ocs_042_2025',206,pages([16])).
contract_provenance('c042_2025_main_00206','doc_ocs_042_2025',paragraphs([206])).
contract_provenance_page('c042_2025_main_00206','doc_ocs_042_2025',pages([16])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00207','Clausula de Sigilo das Informagées, responsabilizando-se por eventual uso','XIV.Ao final da vigéncia do Contrato, o CONTRATADO devera eliminar de sua base de informagées todo e qualquer dado pessoal que tenha tido acesso em razao da execuc¢ao do objeto contratado, salvo quando tenha que manter a informagao para o cumprimento de obrigagao legal.').
clause_of('c042_2025_main_00207','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',207,'Clausula de Sigilo das Informagées, responsabilizando-se por eventual uso','XIV.Ao final da vigéncia do Contrato, o CONTRATADO devera eliminar de sua base de informagées todo e qualquer dado pessoal que tenha tido acesso em razao da execuc¢ao do objeto contratado, salvo quando tenha que manter a informagao para o cumprimento de obrigagao legal.').
contract_source_location('doc_ocs_042_2025',207,pages([16])).
contract_provenance('c042_2025_main_00207','doc_ocs_042_2025',paragraphs([207])).
contract_provenance_page('c042_2025_main_00207','doc_ocs_042_2025',pages([16])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00208','Clausula de Sigilo das Informagées, responsabilizando-se por eventual uso','Paragrafo Primeiro').
clause_of('c042_2025_main_00208','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',208,'Clausula de Sigilo das Informagées, responsabilizando-se por eventual uso','Paragrafo Primeiro').
contract_source_location('doc_ocs_042_2025',208,pages([16])).
contract_provenance('c042_2025_main_00208','doc_ocs_042_2025',paragraphs([208])).
contract_provenance_page('c042_2025_main_00208','doc_ocs_042_2025',pages([16])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00209','Clausula de Sigilo das Informagées, responsabilizando-se por eventual uso','As Partes reconhecem que, se durante a execucao do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislagao vigente aplicavel, o BNDES sera considerado “Controlador de Dados”, e 0 CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situagdes expressas em contrario nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigagées prevista na legislagao de protegao de dados ou as instrugdes do BNDES, sera equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilizagao por eventuais danos causados.').
clause_of('c042_2025_main_00209','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',209,'Clausula de Sigilo das Informagées, responsabilizando-se por eventual uso','As Partes reconhecem que, se durante a execucao do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislagao vigente aplicavel, o BNDES sera considerado “Controlador de Dados”, e 0 CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situagdes expressas em contrario nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigagées prevista na legislagao de protegao de dados ou as instrugdes do BNDES, sera equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilizagao por eventuais danos causados.').
contract_source_location('doc_ocs_042_2025',209,pages([16])).
contract_provenance('c042_2025_main_00209','doc_ocs_042_2025',paragraphs([209])).
contract_provenance_page('c042_2025_main_00209','doc_ocs_042_2025',pages([16])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00210','Clausula de Sigilo das Informagées, responsabilizando-se por eventual uso','Paragrafo Segundo').
clause_of('c042_2025_main_00210','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',210,'Clausula de Sigilo das Informagées, responsabilizando-se por eventual uso','Paragrafo Segundo').
contract_source_location('doc_ocs_042_2025',210,pages([16])).
contract_provenance('c042_2025_main_00210','doc_ocs_042_2025',paragraphs([210])).
contract_provenance_page('c042_2025_main_00210','doc_ocs_042_2025',pages([16])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00211','Clausula de Sigilo das Informagées, responsabilizando-se por eventual uso','Cada uma das Partes sera controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operagdes de tratamento, em relagao aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operacgao de tratamento se dé com base em suas prdéprias decisdes; (ii) oriundos de suas prdéprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionarios e/ou prepostos envolvidos para a regular execugao deste Contrato.').
clause_of('c042_2025_main_00211','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',211,'Clausula de Sigilo das Informagées, responsabilizando-se por eventual uso','Cada uma das Partes sera controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operagdes de tratamento, em relagao aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operacgao de tratamento se dé com base em suas prdéprias decisdes; (ii) oriundos de suas prdéprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionarios e/ou prepostos envolvidos para a regular execugao deste Contrato.').
contract_source_location('doc_ocs_042_2025',211,pages([16])).
contract_provenance('c042_2025_main_00211','doc_ocs_042_2025',paragraphs([211])).
contract_provenance_page('c042_2025_main_00211','doc_ocs_042_2025',pages([16])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00212','Clausula de Sigilo das Informagées, responsabilizando-se por eventual uso','Paragrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigagdes no caput desta Clausula, deve se responsabilizar por eventuais danos que o BNDES').
clause_of('c042_2025_main_00212','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',212,'Clausula de Sigilo das Informagées, responsabilizando-se por eventual uso','Paragrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigagdes no caput desta Clausula, deve se responsabilizar por eventuais danos que o BNDES').
contract_source_location('doc_ocs_042_2025',212,pages([16])).
contract_provenance('c042_2025_main_00212','doc_ocs_042_2025',paragraphs([212])).
contract_provenance_page('c042_2025_main_00212','doc_ocs_042_2025',pages([16])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00213','Clausula de Sigilo das Informagées, responsabilizando-se por eventual uso','Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3').
clause_of('c042_2025_main_00213','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',213,'Clausula de Sigilo das Informagées, responsabilizando-se por eventual uso','Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3').
contract_source_location('doc_ocs_042_2025',213,pages([17])).
contract_provenance('c042_2025_main_00213','doc_ocs_042_2025',paragraphs([213])).
contract_provenance_page('c042_2025_main_00213','doc_ocs_042_2025',pages([17])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00214','Clausula de Sigilo das Informagées, responsabilizando-se por eventual uso','venha a sofrer em decorréncia de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de seguranga técnica e administrativa, descumprimento de regras previstas na legislagao de protecao a privacidade e dados pessoais, e das orientagdes do BNDES, sem prejuizo das penalidades deste Contrato.').
clause_of('c042_2025_main_00214','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',214,'Clausula de Sigilo das Informagées, responsabilizando-se por eventual uso','venha a sofrer em decorréncia de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de seguranga técnica e administrativa, descumprimento de regras previstas na legislagao de protecao a privacidade e dados pessoais, e das orientagdes do BNDES, sem prejuizo das penalidades deste Contrato.').
contract_source_location('doc_ocs_042_2025',214,pages([17])).
contract_provenance('c042_2025_main_00214','doc_ocs_042_2025',paragraphs([214])).
contract_provenance_page('c042_2025_main_00214','doc_ocs_042_2025',pages([17])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00215','Clausula de Sigilo das Informagées, responsabilizando-se por eventual uso','Paragrafo Quarto').
clause_of('c042_2025_main_00215','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',215,'Clausula de Sigilo das Informagées, responsabilizando-se por eventual uso','Paragrafo Quarto').
contract_source_location('doc_ocs_042_2025',215,pages([17])).
contract_provenance('c042_2025_main_00215','doc_ocs_042_2025',paragraphs([215])).
contract_provenance_page('c042_2025_main_00215','doc_ocs_042_2025',pages([17])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00216','Clausula de Sigilo das Informagées, responsabilizando-se por eventual uso','A assinatura deste Contrato importa na manifestagao de inequivoco consentimento do titular, seja ele pessoa fisica direta ou indiretamente relacionada ao CONTRATADO, inclusive sécios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados publicos como condigao para participagao na licitagao e para contratagao, para tratamento pelo BNDES, na forma da Lei n° 13.709/2018. Poderao ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar 0 cumprimento de obrigag¢ao legal.').
clause_of('c042_2025_main_00216','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',216,'Clausula de Sigilo das Informagées, responsabilizando-se por eventual uso','A assinatura deste Contrato importa na manifestagao de inequivoco consentimento do titular, seja ele pessoa fisica direta ou indiretamente relacionada ao CONTRATADO, inclusive sécios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados publicos como condigao para participagao na licitagao e para contratagao, para tratamento pelo BNDES, na forma da Lei n° 13.709/2018. Poderao ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar 0 cumprimento de obrigag¢ao legal.').
contract_source_location('doc_ocs_042_2025',216,pages([17])).
contract_provenance('c042_2025_main_00216','doc_ocs_042_2025',paragraphs([216])).
contract_provenance_page('c042_2025_main_00216','doc_ocs_042_2025',pages([17])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00217','Clausula de Sigilo das Informagées, responsabilizando-se por eventual uso','Paragrafo Quinto').
clause_of('c042_2025_main_00217','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',217,'Clausula de Sigilo das Informagées, responsabilizando-se por eventual uso','Paragrafo Quinto').
contract_source_location('doc_ocs_042_2025',217,pages([17])).
contract_provenance('c042_2025_main_00217','doc_ocs_042_2025',paragraphs([217])).
contract_provenance_page('c042_2025_main_00217','doc_ocs_042_2025',pages([17])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00218','Clausula de Sigilo das Informagées, responsabilizando-se por eventual uso','Os representantes legais signatarios do presente autorizam a divulgagao dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitagao, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratagdes administrativas no site institucional do BNDES e em cumprimento a Lei n° 12.527/ 2011 (Lei de Acesso a Informagao).').
clause_of('c042_2025_main_00218','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',218,'Clausula de Sigilo das Informagées, responsabilizando-se por eventual uso','Os representantes legais signatarios do presente autorizam a divulgagao dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitagao, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratagdes administrativas no site institucional do BNDES e em cumprimento a Lei n° 12.527/ 2011 (Lei de Acesso a Informagao).').
contract_source_location('doc_ocs_042_2025',218,pages([17])).
contract_provenance('c042_2025_main_00218','doc_ocs_042_2025',paragraphs([218])).
contract_provenance_page('c042_2025_main_00218','doc_ocs_042_2025',pages([17])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00219','Clausula de Sigilo das Informagées, responsabilizando-se por eventual uso','Paragrafo Sexto').
clause_of('c042_2025_main_00219','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',219,'Clausula de Sigilo das Informagées, responsabilizando-se por eventual uso','Paragrafo Sexto').
contract_source_location('doc_ocs_042_2025',219,pages([17])).
contract_provenance('c042_2025_main_00219','doc_ocs_042_2025',paragraphs([219])).
contract_provenance_page('c042_2025_main_00219','doc_ocs_042_2025',pages([17])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00220','Clausula de Sigilo das Informagées, responsabilizando-se por eventual uso','As partes comprometem-se a coletar 0 consentimento, quando necessario, conforme previsto na Lei n° 13.709/2018 (Lei Geral de Protegao de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no paragrafo acima.').
clause_of('c042_2025_main_00220','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',220,'Clausula de Sigilo das Informagées, responsabilizando-se por eventual uso','As partes comprometem-se a coletar 0 consentimento, quando necessario, conforme previsto na Lei n° 13.709/2018 (Lei Geral de Protegao de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no paragrafo acima.').
contract_source_location('doc_ocs_042_2025',220,pages([17])).
contract_provenance('c042_2025_main_00220','doc_ocs_042_2025',paragraphs([220])).
contract_provenance_page('c042_2025_main_00220','doc_ocs_042_2025',pages([17])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00221','CLAUSULA DECIMA QUINTA - OBRIGAGOES DO BNDES','Além de outras obrigagées estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei n° 13.303/2016, ou que entrarem em vigor, constituem obrigagdes do BNDES:').
clause_of('c042_2025_main_00221','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',221,'CLAUSULA DECIMA QUINTA - OBRIGAGOES DO BNDES','Além de outras obrigagées estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei n° 13.303/2016, ou que entrarem em vigor, constituem obrigagdes do BNDES:').
contract_source_location('doc_ocs_042_2025',221,pages([17])).
contract_provenance('c042_2025_main_00221','doc_ocs_042_2025',paragraphs([221])).
contract_provenance_page('c042_2025_main_00221','doc_ocs_042_2025',pages([17])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00222','CLAUSULA DECIMA QUINTA - OBRIGAGOES DO BNDES','I. realizar os pagamentos devidos ao CONTRATADO, nas condigées estabelecidas neste Contrato;').
clause_of('c042_2025_main_00222','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',222,'CLAUSULA DECIMA QUINTA - OBRIGAGOES DO BNDES','I. realizar os pagamentos devidos ao CONTRATADO, nas condigées estabelecidas neste Contrato;').
contract_source_location('doc_ocs_042_2025',222,pages([17])).
contract_provenance('c042_2025_main_00222','doc_ocs_042_2025',paragraphs([222])).
contract_provenance_page('c042_2025_main_00222','doc_ocs_042_2025',pages([17])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00223','CLAUSULA DECIMA QUINTA - OBRIGAGOES DO BNDES','Il. designar, como Gestor do Contrato, David Silva Boeacht, a quem cabera o acompanhamento, a fiscalizagao e a avaliagdo da execugao dos servicos, bem como a liquidagao da despesa e o atestado de cumprimento das obrigagées assumidas;').
clause_of('c042_2025_main_00223','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',223,'CLAUSULA DECIMA QUINTA - OBRIGAGOES DO BNDES','Il. designar, como Gestor do Contrato, David Silva Boeacht, a quem cabera o acompanhamento, a fiscalizagao e a avaliagdo da execugao dos servicos, bem como a liquidagao da despesa e o atestado de cumprimento das obrigagées assumidas;').
contract_source_location('doc_ocs_042_2025',223,pages([17])).
contract_provenance('c042_2025_main_00223','doc_ocs_042_2025',paragraphs([223])).
contract_provenance_page('c042_2025_main_00223','doc_ocs_042_2025',pages([17])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00224','CLAUSULA DECIMA QUINTA - OBRIGAGOES DO BNDES','Ill. designar, como substituto do Gestor do Contrato, José Maciel Franco Junior para atuar em sua eventual auséncia;').
clause_of('c042_2025_main_00224','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',224,'CLAUSULA DECIMA QUINTA - OBRIGAGOES DO BNDES','Ill. designar, como substituto do Gestor do Contrato, José Maciel Franco Junior para atuar em sua eventual auséncia;').
contract_source_location('doc_ocs_042_2025',224,pages([17])).
contract_provenance('c042_2025_main_00224','doc_ocs_042_2025',paragraphs([224])).
contract_provenance_page('c042_2025_main_00224','doc_ocs_042_2025',pages([17])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00225','CLAUSULA DECIMA QUINTA - OBRIGAGOES DO BNDES','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicacao escrita ao CONTRATADO;').
clause_of('c042_2025_main_00225','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',225,'CLAUSULA DECIMA QUINTA - OBRIGAGOES DO BNDES','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicacao escrita ao CONTRATADO;').
contract_source_location('doc_ocs_042_2025',225,pages([17])).
contract_provenance('c042_2025_main_00225','doc_ocs_042_2025',paragraphs([225])).
contract_provenance_page('c042_2025_main_00225','doc_ocs_042_2025',pages([17])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00226','CLAUSULA DECIMA QUINTA - OBRIGAGOES DO BNDES','Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3').
clause_of('c042_2025_main_00226','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',226,'CLAUSULA DECIMA QUINTA - OBRIGAGOES DO BNDES','Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3').
contract_source_location('doc_ocs_042_2025',226,pages([18])).
contract_provenance('c042_2025_main_00226','doc_ocs_042_2025',paragraphs([226])).
contract_provenance_page('c042_2025_main_00226','doc_ocs_042_2025',pages([18])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00227','CLAUSULA DECIMA QUINTA - OBRIGAGOES DO BNDES','V. designar o Fiscal do Contrato que auxiliara o Gestor do Contrato no acompanhamento, na fiscalizagao e na avaliagao da execuc¢ao do objeto;').
clause_of('c042_2025_main_00227','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',227,'CLAUSULA DECIMA QUINTA - OBRIGAGOES DO BNDES','V. designar o Fiscal do Contrato que auxiliara o Gestor do Contrato no acompanhamento, na fiscalizagao e na avaliagao da execuc¢ao do objeto;').
contract_source_location('doc_ocs_042_2025',227,pages([18])).
contract_provenance('c042_2025_main_00227','doc_ocs_042_2025',paragraphs([227])).
contract_provenance_page('c042_2025_main_00227','doc_ocs_042_2025',pages([18])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00228','CLAUSULA DECIMA QUINTA - OBRIGAGOES DO BNDES','VI. designar a Comissao de Recebimento, a quem cabera o recebimento do objeto, em conjunto com o Gestor do Contrato;').
clause_of('c042_2025_main_00228','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',228,'CLAUSULA DECIMA QUINTA - OBRIGAGOES DO BNDES','VI. designar a Comissao de Recebimento, a quem cabera o recebimento do objeto, em conjunto com o Gestor do Contrato;').
contract_source_location('doc_ocs_042_2025',228,pages([18])).
contract_provenance('c042_2025_main_00228','doc_ocs_042_2025',paragraphs([228])).
contract_provenance_page('c042_2025_main_00228','doc_ocs_042_2025',pages([18])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00229','CLAUSULA DECIMA QUINTA - OBRIGAGOES DO BNDES','VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Cédigo de Etica do Sistema BNDES, da Politica Corporativa de Integridade do Sistema BNDES e da Politica Corporativa de Seguranga da Informagao do BNDES;').
clause_of('c042_2025_main_00229','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',229,'CLAUSULA DECIMA QUINTA - OBRIGAGOES DO BNDES','VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Cédigo de Etica do Sistema BNDES, da Politica Corporativa de Integridade do Sistema BNDES e da Politica Corporativa de Seguranga da Informagao do BNDES;').
contract_source_location('doc_ocs_042_2025',229,pages([18])).
contract_provenance('c042_2025_main_00229','doc_ocs_042_2025',paragraphs([229])).
contract_provenance_page('c042_2025_main_00229','doc_ocs_042_2025',pages([18])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00230','CLAUSULA DECIMA QUINTA - OBRIGAGOES DO BNDES','Vill. colocar a disposigao do CONTRATADO todas as informagées necessarias a perfeita execugao dos servigos objeto deste Contrato; e').
clause_of('c042_2025_main_00230','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',230,'CLAUSULA DECIMA QUINTA - OBRIGAGOES DO BNDES','Vill. colocar a disposigao do CONTRATADO todas as informagées necessarias a perfeita execugao dos servigos objeto deste Contrato; e').
contract_source_location('doc_ocs_042_2025',230,pages([18])).
contract_provenance('c042_2025_main_00230','doc_ocs_042_2025',paragraphs([230])).
contract_provenance_page('c042_2025_main_00230','doc_ocs_042_2025',pages([18])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00231','CLAUSULA DECIMA QUINTA - OBRIGAGOES DO BNDES','IX. comunicar ao CONTRATADO, por escrito:').
clause_of('c042_2025_main_00231','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',231,'CLAUSULA DECIMA QUINTA - OBRIGAGOES DO BNDES','IX. comunicar ao CONTRATADO, por escrito:').
contract_source_location('doc_ocs_042_2025',231,pages([18])).
contract_provenance('c042_2025_main_00231','doc_ocs_042_2025',paragraphs([231])).
contract_provenance_page('c042_2025_main_00231','doc_ocs_042_2025',pages([18])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00232','CLAUSULA DECIMA QUINTA - OBRIGAGOES DO BNDES','a) quaisquer instrugédes ou procedimentos sobre assuntos relacionados ao Contrato;').
clause_of('c042_2025_main_00232','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',232,'CLAUSULA DECIMA QUINTA - OBRIGAGOES DO BNDES','a) quaisquer instrugédes ou procedimentos sobre assuntos relacionados ao Contrato;').
contract_source_location('doc_ocs_042_2025',232,pages([18])).
contract_provenance('c042_2025_main_00232','doc_ocs_042_2025',paragraphs([232])).
contract_provenance_page('c042_2025_main_00232','doc_ocs_042_2025',pages([18])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00233','CLAUSULA DECIMA QUINTA - OBRIGAGOES DO BNDES','b) a abertura de procedimento administrativo para a apuragao de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e').
clause_of('c042_2025_main_00233','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',233,'CLAUSULA DECIMA QUINTA - OBRIGAGOES DO BNDES','b) a abertura de procedimento administrativo para a apuragao de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e').
contract_source_location('doc_ocs_042_2025',233,pages([18])).
contract_provenance('c042_2025_main_00233','doc_ocs_042_2025',paragraphs([233])).
contract_provenance_page('c042_2025_main_00233','doc_ocs_042_2025',pages([18])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00234','CLAUSULA DECIMA QUINTA - OBRIGAGOES DO BNDES','c) a aplicagao de eventual penalidade, nos termos deste Contrato.').
clause_of('c042_2025_main_00234','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',234,'CLAUSULA DECIMA QUINTA - OBRIGAGOES DO BNDES','c) a aplicagao de eventual penalidade, nos termos deste Contrato.').
contract_source_location('doc_ocs_042_2025',234,pages([18])).
contract_provenance('c042_2025_main_00234','doc_ocs_042_2025',paragraphs([234])).
contract_provenance_page('c042_2025_main_00234','doc_ocs_042_2025',pages([18])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00235','CLAUSULA DECIMA SEXTA — EQUIDADE DE GENERO E VALORIZAGAO DA','DIVERSIDADE').
clause_of('c042_2025_main_00235','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',235,'CLAUSULA DECIMA SEXTA — EQUIDADE DE GENERO E VALORIZAGAO DA','DIVERSIDADE').
contract_source_location('doc_ocs_042_2025',235,pages([18])).
contract_provenance('c042_2025_main_00235','doc_ocs_042_2025',paragraphs([235])).
contract_provenance_page('c042_2025_main_00235','doc_ocs_042_2025',pages([18])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00236','CLAUSULA DECIMA SEXTA — EQUIDADE DE GENERO E VALORIZAGAO DA','O CONTRATADO devera comprovar, sempre que solicitado pelo BNDES, a inexisténcia de decisao administrativa final sancionadora, exarada por autoridade ou 6rgao competente, em razao da pratica de atos, pelo préprio CONTRATADO ou dirigentes, administradores ou sdécios majoritarios, que importem em discriminagao de raga ou género, explorag¢ao irregular, ilegal ou criminosa do trabalho infantil ou pratica relacionada ao trabalho em condigées andlogas a escravidao, e de sentenca condenat6ria transitada em julgado, proferida em decorréncia dos referidos atos, e, se for 0 caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
clause_of('c042_2025_main_00236','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',236,'CLAUSULA DECIMA SEXTA — EQUIDADE DE GENERO E VALORIZAGAO DA','O CONTRATADO devera comprovar, sempre que solicitado pelo BNDES, a inexisténcia de decisao administrativa final sancionadora, exarada por autoridade ou 6rgao competente, em razao da pratica de atos, pelo préprio CONTRATADO ou dirigentes, administradores ou sdécios majoritarios, que importem em discriminagao de raga ou género, explorag¢ao irregular, ilegal ou criminosa do trabalho infantil ou pratica relacionada ao trabalho em condigées andlogas a escravidao, e de sentenca condenat6ria transitada em julgado, proferida em decorréncia dos referidos atos, e, se for 0 caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
contract_source_location('doc_ocs_042_2025',236,pages([18])).
contract_provenance('c042_2025_main_00236','doc_ocs_042_2025',paragraphs([236])).
contract_provenance_page('c042_2025_main_00236','doc_ocs_042_2025',pages([18])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00237','CLAUSULA DECIMA SEXTA — EQUIDADE DE GENERO E VALORIZAGAO DA','Paragrafo Primeiro').
clause_of('c042_2025_main_00237','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',237,'CLAUSULA DECIMA SEXTA — EQUIDADE DE GENERO E VALORIZAGAO DA','Paragrafo Primeiro').
contract_source_location('doc_ocs_042_2025',237,pages([18])).
contract_provenance('c042_2025_main_00237','doc_ocs_042_2025',paragraphs([237])).
contract_provenance_page('c042_2025_main_00237','doc_ocs_042_2025',pages([18])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00238','CLAUSULA DECIMA SEXTA — EQUIDADE DE GENERO E VALORIZAGAO DA','Na hipétese de ter havido decisao administrativa e/ou sentenga condenatéria, nos termos referidos no caput desta Clausula, a execugao do objeto contratual podera ser suspensa pelo BNDES até a comprovagado do cumprimento da reparagao imposta ou da reabilitaga4o do CONTRATADO ou de seus dirigentes, conforme o caso.').
clause_of('c042_2025_main_00238','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',238,'CLAUSULA DECIMA SEXTA — EQUIDADE DE GENERO E VALORIZAGAO DA','Na hipétese de ter havido decisao administrativa e/ou sentenga condenatéria, nos termos referidos no caput desta Clausula, a execugao do objeto contratual podera ser suspensa pelo BNDES até a comprovagado do cumprimento da reparagao imposta ou da reabilitaga4o do CONTRATADO ou de seus dirigentes, conforme o caso.').
contract_source_location('doc_ocs_042_2025',238,pages([18])).
contract_provenance('c042_2025_main_00238','doc_ocs_042_2025',paragraphs([238])).
contract_provenance_page('c042_2025_main_00238','doc_ocs_042_2025',pages([18])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00239','CLAUSULA DECIMA SEXTA — EQUIDADE DE GENERO E VALORIZAGAO DA','Paragrafo Segundo').
clause_of('c042_2025_main_00239','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',239,'CLAUSULA DECIMA SEXTA — EQUIDADE DE GENERO E VALORIZAGAO DA','Paragrafo Segundo').
contract_source_location('doc_ocs_042_2025',239,pages([18])).
contract_provenance('c042_2025_main_00239','doc_ocs_042_2025',paragraphs([239])).
contract_provenance_page('c042_2025_main_00239','doc_ocs_042_2025',pages([18])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00240','CLAUSULA DECIMA SEXTA — EQUIDADE DE GENERO E VALORIZAGAO DA','A comprovagaéo a que se refere 0 caput desta Clausula sera realizada por meio de declaragao, sem prejuizo da verificagao do sistema informativo interno do BNDES — Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexisténcia').
clause_of('c042_2025_main_00240','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',240,'CLAUSULA DECIMA SEXTA — EQUIDADE DE GENERO E VALORIZAGAO DA','A comprovagaéo a que se refere 0 caput desta Clausula sera realizada por meio de declaragao, sem prejuizo da verificagao do sistema informativo interno do BNDES — Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexisténcia').
contract_source_location('doc_ocs_042_2025',240,pages([18])).
contract_provenance('c042_2025_main_00240','doc_ocs_042_2025',paragraphs([240])).
contract_provenance_page('c042_2025_main_00240','doc_ocs_042_2025',pages([18])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00241','CLAUSULA DECIMA SEXTA — EQUIDADE DE GENERO E VALORIZAGAO DA','Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3').
clause_of('c042_2025_main_00241','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',241,'CLAUSULA DECIMA SEXTA — EQUIDADE DE GENERO E VALORIZAGAO DA','Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3').
contract_source_location('doc_ocs_042_2025',241,pages([19])).
contract_provenance('c042_2025_main_00241','doc_ocs_042_2025',paragraphs([241])).
contract_provenance_page('c042_2025_main_00241','doc_ocs_042_2025',pages([19])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00242','CLAUSULA DECIMA SEXTA — EQUIDADE DE GENERO E VALORIZAGAO DA','de sangao em face do CONTRATADO e/ou de seus dirigentes, administradores ou sdcios majoritarios que impega a contratacao.').
clause_of('c042_2025_main_00242','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',242,'CLAUSULA DECIMA SEXTA — EQUIDADE DE GENERO E VALORIZAGAO DA','de sangao em face do CONTRATADO e/ou de seus dirigentes, administradores ou sdcios majoritarios que impega a contratacao.').
contract_source_location('doc_ocs_042_2025',242,pages([19])).
contract_provenance('c042_2025_main_00242','doc_ocs_042_2025',paragraphs([242])).
contract_provenance_page('c042_2025_main_00242','doc_ocs_042_2025',pages([19])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00243','CLAUSULA DECIMA SETIMA — CESSAO DE CONTRATO OU DE CREDITO,','SUCESSAO CONTRATUAL E SUBCONTRATAGAO').
clause_of('c042_2025_main_00243','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',243,'CLAUSULA DECIMA SETIMA — CESSAO DE CONTRATO OU DE CREDITO,','SUCESSAO CONTRATUAL E SUBCONTRATAGAO').
contract_source_location('doc_ocs_042_2025',243,pages([19])).
contract_provenance('c042_2025_main_00243','doc_ocs_042_2025',paragraphs([243])).
contract_provenance_page('c042_2025_main_00243','doc_ocs_042_2025',pages([19])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00244','CLAUSULA DECIMA SETIMA — CESSAO DE CONTRATO OU DE CREDITO,','E vedada a cessdo deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissao, por parte do CONTRATADO, de qualquer titulo de crédito em razao do mesmo.').
clause_of('c042_2025_main_00244','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',244,'CLAUSULA DECIMA SETIMA — CESSAO DE CONTRATO OU DE CREDITO,','E vedada a cessdo deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissao, por parte do CONTRATADO, de qualquer titulo de crédito em razao do mesmo.').
contract_source_location('doc_ocs_042_2025',244,pages([19])).
contract_provenance('c042_2025_main_00244','doc_ocs_042_2025',paragraphs([244])).
contract_provenance_page('c042_2025_main_00244','doc_ocs_042_2025',pages([19])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00245','CLAUSULA DECIMA SETIMA — CESSAO DE CONTRATO OU DE CREDITO,','Paragrafo Primeiro E admitida a sucessao contratual nas hipoteses em que o CONTRATADO realizar as operagées societarias de fusao, cisao ou incorporagao, condicionada aos seguintes requisitos:').
clause_of('c042_2025_main_00245','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',245,'CLAUSULA DECIMA SETIMA — CESSAO DE CONTRATO OU DE CREDITO,','Paragrafo Primeiro E admitida a sucessao contratual nas hipoteses em que o CONTRATADO realizar as operagées societarias de fusao, cisao ou incorporagao, condicionada aos seguintes requisitos:').
contract_source_location('doc_ocs_042_2025',245,pages([19])).
contract_provenance('c042_2025_main_00245','doc_ocs_042_2025',paragraphs([245])).
contract_provenance_page('c042_2025_main_00245','doc_ocs_042_2025',pages([19])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00246','CLAUSULA DECIMA SETIMA — CESSAO DE CONTRATO OU DE CREDITO,','I. aquiescéncia prévia do BNDES, que analisara eventuais riscos ou prejuizos decorrentes de tal alteragao contratual; e').
clause_of('c042_2025_main_00246','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',246,'CLAUSULA DECIMA SETIMA — CESSAO DE CONTRATO OU DE CREDITO,','I. aquiescéncia prévia do BNDES, que analisara eventuais riscos ou prejuizos decorrentes de tal alteragao contratual; e').
contract_source_location('doc_ocs_042_2025',246,pages([19])).
contract_provenance('c042_2025_main_00246','doc_ocs_042_2025',paragraphs([246])).
contract_provenance_page('c042_2025_main_00246','doc_ocs_042_2025',pages([19])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00247','CLAUSULA DECIMA SETIMA — CESSAO DE CONTRATO OU DE CREDITO,','Il. manutengao de todas as condigédes contratuais e requisitos de habilitagao originais.').
clause_of('c042_2025_main_00247','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',247,'CLAUSULA DECIMA SETIMA — CESSAO DE CONTRATO OU DE CREDITO,','Il. manutengao de todas as condigédes contratuais e requisitos de habilitagao originais.').
contract_source_location('doc_ocs_042_2025',247,pages([19])).
contract_provenance('c042_2025_main_00247','doc_ocs_042_2025',paragraphs([247])).
contract_provenance_page('c042_2025_main_00247','doc_ocs_042_2025',pages([19])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00248','CLAUSULA DECIMA SETIMA — CESSAO DE CONTRATO OU DE CREDITO,','Paragrafo Segundo').
clause_of('c042_2025_main_00248','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',248,'CLAUSULA DECIMA SETIMA — CESSAO DE CONTRATO OU DE CREDITO,','Paragrafo Segundo').
contract_source_location('doc_ocs_042_2025',248,pages([19])).
contract_provenance('c042_2025_main_00248','doc_ocs_042_2025',paragraphs([248])).
contract_provenance_page('c042_2025_main_00248','doc_ocs_042_2025',pages([19])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00249','CLAUSULA DECIMA SETIMA — CESSAO DE CONTRATO OU DE CREDITO,','Caso ocorra a sucessao contratual admitida no Paragrafo anterior, o sucessor assumira integralmente a posicao do sucedido, passando a ser responsavel pela execugao do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
clause_of('c042_2025_main_00249','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',249,'CLAUSULA DECIMA SETIMA — CESSAO DE CONTRATO OU DE CREDITO,','Caso ocorra a sucessao contratual admitida no Paragrafo anterior, o sucessor assumira integralmente a posicao do sucedido, passando a ser responsavel pela execugao do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
contract_source_location('doc_ocs_042_2025',249,pages([19])).
contract_provenance('c042_2025_main_00249','doc_ocs_042_2025',paragraphs([249])).
contract_provenance_page('c042_2025_main_00249','doc_ocs_042_2025',pages([19])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00250','CLAUSULA DECIMA SETIMA — CESSAO DE CONTRATO OU DE CREDITO,','Paragrafo Terceiro E vedada a subcontratagao para a execugao do objeto deste Contrato.').
clause_of('c042_2025_main_00250','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',250,'CLAUSULA DECIMA SETIMA — CESSAO DE CONTRATO OU DE CREDITO,','Paragrafo Terceiro E vedada a subcontratagao para a execugao do objeto deste Contrato.').
contract_source_location('doc_ocs_042_2025',250,pages([19])).
contract_provenance('c042_2025_main_00250','doc_ocs_042_2025',paragraphs([250])).
contract_provenance_page('c042_2025_main_00250','doc_ocs_042_2025',pages([19])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00251','CLAUSULA DECIMA OITAVA - PENALIDADES','Em caso de inexecugao total ou parcial do Contrato, inclusive de descumprimento de exigéncia expressamente formulada pelo BNDES ou de inobservancia de qualquer obrigagao legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficara sujeito as seguintes penalidades:').
clause_of('c042_2025_main_00251','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',251,'CLAUSULA DECIMA OITAVA - PENALIDADES','Em caso de inexecugao total ou parcial do Contrato, inclusive de descumprimento de exigéncia expressamente formulada pelo BNDES ou de inobservancia de qualquer obrigagao legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficara sujeito as seguintes penalidades:').
contract_source_location('doc_ocs_042_2025',251,pages([19])).
contract_provenance('c042_2025_main_00251','doc_ocs_042_2025',paragraphs([251])).
contract_provenance_page('c042_2025_main_00251','doc_ocs_042_2025',pages([19])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00252','CLAUSULA DECIMA OITAVA - PENALIDADES','I. adverténcia; Il. multa, de acordo com o Anexo | (Projeto Basico); e').
clause_of('c042_2025_main_00252','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',252,'CLAUSULA DECIMA OITAVA - PENALIDADES','I. adverténcia; Il. multa, de acordo com o Anexo | (Projeto Basico); e').
contract_source_location('doc_ocs_042_2025',252,pages([19])).
contract_provenance('c042_2025_main_00252','doc_ocs_042_2025',paragraphs([252])).
contract_provenance_page('c042_2025_main_00252','doc_ocs_042_2025',pages([19])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00253','CLAUSULA DECIMA OITAVA - PENALIDADES','Ill. suspensao temporaria de participagao em licitagao e impedimento de contratar com o BNDES, por prazo nao superior a 2 (dois) anos, apurado de acordo com a gravidade da infragao.').
clause_of('c042_2025_main_00253','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',253,'CLAUSULA DECIMA OITAVA - PENALIDADES','Ill. suspensao temporaria de participagao em licitagao e impedimento de contratar com o BNDES, por prazo nao superior a 2 (dois) anos, apurado de acordo com a gravidade da infragao.').
contract_source_location('doc_ocs_042_2025',253,pages([19])).
contract_provenance('c042_2025_main_00253','doc_ocs_042_2025',paragraphs([253])).
contract_provenance_page('c042_2025_main_00253','doc_ocs_042_2025',pages([19])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00254','CLAUSULA DECIMA OITAVA - PENALIDADES','Paragrafo Primeiro').
clause_of('c042_2025_main_00254','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',254,'CLAUSULA DECIMA OITAVA - PENALIDADES','Paragrafo Primeiro').
contract_source_location('doc_ocs_042_2025',254,pages([19])).
contract_provenance('c042_2025_main_00254','doc_ocs_042_2025',paragraphs([254])).
contract_provenance_page('c042_2025_main_00254','doc_ocs_042_2025',pages([19])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00255','CLAUSULA DECIMA OITAVA - PENALIDADES','As penalidades serao aplicadas observadas as normas do Regulamento de Licitagd6es e Contratos do SISTEMA BNDES.').
clause_of('c042_2025_main_00255','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',255,'CLAUSULA DECIMA OITAVA - PENALIDADES','As penalidades serao aplicadas observadas as normas do Regulamento de Licitagd6es e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_042_2025',255,pages([19])).
contract_provenance('c042_2025_main_00255','doc_ocs_042_2025',paragraphs([255])).
contract_provenance_page('c042_2025_main_00255','doc_ocs_042_2025',pages([19])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00256','CLAUSULA DECIMA OITAVA - PENALIDADES','Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3').
clause_of('c042_2025_main_00256','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',256,'CLAUSULA DECIMA OITAVA - PENALIDADES','Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3').
contract_source_location('doc_ocs_042_2025',256,pages([20])).
contract_provenance('c042_2025_main_00256','doc_ocs_042_2025',paragraphs([256])).
contract_provenance_page('c042_2025_main_00256','doc_ocs_042_2025',pages([20])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00257','CLAUSULA DECIMA OITAVA - PENALIDADES','Paragrafo Segundo').
clause_of('c042_2025_main_00257','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',257,'CLAUSULA DECIMA OITAVA - PENALIDADES','Paragrafo Segundo').
contract_source_location('doc_ocs_042_2025',257,pages([20])).
contract_provenance('c042_2025_main_00257','doc_ocs_042_2025',paragraphs([257])).
contract_provenance_page('c042_2025_main_00257','doc_ocs_042_2025',pages([20])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00258','CLAUSULA DECIMA OITAVA - PENALIDADES','Contra a decisdo de aplicagao de penalidade, o CONTRATADO podera requerer a reconsideragao para a decisdo de adverténcia, ou interpor o recurso cabivel para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitagdes e Contratos do SISTEMA BNDES.').
clause_of('c042_2025_main_00258','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',258,'CLAUSULA DECIMA OITAVA - PENALIDADES','Contra a decisdo de aplicagao de penalidade, o CONTRATADO podera requerer a reconsideragao para a decisdo de adverténcia, ou interpor o recurso cabivel para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitagdes e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_042_2025',258,pages([20])).
contract_provenance('c042_2025_main_00258','doc_ocs_042_2025',paragraphs([258])).
contract_provenance_page('c042_2025_main_00258','doc_ocs_042_2025',pages([20])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00259','CLAUSULA DECIMA OITAVA - PENALIDADES','Paragrafo Terceiro').
clause_of('c042_2025_main_00259','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',259,'CLAUSULA DECIMA OITAVA - PENALIDADES','Paragrafo Terceiro').
contract_source_location('doc_ocs_042_2025',259,pages([20])).
contract_provenance('c042_2025_main_00259','doc_ocs_042_2025',paragraphs([259])).
contract_provenance_page('c042_2025_main_00259','doc_ocs_042_2025',pages([20])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00260','CLAUSULA DECIMA OITAVA - PENALIDADES','A imposigao de penalidade prevista nesta Clausula nao impede a extingao do Contrato pelo BNDES, nos termos da legislagao aplicavel e da Clausula de Extingao do Contrato.').
clause_of('c042_2025_main_00260','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',260,'CLAUSULA DECIMA OITAVA - PENALIDADES','A imposigao de penalidade prevista nesta Clausula nao impede a extingao do Contrato pelo BNDES, nos termos da legislagao aplicavel e da Clausula de Extingao do Contrato.').
contract_source_location('doc_ocs_042_2025',260,pages([20])).
contract_provenance('c042_2025_main_00260','doc_ocs_042_2025',paragraphs([260])).
contract_provenance_page('c042_2025_main_00260','doc_ocs_042_2025',pages([20])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00261','CLAUSULA DECIMA OITAVA - PENALIDADES','Paragrafo Quarto A multa podera ser aplicada juntamente com as demais penalidades.').
clause_of('c042_2025_main_00261','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',261,'CLAUSULA DECIMA OITAVA - PENALIDADES','Paragrafo Quarto A multa podera ser aplicada juntamente com as demais penalidades.').
contract_source_location('doc_ocs_042_2025',261,pages([20])).
contract_provenance('c042_2025_main_00261','doc_ocs_042_2025',paragraphs([261])).
contract_provenance_page('c042_2025_main_00261','doc_ocs_042_2025',pages([20])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00262','CLAUSULA DECIMA OITAVA - PENALIDADES','Paragrafo Quinto').
clause_of('c042_2025_main_00262','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',262,'CLAUSULA DECIMA OITAVA - PENALIDADES','Paragrafo Quinto').
contract_source_location('doc_ocs_042_2025',262,pages([20])).
contract_provenance('c042_2025_main_00262','doc_ocs_042_2025',paragraphs([262])).
contract_provenance_page('c042_2025_main_00262','doc_ocs_042_2025',pages([20])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00263','CLAUSULA DECIMA OITAVA - PENALIDADES','A multa aplicada ao CONTRATADO e os prejuizos causados ao BNDES serao deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrang¢a judicial da diferengca eventualmente nao coberta pelos mencionados créditos.').
clause_of('c042_2025_main_00263','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',263,'CLAUSULA DECIMA OITAVA - PENALIDADES','A multa aplicada ao CONTRATADO e os prejuizos causados ao BNDES serao deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrang¢a judicial da diferengca eventualmente nao coberta pelos mencionados créditos.').
contract_source_location('doc_ocs_042_2025',263,pages([20])).
contract_provenance('c042_2025_main_00263','doc_ocs_042_2025',paragraphs([263])).
contract_provenance_page('c042_2025_main_00263','doc_ocs_042_2025',pages([20])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00264','CLAUSULA DECIMA OITAVA - PENALIDADES','Paragrafo Sexto').
clause_of('c042_2025_main_00264','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',264,'CLAUSULA DECIMA OITAVA - PENALIDADES','Paragrafo Sexto').
contract_source_location('doc_ocs_042_2025',264,pages([20])).
contract_provenance('c042_2025_main_00264','doc_ocs_042_2025',paragraphs([264])).
contract_provenance_page('c042_2025_main_00264','doc_ocs_042_2025',pages([20])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00265','CLAUSULA DECIMA OITAVA - PENALIDADES','No caso de atos lesivos a Administragao Publica, nacional ou estrangeira, observar- se-do os termos da Lei n° 12.846/2013.').
clause_of('c042_2025_main_00265','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',265,'CLAUSULA DECIMA OITAVA - PENALIDADES','No caso de atos lesivos a Administragao Publica, nacional ou estrangeira, observar- se-do os termos da Lei n° 12.846/2013.').
contract_source_location('doc_ocs_042_2025',265,pages([20])).
contract_provenance('c042_2025_main_00265','doc_ocs_042_2025',paragraphs([265])).
contract_provenance_page('c042_2025_main_00265','doc_ocs_042_2025',pages([20])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00266','CLAUSULA DECIMA OITAVA - PENALIDADES','Paragrafo Sétimo').
clause_of('c042_2025_main_00266','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',266,'CLAUSULA DECIMA OITAVA - PENALIDADES','Paragrafo Sétimo').
contract_source_location('doc_ocs_042_2025',266,pages([20])).
contract_provenance('c042_2025_main_00266','doc_ocs_042_2025',paragraphs([266])).
contract_provenance_page('c042_2025_main_00266','doc_ocs_042_2025',pages([20])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00267','CLAUSULA DECIMA OITAVA - PENALIDADES','A celebragao de Termo de Ajustamento de Conduta prevista no Regulamento de Licitagdes e Contratos do Sistema BNDES nao importa em rentncia as penalidades prevista neste Contrato e no Anexo | (Termo de Referéncia).').
clause_of('c042_2025_main_00267','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',267,'CLAUSULA DECIMA OITAVA - PENALIDADES','A celebragao de Termo de Ajustamento de Conduta prevista no Regulamento de Licitagdes e Contratos do Sistema BNDES nao importa em rentncia as penalidades prevista neste Contrato e no Anexo | (Termo de Referéncia).').
contract_source_location('doc_ocs_042_2025',267,pages([20])).
contract_provenance('c042_2025_main_00267','doc_ocs_042_2025',paragraphs([267])).
contract_provenance_page('c042_2025_main_00267','doc_ocs_042_2025',pages([20])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00268','CLAUSULA DECIMA OITAVA - PENALIDADES','Paragrafo Oitavo A sangao prevista no inciso Ill desta Clausula também podera ser aplicada as sociedades ou profissionais que:').
clause_of('c042_2025_main_00268','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',268,'CLAUSULA DECIMA OITAVA - PENALIDADES','Paragrafo Oitavo A sangao prevista no inciso Ill desta Clausula também podera ser aplicada as sociedades ou profissionais que:').
contract_source_location('doc_ocs_042_2025',268,pages([20])).
contract_provenance('c042_2025_main_00268','doc_ocs_042_2025',paragraphs([268])).
contract_provenance_page('c042_2025_main_00268','doc_ocs_042_2025',pages([20])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00269','CLAUSULA DECIMA OITAVA - PENALIDADES','I. tenham sofrido condenagao definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
clause_of('c042_2025_main_00269','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',269,'CLAUSULA DECIMA OITAVA - PENALIDADES','I. tenham sofrido condenagao definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
contract_source_location('doc_ocs_042_2025',269,pages([20])).
contract_provenance('c042_2025_main_00269','doc_ocs_042_2025',paragraphs([269])).
contract_provenance_page('c042_2025_main_00269','doc_ocs_042_2025',pages([20])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00270','CLAUSULA DECIMA OITAVA - PENALIDADES','Il. tenham praticado atos ilicitos visando frustrar os objetivos da licitagao;').
clause_of('c042_2025_main_00270','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',270,'CLAUSULA DECIMA OITAVA - PENALIDADES','Il. tenham praticado atos ilicitos visando frustrar os objetivos da licitagao;').
contract_source_location('doc_ocs_042_2025',270,pages([20])).
contract_provenance('c042_2025_main_00270','doc_ocs_042_2025',paragraphs([270])).
contract_provenance_page('c042_2025_main_00270','doc_ocs_042_2025',pages([20])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00271','CLAUSULA DECIMA OITAVA - PENALIDADES','Ill. demonstrem nao possuir idoneidade para contratar com o BNDES em virtude de atos ilicitos praticados.').
clause_of('c042_2025_main_00271','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',271,'CLAUSULA DECIMA OITAVA - PENALIDADES','Ill. demonstrem nao possuir idoneidade para contratar com o BNDES em virtude de atos ilicitos praticados.').
contract_source_location('doc_ocs_042_2025',271,pages([20])).
contract_provenance('c042_2025_main_00271','doc_ocs_042_2025',paragraphs([271])).
contract_provenance_page('c042_2025_main_00271','doc_ocs_042_2025',pages([20])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00272','CLAUSULA DECIMA NONA — ALTERAGOES CONTRATUAIS','O presente Contrato podera ser alterado, por acordo entre as partes, nas hipdteses disciplinadas no art. 81 da Lei n° 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
clause_of('c042_2025_main_00272','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',272,'CLAUSULA DECIMA NONA — ALTERAGOES CONTRATUAIS','O presente Contrato podera ser alterado, por acordo entre as partes, nas hipdteses disciplinadas no art. 81 da Lei n° 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
contract_source_location('doc_ocs_042_2025',272,pages([20])).
contract_provenance('c042_2025_main_00272','doc_ocs_042_2025',paragraphs([272])).
contract_provenance_page('c042_2025_main_00272','doc_ocs_042_2025',pages([20])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00273','CLAUSULA DECIMA NONA — ALTERAGOES CONTRATUAIS','I. as alterag6es devem preservar o equilibrio econdmico-financeiro do Contrato; e').
clause_of('c042_2025_main_00273','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',273,'CLAUSULA DECIMA NONA — ALTERAGOES CONTRATUAIS','I. as alterag6es devem preservar o equilibrio econdmico-financeiro do Contrato; e').
contract_source_location('doc_ocs_042_2025',273,pages([20])).
contract_provenance('c042_2025_main_00273','doc_ocs_042_2025',paragraphs([273])).
contract_provenance_page('c042_2025_main_00273','doc_ocs_042_2025',pages([20])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00274','CLAUSULA DECIMA NONA — ALTERAGOES CONTRATUAIS','Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) A Unidade Gestora: AJI/JULIC/GLIC3').
clause_of('c042_2025_main_00274','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',274,'CLAUSULA DECIMA NONA — ALTERAGOES CONTRATUAIS','Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) A Unidade Gestora: AJI/JULIC/GLIC3').
contract_source_location('doc_ocs_042_2025',274,pages([21])).
contract_provenance('c042_2025_main_00274','doc_ocs_042_2025',paragraphs([274])).
contract_provenance_page('c042_2025_main_00274','doc_ocs_042_2025',pages([21])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00275','CLAUSULA DECIMA NONA — ALTERAGOES CONTRATUAIS','Il. 6 vedada a modificagao contratual que desnature o objeto da contratagao ou afete as condigées essenciais previstas no Projeto Basico (Anexo | deste Contrato).').
clause_of('c042_2025_main_00275','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',275,'CLAUSULA DECIMA NONA — ALTERAGOES CONTRATUAIS','Il. 6 vedada a modificagao contratual que desnature o objeto da contratagao ou afete as condigées essenciais previstas no Projeto Basico (Anexo | deste Contrato).').
contract_source_location('doc_ocs_042_2025',275,pages([21])).
contract_provenance('c042_2025_main_00275','doc_ocs_042_2025',paragraphs([275])).
contract_provenance_page('c042_2025_main_00275','doc_ocs_042_2025',pages([21])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00276','CLAUSULA DECIMA NONA — ALTERAGOES CONTRATUAIS','Paragrafo Primeiro').
clause_of('c042_2025_main_00276','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',276,'CLAUSULA DECIMA NONA — ALTERAGOES CONTRATUAIS','Paragrafo Primeiro').
contract_source_location('doc_ocs_042_2025',276,pages([21])).
contract_provenance('c042_2025_main_00276','doc_ocs_042_2025',paragraphs([276])).
contract_provenance_page('c042_2025_main_00276','doc_ocs_042_2025',pages([21])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00277','CLAUSULA DECIMA NONA — ALTERAGOES CONTRATUAIS','Em atengao aos principios que regem as relagédes contratuais, nas hipdteses em que for imprescindivel a alteragao deste Contrato para viabilizar sua plena execugao, conforme demonstrado em processo administrativo, nao cabera a recusa das partes a respectiva formalizagao, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
clause_of('c042_2025_main_00277','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',277,'CLAUSULA DECIMA NONA — ALTERAGOES CONTRATUAIS','Em atengao aos principios que regem as relagédes contratuais, nas hipdteses em que for imprescindivel a alteragao deste Contrato para viabilizar sua plena execugao, conforme demonstrado em processo administrativo, nao cabera a recusa das partes a respectiva formalizagao, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
contract_source_location('doc_ocs_042_2025',277,pages([21])).
contract_provenance('c042_2025_main_00277','doc_ocs_042_2025',paragraphs([277])).
contract_provenance_page('c042_2025_main_00277','doc_ocs_042_2025',pages([21])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00278','CLAUSULA DECIMA NONA — ALTERAGOES CONTRATUAIS','Paragrafo Segundo A parte que, injustificadamente, se recusar a promover a alteragao contratual indicada no Paragrafo anterior, devera responder pelos danos eventualmente causados, sem prejuizo das demais consequéncias previstas neste Instrumento e na legislagao vigente.').
clause_of('c042_2025_main_00278','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',278,'CLAUSULA DECIMA NONA — ALTERAGOES CONTRATUAIS','Paragrafo Segundo A parte que, injustificadamente, se recusar a promover a alteragao contratual indicada no Paragrafo anterior, devera responder pelos danos eventualmente causados, sem prejuizo das demais consequéncias previstas neste Instrumento e na legislagao vigente.').
contract_source_location('doc_ocs_042_2025',278,pages([21])).
contract_provenance('c042_2025_main_00278','doc_ocs_042_2025',paragraphs([278])).
contract_provenance_page('c042_2025_main_00278','doc_ocs_042_2025',pages([21])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00279','CLAUSULA DECIMA NONA — ALTERAGOES CONTRATUAIS','Paragrafo Terceiro').
clause_of('c042_2025_main_00279','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',279,'CLAUSULA DECIMA NONA — ALTERAGOES CONTRATUAIS','Paragrafo Terceiro').
contract_source_location('doc_ocs_042_2025',279,pages([21])).
contract_provenance('c042_2025_main_00279','doc_ocs_042_2025',paragraphs([279])).
contract_provenance_page('c042_2025_main_00279','doc_ocs_042_2025',pages([21])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00280','CLAUSULA DECIMA NONA — ALTERAGOES CONTRATUAIS','As alteragdes contratuais serao formalizadas mediante instrumento aditivo, ressalvadas as hipdteses legais que admitem a alteragao por apostilamento, os ajustes necessarios a eventual corregao de erros materiais ou a alteragao de dados acessorios do Contrato e alteragdes de precos decorrentes decorrente de reajuste, repactuagao ou revisao de precos causada por alteragdes na legislagao tributaria, que poderao ser celebrados por meio epistolar.').
clause_of('c042_2025_main_00280','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',280,'CLAUSULA DECIMA NONA — ALTERAGOES CONTRATUAIS','As alteragdes contratuais serao formalizadas mediante instrumento aditivo, ressalvadas as hipdteses legais que admitem a alteragao por apostilamento, os ajustes necessarios a eventual corregao de erros materiais ou a alteragao de dados acessorios do Contrato e alteragdes de precos decorrentes decorrente de reajuste, repactuagao ou revisao de precos causada por alteragdes na legislagao tributaria, que poderao ser celebrados por meio epistolar.').
contract_source_location('doc_ocs_042_2025',280,pages([21])).
contract_provenance('c042_2025_main_00280','doc_ocs_042_2025',paragraphs([280])).
contract_provenance_page('c042_2025_main_00280','doc_ocs_042_2025',pages([21])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00281','CLAUSULA VIGESIMA — EXTINGAO DO CONTRATO','O presente Contrato podera ser extinto de acordo com as hipdteses previstas na legislagao, e ainda:').
clause_of('c042_2025_main_00281','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',281,'CLAUSULA VIGESIMA — EXTINGAO DO CONTRATO','O presente Contrato podera ser extinto de acordo com as hipdteses previstas na legislagao, e ainda:').
contract_source_location('doc_ocs_042_2025',281,pages([21])).
contract_provenance('c042_2025_main_00281','doc_ocs_042_2025',paragraphs([281])).
contract_provenance_page('c042_2025_main_00281','doc_ocs_042_2025',pages([21])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00282','CLAUSULA VIGESIMA — EXTINGAO DO CONTRATO','I. consensualmente, formalizada em autorizagao escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedéncia minima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes a época da rescisao;').
clause_of('c042_2025_main_00282','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',282,'CLAUSULA VIGESIMA — EXTINGAO DO CONTRATO','I. consensualmente, formalizada em autorizagao escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedéncia minima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes a época da rescisao;').
contract_source_location('doc_ocs_042_2025',282,pages([21])).
contract_provenance('c042_2025_main_00282','doc_ocs_042_2025',paragraphs([282])).
contract_provenance_page('c042_2025_main_00282','doc_ocs_042_2025',pages([21])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00283','CLAUSULA VIGESIMA — EXTINGAO DO CONTRATO','Il. em razao do inadimplemento total ou parcial de qualquer de suas obrigagdes, cabendo a parte inocente notificar a outra por escrito, assinalando-lhe prazo razoavel para o cumprimento das obrigagdes, quando o mesmo nao for previamente fixado neste instrumento ou em seus anexos;').
clause_of('c042_2025_main_00283','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',283,'CLAUSULA VIGESIMA — EXTINGAO DO CONTRATO','Il. em razao do inadimplemento total ou parcial de qualquer de suas obrigagdes, cabendo a parte inocente notificar a outra por escrito, assinalando-lhe prazo razoavel para o cumprimento das obrigagdes, quando o mesmo nao for previamente fixado neste instrumento ou em seus anexos;').
contract_source_location('doc_ocs_042_2025',283,pages([21])).
contract_provenance('c042_2025_main_00283','doc_ocs_042_2025',paragraphs([283])).
contract_provenance_page('c042_2025_main_00283','doc_ocs_042_2025',pages([21])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00284','CLAUSULA VIGESIMA — EXTINGAO DO CONTRATO','Il. na auséncia de liberagdo, por parte do BNDES, de area, local ou objeto necessario para a sua execugao, nos prazos contratuais;').
clause_of('c042_2025_main_00284','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',284,'CLAUSULA VIGESIMA — EXTINGAO DO CONTRATO','Il. na auséncia de liberagdo, por parte do BNDES, de area, local ou objeto necessario para a sua execugao, nos prazos contratuais;').
contract_source_location('doc_ocs_042_2025',284,pages([21])).
contract_provenance('c042_2025_main_00284','doc_ocs_042_2025',paragraphs([284])).
contract_provenance_page('c042_2025_main_00284','doc_ocs_042_2025',pages([21])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00285','CLAUSULA VIGESIMA — EXTINGAO DO CONTRATO','IV. em virtude da suspensao da execugao do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspens6es que totalizem o mesmo prazo;').
clause_of('c042_2025_main_00285','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',285,'CLAUSULA VIGESIMA — EXTINGAO DO CONTRATO','IV. em virtude da suspensao da execugao do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspens6es que totalizem o mesmo prazo;').
contract_source_location('doc_ocs_042_2025',285,pages([21])).
contract_provenance('c042_2025_main_00285','doc_ocs_042_2025',paragraphs([285])).
contract_provenance_page('c042_2025_main_00285','doc_ocs_042_2025',pages([21])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00286','CLAUSULA VIGESIMA — EXTINGAO DO CONTRATO','V. quando for decretada a faléncia do CONTRATADO;').
clause_of('c042_2025_main_00286','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',286,'CLAUSULA VIGESIMA — EXTINGAO DO CONTRATO','V. quando for decretada a faléncia do CONTRATADO;').
contract_source_location('doc_ocs_042_2025',286,pages([21])).
contract_provenance('c042_2025_main_00286','doc_ocs_042_2025',paragraphs([286])).
contract_provenance_page('c042_2025_main_00286','doc_ocs_042_2025',pages([21])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00287','CLAUSULA VIGESIMA — EXTINGAO DO CONTRATO','VI. caso o CONTRATADO perca uma das condigées de habilitagao exigidas quando da contratagao;').
clause_of('c042_2025_main_00287','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',287,'CLAUSULA VIGESIMA — EXTINGAO DO CONTRATO','VI. caso o CONTRATADO perca uma das condigées de habilitagao exigidas quando da contratagao;').
contract_source_location('doc_ocs_042_2025',287,pages([21])).
contract_provenance('c042_2025_main_00287','doc_ocs_042_2025',paragraphs([287])).
contract_provenance_page('c042_2025_main_00287','doc_ocs_042_2025',pages([21])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00288','CLAUSULA VIGESIMA — EXTINGAO DO CONTRATO','Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3').
clause_of('c042_2025_main_00288','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',288,'CLAUSULA VIGESIMA — EXTINGAO DO CONTRATO','Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3').
contract_source_location('doc_ocs_042_2025',288,pages([22])).
contract_provenance('c042_2025_main_00288','doc_ocs_042_2025',paragraphs([288])).
contract_provenance_page('c042_2025_main_00288','doc_ocs_042_2025',pages([22])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00289','CLAUSULA VIGESIMA — EXTINGAO DO CONTRATO','VIL. na hipdtese de descumprimento do previsto na Clausula de Cessdo de Contrato ou de Crédito, Sucessao Contratual e Subcontratagao;').
clause_of('c042_2025_main_00289','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',289,'CLAUSULA VIGESIMA — EXTINGAO DO CONTRATO','VIL. na hipdtese de descumprimento do previsto na Clausula de Cessdo de Contrato ou de Crédito, Sucessao Contratual e Subcontratagao;').
contract_source_location('doc_ocs_042_2025',289,pages([22])).
contract_provenance('c042_2025_main_00289','doc_ocs_042_2025',paragraphs([289])).
contract_provenance_page('c042_2025_main_00289','doc_ocs_042_2025',pages([22])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00290','CLAUSULA VIGESIMA — EXTINGAO DO CONTRATO','Vill. caso o CONTRATADO seja declarada inid6énea pela Uniao, por Estado ou pelo Distrito Federal;').
clause_of('c042_2025_main_00290','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',290,'CLAUSULA VIGESIMA — EXTINGAO DO CONTRATO','Vill. caso o CONTRATADO seja declarada inid6énea pela Uniao, por Estado ou pelo Distrito Federal;').
contract_source_location('doc_ocs_042_2025',290,pages([22])).
contract_provenance('c042_2025_main_00290','doc_ocs_042_2025',paragraphs([290])).
contract_provenance_page('c042_2025_main_00290','doc_ocs_042_2025',pages([22])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00291','CLAUSULA VIGESIMA — EXTINGAO DO CONTRATO','IX. em fungao da suspensao do direito de o CONTRATADO licitar ou contratar com o BNDES;').
clause_of('c042_2025_main_00291','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',291,'CLAUSULA VIGESIMA — EXTINGAO DO CONTRATO','IX. em fungao da suspensao do direito de o CONTRATADO licitar ou contratar com o BNDES;').
contract_source_location('doc_ocs_042_2025',291,pages([22])).
contract_provenance('c042_2025_main_00291','doc_ocs_042_2025',paragraphs([291])).
contract_provenance_page('c042_2025_main_00291','doc_ocs_042_2025',pages([22])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00292','CLAUSULA VIGESIMA — EXTINGAO DO CONTRATO','X. na hipdtese de caracterizagao de ato lesivo a Administragao Publica, nos termos da Lei n° 12.846/2013, cometido pelo CONTRATADO no processo de contratagao ou por ocasiao da execugao conitratual;').
clause_of('c042_2025_main_00292','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',292,'CLAUSULA VIGESIMA — EXTINGAO DO CONTRATO','X. na hipdtese de caracterizagao de ato lesivo a Administragao Publica, nos termos da Lei n° 12.846/2013, cometido pelo CONTRATADO no processo de contratagao ou por ocasiao da execugao conitratual;').
contract_source_location('doc_ocs_042_2025',292,pages([22])).
contract_provenance('c042_2025_main_00292','doc_ocs_042_2025',paragraphs([292])).
contract_provenance_page('c042_2025_main_00292','doc_ocs_042_2025',pages([22])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00293','CLAUSULA VIGESIMA — EXTINGAO DO CONTRATO','XI. em razao da dissolugao do CONTRATADO;').
clause_of('c042_2025_main_00293','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',293,'CLAUSULA VIGESIMA — EXTINGAO DO CONTRATO','XI. em razao da dissolugao do CONTRATADO;').
contract_source_location('doc_ocs_042_2025',293,pages([22])).
contract_provenance('c042_2025_main_00293','doc_ocs_042_2025',paragraphs([293])).
contract_provenance_page('c042_2025_main_00293','doc_ocs_042_2025',pages([22])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00294','CLAUSULA VIGESIMA — EXTINGAO DO CONTRATO','XII. quando da ocorréncia de caso fortuito ou de forga maior, regularmente comprovado, impeditivo da execugao do Contrato.').
clause_of('c042_2025_main_00294','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',294,'CLAUSULA VIGESIMA — EXTINGAO DO CONTRATO','XII. quando da ocorréncia de caso fortuito ou de forga maior, regularmente comprovado, impeditivo da execugao do Contrato.').
contract_source_location('doc_ocs_042_2025',294,pages([22])).
contract_provenance('c042_2025_main_00294','doc_ocs_042_2025',paragraphs([294])).
contract_provenance_page('c042_2025_main_00294','doc_ocs_042_2025',pages([22])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00295','CLAUSULA VIGESIMA — EXTINGAO DO CONTRATO','Paragrafo Primeiro Caracteriza inadimplemento das obrigagdes de pagamento pecuniario do presente Contrato, a mora superior a 90 (noventa) dias.').
clause_of('c042_2025_main_00295','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',295,'CLAUSULA VIGESIMA — EXTINGAO DO CONTRATO','Paragrafo Primeiro Caracteriza inadimplemento das obrigagdes de pagamento pecuniario do presente Contrato, a mora superior a 90 (noventa) dias.').
contract_source_location('doc_ocs_042_2025',295,pages([22])).
contract_provenance('c042_2025_main_00295','doc_ocs_042_2025',paragraphs([295])).
contract_provenance_page('c042_2025_main_00295','doc_ocs_042_2025',pages([22])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00296','CLAUSULA VIGESIMA — EXTINGAO DO CONTRATO','Paragrafo Segundo').
clause_of('c042_2025_main_00296','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',296,'CLAUSULA VIGESIMA — EXTINGAO DO CONTRATO','Paragrafo Segundo').
contract_source_location('doc_ocs_042_2025',296,pages([22])).
contract_provenance('c042_2025_main_00296','doc_ocs_042_2025',paragraphs([296])).
contract_provenance_page('c042_2025_main_00296','doc_ocs_042_2025',pages([22])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00297','CLAUSULA VIGESIMA — EXTINGAO DO CONTRATO','Os casos de extingao contratual convencionados no caput desta Clausula deverao ser precedidos de notificagao escrita a outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelagao judicial.').
clause_of('c042_2025_main_00297','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',297,'CLAUSULA VIGESIMA — EXTINGAO DO CONTRATO','Os casos de extingao contratual convencionados no caput desta Clausula deverao ser precedidos de notificagao escrita a outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelagao judicial.').
contract_source_location('doc_ocs_042_2025',297,pages([22])).
contract_provenance('c042_2025_main_00297','doc_ocs_042_2025',paragraphs([297])).
contract_provenance_page('c042_2025_main_00297','doc_ocs_042_2025',pages([22])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00298','CLAUSULA VIGESIMA PRIMEIRA — DISPOSICGOES FINAIS','Este Contrato representa todo o acordo entre as partes com relagao ao objeto nele previsto.').
clause_of('c042_2025_main_00298','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',298,'CLAUSULA VIGESIMA PRIMEIRA — DISPOSICGOES FINAIS','Este Contrato representa todo o acordo entre as partes com relagao ao objeto nele previsto.').
contract_source_location('doc_ocs_042_2025',298,pages([22])).
contract_provenance('c042_2025_main_00298','doc_ocs_042_2025',paragraphs([298])).
contract_provenance_page('c042_2025_main_00298','doc_ocs_042_2025',pages([22])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00299','CLAUSULA VIGESIMA PRIMEIRA — DISPOSICGOES FINAIS','Paragrafo Primeiro').
clause_of('c042_2025_main_00299','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',299,'CLAUSULA VIGESIMA PRIMEIRA — DISPOSICGOES FINAIS','Paragrafo Primeiro').
contract_source_location('doc_ocs_042_2025',299,pages([22])).
contract_provenance('c042_2025_main_00299','doc_ocs_042_2025',paragraphs([299])).
contract_provenance_page('c042_2025_main_00299','doc_ocs_042_2025',pages([22])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00300','CLAUSULA VIGESIMA PRIMEIRA — DISPOSICGOES FINAIS','Integram o presente Contrato:').
clause_of('c042_2025_main_00300','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',300,'CLAUSULA VIGESIMA PRIMEIRA — DISPOSICGOES FINAIS','Integram o presente Contrato:').
contract_source_location('doc_ocs_042_2025',300,pages([22])).
contract_provenance('c042_2025_main_00300','doc_ocs_042_2025',paragraphs([300])).
contract_provenance_page('c042_2025_main_00300','doc_ocs_042_2025',pages([22])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00301','CLAUSULA VIGESIMA PRIMEIRA — DISPOSICGOES FINAIS','Anexo | — Projeto Basico').
clause_of('c042_2025_main_00301','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',301,'CLAUSULA VIGESIMA PRIMEIRA — DISPOSICGOES FINAIS','Anexo | — Projeto Basico').
contract_source_location('doc_ocs_042_2025',301,pages([22])).
contract_provenance('c042_2025_main_00301','doc_ocs_042_2025',paragraphs([301])).
contract_provenance_page('c042_2025_main_00301','doc_ocs_042_2025',pages([22])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00302','CLAUSULA VIGESIMA PRIMEIRA — DISPOSICGOES FINAIS','Anexo II - Proposta').
clause_of('c042_2025_main_00302','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',302,'CLAUSULA VIGESIMA PRIMEIRA — DISPOSICGOES FINAIS','Anexo II - Proposta').
contract_source_location('doc_ocs_042_2025',302,pages([22])).
contract_provenance('c042_2025_main_00302','doc_ocs_042_2025',paragraphs([302])).
contract_provenance_page('c042_2025_main_00302','doc_ocs_042_2025',pages([22])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00303','CLAUSULA VIGESIMA PRIMEIRA — DISPOSICGOES FINAIS','Anexo III - Matriz de Risco').
clause_of('c042_2025_main_00303','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',303,'CLAUSULA VIGESIMA PRIMEIRA — DISPOSICGOES FINAIS','Anexo III - Matriz de Risco').
contract_source_location('doc_ocs_042_2025',303,pages([22])).
contract_provenance('c042_2025_main_00303','doc_ocs_042_2025',paragraphs([303])).
contract_provenance_page('c042_2025_main_00303','doc_ocs_042_2025',pages([22])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00304','CLAUSULA VIGESIMA PRIMEIRA — DISPOSICGOES FINAIS','Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Termo de Confidencialidade para Profissionais').
clause_of('c042_2025_main_00304','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',304,'CLAUSULA VIGESIMA PRIMEIRA — DISPOSICGOES FINAIS','Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Termo de Confidencialidade para Profissionais').
contract_source_location('doc_ocs_042_2025',304,pages([22])).
contract_provenance('c042_2025_main_00304','doc_ocs_042_2025',paragraphs([304])).
contract_provenance_page('c042_2025_main_00304','doc_ocs_042_2025',pages([22])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00305','CLAUSULA VIGESIMA PRIMEIRA — DISPOSICGOES FINAIS','Paragrafo Segundo').
clause_of('c042_2025_main_00305','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',305,'CLAUSULA VIGESIMA PRIMEIRA — DISPOSICGOES FINAIS','Paragrafo Segundo').
contract_source_location('doc_ocs_042_2025',305,pages([22])).
contract_provenance('c042_2025_main_00305','doc_ocs_042_2025',paragraphs([305])).
contract_provenance_page('c042_2025_main_00305','doc_ocs_042_2025',pages([22])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00306','CLAUSULA VIGESIMA PRIMEIRA — DISPOSICGOES FINAIS','A omiss4o ou tolerancia quanto a exigéncia do estrito cumprimento das obrigagdes contratuais ou ao exercicio de prerrogativa decorrente deste Contrato nao constituira renuncia ou novagéo nem impedira as partes de exercerem os seus direitos a qualquer tempo.').
clause_of('c042_2025_main_00306','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',306,'CLAUSULA VIGESIMA PRIMEIRA — DISPOSICGOES FINAIS','A omiss4o ou tolerancia quanto a exigéncia do estrito cumprimento das obrigagdes contratuais ou ao exercicio de prerrogativa decorrente deste Contrato nao constituira renuncia ou novagéo nem impedira as partes de exercerem os seus direitos a qualquer tempo.').
contract_source_location('doc_ocs_042_2025',306,pages([22])).
contract_provenance('c042_2025_main_00306','doc_ocs_042_2025',paragraphs([306])).
contract_provenance_page('c042_2025_main_00306','doc_ocs_042_2025',pages([22])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00307','CLAUSULA VIGESIMA PRIMEIRA — DISPOSICGOES FINAIS','Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3').
clause_of('c042_2025_main_00307','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',307,'CLAUSULA VIGESIMA PRIMEIRA — DISPOSICGOES FINAIS','Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Bu Unidade Gestora: AJI/JULIC/GLIC3').
contract_source_location('doc_ocs_042_2025',307,pages([23])).
contract_provenance('c042_2025_main_00307','doc_ocs_042_2025',paragraphs([307])).
contract_provenance_page('c042_2025_main_00307','doc_ocs_042_2025',pages([23])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00308','CLAUSULA VIGESIMA SEGUNDA — FORO','E competente o foro da cidade do Rio de Janeiro para solucionar eventuais litigios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
clause_of('c042_2025_main_00308','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',308,'CLAUSULA VIGESIMA SEGUNDA — FORO','E competente o foro da cidade do Rio de Janeiro para solucionar eventuais litigios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
contract_source_location('doc_ocs_042_2025',308,pages([23])).
contract_provenance('c042_2025_main_00308','doc_ocs_042_2025',paragraphs([308])).
contract_provenance_page('c042_2025_main_00308','doc_ocs_042_2025',pages([23])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00309','CLAUSULA VIGESIMA SEGUNDA — FORO','As partes consideram, para todos os efeitos, a data da Ultima assinatura digital como a data de formalizagao juridica deste instrumento.').
clause_of('c042_2025_main_00309','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',309,'CLAUSULA VIGESIMA SEGUNDA — FORO','As partes consideram, para todos os efeitos, a data da Ultima assinatura digital como a data de formalizagao juridica deste instrumento.').
contract_source_location('doc_ocs_042_2025',309,pages([23])).
contract_provenance('c042_2025_main_00309','doc_ocs_042_2025',paragraphs([309])).
contract_provenance_page('c042_2025_main_00309','doc_ocs_042_2025',pages([23])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00310','CLAUSULA VIGESIMA SEGUNDA — FORO','As folhas deste contrato foram conferidas por Marcio Oliveira da Rocha, advogado do BNDES, por autorizagao do representante legal que o assina.').
clause_of('c042_2025_main_00310','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',310,'CLAUSULA VIGESIMA SEGUNDA — FORO','As folhas deste contrato foram conferidas por Marcio Oliveira da Rocha, advogado do BNDES, por autorizagao do representante legal que o assina.').
contract_source_location('doc_ocs_042_2025',310,pages([23])).
contract_provenance('c042_2025_main_00310','doc_ocs_042_2025',paragraphs([310])).
contract_provenance_page('c042_2025_main_00310','doc_ocs_042_2025',pages([23])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00311','CLAUSULA VIGESIMA SEGUNDA — FORO','BANCO NACIONAL DE DESENVOLVIMENTO ECONOMICO E SOCIAL — BNDES').
clause_of('c042_2025_main_00311','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',311,'CLAUSULA VIGESIMA SEGUNDA — FORO','BANCO NACIONAL DE DESENVOLVIMENTO ECONOMICO E SOCIAL — BNDES').
contract_source_location('doc_ocs_042_2025',311,pages([23])).
contract_provenance('c042_2025_main_00311','doc_ocs_042_2025',paragraphs([311])).
contract_provenance_page('c042_2025_main_00311','doc_ocs_042_2025',pages([23])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00312','CLAUSULA VIGESIMA SEGUNDA — FORO','RTM — REDE DE TELECOMUNICAGOES').
clause_of('c042_2025_main_00312','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',312,'CLAUSULA VIGESIMA SEGUNDA — FORO','RTM — REDE DE TELECOMUNICAGOES').
contract_source_location('doc_ocs_042_2025',312,pages([23])).
contract_provenance('c042_2025_main_00312','doc_ocs_042_2025',paragraphs([312])).
contract_provenance_page('c042_2025_main_00312','doc_ocs_042_2025',pages([23])).
contract_clause('contrato_ocs_042_2025','c042_2025_main_00313','CLAUSULA VIGESIMA SEGUNDA — FORO','Testemunhas:').
clause_of('c042_2025_main_00313','contrato_ocs_042_2025').
contract_source_unit('doc_ocs_042_2025',313,'CLAUSULA VIGESIMA SEGUNDA — FORO','Testemunhas:').
contract_source_location('doc_ocs_042_2025',313,pages([23])).
contract_provenance('c042_2025_main_00313','doc_ocs_042_2025',paragraphs([313])).
contract_provenance_page('c042_2025_main_00313','doc_ocs_042_2025',pages([23])).
contract_clause('contrato_ocs_042_2025','c042_2025_et_00001','Preambulo','@) BNDES').
clause_of('c042_2025_et_00001','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',1,'@) BNDES').
et_source_item('et_ocs_042_2025',1,'pagina_24').
et_source_location('et_ocs_042_2025',1,pages([24])).
et_specification('et_ocs_042_2025',1,'dedicated_financial_network_links_access_support_management','documented_item','@) BNDES').
et_provenance('c042_2025_et_00001','et_ocs_042_2025',paragraphs([1])).
et_provenance_page('c042_2025_et_00001','et_ocs_042_2025',pages([24])).
et_clause_scope('c042_2025_et_00001','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00002','Preambulo','Classificagdo: Documento Ostensivo (Lei n® 13.303/2016)').
clause_of('c042_2025_et_00002','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',2,'Classificagdo: Documento Ostensivo (Lei n® 13.303/2016)').
et_source_item('et_ocs_042_2025',2,'pagina_24').
et_source_location('et_ocs_042_2025',2,pages([24])).
et_specification('et_ocs_042_2025',2,'dedicated_financial_network_links_access_support_management','documented_item','Classificagdo: Documento Ostensivo (Lei n® 13.303/2016)').
et_provenance('c042_2025_et_00002','et_ocs_042_2025',paragraphs([2])).
et_provenance_page('c042_2025_et_00002','et_ocs_042_2025',pages([24])).
et_clause_scope('c042_2025_et_00002','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00003','Preambulo','ANEXO | —- PROJETO BASICO').
clause_of('c042_2025_et_00003','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',3,'ANEXO | —- PROJETO BASICO').
et_source_item('et_ocs_042_2025',3,'pagina_24').
et_source_location('et_ocs_042_2025',3,pages([24])).
et_specification('et_ocs_042_2025',3,'dedicated_financial_network_links_access_support_management','documented_item','ANEXO | —- PROJETO BASICO').
et_provenance('c042_2025_et_00003','et_ocs_042_2025',paragraphs([3])).
et_provenance_page('c042_2025_et_00003','et_ocs_042_2025',pages([24])).
et_clause_scope('c042_2025_et_00003','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00004','Preambulo','Classificagao: Documento Controlado - Sigilo Empresarial até a data da contratagao; apds,').
clause_of('c042_2025_et_00004','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',4,'Classificagao: Documento Controlado - Sigilo Empresarial até a data da contratagao; apds,').
et_source_item('et_ocs_042_2025',4,'pagina_25').
et_source_location('et_ocs_042_2025',4,pages([25])).
et_specification('et_ocs_042_2025',4,'dedicated_financial_network_links_access_support_management','documented_item','Classificagao: Documento Controlado - Sigilo Empresarial até a data da contratagao; apds,').
et_provenance('c042_2025_et_00004','et_ocs_042_2025',paragraphs([4])).
et_provenance_page('c042_2025_et_00004','et_ocs_042_2025',pages([25])).
et_clause_scope('c042_2025_et_00004','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00005','Preambulo','>| BNDES ostensivo').
clause_of('c042_2025_et_00005','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',5,'>| BNDES ostensivo').
et_source_item('et_ocs_042_2025',5,'pagina_25').
et_source_location('et_ocs_042_2025',5,pages([25])).
et_specification('et_ocs_042_2025',5,'dedicated_financial_network_links_access_support_management','documented_item','>| BNDES ostensivo').
et_provenance('c042_2025_et_00005','et_ocs_042_2025',paragraphs([5])).
et_provenance_page('c042_2025_et_00005','et_ocs_042_2025',pages([25])).
et_clause_scope('c042_2025_et_00005','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00006','ET 1','1. Objeto').
clause_of('c042_2025_et_00006','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',6,'1. Objeto').
et_source_item('et_ocs_042_2025',6,'1').
et_source_location('et_ocs_042_2025',6,pages([25])).
et_specification('et_ocs_042_2025',6,'dedicated_financial_network_links_access_support_management','documented_item','1. Objeto').
et_provenance('c042_2025_et_00006','et_ocs_042_2025',paragraphs([6])).
et_provenance_page('c042_2025_et_00006','et_ocs_042_2025',pages([25])).
et_clause_scope('c042_2025_et_00006','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00007','ET 1','Restrigao de Acesso: Empresas do Sistema BNDES').
clause_of('c042_2025_et_00007','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',7,'Restrigao de Acesso: Empresas do Sistema BNDES').
et_source_item('et_ocs_042_2025',7,'pagina_25').
et_source_location('et_ocs_042_2025',7,pages([25])).
et_specification('et_ocs_042_2025',7,'dedicated_financial_network_links_access_support_management','documented_item','Restrigao de Acesso: Empresas do Sistema BNDES').
et_provenance('c042_2025_et_00007','et_ocs_042_2025',paragraphs([7])).
et_provenance_page('c042_2025_et_00007','et_ocs_042_2025',pages([25])).
et_clause_scope('c042_2025_et_00007','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00008','ET 1','Especificagdées Técnicas').
clause_of('c042_2025_et_00008','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',8,'Especificagdées Técnicas').
et_source_item('et_ocs_042_2025',8,'pagina_25').
et_source_location('et_ocs_042_2025',8,pages([25])).
et_specification('et_ocs_042_2025',8,'dedicated_financial_network_links_access_support_management','documented_item','Especificagdées Técnicas').
et_provenance('c042_2025_et_00008','et_ocs_042_2025',paragraphs([8])).
et_provenance_page('c042_2025_et_00008','et_ocs_042_2025',pages([25])).
et_clause_scope('c042_2025_et_00008','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00009','ET 1.1','1.1.Contratagao para prestagao dos servigos de acesso a Financial Net, extranet do mercado financeiro, por meio de 2 (dois) enlaces de dados, sendo um enlace primario e outro de contingéncia, com acesso aos provedores ANBIMA, B3, CETIP e SELIC; além do servigo de remanejamento e suporte e gerenciamento para os citados enlaces.').
clause_of('c042_2025_et_00009','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',9,'1.1.Contratagao para prestagao dos servigos de acesso a Financial Net, extranet do mercado financeiro, por meio de 2 (dois) enlaces de dados, sendo um enlace primario e outro de contingéncia, com acesso aos provedores ANBIMA, B3, CETIP e SELIC; além do servigo de remanejamento e suporte e gerenciamento para os citados enlaces.').
et_source_item('et_ocs_042_2025',9,'1.1').
et_source_location('et_ocs_042_2025',9,pages([25])).
et_specification('et_ocs_042_2025',9,'dedicated_financial_network_links_access_support_management','documented_item','1.1.Contratagao para prestagao dos servigos de acesso a Financial Net, extranet do mercado financeiro, por meio de 2 (dois) enlaces de dados, sendo um enlace primario e outro de contingéncia, com acesso aos provedores ANBIMA, B3, CETIP e SELIC; além do servigo de remanejamento e suporte e gerenciamento para os citados enlaces.').
et_provenance('c042_2025_et_00009','et_ocs_042_2025',paragraphs([9])).
et_provenance_page('c042_2025_et_00009','et_ocs_042_2025',pages([25])).
et_clause_scope('c042_2025_et_00009','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00010','ET 2','2. Especificagaéo do Objeto').
clause_of('c042_2025_et_00010','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',10,'2. Especificagaéo do Objeto').
et_source_item('et_ocs_042_2025',10,'2').
et_source_location('et_ocs_042_2025',10,pages([25])).
et_specification('et_ocs_042_2025',10,'dedicated_financial_network_links_access_support_management','documented_item','2. Especificagaéo do Objeto').
et_provenance('c042_2025_et_00010','et_ocs_042_2025',paragraphs([10])).
et_provenance_page('c042_2025_et_00010','et_ocs_042_2025',pages([25])).
et_clause_scope('c042_2025_et_00010','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00011','ET 2.1','2.1.Acesso a RTM Rede Financeira Completo').
clause_of('c042_2025_et_00011','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',11,'2.1.Acesso a RTM Rede Financeira Completo').
et_source_item('et_ocs_042_2025',11,'2.1').
et_source_location('et_ocs_042_2025',11,pages([25])).
et_specification('et_ocs_042_2025',11,'dedicated_financial_network_links_access_support_management','documented_item','2.1.Acesso a RTM Rede Financeira Completo').
et_provenance('c042_2025_et_00011','et_ocs_042_2025',paragraphs([11])).
et_provenance_page('c042_2025_et_00011','et_ocs_042_2025',pages([25])).
et_clause_scope('c042_2025_et_00011','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00012','ET 2.1.1','2.1.1.').
clause_of('c042_2025_et_00012','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',12,'2.1.1.').
et_source_item('et_ocs_042_2025',12,'2.1.1').
et_source_location('et_ocs_042_2025',12,pages([25])).
et_specification('et_ocs_042_2025',12,'dedicated_financial_network_links_access_support_management','documented_item','2.1.1.').
et_provenance('c042_2025_et_00012','et_ocs_042_2025',paragraphs([12])).
et_provenance_page('c042_2025_et_00012','et_ocs_042_2025',pages([25])).
et_clause_scope('c042_2025_et_00012','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00013','ET 2.1.2','2.1.2.').
clause_of('c042_2025_et_00013','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',13,'2.1.2.').
et_source_item('et_ocs_042_2025',13,'2.1.2').
et_source_location('et_ocs_042_2025',13,pages([25])).
et_specification('et_ocs_042_2025',13,'dedicated_financial_network_links_access_support_management','documented_item','2.1.2.').
et_provenance('c042_2025_et_00013','et_ocs_042_2025',paragraphs([13])).
et_provenance_page('c042_2025_et_00013','et_ocs_042_2025',pages([25])).
et_clause_scope('c042_2025_et_00013','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00014','ET 2.1.4','2.1.4.').
clause_of('c042_2025_et_00014','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',14,'2.1.4.').
et_source_item('et_ocs_042_2025',14,'2.1.4').
et_source_location('et_ocs_042_2025',14,pages([25])).
et_specification('et_ocs_042_2025',14,'dedicated_financial_network_links_access_support_management','documented_item','2.1.4.').
et_provenance('c042_2025_et_00014','et_ocs_042_2025',paragraphs([14])).
et_provenance_page('c042_2025_et_00014','et_ocs_042_2025',pages([25])).
et_clause_scope('c042_2025_et_00014','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00015','ET 2.1.4','A CONTRATADA devera fornecer dois enlaces de 2 Mbps de banda garantida'', com equipamentos exclusivos para cada enlace.').
clause_of('c042_2025_et_00015','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',15,'A CONTRATADA devera fornecer dois enlaces de 2 Mbps de banda garantida'', com equipamentos exclusivos para cada enlace.').
et_source_item('et_ocs_042_2025',15,'pagina_25').
et_source_location('et_ocs_042_2025',15,pages([25])).
et_specification('et_ocs_042_2025',15,'dedicated_financial_network_links_access_support_management','documented_item','A CONTRATADA devera fornecer dois enlaces de 2 Mbps de banda garantida'', com equipamentos exclusivos para cada enlace.').
et_provenance('c042_2025_et_00015','et_ocs_042_2025',paragraphs([15])).
et_provenance_page('c042_2025_et_00015','et_ocs_042_2025',pages([25])).
et_clause_scope('c042_2025_et_00015','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00016','ET 2.1.4','Os enlaces deverao permitir uma redundancia do tipo ativo-ativo. Ou seja, ambos os enlaces deverao estar permanentemente ativos, permitindo que o BNDES possa utilizar qualquer um dos enlaces a qualquer momento para acessar os servigos da RTM Rede Financeira Completo.').
clause_of('c042_2025_et_00016','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',16,'Os enlaces deverao permitir uma redundancia do tipo ativo-ativo. Ou seja, ambos os enlaces deverao estar permanentemente ativos, permitindo que o BNDES possa utilizar qualquer um dos enlaces a qualquer momento para acessar os servigos da RTM Rede Financeira Completo.').
et_source_item('et_ocs_042_2025',16,'pagina_25').
et_source_location('et_ocs_042_2025',16,pages([25])).
et_specification('et_ocs_042_2025',16,'dedicated_financial_network_links_access_support_management','documented_item','Os enlaces deverao permitir uma redundancia do tipo ativo-ativo. Ou seja, ambos os enlaces deverao estar permanentemente ativos, permitindo que o BNDES possa utilizar qualquer um dos enlaces a qualquer momento para acessar os servigos da RTM Rede Financeira Completo.').
et_provenance('c042_2025_et_00016','et_ocs_042_2025',paragraphs([16])).
et_provenance_page('c042_2025_et_00016','et_ocs_042_2025',pages([25])).
et_clause_scope('c042_2025_et_00016','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00017','ET 2.1.4','Os enlaces objeto desta contratagao estado instalados, conforme tabela abaixo, sendo obrigatoria a prestagao dos servigos de suporte e gerenciamento nas referidas localidades.').
clause_of('c042_2025_et_00017','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',17,'Os enlaces objeto desta contratagao estado instalados, conforme tabela abaixo, sendo obrigatoria a prestagao dos servigos de suporte e gerenciamento nas referidas localidades.').
et_source_item('et_ocs_042_2025',17,'pagina_25').
et_source_location('et_ocs_042_2025',17,pages([25])).
et_specification('et_ocs_042_2025',17,'dedicated_financial_network_links_access_support_management','documented_item','Os enlaces objeto desta contratagao estado instalados, conforme tabela abaixo, sendo obrigatoria a prestagao dos servigos de suporte e gerenciamento nas referidas localidades.').
et_provenance('c042_2025_et_00017','et_ocs_042_2025',paragraphs([17])).
et_provenance_page('c042_2025_et_00017','et_ocs_042_2025',pages([25])).
et_clause_scope('c042_2025_et_00017','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00018','ET 2.1.4','Endereco de/DC1').
clause_of('c042_2025_et_00018','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',18,'Endereco de/DC1').
et_source_item('et_ocs_042_2025',18,'pagina_25').
et_source_location('et_ocs_042_2025',18,pages([25])).
et_specification('et_ocs_042_2025',18,'dedicated_financial_network_links_access_support_management','documented_item','Endereco de/DC1').
et_provenance('c042_2025_et_00018','et_ocs_042_2025',paragraphs([18])).
et_provenance_page('c042_2025_et_00018','et_ocs_042_2025',pages([25])).
et_clause_scope('c042_2025_et_00018','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00019','ET 2.1.4','Circuito 1 Rio de Janeiro (datacenter principal) EDSER\\ - Edificio de Servigos do BNDES Avenida Republica do Chile 100').
clause_of('c042_2025_et_00019','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',19,'Circuito 1 Rio de Janeiro (datacenter principal) EDSER\\ - Edificio de Servigos do BNDES Avenida Republica do Chile 100').
et_source_item('et_ocs_042_2025',19,'pagina_25').
et_source_location('et_ocs_042_2025',19,pages([25])).
et_specification('et_ocs_042_2025',19,'dedicated_financial_network_links_access_support_management','documented_item','Circuito 1 Rio de Janeiro (datacenter principal) EDSER\\ - Edificio de Servigos do BNDES Avenida Republica do Chile 100').
et_provenance('c042_2025_et_00019','et_ocs_042_2025',paragraphs([19])).
et_provenance_page('c042_2025_et_00019','et_ocs_042_2025',pages([25])).
et_clause_scope('c042_2025_et_00019','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00020','ET 2.1.4','Centro').
clause_of('c042_2025_et_00020','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',20,'Centro').
et_source_item('et_ocs_042_2025',20,'pagina_25').
et_source_location('et_ocs_042_2025',20,pages([25])).
et_specification('et_ocs_042_2025',20,'dedicated_financial_network_links_access_support_management','documented_item','Centro').
et_provenance('c042_2025_et_00020','et_ocs_042_2025',paragraphs([20])).
et_provenance_page('c042_2025_et_00020','et_ocs_042_2025',pages([25])).
et_clause_scope('c042_2025_et_00020','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00021','ET 2.1.4','CEP: 20031-917 — Rio de Janeiro — RJ').
clause_of('c042_2025_et_00021','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',21,'CEP: 20031-917 — Rio de Janeiro — RJ').
et_source_item('et_ocs_042_2025',21,'pagina_25').
et_source_location('et_ocs_042_2025',21,pages([25])).
et_specification('et_ocs_042_2025',21,'dedicated_financial_network_links_access_support_management','documented_item','CEP: 20031-917 — Rio de Janeiro — RJ').
et_provenance('c042_2025_et_00021','et_ocs_042_2025',paragraphs([21])).
et_provenance_page('c042_2025_et_00021','et_ocs_042_2025',pages([25])).
et_clause_scope('c042_2025_et_00021','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00022','ET 2.1.4','Enderego de|DC2').
clause_of('c042_2025_et_00022','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',22,'Enderego de|DC2').
et_source_item('et_ocs_042_2025',22,'pagina_25').
et_source_location('et_ocs_042_2025',22,pages([25])).
et_specification('et_ocs_042_2025',22,'dedicated_financial_network_links_access_support_management','documented_item','Enderego de|DC2').
et_provenance('c042_2025_et_00022','et_ocs_042_2025',paragraphs([22])).
et_provenance_page('c042_2025_et_00022','et_ocs_042_2025',pages([25])).
et_clause_scope('c042_2025_et_00022','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00023','ET 2.1.4','Circuito 2 Rio de Janeiro (datacenter alternativo) Estrada dos Bandeirantes 10.916 Vargem Pequena').
clause_of('c042_2025_et_00023','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',23,'Circuito 2 Rio de Janeiro (datacenter alternativo) Estrada dos Bandeirantes 10.916 Vargem Pequena').
et_source_item('et_ocs_042_2025',23,'pagina_25').
et_source_location('et_ocs_042_2025',23,pages([25])).
et_specification('et_ocs_042_2025',23,'dedicated_financial_network_links_access_support_management','documented_item','Circuito 2 Rio de Janeiro (datacenter alternativo) Estrada dos Bandeirantes 10.916 Vargem Pequena').
et_provenance('c042_2025_et_00023','et_ocs_042_2025',paragraphs([23])).
et_provenance_page('c042_2025_et_00023','et_ocs_042_2025',pages([25])).
et_clause_scope('c042_2025_et_00023','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00024','ET 2.1.4','CEP: 22783-111 — Rio de Janeiro - RJ').
clause_of('c042_2025_et_00024','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',24,'CEP: 22783-111 — Rio de Janeiro - RJ').
et_source_item('et_ocs_042_2025',24,'pagina_25').
et_source_location('et_ocs_042_2025',24,pages([25])).
et_specification('et_ocs_042_2025',24,'dedicated_financial_network_links_access_support_management','documented_item','CEP: 22783-111 — Rio de Janeiro - RJ').
et_provenance('c042_2025_et_00024','et_ocs_042_2025',paragraphs([24])).
et_provenance_page('c042_2025_et_00024','et_ocs_042_2025',pages([25])).
et_clause_scope('c042_2025_et_00024','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00025','ET 2.1.4','O BNDES podera solicitar a CONTRATADA, a qualquer tempo e por até duas vezes, por circuito, ao longo da vigéncia contratual, a alteragao do local de instalagao dos equipamentos e canais de comunicagao fornecidos para atendimento.').
clause_of('c042_2025_et_00025','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',25,'O BNDES podera solicitar a CONTRATADA, a qualquer tempo e por até duas vezes, por circuito, ao longo da vigéncia contratual, a alteragao do local de instalagao dos equipamentos e canais de comunicagao fornecidos para atendimento.').
et_source_item('et_ocs_042_2025',25,'pagina_25').
et_source_location('et_ocs_042_2025',25,pages([25])).
et_specification('et_ocs_042_2025',25,'dedicated_financial_network_links_access_support_management','documented_item','O BNDES podera solicitar a CONTRATADA, a qualquer tempo e por até duas vezes, por circuito, ao longo da vigéncia contratual, a alteragao do local de instalagao dos equipamentos e canais de comunicagao fornecidos para atendimento.').
et_provenance('c042_2025_et_00025','et_ocs_042_2025',paragraphs([25])).
et_provenance_page('c042_2025_et_00025','et_ocs_042_2025',pages([25])).
et_clause_scope('c042_2025_et_00025','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00026','ET 2.1.4','1 Capacidade de transmissao minima que devera ser garantida pela operadora. No caso em questao, essa capacidade é igual a capacidade CONTRATADA, ou seja, a operadora devera garantir o fornecimento de 100% da largura de banda CONTRATADA durante todo o periodo do CONTRATO.').
clause_of('c042_2025_et_00026','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',26,'1 Capacidade de transmissao minima que devera ser garantida pela operadora. No caso em questao, essa capacidade é igual a capacidade CONTRATADA, ou seja, a operadora devera garantir o fornecimento de 100% da largura de banda CONTRATADA durante todo o periodo do CONTRATO.').
et_source_item('et_ocs_042_2025',26,'pagina_25').
et_source_location('et_ocs_042_2025',26,pages([25])).
et_specification('et_ocs_042_2025',26,'dedicated_financial_network_links_access_support_management','documented_item','1 Capacidade de transmissao minima que devera ser garantida pela operadora. No caso em questao, essa capacidade é igual a capacidade CONTRATADA, ou seja, a operadora devera garantir o fornecimento de 100% da largura de banda CONTRATADA durante todo o periodo do CONTRATO.').
et_provenance('c042_2025_et_00026','et_ocs_042_2025',paragraphs([26])).
et_provenance_page('c042_2025_et_00026','et_ocs_042_2025',pages([25])).
et_clause_scope('c042_2025_et_00026','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00027','ET 2.1.4','@)BNDES').
clause_of('c042_2025_et_00027','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',27,'@)BNDES').
et_source_item('et_ocs_042_2025',27,'pagina_26').
et_source_location('et_ocs_042_2025',27,pages([26])).
et_specification('et_ocs_042_2025',27,'dedicated_financial_network_links_access_support_management','documented_item','@)BNDES').
et_provenance('c042_2025_et_00027','et_ocs_042_2025',paragraphs([27])).
et_provenance_page('c042_2025_et_00027','et_ocs_042_2025',pages([26])).
et_clause_scope('c042_2025_et_00027','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00028','ET 2.1.4','Classificagao: Documento Controlado - Sigilo Empresarial até a data da contratagao; apds,').
clause_of('c042_2025_et_00028','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',28,'Classificagao: Documento Controlado - Sigilo Empresarial até a data da contratagao; apds,').
et_source_item('et_ocs_042_2025',28,'pagina_26').
et_source_location('et_ocs_042_2025',28,pages([26])).
et_specification('et_ocs_042_2025',28,'dedicated_financial_network_links_access_support_management','documented_item','Classificagao: Documento Controlado - Sigilo Empresarial até a data da contratagao; apds,').
et_provenance('c042_2025_et_00028','et_ocs_042_2025',paragraphs([28])).
et_provenance_page('c042_2025_et_00028','et_ocs_042_2025',pages([26])).
et_clause_scope('c042_2025_et_00028','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00029','ET 2.1.4','ostensivo Restrigao de Acesso: Empresas do Sistema BNDES').
clause_of('c042_2025_et_00029','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',29,'ostensivo Restrigao de Acesso: Empresas do Sistema BNDES').
et_source_item('et_ocs_042_2025',29,'pagina_26').
et_source_location('et_ocs_042_2025',29,pages([26])).
et_specification('et_ocs_042_2025',29,'dedicated_financial_network_links_access_support_management','documented_item','ostensivo Restrigao de Acesso: Empresas do Sistema BNDES').
et_provenance('c042_2025_et_00029','et_ocs_042_2025',paragraphs([29])).
et_provenance_page('c042_2025_et_00029','et_ocs_042_2025',pages([26])).
et_clause_scope('c042_2025_et_00029','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00030','ET 2.1.4.1','2.1.4.1.').
clause_of('c042_2025_et_00030','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',30,'2.1.4.1.').
et_source_item('et_ocs_042_2025',30,'2.1.4.1').
et_source_location('et_ocs_042_2025',30,pages([26])).
et_specification('et_ocs_042_2025',30,'dedicated_financial_network_links_access_support_management','documented_item','2.1.4.1.').
et_provenance('c042_2025_et_00030','et_ocs_042_2025',paragraphs([30])).
et_provenance_page('c042_2025_et_00030','et_ocs_042_2025',pages([26])).
et_clause_scope('c042_2025_et_00030','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00031','ET 2.1.4.2','2.1.4.2.').
clause_of('c042_2025_et_00031','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',31,'2.1.4.2.').
et_source_item('et_ocs_042_2025',31,'2.1.4.2').
et_source_location('et_ocs_042_2025',31,pages([26])).
et_specification('et_ocs_042_2025',31,'dedicated_financial_network_links_access_support_management','documented_item','2.1.4.2.').
et_provenance('c042_2025_et_00031','et_ocs_042_2025',paragraphs([31])).
et_provenance_page('c042_2025_et_00031','et_ocs_042_2025',pages([26])).
et_clause_scope('c042_2025_et_00031','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00032','ET 2.1.4.3','2.1.4.3.').
clause_of('c042_2025_et_00032','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',32,'2.1.4.3.').
et_source_item('et_ocs_042_2025',32,'2.1.4.3').
et_source_location('et_ocs_042_2025',32,pages([26])).
et_specification('et_ocs_042_2025',32,'dedicated_financial_network_links_access_support_management','documented_item','2.1.4.3.').
et_provenance('c042_2025_et_00032','et_ocs_042_2025',paragraphs([32])).
et_provenance_page('c042_2025_et_00032','et_ocs_042_2025',pages([26])).
et_clause_scope('c042_2025_et_00032','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00033','ET 2.1.4.4','2.1.4.4.').
clause_of('c042_2025_et_00033','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',33,'2.1.4.4.').
et_source_item('et_ocs_042_2025',33,'2.1.4.4').
et_source_location('et_ocs_042_2025',33,pages([26])).
et_specification('et_ocs_042_2025',33,'dedicated_financial_network_links_access_support_management','documented_item','2.1.4.4.').
et_provenance('c042_2025_et_00033','et_ocs_042_2025',paragraphs([33])).
et_provenance_page('c042_2025_et_00033','et_ocs_042_2025',pages([26])).
et_clause_scope('c042_2025_et_00033','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00034','ET 2.1.4.5','2.1.4.5.').
clause_of('c042_2025_et_00034','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',34,'2.1.4.5.').
et_source_item('et_ocs_042_2025',34,'2.1.4.5').
et_source_location('et_ocs_042_2025',34,pages([26])).
et_specification('et_ocs_042_2025',34,'dedicated_financial_network_links_access_support_management','documented_item','2.1.4.5.').
et_provenance('c042_2025_et_00034','et_ocs_042_2025',paragraphs([34])).
et_provenance_page('c042_2025_et_00034','et_ocs_042_2025',pages([26])).
et_clause_scope('c042_2025_et_00034','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00035','ET 2.1.4.5','O pedido sera feito por escrito pelo Gestor do CONTRATO e a CONTRATADA tera 120 (cento e vinte) dias a contar do recebimento da comunicagao para executar a instalagao do enlace na nova localidade, sem interrup¢ao do servigo por periodo superior a 1 (uma) hora, e em data acordada com o BNDES. Os enlaces a serem instalados na_ regiao metropolitana do Rio de Janeiro, deverao ser entregues obrigatoriamente através de fibra dtica.').
clause_of('c042_2025_et_00035','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',35,'O pedido sera feito por escrito pelo Gestor do CONTRATO e a CONTRATADA tera 120 (cento e vinte) dias a contar do recebimento da comunicagao para executar a instalagao do enlace na nova localidade, sem interrup¢ao do servigo por periodo superior a 1 (uma) hora, e em data acordada com o BNDES. Os enlaces a serem instalados na_ regiao metropolitana do Rio de Janeiro, deverao ser entregues obrigatoriamente através de fibra dtica.').
et_source_item('et_ocs_042_2025',35,'pagina_26').
et_source_location('et_ocs_042_2025',35,pages([26])).
et_specification('et_ocs_042_2025',35,'dedicated_financial_network_links_access_support_management','documented_item','O pedido sera feito por escrito pelo Gestor do CONTRATO e a CONTRATADA tera 120 (cento e vinte) dias a contar do recebimento da comunicagao para executar a instalagao do enlace na nova localidade, sem interrup¢ao do servigo por periodo superior a 1 (uma) hora, e em data acordada com o BNDES. Os enlaces a serem instalados na_ regiao metropolitana do Rio de Janeiro, deverao ser entregues obrigatoriamente através de fibra dtica.').
et_provenance('c042_2025_et_00035','et_ocs_042_2025',paragraphs([35])).
et_provenance_page('c042_2025_et_00035','et_ocs_042_2025',pages([26])).
et_clause_scope('c042_2025_et_00035','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00036','ET 2.1.4.5','Os equipamentos empregados pela CONTRATADA para o servigo de comunicagao deverdao ser instalados em racks de 19’ de largura - padrao EIA-310-D - fornecidos pelo BNDES, com alimentagao elétrica em 220 Volts (Corrente Alternada, fase-fase) bifasica com frequéncia de 60 Hz e temperatura estabilizada entre 24 e 28 graus Celsius.').
clause_of('c042_2025_et_00036','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',36,'Os equipamentos empregados pela CONTRATADA para o servigo de comunicagao deverdao ser instalados em racks de 19’ de largura - padrao EIA-310-D - fornecidos pelo BNDES, com alimentagao elétrica em 220 Volts (Corrente Alternada, fase-fase) bifasica com frequéncia de 60 Hz e temperatura estabilizada entre 24 e 28 graus Celsius.').
et_source_item('et_ocs_042_2025',36,'pagina_26').
et_source_location('et_ocs_042_2025',36,pages([26])).
et_specification('et_ocs_042_2025',36,'dedicated_financial_network_links_access_support_management','documented_item','Os equipamentos empregados pela CONTRATADA para o servigo de comunicagao deverdao ser instalados em racks de 19’ de largura - padrao EIA-310-D - fornecidos pelo BNDES, com alimentagao elétrica em 220 Volts (Corrente Alternada, fase-fase) bifasica com frequéncia de 60 Hz e temperatura estabilizada entre 24 e 28 graus Celsius.').
et_provenance('c042_2025_et_00036','et_ocs_042_2025',paragraphs([36])).
et_provenance_page('c042_2025_et_00036','et_ocs_042_2025',pages([26])).
et_clause_scope('c042_2025_et_00036','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00037','ET 2.1.4.2.1','2.1.4.2.1. A ativagdo e configuragao dos equipamentos nao ocorrera durante o horario de funcionamento do mercado financeiro.').
clause_of('c042_2025_et_00037','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',37,'2.1.4.2.1. A ativagdo e configuragao dos equipamentos nao ocorrera durante o horario de funcionamento do mercado financeiro.').
et_source_item('et_ocs_042_2025',37,'2.1.4.2.1').
et_source_location('et_ocs_042_2025',37,pages([26])).
et_specification('et_ocs_042_2025',37,'dedicated_financial_network_links_access_support_management','documented_item','2.1.4.2.1. A ativagdo e configuragao dos equipamentos nao ocorrera durante o horario de funcionamento do mercado financeiro.').
et_provenance('c042_2025_et_00037','et_ocs_042_2025',paragraphs([37])).
et_provenance_page('c042_2025_et_00037','et_ocs_042_2025',pages([26])).
et_clause_scope('c042_2025_et_00037','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00038','ET 2.1.4.2.1','A CONTRATADA devera fornecer os CPEs (Customer Premises Equipments) e a sua manutengao, a fim de garantir os niveis de servico. O preco devera contemplar o fornecimento e a manutengado dos equipamentos. A CONTRATADA devera fornecer como CPE equipamento descrito conforme a proposta comercial. As interfaces para interligagao com a rede interna do BNDES deverao ser duas, em agregac¢ao ou outro esquema tolerante a falhas, do tipo Fast Ethernet.').
clause_of('c042_2025_et_00038','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',38,'A CONTRATADA devera fornecer os CPEs (Customer Premises Equipments) e a sua manutengao, a fim de garantir os niveis de servico. O preco devera contemplar o fornecimento e a manutengado dos equipamentos. A CONTRATADA devera fornecer como CPE equipamento descrito conforme a proposta comercial. As interfaces para interligagao com a rede interna do BNDES deverao ser duas, em agregac¢ao ou outro esquema tolerante a falhas, do tipo Fast Ethernet.').
et_source_item('et_ocs_042_2025',38,'pagina_26').
et_source_location('et_ocs_042_2025',38,pages([26])).
et_specification('et_ocs_042_2025',38,'dedicated_financial_network_links_access_support_management','documented_item','A CONTRATADA devera fornecer os CPEs (Customer Premises Equipments) e a sua manutengao, a fim de garantir os niveis de servico. O preco devera contemplar o fornecimento e a manutengado dos equipamentos. A CONTRATADA devera fornecer como CPE equipamento descrito conforme a proposta comercial. As interfaces para interligagao com a rede interna do BNDES deverao ser duas, em agregac¢ao ou outro esquema tolerante a falhas, do tipo Fast Ethernet.').
et_provenance('c042_2025_et_00038','et_ocs_042_2025',paragraphs([38])).
et_provenance_page('c042_2025_et_00038','et_ocs_042_2025',pages([26])).
et_clause_scope('c042_2025_et_00038','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00039','ET 2.1.4.2.1','O preco referente ao servico de remanejamento devera contemplar todos os servigos necessarios para a correta instalagao do cabeamento até o datacenter do BNDES.').
clause_of('c042_2025_et_00039','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',39,'O preco referente ao servico de remanejamento devera contemplar todos os servigos necessarios para a correta instalagao do cabeamento até o datacenter do BNDES.').
et_source_item('et_ocs_042_2025',39,'pagina_26').
et_source_location('et_ocs_042_2025',39,pages([26])).
et_specification('et_ocs_042_2025',39,'dedicated_financial_network_links_access_support_management','documented_item','O preco referente ao servico de remanejamento devera contemplar todos os servigos necessarios para a correta instalagao do cabeamento até o datacenter do BNDES.').
et_provenance('c042_2025_et_00039','et_ocs_042_2025',paragraphs([39])).
et_provenance_page('c042_2025_et_00039','et_ocs_042_2025',pages([26])).
et_clause_scope('c042_2025_et_00039','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00040','ET 2.1.4.2.1','A atividade de remanejamento sera remunerada, em conjunto com o faturamento mensal, apds a execugao, de acordo com o valor estipulado no item correspondente da Proposta de Prego.').
clause_of('c042_2025_et_00040','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',40,'A atividade de remanejamento sera remunerada, em conjunto com o faturamento mensal, apds a execugao, de acordo com o valor estipulado no item correspondente da Proposta de Prego.').
et_source_item('et_ocs_042_2025',40,'pagina_26').
et_source_location('et_ocs_042_2025',40,pages([26])).
et_specification('et_ocs_042_2025',40,'dedicated_financial_network_links_access_support_management','documented_item','A atividade de remanejamento sera remunerada, em conjunto com o faturamento mensal, apds a execugao, de acordo com o valor estipulado no item correspondente da Proposta de Prego.').
et_provenance('c042_2025_et_00040','et_ocs_042_2025',paragraphs([40])).
et_provenance_page('c042_2025_et_00040','et_ocs_042_2025',pages([26])).
et_clause_scope('c042_2025_et_00040','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00041','ET 2.1.4.2.1','Todos os enderecos IP/NATs a serem utilizados pela CONTRATADA deverao ser previamente aprovados pelo BNDES a fim de se evitar possiveis conflitos com enderecos IP ja utilizados em suas redes locais.').
clause_of('c042_2025_et_00041','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',41,'Todos os enderecos IP/NATs a serem utilizados pela CONTRATADA deverao ser previamente aprovados pelo BNDES a fim de se evitar possiveis conflitos com enderecos IP ja utilizados em suas redes locais.').
et_source_item('et_ocs_042_2025',41,'pagina_26').
et_source_location('et_ocs_042_2025',41,pages([26])).
et_specification('et_ocs_042_2025',41,'dedicated_financial_network_links_access_support_management','documented_item','Todos os enderecos IP/NATs a serem utilizados pela CONTRATADA deverao ser previamente aprovados pelo BNDES a fim de se evitar possiveis conflitos com enderecos IP ja utilizados em suas redes locais.').
et_provenance('c042_2025_et_00041','et_ocs_042_2025',paragraphs([41])).
et_provenance_page('c042_2025_et_00041','et_ocs_042_2025',pages([26])).
et_clause_scope('c042_2025_et_00041','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00042','ET 2.1.4.2.1','A CONTRATADA devera permitir ao BNDES acesso de leitura através do protocolo SNMPv1 ou v2c (Simple Network Management Protocol) aos CPEs instalados no BNDES para prestagao do servigo.').
clause_of('c042_2025_et_00042','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',42,'A CONTRATADA devera permitir ao BNDES acesso de leitura através do protocolo SNMPv1 ou v2c (Simple Network Management Protocol) aos CPEs instalados no BNDES para prestagao do servigo.').
et_source_item('et_ocs_042_2025',42,'pagina_26').
et_source_location('et_ocs_042_2025',42,pages([26])).
et_specification('et_ocs_042_2025',42,'dedicated_financial_network_links_access_support_management','documented_item','A CONTRATADA devera permitir ao BNDES acesso de leitura através do protocolo SNMPv1 ou v2c (Simple Network Management Protocol) aos CPEs instalados no BNDES para prestagao do servigo.').
et_provenance('c042_2025_et_00042','et_ocs_042_2025',paragraphs([42])).
et_provenance_page('c042_2025_et_00042','et_ocs_042_2025',pages([26])).
et_clause_scope('c042_2025_et_00042','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00043','ET 2.1.4.2.1','Classificagao: Documento Controlado - Sigilo Empresarial até a data da contratagao; apds,').
clause_of('c042_2025_et_00043','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',43,'Classificagao: Documento Controlado - Sigilo Empresarial até a data da contratagao; apds,').
et_source_item('et_ocs_042_2025',43,'pagina_27').
et_source_location('et_ocs_042_2025',43,pages([27])).
et_specification('et_ocs_042_2025',43,'dedicated_financial_network_links_access_support_management','documented_item','Classificagao: Documento Controlado - Sigilo Empresarial até a data da contratagao; apds,').
et_provenance('c042_2025_et_00043','et_ocs_042_2025',paragraphs([43])).
et_provenance_page('c042_2025_et_00043','et_ocs_042_2025',pages([27])).
et_clause_scope('c042_2025_et_00043','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00044','ET 2.1.4.2.1','>| BNDES ostensivo').
clause_of('c042_2025_et_00044','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',44,'>| BNDES ostensivo').
et_source_item('et_ocs_042_2025',44,'pagina_27').
et_source_location('et_ocs_042_2025',44,pages([27])).
et_specification('et_ocs_042_2025',44,'dedicated_financial_network_links_access_support_management','documented_item','>| BNDES ostensivo').
et_provenance('c042_2025_et_00044','et_ocs_042_2025',paragraphs([44])).
et_provenance_page('c042_2025_et_00044','et_ocs_042_2025',pages([27])).
et_clause_scope('c042_2025_et_00044','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00045','ET 2.1.4.2.1','Restrigao de Acesso: Empresas do Sistema BNDES').
clause_of('c042_2025_et_00045','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',45,'Restrigao de Acesso: Empresas do Sistema BNDES').
et_source_item('et_ocs_042_2025',45,'pagina_27').
et_source_location('et_ocs_042_2025',45,pages([27])).
et_specification('et_ocs_042_2025',45,'dedicated_financial_network_links_access_support_management','documented_item','Restrigao de Acesso: Empresas do Sistema BNDES').
et_provenance('c042_2025_et_00045','et_ocs_042_2025',paragraphs([45])).
et_provenance_page('c042_2025_et_00045','et_ocs_042_2025',pages([27])).
et_clause_scope('c042_2025_et_00045','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00046','ET 2.1.7','2.1.7. Os enlaces contratados deverao permitir, no minimo, o acesso a todos os provedores de servigos e informagdes mencionados na tabela abaixo:').
clause_of('c042_2025_et_00046','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',46,'2.1.7. Os enlaces contratados deverao permitir, no minimo, o acesso a todos os provedores de servigos e informagdes mencionados na tabela abaixo:').
et_source_item('et_ocs_042_2025',46,'2.1.7').
et_source_location('et_ocs_042_2025',46,pages([27])).
et_specification('et_ocs_042_2025',46,'dedicated_financial_network_links_access_support_management','documented_item','2.1.7. Os enlaces contratados deverao permitir, no minimo, o acesso a todos os provedores de servigos e informagdes mencionados na tabela abaixo:').
et_provenance('c042_2025_et_00046','et_ocs_042_2025',paragraphs([46])).
et_provenance_page('c042_2025_et_00046','et_ocs_042_2025',pages([27])).
et_clause_scope('c042_2025_et_00046','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00047','ET 2.1.7','ANBIMA - Assoc. Bras. das Entidades dos Mercados Financeiro e de Capitais').
clause_of('c042_2025_et_00047','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',47,'ANBIMA - Assoc. Bras. das Entidades dos Mercados Financeiro e de Capitais').
et_source_item('et_ocs_042_2025',47,'pagina_27').
et_source_location('et_ocs_042_2025',47,pages([27])).
et_specification('et_ocs_042_2025',47,'dedicated_financial_network_links_access_support_management','documented_item','ANBIMA - Assoc. Bras. das Entidades dos Mercados Financeiro e de Capitais').
et_provenance('c042_2025_et_00047','et_ocs_042_2025',paragraphs([47])).
et_provenance_page('c042_2025_et_00047','et_ocs_042_2025',pages([27])).
et_clause_scope('c042_2025_et_00047','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00048','ET 2.1.7','Banco Central do Brasil — SELIC').
clause_of('c042_2025_et_00048','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',48,'Banco Central do Brasil — SELIC').
et_source_item('et_ocs_042_2025',48,'pagina_27').
et_source_location('et_ocs_042_2025',48,pages([27])).
et_specification('et_ocs_042_2025',48,'dedicated_financial_network_links_access_support_management','documented_item','Banco Central do Brasil — SELIC').
et_provenance('c042_2025_et_00048','et_ocs_042_2025',paragraphs([48])).
et_provenance_page('c042_2025_et_00048','et_ocs_042_2025',pages([27])).
et_clause_scope('c042_2025_et_00048','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00049','ET 2.1.7','CETIP — Titulos e Valores Mobilidrios').
clause_of('c042_2025_et_00049','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',49,'CETIP — Titulos e Valores Mobilidrios').
et_source_item('et_ocs_042_2025',49,'pagina_27').
et_source_location('et_ocs_042_2025',49,pages([27])).
et_specification('et_ocs_042_2025',49,'dedicated_financial_network_links_access_support_management','documented_item','CETIP — Titulos e Valores Mobilidrios').
et_provenance('c042_2025_et_00049','et_ocs_042_2025',paragraphs([49])).
et_provenance_page('c042_2025_et_00049','et_ocs_042_2025',pages([27])).
et_clause_scope('c042_2025_et_00049','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00050','ET 2.1.7','B3 — Brasil Bolsa Balcao (BMF/BOVESPA)').
clause_of('c042_2025_et_00050','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',50,'B3 — Brasil Bolsa Balcao (BMF/BOVESPA)').
et_source_item('et_ocs_042_2025',50,'pagina_27').
et_source_location('et_ocs_042_2025',50,pages([27])).
et_specification('et_ocs_042_2025',50,'dedicated_financial_network_links_access_support_management','documented_item','B3 — Brasil Bolsa Balcao (BMF/BOVESPA)').
et_provenance('c042_2025_et_00050','et_ocs_042_2025',paragraphs([50])).
et_provenance_page('c042_2025_et_00050','et_ocs_042_2025',pages([27])).
et_clause_scope('c042_2025_et_00050','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00051','ET 2.1.7','NUCLEA').
clause_of('c042_2025_et_00051','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',51,'NUCLEA').
et_source_item('et_ocs_042_2025',51,'pagina_27').
et_source_location('et_ocs_042_2025',51,pages([27])).
et_specification('et_ocs_042_2025',51,'dedicated_financial_network_links_access_support_management','documented_item','NUCLEA').
et_provenance('c042_2025_et_00051','et_ocs_042_2025',paragraphs([51])).
et_provenance_page('c042_2025_et_00051','et_ocs_042_2025',pages([27])).
et_clause_scope('c042_2025_et_00051','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00052','ET 2.1.7','SISBACEN').
clause_of('c042_2025_et_00052','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',52,'SISBACEN').
et_source_item('et_ocs_042_2025',52,'pagina_27').
et_source_location('et_ocs_042_2025',52,pages([27])).
et_specification('et_ocs_042_2025',52,'dedicated_financial_network_links_access_support_management','documented_item','SISBACEN').
et_provenance('c042_2025_et_00052','et_ocs_042_2025',paragraphs([52])).
et_provenance_page('c042_2025_et_00052','et_ocs_042_2025',pages([27])).
et_clause_scope('c042_2025_et_00052','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00053','ET 2.1.7','BM&F').
clause_of('c042_2025_et_00053','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',53,'BM&F').
et_source_item('et_ocs_042_2025',53,'pagina_27').
et_source_location('et_ocs_042_2025',53,pages([27])).
et_specification('et_ocs_042_2025',53,'dedicated_financial_network_links_access_support_management','documented_item','BM&F').
et_provenance('c042_2025_et_00053','et_ocs_042_2025',paragraphs([53])).
et_provenance_page('c042_2025_et_00053','et_ocs_042_2025',pages([27])).
et_clause_scope('c042_2025_et_00053','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00054','ET 2.1.7','CIP').
clause_of('c042_2025_et_00054','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',54,'CIP').
et_source_item('et_ocs_042_2025',54,'pagina_27').
et_source_location('et_ocs_042_2025',54,pages([27])).
et_specification('et_ocs_042_2025',54,'dedicated_financial_network_links_access_support_management','documented_item','CIP').
et_provenance('c042_2025_et_00054','et_ocs_042_2025',paragraphs([54])).
et_provenance_page('c042_2025_et_00054','et_ocs_042_2025',pages([27])).
et_clause_scope('c042_2025_et_00054','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00055','ET 3','3. Requisitos de Suporte').
clause_of('c042_2025_et_00055','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',55,'3. Requisitos de Suporte').
et_source_item('et_ocs_042_2025',55,'3').
et_source_location('et_ocs_042_2025',55,pages([27])).
et_specification('et_ocs_042_2025',55,'dedicated_financial_network_links_access_support_management','documented_item','3. Requisitos de Suporte').
et_provenance('c042_2025_et_00055','et_ocs_042_2025',paragraphs([55])).
et_provenance_page('c042_2025_et_00055','et_ocs_042_2025',pages([27])).
et_clause_scope('c042_2025_et_00055','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00056','ET 3.1','3.1.A CONTRATADA devera disponibilizar Central de Atendimento no regime 24 horas por 7 dias da semana, incluindo feriados, através de chamadas franqueadas, 0800, ou locais para o Rio de Janeiro, bem como servicgo de correio eletrénico, para recebimento de mensagens a qualquer dia e hora a fim de que o BNDES possa fazer a abertura de chamados técnicos.').
clause_of('c042_2025_et_00056','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',56,'3.1.A CONTRATADA devera disponibilizar Central de Atendimento no regime 24 horas por 7 dias da semana, incluindo feriados, através de chamadas franqueadas, 0800, ou locais para o Rio de Janeiro, bem como servicgo de correio eletrénico, para recebimento de mensagens a qualquer dia e hora a fim de que o BNDES possa fazer a abertura de chamados técnicos.').
et_source_item('et_ocs_042_2025',56,'3.1').
et_source_location('et_ocs_042_2025',56,pages([27])).
et_specification('et_ocs_042_2025',56,'dedicated_financial_network_links_access_support_management','documented_item','3.1.A CONTRATADA devera disponibilizar Central de Atendimento no regime 24 horas por 7 dias da semana, incluindo feriados, através de chamadas franqueadas, 0800, ou locais para o Rio de Janeiro, bem como servicgo de correio eletrénico, para recebimento de mensagens a qualquer dia e hora a fim de que o BNDES possa fazer a abertura de chamados técnicos.').
et_provenance('c042_2025_et_00056','et_ocs_042_2025',paragraphs([56])).
et_provenance_page('c042_2025_et_00056','et_ocs_042_2025',pages([27])).
et_clause_scope('c042_2025_et_00056','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00057','ET 3.1.1','3.1.1. Sera responsabilidade da CONTRATADA disponibilizar, sem onus adicional, atendimento técnico através da sua Central de Atendimento, cooperando com o BNDES na solugao de problemas que afetem a disponibilidade do servigo e na implantagao de melhorias ao servico prestado.').
clause_of('c042_2025_et_00057','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',57,'3.1.1. Sera responsabilidade da CONTRATADA disponibilizar, sem onus adicional, atendimento técnico através da sua Central de Atendimento, cooperando com o BNDES na solugao de problemas que afetem a disponibilidade do servigo e na implantagao de melhorias ao servico prestado.').
et_source_item('et_ocs_042_2025',57,'3.1.1').
et_source_location('et_ocs_042_2025',57,pages([27])).
et_specification('et_ocs_042_2025',57,'dedicated_financial_network_links_access_support_management','documented_item','3.1.1. Sera responsabilidade da CONTRATADA disponibilizar, sem onus adicional, atendimento técnico através da sua Central de Atendimento, cooperando com o BNDES na solugao de problemas que afetem a disponibilidade do servigo e na implantagao de melhorias ao servico prestado.').
et_provenance('c042_2025_et_00057','et_ocs_042_2025',paragraphs([57])).
et_provenance_page('c042_2025_et_00057','et_ocs_042_2025',pages([27])).
et_clause_scope('c042_2025_et_00057','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00058','ET 3.1.2','3.1.2. A implantagao de mudangas ao servico prestado devera ser sempre previamente acordada entre o BNDES e a CONTRATADA.').
clause_of('c042_2025_et_00058','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',58,'3.1.2. A implantagao de mudangas ao servico prestado devera ser sempre previamente acordada entre o BNDES e a CONTRATADA.').
et_source_item('et_ocs_042_2025',58,'3.1.2').
et_source_location('et_ocs_042_2025',58,pages([27])).
et_specification('et_ocs_042_2025',58,'dedicated_financial_network_links_access_support_management','documented_item','3.1.2. A implantagao de mudangas ao servico prestado devera ser sempre previamente acordada entre o BNDES e a CONTRATADA.').
et_provenance('c042_2025_et_00058','et_ocs_042_2025',paragraphs([58])).
et_provenance_page('c042_2025_et_00058','et_ocs_042_2025',pages([27])).
et_clause_scope('c042_2025_et_00058','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00059','ET 3.2','3.2.Durante a vigéncia do CONTRATO, todas as despesas que se fizerem necessarias para a correcao de problemas técnicos e indisponibilidades do servigo contratado, causados por falhas de_ responsabilidade da CONTRATADA, correrao por sua conta e sob sua exclusiva responsabilidade.').
clause_of('c042_2025_et_00059','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',59,'3.2.Durante a vigéncia do CONTRATO, todas as despesas que se fizerem necessarias para a correcao de problemas técnicos e indisponibilidades do servigo contratado, causados por falhas de_ responsabilidade da CONTRATADA, correrao por sua conta e sob sua exclusiva responsabilidade.').
et_source_item('et_ocs_042_2025',59,'3.2').
et_source_location('et_ocs_042_2025',59,pages([27])).
et_specification('et_ocs_042_2025',59,'dedicated_financial_network_links_access_support_management','documented_item','3.2.Durante a vigéncia do CONTRATO, todas as despesas que se fizerem necessarias para a correcao de problemas técnicos e indisponibilidades do servigo contratado, causados por falhas de_ responsabilidade da CONTRATADA, correrao por sua conta e sob sua exclusiva responsabilidade.').
et_provenance('c042_2025_et_00059','et_ocs_042_2025',paragraphs([59])).
et_provenance_page('c042_2025_et_00059','et_ocs_042_2025',pages([27])).
et_clause_scope('c042_2025_et_00059','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00060','ET 3.3','3.3.A CONTRATADA devera emitir notificagao de atendimento técnico contendo a hora de abertura do chamado, a hora do seu fechamento, as causas do problema ocorrido e as agdes tomadas para a sua solugao.').
clause_of('c042_2025_et_00060','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',60,'3.3.A CONTRATADA devera emitir notificagao de atendimento técnico contendo a hora de abertura do chamado, a hora do seu fechamento, as causas do problema ocorrido e as agdes tomadas para a sua solugao.').
et_source_item('et_ocs_042_2025',60,'3.3').
et_source_location('et_ocs_042_2025',60,pages([27])).
et_specification('et_ocs_042_2025',60,'dedicated_financial_network_links_access_support_management','documented_item','3.3.A CONTRATADA devera emitir notificagao de atendimento técnico contendo a hora de abertura do chamado, a hora do seu fechamento, as causas do problema ocorrido e as agdes tomadas para a sua solugao.').
et_provenance('c042_2025_et_00060','et_ocs_042_2025',paragraphs([60])).
et_provenance_page('c042_2025_et_00060','et_ocs_042_2025',pages([27])).
et_clause_scope('c042_2025_et_00060','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00061','ET 3.3.1','3.3.1. A notificagao de abertura e acompanhamento do atendimento técnico devera ser enviado ao gestor do CONTRATO, ou a outro empregado do BNDES indicado por aquele, através de correio eletrénico, em até 24 (vinte e quatro) horas apds os eventos de abertura, mudanga de estado e fechamento do chamado.').
clause_of('c042_2025_et_00061','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',61,'3.3.1. A notificagao de abertura e acompanhamento do atendimento técnico devera ser enviado ao gestor do CONTRATO, ou a outro empregado do BNDES indicado por aquele, através de correio eletrénico, em até 24 (vinte e quatro) horas apds os eventos de abertura, mudanga de estado e fechamento do chamado.').
et_source_item('et_ocs_042_2025',61,'3.3.1').
et_source_location('et_ocs_042_2025',61,pages([27])).
et_specification('et_ocs_042_2025',61,'dedicated_financial_network_links_access_support_management','documented_item','3.3.1. A notificagao de abertura e acompanhamento do atendimento técnico devera ser enviado ao gestor do CONTRATO, ou a outro empregado do BNDES indicado por aquele, através de correio eletrénico, em até 24 (vinte e quatro) horas apds os eventos de abertura, mudanga de estado e fechamento do chamado.').
et_provenance('c042_2025_et_00061','et_ocs_042_2025',paragraphs([61])).
et_provenance_page('c042_2025_et_00061','et_ocs_042_2025',pages([27])).
et_clause_scope('c042_2025_et_00061','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00062','ET 3.3.1','Classificagao: Documento Controlado - Sigilo Empresarial até a data da contratagao; apds,').
clause_of('c042_2025_et_00062','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',62,'Classificagao: Documento Controlado - Sigilo Empresarial até a data da contratagao; apds,').
et_source_item('et_ocs_042_2025',62,'pagina_28').
et_source_location('et_ocs_042_2025',62,pages([28])).
et_specification('et_ocs_042_2025',62,'dedicated_financial_network_links_access_support_management','documented_item','Classificagao: Documento Controlado - Sigilo Empresarial até a data da contratagao; apds,').
et_provenance('c042_2025_et_00062','et_ocs_042_2025',paragraphs([62])).
et_provenance_page('c042_2025_et_00062','et_ocs_042_2025',pages([28])).
et_clause_scope('c042_2025_et_00062','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00063','ET 3.3.1','>| BNDES ostensivo').
clause_of('c042_2025_et_00063','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',63,'>| BNDES ostensivo').
et_source_item('et_ocs_042_2025',63,'pagina_28').
et_source_location('et_ocs_042_2025',63,pages([28])).
et_specification('et_ocs_042_2025',63,'dedicated_financial_network_links_access_support_management','documented_item','>| BNDES ostensivo').
et_provenance('c042_2025_et_00063','et_ocs_042_2025',paragraphs([63])).
et_provenance_page('c042_2025_et_00063','et_ocs_042_2025',pages([28])).
et_clause_scope('c042_2025_et_00063','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00064','ET 3.3.1','Restrigao de Acesso: Empresas do Sistema BNDES').
clause_of('c042_2025_et_00064','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',64,'Restrigao de Acesso: Empresas do Sistema BNDES').
et_source_item('et_ocs_042_2025',64,'pagina_28').
et_source_location('et_ocs_042_2025',64,pages([28])).
et_specification('et_ocs_042_2025',64,'dedicated_financial_network_links_access_support_management','documented_item','Restrigao de Acesso: Empresas do Sistema BNDES').
et_provenance('c042_2025_et_00064','et_ocs_042_2025',paragraphs([64])).
et_provenance_page('c042_2025_et_00064','et_ocs_042_2025',pages([28])).
et_clause_scope('c042_2025_et_00064','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00065','ET 4','4. Recebimento e Condicées de Entrega').
clause_of('c042_2025_et_00065','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',65,'4. Recebimento e Condicées de Entrega').
et_source_item('et_ocs_042_2025',65,'4').
et_source_location('et_ocs_042_2025',65,pages([28])).
et_specification('et_ocs_042_2025',65,'dedicated_financial_network_links_access_support_management','documented_item','4. Recebimento e Condicées de Entrega').
et_provenance('c042_2025_et_00065','et_ocs_042_2025',paragraphs([65])).
et_provenance_page('c042_2025_et_00065','et_ocs_042_2025',pages([28])).
et_clause_scope('c042_2025_et_00065','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00066','ET 4.1','4.1. A CONTRATADA devera manter os acessos ja instalados no ambito da OCS n° 060/2020. O Termo de Recebimento Definitivo pelo BNDES sera emitido na data de encerramento do referido CONTRATO quando sera iniciada a vigéncia do atual.').
clause_of('c042_2025_et_00066','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',66,'4.1. A CONTRATADA devera manter os acessos ja instalados no ambito da OCS n° 060/2020. O Termo de Recebimento Definitivo pelo BNDES sera emitido na data de encerramento do referido CONTRATO quando sera iniciada a vigéncia do atual.').
et_source_item('et_ocs_042_2025',66,'4.1').
et_source_location('et_ocs_042_2025',66,pages([28])).
et_specification('et_ocs_042_2025',66,'dedicated_financial_network_links_access_support_management','documented_item','4.1. A CONTRATADA devera manter os acessos ja instalados no ambito da OCS n° 060/2020. O Termo de Recebimento Definitivo pelo BNDES sera emitido na data de encerramento do referido CONTRATO quando sera iniciada a vigéncia do atual.').
et_provenance('c042_2025_et_00066','et_ocs_042_2025',paragraphs([66])).
et_provenance_page('c042_2025_et_00066','et_ocs_042_2025',pages([28])).
et_clause_scope('c042_2025_et_00066','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00067','ET 5','5. Niveis Minimos de Servico').
clause_of('c042_2025_et_00067','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',67,'5. Niveis Minimos de Servico').
et_source_item('et_ocs_042_2025',67,'5').
et_source_location('et_ocs_042_2025',67,pages([28])).
et_specification('et_ocs_042_2025',67,'dedicated_financial_network_links_access_support_management','documented_item','5. Niveis Minimos de Servico').
et_provenance('c042_2025_et_00067','et_ocs_042_2025',paragraphs([67])).
et_provenance_page('c042_2025_et_00067','et_ocs_042_2025',pages([28])).
et_clause_scope('c042_2025_et_00067','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00068','ET 5.1','5.1.Limitagdes').
clause_of('c042_2025_et_00068','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',68,'5.1.Limitagdes').
et_source_item('et_ocs_042_2025',68,'5.1').
et_source_location('et_ocs_042_2025',68,pages([28])).
et_specification('et_ocs_042_2025',68,'dedicated_financial_network_links_access_support_management','documented_item','5.1.Limitagdes').
et_provenance('c042_2025_et_00068','et_ocs_042_2025',paragraphs([68])).
et_provenance_page('c042_2025_et_00068','et_ocs_042_2025',pages([28])).
et_clause_scope('c042_2025_et_00068','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00069','ET 5.1.1','5.1.1. A contagem do tempo de atendimento do chamado, para efeito de cOmputo dos niveis de servico definidos nestas Especificagées Técnicas, s6 podera ser abonada pelo BNDES quando for decorrente de uma das seguintes ocorréncias, descritas a seguir:').
clause_of('c042_2025_et_00069','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',69,'5.1.1. A contagem do tempo de atendimento do chamado, para efeito de cOmputo dos niveis de servico definidos nestas Especificagées Técnicas, s6 podera ser abonada pelo BNDES quando for decorrente de uma das seguintes ocorréncias, descritas a seguir:').
et_source_item('et_ocs_042_2025',69,'5.1.1').
et_source_location('et_ocs_042_2025',69,pages([28])).
et_specification('et_ocs_042_2025',69,'dedicated_financial_network_links_access_support_management','documented_item','5.1.1. A contagem do tempo de atendimento do chamado, para efeito de cOmputo dos niveis de servico definidos nestas Especificagées Técnicas, s6 podera ser abonada pelo BNDES quando for decorrente de uma das seguintes ocorréncias, descritas a seguir:').
et_provenance('c042_2025_et_00069','et_ocs_042_2025',paragraphs([69])).
et_provenance_page('c042_2025_et_00069','et_ocs_042_2025',pages([28])).
et_clause_scope('c042_2025_et_00069','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00070','ET 5.1.1.1','5.1.1.1. Falha em algum equipamento de propriedade do BNDES;').
clause_of('c042_2025_et_00070','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',70,'5.1.1.1. Falha em algum equipamento de propriedade do BNDES;').
et_source_item('et_ocs_042_2025',70,'5.1.1.1').
et_source_location('et_ocs_042_2025',70,pages([28])).
et_specification('et_ocs_042_2025',70,'dedicated_financial_network_links_access_support_management','documented_item','5.1.1.1. Falha em algum equipamento de propriedade do BNDES;').
et_provenance('c042_2025_et_00070','et_ocs_042_2025',paragraphs([70])).
et_provenance_page('c042_2025_et_00070','et_ocs_042_2025',pages([28])).
et_clause_scope('c042_2025_et_00070','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00071','ET 5.1.1.2','5.1.1.2. Falha decorrente de procedimentos operacionais do BNDES;').
clause_of('c042_2025_et_00071','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',71,'5.1.1.2. Falha decorrente de procedimentos operacionais do BNDES;').
et_source_item('et_ocs_042_2025',71,'5.1.1.2').
et_source_location('et_ocs_042_2025',71,pages([28])).
et_specification('et_ocs_042_2025',71,'dedicated_financial_network_links_access_support_management','documented_item','5.1.1.2. Falha decorrente de procedimentos operacionais do BNDES;').
et_provenance('c042_2025_et_00071','et_ocs_042_2025',paragraphs([71])).
et_provenance_page('c042_2025_et_00071','et_ocs_042_2025',pages([28])).
et_clause_scope('c042_2025_et_00071','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00072','ET 5.1.1.3','5.1.1.3. Falha de qualquer equipamento da CONTRATADA que nao possa ser corrigida por inacessibilidade causada pelo BNDES;').
clause_of('c042_2025_et_00072','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',72,'5.1.1.3. Falha de qualquer equipamento da CONTRATADA que nao possa ser corrigida por inacessibilidade causada pelo BNDES;').
et_source_item('et_ocs_042_2025',72,'5.1.1.3').
et_source_location('et_ocs_042_2025',72,pages([28])).
et_specification('et_ocs_042_2025',72,'dedicated_financial_network_links_access_support_management','documented_item','5.1.1.3. Falha de qualquer equipamento da CONTRATADA que nao possa ser corrigida por inacessibilidade causada pelo BNDES;').
et_provenance('c042_2025_et_00072','et_ocs_042_2025',paragraphs([72])).
et_provenance_page('c042_2025_et_00072','et_ocs_042_2025',pages([28])).
et_clause_scope('c042_2025_et_00072','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00073','ET 5.1.1.4','5.1.1.4. Eventual interrupgao programada, quando necessaria ao aprimoramento e a implantagao de adequagées do servico, desde que previamente negociada entre as partes.').
clause_of('c042_2025_et_00073','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',73,'5.1.1.4. Eventual interrupgao programada, quando necessaria ao aprimoramento e a implantagao de adequagées do servico, desde que previamente negociada entre as partes.').
et_source_item('et_ocs_042_2025',73,'5.1.1.4').
et_source_location('et_ocs_042_2025',73,pages([28])).
et_specification('et_ocs_042_2025',73,'dedicated_financial_network_links_access_support_management','documented_item','5.1.1.4. Eventual interrupgao programada, quando necessaria ao aprimoramento e a implantagao de adequagées do servico, desde que previamente negociada entre as partes.').
et_provenance('c042_2025_et_00073','et_ocs_042_2025',paragraphs([73])).
et_provenance_page('c042_2025_et_00073','et_ocs_042_2025',pages([28])).
et_clause_scope('c042_2025_et_00073','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00074','ET 5.2','5.2. Os servigos contratados deverao estar disponiveis 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, inclusive em feriados. Caso haja necessidade de interrupgao, a CONTRATADA devera comunicar aos usuarios com antecedéncia minima de 7 (sete) dias.').
clause_of('c042_2025_et_00074','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',74,'5.2. Os servigos contratados deverao estar disponiveis 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, inclusive em feriados. Caso haja necessidade de interrupgao, a CONTRATADA devera comunicar aos usuarios com antecedéncia minima de 7 (sete) dias.').
et_source_item('et_ocs_042_2025',74,'5.2').
et_source_location('et_ocs_042_2025',74,pages([28])).
et_specification('et_ocs_042_2025',74,'dedicated_financial_network_links_access_support_management','documented_item','5.2. Os servigos contratados deverao estar disponiveis 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, inclusive em feriados. Caso haja necessidade de interrupgao, a CONTRATADA devera comunicar aos usuarios com antecedéncia minima de 7 (sete) dias.').
et_provenance('c042_2025_et_00074','et_ocs_042_2025',paragraphs([74])).
et_provenance_page('c042_2025_et_00074','et_ocs_042_2025',pages([28])).
et_clause_scope('c042_2025_et_00074','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00075','ET 5.3','5.3. A rede da CONTRATADA devera possuir meios fisicos de transmissao de dados e equipamentos redundantes, de forma a garantir os niveis de servico estabelecidos a seguir:').
clause_of('c042_2025_et_00075','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',75,'5.3. A rede da CONTRATADA devera possuir meios fisicos de transmissao de dados e equipamentos redundantes, de forma a garantir os niveis de servico estabelecidos a seguir:').
et_source_item('et_ocs_042_2025',75,'5.3').
et_source_location('et_ocs_042_2025',75,pages([28])).
et_specification('et_ocs_042_2025',75,'dedicated_financial_network_links_access_support_management','documented_item','5.3. A rede da CONTRATADA devera possuir meios fisicos de transmissao de dados e equipamentos redundantes, de forma a garantir os niveis de servico estabelecidos a seguir:').
et_provenance('c042_2025_et_00075','et_ocs_042_2025',paragraphs([75])).
et_provenance_page('c042_2025_et_00075','et_ocs_042_2025',pages([28])).
et_clause_scope('c042_2025_et_00075','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00076','ET 5.3.1','5.3.1. Disponibilidade mensal de cada enlace superior a 99,3% (noventa e nove inteiros e trés décimos por cento).').
clause_of('c042_2025_et_00076','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',76,'5.3.1. Disponibilidade mensal de cada enlace superior a 99,3% (noventa e nove inteiros e trés décimos por cento).').
et_source_item('et_ocs_042_2025',76,'5.3.1').
et_source_location('et_ocs_042_2025',76,pages([28])).
et_specification('et_ocs_042_2025',76,'dedicated_financial_network_links_access_support_management','documented_item','5.3.1. Disponibilidade mensal de cada enlace superior a 99,3% (noventa e nove inteiros e trés décimos por cento).').
et_provenance('c042_2025_et_00076','et_ocs_042_2025',paragraphs([76])).
et_provenance_page('c042_2025_et_00076','et_ocs_042_2025',pages([28])).
et_clause_scope('c042_2025_et_00076','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00077','ET 5.3.2','5.3.2. Disponibilidade mensal do servigo de acesso, incluindo seu enlace redundante devera ser superior a 99,6% (noventa e nove inteiros e seis décimos por cento).').
clause_of('c042_2025_et_00077','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',77,'5.3.2. Disponibilidade mensal do servigo de acesso, incluindo seu enlace redundante devera ser superior a 99,6% (noventa e nove inteiros e seis décimos por cento).').
et_source_item('et_ocs_042_2025',77,'5.3.2').
et_source_location('et_ocs_042_2025',77,pages([28])).
et_specification('et_ocs_042_2025',77,'dedicated_financial_network_links_access_support_management','documented_item','5.3.2. Disponibilidade mensal do servigo de acesso, incluindo seu enlace redundante devera ser superior a 99,6% (noventa e nove inteiros e seis décimos por cento).').
et_provenance('c042_2025_et_00077','et_ocs_042_2025',paragraphs([77])).
et_provenance_page('c042_2025_et_00077','et_ocs_042_2025',pages([28])).
et_clause_scope('c042_2025_et_00077','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00078','ET 5.4.0','5.4.0 circuito de comunicagao (enlace) sera considerado indisponivel para fins da disponibilidade indicada no item 5.3.1 durante o tempo em que ocorrer qualquer um dos problemas abaixo:').
clause_of('c042_2025_et_00078','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',78,'5.4.0 circuito de comunicagao (enlace) sera considerado indisponivel para fins da disponibilidade indicada no item 5.3.1 durante o tempo em que ocorrer qualquer um dos problemas abaixo:').
et_source_item('et_ocs_042_2025',78,'5.4.0').
et_source_location('et_ocs_042_2025',78,pages([28])).
et_specification('et_ocs_042_2025',78,'dedicated_financial_network_links_access_support_management','documented_item','5.4.0 circuito de comunicagao (enlace) sera considerado indisponivel para fins da disponibilidade indicada no item 5.3.1 durante o tempo em que ocorrer qualquer um dos problemas abaixo:').
et_provenance('c042_2025_et_00078','et_ocs_042_2025',paragraphs([78])).
et_provenance_page('c042_2025_et_00078','et_ocs_042_2025',pages([28])).
et_clause_scope('c042_2025_et_00078','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00079','ET 5.4.1','5.4.1. Opercentual de pacotes com erros (PPE) for superior a 2% (dois pontos percentuais) do total de pacotes trafegados em cada direcao.').
clause_of('c042_2025_et_00079','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',79,'5.4.1. Opercentual de pacotes com erros (PPE) for superior a 2% (dois pontos percentuais) do total de pacotes trafegados em cada direcao.').
et_source_item('et_ocs_042_2025',79,'5.4.1').
et_source_location('et_ocs_042_2025',79,pages([28])).
et_specification('et_ocs_042_2025',79,'dedicated_financial_network_links_access_support_management','documented_item','5.4.1. Opercentual de pacotes com erros (PPE) for superior a 2% (dois pontos percentuais) do total de pacotes trafegados em cada direcao.').
et_provenance('c042_2025_et_00079','et_ocs_042_2025',paragraphs([79])).
et_provenance_page('c042_2025_et_00079','et_ocs_042_2025',pages([28])).
et_clause_scope('c042_2025_et_00079','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00080','ET 5.4.1','Classificagao: Documento Controlado - Sigilo Empresarial até a data da contratagao; apds,').
clause_of('c042_2025_et_00080','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',80,'Classificagao: Documento Controlado - Sigilo Empresarial até a data da contratagao; apds,').
et_source_item('et_ocs_042_2025',80,'pagina_29').
et_source_location('et_ocs_042_2025',80,pages([29])).
et_specification('et_ocs_042_2025',80,'dedicated_financial_network_links_access_support_management','documented_item','Classificagao: Documento Controlado - Sigilo Empresarial até a data da contratagao; apds,').
et_provenance('c042_2025_et_00080','et_ocs_042_2025',paragraphs([80])).
et_provenance_page('c042_2025_et_00080','et_ocs_042_2025',pages([29])).
et_clause_scope('c042_2025_et_00080','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00081','ET 5.4.1','>| BNDES ostensivo').
clause_of('c042_2025_et_00081','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',81,'>| BNDES ostensivo').
et_source_item('et_ocs_042_2025',81,'pagina_29').
et_source_location('et_ocs_042_2025',81,pages([29])).
et_specification('et_ocs_042_2025',81,'dedicated_financial_network_links_access_support_management','documented_item','>| BNDES ostensivo').
et_provenance('c042_2025_et_00081','et_ocs_042_2025',paragraphs([81])).
et_provenance_page('c042_2025_et_00081','et_ocs_042_2025',pages([29])).
et_clause_scope('c042_2025_et_00081','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00082','ET 5.4.1','Restrigao de Acesso: Empresas do Sistema BNDES').
clause_of('c042_2025_et_00082','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',82,'Restrigao de Acesso: Empresas do Sistema BNDES').
et_source_item('et_ocs_042_2025',82,'pagina_29').
et_source_location('et_ocs_042_2025',82,pages([29])).
et_specification('et_ocs_042_2025',82,'dedicated_financial_network_links_access_support_management','documented_item','Restrigao de Acesso: Empresas do Sistema BNDES').
et_provenance('c042_2025_et_00082','et_ocs_042_2025',paragraphs([82])).
et_provenance_page('c042_2025_et_00082','et_ocs_042_2025',pages([29])).
et_clause_scope('c042_2025_et_00082','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00083','ET 5.4.2','5.4.2. O tempo de retardo de ida e volta (RTT) for superior a 80ms (oitenta milissegundos).').
clause_of('c042_2025_et_00083','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',83,'5.4.2. O tempo de retardo de ida e volta (RTT) for superior a 80ms (oitenta milissegundos).').
et_source_item('et_ocs_042_2025',83,'5.4.2').
et_source_location('et_ocs_042_2025',83,pages([29])).
et_specification('et_ocs_042_2025',83,'dedicated_financial_network_links_access_support_management','documented_item','5.4.2. O tempo de retardo de ida e volta (RTT) for superior a 80ms (oitenta milissegundos).').
et_provenance('c042_2025_et_00083','et_ocs_042_2025',paragraphs([83])).
et_provenance_page('c042_2025_et_00083','et_ocs_042_2025',pages([29])).
et_clause_scope('c042_2025_et_00083','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00084','ET 5.4.3','5.4.3. O percentual de descarte de pacotes for superior a 2% (dois pontos percentuais) do total de pacotes trafegados em cada diregao.').
clause_of('c042_2025_et_00084','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',84,'5.4.3. O percentual de descarte de pacotes for superior a 2% (dois pontos percentuais) do total de pacotes trafegados em cada diregao.').
et_source_item('et_ocs_042_2025',84,'5.4.3').
et_source_location('et_ocs_042_2025',84,pages([29])).
et_specification('et_ocs_042_2025',84,'dedicated_financial_network_links_access_support_management','documented_item','5.4.3. O percentual de descarte de pacotes for superior a 2% (dois pontos percentuais) do total de pacotes trafegados em cada diregao.').
et_provenance('c042_2025_et_00084','et_ocs_042_2025',paragraphs([84])).
et_provenance_page('c042_2025_et_00084','et_ocs_042_2025',pages([29])).
et_clause_scope('c042_2025_et_00084','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00085','ET 5.5.0','5.5.0 servico sera considerado indisponivel para fins do disposto no item 5.3.2 caso os dois circuitos de comunicagao apresentem algum dos problemas identificados no item 5.4 simultaneamente.').
clause_of('c042_2025_et_00085','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',85,'5.5.0 servico sera considerado indisponivel para fins do disposto no item 5.3.2 caso os dois circuitos de comunicagao apresentem algum dos problemas identificados no item 5.4 simultaneamente.').
et_source_item('et_ocs_042_2025',85,'5.5.0').
et_source_location('et_ocs_042_2025',85,pages([29])).
et_specification('et_ocs_042_2025',85,'dedicated_financial_network_links_access_support_management','documented_item','5.5.0 servico sera considerado indisponivel para fins do disposto no item 5.3.2 caso os dois circuitos de comunicagao apresentem algum dos problemas identificados no item 5.4 simultaneamente.').
et_provenance('c042_2025_et_00085','et_ocs_042_2025',paragraphs([85])).
et_provenance_page('c042_2025_et_00085','et_ocs_042_2025',pages([29])).
et_clause_scope('c042_2025_et_00085','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00086','ET 5.6.0','5.6.0 prazo maximo para a solugao de problemas que impossibilitem a utilizagao do servigo, nos termos do item 5.5, causados por falhas de responsabilidade da CONTRATADA, sera de 2 (duas) horas contadas a partir do momento de abertura do chamado técnico junto a central de atendimento da CONTRATADA.').
clause_of('c042_2025_et_00086','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',86,'5.6.0 prazo maximo para a solugao de problemas que impossibilitem a utilizagao do servigo, nos termos do item 5.5, causados por falhas de responsabilidade da CONTRATADA, sera de 2 (duas) horas contadas a partir do momento de abertura do chamado técnico junto a central de atendimento da CONTRATADA.').
et_source_item('et_ocs_042_2025',86,'5.6.0').
et_source_location('et_ocs_042_2025',86,pages([29])).
et_specification('et_ocs_042_2025',86,'dedicated_financial_network_links_access_support_management','documented_item','5.6.0 prazo maximo para a solugao de problemas que impossibilitem a utilizagao do servigo, nos termos do item 5.5, causados por falhas de responsabilidade da CONTRATADA, sera de 2 (duas) horas contadas a partir do momento de abertura do chamado técnico junto a central de atendimento da CONTRATADA.').
et_provenance('c042_2025_et_00086','et_ocs_042_2025',paragraphs([86])).
et_provenance_page('c042_2025_et_00086','et_ocs_042_2025',pages([29])).
et_clause_scope('c042_2025_et_00086','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00087','ET 5.7.0','5.7.0 prazo maximo para a solugao de problemas causados por falhas de responsabilidade da CONTRATADA, desde que os mesmos nao impossibilitem a utilizagao do servigo, nos termos do item 5.5, sera de 4 (quatro) horas, contados a partir do momento de abertura do chamado técnico junto a central de atendimento da CONTRATADA.').
clause_of('c042_2025_et_00087','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',87,'5.7.0 prazo maximo para a solugao de problemas causados por falhas de responsabilidade da CONTRATADA, desde que os mesmos nao impossibilitem a utilizagao do servigo, nos termos do item 5.5, sera de 4 (quatro) horas, contados a partir do momento de abertura do chamado técnico junto a central de atendimento da CONTRATADA.').
et_source_item('et_ocs_042_2025',87,'5.7.0').
et_source_location('et_ocs_042_2025',87,pages([29])).
et_specification('et_ocs_042_2025',87,'dedicated_financial_network_links_access_support_management','documented_item','5.7.0 prazo maximo para a solugao de problemas causados por falhas de responsabilidade da CONTRATADA, desde que os mesmos nao impossibilitem a utilizagao do servigo, nos termos do item 5.5, sera de 4 (quatro) horas, contados a partir do momento de abertura do chamado técnico junto a central de atendimento da CONTRATADA.').
et_provenance('c042_2025_et_00087','et_ocs_042_2025',paragraphs([87])).
et_provenance_page('c042_2025_et_00087','et_ocs_042_2025',pages([29])).
et_clause_scope('c042_2025_et_00087','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00088','ET 6','6. Ajustes de Pagamento').
clause_of('c042_2025_et_00088','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',88,'6. Ajustes de Pagamento').
et_source_item('et_ocs_042_2025',88,'6').
et_source_location('et_ocs_042_2025',88,pages([29])).
et_specification('et_ocs_042_2025',88,'dedicated_financial_network_links_access_support_management','documented_item','6. Ajustes de Pagamento').
et_provenance('c042_2025_et_00088','et_ocs_042_2025',paragraphs([88])).
et_provenance_page('c042_2025_et_00088','et_ocs_042_2025',pages([29])).
et_clause_scope('c042_2025_et_00088','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00089','ET 6.1','6.1. Na hipdtese de a CONTRATADA deixar de garantir os niveis de servigo minimos previstos no item 5, por problemas alheios ao BNDES, ficara sujeita a aplicagao dos seguintes descontos na fatura mensal, calculados sobre o valor da mesma.').
clause_of('c042_2025_et_00089','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',89,'6.1. Na hipdtese de a CONTRATADA deixar de garantir os niveis de servigo minimos previstos no item 5, por problemas alheios ao BNDES, ficara sujeita a aplicagao dos seguintes descontos na fatura mensal, calculados sobre o valor da mesma.').
et_source_item('et_ocs_042_2025',89,'6.1').
et_source_location('et_ocs_042_2025',89,pages([29])).
et_specification('et_ocs_042_2025',89,'dedicated_financial_network_links_access_support_management','documented_item','6.1. Na hipdtese de a CONTRATADA deixar de garantir os niveis de servigo minimos previstos no item 5, por problemas alheios ao BNDES, ficara sujeita a aplicagao dos seguintes descontos na fatura mensal, calculados sobre o valor da mesma.').
et_provenance('c042_2025_et_00089','et_ocs_042_2025',paragraphs([89])).
et_provenance_page('c042_2025_et_00089','et_ocs_042_2025',pages([29])).
et_clause_scope('c042_2025_et_00089','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00090','ET 6.1','Descrigao Ajuste Aplicavel').
clause_of('c042_2025_et_00090','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',90,'Descrigao Ajuste Aplicavel').
et_source_item('et_ocs_042_2025',90,'pagina_29').
et_source_location('et_ocs_042_2025',90,pages([29])).
et_specification('et_ocs_042_2025',90,'dedicated_financial_network_links_access_support_management','documented_item','Descrigao Ajuste Aplicavel').
et_provenance('c042_2025_et_00090','et_ocs_042_2025',paragraphs([90])).
et_provenance_page('c042_2025_et_00090','et_ocs_042_2025',pages([29])).
et_clause_scope('c042_2025_et_00090','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00091','ET 6.1','Até 0,5% (cinco décimos por cento) sobre o valor global Disponibilidade inferior a 99,3% ao més (item \\do CONTRATO, para cada hora de indisponibilidade que|').
clause_of('c042_2025_et_00091','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',91,'Até 0,5% (cinco décimos por cento) sobre o valor global Disponibilidade inferior a 99,3% ao més (item \\do CONTRATO, para cada hora de indisponibilidade que|').
et_source_item('et_ocs_042_2025',91,'pagina_29').
et_source_location('et_ocs_042_2025',91,pages([29])).
et_specification('et_ocs_042_2025',91,'dedicated_financial_network_links_access_support_management','documented_item','Até 0,5% (cinco décimos por cento) sobre o valor global Disponibilidade inferior a 99,3% ao més (item \\do CONTRATO, para cada hora de indisponibilidade que|').
et_provenance('c042_2025_et_00091','et_ocs_042_2025',paragraphs([91])).
et_provenance_page('c042_2025_et_00091','et_ocs_042_2025',pages([29])).
et_clause_scope('c042_2025_et_00091','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00092','ET 5.3.1','5.3.1) lexceda os 0,7% (sete décimos por cento) mensais| tolerados.').
clause_of('c042_2025_et_00092','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',92,'5.3.1) lexceda os 0,7% (sete décimos por cento) mensais| tolerados.').
et_source_item('et_ocs_042_2025',92,'5.3.1').
et_source_location('et_ocs_042_2025',92,pages([29])).
et_specification('et_ocs_042_2025',92,'dedicated_financial_network_links_access_support_management','documented_item','5.3.1) lexceda os 0,7% (sete décimos por cento) mensais| tolerados.').
et_provenance('c042_2025_et_00092','et_ocs_042_2025',paragraphs([92])).
et_provenance_page('c042_2025_et_00092','et_ocs_042_2025',pages([29])).
et_clause_scope('c042_2025_et_00092','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00093','ET 5.3.1','IAté 0,5% (cinco décimos por cento) sobre o valor global Disponibilidade inferior a 99,6% ao més (item \\do CONTRATO, para cada hora de indisponibilidade que|').
clause_of('c042_2025_et_00093','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',93,'IAté 0,5% (cinco décimos por cento) sobre o valor global Disponibilidade inferior a 99,6% ao més (item \\do CONTRATO, para cada hora de indisponibilidade que|').
et_source_item('et_ocs_042_2025',93,'pagina_29').
et_source_location('et_ocs_042_2025',93,pages([29])).
et_specification('et_ocs_042_2025',93,'dedicated_financial_network_links_access_support_management','documented_item','IAté 0,5% (cinco décimos por cento) sobre o valor global Disponibilidade inferior a 99,6% ao més (item \\do CONTRATO, para cada hora de indisponibilidade que|').
et_provenance('c042_2025_et_00093','et_ocs_042_2025',paragraphs([93])).
et_provenance_page('c042_2025_et_00093','et_ocs_042_2025',pages([29])).
et_clause_scope('c042_2025_et_00093','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00094','ET 5.3.2','5.3.2) lexceda os 0,4% (quatro décimos por cento) mensais| jtolerados.').
clause_of('c042_2025_et_00094','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',94,'5.3.2) lexceda os 0,4% (quatro décimos por cento) mensais| jtolerados.').
et_source_item('et_ocs_042_2025',94,'5.3.2').
et_source_location('et_ocs_042_2025',94,pages([29])).
et_specification('et_ocs_042_2025',94,'dedicated_financial_network_links_access_support_management','documented_item','5.3.2) lexceda os 0,4% (quatro décimos por cento) mensais| jtolerados.').
et_provenance('c042_2025_et_00094','et_ocs_042_2025',paragraphs([94])).
et_provenance_page('c042_2025_et_00094','et_ocs_042_2025',pages([29])).
et_clause_scope('c042_2025_et_00094','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00095','ET 5.3.2','Solugao de problemas que impossibilitem o |Até 0,5% (cinco décimos por cento) sobre o valor global luso do servigo, acima do prazo estipulado do CONTRATO, para cada hora acima do prazo de| (detalhado no item 5.6) lsolugao.').
clause_of('c042_2025_et_00095','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',95,'Solugao de problemas que impossibilitem o |Até 0,5% (cinco décimos por cento) sobre o valor global luso do servigo, acima do prazo estipulado do CONTRATO, para cada hora acima do prazo de| (detalhado no item 5.6) lsolugao.').
et_source_item('et_ocs_042_2025',95,'pagina_29').
et_source_location('et_ocs_042_2025',95,pages([29])).
et_specification('et_ocs_042_2025',95,'dedicated_financial_network_links_access_support_management','documented_item','Solugao de problemas que impossibilitem o |Até 0,5% (cinco décimos por cento) sobre o valor global luso do servigo, acima do prazo estipulado do CONTRATO, para cada hora acima do prazo de| (detalhado no item 5.6) lsolugao.').
et_provenance('c042_2025_et_00095','et_ocs_042_2025',paragraphs([95])).
et_provenance_page('c042_2025_et_00095','et_ocs_042_2025',pages([29])).
et_clause_scope('c042_2025_et_00095','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00096','ET 5.3.2','Solugao de problemas que nao impossibilitem |Até 0,5% (cinco décimos por cento) sobre o valor globall lo uso do servigo, acima do prazo estipulado jdo CONTRATO, para cada hora acima do prazo de').
clause_of('c042_2025_et_00096','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',96,'Solugao de problemas que nao impossibilitem |Até 0,5% (cinco décimos por cento) sobre o valor globall lo uso do servigo, acima do prazo estipulado jdo CONTRATO, para cada hora acima do prazo de').
et_source_item('et_ocs_042_2025',96,'pagina_29').
et_source_location('et_ocs_042_2025',96,pages([29])).
et_specification('et_ocs_042_2025',96,'dedicated_financial_network_links_access_support_management','documented_item','Solugao de problemas que nao impossibilitem |Até 0,5% (cinco décimos por cento) sobre o valor globall lo uso do servigo, acima do prazo estipulado jdo CONTRATO, para cada hora acima do prazo de').
et_provenance('c042_2025_et_00096','et_ocs_042_2025',paragraphs([96])).
et_provenance_page('c042_2025_et_00096','et_ocs_042_2025',pages([29])).
et_clause_scope('c042_2025_et_00096','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00097','ET 5.3.2','(detalhado no item 5.7) isolugao.').
clause_of('c042_2025_et_00097','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',97,'(detalhado no item 5.7) isolugao.').
et_source_item('et_ocs_042_2025',97,'pagina_29').
et_source_location('et_ocs_042_2025',97,pages([29])).
et_specification('et_ocs_042_2025',97,'dedicated_financial_network_links_access_support_management','documented_item','(detalhado no item 5.7) isolugao.').
et_provenance('c042_2025_et_00097','et_ocs_042_2025',paragraphs([97])).
et_provenance_page('c042_2025_et_00097','et_ocs_042_2025',pages([29])).
et_clause_scope('c042_2025_et_00097','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00098','ET 6.2','6.2.Em caso de fragdes de horas, os descontos estabelecidos na tabela acima').
clause_of('c042_2025_et_00098','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',98,'6.2.Em caso de fragdes de horas, os descontos estabelecidos na tabela acima').
et_source_item('et_ocs_042_2025',98,'6.2').
et_source_location('et_ocs_042_2025',98,pages([29])).
et_specification('et_ocs_042_2025',98,'dedicated_financial_network_links_access_support_management','documented_item','6.2.Em caso de fragdes de horas, os descontos estabelecidos na tabela acima').
et_provenance('c042_2025_et_00098','et_ocs_042_2025',paragraphs([98])).
et_provenance_page('c042_2025_et_00098','et_ocs_042_2025',pages([29])).
et_clause_scope('c042_2025_et_00098','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00099','ET 6.2','Classificagao: Documento Controlado - Sigilo Empresarial até a data da contratagao; apds,').
clause_of('c042_2025_et_00099','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',99,'Classificagao: Documento Controlado - Sigilo Empresarial até a data da contratagao; apds,').
et_source_item('et_ocs_042_2025',99,'pagina_30').
et_source_location('et_ocs_042_2025',99,pages([30])).
et_specification('et_ocs_042_2025',99,'dedicated_financial_network_links_access_support_management','documented_item','Classificagao: Documento Controlado - Sigilo Empresarial até a data da contratagao; apds,').
et_provenance('c042_2025_et_00099','et_ocs_042_2025',paragraphs([99])).
et_provenance_page('c042_2025_et_00099','et_ocs_042_2025',pages([30])).
et_clause_scope('c042_2025_et_00099','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00100','ET 6.2','>| BNDES ostensivo').
clause_of('c042_2025_et_00100','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',100,'>| BNDES ostensivo').
et_source_item('et_ocs_042_2025',100,'pagina_30').
et_source_location('et_ocs_042_2025',100,pages([30])).
et_specification('et_ocs_042_2025',100,'dedicated_financial_network_links_access_support_management','documented_item','>| BNDES ostensivo').
et_provenance('c042_2025_et_00100','et_ocs_042_2025',paragraphs([100])).
et_provenance_page('c042_2025_et_00100','et_ocs_042_2025',pages([30])).
et_clause_scope('c042_2025_et_00100','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00101','ET 6.2','Restrigao de Acesso: Empresas do Sistema BNDES').
clause_of('c042_2025_et_00101','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',101,'Restrigao de Acesso: Empresas do Sistema BNDES').
et_source_item('et_ocs_042_2025',101,'pagina_30').
et_source_location('et_ocs_042_2025',101,pages([30])).
et_specification('et_ocs_042_2025',101,'dedicated_financial_network_links_access_support_management','documented_item','Restrigao de Acesso: Empresas do Sistema BNDES').
et_provenance('c042_2025_et_00101','et_ocs_042_2025',paragraphs([101])).
et_provenance_page('c042_2025_et_00101','et_ocs_042_2025',pages([30])).
et_clause_scope('c042_2025_et_00101','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00102','ET 6.2','serao calculados proporcionalmente.').
clause_of('c042_2025_et_00102','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',102,'serao calculados proporcionalmente.').
et_source_item('et_ocs_042_2025',102,'pagina_30').
et_source_location('et_ocs_042_2025',102,pages([30])).
et_specification('et_ocs_042_2025',102,'dedicated_financial_network_links_access_support_management','documented_item','serao calculados proporcionalmente.').
et_provenance('c042_2025_et_00102','et_ocs_042_2025',paragraphs([102])).
et_provenance_page('c042_2025_et_00102','et_ocs_042_2025',pages([30])).
et_clause_scope('c042_2025_et_00102','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00103','ET 6.3','6.3.Os prazos de solugao serao contados de forma independente para cada um dos chamados abertos, desde que referentes a incidentes diversos, ainda que os chamados ocorram em intervalos de tempo concomitantes. Da mesma forma, os percentuais de descontos na fatura serao aplicados considerando cada prazo descumprido para a conclusao de um chamado, ainda que tenham ocorrido em intervalos de tempo concomitantes.').
clause_of('c042_2025_et_00103','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',103,'6.3.Os prazos de solugao serao contados de forma independente para cada um dos chamados abertos, desde que referentes a incidentes diversos, ainda que os chamados ocorram em intervalos de tempo concomitantes. Da mesma forma, os percentuais de descontos na fatura serao aplicados considerando cada prazo descumprido para a conclusao de um chamado, ainda que tenham ocorrido em intervalos de tempo concomitantes.').
et_source_item('et_ocs_042_2025',103,'6.3').
et_source_location('et_ocs_042_2025',103,pages([30])).
et_specification('et_ocs_042_2025',103,'dedicated_financial_network_links_access_support_management','documented_item','6.3.Os prazos de solugao serao contados de forma independente para cada um dos chamados abertos, desde que referentes a incidentes diversos, ainda que os chamados ocorram em intervalos de tempo concomitantes. Da mesma forma, os percentuais de descontos na fatura serao aplicados considerando cada prazo descumprido para a conclusao de um chamado, ainda que tenham ocorrido em intervalos de tempo concomitantes.').
et_provenance('c042_2025_et_00103','et_ocs_042_2025',paragraphs([103])).
et_provenance_page('c042_2025_et_00103','et_ocs_042_2025',pages([30])).
et_clause_scope('c042_2025_et_00103','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00104','ET 6.4.0','6.4.0s descontos poderao ser efetuados na fatura mensal que corresponde a competéncia imediatamente posterior aquela da ocorréncia de violagao dos niveis de servigo ou em faturas posteriores, a critério do BNDES, a excegao da cobranga referente a violagao ocorrida no Ultimo més de vigéncia do CONTRATO de prestagao do servigo, quando o desconto devera ser aplicado a fatura do més de ocorréncia da violagao.').
clause_of('c042_2025_et_00104','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',104,'6.4.0s descontos poderao ser efetuados na fatura mensal que corresponde a competéncia imediatamente posterior aquela da ocorréncia de violagao dos niveis de servigo ou em faturas posteriores, a critério do BNDES, a excegao da cobranga referente a violagao ocorrida no Ultimo més de vigéncia do CONTRATO de prestagao do servigo, quando o desconto devera ser aplicado a fatura do més de ocorréncia da violagao.').
et_source_item('et_ocs_042_2025',104,'6.4.0').
et_source_location('et_ocs_042_2025',104,pages([30])).
et_specification('et_ocs_042_2025',104,'dedicated_financial_network_links_access_support_management','documented_item','6.4.0s descontos poderao ser efetuados na fatura mensal que corresponde a competéncia imediatamente posterior aquela da ocorréncia de violagao dos niveis de servigo ou em faturas posteriores, a critério do BNDES, a excegao da cobranga referente a violagao ocorrida no Ultimo més de vigéncia do CONTRATO de prestagao do servigo, quando o desconto devera ser aplicado a fatura do més de ocorréncia da violagao.').
et_provenance('c042_2025_et_00104','et_ocs_042_2025',paragraphs([104])).
et_provenance_page('c042_2025_et_00104','et_ocs_042_2025',pages([30])).
et_clause_scope('c042_2025_et_00104','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00105','ET 6.5','6.5.Caso o somatdrio dos percentuais de desconto ultrapasse 30% (trinta por cento) do valor mensal da fatura/nota fiscal referente ao més que tenham ocorrido os incidentes, a CONTRATADA estara sujeita, além dos ajustes de pagamentos, a aplicagao das penalidades previstas nos itens 8.3 e 8.4, conforme o caso, de acordo com a avaliagado do Gestor do CONTRATO considerando os seguintes fatores individualmente ou em grupo:').
clause_of('c042_2025_et_00105','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',105,'6.5.Caso o somatdrio dos percentuais de desconto ultrapasse 30% (trinta por cento) do valor mensal da fatura/nota fiscal referente ao més que tenham ocorrido os incidentes, a CONTRATADA estara sujeita, além dos ajustes de pagamentos, a aplicagao das penalidades previstas nos itens 8.3 e 8.4, conforme o caso, de acordo com a avaliagado do Gestor do CONTRATO considerando os seguintes fatores individualmente ou em grupo:').
et_source_item('et_ocs_042_2025',105,'6.5').
et_source_location('et_ocs_042_2025',105,pages([30])).
et_specification('et_ocs_042_2025',105,'dedicated_financial_network_links_access_support_management','documented_item','6.5.Caso o somatdrio dos percentuais de desconto ultrapasse 30% (trinta por cento) do valor mensal da fatura/nota fiscal referente ao més que tenham ocorrido os incidentes, a CONTRATADA estara sujeita, além dos ajustes de pagamentos, a aplicagao das penalidades previstas nos itens 8.3 e 8.4, conforme o caso, de acordo com a avaliagado do Gestor do CONTRATO considerando os seguintes fatores individualmente ou em grupo:').
et_provenance('c042_2025_et_00105','et_ocs_042_2025',paragraphs([105])).
et_provenance_page('c042_2025_et_00105','et_ocs_042_2025',pages([30])).
et_clause_scope('c042_2025_et_00105','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00106','ET 6.5.1','6.5.1. O prejuizo causado ao BNDES tenha superado a esfera potencial;').
clause_of('c042_2025_et_00106','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',106,'6.5.1. O prejuizo causado ao BNDES tenha superado a esfera potencial;').
et_source_item('et_ocs_042_2025',106,'6.5.1').
et_source_location('et_ocs_042_2025',106,pages([30])).
et_specification('et_ocs_042_2025',106,'dedicated_financial_network_links_access_support_management','documented_item','6.5.1. O prejuizo causado ao BNDES tenha superado a esfera potencial;').
et_provenance('c042_2025_et_00106','et_ocs_042_2025',paragraphs([106])).
et_provenance_page('c042_2025_et_00106','et_ocs_042_2025',pages([30])).
et_clause_scope('c042_2025_et_00106','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00107','ET 6.5.2','6.5.2. A CONTRATADA venha durante 3 (trés) meses consecutivos ou nao, dentro de um periodo de avaliagao de 6 (seis) meses, superado 0 desconto maximo de 30% (trinta por cento) estabelecido no caput sem apresentar um plano de agao, aprovado pelo Gestor do CONTRATO, para ajustes do servigo prestado.').
clause_of('c042_2025_et_00107','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',107,'6.5.2. A CONTRATADA venha durante 3 (trés) meses consecutivos ou nao, dentro de um periodo de avaliagao de 6 (seis) meses, superado 0 desconto maximo de 30% (trinta por cento) estabelecido no caput sem apresentar um plano de agao, aprovado pelo Gestor do CONTRATO, para ajustes do servigo prestado.').
et_source_item('et_ocs_042_2025',107,'6.5.2').
et_source_location('et_ocs_042_2025',107,pages([30])).
et_specification('et_ocs_042_2025',107,'dedicated_financial_network_links_access_support_management','documented_item','6.5.2. A CONTRATADA venha durante 3 (trés) meses consecutivos ou nao, dentro de um periodo de avaliagao de 6 (seis) meses, superado 0 desconto maximo de 30% (trinta por cento) estabelecido no caput sem apresentar um plano de agao, aprovado pelo Gestor do CONTRATO, para ajustes do servigo prestado.').
et_provenance('c042_2025_et_00107','et_ocs_042_2025',paragraphs([107])).
et_provenance_page('c042_2025_et_00107','et_ocs_042_2025',pages([30])).
et_clause_scope('c042_2025_et_00107','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00108','ET 6.6','6.6.A contagem do tempo de atendimento do chamado podera ser abonada com a anuéncia do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES.').
clause_of('c042_2025_et_00108','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',108,'6.6.A contagem do tempo de atendimento do chamado podera ser abonada com a anuéncia do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES.').
et_source_item('et_ocs_042_2025',108,'6.6').
et_source_location('et_ocs_042_2025',108,pages([30])).
et_specification('et_ocs_042_2025',108,'dedicated_financial_network_links_access_support_management','documented_item','6.6.A contagem do tempo de atendimento do chamado podera ser abonada com a anuéncia do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES.').
et_provenance('c042_2025_et_00108','et_ocs_042_2025',paragraphs([108])).
et_provenance_page('c042_2025_et_00108','et_ocs_042_2025',pages([30])).
et_clause_scope('c042_2025_et_00108','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00109','ET 6.7','6.7.A extensao do tempo de atendimento do chamado podera ser autorizada, a critério do BNDES, também apés justificativas formais da CONTRATADA.').
clause_of('c042_2025_et_00109','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',109,'6.7.A extensao do tempo de atendimento do chamado podera ser autorizada, a critério do BNDES, também apés justificativas formais da CONTRATADA.').
et_source_item('et_ocs_042_2025',109,'6.7').
et_source_location('et_ocs_042_2025',109,pages([30])).
et_specification('et_ocs_042_2025',109,'dedicated_financial_network_links_access_support_management','documented_item','6.7.A extensao do tempo de atendimento do chamado podera ser autorizada, a critério do BNDES, também apés justificativas formais da CONTRATADA.').
et_provenance('c042_2025_et_00109','et_ocs_042_2025',paragraphs([109])).
et_provenance_page('c042_2025_et_00109','et_ocs_042_2025',pages([30])).
et_clause_scope('c042_2025_et_00109','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00110','ET 6.8.0','6.8.0 BNDES também podera suspender a contagem dos prazos nos casos em que entender que o servico nao se encontra degradado ou prejudicando as atividades do BNDES.').
clause_of('c042_2025_et_00110','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',110,'6.8.0 BNDES também podera suspender a contagem dos prazos nos casos em que entender que o servico nao se encontra degradado ou prejudicando as atividades do BNDES.').
et_source_item('et_ocs_042_2025',110,'6.8.0').
et_source_location('et_ocs_042_2025',110,pages([30])).
et_specification('et_ocs_042_2025',110,'dedicated_financial_network_links_access_support_management','documented_item','6.8.0 BNDES também podera suspender a contagem dos prazos nos casos em que entender que o servico nao se encontra degradado ou prejudicando as atividades do BNDES.').
et_provenance('c042_2025_et_00110','et_ocs_042_2025',paragraphs([110])).
et_provenance_page('c042_2025_et_00110','et_ocs_042_2025',pages([30])).
et_clause_scope('c042_2025_et_00110','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00111','ET 6.8.0','. Pagamento').
clause_of('c042_2025_et_00111','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',111,'. Pagamento').
et_source_item('et_ocs_042_2025',111,'pagina_30').
et_source_location('et_ocs_042_2025',111,pages([30])).
et_specification('et_ocs_042_2025',111,'dedicated_financial_network_links_access_support_management','documented_item','. Pagamento').
et_provenance('c042_2025_et_00111','et_ocs_042_2025',paragraphs([111])).
et_provenance_page('c042_2025_et_00111','et_ocs_042_2025',pages([30])).
et_clause_scope('c042_2025_et_00111','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00112','ET 7.1.0','7.1.0 pagamento dos servicos sera realizado apds a emissao do Termo de Recebimento Definitivo de cada circuito, conforme os pregos individualizados apresentados na proposta comercial da CONTRATADA subtraido de').
clause_of('c042_2025_et_00112','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',112,'7.1.0 pagamento dos servicos sera realizado apds a emissao do Termo de Recebimento Definitivo de cada circuito, conforme os pregos individualizados apresentados na proposta comercial da CONTRATADA subtraido de').
et_source_item('et_ocs_042_2025',112,'7.1.0').
et_source_location('et_ocs_042_2025',112,pages([30])).
et_specification('et_ocs_042_2025',112,'dedicated_financial_network_links_access_support_management','documented_item','7.1.0 pagamento dos servicos sera realizado apds a emissao do Termo de Recebimento Definitivo de cada circuito, conforme os pregos individualizados apresentados na proposta comercial da CONTRATADA subtraido de').
et_provenance('c042_2025_et_00112','et_ocs_042_2025',paragraphs([112])).
et_provenance_page('c042_2025_et_00112','et_ocs_042_2025',pages([30])).
et_clause_scope('c042_2025_et_00112','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00113','ET 7.1.0','Classificagao: Documento Controlado - Sigilo Empresarial até a data da contratagao; apds,').
clause_of('c042_2025_et_00113','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',113,'Classificagao: Documento Controlado - Sigilo Empresarial até a data da contratagao; apds,').
et_source_item('et_ocs_042_2025',113,'pagina_31').
et_source_location('et_ocs_042_2025',113,pages([31])).
et_specification('et_ocs_042_2025',113,'dedicated_financial_network_links_access_support_management','documented_item','Classificagao: Documento Controlado - Sigilo Empresarial até a data da contratagao; apds,').
et_provenance('c042_2025_et_00113','et_ocs_042_2025',paragraphs([113])).
et_provenance_page('c042_2025_et_00113','et_ocs_042_2025',pages([31])).
et_clause_scope('c042_2025_et_00113','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00114','ET 7.1.0','>| BNDES ostensivo').
clause_of('c042_2025_et_00114','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',114,'>| BNDES ostensivo').
et_source_item('et_ocs_042_2025',114,'pagina_31').
et_source_location('et_ocs_042_2025',114,pages([31])).
et_specification('et_ocs_042_2025',114,'dedicated_financial_network_links_access_support_management','documented_item','>| BNDES ostensivo').
et_provenance('c042_2025_et_00114','et_ocs_042_2025',paragraphs([114])).
et_provenance_page('c042_2025_et_00114','et_ocs_042_2025',pages([31])).
et_clause_scope('c042_2025_et_00114','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00115','ET 7.1.0','Restrigao de Acesso: Empresas do Sistema BNDES').
clause_of('c042_2025_et_00115','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',115,'Restrigao de Acesso: Empresas do Sistema BNDES').
et_source_item('et_ocs_042_2025',115,'pagina_31').
et_source_location('et_ocs_042_2025',115,pages([31])).
et_specification('et_ocs_042_2025',115,'dedicated_financial_network_links_access_support_management','documented_item','Restrigao de Acesso: Empresas do Sistema BNDES').
et_provenance('c042_2025_et_00115','et_ocs_042_2025',paragraphs([115])).
et_provenance_page('c042_2025_et_00115','et_ocs_042_2025',pages([31])).
et_clause_scope('c042_2025_et_00115','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00116','ET 7.1.0','eventuais ajustes (descontos) em fungao do nao cumprimento dos Niveis Minimos de Servigo estabelecidos no item 5 destas especificagédes, a saber:').
clause_of('c042_2025_et_00116','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',116,'eventuais ajustes (descontos) em fungao do nao cumprimento dos Niveis Minimos de Servigo estabelecidos no item 5 destas especificagédes, a saber:').
et_source_item('et_ocs_042_2025',116,'pagina_31').
et_source_location('et_ocs_042_2025',116,pages([31])).
et_specification('et_ocs_042_2025',116,'dedicated_financial_network_links_access_support_management','documented_item','eventuais ajustes (descontos) em fungao do nao cumprimento dos Niveis Minimos de Servigo estabelecidos no item 5 destas especificagédes, a saber:').
et_provenance('c042_2025_et_00116','et_ocs_042_2025',paragraphs([116])).
et_provenance_page('c042_2025_et_00116','et_ocs_042_2025',pages([31])).
et_clause_scope('c042_2025_et_00116','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00117','ET 7.1.1','7.1.1. Acesso e suporte e gerenciamento: 0 pagamento sera efetuado em parcelas mensais, no més subsequente a prestagao do servigo;').
clause_of('c042_2025_et_00117','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',117,'7.1.1. Acesso e suporte e gerenciamento: 0 pagamento sera efetuado em parcelas mensais, no més subsequente a prestagao do servigo;').
et_source_item('et_ocs_042_2025',117,'7.1.1').
et_source_location('et_ocs_042_2025',117,pages([31])).
et_specification('et_ocs_042_2025',117,'dedicated_financial_network_links_access_support_management','documented_item','7.1.1. Acesso e suporte e gerenciamento: 0 pagamento sera efetuado em parcelas mensais, no més subsequente a prestagao do servigo;').
et_provenance('c042_2025_et_00117','et_ocs_042_2025',paragraphs([117])).
et_provenance_page('c042_2025_et_00117','et_ocs_042_2025',pages([31])).
et_clause_scope('c042_2025_et_00117','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00118','ET 7.1.2','7.1.2. Remanejamento: 0 pagamento sera efetuado ao término da efetiva prestacao do servicgo, previamente solicitado pelo BNDES.').
clause_of('c042_2025_et_00118','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',118,'7.1.2. Remanejamento: 0 pagamento sera efetuado ao término da efetiva prestacao do servicgo, previamente solicitado pelo BNDES.').
et_source_item('et_ocs_042_2025',118,'7.1.2').
et_source_location('et_ocs_042_2025',118,pages([31])).
et_specification('et_ocs_042_2025',118,'dedicated_financial_network_links_access_support_management','documented_item','7.1.2. Remanejamento: 0 pagamento sera efetuado ao término da efetiva prestacao do servicgo, previamente solicitado pelo BNDES.').
et_provenance('c042_2025_et_00118','et_ocs_042_2025',paragraphs([118])).
et_provenance_page('c042_2025_et_00118','et_ocs_042_2025',pages([31])).
et_clause_scope('c042_2025_et_00118','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00119','ET 7.2','7.2.A data base para o pagamento das faturas mensais sera definida pelo BNDES, sendo o valor do primeiro més cobrado proporcionalmente ao tempo utilizado para o servico.').
clause_of('c042_2025_et_00119','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',119,'7.2.A data base para o pagamento das faturas mensais sera definida pelo BNDES, sendo o valor do primeiro més cobrado proporcionalmente ao tempo utilizado para o servico.').
et_source_item('et_ocs_042_2025',119,'7.2').
et_source_location('et_ocs_042_2025',119,pages([31])).
et_specification('et_ocs_042_2025',119,'dedicated_financial_network_links_access_support_management','documented_item','7.2.A data base para o pagamento das faturas mensais sera definida pelo BNDES, sendo o valor do primeiro més cobrado proporcionalmente ao tempo utilizado para o servico.').
et_provenance('c042_2025_et_00119','et_ocs_042_2025',paragraphs([119])).
et_provenance_page('c042_2025_et_00119','et_ocs_042_2025',pages([31])).
et_clause_scope('c042_2025_et_00119','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00120','ET 7.3','7.3.Qualquer pagamento somente podera ser realizado mediante atendimento expresso das condigdes de prestagado dos servicos, estipuladas no CONTRATO e€ em seus anexos.').
clause_of('c042_2025_et_00120','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',120,'7.3.Qualquer pagamento somente podera ser realizado mediante atendimento expresso das condigdes de prestagado dos servicos, estipuladas no CONTRATO e€ em seus anexos.').
et_source_item('et_ocs_042_2025',120,'7.3').
et_source_location('et_ocs_042_2025',120,pages([31])).
et_specification('et_ocs_042_2025',120,'dedicated_financial_network_links_access_support_management','documented_item','7.3.Qualquer pagamento somente podera ser realizado mediante atendimento expresso das condigdes de prestagado dos servicos, estipuladas no CONTRATO e€ em seus anexos.').
et_provenance('c042_2025_et_00120','et_ocs_042_2025',paragraphs([120])).
et_provenance_page('c042_2025_et_00120','et_ocs_042_2025',pages([31])).
et_clause_scope('c042_2025_et_00120','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00121','ET 7.4','7.4. Para toda efetivagao de pagamento, a CONTRATADA devera apresentar a via original do documento fiscal, quando emitido em papel, ao Protocolo do Edificio de Servigos do BNDES no Rio de Janeiro — EDSERv, localizado na Avenida Republica do Chile n° 100, Térreo, Centro, Rio de Janeiro, CEP 20031-917, no periodo compreendido entre 10:00 e 18:00 horas, ou encaminhar o documento fiscal, quando emitido eletronicamente, a caixa de e-mail nfe@bndes.gov.br. O documento fiscal devera ser apresentado com antecedéncia minima de 10 (dez) dias Uteis contados da data de seu vencimento e conter sempre o numero do CONTRATO.').
clause_of('c042_2025_et_00121','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',121,'7.4. Para toda efetivagao de pagamento, a CONTRATADA devera apresentar a via original do documento fiscal, quando emitido em papel, ao Protocolo do Edificio de Servigos do BNDES no Rio de Janeiro — EDSERv, localizado na Avenida Republica do Chile n° 100, Térreo, Centro, Rio de Janeiro, CEP 20031-917, no periodo compreendido entre 10:00 e 18:00 horas, ou encaminhar o documento fiscal, quando emitido eletronicamente, a caixa de e-mail nfe@bndes.gov.br. O documento fiscal devera ser apresentado com antecedéncia minima de 10 (dez) dias Uteis contados da data de seu vencimento e conter sempre o numero do CONTRATO.').
et_source_item('et_ocs_042_2025',121,'7.4').
et_source_location('et_ocs_042_2025',121,pages([31])).
et_specification('et_ocs_042_2025',121,'dedicated_financial_network_links_access_support_management','documented_item','7.4. Para toda efetivagao de pagamento, a CONTRATADA devera apresentar a via original do documento fiscal, quando emitido em papel, ao Protocolo do Edificio de Servigos do BNDES no Rio de Janeiro — EDSERv, localizado na Avenida Republica do Chile n° 100, Térreo, Centro, Rio de Janeiro, CEP 20031-917, no periodo compreendido entre 10:00 e 18:00 horas, ou encaminhar o documento fiscal, quando emitido eletronicamente, a caixa de e-mail nfe@bndes.gov.br. O documento fiscal devera ser apresentado com antecedéncia minima de 10 (dez) dias Uteis contados da data de seu vencimento e conter sempre o numero do CONTRATO.').
et_provenance('c042_2025_et_00121','et_ocs_042_2025',paragraphs([121])).
et_provenance_page('c042_2025_et_00121','et_ocs_042_2025',pages([31])).
et_clause_scope('c042_2025_et_00121','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00122','ET 7.5','7.5.As faturas serao analisadas pelo Gestor do CONTRATO ou por membros da Equipe Técnica do BNDES, sob sua supervisao, cabendo a CONTRATADA, caso sejam encontradas divergéncias, emitir novas faturas com o valor correto ou comprovar a corregao dos valores contestados pelo BNDES dentro do més de competéncia do faturamento.').
clause_of('c042_2025_et_00122','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',122,'7.5.As faturas serao analisadas pelo Gestor do CONTRATO ou por membros da Equipe Técnica do BNDES, sob sua supervisao, cabendo a CONTRATADA, caso sejam encontradas divergéncias, emitir novas faturas com o valor correto ou comprovar a corregao dos valores contestados pelo BNDES dentro do més de competéncia do faturamento.').
et_source_item('et_ocs_042_2025',122,'7.5').
et_source_location('et_ocs_042_2025',122,pages([31])).
et_specification('et_ocs_042_2025',122,'dedicated_financial_network_links_access_support_management','documented_item','7.5.As faturas serao analisadas pelo Gestor do CONTRATO ou por membros da Equipe Técnica do BNDES, sob sua supervisao, cabendo a CONTRATADA, caso sejam encontradas divergéncias, emitir novas faturas com o valor correto ou comprovar a corregao dos valores contestados pelo BNDES dentro do més de competéncia do faturamento.').
et_provenance('c042_2025_et_00122','et_ocs_042_2025',paragraphs([122])).
et_provenance_page('c042_2025_et_00122','et_ocs_042_2025',pages([31])).
et_clause_scope('c042_2025_et_00122','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00123','ET 7.6','7.6.No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias Uteis, ou ainda as em que, nos casos de serem contestadas pelo BNDES, seja comprovada a corregao dos valores, sera facultado a CONTRATADA emitir novo documento de cobranga, dentro do més de competéncia do faturamento, com nova data para pagamento, respeitando 0 prazo minimo de 10 (dez) dias Uteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
clause_of('c042_2025_et_00123','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',123,'7.6.No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias Uteis, ou ainda as em que, nos casos de serem contestadas pelo BNDES, seja comprovada a corregao dos valores, sera facultado a CONTRATADA emitir novo documento de cobranga, dentro do més de competéncia do faturamento, com nova data para pagamento, respeitando 0 prazo minimo de 10 (dez) dias Uteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
et_source_item('et_ocs_042_2025',123,'7.6').
et_source_location('et_ocs_042_2025',123,pages([31])).
et_specification('et_ocs_042_2025',123,'dedicated_financial_network_links_access_support_management','documented_item','7.6.No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias Uteis, ou ainda as em que, nos casos de serem contestadas pelo BNDES, seja comprovada a corregao dos valores, sera facultado a CONTRATADA emitir novo documento de cobranga, dentro do més de competéncia do faturamento, com nova data para pagamento, respeitando 0 prazo minimo de 10 (dez) dias Uteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
et_provenance('c042_2025_et_00123','et_ocs_042_2025',paragraphs([123])).
et_provenance_page('c042_2025_et_00123','et_ocs_042_2025',pages([31])).
et_clause_scope('c042_2025_et_00123','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00124','ET 7.7','7.7. Havendo erro na nota fiscal/fatura ou circunstancia que impeg¢a a liquidagao da despesa, aquela sera devolvida a CONTRATADA e o pagamento ficara pendente até que a mesma providencie as medidas saneadoras. Nesta hipdtese, o prazo para pagamento iniciar-se-a apds a regularizagao da situagao ou reapresentagao do documento fiscal, nado acarretando qualquer énus para').
clause_of('c042_2025_et_00124','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',124,'7.7. Havendo erro na nota fiscal/fatura ou circunstancia que impeg¢a a liquidagao da despesa, aquela sera devolvida a CONTRATADA e o pagamento ficara pendente até que a mesma providencie as medidas saneadoras. Nesta hipdtese, o prazo para pagamento iniciar-se-a apds a regularizagao da situagao ou reapresentagao do documento fiscal, nado acarretando qualquer énus para').
et_source_item('et_ocs_042_2025',124,'7.7').
et_source_location('et_ocs_042_2025',124,pages([31])).
et_specification('et_ocs_042_2025',124,'dedicated_financial_network_links_access_support_management','documented_item','7.7. Havendo erro na nota fiscal/fatura ou circunstancia que impeg¢a a liquidagao da despesa, aquela sera devolvida a CONTRATADA e o pagamento ficara pendente até que a mesma providencie as medidas saneadoras. Nesta hipdtese, o prazo para pagamento iniciar-se-a apds a regularizagao da situagao ou reapresentagao do documento fiscal, nado acarretando qualquer énus para').
et_provenance('c042_2025_et_00124','et_ocs_042_2025',paragraphs([124])).
et_provenance_page('c042_2025_et_00124','et_ocs_042_2025',pages([31])).
et_clause_scope('c042_2025_et_00124','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00125','ET 7.7','Classificagao: Documento Controlado - Sigilo Empresarial até a data da contratagao; apds,').
clause_of('c042_2025_et_00125','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',125,'Classificagao: Documento Controlado - Sigilo Empresarial até a data da contratagao; apds,').
et_source_item('et_ocs_042_2025',125,'pagina_32').
et_source_location('et_ocs_042_2025',125,pages([32])).
et_specification('et_ocs_042_2025',125,'dedicated_financial_network_links_access_support_management','documented_item','Classificagao: Documento Controlado - Sigilo Empresarial até a data da contratagao; apds,').
et_provenance('c042_2025_et_00125','et_ocs_042_2025',paragraphs([125])).
et_provenance_page('c042_2025_et_00125','et_ocs_042_2025',pages([32])).
et_clause_scope('c042_2025_et_00125','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00126','ET 7.7','>| BNDES ostensivo').
clause_of('c042_2025_et_00126','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',126,'>| BNDES ostensivo').
et_source_item('et_ocs_042_2025',126,'pagina_32').
et_source_location('et_ocs_042_2025',126,pages([32])).
et_specification('et_ocs_042_2025',126,'dedicated_financial_network_links_access_support_management','documented_item','>| BNDES ostensivo').
et_provenance('c042_2025_et_00126','et_ocs_042_2025',paragraphs([126])).
et_provenance_page('c042_2025_et_00126','et_ocs_042_2025',pages([32])).
et_clause_scope('c042_2025_et_00126','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00127','ET 7.7','Restrigao de Acesso: Empresas do Sistema BNDES').
clause_of('c042_2025_et_00127','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',127,'Restrigao de Acesso: Empresas do Sistema BNDES').
et_source_item('et_ocs_042_2025',127,'pagina_32').
et_source_location('et_ocs_042_2025',127,pages([32])).
et_specification('et_ocs_042_2025',127,'dedicated_financial_network_links_access_support_management','documented_item','Restrigao de Acesso: Empresas do Sistema BNDES').
et_provenance('c042_2025_et_00127','et_ocs_042_2025',paragraphs([127])).
et_provenance_page('c042_2025_et_00127','et_ocs_042_2025',pages([32])).
et_clause_scope('c042_2025_et_00127','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00128','ET 7.7','o BNDES.').
clause_of('c042_2025_et_00128','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',128,'o BNDES.').
et_source_item('et_ocs_042_2025',128,'pagina_32').
et_source_location('et_ocs_042_2025',128,pages([32])).
et_specification('et_ocs_042_2025',128,'dedicated_financial_network_links_access_support_management','documented_item','o BNDES.').
et_provenance('c042_2025_et_00128','et_ocs_042_2025',paragraphs([128])).
et_provenance_page('c042_2025_et_00128','et_ocs_042_2025',pages([32])).
et_clause_scope('c042_2025_et_00128','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00129','ET 8','8. Penalidades').
clause_of('c042_2025_et_00129','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',129,'8. Penalidades').
et_source_item('et_ocs_042_2025',129,'8').
et_source_location('et_ocs_042_2025',129,pages([32])).
et_specification('et_ocs_042_2025',129,'dedicated_financial_network_links_access_support_management','documented_item','8. Penalidades').
et_provenance('c042_2025_et_00129','et_ocs_042_2025',paragraphs([129])).
et_provenance_page('c042_2025_et_00129','et_ocs_042_2025',pages([32])).
et_clause_scope('c042_2025_et_00129','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00130','ET 8.1','8.1.Em caso de descumprimento parcial ou total do CONTRATO, a CONTRATADA ficara sujeita as seguintes penalidades, garantida a prévia defesa no prazo de 5 (cinco) dias Uteis contados da notificagao do BNDES:').
clause_of('c042_2025_et_00130','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',130,'8.1.Em caso de descumprimento parcial ou total do CONTRATO, a CONTRATADA ficara sujeita as seguintes penalidades, garantida a prévia defesa no prazo de 5 (cinco) dias Uteis contados da notificagao do BNDES:').
et_source_item('et_ocs_042_2025',130,'8.1').
et_source_location('et_ocs_042_2025',130,pages([32])).
et_specification('et_ocs_042_2025',130,'dedicated_financial_network_links_access_support_management','documented_item','8.1.Em caso de descumprimento parcial ou total do CONTRATO, a CONTRATADA ficara sujeita as seguintes penalidades, garantida a prévia defesa no prazo de 5 (cinco) dias Uteis contados da notificagao do BNDES:').
et_provenance('c042_2025_et_00130','et_ocs_042_2025',paragraphs([130])).
et_provenance_page('c042_2025_et_00130','et_ocs_042_2025',pages([32])).
et_clause_scope('c042_2025_et_00130','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00131','ET 8.1.1','8.1.1. Adverténcia;').
clause_of('c042_2025_et_00131','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',131,'8.1.1. Adverténcia;').
et_source_item('et_ocs_042_2025',131,'8.1.1').
et_source_location('et_ocs_042_2025',131,pages([32])).
et_specification('et_ocs_042_2025',131,'dedicated_financial_network_links_access_support_management','documented_item','8.1.1. Adverténcia;').
et_provenance('c042_2025_et_00131','et_ocs_042_2025',paragraphs([131])).
et_provenance_page('c042_2025_et_00131','et_ocs_042_2025',pages([32])).
et_clause_scope('c042_2025_et_00131','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00132','ET 8.1.2','8.1.2. Multa de até 0,5% (zero virgula cinco por cento), por dia de indisponibilidade do servigo conforme previsto no item 5.5, calculada sobre o valor mensal do servigo de acesso e limitada a 10% (dez por cento) do valor global do CONTRATO, no caso de serem excedidos os limites previstos no item 6.5, na hipdtese de descumprimento do item').
clause_of('c042_2025_et_00132','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',132,'8.1.2. Multa de até 0,5% (zero virgula cinco por cento), por dia de indisponibilidade do servigo conforme previsto no item 5.5, calculada sobre o valor mensal do servigo de acesso e limitada a 10% (dez por cento) do valor global do CONTRATO, no caso de serem excedidos os limites previstos no item 6.5, na hipdtese de descumprimento do item').
et_source_item('et_ocs_042_2025',132,'8.1.2').
et_source_location('et_ocs_042_2025',132,pages([32])).
et_specification('et_ocs_042_2025',132,'dedicated_financial_network_links_access_support_management','documented_item','8.1.2. Multa de até 0,5% (zero virgula cinco por cento), por dia de indisponibilidade do servigo conforme previsto no item 5.5, calculada sobre o valor mensal do servigo de acesso e limitada a 10% (dez por cento) do valor global do CONTRATO, no caso de serem excedidos os limites previstos no item 6.5, na hipdtese de descumprimento do item').
et_provenance('c042_2025_et_00132','et_ocs_042_2025',paragraphs([132])).
et_provenance_page('c042_2025_et_00132','et_ocs_042_2025',pages([32])).
et_clause_scope('c042_2025_et_00132','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00133','ET 5.3.2','5.3.2;').
clause_of('c042_2025_et_00133','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',133,'5.3.2;').
et_source_item('et_ocs_042_2025',133,'5.3.2').
et_source_location('et_ocs_042_2025',133,pages([32])).
et_specification('et_ocs_042_2025',133,'dedicated_financial_network_links_access_support_management','documented_item','5.3.2;').
et_provenance('c042_2025_et_00133','et_ocs_042_2025',paragraphs([133])).
et_provenance_page('c042_2025_et_00133','et_ocs_042_2025',pages([32])).
et_clause_scope('c042_2025_et_00133','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00134','ET 8.1.3','8.1.3. Multa de até 0,5% (zero virgula cinco por cento), por dia de atraso referente ao servico de remanejamento, calculada sobre o valor unitario do referido servico e limitada a 10% (dez por cento) do valor global do CONTRATO, na hipotese de descumprimento do item 2.1.4.;').
clause_of('c042_2025_et_00134','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',134,'8.1.3. Multa de até 0,5% (zero virgula cinco por cento), por dia de atraso referente ao servico de remanejamento, calculada sobre o valor unitario do referido servico e limitada a 10% (dez por cento) do valor global do CONTRATO, na hipotese de descumprimento do item 2.1.4.;').
et_source_item('et_ocs_042_2025',134,'8.1.3').
et_source_location('et_ocs_042_2025',134,pages([32])).
et_specification('et_ocs_042_2025',134,'dedicated_financial_network_links_access_support_management','documented_item','8.1.3. Multa de até 0,5% (zero virgula cinco por cento), por dia de atraso referente ao servico de remanejamento, calculada sobre o valor unitario do referido servico e limitada a 10% (dez por cento) do valor global do CONTRATO, na hipotese de descumprimento do item 2.1.4.;').
et_provenance('c042_2025_et_00134','et_ocs_042_2025',paragraphs([134])).
et_provenance_page('c042_2025_et_00134','et_ocs_042_2025',pages([32])).
et_clause_scope('c042_2025_et_00134','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00135','ET 8.1.4','8.1.4. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infragao, incidente sobre o valor total do CONTRATO, para o descumprimento de outras obrigagdes contratuais, que nao estejam previstas nos itens 8.1.2 e 8.1.3, inclusive para o descumprimento dos itens 5.3.1,5.6e5.7;e').
clause_of('c042_2025_et_00135','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',135,'8.1.4. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infragao, incidente sobre o valor total do CONTRATO, para o descumprimento de outras obrigagdes contratuais, que nao estejam previstas nos itens 8.1.2 e 8.1.3, inclusive para o descumprimento dos itens 5.3.1,5.6e5.7;e').
et_source_item('et_ocs_042_2025',135,'8.1.4').
et_source_location('et_ocs_042_2025',135,pages([32])).
et_specification('et_ocs_042_2025',135,'dedicated_financial_network_links_access_support_management','documented_item','8.1.4. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infragao, incidente sobre o valor total do CONTRATO, para o descumprimento de outras obrigagdes contratuais, que nao estejam previstas nos itens 8.1.2 e 8.1.3, inclusive para o descumprimento dos itens 5.3.1,5.6e5.7;e').
et_provenance('c042_2025_et_00135','et_ocs_042_2025',paragraphs([135])).
et_provenance_page('c042_2025_et_00135','et_ocs_042_2025',pages([32])).
et_clause_scope('c042_2025_et_00135','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00136','ET 8.1.5','8.1.5. Suspensao do direito de licitar e contratar com o BNDES pelo prazo de até 2 (dois) anos.').
clause_of('c042_2025_et_00136','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',136,'8.1.5. Suspensao do direito de licitar e contratar com o BNDES pelo prazo de até 2 (dois) anos.').
et_source_item('et_ocs_042_2025',136,'8.1.5').
et_source_location('et_ocs_042_2025',136,pages([32])).
et_specification('et_ocs_042_2025',136,'dedicated_financial_network_links_access_support_management','documented_item','8.1.5. Suspensao do direito de licitar e contratar com o BNDES pelo prazo de até 2 (dois) anos.').
et_provenance('c042_2025_et_00136','et_ocs_042_2025',paragraphs([136])).
et_provenance_page('c042_2025_et_00136','et_ocs_042_2025',pages([32])).
et_clause_scope('c042_2025_et_00136','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00137','ET 8.2','8.2.Em qualquer hipdtese de aplicagao de penalidades serao assegurados a CONTRATADA o contraditério e a ampla defesa.').
clause_of('c042_2025_et_00137','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',137,'8.2.Em qualquer hipdtese de aplicagao de penalidades serao assegurados a CONTRATADA o contraditério e a ampla defesa.').
et_source_item('et_ocs_042_2025',137,'8.2').
et_source_location('et_ocs_042_2025',137,pages([32])).
et_specification('et_ocs_042_2025',137,'dedicated_financial_network_links_access_support_management','documented_item','8.2.Em qualquer hipdtese de aplicagao de penalidades serao assegurados a CONTRATADA o contraditério e a ampla defesa.').
et_provenance('c042_2025_et_00137','et_ocs_042_2025',paragraphs([137])).
et_provenance_page('c042_2025_et_00137','et_ocs_042_2025',pages([32])).
et_clause_scope('c042_2025_et_00137','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00138','ET 8.3.0','8.3.0 total das multas aplicadas nao podera exceder a 10% (dez por cento) do valor global do CONTRATO.').
clause_of('c042_2025_et_00138','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',138,'8.3.0 total das multas aplicadas nao podera exceder a 10% (dez por cento) do valor global do CONTRATO.').
et_source_item('et_ocs_042_2025',138,'8.3.0').
et_source_location('et_ocs_042_2025',138,pages([32])).
et_specification('et_ocs_042_2025',138,'dedicated_financial_network_links_access_support_management','documented_item','8.3.0 total das multas aplicadas nao podera exceder a 10% (dez por cento) do valor global do CONTRATO.').
et_provenance('c042_2025_et_00138','et_ocs_042_2025',paragraphs([138])).
et_provenance_page('c042_2025_et_00138','et_ocs_042_2025',pages([32])).
et_clause_scope('c042_2025_et_00138','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00139','ET 9','9. Obrigacdes da CONTRATADA').
clause_of('c042_2025_et_00139','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',139,'9. Obrigacdes da CONTRATADA').
et_source_item('et_ocs_042_2025',139,'9').
et_source_location('et_ocs_042_2025',139,pages([32])).
et_specification('et_ocs_042_2025',139,'dedicated_financial_network_links_access_support_management','documented_item','9. Obrigacdes da CONTRATADA').
et_provenance('c042_2025_et_00139','et_ocs_042_2025',paragraphs([139])).
et_provenance_page('c042_2025_et_00139','et_ocs_042_2025',pages([32])).
et_clause_scope('c042_2025_et_00139','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00140','ET 9.1','9.1.Além de outras obrigagdes estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei n° 13.303/2016, ou que entrarem em vigor, constituem obrigagdes da CONTRATADA:').
clause_of('c042_2025_et_00140','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',140,'9.1.Além de outras obrigagdes estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei n° 13.303/2016, ou que entrarem em vigor, constituem obrigagdes da CONTRATADA:').
et_source_item('et_ocs_042_2025',140,'9.1').
et_source_location('et_ocs_042_2025',140,pages([32])).
et_specification('et_ocs_042_2025',140,'dedicated_financial_network_links_access_support_management','documented_item','9.1.Além de outras obrigagdes estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei n° 13.303/2016, ou que entrarem em vigor, constituem obrigagdes da CONTRATADA:').
et_provenance('c042_2025_et_00140','et_ocs_042_2025',paragraphs([140])).
et_provenance_page('c042_2025_et_00140','et_ocs_042_2025',pages([32])).
et_clause_scope('c042_2025_et_00140','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00141','ET 9.2','9.2.Manter durante a vigéncia deste CONTRATO todas as condigdes de habilitagao exigidas quando da contratagao, comprovando-as sempre que solicitado pelo BNDES;').
clause_of('c042_2025_et_00141','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',141,'9.2.Manter durante a vigéncia deste CONTRATO todas as condigdes de habilitagao exigidas quando da contratagao, comprovando-as sempre que solicitado pelo BNDES;').
et_source_item('et_ocs_042_2025',141,'9.2').
et_source_location('et_ocs_042_2025',141,pages([32])).
et_specification('et_ocs_042_2025',141,'dedicated_financial_network_links_access_support_management','documented_item','9.2.Manter durante a vigéncia deste CONTRATO todas as condigdes de habilitagao exigidas quando da contratagao, comprovando-as sempre que solicitado pelo BNDES;').
et_provenance('c042_2025_et_00141','et_ocs_042_2025',paragraphs([141])).
et_provenance_page('c042_2025_et_00141','et_ocs_042_2025',pages([32])).
et_clause_scope('c042_2025_et_00141','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00142','ET 9.3','9.3. Comunicar a imposigao de penalidade que acarrete o impedimento de contratar').
clause_of('c042_2025_et_00142','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',142,'9.3. Comunicar a imposigao de penalidade que acarrete o impedimento de contratar').
et_source_item('et_ocs_042_2025',142,'9.3').
et_source_location('et_ocs_042_2025',142,pages([32])).
et_specification('et_ocs_042_2025',142,'dedicated_financial_network_links_access_support_management','documented_item','9.3. Comunicar a imposigao de penalidade que acarrete o impedimento de contratar').
et_provenance('c042_2025_et_00142','et_ocs_042_2025',paragraphs([142])).
et_provenance_page('c042_2025_et_00142','et_ocs_042_2025',pages([32])).
et_clause_scope('c042_2025_et_00142','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00143','ET 9.3','Classificagao: Documento Controlado - Sigilo Empresarial até a data da contratagao; apds,').
clause_of('c042_2025_et_00143','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',143,'Classificagao: Documento Controlado - Sigilo Empresarial até a data da contratagao; apds,').
et_source_item('et_ocs_042_2025',143,'pagina_33').
et_source_location('et_ocs_042_2025',143,pages([33])).
et_specification('et_ocs_042_2025',143,'dedicated_financial_network_links_access_support_management','documented_item','Classificagao: Documento Controlado - Sigilo Empresarial até a data da contratagao; apds,').
et_provenance('c042_2025_et_00143','et_ocs_042_2025',paragraphs([143])).
et_provenance_page('c042_2025_et_00143','et_ocs_042_2025',pages([33])).
et_clause_scope('c042_2025_et_00143','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00144','ET 9.3','>| BNDES ostensivo').
clause_of('c042_2025_et_00144','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',144,'>| BNDES ostensivo').
et_source_item('et_ocs_042_2025',144,'pagina_33').
et_source_location('et_ocs_042_2025',144,pages([33])).
et_specification('et_ocs_042_2025',144,'dedicated_financial_network_links_access_support_management','documented_item','>| BNDES ostensivo').
et_provenance('c042_2025_et_00144','et_ocs_042_2025',paragraphs([144])).
et_provenance_page('c042_2025_et_00144','et_ocs_042_2025',pages([33])).
et_clause_scope('c042_2025_et_00144','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00145','ET 9.3','Restrigao de Acesso: Empresas do Sistema BNDES').
clause_of('c042_2025_et_00145','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',145,'Restrigao de Acesso: Empresas do Sistema BNDES').
et_source_item('et_ocs_042_2025',145,'pagina_33').
et_source_location('et_ocs_042_2025',145,pages([33])).
et_specification('et_ocs_042_2025',145,'dedicated_financial_network_links_access_support_management','documented_item','Restrigao de Acesso: Empresas do Sistema BNDES').
et_provenance('c042_2025_et_00145','et_ocs_042_2025',paragraphs([145])).
et_provenance_page('c042_2025_et_00145','et_ocs_042_2025',pages([33])).
et_clause_scope('c042_2025_et_00145','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00146','ET 9.3','com o BNDES, bem como a eventual perda dos pressupostos para a inexigibilidade de licitagao;').
clause_of('c042_2025_et_00146','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',146,'com o BNDES, bem como a eventual perda dos pressupostos para a inexigibilidade de licitagao;').
et_source_item('et_ocs_042_2025',146,'pagina_33').
et_source_location('et_ocs_042_2025',146,pages([33])).
et_specification('et_ocs_042_2025',146,'dedicated_financial_network_links_access_support_management','documented_item','com o BNDES, bem como a eventual perda dos pressupostos para a inexigibilidade de licitagao;').
et_provenance('c042_2025_et_00146','et_ocs_042_2025',paragraphs([146])).
et_provenance_page('c042_2025_et_00146','et_ocs_042_2025',pages([33])).
et_clause_scope('c042_2025_et_00146','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00147','ET 9.4','9.4. Reparar, corrigir, remover, reconstruir ou substituir, As suas expensas, no total ou em parte, o objeto do CONTRATO em aque se verificarem vicios, defeitos ou incorregdes decorrentes da execugao;').
clause_of('c042_2025_et_00147','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',147,'9.4. Reparar, corrigir, remover, reconstruir ou substituir, As suas expensas, no total ou em parte, o objeto do CONTRATO em aque se verificarem vicios, defeitos ou incorregdes decorrentes da execugao;').
et_source_item('et_ocs_042_2025',147,'9.4').
et_source_location('et_ocs_042_2025',147,pages([33])).
et_specification('et_ocs_042_2025',147,'dedicated_financial_network_links_access_support_management','documented_item','9.4. Reparar, corrigir, remover, reconstruir ou substituir, As suas expensas, no total ou em parte, o objeto do CONTRATO em aque se verificarem vicios, defeitos ou incorregdes decorrentes da execugao;').
et_provenance('c042_2025_et_00147','et_ocs_042_2025',paragraphs([147])).
et_provenance_page('c042_2025_et_00147','et_ocs_042_2025',pages([33])).
et_clause_scope('c042_2025_et_00147','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00148','ET 9.5','9.5. Reparar todos os danos e prejuizos causados ao BNDES, decorrentes de sua culpa ou dolo, nao restando excluida ou reduzida esta responsabilidade pela presenga de fiscalizagao ou pelo acompanhamento da execugao por parte do Gestor do CONTRATO;').
clause_of('c042_2025_et_00148','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',148,'9.5. Reparar todos os danos e prejuizos causados ao BNDES, decorrentes de sua culpa ou dolo, nao restando excluida ou reduzida esta responsabilidade pela presenga de fiscalizagao ou pelo acompanhamento da execugao por parte do Gestor do CONTRATO;').
et_source_item('et_ocs_042_2025',148,'9.5').
et_source_location('et_ocs_042_2025',148,pages([33])).
et_specification('et_ocs_042_2025',148,'dedicated_financial_network_links_access_support_management','documented_item','9.5. Reparar todos os danos e prejuizos causados ao BNDES, decorrentes de sua culpa ou dolo, nao restando excluida ou reduzida esta responsabilidade pela presenga de fiscalizagao ou pelo acompanhamento da execugao por parte do Gestor do CONTRATO;').
et_provenance('c042_2025_et_00148','et_ocs_042_2025',paragraphs([148])).
et_provenance_page('c042_2025_et_00148','et_ocs_042_2025',pages([33])).
et_clause_scope('c042_2025_et_00148','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00149','ET 9.6','9.6. Pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste CONTRATO, podendo o BNDES, a qualquer momento, exigir da CONTRATADA a comprovagao de sua regularidade;').
clause_of('c042_2025_et_00149','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',149,'9.6. Pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste CONTRATO, podendo o BNDES, a qualquer momento, exigir da CONTRATADA a comprovagao de sua regularidade;').
et_source_item('et_ocs_042_2025',149,'9.6').
et_source_location('et_ocs_042_2025',149,pages([33])).
et_specification('et_ocs_042_2025',149,'dedicated_financial_network_links_access_support_management','documented_item','9.6. Pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste CONTRATO, podendo o BNDES, a qualquer momento, exigir da CONTRATADA a comprovagao de sua regularidade;').
et_provenance('c042_2025_et_00149','et_ocs_042_2025',paragraphs([149])).
et_provenance_page('c042_2025_et_00149','et_ocs_042_2025',pages([33])).
et_clause_scope('c042_2025_et_00149','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00150','ET 9.7','9.7.Permitir vistorias e acompanhamento da execugao do objeto pelo Gestor do CONTRATO;').
clause_of('c042_2025_et_00150','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',150,'9.7.Permitir vistorias e acompanhamento da execugao do objeto pelo Gestor do CONTRATO;').
et_source_item('et_ocs_042_2025',150,'9.7').
et_source_location('et_ocs_042_2025',150,pages([33])).
et_specification('et_ocs_042_2025',150,'dedicated_financial_network_links_access_support_management','documented_item','9.7.Permitir vistorias e acompanhamento da execugao do objeto pelo Gestor do CONTRATO;').
et_provenance('c042_2025_et_00150','et_ocs_042_2025',paragraphs([150])).
et_provenance_page('c042_2025_et_00150','et_ocs_042_2025',pages([33])).
et_clause_scope('c042_2025_et_00150','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00151','ET 9.8','9.8. Obedecer as instrugdes e aos procedimentos estabelecidos pelo BNDES para a adequada execugao do CONTRATO;').
clause_of('c042_2025_et_00151','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',151,'9.8. Obedecer as instrugdes e aos procedimentos estabelecidos pelo BNDES para a adequada execugao do CONTRATO;').
et_source_item('et_ocs_042_2025',151,'9.8').
et_source_location('et_ocs_042_2025',151,pages([33])).
et_specification('et_ocs_042_2025',151,'dedicated_financial_network_links_access_support_management','documented_item','9.8. Obedecer as instrugdes e aos procedimentos estabelecidos pelo BNDES para a adequada execugao do CONTRATO;').
et_provenance('c042_2025_et_00151','et_ocs_042_2025',paragraphs([151])).
et_provenance_page('c042_2025_et_00151','et_ocs_042_2025',pages([33])).
et_clause_scope('c042_2025_et_00151','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00152','ET 9.9','9.9. Designar 1 (um) preposto como responsavel pelo CONTRATO firmado com o BNDES, para participar de eventuais reunides e ser o interlocutor da CONTRATADA, zelando pelo fiel cumprimento das obrigagées previstas neste Instrumento;').
clause_of('c042_2025_et_00152','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',152,'9.9. Designar 1 (um) preposto como responsavel pelo CONTRATO firmado com o BNDES, para participar de eventuais reunides e ser o interlocutor da CONTRATADA, zelando pelo fiel cumprimento das obrigagées previstas neste Instrumento;').
et_source_item('et_ocs_042_2025',152,'9.9').
et_source_location('et_ocs_042_2025',152,pages([33])).
et_specification('et_ocs_042_2025',152,'dedicated_financial_network_links_access_support_management','documented_item','9.9. Designar 1 (um) preposto como responsavel pelo CONTRATO firmado com o BNDES, para participar de eventuais reunides e ser o interlocutor da CONTRATADA, zelando pelo fiel cumprimento das obrigagées previstas neste Instrumento;').
et_provenance('c042_2025_et_00152','et_ocs_042_2025',paragraphs([152])).
et_provenance_page('c042_2025_et_00152','et_ocs_042_2025',pages([33])).
et_clause_scope('c042_2025_et_00152','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00153','ET 9.10','9.10. Impedir a participagao, direta ou indireta, de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiarias) na execugao do objeto do presente CONTRATO;').
clause_of('c042_2025_et_00153','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',153,'9.10. Impedir a participagao, direta ou indireta, de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiarias) na execugao do objeto do presente CONTRATO;').
et_source_item('et_ocs_042_2025',153,'9.10').
et_source_location('et_ocs_042_2025',153,pages([33])).
et_specification('et_ocs_042_2025',153,'dedicated_financial_network_links_access_support_management','documented_item','9.10. Impedir a participagao, direta ou indireta, de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiarias) na execugao do objeto do presente CONTRATO;').
et_provenance('c042_2025_et_00153','et_ocs_042_2025',paragraphs([153])).
et_provenance_page('c042_2025_et_00153','et_ocs_042_2025',pages([33])).
et_clause_scope('c042_2025_et_00153','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00154','ET 9.11','9.11. Observar 0 Codigo de Etica do Sistema BNDES vigente ao tempo da contratagao, o qual devera ser consultado por intermédio do sitio eletrénico www.bndes.gov.br ou requisitado ao Gestor do CONTRATO, assegurando- se de que seus representantes legais e que todos os profissionais envolvidos na execugao do objeto pautem seu comportamento e sua atuacao pelos principios nele constantes;').
clause_of('c042_2025_et_00154','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',154,'9.11. Observar 0 Codigo de Etica do Sistema BNDES vigente ao tempo da contratagao, o qual devera ser consultado por intermédio do sitio eletrénico www.bndes.gov.br ou requisitado ao Gestor do CONTRATO, assegurando- se de que seus representantes legais e que todos os profissionais envolvidos na execugao do objeto pautem seu comportamento e sua atuacao pelos principios nele constantes;').
et_source_item('et_ocs_042_2025',154,'9.11').
et_source_location('et_ocs_042_2025',154,pages([33])).
et_specification('et_ocs_042_2025',154,'dedicated_financial_network_links_access_support_management','documented_item','9.11. Observar 0 Codigo de Etica do Sistema BNDES vigente ao tempo da contratagao, o qual devera ser consultado por intermédio do sitio eletrénico www.bndes.gov.br ou requisitado ao Gestor do CONTRATO, assegurando- se de que seus representantes legais e que todos os profissionais envolvidos na execugao do objeto pautem seu comportamento e sua atuacao pelos principios nele constantes;').
et_provenance('c042_2025_et_00154','et_ocs_042_2025',paragraphs([154])).
et_provenance_page('c042_2025_et_00154','et_ocs_042_2025',pages([33])).
et_clause_scope('c042_2025_et_00154','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00155','ET 9.12','9.12. Garantir que 0 objeto do CONTRATO nao infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsavel pelos prejuizos, inclusive honorarios de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusagao da espécie, podendo a CONTRATADA ser instada a intervir no processo ;').
clause_of('c042_2025_et_00155','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',155,'9.12. Garantir que 0 objeto do CONTRATO nao infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsavel pelos prejuizos, inclusive honorarios de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusagao da espécie, podendo a CONTRATADA ser instada a intervir no processo ;').
et_source_item('et_ocs_042_2025',155,'9.12').
et_source_location('et_ocs_042_2025',155,pages([33])).
et_specification('et_ocs_042_2025',155,'dedicated_financial_network_links_access_support_management','documented_item','9.12. Garantir que 0 objeto do CONTRATO nao infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsavel pelos prejuizos, inclusive honorarios de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusagao da espécie, podendo a CONTRATADA ser instada a intervir no processo ;').
et_provenance('c042_2025_et_00155','et_ocs_042_2025',paragraphs([155])).
et_provenance_page('c042_2025_et_00155','et_ocs_042_2025',pages([33])).
et_clause_scope('c042_2025_et_00155','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00156','ET 9.13','9.13. Devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providéncias').
clause_of('c042_2025_et_00156','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',156,'9.13. Devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providéncias').
et_source_item('et_ocs_042_2025',156,'9.13').
et_source_location('et_ocs_042_2025',156,pages([33])).
et_specification('et_ocs_042_2025',156,'dedicated_financial_network_links_access_support_management','documented_item','9.13. Devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providéncias').
et_provenance('c042_2025_et_00156','et_ocs_042_2025',paragraphs([156])).
et_provenance_page('c042_2025_et_00156','et_ocs_042_2025',pages([33])).
et_clause_scope('c042_2025_et_00156','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00157','ET 9.13','Classificagao: Documento Controlado - Sigilo Empresarial até a data da contratagao; apds,').
clause_of('c042_2025_et_00157','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',157,'Classificagao: Documento Controlado - Sigilo Empresarial até a data da contratagao; apds,').
et_source_item('et_ocs_042_2025',157,'pagina_34').
et_source_location('et_ocs_042_2025',157,pages([34])).
et_specification('et_ocs_042_2025',157,'dedicated_financial_network_links_access_support_management','documented_item','Classificagao: Documento Controlado - Sigilo Empresarial até a data da contratagao; apds,').
et_provenance('c042_2025_et_00157','et_ocs_042_2025',paragraphs([157])).
et_provenance_page('c042_2025_et_00157','et_ocs_042_2025',pages([34])).
et_clause_scope('c042_2025_et_00157','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00158','ET 9.13','>| BNDES ostensivo').
clause_of('c042_2025_et_00158','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',158,'>| BNDES ostensivo').
et_source_item('et_ocs_042_2025',158,'pagina_34').
et_source_location('et_ocs_042_2025',158,pages([34])).
et_specification('et_ocs_042_2025',158,'dedicated_financial_network_links_access_support_management','documented_item','>| BNDES ostensivo').
et_provenance('c042_2025_et_00158','et_ocs_042_2025',paragraphs([158])).
et_provenance_page('c042_2025_et_00158','et_ocs_042_2025',pages([34])).
et_clause_scope('c042_2025_et_00158','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00159','ET 9.14','9.14.').
clause_of('c042_2025_et_00159','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',159,'9.14.').
et_source_item('et_ocs_042_2025',159,'9.14').
et_source_location('et_ocs_042_2025',159,pages([34])).
et_specification('et_ocs_042_2025',159,'dedicated_financial_network_links_access_support_management','documented_item','9.14.').
et_provenance('c042_2025_et_00159','et_ocs_042_2025',paragraphs([159])).
et_provenance_page('c042_2025_et_00159','et_ocs_042_2025',pages([34])).
et_clause_scope('c042_2025_et_00159','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00160','ET 9.15','9.15.').
clause_of('c042_2025_et_00160','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',160,'9.15.').
et_source_item('et_ocs_042_2025',160,'9.15').
et_source_location('et_ocs_042_2025',160,pages([34])).
et_specification('et_ocs_042_2025',160,'dedicated_financial_network_links_access_support_management','documented_item','9.15.').
et_provenance('c042_2025_et_00160','et_ocs_042_2025',paragraphs([160])).
et_provenance_page('c042_2025_et_00160','et_ocs_042_2025',pages([34])).
et_clause_scope('c042_2025_et_00160','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00161','ET 9.16','9.16.').
clause_of('c042_2025_et_00161','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',161,'9.16.').
et_source_item('et_ocs_042_2025',161,'9.16').
et_source_location('et_ocs_042_2025',161,pages([34])).
et_specification('et_ocs_042_2025',161,'dedicated_financial_network_links_access_support_management','documented_item','9.16.').
et_provenance('c042_2025_et_00161','et_ocs_042_2025',paragraphs([161])).
et_provenance_page('c042_2025_et_00161','et_ocs_042_2025',pages([34])).
et_clause_scope('c042_2025_et_00161','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00162','ET 9.17','9.17.').
clause_of('c042_2025_et_00162','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',162,'9.17.').
et_source_item('et_ocs_042_2025',162,'9.17').
et_source_location('et_ocs_042_2025',162,pages([34])).
et_specification('et_ocs_042_2025',162,'dedicated_financial_network_links_access_support_management','documented_item','9.17.').
et_provenance('c042_2025_et_00162','et_ocs_042_2025',paragraphs([162])).
et_provenance_page('c042_2025_et_00162','et_ocs_042_2025',pages([34])).
et_clause_scope('c042_2025_et_00162','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00163','ET 9.18','9.18.').
clause_of('c042_2025_et_00163','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',163,'9.18.').
et_source_item('et_ocs_042_2025',163,'9.18').
et_source_location('et_ocs_042_2025',163,pages([34])).
et_specification('et_ocs_042_2025',163,'dedicated_financial_network_links_access_support_management','documented_item','9.18.').
et_provenance('c042_2025_et_00163','et_ocs_042_2025',paragraphs([163])).
et_provenance_page('c042_2025_et_00163','et_ocs_042_2025',pages([34])).
et_clause_scope('c042_2025_et_00163','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00164','ET 9.19','9.19.').
clause_of('c042_2025_et_00164','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',164,'9.19.').
et_source_item('et_ocs_042_2025',164,'9.19').
et_source_location('et_ocs_042_2025',164,pages([34])).
et_specification('et_ocs_042_2025',164,'dedicated_financial_network_links_access_support_management','documented_item','9.19.').
et_provenance('c042_2025_et_00164','et_ocs_042_2025',paragraphs([164])).
et_provenance_page('c042_2025_et_00164','et_ocs_042_2025',pages([34])).
et_clause_scope('c042_2025_et_00164','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00165','ET 9.20','9.20.').
clause_of('c042_2025_et_00165','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',165,'9.20.').
et_source_item('et_ocs_042_2025',165,'9.20').
et_source_location('et_ocs_042_2025',165,pages([34])).
et_specification('et_ocs_042_2025',165,'dedicated_financial_network_links_access_support_management','documented_item','9.20.').
et_provenance('c042_2025_et_00165','et_ocs_042_2025',paragraphs([165])).
et_provenance_page('c042_2025_et_00165','et_ocs_042_2025',pages([34])).
et_clause_scope('c042_2025_et_00165','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00166','ET 9.21','9.21.').
clause_of('c042_2025_et_00166','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',166,'9.21.').
et_source_item('et_ocs_042_2025',166,'9.21').
et_source_location('et_ocs_042_2025',166,pages([34])).
et_specification('et_ocs_042_2025',166,'dedicated_financial_network_links_access_support_management','documented_item','9.21.').
et_provenance('c042_2025_et_00166','et_ocs_042_2025',paragraphs([166])).
et_provenance_page('c042_2025_et_00166','et_ocs_042_2025',pages([34])).
et_clause_scope('c042_2025_et_00166','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00167','ET 9.22','9.22.').
clause_of('c042_2025_et_00167','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',167,'9.22.').
et_source_item('et_ocs_042_2025',167,'9.22').
et_source_location('et_ocs_042_2025',167,pages([34])).
et_specification('et_ocs_042_2025',167,'dedicated_financial_network_links_access_support_management','documented_item','9.22.').
et_provenance('c042_2025_et_00167','et_ocs_042_2025',paragraphs([167])).
et_provenance_page('c042_2025_et_00167','et_ocs_042_2025',pages([34])).
et_clause_scope('c042_2025_et_00167','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00168','ET 9.23','9.23.').
clause_of('c042_2025_et_00168','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',168,'9.23.').
et_source_item('et_ocs_042_2025',168,'9.23').
et_source_location('et_ocs_042_2025',168,pages([34])).
et_specification('et_ocs_042_2025',168,'dedicated_financial_network_links_access_support_management','documented_item','9.23.').
et_provenance('c042_2025_et_00168','et_ocs_042_2025',paragraphs([168])).
et_provenance_page('c042_2025_et_00168','et_ocs_042_2025',pages([34])).
et_clause_scope('c042_2025_et_00168','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00169','ET 9.24','9.24.').
clause_of('c042_2025_et_00169','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',169,'9.24.').
et_source_item('et_ocs_042_2025',169,'9.24').
et_source_location('et_ocs_042_2025',169,pages([34])).
et_specification('et_ocs_042_2025',169,'dedicated_financial_network_links_access_support_management','documented_item','9.24.').
et_provenance('c042_2025_et_00169','et_ocs_042_2025',paragraphs([169])).
et_provenance_page('c042_2025_et_00169','et_ocs_042_2025',pages([34])).
et_clause_scope('c042_2025_et_00169','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00170','ET 9.24','Restrigao de Acesso: Empresas do Sistema BNDES').
clause_of('c042_2025_et_00170','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',170,'Restrigao de Acesso: Empresas do Sistema BNDES').
et_source_item('et_ocs_042_2025',170,'pagina_34').
et_source_location('et_ocs_042_2025',170,pages([34])).
et_specification('et_ocs_042_2025',170,'dedicated_financial_network_links_access_support_management','documented_item','Restrigao de Acesso: Empresas do Sistema BNDES').
et_provenance('c042_2025_et_00170','et_ocs_042_2025',paragraphs([170])).
et_provenance_page('c042_2025_et_00170','et_ocs_042_2025',pages([34])).
et_clause_scope('c042_2025_et_00170','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00171','ET 9.24','aplicaveis ao término da vigéncia do CONTRATO.').
clause_of('c042_2025_et_00171','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',171,'aplicaveis ao término da vigéncia do CONTRATO.').
et_source_item('et_ocs_042_2025',171,'pagina_34').
et_source_location('et_ocs_042_2025',171,pages([34])).
et_specification('et_ocs_042_2025',171,'dedicated_financial_network_links_access_support_management','documented_item','aplicaveis ao término da vigéncia do CONTRATO.').
et_provenance('c042_2025_et_00171','et_ocs_042_2025',paragraphs([171])).
et_provenance_page('c042_2025_et_00171','et_ocs_042_2025',pages([34])).
et_clause_scope('c042_2025_et_00171','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00172','ET 9.24','Assumir inteira responsabilidade técnica e administrativa em relagao ao objeto contratado, nao podendo, sob qualquer hipdtese, transferir a outras empresas a responsabilidade por problemas na prestacgao dos servicos;').
clause_of('c042_2025_et_00172','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',172,'Assumir inteira responsabilidade técnica e administrativa em relagao ao objeto contratado, nao podendo, sob qualquer hipdtese, transferir a outras empresas a responsabilidade por problemas na prestacgao dos servicos;').
et_source_item('et_ocs_042_2025',172,'pagina_34').
et_source_location('et_ocs_042_2025',172,pages([34])).
et_specification('et_ocs_042_2025',172,'dedicated_financial_network_links_access_support_management','documented_item','Assumir inteira responsabilidade técnica e administrativa em relagao ao objeto contratado, nao podendo, sob qualquer hipdtese, transferir a outras empresas a responsabilidade por problemas na prestacgao dos servicos;').
et_provenance('c042_2025_et_00172','et_ocs_042_2025',paragraphs([172])).
et_provenance_page('c042_2025_et_00172','et_ocs_042_2025',pages([34])).
et_clause_scope('c042_2025_et_00172','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00173','ET 9.24','Implantar, de forma adequada, a supervisao permanente dos servigos, de modo a obter uma operagao correta e eficaz;').
clause_of('c042_2025_et_00173','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',173,'Implantar, de forma adequada, a supervisao permanente dos servigos, de modo a obter uma operagao correta e eficaz;').
et_source_item('et_ocs_042_2025',173,'pagina_34').
et_source_location('et_ocs_042_2025',173,pages([34])).
et_specification('et_ocs_042_2025',173,'dedicated_financial_network_links_access_support_management','documented_item','Implantar, de forma adequada, a supervisao permanente dos servigos, de modo a obter uma operagao correta e eficaz;').
et_provenance('c042_2025_et_00173','et_ocs_042_2025',paragraphs([173])).
et_provenance_page('c042_2025_et_00173','et_ocs_042_2025',pages([34])).
et_clause_scope('c042_2025_et_00173','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00174','ET 9.24','Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificagées técnicas ou comerciais, nao tornadas publicas pelo BNDES, de que venha a ter conhecimento em virtude da contratagao, bem como a respeito da execucgao e resultados obtidos na prestagao de servicgos, inclusive apds o término do prazo de vigéncia do CONTRATO, sendo vedada a divulgagao dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicagao publicos e/ou privados;').
clause_of('c042_2025_et_00174','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',174,'Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificagées técnicas ou comerciais, nao tornadas publicas pelo BNDES, de que venha a ter conhecimento em virtude da contratagao, bem como a respeito da execucgao e resultados obtidos na prestagao de servicgos, inclusive apds o término do prazo de vigéncia do CONTRATO, sendo vedada a divulgagao dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicagao publicos e/ou privados;').
et_source_item('et_ocs_042_2025',174,'pagina_34').
et_source_location('et_ocs_042_2025',174,pages([34])).
et_specification('et_ocs_042_2025',174,'dedicated_financial_network_links_access_support_management','documented_item','Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificagées técnicas ou comerciais, nao tornadas publicas pelo BNDES, de que venha a ter conhecimento em virtude da contratagao, bem como a respeito da execucgao e resultados obtidos na prestagao de servicgos, inclusive apds o término do prazo de vigéncia do CONTRATO, sendo vedada a divulgagao dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicagao publicos e/ou privados;').
et_provenance('c042_2025_et_00174','et_ocs_042_2025',paragraphs([174])).
et_provenance_page('c042_2025_et_00174','et_ocs_042_2025',pages([34])).
et_clause_scope('c042_2025_et_00174','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00175','ET 9.24','Adotar medidas de seguranga adequadas, no ambito das atividades sob seu controle, para a manutengao do sigilo referido no subitem anterior desta Clausula;').
clause_of('c042_2025_et_00175','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',175,'Adotar medidas de seguranga adequadas, no ambito das atividades sob seu controle, para a manutengao do sigilo referido no subitem anterior desta Clausula;').
et_source_item('et_ocs_042_2025',175,'pagina_34').
et_source_location('et_ocs_042_2025',175,pages([34])).
et_specification('et_ocs_042_2025',175,'dedicated_financial_network_links_access_support_management','documented_item','Adotar medidas de seguranga adequadas, no ambito das atividades sob seu controle, para a manutengao do sigilo referido no subitem anterior desta Clausula;').
et_provenance('c042_2025_et_00175','et_ocs_042_2025',paragraphs([175])).
et_provenance_page('c042_2025_et_00175','et_ocs_042_2025',pages([34])).
et_clause_scope('c042_2025_et_00175','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00176','ET 9.24','Apresentar, antes do inicio da prestagaéo dos servicos, Termo de Confidencialidade - Representante, cuja minuta 6 apresentada no TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL anexo a estas especificagdes, assinado por seus representantes legais;').
clause_of('c042_2025_et_00176','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',176,'Apresentar, antes do inicio da prestagaéo dos servicos, Termo de Confidencialidade - Representante, cuja minuta 6 apresentada no TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL anexo a estas especificagdes, assinado por seus representantes legais;').
et_source_item('et_ocs_042_2025',176,'pagina_34').
et_source_location('et_ocs_042_2025',176,pages([34])).
et_specification('et_ocs_042_2025',176,'dedicated_financial_network_links_access_support_management','documented_item','Apresentar, antes do inicio da prestagaéo dos servicos, Termo de Confidencialidade - Representante, cuja minuta 6 apresentada no TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL anexo a estas especificagdes, assinado por seus representantes legais;').
et_provenance('c042_2025_et_00176','et_ocs_042_2025',paragraphs([176])).
et_provenance_page('c042_2025_et_00176','et_ocs_042_2025',pages([34])).
et_clause_scope('c042_2025_et_00176','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00177','ET 9.24','Limitar 0 acesso as informag6es aos seus gerentes, diretores, empregados e outros profissionais que estejam desempenhando ou supervisionando os trabalhos decorrentes do CONTRATO;').
clause_of('c042_2025_et_00177','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',177,'Limitar 0 acesso as informag6es aos seus gerentes, diretores, empregados e outros profissionais que estejam desempenhando ou supervisionando os trabalhos decorrentes do CONTRATO;').
et_source_item('et_ocs_042_2025',177,'pagina_34').
et_source_location('et_ocs_042_2025',177,pages([34])).
et_specification('et_ocs_042_2025',177,'dedicated_financial_network_links_access_support_management','documented_item','Limitar 0 acesso as informag6es aos seus gerentes, diretores, empregados e outros profissionais que estejam desempenhando ou supervisionando os trabalhos decorrentes do CONTRATO;').
et_provenance('c042_2025_et_00177','et_ocs_042_2025',paragraphs([177])).
et_provenance_page('c042_2025_et_00177','et_ocs_042_2025',pages([34])).
et_clause_scope('c042_2025_et_00177','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00178','ET 9.24','Notificar prontamente ao BNDES qualquer divulgagao ou uso nao autorizado de informag6des que porventura tomar conhecimento, adotando todas as medidas recomendadas pelo BNDES para remediar qualquer divulgagao ou uso;').
clause_of('c042_2025_et_00178','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',178,'Notificar prontamente ao BNDES qualquer divulgagao ou uso nao autorizado de informag6des que porventura tomar conhecimento, adotando todas as medidas recomendadas pelo BNDES para remediar qualquer divulgagao ou uso;').
et_source_item('et_ocs_042_2025',178,'pagina_34').
et_source_location('et_ocs_042_2025',178,pages([34])).
et_specification('et_ocs_042_2025',178,'dedicated_financial_network_links_access_support_management','documented_item','Notificar prontamente ao BNDES qualquer divulgagao ou uso nao autorizado de informag6des que porventura tomar conhecimento, adotando todas as medidas recomendadas pelo BNDES para remediar qualquer divulgagao ou uso;').
et_provenance('c042_2025_et_00178','et_ocs_042_2025',paragraphs([178])).
et_provenance_page('c042_2025_et_00178','et_ocs_042_2025',pages([34])).
et_clause_scope('c042_2025_et_00178','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00179','ET 9.24','Garantir que as pessoas com acesso a qualquer parte das informagées do BNDES estejam avisadas de sua natureza confidencial e das obrigacées relacionadas a este fato;').
clause_of('c042_2025_et_00179','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',179,'Garantir que as pessoas com acesso a qualquer parte das informagées do BNDES estejam avisadas de sua natureza confidencial e das obrigacées relacionadas a este fato;').
et_source_item('et_ocs_042_2025',179,'pagina_34').
et_source_location('et_ocs_042_2025',179,pages([34])).
et_specification('et_ocs_042_2025',179,'dedicated_financial_network_links_access_support_management','documented_item','Garantir que as pessoas com acesso a qualquer parte das informagées do BNDES estejam avisadas de sua natureza confidencial e das obrigacées relacionadas a este fato;').
et_provenance('c042_2025_et_00179','et_ocs_042_2025',paragraphs([179])).
et_provenance_page('c042_2025_et_00179','et_ocs_042_2025',pages([34])).
et_clause_scope('c042_2025_et_00179','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00180','ET 9.24','Cumprir e obedecer a Politica Corporativa de Seguranga da Informagao do BNDES, cuja cépia sera disponibilizada para a CONTRATADA apés a assinatura do CONTRATO e dos devidos Termos de Confidencialidade;').
clause_of('c042_2025_et_00180','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',180,'Cumprir e obedecer a Politica Corporativa de Seguranga da Informagao do BNDES, cuja cépia sera disponibilizada para a CONTRATADA apés a assinatura do CONTRATO e dos devidos Termos de Confidencialidade;').
et_source_item('et_ocs_042_2025',180,'pagina_34').
et_source_location('et_ocs_042_2025',180,pages([34])).
et_specification('et_ocs_042_2025',180,'dedicated_financial_network_links_access_support_management','documented_item','Cumprir e obedecer a Politica Corporativa de Seguranga da Informagao do BNDES, cuja cépia sera disponibilizada para a CONTRATADA apés a assinatura do CONTRATO e dos devidos Termos de Confidencialidade;').
et_provenance('c042_2025_et_00180','et_ocs_042_2025',paragraphs([180])).
et_provenance_page('c042_2025_et_00180','et_ocs_042_2025',pages([34])).
et_clause_scope('c042_2025_et_00180','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00181','ET 9.24','Nao usar, copiar, duplicar ou de alguma outra forma reproduzir ou reter todas ou quaisquer informagédes do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES;').
clause_of('c042_2025_et_00181','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',181,'Nao usar, copiar, duplicar ou de alguma outra forma reproduzir ou reter todas ou quaisquer informagédes do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES;').
et_source_item('et_ocs_042_2025',181,'pagina_34').
et_source_location('et_ocs_042_2025',181,pages([34])).
et_specification('et_ocs_042_2025',181,'dedicated_financial_network_links_access_support_management','documented_item','Nao usar, copiar, duplicar ou de alguma outra forma reproduzir ou reter todas ou quaisquer informagédes do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES;').
et_provenance('c042_2025_et_00181','et_ocs_042_2025',paragraphs([181])).
et_provenance_page('c042_2025_et_00181','et_ocs_042_2025',pages([34])).
et_clause_scope('c042_2025_et_00181','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00182','ET 9.24','Nao efetuar a compilagao reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter').
clause_of('c042_2025_et_00182','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',182,'Nao efetuar a compilagao reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter').
et_source_item('et_ocs_042_2025',182,'pagina_34').
et_source_location('et_ocs_042_2025',182,pages([34])).
et_specification('et_ocs_042_2025',182,'dedicated_financial_network_links_access_support_management','documented_item','Nao efetuar a compilagao reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter').
et_provenance('c042_2025_et_00182','et_ocs_042_2025',paragraphs([182])).
et_provenance_page('c042_2025_et_00182','et_ocs_042_2025',pages([34])).
et_clause_scope('c042_2025_et_00182','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00183','ET 9.24','Classificagao: Documento Controlado - Sigilo Empresarial até a data da contratagao; apds,').
clause_of('c042_2025_et_00183','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',183,'Classificagao: Documento Controlado - Sigilo Empresarial até a data da contratagao; apds,').
et_source_item('et_ocs_042_2025',183,'pagina_35').
et_source_location('et_ocs_042_2025',183,pages([35])).
et_specification('et_ocs_042_2025',183,'dedicated_financial_network_links_access_support_management','documented_item','Classificagao: Documento Controlado - Sigilo Empresarial até a data da contratagao; apds,').
et_provenance('c042_2025_et_00183','et_ocs_042_2025',paragraphs([183])).
et_provenance_page('c042_2025_et_00183','et_ocs_042_2025',pages([35])).
et_clause_scope('c042_2025_et_00183','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00184','ET 9.24','>| BNDES ostensivo').
clause_of('c042_2025_et_00184','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',184,'>| BNDES ostensivo').
et_source_item('et_ocs_042_2025',184,'pagina_35').
et_source_location('et_ocs_042_2025',184,pages([35])).
et_specification('et_ocs_042_2025',184,'dedicated_financial_network_links_access_support_management','documented_item','>| BNDES ostensivo').
et_provenance('c042_2025_et_00184','et_ocs_042_2025',paragraphs([184])).
et_provenance_page('c042_2025_et_00184','et_ocs_042_2025',pages([35])).
et_clause_scope('c042_2025_et_00184','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00185','ET 9.24','Restrigao de Acesso: Empresas do Sistema BNDES').
clause_of('c042_2025_et_00185','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',185,'Restrigao de Acesso: Empresas do Sistema BNDES').
et_source_item('et_ocs_042_2025',185,'pagina_35').
et_source_location('et_ocs_042_2025',185,pages([35])).
et_specification('et_ocs_042_2025',185,'dedicated_financial_network_links_access_support_management','documented_item','Restrigao de Acesso: Empresas do Sistema BNDES').
et_provenance('c042_2025_et_00185','et_ocs_042_2025',paragraphs([185])).
et_provenance_page('c042_2025_et_00185','et_ocs_042_2025',pages([35])).
et_clause_scope('c042_2025_et_00185','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00186','ET 9.24','acesso por forga do servico;').
clause_of('c042_2025_et_00186','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',186,'acesso por forga do servico;').
et_source_item('et_ocs_042_2025',186,'pagina_35').
et_source_location('et_ocs_042_2025',186,pages([35])).
et_specification('et_ocs_042_2025',186,'dedicated_financial_network_links_access_support_management','documented_item','acesso por forga do servico;').
et_provenance('c042_2025_et_00186','et_ocs_042_2025',paragraphs([186])).
et_provenance_page('c042_2025_et_00186','et_ocs_042_2025',pages([35])).
et_clause_scope('c042_2025_et_00186','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00187','ET 9.25','9.25. Devolver, impreterivelmente, ao término do CONTRATO, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha lhe fornecido;').
clause_of('c042_2025_et_00187','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',187,'9.25. Devolver, impreterivelmente, ao término do CONTRATO, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha lhe fornecido;').
et_source_item('et_ocs_042_2025',187,'9.25').
et_source_location('et_ocs_042_2025',187,pages([35])).
et_specification('et_ocs_042_2025',187,'dedicated_financial_network_links_access_support_management','documented_item','9.25. Devolver, impreterivelmente, ao término do CONTRATO, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha lhe fornecido;').
et_provenance('c042_2025_et_00187','et_ocs_042_2025',paragraphs([187])).
et_provenance_page('c042_2025_et_00187','et_ocs_042_2025',pages([35])).
et_clause_scope('c042_2025_et_00187','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00188','ET 9.26','9.26. Indicar seus dados de endereco, telefone, fax e e-mail, mantendo-os atualizados perante o BNDES durante toda a vigéncia do CONTRATO;').
clause_of('c042_2025_et_00188','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',188,'9.26. Indicar seus dados de endereco, telefone, fax e e-mail, mantendo-os atualizados perante o BNDES durante toda a vigéncia do CONTRATO;').
et_source_item('et_ocs_042_2025',188,'9.26').
et_source_location('et_ocs_042_2025',188,pages([35])).
et_specification('et_ocs_042_2025',188,'dedicated_financial_network_links_access_support_management','documented_item','9.26. Indicar seus dados de endereco, telefone, fax e e-mail, mantendo-os atualizados perante o BNDES durante toda a vigéncia do CONTRATO;').
et_provenance('c042_2025_et_00188','et_ocs_042_2025',paragraphs([188])).
et_provenance_page('c042_2025_et_00188','et_ocs_042_2025',pages([35])).
et_clause_scope('c042_2025_et_00188','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00189','ET 9.27','9.27. Notificar ao BNDES, por escrito, quaisquer fatos que possam pér em risco a execugao do presente objeto;').
clause_of('c042_2025_et_00189','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',189,'9.27. Notificar ao BNDES, por escrito, quaisquer fatos que possam pér em risco a execugao do presente objeto;').
et_source_item('et_ocs_042_2025',189,'9.27').
et_source_location('et_ocs_042_2025',189,pages([35])).
et_specification('et_ocs_042_2025',189,'dedicated_financial_network_links_access_support_management','documented_item','9.27. Notificar ao BNDES, por escrito, quaisquer fatos que possam pér em risco a execugao do presente objeto;').
et_provenance('c042_2025_et_00189','et_ocs_042_2025',paragraphs([189])).
et_provenance_page('c042_2025_et_00189','et_ocs_042_2025',pages([35])).
et_clause_scope('c042_2025_et_00189','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00190','ET 9.28','9.28. Observar, durante a execugao dos servicgos contratados, o fiel cumprimento das leis federais, estaduais e municipais vigentes ou que venham a viger, sendo a Unica responsavel pelas infragdes que venham a ser cometidas;').
clause_of('c042_2025_et_00190','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',190,'9.28. Observar, durante a execugao dos servicgos contratados, o fiel cumprimento das leis federais, estaduais e municipais vigentes ou que venham a viger, sendo a Unica responsavel pelas infragdes que venham a ser cometidas;').
et_source_item('et_ocs_042_2025',190,'9.28').
et_source_location('et_ocs_042_2025',190,pages([35])).
et_specification('et_ocs_042_2025',190,'dedicated_financial_network_links_access_support_management','documented_item','9.28. Observar, durante a execugao dos servicgos contratados, o fiel cumprimento das leis federais, estaduais e municipais vigentes ou que venham a viger, sendo a Unica responsavel pelas infragdes que venham a ser cometidas;').
et_provenance('c042_2025_et_00190','et_ocs_042_2025',paragraphs([190])).
et_provenance_page('c042_2025_et_00190','et_ocs_042_2025',pages([35])).
et_clause_scope('c042_2025_et_00190','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00191','ET 9.29','9.29. Ser responsavel por quaisquer encargos de natureza civil, fiscal, comercial, trabalhista ou previdenciaria, decorrentes da execugdo dos servicos contratados, cumprindo ao BNDES, tao somente, 0 pagamento do prego na forma ajustada.').
clause_of('c042_2025_et_00191','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',191,'9.29. Ser responsavel por quaisquer encargos de natureza civil, fiscal, comercial, trabalhista ou previdenciaria, decorrentes da execugdo dos servicos contratados, cumprindo ao BNDES, tao somente, 0 pagamento do prego na forma ajustada.').
et_source_item('et_ocs_042_2025',191,'9.29').
et_source_location('et_ocs_042_2025',191,pages([35])).
et_specification('et_ocs_042_2025',191,'dedicated_financial_network_links_access_support_management','documented_item','9.29. Ser responsavel por quaisquer encargos de natureza civil, fiscal, comercial, trabalhista ou previdenciaria, decorrentes da execugdo dos servicos contratados, cumprindo ao BNDES, tao somente, 0 pagamento do prego na forma ajustada.').
et_provenance('c042_2025_et_00191','et_ocs_042_2025',paragraphs([191])).
et_provenance_page('c042_2025_et_00191','et_ocs_042_2025',pages([35])).
et_clause_scope('c042_2025_et_00191','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00192','ET 9.30','9.30. Além das obrigagdes usualmente aplicadas 4 CONTRATADA, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informagdes atinentes aos servigos prestados, bem como as suas dependéncias, nos termos do § 1° do artigo 33 da Resolugao CMN n?').
clause_of('c042_2025_et_00192','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',192,'9.30. Além das obrigagdes usualmente aplicadas 4 CONTRATADA, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informagdes atinentes aos servigos prestados, bem como as suas dependéncias, nos termos do § 1° do artigo 33 da Resolugao CMN n?').
et_source_item('et_ocs_042_2025',192,'9.30').
et_source_location('et_ocs_042_2025',192,pages([35])).
et_specification('et_ocs_042_2025',192,'dedicated_financial_network_links_access_support_management','documented_item','9.30. Além das obrigagdes usualmente aplicadas 4 CONTRATADA, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informagdes atinentes aos servigos prestados, bem como as suas dependéncias, nos termos do § 1° do artigo 33 da Resolugao CMN n?').
et_provenance('c042_2025_et_00192','et_ocs_042_2025',paragraphs([192])).
et_provenance_page('c042_2025_et_00192','et_ocs_042_2025',pages([35])).
et_clause_scope('c042_2025_et_00192','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00193','ET 4.557','4.557/2017.').
clause_of('c042_2025_et_00193','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',193,'4.557/2017.').
et_source_item('et_ocs_042_2025',193,'4.557').
et_source_location('et_ocs_042_2025',193,pages([35])).
et_specification('et_ocs_042_2025',193,'dedicated_financial_network_links_access_support_management','documented_item','4.557/2017.').
et_provenance('c042_2025_et_00193','et_ocs_042_2025',paragraphs([193])).
et_provenance_page('c042_2025_et_00193','et_ocs_042_2025',pages([35])).
et_clause_scope('c042_2025_et_00193','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00194','ET 10','10. Vigéncia Contratual').
clause_of('c042_2025_et_00194','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',194,'10. Vigéncia Contratual').
et_source_item('et_ocs_042_2025',194,'10').
et_source_location('et_ocs_042_2025',194,pages([35])).
et_specification('et_ocs_042_2025',194,'dedicated_financial_network_links_access_support_management','documented_item','10. Vigéncia Contratual').
et_provenance('c042_2025_et_00194','et_ocs_042_2025',paragraphs([194])).
et_provenance_page('c042_2025_et_00194','et_ocs_042_2025',pages([35])).
et_clause_scope('c042_2025_et_00194','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00195','ET 10.1','10.1. Conforme previsto no art. 71 da Lei n® 13.303/2016, a vigéncia do CONTRATO sera de 60 (sessenta) meses contados a partir de 27/02/2025 ou da data de assinatura do CONTRATO, o que ocorrer por Ultimo.').
clause_of('c042_2025_et_00195','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',195,'10.1. Conforme previsto no art. 71 da Lei n® 13.303/2016, a vigéncia do CONTRATO sera de 60 (sessenta) meses contados a partir de 27/02/2025 ou da data de assinatura do CONTRATO, o que ocorrer por Ultimo.').
et_source_item('et_ocs_042_2025',195,'10.1').
et_source_location('et_ocs_042_2025',195,pages([35])).
et_specification('et_ocs_042_2025',195,'dedicated_financial_network_links_access_support_management','documented_item','10.1. Conforme previsto no art. 71 da Lei n® 13.303/2016, a vigéncia do CONTRATO sera de 60 (sessenta) meses contados a partir de 27/02/2025 ou da data de assinatura do CONTRATO, o que ocorrer por Ultimo.').
et_provenance('c042_2025_et_00195','et_ocs_042_2025',paragraphs([195])).
et_provenance_page('c042_2025_et_00195','et_ocs_042_2025',pages([35])).
et_clause_scope('c042_2025_et_00195','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00196','ET 11','11.Reajuste').
clause_of('c042_2025_et_00196','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',196,'11.Reajuste').
et_source_item('et_ocs_042_2025',196,'11').
et_source_location('et_ocs_042_2025',196,pages([35])).
et_specification('et_ocs_042_2025',196,'dedicated_financial_network_links_access_support_management','documented_item','11.Reajuste').
et_provenance('c042_2025_et_00196','et_ocs_042_2025',paragraphs([196])).
et_provenance_page('c042_2025_et_00196','et_ocs_042_2025',pages([35])).
et_clause_scope('c042_2025_et_00196','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00197','ET 11.1.0','11.1.0 CONTRATO podera ser reajustado anualmente, como forma de compensagao dos efeitos das variagdes dos custos, decorridos 12 (doze) meses a contar da data de ativagdo/liberagao do servigo, a qual coincidira com o Termo de Recebimento Definitivo, conforme acordado com a Empresa. O reajuste do prego contratado decorrera da aplicagao do IPCA, ou outro indice que vier a substitui-lo.').
clause_of('c042_2025_et_00197','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',197,'11.1.0 CONTRATO podera ser reajustado anualmente, como forma de compensagao dos efeitos das variagdes dos custos, decorridos 12 (doze) meses a contar da data de ativagdo/liberagao do servigo, a qual coincidira com o Termo de Recebimento Definitivo, conforme acordado com a Empresa. O reajuste do prego contratado decorrera da aplicagao do IPCA, ou outro indice que vier a substitui-lo.').
et_source_item('et_ocs_042_2025',197,'11.1.0').
et_source_location('et_ocs_042_2025',197,pages([35])).
et_specification('et_ocs_042_2025',197,'dedicated_financial_network_links_access_support_management','documented_item','11.1.0 CONTRATO podera ser reajustado anualmente, como forma de compensagao dos efeitos das variagdes dos custos, decorridos 12 (doze) meses a contar da data de ativagdo/liberagao do servigo, a qual coincidira com o Termo de Recebimento Definitivo, conforme acordado com a Empresa. O reajuste do prego contratado decorrera da aplicagao do IPCA, ou outro indice que vier a substitui-lo.').
et_provenance('c042_2025_et_00197','et_ocs_042_2025',paragraphs([197])).
et_provenance_page('c042_2025_et_00197','et_ocs_042_2025',pages([35])).
et_clause_scope('c042_2025_et_00197','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00198','ET 12','12. Garantia Contratual').
clause_of('c042_2025_et_00198','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',198,'12. Garantia Contratual').
et_source_item('et_ocs_042_2025',198,'12').
et_source_location('et_ocs_042_2025',198,pages([35])).
et_specification('et_ocs_042_2025',198,'dedicated_financial_network_links_access_support_management','documented_item','12. Garantia Contratual').
et_provenance('c042_2025_et_00198','et_ocs_042_2025',paragraphs([198])).
et_provenance_page('c042_2025_et_00198','et_ocs_042_2025',pages([35])).
et_clause_scope('c042_2025_et_00198','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00199','ET 12.1','12.1. A Contratada devera prestar garantia contratual, no prazo de até 10 dias Uteis a contar da assinatura do Contrato, prorrogavel a critério do BNDES, no valor equivalente a 5% (cinco por cento) sobre o valor global do contrato, na').
clause_of('c042_2025_et_00199','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',199,'12.1. A Contratada devera prestar garantia contratual, no prazo de até 10 dias Uteis a contar da assinatura do Contrato, prorrogavel a critério do BNDES, no valor equivalente a 5% (cinco por cento) sobre o valor global do contrato, na').
et_source_item('et_ocs_042_2025',199,'12.1').
et_source_location('et_ocs_042_2025',199,pages([35])).
et_specification('et_ocs_042_2025',199,'dedicated_financial_network_links_access_support_management','documented_item','12.1. A Contratada devera prestar garantia contratual, no prazo de até 10 dias Uteis a contar da assinatura do Contrato, prorrogavel a critério do BNDES, no valor equivalente a 5% (cinco por cento) sobre o valor global do contrato, na').
et_provenance('c042_2025_et_00199','et_ocs_042_2025',paragraphs([199])).
et_provenance_page('c042_2025_et_00199','et_ocs_042_2025',pages([35])).
et_clause_scope('c042_2025_et_00199','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00200','ET 12.1','Classificagao: Documento Controlado - Sigilo Empresarial até a data da contratagao; apds,').
clause_of('c042_2025_et_00200','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',200,'Classificagao: Documento Controlado - Sigilo Empresarial até a data da contratagao; apds,').
et_source_item('et_ocs_042_2025',200,'pagina_36').
et_source_location('et_ocs_042_2025',200,pages([36])).
et_specification('et_ocs_042_2025',200,'dedicated_financial_network_links_access_support_management','documented_item','Classificagao: Documento Controlado - Sigilo Empresarial até a data da contratagao; apds,').
et_provenance('c042_2025_et_00200','et_ocs_042_2025',paragraphs([200])).
et_provenance_page('c042_2025_et_00200','et_ocs_042_2025',pages([36])).
et_clause_scope('c042_2025_et_00200','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00201','ET 12.1','>| BNDES ostensivo').
clause_of('c042_2025_et_00201','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',201,'>| BNDES ostensivo').
et_source_item('et_ocs_042_2025',201,'pagina_36').
et_source_location('et_ocs_042_2025',201,pages([36])).
et_specification('et_ocs_042_2025',201,'dedicated_financial_network_links_access_support_management','documented_item','>| BNDES ostensivo').
et_provenance('c042_2025_et_00201','et_ocs_042_2025',paragraphs([201])).
et_provenance_page('c042_2025_et_00201','et_ocs_042_2025',pages([36])).
et_clause_scope('c042_2025_et_00201','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00202','ET 12.1','Restrigao de Acesso: Empresas do Sistema BNDES').
clause_of('c042_2025_et_00202','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',202,'Restrigao de Acesso: Empresas do Sistema BNDES').
et_source_item('et_ocs_042_2025',202,'pagina_36').
et_source_location('et_ocs_042_2025',202,pages([36])).
et_specification('et_ocs_042_2025',202,'dedicated_financial_network_links_access_support_management','documented_item','Restrigao de Acesso: Empresas do Sistema BNDES').
et_provenance('c042_2025_et_00202','et_ocs_042_2025',paragraphs([202])).
et_provenance_page('c042_2025_et_00202','et_ocs_042_2025',pages([36])).
et_clause_scope('c042_2025_et_00202','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00203','ET 12.1','modalidade que vier a escolher, dentre as previstas no artigo 70, § 1°, da Lei n° 13.303/2016.').
clause_of('c042_2025_et_00203','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',203,'modalidade que vier a escolher, dentre as previstas no artigo 70, § 1°, da Lei n° 13.303/2016.').
et_source_item('et_ocs_042_2025',203,'pagina_36').
et_source_location('et_ocs_042_2025',203,pages([36])).
et_specification('et_ocs_042_2025',203,'dedicated_financial_network_links_access_support_management','documented_item','modalidade que vier a escolher, dentre as previstas no artigo 70, § 1°, da Lei n° 13.303/2016.').
et_provenance('c042_2025_et_00203','et_ocs_042_2025',paragraphs([203])).
et_provenance_page('c042_2025_et_00203','et_ocs_042_2025',pages([36])).
et_clause_scope('c042_2025_et_00203','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00204','ET 12.2','12.2. A finalidade da exigéncia de prestagado de garantia 6 assegurar que a CONTRATADA efetivamente cumpra as obrigagées contratuais assumidas, tornando possivel ao BNDES a rapida reposigao de eventuais prejuizos que possa vir a sofrer em caso de inadimplemento, por exemplo, a prestagao deficiente do servico com niveis de servigo muito abaixo dos exigidos nas Especificagdes Técnicas.').
clause_of('c042_2025_et_00204','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',204,'12.2. A finalidade da exigéncia de prestagado de garantia 6 assegurar que a CONTRATADA efetivamente cumpra as obrigagées contratuais assumidas, tornando possivel ao BNDES a rapida reposigao de eventuais prejuizos que possa vir a sofrer em caso de inadimplemento, por exemplo, a prestagao deficiente do servico com niveis de servigo muito abaixo dos exigidos nas Especificagdes Técnicas.').
et_source_item('et_ocs_042_2025',204,'12.2').
et_source_location('et_ocs_042_2025',204,pages([36])).
et_specification('et_ocs_042_2025',204,'dedicated_financial_network_links_access_support_management','documented_item','12.2. A finalidade da exigéncia de prestagado de garantia 6 assegurar que a CONTRATADA efetivamente cumpra as obrigagées contratuais assumidas, tornando possivel ao BNDES a rapida reposigao de eventuais prejuizos que possa vir a sofrer em caso de inadimplemento, por exemplo, a prestagao deficiente do servico com niveis de servigo muito abaixo dos exigidos nas Especificagdes Técnicas.').
et_provenance('c042_2025_et_00204','et_ocs_042_2025',paragraphs([204])).
et_provenance_page('c042_2025_et_00204','et_ocs_042_2025',pages([36])).
et_clause_scope('c042_2025_et_00204','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00205','ET 12.3','12.3. A garantia nao precisara abranger débitos trabalhistas e previdenciarios, pois a contratagao nao envolve a alocagao de profissionais no BNDES.').
clause_of('c042_2025_et_00205','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',205,'12.3. A garantia nao precisara abranger débitos trabalhistas e previdenciarios, pois a contratagao nao envolve a alocagao de profissionais no BNDES.').
et_source_item('et_ocs_042_2025',205,'12.3').
et_source_location('et_ocs_042_2025',205,pages([36])).
et_specification('et_ocs_042_2025',205,'dedicated_financial_network_links_access_support_management','documented_item','12.3. A garantia nao precisara abranger débitos trabalhistas e previdenciarios, pois a contratagao nao envolve a alocagao de profissionais no BNDES.').
et_provenance('c042_2025_et_00205','et_ocs_042_2025',paragraphs([205])).
et_provenance_page('c042_2025_et_00205','et_ocs_042_2025',pages([36])).
et_clause_scope('c042_2025_et_00205','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00206','ET 13','13.Hipdteses de Extingao Contratual').
clause_of('c042_2025_et_00206','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',206,'13.Hipdteses de Extingao Contratual').
et_source_item('et_ocs_042_2025',206,'13').
et_source_location('et_ocs_042_2025',206,pages([36])).
et_specification('et_ocs_042_2025',206,'dedicated_financial_network_links_access_support_management','documented_item','13.Hipdteses de Extingao Contratual').
et_provenance('c042_2025_et_00206','et_ocs_042_2025',paragraphs([206])).
et_provenance_page('c042_2025_et_00206','et_ocs_042_2025',pages([36])).
et_clause_scope('c042_2025_et_00206','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00207','ET 13.1','13.1. O CONTRATO a ser celebrado podera ser extinto de acordo com as hipdteses previstas na legislagao, convencionando-se, ainda, que é cabivel a sua resolugao:').
clause_of('c042_2025_et_00207','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',207,'13.1. O CONTRATO a ser celebrado podera ser extinto de acordo com as hipdteses previstas na legislagao, convencionando-se, ainda, que é cabivel a sua resolugao:').
et_source_item('et_ocs_042_2025',207,'13.1').
et_source_location('et_ocs_042_2025',207,pages([36])).
et_specification('et_ocs_042_2025',207,'dedicated_financial_network_links_access_support_management','documented_item','13.1. O CONTRATO a ser celebrado podera ser extinto de acordo com as hipdteses previstas na legislagao, convencionando-se, ainda, que é cabivel a sua resolugao:').
et_provenance('c042_2025_et_00207','et_ocs_042_2025',paragraphs([207])).
et_provenance_page('c042_2025_et_00207','et_ocs_042_2025',pages([36])).
et_clause_scope('c042_2025_et_00207','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00208','ET 13.1','Vi.').
clause_of('c042_2025_et_00208','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',208,'Vi.').
et_source_item('et_ocs_042_2025',208,'pagina_36').
et_source_location('et_ocs_042_2025',208,pages([36])).
et_specification('et_ocs_042_2025',208,'dedicated_financial_network_links_access_support_management','documented_item','Vi.').
et_provenance('c042_2025_et_00208','et_ocs_042_2025',paragraphs([208])).
et_provenance_page('c042_2025_et_00208','et_ocs_042_2025',pages([36])).
et_clause_scope('c042_2025_et_00208','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00209','ET 13.1','VIL.').
clause_of('c042_2025_et_00209','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',209,'VIL.').
et_source_item('et_ocs_042_2025',209,'pagina_36').
et_source_location('et_ocs_042_2025',209,pages([36])).
et_specification('et_ocs_042_2025',209,'dedicated_financial_network_links_access_support_management','documented_item','VIL.').
et_provenance('c042_2025_et_00209','et_ocs_042_2025',paragraphs([209])).
et_provenance_page('c042_2025_et_00209','et_ocs_042_2025',pages([36])).
et_clause_scope('c042_2025_et_00209','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00210','ET 13.1','em razao do inadimplemento total ou parcial de qualquer de suas obrigagdes, cabendo a parte inocente notificar a outra por escrito, assinalando-lhe prazo razoavel para o cumprimento das obrigagées, quando o mesmo nao for previamente fixado neste instrumento ou em').
clause_of('c042_2025_et_00210','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',210,'em razao do inadimplemento total ou parcial de qualquer de suas obrigagdes, cabendo a parte inocente notificar a outra por escrito, assinalando-lhe prazo razoavel para o cumprimento das obrigagées, quando o mesmo nao for previamente fixado neste instrumento ou em').
et_source_item('et_ocs_042_2025',210,'pagina_36').
et_source_location('et_ocs_042_2025',210,pages([36])).
et_specification('et_ocs_042_2025',210,'dedicated_financial_network_links_access_support_management','documented_item','em razao do inadimplemento total ou parcial de qualquer de suas obrigagdes, cabendo a parte inocente notificar a outra por escrito, assinalando-lhe prazo razoavel para o cumprimento das obrigagées, quando o mesmo nao for previamente fixado neste instrumento ou em').
et_provenance('c042_2025_et_00210','et_ocs_042_2025',paragraphs([210])).
et_provenance_page('c042_2025_et_00210','et_ocs_042_2025',pages([36])).
et_clause_scope('c042_2025_et_00210','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00211','ET 13.1','seus anexos;').
clause_of('c042_2025_et_00211','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',211,'seus anexos;').
et_source_item('et_ocs_042_2025',211,'pagina_36').
et_source_location('et_ocs_042_2025',211,pages([36])).
et_specification('et_ocs_042_2025',211,'dedicated_financial_network_links_access_support_management','documented_item','seus anexos;').
et_provenance('c042_2025_et_00211','et_ocs_042_2025',paragraphs([211])).
et_provenance_page('c042_2025_et_00211','et_ocs_042_2025',pages([36])).
et_clause_scope('c042_2025_et_00211','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00212','ET 13.1','na auséncia de liberagao, por parte do BNDES, de area, local ou objeto').
clause_of('c042_2025_et_00212','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',212,'na auséncia de liberagao, por parte do BNDES, de area, local ou objeto').
et_source_item('et_ocs_042_2025',212,'pagina_36').
et_source_location('et_ocs_042_2025',212,pages([36])).
et_specification('et_ocs_042_2025',212,'dedicated_financial_network_links_access_support_management','documented_item','na auséncia de liberagao, por parte do BNDES, de area, local ou objeto').
et_provenance('c042_2025_et_00212','et_ocs_042_2025',paragraphs([212])).
et_provenance_page('c042_2025_et_00212','et_ocs_042_2025',pages([36])).
et_clause_scope('c042_2025_et_00212','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00213','ET 13.1','necessario para a Sua execugao, nos prazos contratuais;').
clause_of('c042_2025_et_00213','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',213,'necessario para a Sua execugao, nos prazos contratuais;').
et_source_item('et_ocs_042_2025',213,'pagina_36').
et_source_location('et_ocs_042_2025',213,pages([36])).
et_specification('et_ocs_042_2025',213,'dedicated_financial_network_links_access_support_management','documented_item','necessario para a Sua execugao, nos prazos contratuais;').
et_provenance('c042_2025_et_00213','et_ocs_042_2025',paragraphs([213])).
et_provenance_page('c042_2025_et_00213','et_ocs_042_2025',pages([36])).
et_clause_scope('c042_2025_et_00213','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00214','ET 13.1','em virtude da suspensao da execucao do CONTRATO, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por').
clause_of('c042_2025_et_00214','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',214,'em virtude da suspensao da execucao do CONTRATO, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por').
et_source_item('et_ocs_042_2025',214,'pagina_36').
et_source_location('et_ocs_042_2025',214,pages([36])).
et_specification('et_ocs_042_2025',214,'dedicated_financial_network_links_access_support_management','documented_item','em virtude da suspensao da execucao do CONTRATO, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por').
et_provenance('c042_2025_et_00214','et_ocs_042_2025',paragraphs([214])).
et_provenance_page('c042_2025_et_00214','et_ocs_042_2025',pages([36])).
et_clause_scope('c042_2025_et_00214','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00215','ET 13.1','repetidas suspensdes que totalizem o mesmo prazo;').
clause_of('c042_2025_et_00215','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',215,'repetidas suspensdes que totalizem o mesmo prazo;').
et_source_item('et_ocs_042_2025',215,'pagina_36').
et_source_location('et_ocs_042_2025',215,pages([36])).
et_specification('et_ocs_042_2025',215,'dedicated_financial_network_links_access_support_management','documented_item','repetidas suspensdes que totalizem o mesmo prazo;').
et_provenance('c042_2025_et_00215','et_ocs_042_2025',paragraphs([215])).
et_provenance_page('c042_2025_et_00215','et_ocs_042_2025',pages([36])).
et_clause_scope('c042_2025_et_00215','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00216','ET 13.1','. quando for decretada a faléncia da CONTRATADA;').
clause_of('c042_2025_et_00216','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',216,'. quando for decretada a faléncia da CONTRATADA;').
et_source_item('et_ocs_042_2025',216,'pagina_36').
et_source_location('et_ocs_042_2025',216,pages([36])).
et_specification('et_ocs_042_2025',216,'dedicated_financial_network_links_access_support_management','documented_item','. quando for decretada a faléncia da CONTRATADA;').
et_provenance('c042_2025_et_00216','et_ocs_042_2025',paragraphs([216])).
et_provenance_page('c042_2025_et_00216','et_ocs_042_2025',pages([36])).
et_clause_scope('c042_2025_et_00216','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00217','ET 13.1','caso a CONTRATADA perca uma das condigées de habilitagao exigidas quando da contrata¢ao;').
clause_of('c042_2025_et_00217','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',217,'caso a CONTRATADA perca uma das condigées de habilitagao exigidas quando da contrata¢ao;').
et_source_item('et_ocs_042_2025',217,'pagina_36').
et_source_location('et_ocs_042_2025',217,pages([36])).
et_specification('et_ocs_042_2025',217,'dedicated_financial_network_links_access_support_management','documented_item','caso a CONTRATADA perca uma das condigées de habilitagao exigidas quando da contrata¢ao;').
et_provenance('c042_2025_et_00217','et_ocs_042_2025',paragraphs([217])).
et_provenance_page('c042_2025_et_00217','et_ocs_042_2025',pages([36])).
et_clause_scope('c042_2025_et_00217','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00218','ET 13.1','na hipétese de descumprimento do previsto na Clausula de Cessao de CONTRATO ou Créditos, Sucess4o Contratual e Subcontratagao;').
clause_of('c042_2025_et_00218','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',218,'na hipétese de descumprimento do previsto na Clausula de Cessao de CONTRATO ou Créditos, Sucess4o Contratual e Subcontratagao;').
et_source_item('et_ocs_042_2025',218,'pagina_36').
et_source_location('et_ocs_042_2025',218,pages([36])).
et_specification('et_ocs_042_2025',218,'dedicated_financial_network_links_access_support_management','documented_item','na hipétese de descumprimento do previsto na Clausula de Cessao de CONTRATO ou Créditos, Sucess4o Contratual e Subcontratagao;').
et_provenance('c042_2025_et_00218','et_ocs_042_2025',paragraphs([218])).
et_provenance_page('c042_2025_et_00218','et_ocs_042_2025',pages([36])).
et_clause_scope('c042_2025_et_00218','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00219','ET 13.1','caso a CONTRATADA seja declarada inidénea pela Unido, por Estado').
clause_of('c042_2025_et_00219','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',219,'caso a CONTRATADA seja declarada inidénea pela Unido, por Estado').
et_source_item('et_ocs_042_2025',219,'pagina_36').
et_source_location('et_ocs_042_2025',219,pages([36])).
et_specification('et_ocs_042_2025',219,'dedicated_financial_network_links_access_support_management','documented_item','caso a CONTRATADA seja declarada inidénea pela Unido, por Estado').
et_provenance('c042_2025_et_00219','et_ocs_042_2025',paragraphs([219])).
et_provenance_page('c042_2025_et_00219','et_ocs_042_2025',pages([36])).
et_clause_scope('c042_2025_et_00219','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00220','ET 13.1','ou pelo Distrito Federal;').
clause_of('c042_2025_et_00220','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',220,'ou pelo Distrito Federal;').
et_source_item('et_ocs_042_2025',220,'pagina_36').
et_source_location('et_ocs_042_2025',220,pages([36])).
et_specification('et_ocs_042_2025',220,'dedicated_financial_network_links_access_support_management','documented_item','ou pelo Distrito Federal;').
et_provenance('c042_2025_et_00220','et_ocs_042_2025',paragraphs([220])).
et_provenance_page('c042_2025_et_00220','et_ocs_042_2025',pages([36])).
et_clause_scope('c042_2025_et_00220','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00221','ET 13.1','Classificagao: Documento Controlado - Sigilo Empresarial até a data da contratagao; apds,').
clause_of('c042_2025_et_00221','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',221,'Classificagao: Documento Controlado - Sigilo Empresarial até a data da contratagao; apds,').
et_source_item('et_ocs_042_2025',221,'pagina_37').
et_source_location('et_ocs_042_2025',221,pages([37])).
et_specification('et_ocs_042_2025',221,'dedicated_financial_network_links_access_support_management','documented_item','Classificagao: Documento Controlado - Sigilo Empresarial até a data da contratagao; apds,').
et_provenance('c042_2025_et_00221','et_ocs_042_2025',paragraphs([221])).
et_provenance_page('c042_2025_et_00221','et_ocs_042_2025',pages([37])).
et_clause_scope('c042_2025_et_00221','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00222','ET 13.1','>| BNDES ostensivo').
clause_of('c042_2025_et_00222','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',222,'>| BNDES ostensivo').
et_source_item('et_ocs_042_2025',222,'pagina_37').
et_source_location('et_ocs_042_2025',222,pages([37])).
et_specification('et_ocs_042_2025',222,'dedicated_financial_network_links_access_support_management','documented_item','>| BNDES ostensivo').
et_provenance('c042_2025_et_00222','et_ocs_042_2025',paragraphs([222])).
et_provenance_page('c042_2025_et_00222','et_ocs_042_2025',pages([37])).
et_clause_scope('c042_2025_et_00222','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00223','ET 13.2','13.2.').
clause_of('c042_2025_et_00223','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',223,'13.2.').
et_source_item('et_ocs_042_2025',223,'13.2').
et_source_location('et_ocs_042_2025',223,pages([37])).
et_specification('et_ocs_042_2025',223,'dedicated_financial_network_links_access_support_management','documented_item','13.2.').
et_provenance('c042_2025_et_00223','et_ocs_042_2025',paragraphs([223])).
et_provenance_page('c042_2025_et_00223','et_ocs_042_2025',pages([37])).
et_clause_scope('c042_2025_et_00223','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00224','ET 13.3','13.3.').
clause_of('c042_2025_et_00224','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',224,'13.3.').
et_source_item('et_ocs_042_2025',224,'13.3').
et_source_location('et_ocs_042_2025',224,pages([37])).
et_specification('et_ocs_042_2025',224,'dedicated_financial_network_links_access_support_management','documented_item','13.3.').
et_provenance('c042_2025_et_00224','et_ocs_042_2025',paragraphs([224])).
et_provenance_page('c042_2025_et_00224','et_ocs_042_2025',pages([37])).
et_clause_scope('c042_2025_et_00224','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00225','ET 13.3','Restrigao de Acesso: Empresas do Sistema BNDES').
clause_of('c042_2025_et_00225','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',225,'Restrigao de Acesso: Empresas do Sistema BNDES').
et_source_item('et_ocs_042_2025',225,'pagina_37').
et_source_location('et_ocs_042_2025',225,pages([37])).
et_specification('et_ocs_042_2025',225,'dedicated_financial_network_links_access_support_management','documented_item','Restrigao de Acesso: Empresas do Sistema BNDES').
et_provenance('c042_2025_et_00225','et_ocs_042_2025',paragraphs([225])).
et_provenance_page('c042_2025_et_00225','et_ocs_042_2025',pages([37])).
et_clause_scope('c042_2025_et_00225','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00226','ET 13.3','VIII. em fungao da suspensao do direito de a CONTRATADA licitar ou contratar com o BNDES;').
clause_of('c042_2025_et_00226','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',226,'VIII. em fungao da suspensao do direito de a CONTRATADA licitar ou contratar com o BNDES;').
et_source_item('et_ocs_042_2025',226,'pagina_37').
et_source_location('et_ocs_042_2025',226,pages([37])).
et_specification('et_ocs_042_2025',226,'dedicated_financial_network_links_access_support_management','documented_item','VIII. em fungao da suspensao do direito de a CONTRATADA licitar ou contratar com o BNDES;').
et_provenance('c042_2025_et_00226','et_ocs_042_2025',paragraphs([226])).
et_provenance_page('c042_2025_et_00226','et_ocs_042_2025',pages([37])).
et_clause_scope('c042_2025_et_00226','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00227','ET 13.3','IX. na hipdtese de caracterizacao de ato lesivo a Administragao Publica, nos termos da Lei n.° 12.846/2013, cometido pela CONTRATADA no processo de contratagao ou por ocasiao da execugao contratual;').
clause_of('c042_2025_et_00227','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',227,'IX. na hipdtese de caracterizacao de ato lesivo a Administragao Publica, nos termos da Lei n.° 12.846/2013, cometido pela CONTRATADA no processo de contratagao ou por ocasiao da execugao contratual;').
et_source_item('et_ocs_042_2025',227,'pagina_37').
et_source_location('et_ocs_042_2025',227,pages([37])).
et_specification('et_ocs_042_2025',227,'dedicated_financial_network_links_access_support_management','documented_item','IX. na hipdtese de caracterizacao de ato lesivo a Administragao Publica, nos termos da Lei n.° 12.846/2013, cometido pela CONTRATADA no processo de contratagao ou por ocasiao da execugao contratual;').
et_provenance('c042_2025_et_00227','et_ocs_042_2025',paragraphs([227])).
et_provenance_page('c042_2025_et_00227','et_ocs_042_2025',pages([37])).
et_clause_scope('c042_2025_et_00227','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00228','ET 13.3','X. em razao da dissolugao da CONTRATADA; e').
clause_of('c042_2025_et_00228','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',228,'X. em razao da dissolugao da CONTRATADA; e').
et_source_item('et_ocs_042_2025',228,'pagina_37').
et_source_location('et_ocs_042_2025',228,pages([37])).
et_specification('et_ocs_042_2025',228,'dedicated_financial_network_links_access_support_management','documented_item','X. em razao da dissolugao da CONTRATADA; e').
et_provenance('c042_2025_et_00228','et_ocs_042_2025',paragraphs([228])).
et_provenance_page('c042_2025_et_00228','et_ocs_042_2025',pages([37])).
et_clause_scope('c042_2025_et_00228','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00229','ET 13.3','XI. quando da ocorréncia de caso fortuito ou de forga maior, regularmente comprovado, impeditivo da execugao do CONTRATO; e').
clause_of('c042_2025_et_00229','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',229,'XI. quando da ocorréncia de caso fortuito ou de forga maior, regularmente comprovado, impeditivo da execugao do CONTRATO; e').
et_source_item('et_ocs_042_2025',229,'pagina_37').
et_source_location('et_ocs_042_2025',229,pages([37])).
et_specification('et_ocs_042_2025',229,'dedicated_financial_network_links_access_support_management','documented_item','XI. quando da ocorréncia de caso fortuito ou de forga maior, regularmente comprovado, impeditivo da execugao do CONTRATO; e').
et_provenance('c042_2025_et_00229','et_ocs_042_2025',paragraphs([229])).
et_provenance_page('c042_2025_et_00229','et_ocs_042_2025',pages([37])).
et_clause_scope('c042_2025_et_00229','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00230','ET 13.3','XIl. em decorréncia de atraso, lentidao ou paralisagao injustificaveis da execugao do objeto do CONTRATO, que caracterize a impossibilidade de sua conclusao no prazo pactuado.').
clause_of('c042_2025_et_00230','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',230,'XIl. em decorréncia de atraso, lentidao ou paralisagao injustificaveis da execugao do objeto do CONTRATO, que caracterize a impossibilidade de sua conclusao no prazo pactuado.').
et_source_item('et_ocs_042_2025',230,'pagina_37').
et_source_location('et_ocs_042_2025',230,pages([37])).
et_specification('et_ocs_042_2025',230,'dedicated_financial_network_links_access_support_management','documented_item','XIl. em decorréncia de atraso, lentidao ou paralisagao injustificaveis da execugao do objeto do CONTRATO, que caracterize a impossibilidade de sua conclusao no prazo pactuado.').
et_provenance('c042_2025_et_00230','et_ocs_042_2025',paragraphs([230])).
et_provenance_page('c042_2025_et_00230','et_ocs_042_2025',pages([37])).
et_clause_scope('c042_2025_et_00230','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00231','ET 13.3','Caracteriza inadimplemento das obrigagdes de pagamento pecuniario do').
clause_of('c042_2025_et_00231','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',231,'Caracteriza inadimplemento das obrigagdes de pagamento pecuniario do').
et_source_item('et_ocs_042_2025',231,'pagina_37').
et_source_location('et_ocs_042_2025',231,pages([37])).
et_specification('et_ocs_042_2025',231,'dedicated_financial_network_links_access_support_management','documented_item','Caracteriza inadimplemento das obrigagdes de pagamento pecuniario do').
et_provenance('c042_2025_et_00231','et_ocs_042_2025',paragraphs([231])).
et_provenance_page('c042_2025_et_00231','et_ocs_042_2025',pages([37])).
et_clause_scope('c042_2025_et_00231','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00232','ET 13.3','presente CONTRATO, a mora superior a 90 (noventa) dias.').
clause_of('c042_2025_et_00232','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',232,'presente CONTRATO, a mora superior a 90 (noventa) dias.').
et_source_item('et_ocs_042_2025',232,'pagina_37').
et_source_location('et_ocs_042_2025',232,pages([37])).
et_specification('et_ocs_042_2025',232,'dedicated_financial_network_links_access_support_management','documented_item','presente CONTRATO, a mora superior a 90 (noventa) dias.').
et_provenance('c042_2025_et_00232','et_ocs_042_2025',paragraphs([232])).
et_provenance_page('c042_2025_et_00232','et_ocs_042_2025',pages([37])).
et_clause_scope('c042_2025_et_00232','general').
contract_clause('contrato_ocs_042_2025','c042_2025_et_00233','ET 13.3','Os casos de extingao contratual convencionadas no caput desta Clausula deverao ser precedidos de notificagao escrita a outra parte do CONTRATO e oportunidade de defesa, dispensada a necessidade de interpelacao judicial.').
clause_of('c042_2025_et_00233','contrato_ocs_042_2025').
et_source_paragraph('et_ocs_042_2025',233,'Os casos de extingao contratual convencionadas no caput desta Clausula deverao ser precedidos de notificagao escrita a outra parte do CONTRATO e oportunidade de defesa, dispensada a necessidade de interpelacao judicial.').
et_source_item('et_ocs_042_2025',233,'pagina_37').
et_source_location('et_ocs_042_2025',233,pages([37])).
et_specification('et_ocs_042_2025',233,'dedicated_financial_network_links_access_support_management','documented_item','Os casos de extingao contratual convencionadas no caput desta Clausula deverao ser precedidos de notificagao escrita a outra parte do CONTRATO e oportunidade de defesa, dispensada a necessidade de interpelacao judicial.').
et_provenance('c042_2025_et_00233','et_ocs_042_2025',paragraphs([233])).
et_provenance_page('c042_2025_et_00233','et_ocs_042_2025',pages([37])).
et_clause_scope('c042_2025_et_00233','general').
et_document('et_ocs_042_2025','Contrato_OCS_042_2025.pdf','96dae35ed9d5c07dec21fcfa5008a76cea5a2025679a9ab1c579e5244e37a998').
et_document_for_contract('et_ocs_042_2025','contrato_ocs_042_2025').
et_document_pdf_pages('et_ocs_042_2025',[24,25,26,27,28,29,30,31,32,33,34,35,36,37]).
et_document_link('et_ocs_042_2025','contrato_ocs_042_2025','c042_2025_main_00005').
annex_document_status('contrato_ocs_042_2025',2,'contract_annex_document').
annex_source_unit('doc_ocs_042_2025',2,'page_38',[38],'Ay | BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) )A Unidade Gestora: AJI/JULIC/GLIC3 ANEXO II —- PROPOSTA 38').
annex_source_unit('doc_ocs_042_2025',2,'page_39',[39],'Docusign Envelope ID: 9C32F970-5692-49C8-BFF6-886B665C661B DICOM N° COM 012074/24 Sao Paulo, 27 de fevereiro de 2025. BANCO NACIONAL DE DESENVOLVIMENTO ECONOMICO E SOCIAL Proposta | Renovacao Contratual RTM Rede Financeira rtm www.rtm.net.br < > Rua Libero Badaro, 377 + 11° e 22° ar Centro * CEP 01009-000 = Tel.: (11) 2102-7860 Av. Republica do Chile, 230+ 7° anc ntro » CEP 20031-1770 » Tel.: (21) 2102-7860').
annex_source_unit('doc_ocs_042_2025',2,'page_40',[40],'Docusign Envelope ID: 9C32F970-5692-49C8-BFF6-886B665C661B 1. RTM O hub integrador do mercado financeiro A RTM @ a maior provedora de servicos para integragdo do mercado financeiro brasileiro, oferecendo infraestrutura de telecomunicagdes e solugdes de tecnologia em ambiente de nuvem privada com total seguranca e alta taxa de disponibilidade. Em parceria com a Embratel, fornece a estrutura de gerenciamento da RSFN, que é a Rede do Sistema de Pagamentos Brasileiro, que conecta todos os bancos. Com uma visdo abrangente de negdcios, a RTM aposta no modelo de inovacdo aberta, estimulando a criatividade e 0 empreendedorismo através de iniciativas e projetos compartilhados entre parceiros, clientes e startups. O relacionamento é 0 principal diferencial da empresa, que busca sempre estar proxima dos seus clientes, antecipando e atendendo as suas demandas. Empresa da Solucées peo ® (8) customizadas Trafego de dados Stewrenca, confiabilidade e disponibilidade | OW ob Me Atendimento 24x7x365 Relacionamento Reducdo de custos').
annex_source_unit('doc_ocs_042_2025',2,'page_41',[41],'Docusign Envelope ID: 9C32F970-5692-49C8-BFF6-886B665C661B O hub integrador do mercado financeiro 2. Objetivo A Proposta foi elaborada considerando as informacgées obtidas em nossos Ultimos contatos, com o objetivo de renovar o acesso a Rede Financeira através da RTM - Rede de Telecomunicagées para o Mercado. E importante lembrar que qualquer condicdo que nao esteja contida nesta Proposta devera ser objeto de analise posterior. A solucdo consiste no fornecimento de: 3. Acesso Dedicado Principal A conex€o entre a instituigdo e a RTM, é solicitado pelos times técnicos da RTM junto as operadoras, que providenciaram a instalacdo, testes e liberagdo da conexdo, juntamente com técnicos da RTM, levando em consideragdéo condicgdes ambientais e facilidades para o funcionamento adequado. Provedores anmiaea (By # suseP p Qe rtm @Q “« s- ; a Cliente 9) x. Dasac mA a Para as instituigdes que ja possuem conexdo dedicada, a RTM disponibiliza varias formas de contingéncia do link principal, que podem ser ativadas automaticamente quando ocorrer a queda do link principal ou manualmente, mediante acionamento do usuario ou area técnica da instituigdo, conforme descricéo a seguir. E importante ressaltar que a RTM possui uma estrutura totalmente contingenciada em seu backbone para garantir alta disponibilidade no acesso a Extranet Financeira, e recomenda expressamente a contratacado de contingéncia entre o site da instituigdo e o né da Rede (ultima milha), de forma a evitar problemas de acesso aos provedores e servicos disponibilizados. Acesso Dedicado Stand By Nesse caso, a instituigdo podera contratar um segundo link com a mesma capacidade que o de seu acesso principal, ou n&o, que permanecera instalado em estado de ‘repouso’ ou inativo, sendo utilizado automaticamente apenas no caso de queda do link principal. Nesse tipo de contingéncia, os links chegaraéo em roteadores distintos da nuvem IP/MPLS, garantindo um maior nivel de redundancia.').
annex_source_unit('doc_ocs_042_2025',2,'page_42',[42],'Docusign Envelope ID: 9C32F970-5692-49C8-BFF6-886B665C661B O hub integrador do mercado financeiro Provedores ‘ [p) #susep une ANBSIMA rtm « oa ~~ 2. ae & Cliente ty ‘) ies Dace Cie = CERES 3.1. Tipo de Rede Utilizada MPLS (Multiprotocol Label Switching): Tecnologia de encaminhamento de pacotes baseada em rétulos (labels), o MPLS funciona, basicamente, com a adicgdo de um rotulo nos pacotes IP na entrada da rede da Embratel. Dessa forma, todo 0 encaminhamento pelo backbone passa a ser feito com base neste rétulo e nao mais no endereco IP, aumentando o desempenho do encaminhamento de pacotes, simplificando e agilizando 0 processo de roteamento e facilitando a implementacgao da Qualidade de Servico (QoS). O MPLS permite a criagdéo de Redes Virtuais Privativas (VPN), garantindo um isolamento completo do trafego com a criacdo de tabelas de labels (usadas para roteamento) exclusivas de cada VPN. Junto com o QoS (Qualidade de Servico), é possivel oferecer maior garantia e seguranca nas aplicagdes IP, uma vez que o trafego de aplicagdes avancadas passa a ter prioridade sobre aplicacdes tradicionais (ex.: voz sobre IP, video sobre IP). 4. Provedores da RTM Rede Financeira 4.1, Caracteristicas e Servicos O servigco RTM Rede Financeira permite que 4 instituigdo/usudrio acesse 25 provedores de servicos/informagdes em um Unico ambiente operacional. Sao agéncias de noticias, orgdaos governamentais, entidades do setor financeiro, empresas de seguridade e consultoria, entre outros. A RTM providencia a infraestrutura de acesso a cada um dos provedores, integrando-os em uma plataforma Unica, centralizando o gerenciamento e monitoramento em uma equipe técnica especializada. Além da economia de escala e otimizacgdo de recursos, opera a partir de rigidos critérios de seguranca e alta disponibilidade, garantindo maior confiabilidade para servicgos de miss@o critica no dia a dia das instituigdes. A RTM oferece diversas opcgdes de acesso, de acordo com o volume e caracteristicas de utilizagdo de cada instituigdo. Além dos provedores, poderao trafegar pelo mesmo link, servigos para a comunicacao de voz, video, conexées corporativas, acesso a vendors entre outros, sendo necessario somente a solicitagao de um projeto a area Comercial. A RTM é€ 0 meio de acesso aos provedores, sendo a integridade das informacgdes oferecidas, de responsabilidade do respectivo provedor. Por isso é importante relacionar alguns provedores que possuem caracteristicas especificas e que devem ser destacadas para melhor compreensdo do escopo da proposta.').
annex_source_unit('doc_ocs_042_2025',2,'page_43',[43],'Docusign Envelope ID: 9C32F970-5692-49C8-BFF6-886B665C661B O hub integrador do mercado financeiro Provedor Servicos do Provedor ABBC - Associac&o Brasileira de Bancos Servico de transferéncia de arquivos para compensagao bancaria. ANBIMA - Assoc. Bras. das Entidades dos Mercados Financeiro e de Capitais Publicagdes_ diversas, Guias e Banco de Dados Estatisticos. Sumulas eletrénicas, ANS - Agéncia Nacional de Saude Suplementar Site Web com consulta a dados e informagdes sobre o setor de satide complementar. Banco Central do Brasil — | Acesso ao sistema de registro e liquidagdo (OFPUB, Demab etc.), bem como as SELIC consultas disponiveis. Banco Central do Brasil - . . SISBACEN* Sisbacen, PSTAW10 e site Web. Boa Vista = x halt SCPC Solucgdes para Gestdo de Crédito. B3 - POS TRADE E a Plataforma de negocios da B3 que reune, em uma Unica ferramenta, os servicos de negociacao eletrénica, pré-registro e consulta a negocios e precos. BS - UTVM Registro de operacées de Ativos, Valores Mobilidrios, Titulos e Derivativos no mercado de balcao. B? - UFIN* Registro eletrénico das garantias sobre veiculos automotores no SNG (Sistema Nacional de Gravames). CERTA - Central de Registro de Titulos e * Registro de titulos e ativos financeiros (CDB, RDB, LC, LCA, LCI) CERC - Recebiveis* Central de Registradora especializada em recebiveis CIP - Camara Interbancaria de Pagamentos C3 - Central de Cesséo de Crédito e SGC - Garantias. Cadastro Positivo - O servico contempla a “Entrega dos Dados dos Bancos para os GBDs (Gestores de Banco de Dados) e dos GBDs para os Bancos. O sistema fara as validagdes de seguranga dos arquivos com relacdo a criptografia e assinatura. . SLC - Sistema de Liquidacdo de Cartédes - E um sistema que efetua a liquidagao interbancaria de cartao de débito, crédito e antecipagao de recebiveis. Sistema de Controle de CNSeg Site WEB. CVM - Comissao de Valores Mobiliarios Site Web com informagées e servicos CVM. Nacional de Previdéncia Complementar Vergas Fundacao Getulio Dados, Informag6es e Servicos da FGV e parceiros. A Especializada em consultoria financeira, oferecer aos usuarios, a custos Integral - Trust Servicos . . . = . : reduzidos, hospedados no ambiente protegido da extranet, servicos em gestao Financeiros 5 de risco. Previc - Superintendéncia Site Web e envio do Sicad. Serasa Experian* Produtos e servicos nas areas de crédito e cobranga. Sistema Galgo Padroniza e centraliza a transferéncia de informacao de fundos de investimento e carteiras administradas. Sistema Reune Tem como objetivo facilitar o processo de formacaéo de precos e, consequentemente, dar mais transparéncia e liquidez ao mercado de debéntures. STN - Secretaria do Tesouro Nacional Servigos de Videoconferéncia com Dealers. Site para acesso aos Servicos STN. SUSEP - Superintendéncia de Seguros Privados Site Web. SWIFT SCRL Servigos de Bureau e RTM Connection para acesso a rede mundial de mensagens. *Para o acesso a estes provedores a instituigdo deve contratar a conexdo separadamente.').
annex_source_unit('doc_ocs_042_2025',2,'page_44',[44],'Docusign Envelope ID: 9C32F970-5692-49C8-BFF6-886B665C661B O hub integrador do mercado financeiro 4.2. RTM Rede Financeira Completo Inclui todos os provedores de servicos/informagdes mencionados na tabela acima. 4.3. Sisbacen O valor de acesso ao Sisbacen é vinculado e devido por CNPJ. Seguindo determinacao do Banco Central, a RTM prové acesso ao Sisabcen através de uma conexdo privada, segura, utilizando o protocolo SSH. A RTM indica o emulador PUTTY, por se tratar de um emulador gratuito e popular no mercado. Observagao: Caso seja comprovada a utilizagdo de CNPJ adicional, sem prévia comunicacao a RTM, serdo repassadas 4s instituigdes multas no valor de R$ 2.550,00 por CNPJ utilizado indevidamente, multiplicado pelo numero de meses em que for comprovado esse uso. 5. Descrigao da Proposta > 1 - PRINCIPAL - ACESSO 2MBPS + GERENCIA FNET + ROUTER - DESIGNAGAO: RJO/IP/04379. > 2 - ADICIONAL - ACESSO 2MBPS + GERENCIA FNET ADICIONAL + ROUTER - DESIGNAGAO: 500228245 | 81-2XHO093. Endereco de instalagao (Principal): Av. Republica do Chile, 100 - Centro, Rio de Janeiro/RJ - CEP: 20031-917. CNPJ do Local de Instalagao: 33.657.248/0001-89. Endereco de instalagao (Adicional): Estrada dos Bandeirantes, 10.916 - Vargem Pequena, Rio de Janeiro/RJ - CEP: 22783-111. CNPJ do Local de Instalagao: 07.073.027/0010-44. 6. Condicgées Comerciais Prazo | Prazo ich Contratual Contratual Taxa de Descricao = Atual +60 meses Hise fo PRINCIPAL - ACESSO 2MBPS + GERENCIA FNET + ROUTER R$ 5.993,07 R$ 5.993,07 N/A ADICIONAL - ACESSO 2MBPS + GERENCIA FNET ADICIONAL + ROUTER R$ 4.863,69 R$ 4.863,69 N/A Total | R$ 10.856,76 R$ 10.856,76 N/A *Trata-se de uma renovacao contratual. *Servicos ja estao ativos. *Valores mensais com impostos. OBS.: Inicio da vigéncia sera a partir de 27/02/2025 ou da data de assinatura do contrato, o que ocorrer por ultimo.').
annex_source_unit('doc_ocs_042_2025',2,'page_45',[45],'Docusign Envelope ID: 9C32F970-5692-49C8-BFF6-886B665C661B O hub integrador do mercado financeiro OBS.: Em caso de um possivel remanejamento, o valor considerado para mudanga sera de R$ 13.300* (R$ 6.650,00 * para cada Link) *Os valores estao sujeitos a alteragdo conforme viabilidade do local de entrega, valores com impostos. 6.1. Reajuste de Valores Os valores dos servicos prestados pela RTM poderdo sofrer reajustes a cada periodo de 12 meses ou menor periodicidade, permitida em lei, pela variac&o positiva do IPCA - indice Nacional de Pregos ao Consumidor Amplo, ou outro indice que vier a substitui-lo. Em funcdo da necessidade de confirmacgao dos pedidos de viabilidades com as operadoras, o que devera ocorrer no prazo maximo de 15 (quinze) dias do aceite final e formal do cliente, o prego do servicgo de acesso informado nesta Proposta podera sofrer alteragao até a finalizagdo do processo de contratagdo com a assinatura dos contratos. 7. Atendimento e disponibilidade 7.1. Operagao O cliente podera contatar o Network Operations Center (NOC) da RTM, que funciona em regime 24 x 7 x 365, formado por profissionais especializados, treinados para solucionar as demandas técnicas do servico. 7.2, Atendimento Especializado O usuario pode solicitar suporte especializado de técnicos da RTM para a realizacéo de servicos nao previstos nesta proposta, devendo, para tanto, observar os requisitos necessdrios e os custos que serao apresentados via proposta adicional. Caso o cliente necessite de servicos técnicos fora das dependéncias da RT, o valor da visita técnica sera cobrado adicionalmente, de acordo com tratativa comercial adicional. 7.3. Horas adicionais de suporte, ativacgado e/ou configuracao. O usuario pode solicitar suporte especializado de técnicos da RTM para a realizagdo de servicos ndo previstos nesta proposta, devendo, para tanto, observar os requisitos necessdrios e os custos que serao apresentados via proposta adicional. Caso o cliente necessite de servicos técnicos fora das dependéncias da RT, o valor da visita técnica sera cobrado adicionalmente, de acordo com tratativa comercial adicional. 8. SLA - Qualidade de Servico Fornecer servicos com disponibilidade anual de 99,6%. No caso de a instituigdo ter apenas 1 (um) acesso para RTM, o SLA dessa parte do servico sera de 99,3%. Eventuais falhas néo deveraéo superar 240 (duzentos e quarenta) minutos, incluindo deslocamento, diagndéstico, solugdo e normalizagao. Para fins de medicdo da disponibilidade anual referida acima, ndo serao levadas em consideragdao as paralisacdes relacionadas com: > Caso fortuito ou de forga maior; 9 Caso de falha no provedor;').
annex_source_unit('doc_ocs_042_2025',2,'page_46',[46],'Docusign Envelope ID: 9C32F970-5692-49C8-BFF6-886B665C661B O hub integrador do mercado financeiro % = Operacdo inadequada, falha por mau funcionamento de equipamentos e acesso ao local quando nao mantidos ou providos pela RTM; > Falha de equipamento da RTM ocasionada pela Contratante; 9 Falha na infraestrutura da Contratante; > Realizac&o de teste, ajustes ou, por qualquer motivo, acesso do pessoal técnico da RTM ao estabelecimento onde estejam localizados os equipamentos da RTM ou por ela mantidos; e 9 Interrupcdes devidas aos efeitos da cintilagdo ionosférica ou de interfer€ncia solar nos circuitos via satélite. Caso a RTM nao atenda ao indice de disponibilidade previsto acima, ficara obrigada ao reembolso de uma fragdo do valor mensal do(s) circuito(s) afetado(s), na proporgao do tempo de interrupcao, a partir do nao cumprimento da disponibilidade acordada. Independentemente das penalidades previstas neste item, o valor a ser pago pela RTM referente ao reembolso ficara limitado a 10% (dez por cento) do valor da mensalidade do(s) usuario(s) afetado(s). 9. Disposigées Gerais Qualquer condigao nao contida nesta Proposta devera ser objeto de andlise, para posterior informacao. A Contratante, desde ja, se declara ciente de que o nao atendimento aos dois requisitos solicitados nas letras "a" e "b", abaixo, ensejara o direito imediato da RTM de proceder a cobranca sem a ativagao do servico, considerando-o, para todos os efeitos, comercialmente ativado. a. Entrega dos Anexos devidamente assinados; e b. Requisitos técnicos e operacionais sob sua responsabilidade necessarios a ativacao do servico, ao término do prazo determinado, conforme solicitado pela RTM, e acrescido de um prazo adicional maximo de 5 (cinco) dias, contados da disponibilizagéo do acesso. A efetiva contratagéo do servigo sera considerada quando dos Anexos, devidamente assinados pelo(s) responsavel(is) legal(is) da instituicgado. Caso a RTM nao atenda ao indice de disponibilidade previsto acima, ficara obrigada ao reembolso de uma fragdo do valor mensal do(s) circuito(s) afetado(s) na proporgdo do tempo de interrupg¢do, a partir do ndo cumprimento da disponibilidade acordada. Independentemente das penalidades previstas neste item, o valor a ser pago pela RTM referente ao reembolso ficara limitado a 10% (dez por cento) do valor da mensalidade do(s) usuario(s) afetado(s). Em caso de visita de técnicos da RTM, previamente agendadas, para ativacdo, alteragéo de versdo ou qualquer outro servicgo nao efetivado ou concluido completamente em fungdo de problemas atribuidos ao usuario, a CONTRATANTE devera reembolsar 4 RTM na exata proporcado das despesas, ocorridas mediante comprovantes, e das visitas posteriores que sejam necessdarias para acertar os problemas ou completar alteragées. A Proposta e os Anexos devem ser preenchidos e assinados em duas vias originais. Uma via ficara com a RTM ea outra com a instituicdo. Rubricar todas as paginas, especificar a data e assinar no campo apropriado da Proposta, Anexo "empresa" e "testemunha", respeitando as condigées estipuladas no Estatuto/Contrato Social para a pratica de atos desta natureza.').
annex_source_unit('doc_ocs_042_2025',2,'page_47',[47],'Docusign Envelope ID: 9C32F970-5692-49C8-BFF6-886B665C661B O hub integrador do mercado financeiro E obrigatorio o envio, junto com as vias dos Anexos, de uma cépia autenticada da documentacao societaria da empresa (Contrato Social ou Estatuto Social) que comprove os poderes especificos de quem assina, ou outorga os poderes para assinatura a um procurador, sendo necessaria, neste caso, a procuracdéo especifica. As assinaturas devem, obrigatoriamente, ser feitas por pessoas com poderes especificos para fazé-las em nome da instituigdéo, bem como deverdo vir acompanhadas do carimbo identificador desta. Vale ressaltar, ainda, que as obrigatoriedades acima destacadas sdéo complementares entre si; e 0 nado atendimento a essas condigdes impede o fluxo da prestagdo do servico, por nado estarem de acordo com as normas legais para prestagdo de servico, podendo gerar problemas para ambas as partes. Independentemente da escolha inicial da descrita, a conexdo podera ser expandida mediante a assinatura de novo Anexo. 9.1, Cancelamento Caso o cliente cancele os servicgos contratados antes da ativagdo dos mesmos, ficara obrigado a ressarcir a RTM o valor integral de 1 (uma) mensalidade, tendo em vista as despesas incorridas para a prestacdo dos servicos ou, quando for o caso, para a prestacdo daquele circuito especificamente cancelado. 10. Validade da Proposta A validade das condicgdes comerciais contidas nesta Proposta é de 15 dias corridos. Este prazo é contado entre a data em que esta for enviada ao cliente e a data na qual o consequente contrato for assinado. Apéos este periodo, as condicdes comerciais teraéo que ser revalidadas. Para obter mais esclarecimentos, favor entrar em contato com Eliane Brito de Sa (eliane.sa@rtm.net.br), pelo telefone (21) 97616-2408 e/ou (21)2102-6770. Atenciosamente, ‘Assinado por: Koraldo Moura 5F43D65829434BF. nRonaigo Moura Diretor Comercial e de Produtos De acordo, / / . BANCO NACIONAL DE DESENVOLVIMENTO ECONOMICO E SOCIAL: Nome/cargo:').
annex_document_status('contrato_ocs_042_2025',3,'contract_annex_document').
annex_source_unit('doc_ocs_042_2025',3,'page_48',[48],'Anexo Ill - Matriz de Risco MATRIZ DE RISCO Tabela 7- Matriz de risco Categoria do a Ani Medidas Alocagao Risco [SSA HELE Conseeende Mitigadoras do Risco Atraso na troca Atraso na | de we execugao do | equipamentos eugene na objeto contratual | e degradacao ceowagee na | Contratada por culpa da na_ prestagao contratual Contratada. de servigo de . tecnologia. Fatos retardadores ou impeditivos da frase na troca execugao do . Pa equipamentos : Contrato prdprios = Planejamento do risco ordinario | © degradagao empresarial. Contratada da atividade | "@ prestagao . de servigo de empresarial ou da . = tecnologia. execugao. Atraso na troca | Cumprimento Atraso na | de pelo BNDES execugao do | equipamentos das _ atividades Fiiges objeto contratual | e degradagdo | necessarias a | BNDES Atinente Ao | Po culpa do | na_ prestagao | regular BNDES de servigo de | execucao Trent eka tecnologia contratual Execugao gia. - Fatos retardadores ou impeditivos da execugao do Contrato que nao estejam na sua alea ordinaria, tais como fatos do principe, caso fortuito ou de forga Aumento do P custo do | Revisao de major, bem como 0 produto e/oudo | prego. BNDES determinado pelo Servico. BNDES, que comprovadamente repercuta no prego contratado, observada a disciplina contratual. 48').
annex_source_unit('doc_ocs_042_2025',3,'page_49',[49],'Alteracao de enquadramento tributario, em razao do resultado ou de mudan¢a da atividade Aumento ou diminuigao do Planejamento cone pers neta lucro da | tributario. Contratada Contratada na Contratada. avaliagao da hipdtese de incidéncia tributaria. Instrumentos Variagao da taxa cute So financeiros de cambio produto e/ou do ae ee Contratada servigo. (hedge). Elevagao dos custos operacionais para o desenvolvimento isos ee) on re nen Atividade ark e@ para a Aumento do Empresarial execugao p do custo do | Reajuste anual BNDES objeto em produto e/ou do de prego. particular, tais go. como aumento de prego de insumos, prestadores de servigo e mao de obra. Elevagao dos custos operacionais definidos na linha anterior, quando superior ao indice . de reajuste Aumento do Planejamento Contratada previsto na custo do | empresarial. Clausula de produto e/ou do Equilibrio go. Econémico- Financeiro do Contrato. Responsabilizagaéo | Geracgao de | Ressarcimento, do BNDES por | custos pela Riscos verbas trabalhistas | trabalhistas Contratada, ou Trabalhista e | e previdenciarias | e/ou retengao de | Contratada Previdenciario dos __profissionais da Contratada alocados na previdenciarios para o BNDES, além de pagamento e compensac¢ao com valores a 49').
annex_source_unit('doc_ocs_042_2025',3,'page_50',[50],'execugao do objeto contratual. eventuais honorarios advocaticios, multas e verbas sucumbenciais. esta devidos, da quantia despendida pelo BNDES. Risco Tributario e Fiscal (nao tributario). Responsabilizagao do BNDES por recolhimento indevido em valor menor ou maior que o necessario, ou ainda de auséncia de recolhimento, quando —_ devido, sem que haja culpa do BNDES. Débito ou crédito tributario ou fiscal (nao tributario). Ressarcimento, pela Contratada, ou retencgao de pagamento e compensagao com valores a esta devidos, da quantia despendida pelo BNDES. Contratada 50').
annex_document_status('contrato_ocs_042_2025',4,'named_term_signature_not_confirmed').
annex_source_unit('doc_ocs_042_2025',4,'page_51',[51],'ANEXO IV - TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS PARA CONTRATOS ADMINISTRATIVOS RTM - REDE DE TELECOMUNICACOES PARA O MERCADO LTDA, por intermédio de seu representante legal, doravante designado simplesmente RESPONSAVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a nao divulgar sem autorizac4o quaisquer informacées de propriedade do Banco Nacional de Desenvolvimento Econémico e Social - BNDES e de suas Subsididrias BNDES Participagdes S.A. - BNDESPAR e Agéncia Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cléusulas e condic6es: CLAUSULA PRIMEIRA O RESPONSAVEL reconhece que, em razdo da sua prestagao de servicos 4s EMPRESAS DO SISTEMA BNDES - Contrato OCS n° 042/2025, estabelece contato com informacées privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indtistria ou de negécio. Estas informacgdes devem ser tratadas confidencialmente sob qualquer condigéo e nao podem ser divulgadas a terceiros nao autorizados, af se incluindo os préprios empregados das EMPRESAS DO SISTEMA BNDES ec do RESPONSAVEL, sem a expressa e escrita autorizagao do representante legal signatario do Contrato ora referido. CLAUSULA SEGUNDA As informagdes a serem tratadas confidencialmente sao aquelas assim consideradas no Ambito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, nfo sio ou nao deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentacées com informagées sigilosas ou confidenciais a que venha a ter acesso; 51').
annex_source_unit('doc_ocs_042_2025',4,'page_52',[52],'II. Documentos relativos a estratégias econémicas, financeiras, de investimentos, de captagdes de recursos, de marketing, de clientes e respectivas informagées, armazenadas sob qualquer forma, inclusive informatizadas; Ill. Metodologias e ferramentas de desenvolvimento de produtos e servigos elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informag6es de natureza operacional, financeira, administrativa, contabil e juridica; V. Documentos e informagées utilizados na execugao dos servigos do contrato OCS n° 042/2025. CLAUSULA TERCEIRA O RESPONSAVEL reconhece que as referéncias dos incisos I a V da Clausula Segunda deste Termo sfo meramente exemplificativas, e que outras hipdéteses de confidencialidade que ja existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Paragrafo Unico Em caso de dtivida acerca da natureza confidencial de determinada informag4o, o RESPONSAVEL deverd manté-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatario do Contrato OCS n° 042/2025, a tratd-la diferentemente. Em hipdtese alguma a auséncia de manifestagéo expressa das EMPRESAS DO SISTEMA BNDES podera ser interpretada como liberagao de qualquer dos compromissos ora assumidos. CLAUSULA QUARTA O RESPONSAVEL tecolher4, ao término do Contrato OCS n° 042/2025, para imediata devolugio as EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de servico seja de fornecedores, com vinculo empregaticio ou eventual com o RESPONSAVEL, assumindo 0 compromisso de n4o utilizar qualquer informacao sigilosa 52').
annex_source_unit('doc_ocs_042_2025',4,'page_53',[53],'ou confidencial, dado pessoal a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Paragrafo Unico O RESPONSAVEL determinara a todos os seus empregados, prepostos e prestadores de servi¢o que estejam, direta ou indiretamente, envolvidos com a prestagdo de servicos objeto do Contrato OCS n° 042/2025, a observancia do presente Termo, adotando todas as precaugdes e medidas para que as obrigac6es oriundas do presente instrumento sejam efetivamente observadas. CLAUSULA QUINTA O RESPONSAVEL obriga-se a informar imediatamente 4s EMPRESAS DO SISTEMA BNDES qualquer violagao das regras de sigilo ora estabelecidas que tenha ocorrido por sua ac4o ou omissao, independentemente da existéncia de dolo, bem como de seus empregados, prepostos e prestadores de servigo. CLAUSULA SEXTA O RESPONSAVEL obriga-se a tratar os dados pessoais que tiver acesso em razdo de seu relacionamento com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situacdes previstas no art. 7° ou 11 da LGPD, observando a Politica Corporativa de Protecao de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Seguranga da Informacao do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como 0 seguinte: a) Os dados pessoais sensiveis s6 poderéo ser compartilhados com terceiros nas hipoteses previstas na legislago de protec4o de dados pessoais, quando houver, por exemplo, 0 consentimento especifico do titular de dados pessoais, quando necessdrio ao cumprimento de obrigagao legal ou regulatdria, 4 execucio de politica publica, ao exercicio regular de direito e para garantia da prevencdo a fraude e da seguranga do titular de dados pessoais. a.1) Sao entendidos como dados pessoais sensiveis, nos termos do inciso III do artigo 7° da LGPD, os dados pessoais sobre origem racial ou étnica, convicgado 53').
annex_source_unit('doc_ocs_042_2025',4,'page_54',[54],'religiosa, opiniao politica, filiagdo a sindicato ou a organizacao de carater religioso, filosdfico ou politico, dado referente 4 satide ou a vida sexual, dado genético ou biométrico; e b) O RESPONSAVEL deve comunicar, sem prejuizo de tomar outras medidas indicadas na PCSI, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razio da assinatura deste Termo, inclusive sobre 0 vazamento de dados pessoais. CLAUSULA SETIMA O descumprimento de quaisquer das clausulas do presente Termo acarretara responsabilizagaéo civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violagado, bem como do RESPONSAVEL, no que for cabivel. CLAUSULA OITAVA As obrigagGes a que alude este instrumento perdurarao inclusive apés a cessacdo do vinculo contratual entre 0 RESPONSAVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informacGes presentes e futuras. CLAUSULA NONA O RESPONSAVEL se compromete no Ambito do Contrato objeto do presente Termo, a apresentar 4s EMPRESAS DO BNDES declaragao individual de adesao e aceitagao das clausulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os servigos especificados no Contrato OCS n° 042/2025. DE ACORDO, RESPONSAVEL 54').
annex_document_status('contrato_ocs_042_2025',5,'template_only').
annex_source_unit('doc_ocs_042_2025',5,'page_55',[55],'ANEXO V - TERMO DE _- CONFIDENCIALIDADE- E TRATAMENTO DE DADOS PESSOAIS PARA PROFISSIONAIS TERCEIRIZADOS (identificagdo — Nome e CPF) doravante designado simplesmente RESPONSAVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a nao divulgar sem autorizagio quaisquer informagdes de propriedade do Banco Nacional de Desenvolvimento Econémico e Social - BNDES e de suas Subsididrias BNDES Participacgdes S.A. - BNDESPAR e Agéncia Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes clausulas e condicdes: CLAUSULA PRIMEIRA O RESPONSAVEL reconhece que, em razio da sua prestagio de servicos as EMPRESAS DO SISTEMA BNDES - Contrato OCS n° 042/2025, estabelece contato com informagées privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indtistria ou de negécio. Estas informagdes devem ser tratadas confidencialmente sob qualquer condigéo e nfo podem ser divulgadas a terceiros nao autorizados, af se incluindo os prdéprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSAVEL, sem a expressa e escrita autorizagao do representante legal signatario do Contrato ora referido. CLAUSULA SEGUNDA As informagées a serem tratadas confidencialmente sfo aquelas assim consideradas no Aambito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, nio so ou nao deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentagdes com informagées sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste servigo as EMPRESAS DO SISTEMA BNDES; 55').
annex_source_unit('doc_ocs_042_2025',5,'page_56',[56],'II. Documentos relativos a estratégias econdémicas, financeiras, de investimentos, de captagdes de recursos, de marketing, de clientes e respectivas informagGes, armazenadas sob qualquer forma, inclusive informatizadas; Ill. Metodologias e ferramentas de desenvolvimento de produtos e servigos elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informagées de natureza operacional, financeira, administrativa, contabil e juridica; V. Documentos e informagées utilizados na execucio dos servicgos do contrato OCS n° 042/2025. CLAUSULA TERCEIRA O RESPONSAVEL reconhece que as referéncias dos incisos I a V da Clausula Segunda deste Termo séo meramente exemplificativas, e que outras hipdteses de confidencialidade que ja existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Paragrafo Unico Em caso de dtivida acerca da natureza confidencial de determinada informagido, o RESPONSAVEL deveré manté-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatario do Contrato OCS n° 042/2025, a trata-la diferentemente. Em hipdtese alguma a auséncia de manifestacio expressa das EMPRESAS DO SISTEMA BNDES podera ser interpretada como liberag4o de qualquer dos compromissos ora assumidos. CLAUSULA QUARTA O RESPONSAVEL recolhera, ao término do Contrato OCS n° 042/2025, para imediata devolugéo 4s EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo 0 compromisso 56').
annex_source_unit('doc_ocs_042_2025',5,'page_57',[57],'de nao utilizar qualquer informagio sigilosa ou confidencial e dados pessoais a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Paragrafo Unico O RESPONSAVEL adotaré todas as precaucGdes e medidas para que as obrigacdes oriundas do presente instrumento sejam efetivamente observadas. CLAUSULA QUINTA O RESPONSAVEL obriga-se a informar imediatamente 4s EMPRESAS DO SISTEMA BNDES qualquer violagio das regras de sigilo ora estabelecidas que tenha ocorrido por sua ag4o ou omissdo, independentemente da existéncia de dolo. CLAUSULA SEXTA O RESPONSAVEL obriga-se a tratar os dados pessoais a que tiver acesso em raziio do Contrato OCS n° 042/2025, com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situagdes previstas no art. 7° ou 11 da LGPD, observando a Politica Corporativa de Protecfo de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurancga da Informa¢ao do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como 0 seguinte: a) Os dados pessoais sensiveis s6 poderao ser compartilhados com terceiros nas hipdteses previstas na legislagdo de protegdo de dados pessoais, quando houver, por exemplo, 0 consentimento especifico do titular de dados pessoais, quando necessdrio ao cumprimento de obrigacg4o legal ou regulatéria, 4 execugio de politica publica, ao exercicio regular de direito e para garantia da prevencao a fraude e da seguranga do titular de dados pessoais. a.1) Sio entendidos como dados pessoais sensiveis, nos termos do inciso III do artigo 7° da LGPD, os dados pessoais sobre origem racial ou étnica, conviccdo religiosa, opinido politica, filiagdo a sindicato ou a organizagio de cardter religioso, filosdfico ou politico, dado referente 4 satide ou 4 vida sexual, dado genético ou biométrico; e 57').
annex_source_unit('doc_ocs_042_2025',5,'page_58',[58],'b) O RESPONSAVEL deve comunicar, sem prejuizo de tomar outras medidas indicadas na PCSI, as EMPRESAS DO SISTEMA BNDES, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razio da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. CLAUSULA SETIMA O descumprimento de quaisquer das clausulas do presente Termo acarretara responsabilizacao civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violag¢io. CLAUSULA OITAVA As obrigagGes a que alude este instrumento perdurarao inclusive apds a cessagaéo da prestacao de servicos objeto do Contrato OCS n° 042/2025, e abrangem as informagées presentes e futuras. DE ACORDO, Rio de Janeiro, de de 20 RESPONSAVEL 58').
document_unit_parent('c042_2025_norm_0001','c042_2025_main_00005').
contract_provenance('c042_2025_norm_0001','doc_ocs_042_2025',paragraphs([5])).
contract_provenance_page('c042_2025_norm_0001','doc_ocs_042_2025',pages([1])).
contract_clause('contrato_ocs_042_2025','c042_2025_norm_0001','CLAUSULA PRIMEIRA - OBJETO','O presente Contrato tem por objeto a prestagao de servico de acesso a Rede Financeira RTM (FinancialNet) por meio de 2 (dois) enlaces, sendo um enlace primario e outro de contingéncia, para acesso aos provedores ANBIMA, B3, CETIP e SELIC, além do servigo de remanejamento e suporte e gerenciamento para os citados links, conforme especificagdes constantes do Projeto Basico e da Proposta apresentada pela CONTRATADA, respectivamente, Anexos I e Il deste Contrato.').
clause_of('c042_2025_norm_0001','contrato_ocs_042_2025').
contract_legal_relation('c042_2025_norm_0001','duty_to_act','c042_2025_provider','perform_contracted_service','none','general').
contract_action_target('c042_2025_norm_0001','perform_contracted_service','dedicated_financial_network_links_access_support_management').
action_type('perform_contracted_service').
action_label('perform_contracted_service','perform contracted service').
instance_of('c042_2025_lm_0001','duty_to_act').
instance_of('c042_2025_lm_0001','hsp_burden_or_lack').
legal_moment_source('c042_2025_lm_0001','c042_2025_norm_0001').
legal_moment_bearer('c042_2025_lm_0001','c042_2025_provider').
legal_moment_action('c042_2025_lm_0001','perform_contracted_service').
legal_moment_condition('c042_2025_lm_0001','none').
legal_moment_part_of_agreement('c042_2025_lm_0001','contrato_ocs_042_2025').
legal_relation_instance('c042_2025_norm_0001','duty_to_act','c042_2025_provider','perform_contracted_service').
document_unit_parent('c042_2025_norm_0002','c042_2025_main_00223').
contract_provenance('c042_2025_norm_0002','doc_ocs_042_2025',paragraphs([223])).
contract_provenance_page('c042_2025_norm_0002','doc_ocs_042_2025',pages([17])).
contract_clause('contrato_ocs_042_2025','c042_2025_norm_0002','CLAUSULA DECIMA QUINTA - OBRIGAGOES DO BNDES','Il. designar, como Gestor do Contrato, David Silva Boeacht, a quem cabera o acompanhamento, a fiscalizagao e a avaliagdo da execugao dos servicos, bem como a liquidagao da despesa e o atestado de cumprimento das obrigagées assumidas;').
clause_of('c042_2025_norm_0002','contrato_ocs_042_2025').
contract_legal_relation('c042_2025_norm_0002','right_to_action','c042_2025_customer','audit_contract_execution','none','general').
contract_action_target('c042_2025_norm_0002','audit_contract_execution','contract_execution').
action_type('audit_contract_execution').
action_label('audit_contract_execution','audit contract execution').
instance_of('c042_2025_lm_0002','right_to_action').
instance_of('c042_2025_lm_0002','sc_entitlement').
legal_moment_source('c042_2025_lm_0002','c042_2025_norm_0002').
legal_moment_bearer('c042_2025_lm_0002','c042_2025_customer').
legal_moment_action('c042_2025_lm_0002','audit_contract_execution').
legal_moment_condition('c042_2025_lm_0002','none').
legal_moment_part_of_agreement('c042_2025_lm_0002','contrato_ocs_042_2025').
legal_relation_instance('c042_2025_norm_0002','right_to_action','c042_2025_customer','audit_contract_execution').
document_unit_parent('c042_2025_norm_0003','c042_2025_main_00187').
contract_provenance('c042_2025_norm_0003','doc_ocs_042_2025',paragraphs([187])).
contract_provenance_page('c042_2025_norm_0003','doc_ocs_042_2025',pages([14])).
contract_clause('contrato_ocs_042_2025','c042_2025_norm_0003','CLAUSULA DECIMA TERCEIRA — SIGILO DAS INFORMAGOES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c042_2025_norm_0003','contrato_ocs_042_2025').
contract_legal_relation('c042_2025_norm_0003','duty_to_act','c042_2025_provider','comply_with_signed_confidentiality_term','none','general').
contract_action_target('c042_2025_norm_0003','comply_with_signed_confidentiality_term','representative_confidentiality_term').
action_type('comply_with_signed_confidentiality_term').
action_label('comply_with_signed_confidentiality_term','comply with signed confidentiality term').
instance_of('c042_2025_lm_0003','duty_to_act').
instance_of('c042_2025_lm_0003','hsp_burden_or_lack').
legal_moment_source('c042_2025_lm_0003','c042_2025_norm_0003').
legal_moment_bearer('c042_2025_lm_0003','c042_2025_provider').
legal_moment_action('c042_2025_lm_0003','comply_with_signed_confidentiality_term').
legal_moment_condition('c042_2025_lm_0003','none').
legal_moment_part_of_agreement('c042_2025_lm_0003','contrato_ocs_042_2025').
legal_relation_instance('c042_2025_norm_0003','duty_to_act','c042_2025_provider','comply_with_signed_confidentiality_term').
document_unit_parent('c042_2025_norm_0004','c042_2025_main_00144').
contract_provenance('c042_2025_norm_0004','doc_ocs_042_2025',paragraphs([144])).
contract_provenance_page('c042_2025_norm_0004','doc_ocs_042_2025',pages([11])).
contract_clause('contrato_ocs_042_2025','c042_2025_norm_0004','CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','XIV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providéncias aplicaveis ao término da vigéncia deste Contrato;').
clause_of('c042_2025_norm_0004','contrato_ocs_042_2025').
contract_legal_relation('c042_2025_norm_0004','duty_to_act','c042_2025_provider','return_customer_resources','at_contract_end_if_provided','general').
contract_action_target('c042_2025_norm_0004','return_customer_resources','customer_resources').
action_type('return_customer_resources').
action_label('return_customer_resources','return customer resources').
instance_of('c042_2025_lm_0004','duty_to_act').
instance_of('c042_2025_lm_0004','hsp_burden_or_lack').
legal_moment_source('c042_2025_lm_0004','c042_2025_norm_0004').
legal_moment_bearer('c042_2025_lm_0004','c042_2025_provider').
legal_moment_action('c042_2025_lm_0004','return_customer_resources').
legal_moment_condition('c042_2025_lm_0004','at_contract_end_if_provided').
legal_moment_part_of_agreement('c042_2025_lm_0004','contrato_ocs_042_2025').
document_unit_parent('c042_2025_norm_0005','c042_2025_main_00144').
contract_provenance('c042_2025_norm_0005','doc_ocs_042_2025',paragraphs([144])).
contract_provenance_page('c042_2025_norm_0005','doc_ocs_042_2025',pages([11])).
contract_clause('contrato_ocs_042_2025','c042_2025_norm_0005','CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','XIV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providéncias aplicaveis ao término da vigéncia deste Contrato;').
clause_of('c042_2025_norm_0005','contrato_ocs_042_2025').
contract_legal_relation('c042_2025_norm_0005','duty_to_act','c042_2025_provider','revoke_professional_access_profiles','at_contract_end_if_existing','general').
contract_action_target('c042_2025_norm_0005','revoke_professional_access_profiles','provider_staff_access_profiles').
action_type('revoke_professional_access_profiles').
action_label('revoke_professional_access_profiles','revoke professional access profiles').
instance_of('c042_2025_lm_0005','duty_to_act').
instance_of('c042_2025_lm_0005','hsp_burden_or_lack').
legal_moment_source('c042_2025_lm_0005','c042_2025_norm_0005').
legal_moment_bearer('c042_2025_lm_0005','c042_2025_provider').
legal_moment_action('c042_2025_lm_0005','revoke_professional_access_profiles').
legal_moment_condition('c042_2025_lm_0005','at_contract_end_if_existing').
legal_moment_part_of_agreement('c042_2025_lm_0005','contrato_ocs_042_2025').
document_unit_parent('c042_2025_norm_0006','c042_2025_main_00144').
contract_provenance('c042_2025_norm_0006','doc_ocs_042_2025',paragraphs([144])).
contract_provenance_page('c042_2025_norm_0006','doc_ocs_042_2025',pages([11])).
contract_clause('contrato_ocs_042_2025','c042_2025_norm_0006','CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO CONTRATADO','XIV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providéncias aplicaveis ao término da vigéncia deste Contrato;').
clause_of('c042_2025_norm_0006','contrato_ocs_042_2025').
contract_legal_relation('c042_2025_norm_0006','duty_to_act','c042_2025_provider','delete_professional_mailboxes','at_contract_end_if_existing','general').
contract_action_target('c042_2025_norm_0006','delete_professional_mailboxes','provider_staff_mailboxes').
action_type('delete_professional_mailboxes').
action_label('delete_professional_mailboxes','delete professional mailboxes').
instance_of('c042_2025_lm_0006','duty_to_act').
instance_of('c042_2025_lm_0006','hsp_burden_or_lack').
legal_moment_source('c042_2025_lm_0006','c042_2025_norm_0006').
legal_moment_bearer('c042_2025_lm_0006','c042_2025_provider').
legal_moment_action('c042_2025_lm_0006','delete_professional_mailboxes').
legal_moment_condition('c042_2025_lm_0006','at_contract_end_if_existing').
legal_moment_part_of_agreement('c042_2025_lm_0006','contrato_ocs_042_2025').
document_unit_parent('c042_2025_norm_0007','c042_2025_main_00005').
contract_provenance('c042_2025_norm_0007','doc_ocs_042_2025',paragraphs([5])).
contract_provenance_page('c042_2025_norm_0007','doc_ocs_042_2025',pages([1])).
contract_clause('contrato_ocs_042_2025','c042_2025_norm_0007','CLAUSULA PRIMEIRA - OBJETO','O presente Contrato tem por objeto a prestagao de servico de acesso a Rede Financeira RTM (FinancialNet) por meio de 2 (dois) enlaces, sendo um enlace primario e outro de contingéncia, para acesso aos provedores ANBIMA, B3, CETIP e SELIC, além do servigo de remanejamento e suporte e gerenciamento para os citados links, conforme especificagdes constantes do Projeto Basico e da Proposta apresentada pela CONTRATADA, respectivamente, Anexos I e Il deste Contrato.').
clause_of('c042_2025_norm_0007','contrato_ocs_042_2025').
contract_legal_relation('c042_2025_norm_0007','duty_to_act','c042_2025_provider','provide_telecommunication_services','none','general').
contract_action_target('c042_2025_norm_0007','provide_telecommunication_services','contracted_telecommunication_services').
action_type('provide_telecommunication_services').
action_label('provide_telecommunication_services','provide telecommunication services').
instance_of('c042_2025_lm_0007','duty_to_act').
instance_of('c042_2025_lm_0007','hsp_burden_or_lack').
legal_moment_source('c042_2025_lm_0007','c042_2025_norm_0007').
legal_moment_bearer('c042_2025_lm_0007','c042_2025_provider').
legal_moment_action('c042_2025_lm_0007','provide_telecommunication_services').
legal_moment_condition('c042_2025_lm_0007','none').
legal_moment_part_of_agreement('c042_2025_lm_0007','contrato_ocs_042_2025').
legal_relation_instance('c042_2025_norm_0007','duty_to_act','c042_2025_provider','provide_telecommunication_services').
document_unit_parent('c042_2025_norm_0008','c042_2025_et_00015').
et_provenance('c042_2025_norm_0008','et_ocs_042_2025',paragraphs([15])).
et_provenance_page('c042_2025_norm_0008','et_ocs_042_2025',pages([25])).
et_clause_scope('c042_2025_norm_0008','general').
contract_clause('contrato_ocs_042_2025','c042_2025_norm_0008','ET 2.1.4','A CONTRATADA devera fornecer dois enlaces de 2 Mbps de banda garantida'', com equipamentos exclusivos para cada enlace.').
clause_of('c042_2025_norm_0008','contrato_ocs_042_2025').
et_legal_relation('c042_2025_norm_0008','duty_to_act','c042_2025_provider','provide_redundant_dedicated_network_links','none','general').
et_action_target('c042_2025_norm_0008','provide_redundant_dedicated_network_links','customer_financial_network_links').
action_type('provide_redundant_dedicated_network_links').
action_label('provide_redundant_dedicated_network_links','provide redundant dedicated network links').
instance_of('c042_2025_lm_0008','duty_to_act').
instance_of('c042_2025_lm_0008','hsp_burden_or_lack').
legal_moment_source('c042_2025_lm_0008','c042_2025_norm_0008').
legal_moment_bearer('c042_2025_lm_0008','c042_2025_provider').
legal_moment_action('c042_2025_lm_0008','provide_redundant_dedicated_network_links').
legal_moment_condition('c042_2025_lm_0008','none').
legal_moment_part_of_agreement('c042_2025_lm_0008','contrato_ocs_042_2025').
legal_relation_instance('c042_2025_norm_0008','duty_to_act','c042_2025_provider','provide_redundant_dedicated_network_links').
document_unit_parent('c042_2025_norm_0009','c042_2025_et_00016').
document_unit_parent('c042_2025_norm_0009','c042_2025_et_00017').
document_unit_parent('c042_2025_norm_0009','c042_2025_et_00074').
document_unit_parent('c042_2025_norm_0009','c042_2025_et_00075').
et_provenance('c042_2025_norm_0009','et_ocs_042_2025',paragraphs([16,17,74,75])).
et_provenance_page('c042_2025_norm_0009','et_ocs_042_2025',pages([25,28])).
et_clause_scope('c042_2025_norm_0009','general').
contract_clause('contrato_ocs_042_2025','c042_2025_norm_0009','ET 2.1.2 / 2.1.3 / 5.2 / 5.3','Os enlaces deverao permitir uma redundancia do tipo ativo-ativo. Ou seja, ambos os enlaces deverao estar permanentemente ativos, permitindo que o BNDES possa utilizar qualquer um dos enlaces a qualquer momento para acessar os servigos da RTM Rede Financeira Completo. Os enlaces objeto desta contratagao estado instalados, conforme tabela abaixo, sendo obrigatoria a prestagao dos servigos de suporte e gerenciamento nas referidas localidades. 5.2. Os servigos contratados deverao estar disponiveis 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, inclusive em feriados. Caso haja necessidade de interrupgao, a CONTRATADA devera comunicar aos usuarios com antecedéncia minima de 7 (sete) dias. 5.3. A rede da CONTRATADA devera possuir meios fisicos de transmissao de dados e equipamentos redundantes, de forma a garantir os niveis de servico estabelecidos a seguir:').
clause_of('c042_2025_norm_0009','contrato_ocs_042_2025').
et_legal_relation('c042_2025_norm_0009','duty_to_act','c042_2025_provider','operate_customer_networks','none','general').
et_action_target('c042_2025_norm_0009','operate_customer_networks','customer_networks').
action_type('operate_customer_networks').
action_label('operate_customer_networks','operate customer networks').
instance_of('c042_2025_lm_0009','duty_to_act').
instance_of('c042_2025_lm_0009','hsp_burden_or_lack').
legal_moment_source('c042_2025_lm_0009','c042_2025_norm_0009').
legal_moment_bearer('c042_2025_lm_0009','c042_2025_provider').
legal_moment_action('c042_2025_lm_0009','operate_customer_networks').
legal_moment_condition('c042_2025_lm_0009','none').
legal_moment_part_of_agreement('c042_2025_lm_0009','contrato_ocs_042_2025').
legal_relation_instance('c042_2025_norm_0009','duty_to_act','c042_2025_provider','operate_customer_networks').
document_unit_parent('c042_2025_norm_0010','c042_2025_et_00038').
et_provenance('c042_2025_norm_0010','et_ocs_042_2025',paragraphs([38])).
et_provenance_page('c042_2025_norm_0010','et_ocs_042_2025',pages([26])).
et_clause_scope('c042_2025_norm_0010','general').
contract_clause('contrato_ocs_042_2025','c042_2025_norm_0010','ET 2.1.4.2.1','A CONTRATADA devera fornecer os CPEs (Customer Premises Equipments) e a sua manutengao, a fim de garantir os niveis de servico. O preco devera contemplar o fornecimento e a manutengado dos equipamentos. A CONTRATADA devera fornecer como CPE equipamento descrito conforme a proposta comercial. As interfaces para interligagao com a rede interna do BNDES deverao ser duas, em agregac¢ao ou outro esquema tolerante a falhas, do tipo Fast Ethernet.').
clause_of('c042_2025_norm_0010','contrato_ocs_042_2025').
et_legal_relation('c042_2025_norm_0010','duty_to_act','c042_2025_provider','supply_and_maintain_customer_premises_equipment','none','general').
et_action_target('c042_2025_norm_0010','supply_and_maintain_customer_premises_equipment','customer_financial_network_equipment').
action_type('supply_and_maintain_customer_premises_equipment').
action_label('supply_and_maintain_customer_premises_equipment','supply and maintain customer premises equipment').
instance_of('c042_2025_lm_0010','duty_to_act').
instance_of('c042_2025_lm_0010','hsp_burden_or_lack').
legal_moment_source('c042_2025_lm_0010','c042_2025_norm_0010').
legal_moment_bearer('c042_2025_lm_0010','c042_2025_provider').
legal_moment_action('c042_2025_lm_0010','supply_and_maintain_customer_premises_equipment').
legal_moment_condition('c042_2025_lm_0010','none').
legal_moment_part_of_agreement('c042_2025_lm_0010','contrato_ocs_042_2025').
legal_relation_instance('c042_2025_norm_0010','duty_to_act','c042_2025_provider','supply_and_maintain_customer_premises_equipment').
document_unit_parent('c042_2025_norm_0011','c042_2025_et_00042').
et_provenance('c042_2025_norm_0011','et_ocs_042_2025',paragraphs([42])).
et_provenance_page('c042_2025_norm_0011','et_ocs_042_2025',pages([26])).
et_clause_scope('c042_2025_norm_0011','general').
contract_clause('contrato_ocs_042_2025','c042_2025_norm_0011','ET 2.1.4.2.1','A CONTRATADA devera permitir ao BNDES acesso de leitura através do protocolo SNMPv1 ou v2c (Simple Network Management Protocol) aos CPEs instalados no BNDES para prestagao do servigo.').
clause_of('c042_2025_norm_0011','contrato_ocs_042_2025').
et_legal_relation('c042_2025_norm_0011','duty_to_act','c042_2025_provider','allow_customer_read_only_snmp_access','none','general').
et_action_target('c042_2025_norm_0011','allow_customer_read_only_snmp_access','provider_cpes_at_customer_facilities').
action_type('allow_customer_read_only_snmp_access').
action_label('allow_customer_read_only_snmp_access','allow customer read only snmp access').
instance_of('c042_2025_lm_0011','duty_to_act').
instance_of('c042_2025_lm_0011','hsp_burden_or_lack').
legal_moment_source('c042_2025_lm_0011','c042_2025_norm_0011').
legal_moment_bearer('c042_2025_lm_0011','c042_2025_provider').
legal_moment_action('c042_2025_lm_0011','allow_customer_read_only_snmp_access').
legal_moment_condition('c042_2025_lm_0011','none').
legal_moment_part_of_agreement('c042_2025_lm_0011','contrato_ocs_042_2025').
legal_relation_instance('c042_2025_norm_0011','duty_to_act','c042_2025_provider','allow_customer_read_only_snmp_access').
document_unit_parent('c042_2025_norm_0012','c042_2025_et_00057').
et_provenance('c042_2025_norm_0012','et_ocs_042_2025',paragraphs([57])).
et_provenance_page('c042_2025_norm_0012','et_ocs_042_2025',pages([27])).
et_clause_scope('c042_2025_norm_0012','general').
contract_clause('contrato_ocs_042_2025','c042_2025_norm_0012','ET 3.1.1','3.1.1. Sera responsabilidade da CONTRATADA disponibilizar, sem onus adicional, atendimento técnico através da sua Central de Atendimento, cooperando com o BNDES na solugao de problemas que afetem a disponibilidade do servigo e na implantagao de melhorias ao servico prestado.').
clause_of('c042_2025_norm_0012','contrato_ocs_042_2025').
et_legal_relation('c042_2025_norm_0012','duty_to_act','c042_2025_provider','provide_technical_support','none','general').
et_action_target('c042_2025_norm_0012','provide_technical_support','contracted_technical_support').
action_type('provide_technical_support').
action_label('provide_technical_support','provide technical support').
instance_of('c042_2025_lm_0012','duty_to_act').
instance_of('c042_2025_lm_0012','hsp_burden_or_lack').
legal_moment_source('c042_2025_lm_0012','c042_2025_norm_0012').
legal_moment_bearer('c042_2025_lm_0012','c042_2025_provider').
legal_moment_action('c042_2025_lm_0012','provide_technical_support').
legal_moment_condition('c042_2025_lm_0012','none').
legal_moment_part_of_agreement('c042_2025_lm_0012','contrato_ocs_042_2025').
legal_relation_instance('c042_2025_norm_0012','duty_to_act','c042_2025_provider','provide_technical_support').
document_unit_parent('c042_2025_norm_0013','c042_2025_et_00066').
et_provenance('c042_2025_norm_0013','et_ocs_042_2025',paragraphs([66])).
et_provenance_page('c042_2025_norm_0013','et_ocs_042_2025',pages([28])).
et_clause_scope('c042_2025_norm_0013','general').
contract_clause('contrato_ocs_042_2025','c042_2025_norm_0013','ET 4.1','4.1. A CONTRATADA devera manter os acessos ja instalados no ambito da OCS n° 060/2020. O Termo de Recebimento Definitivo pelo BNDES sera emitido na data de encerramento do referido CONTRATO quando sera iniciada a vigéncia do atual.').
clause_of('c042_2025_norm_0013','contrato_ocs_042_2025').
et_legal_relation('c042_2025_norm_0013','duty_to_act','c042_2025_provider','maintain_existing_network_access','none','general').
et_action_target('c042_2025_norm_0013','maintain_existing_network_access','customer_financial_network_links').
action_type('maintain_existing_network_access').
action_label('maintain_existing_network_access','maintain existing network access').
instance_of('c042_2025_lm_0013','duty_to_act').
instance_of('c042_2025_lm_0013','hsp_burden_or_lack').
legal_moment_source('c042_2025_lm_0013','c042_2025_norm_0013').
legal_moment_bearer('c042_2025_lm_0013','c042_2025_provider').
legal_moment_action('c042_2025_lm_0013','maintain_existing_network_access').
legal_moment_condition('c042_2025_lm_0013','none').
legal_moment_part_of_agreement('c042_2025_lm_0013','contrato_ocs_042_2025').
legal_relation_instance('c042_2025_norm_0013','duty_to_act','c042_2025_provider','maintain_existing_network_access').
document_unit_parent('c042_2025_norm_0014','c042_2025_et_00075').
et_provenance('c042_2025_norm_0014','et_ocs_042_2025',paragraphs([75])).
et_provenance_page('c042_2025_norm_0014','et_ocs_042_2025',pages([28])).
et_clause_scope('c042_2025_norm_0014','general').
contract_clause('contrato_ocs_042_2025','c042_2025_norm_0014','ET 5.3','5.3. A rede da CONTRATADA devera possuir meios fisicos de transmissao de dados e equipamentos redundantes, de forma a garantir os niveis de servico estabelecidos a seguir:').
clause_of('c042_2025_norm_0014','contrato_ocs_042_2025').
et_legal_relation('c042_2025_norm_0014','duty_to_act','c042_2025_provider','provide_redundant_network_equipment_and_transmission_media','none','general').
et_action_target('c042_2025_norm_0014','provide_redundant_network_equipment_and_transmission_media','provider_financial_network').
action_type('provide_redundant_network_equipment_and_transmission_media').
action_label('provide_redundant_network_equipment_and_transmission_media','provide redundant network equipment and transmission media').
instance_of('c042_2025_lm_0014','duty_to_act').
instance_of('c042_2025_lm_0014','hsp_burden_or_lack').
legal_moment_source('c042_2025_lm_0014','c042_2025_norm_0014').
legal_moment_bearer('c042_2025_lm_0014','c042_2025_provider').
legal_moment_action('c042_2025_lm_0014','provide_redundant_network_equipment_and_transmission_media').
legal_moment_condition('c042_2025_lm_0014','none').
legal_moment_part_of_agreement('c042_2025_lm_0014','contrato_ocs_042_2025').
legal_relation_instance('c042_2025_norm_0014','duty_to_act','c042_2025_provider','provide_redundant_network_equipment_and_transmission_media').
document_unit_parent('c042_2025_norm_0015','c042_2025_main_00250').
contract_provenance('c042_2025_norm_0015','doc_ocs_042_2025',paragraphs([250])).
contract_provenance_page('c042_2025_norm_0015','doc_ocs_042_2025',pages([19])).
contract_clause('contrato_ocs_042_2025','c042_2025_norm_0015','CLAUSULA DECIMA SETIMA — CESSAO DE CONTRATO OU DE CREDITO,','Paragrafo Terceiro E vedada a subcontratagao para a execugao do objeto deste Contrato.').
clause_of('c042_2025_norm_0015','contrato_ocs_042_2025').
contract_legal_relation('c042_2025_norm_0015','duty_to_omit','c042_2025_provider','subcontract_contracted_services','none','general').
contract_action_target('c042_2025_norm_0015','subcontract_contracted_services','contracted_services').
action_type('subcontract_contracted_services').
action_label('subcontract_contracted_services','subcontract contracted services').
instance_of('c042_2025_lm_0015','duty_to_omit').
instance_of('c042_2025_lm_0015','hsp_burden_or_lack').
legal_moment_source('c042_2025_lm_0015','c042_2025_norm_0015').
legal_moment_bearer('c042_2025_lm_0015','c042_2025_provider').
legal_moment_action('c042_2025_lm_0015','subcontract_contracted_services').
legal_moment_condition('c042_2025_lm_0015','none').
legal_moment_part_of_agreement('c042_2025_lm_0015','contrato_ocs_042_2025').
legal_relation_instance('c042_2025_norm_0015','duty_to_omit','c042_2025_provider','subcontract_contracted_services').
