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

% === ABox: OCS 085/2020 ===
% Fonte exclusiva: documento contratual e seus anexos; TBox congelada.
% Transcrição normalizada; OCR identificado por página. Posições reificadas selecionadas, não exaustivas.
onboarding_ontology('KOA_Service_Contract_TBox.pl','e2db51bbfa979f503f3566069a1d5c7614b84c4bb88cb116a30b46b8550f9e21').
onboarding_source('doc_ocs_085_2020','Contrato_OCS_085_2020.pdf','93917ab5dfb46acffdbdcca820f510cd4f9550f8fd2df71b9b321ffa9df7bdb6',86).
fkm_document_for_contract('doc_ocs_085_2020','contrato_ocs_085_2020').
source_page('doc_ocs_085_2020',1,'A Classificagao do documento: ostensivo y| BNDES Unidade gestora AJIAJULIC CONTRATO OCS N° 85/2020 CONTRATO SAP N° 4400004219 CONTRATO DE PRESTAGAO DE SERVICO QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONOMICO E SOCIAL - BNDES E IBM BRASIL - INDUSTRIA, MAQUINAS E SERVICOS LTDA., NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONOMICO E SOCIAL - BNDES, empresa publica federal, com sede em Brasilia - DF e servigos no Rio de Janeiro - AJ, na Av. Repliblica do Chile, n° 100, CEP 20031-917, inscrito no Gadastro Nacional de Pessoas Juridicas sob 0 n° 33.657,248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e a IBM BRASIL — INDUSTRIA, MAQUINAS E SERVIGOS LTDA., com sede na Avenida Pasteur, n° 138/146, CEP 99296-900, Bairro Botafogo, na Cidade do Rio de Janeiro, Estado do Rio de Janeiro, inscrita no Cadastro Nacional de Pessoas Juridicas sob o n° 33.372.251/0001-56 & filiais na Rodovia SP -101 Trecho Campinas, Monte Mor, KM 9, Hortolandia SP, inscrita no Gadastro Nacional de Pessoas Juridicas sob 0 nn 33,372.251/0062-78 e Avenida Pasteur ne 136/164 - Botafogo, Rio de Janeiro, inscrita no Cadastro Nacional de Pessoas Juridicas sob 0 1? 33.372.251/01 28-39 doravante denominada simplesmente CONTRATADA, nesie ato representado na forma de seus atos constitutives, em conformidade com 0 procedimento de Inexigibilidade de Licitagao n° 40/2020, com fundamento no artigo 30, “caput” ofc inciso I da Lei n° 13.303/2016, autorizado em 12/03/2020, por intermédio da Deciséo de Diretoria n° 69/2020- BNDES, de 12/03/2020, conforme previsao orgamentaria gob rubricas ns* 17501 00071, 3101700010, 310100020 e 3102200021, centro de custos ns” BN30005000 e BNGN004000, observado o disposte na Lei n° 43.303/2016 e no Regulamento de Formalizagaeo, Execugao ¢ Fiscalizagao dos Contratos Administrativos do Sistema BNDES, tém, entre si, justo e contratado o que sé cantém nas Clausulas seguintes: CLAUSULA PRIMEIRA — OBJETO O presente Contrato tem por objeto: (i) a aquisigao & instalagao de solugao de processamento em ambiente de grande porte, com capacidade minima de 145 MSU, compreendendo ANT i) BNDES Ana Paula Soeiro de Britto Advogada - OAB/RJ 137.559 AJMULIC/GLICS wD').
source_page('doc_ocs_085_2020',2,'BY BNDES cc"2322 08 Mainframe principal e de contingéncia, com garantia de 36 (trinta e seis) meses, (i) a contratagao de servigo de manutengaéo para os equipamentos por até 60 meses; (ili) a contratagao de cesséo de uso de licenga dos softwares z/OS, COBOL, DITTO e seus componentes para capacidade de 145 MSU por 24 meses, (iv) contratagéo do servigo de suporte técnico para o software Workload Scheduler Server (IWS) por 24 meses @ (vy) contratagao do serviga de telessuporte para os softwares 210$, COBOL, DITTO, Workload Scheduler Server (IWS) @ seus componentes por 24 meses, conforme especificagdes constantes do Projeto Basico e da Proposta apresentada pela CONTRATADA, respectivamente, Anexos | e It deste Contrato. CLAUSULA SEGUNDA - VIGENCIA O presente Contrato tera duragao de 60 (sessenta) meses, a contar da data de sua assinatura, sendo: 1. 36 meses de garantia, contades a partir da emissao do Termo de Recebimento Definitivo da solugao; I. até 60 meses para o servigo de servigo de manutengao de equipamenta, cuja prestacdo se inicia a partir da ativacao da solugao; All. 24 meses para a cessao de uso de licenga, servigo de suporte e€ telessuporte dos softwares da IBM, a partir da ativagao da solugao, prorrogaveis até que se alinja 0 limite de 60 meses, a contar da assinatura do contrato. Paragrafo Primeiro Até 90 (noventa) dias antes do termino de cada periodo de vigéncia contratual, cabe & CONTRATADA comunicar ao Gestor do Contrato, por escrito, 0 seu prapdsito de nao prorrogar a vigéncia por um novo periodo, sob pena de se presumir a sua anuéncia em celebrar o aditivo de prorrogagao. Paragrafo Segundo Caso a CONTRATADA se recuse a celebrar aditivo contratua! de prorrogagao, tendo antes manifestado sua intengaéo de prorrogar 0 Contrato ou deixado de manifestar seu propésito de nao prorrogar, nos termos do Paragrato Primeiro desta Clausula, ficara sujeita as penalidades previstas na Clausula de Penaiidades deste Contrato. ; r QAT Contrate OCS n? 085/2020 “y| BNDES Contratante: BNDES Contratada’ IBM BRASIL - INDUSTRIA, MAQUINAS E SERVIGOS LTDA Ana Paula Soeiro Ue Britto Advogada - OAB/RJ 137.559 AJ/SULIC/GLIC3 pEc').
source_page('doc_ocs_085_2020',3,'mn Classificagao do dacumento. ostensivo Bu BNDES Unidade gestora AJI/ULIC CLAUSULA TERCEIRA — LOCAL, PRAZO E CONDICOES DE EXECUCAO DO OBJETO A execucao do serviga respeitara as especificagGes constantes da Proposta apresentada pela CONTRATADA e do Projeto Basico, respectivamente, Anexos Wel deste Contrato. CLAUSULA QUARTA - NIVEIS DE SERVIGO © servico contratado deveré ser executado de acordo com os padrées de qualidade, disponibilidade e desempenho estipulados pelo BNDES, segundo as metas de nivel de servigo descritas no Projeto Basico (Anexo { deste Contrato}. Paragrafo Unico O descumprimento de qualquer meta de nivel de servigo pactuada acarretara a aplicagaéo de indice de redugao do prego previsto no Projeto Basico, sem prejuizo da aplicagdo das penalidades previstas neste Contrato, quando cabiveis. CLAUSULA QUINTA — RECEBIMENTO DO OBJETO Q BNDES eletuara 0 recebimento do objeto, através da Comissao de Recebimento, mencionada na Clausula de Obrigagdes do BNDES deste Contrato, observado 0 disposto no Projeto Basico (Anexo I deste Contrato). CLAUSULA SEXTA — PREGO O BNDES pagara a CONTRATADA, pela execugao do objeto contratado, o valor de até R$ 18.822,606,04 (dezoito milhdes, oitocentos e vinte e dois mil, seiscentos @ seis reais € quatro centavos), contorme Proposta apresentada (Anexo {I deste Contrato), observado o disposto na Clausula de Pagamento deste instrumento. Paragrafo Primeiro No valor ajustado no caput desta Clausula estado incluidos todos os insumos, encargos trabalhistas e tributos, inclusive contribuigdes fiscais € parafiscais, bem como quaisquer outras despesas necessérias a execugdo deste Contrato. Paragrafo Segundo Na hipdtese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Clausula serdo proporcionaimente reduzidos, sem prejuizo da aplicagao das penalidades cabiveis. Paragrafo Terceiro Caso o BNDES nao demande o total do objeto previsto neste Contrato, nao sera devida indenizagao 4 CONTRATADA. c OCS n° 85/2020 4] S$ ony ontrato n? 085/202 Contratante BNDES , . ® B ND E Contratada: IBM BRASIL — INDUSTRIA, MAQUINAS E SERVIQOS LTDA Ana Paula Soeiro ritto Advogada - OAB/RJ 137.559 AJMULIC/GLICS: Woe').
source_page('doc_ocs_085_2020',4,'@IBNDES istcsenon we Paragrafo Quarto A CONTRATADA devera arcar com os énus decorrentes de eventual equivoco no dimensionamento dos quantitativos de sua Proposta, devendo compiementa-los, caso 0S quantitatives previstos iniciaimente em sua Proposta nao sejam satistatorios para o atendimento ao objeto deste Contrato. CLAUSULA SETIMA — PAGAM ENTO O BNDES efetuara o pagamento referente ao objeto deste Contrato, observado 0 disposto no Projeto Basico (Anexo | deste Contrato), por meio de crédito em conta bancaria, em até 10 (dez) dias Uteis a contar da data de apresentagéo do documento fiscal ou equivalente legal (como nota fiscal, fatura, recibo de pagamento a auténomo), desde que tenha sido efetuado aleste pelo Gestor do Contrato das obrigagdes contratuais assumidas pela CONTRATADA. Paragrafo Primeiro Nas hipéteses em que 0 recebimento definitivo ocorrer apos a entrega do documento fiscal ou equivalente legal, o BNDES tera até 10 (dez) dias uteis, a contar da data em que o objeto tiver sido recebido detinitivamente, para efetuar o pagamento. Pardgrafo Segundo Para toda efetivacfo de pagamento, a CONTRATADA deveré encaminhar 1 {uma) via do documento fiscal ou equivalente legal a caixa de e-mail nfe@bndes.gov.br, ou, quando emitido em papel, ao Protocolo do Edificio de Servigos do BNDES no Rio de Janeiro - EDSERJ, localizado na Avenida Republica do Chile n° 100, Térreo, Centro, Rio de Janeiro, CEP 20031- 917, no periodo compreendide entre 10h e 18h. Paragrafo Terceiro O documento fiscal ou equivalente legal devera respeitar a legislagao tributaria e conter, minimamente, as seguintes informagGes: |. numero da Ordem de Compra/Servico — OCS, Il. niimero SAP do Contrato; lil. descrigdo detalhada do objeto exacutado e dos respectivos valores; IV. periodo de referéncia da execugdo do objeto; ¥. nome e numero do CNPJ da CONTRATADA, cuja regularidade fiscal tenha sido avaliada na fase de habilitagao, bem como © numero de inserigao na Fazenda Municipal e/ou Estadual, conforme o caso, Vi. nome, telefone e e-mail do responsavel pelo documento fiscal ou equivalente legal; | 47 Contrato OCS n° 085/2020 Contratante. BNDES . | 2 BNDES o Contratada: IBM BRASIL - INDUSTRIA, MAQUINAS E SERVIGOS LTDA Ana Paula Soelro de Britto Advogada - OAB/RJ 137.559 AJMULIC/GLICS').
source_page('doc_ocs_085_2020',5,'SBNDES iss acn eae VII. nome e numero do banco e da agéncia, bem como o ntimero da conta corrente da CONTRATADA, vinculada 20 CNPJ, constante do documento fiscal ou equivalente lagal, com respectivos digitos verificadores; VII. tomador do servigo: Banco Nacional de Desenvolvimento Econémico e Social - BNDES; IX. CNPJ do tomador do servi¢o: 33.657.248/0001-89; X. local de execugao do abjeto, emitindo-se um documento fiscal ou equivalente legal para cada Municipio em que o servico seja prestado, se fora caso; XL cédigo do servigo, nos termos da lista anexa a Lei Complemeniar n° 116/2003, em concordancia com as informagoes inserldas na Declaragao de Informagées para Fornecimento, bem como o cédigo fiscal de operagdes e prestagées (CFOP), se foro caso. Paragrafo Quarto Ao documento fiscal ou equivalente legal, deverao ser anexados: |. certidées de regularidade fiscal exigidas na fase de habilitagao; {l. comprovante de que a CONTRATADA € optante do Simples Nacional, se for o caso; ll em caso de isengao/imunidade tributaria, documentos comprobatérios com a indicagao do dispositivo legal que ampara a isengdofimunidade, Iv. demais documentos solicitados pelo Gestor do Contrato, necessarios ao pagamento do objeto contratado. Paragrato Quinto Caso sejam verificadas divergéncias, 0 BNDES devolveré o documento fiscal ou equivalente legal a CONTRATADA ou solicitara a emisséo de carta de corregao, quando cabivel, interrompendo-se o prazo de pagamento até que esta providencie as medidas saneadoras ou comprove a corregao dos dados contestados pelo BNDES. Paragrafo Sexto Os pagamentos a serem efetuados em favor da CONTRATADA estarao sujeitos, no que couber, as retengdes de tributes, nos termos da legislagéo tributaria e com base nas informagSes prestadas pela CONTRATADA. Paragrafo Sétimo Além de outras hipéteses previsias em lei ou no Gontrato, o BNDES podera descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizagdes apuradas em processo administrativo, bem como qualquer obrigagdo que decorra do descumprimento da legislagao pela CONTRATADA. 5A7 Contrato OCS n° 085/2020 ry] BNDES Contratante. BNDES - t Contratada: IBM BRASIL —!NDUSTRIA, MAQUINAS E SERVICOS LTDA Ana Paula Soeiro de Britto Advogada - OAB/RJ 137.559 AJ/JULIC/GLIC3 Det').
source_page('doc_ocs_085_2020',6,'@) BNDES S2ssisscn se =" Paragrafo Oltave Caso o BNDES nao efetue o pagamento na forma prevista nesta Clausula, em decorréncia de fato ndo atribuivel 4a CONTRATADA, aos valores devidos sero acrescidos juros de mora de 0,5% (meio por cento) ao més, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidagao. CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO O BNDES e a CONTRATADA tém direito ao equilibrio econémico-financeiro do Contrato, em consonancia com o inciso XXI, do artigo 37, da Constituigaéio Federal, a ser realizado mediante reajuste ou revisdo de pregos. Paragrafo Primeliro © reajuste de pregos, na forma prevista na legislagao, poderé ser requerido pela CONTRATADA a cada periodo de 12 (doze) meses, sendo o primeiro contado do dia 04/03/2020, data da apresentagao da Proposta (Anexo Il deste Contrato), @ os seguintes, do fato gerador anterior, adotando-se para tanto a aplicacao do indice de Custo da Tecnologia da Informagao - ICTI, divulgado pelo Instituto de Pesquisa Econémica Aplicada - IPEA, ou outro indice que vier a substitui-lo, sobre o prego referido na Clausula de Prego deste Instrumento. Paragrafo Segundo A revisao de pregos podera ser realizada por iniciativa do BNDES ou mediante solicitagao da CONTRATADA, quando ocorrer fato imprevisivel ou previsivel, porém, de consequéncias incalculaveis, retardador ou impeditivo da execugao do Contrato, ou ainda em caso de forga maior, caso fortuito ou fato do principe, contigurando alea econdmica extraordinaria @ extracontratual, qué onere ou desonere as obrigagdes pactuadas no presente instrumento, sendo, porém, vedada nas hipdteses em que 0 risco seja alocado 4 CONTRATADA nos termos da Clausula de Matriz de Riscos, respeitando-se 0 seguinte: 1. a CONTRATADA devera formular ao BNDES requerimento para a revisdéo do Contrato, comprovando a ocorréncia do tato gerador; I. a comptovagao sera realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de prego de tabricantes, notas fiscais de aquisi¢aa de matérias-primas, de transporte de mercadorias, alusivas a época da elaboragao da Proposta ou do ultimo reajuste e do momento do pedido de revisao; e lll. com o requerimento, a CONTRATADA devera apresentar planilhas de custos unitarios, comparativas entre a data da formulagao da Proposta ou do ultimo reajuste @ 0 momento do pedido de revisdo, contemplando os custos unitarios envolvidas e evidenciando 0 quanto o aumento de pregos ocorrido repercute no valor pactuado. 6N7 A Cantrato OCS n° 085/2020 Contratante BNDES | BNDES - Contratada: IBM BRASIL - INDUSTRIA, MAQUINAS £ SERVIGOS LTDA Ana Paula Soeiro de Britto Advogada - OAB/RJ 137.559 AJAULIC/GLIC3').
source_page('doc_ocs_085_2020',7,'Ay] Classificago do documento. ostensivo a BNDES Unidade gestora: AJ1/ULIG Parégrafo Tercelro Independentemente de solicitagao, 0 BNDES podera convocar a CONTRATADA para negociar a reducéo dos pregos, mantendo o mesmo objeto contratado, na quantidade e nas especificagées indicadas na Proposta, em virtude da redugda dos pregos de mercado, ou de itens que compdem o custo, cabendo & CONTRATADA apresentar as intormagées sclicitadas pelo BNDES. Pardgrafo Quarto A CONTRATADA devera solicitar 0 reajuste e/ou a revisdo de pregos até a prorrogagao ou oO encerramento do Contrato, hipdtese em que os efeitos financeiros seraéo concedidos de modo retroativo a partir da fato gerador, observando-se, ainda, que: caso o fato gerador do reajuste e/ou da revisdo de pregos ou a divulgagao do indice de reajuste ocorra com antecedéncia inferior a 60 (sessenta) dias da prorrogagao ou do encerramento do Contrato, a CONTRATADA tera 0 prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgacdo do indice, para solicitar o reajuste e/ou a revisao de pregos; ll. caso a assinatura do aditivo de prorrogagao torne supervenienme a ocorréncia do fato gerador do reajuste, ou a divulgagéio do indice de reajuste ocorra apds a prorraga¢ao ou o encerramento do Contrato, a CONTRATADA tera 0 prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgagao do indice, para solicitar 0 reajuste de precos; lll o BNDES devera analisar 0 pedido de reajuste e/ou revisao de pregos em até 60 (sessenta) dias, contados da solicitagdéo e da entrega pela CONTRATADA dos comprovantes de variagao dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto a CONTRATADA n&o apresentar a documentagéo solicitada para a comprovagao da variagao de custos; € IV. caso a CONTRATADA nao solicite o teajuste e/ou revisao de pregos nos prazos fixados acima, nao fara jus aos efeitos tetroativos ou, caso o Contrato esteja encerrado, operar-se-a a rentincia a eventual direito ao reajuste e/ou a revisao Paragrafo Quinto Se 0 processo de reajuste e/ou revisdo de precos n&o for concluido até o vencimento do Contrato, e este for prorragado, sua continuidade apés 0 reequilibrio econémico-financeiro ficara condicionada & manutengao da Proposta da CONTRATADA como a condigaa mais vantajosa para o BNDES, podendo este: |. realizar negociagéo de pregos junto & CONTRATADA, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados apds o reajuste e/ou a revisdo de pregos estiverem acima do patamar apurado no mercado; ou TAT Contrato OCS n° 085/2020 >| BNDES~ Contratante. BNDES Gontratada IBM BRASIL - INOUSTRIA, MAQUINAS E SERVIGOS LTDA. Ana Paula Soeiro de Britto Advogada - OAB/RJ 137.559 AUAULIC/GLIC3').
source_page('doc_ocs_085_2020',8,'oN Classificagdio do documento. ostensivo. & BNDES Unidade gestora’ AJT/ULIC I. rescindir 0 Contrato, mediante aviso prévio a CONTRATADA, com antecedéncia de 30 (trinta) dias, quando resultar infrutifera a negociagao indicada no Inciso anterior. Paragrafo Sexto Na ocorréncia da hipdtese prevista no Inciso I do Parégrafo anterior, a CONTRATADA fara jus a integralidade dos valores apurados no processo de reajuste e/ou reviséo de pregos até o término do Contrato, n&o podendo, todavia, reclamar qualquer indenizagao em razao da rescisdo do mesmo. CLAUSULA NONA - MATRIZ DE RISCOS O BNDES e a CONTRATADA, tendo como premissa a obtencao do melhor custo contratual mediante a alocagao do risco 4 parte com maior capacidade para geri-lo @ absorvé-{o, identificam os riscos decorrentes da relagaéo contratual 6, sem prejuizo de outras previsées contratuais, estabelecem os respectivos responsaveis na Matriz de Riscos constante do Anexo ill deste Contrato. Paragrafo Primeiro O reajuste de prego aludido na Matriz de Riscos deve respeltar o disposto na Clausula de Equilibrio Econémico-Financeiro deste Contrato. Parégrafo Segundo E vedada a celebragao de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade da CONTRATADA. CLAUSULA DECIMA - GARANTIA CONTRATUAL A CONTRATADA prestara garantia contratual, no prazo de até 10 (dez) dias Uteis, contados da convocagao, sob pena de aplicagao de penalidade nos termos deste Contrato, observadas as condig6es para a sua acsitagao estipuladas no Projeto Basico, no valor de R$ 941.355,79 (novecentos e quarenta e um mil, trezentos @ cinquenta e cinco reais e setenta e nove centavos), correspondente a 5% (cinco por cento) do vaior do prasente Contrata, que Ihe seré devotvida apés a verificagéo do cumprimento fiel, correto e integral dos termos contratuais. Pardgrafo Primeiro O prazo previsto para a apresentagdo da garantia podera ser prarragado, por igual periodo, quando solicitado pela CONTRATADA durante o respectivo transcurso, & desde que ocorra motivo justificado € aceito pelo BNDES. Contrata OCS n° 085/2020 ry] BNDES Contratante’: BNOES Contratada: IBM BRASIL - INDUSTRIA, MAQUINAS E SERVIGOS LTDA Ana Paula Soeiro de Britto Advogada - OAB/RJ 137.559 AJ/JULIC/GLICS').
source_page('doc_ocs_085_2020',9,'A Classiftcagéo do documento. ostensivo a) BNDE: Umnidade gestora AJ1/ULIC Paragrafo Segundo Em caso de alteragéo do valor contratual, prorrogagéo do prazo de vigéncia do Contrato, utilizac4o total ou parcial da garantia pelo BNDES, ou em situagdes outras que impliquem em perda ou insuficiéneia da garantia, a CONTRATADA devera providenciar a complementacao ou substituigao da garantia prestada no prazo determinado pelo BNDES ou pactuado em aditive ou em apostilamento, observadas as condigées originais para aceitagao da garantia estipuladas nesta Clausula e no Projeto Basico. Paragrafo Tercelro Nos demais casos de alteragéo do Contrato, sempre que 0 mesmo for garantido por fian¢a bancaria ou seguro garantia, a CONTRATADA deve obter do garantidor anuéncia em relagao a manutengéo da garantia, no prazo de 10 (dez) dias uteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se 0 garantidor a manter a garantia, cabe A CONTRATADA obter nova garantia no mesmo prazo, prorrogavel por igual periodo a critério do BNDES. CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA Alam de outras obrigagdes estabelecidas neste instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei n° 13.303/2016, ou que entrarem em vigor, constituem obrigagdes da CONTRATADA: |. manter durante a vigéncia deste Contrato todas as condigdes de habilitagao e qualificag&o exigidas quando da contratagaéo, comprovando-as sempre que solicitado pelo BNDES; Il comunicar a imposicdo a si,de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a inexigibilidade de licitagao; i. reparar, corrigir, remover, reconstruir ou substituir, 2s suas expensas, no total ou em parte, 0 objeto do Contrato em que se verificarem vicios, defeitos ou incorregdes decorrentes da execugao ou de materiais empregados; IV. reparar todos os danos e prejuizos causados ac BNDES ou a terceiros, nao restando excluida ou reduzida esta responsabilidade pela presenga de fiscalizag&o ou pelo acompanhamento da execucao por parte do Gestor do Contrato; V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre 0 objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir da CONTRATADA a comprovacao de sua regularidade; Vi. providenciar, perante a Receita Federal! do Brasil - RFB, comprovando ao BNDES, sua exclus4o obrigatéria do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar n° 123/2006, se a CONTRATADA, quando optante: Contrato OCS n° 085/2020 a! BNDE. Contratante: BNDES . 7 Contratada: IBM BRASIL - INDUSTRIA, MAQUINAS E SEAVIGOS LTDA. 9N7 Ana Paula Soeiro de Britto Advogada - OAB/RJ 137.559 AJAULIC/GLIC3 SBT').
source_page('doc_ocs_085_2020',10,'[Ae | Classificag&o do documento. ostensivo oa] BNDES Unidade gestora. AJ1/ULIC VIL. VU. Xl, XH. a) extrapolar o limite de receita bruta anual previsto no artigo 3° da Lei Complementar n° 123/2006, ao longo da vigéncia deste Contrato; ou b) enquadrar-se em alguma das excegdes previstas no artigo 17 da Lei Compiementar n° + 23/2006; permitir vistorias e acompanhamento da execugéo do objeto pelo Gestor do Contrato; obedecer as instrugdes e aos procedimentos estabelecidos pelo BNDES para a adequada execugdo do Contrato; designar 1 (um) preposto como responsavel pelo Contrato firmado com o BNDES, para participar de eventuais reuniées e ser o interlocutor da CONTRATADA, zelando pelo fiel cumprimento das obrigagdes previstas neste Instrumento; permitir ao Banco Central do Brasil acesso a termos firmados, documentos @ informagées atinentes aos servicos prestados, bem como as suas dependéncias, nos termos do § 1° do artigo 33 da Resolugdo CMN n° 4.557/2017; informar ac BNDES sobre a descontinuagao da comercializagéo do equipamento IBM Mainframe, modelo 214-ZR1, e de suas atualizagdes pela fabricante, com no minimo de seis meses de antecedéncia. garantir que o objeto do Contrato nao infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsavel pelos prejuizos, inclusive honordrios de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusacdo da espécie, podendo a CONTRATADA ser instada a intervir no processo CLAUSULA DECIMA SEGUNDA — CONDUTA ETICA DA CONTRATADA E DO BNDES A CONTRATADA e o BNDES comprometem-se a manter a integridade nas relagées publico- privadas, agindo de boa-fé e de acordo com os principios da moralidade administrativa e da impessoalidade, além de pautar sua conduta em preceitos éticos e, em especial, na sua responsabilidade socioambiental. Paragrafo Primeiro Em atendimento ao disposto no caput desta Clausula, a CONTRATADA obriga-se, inclusive, a: nao oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniaria ou de outra natureza, consistente em fraude, ato de corrupg&o ou qualquer outra violagado de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregadas, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazé-lo; impedir o favorecimento ou a participagao de empregado ou dirigente do Sistema 10N7 Contrato OCS n? 085/2020 @) BNDES Contratante: BNDES: Contratada IBM BRASIL — INDUSTRIA, MAQUINAS E SERVIGOS LTDA Ana Paula Soeiro de Britto Advogada - OAB/RJ 137.559 AJ/ULIC/GLIC3 —').
source_page('doc_ocs_085_2020',11,'BIBNDES sswca ate BNDES (BNDES e suas subsididrias) na execugdo do objeto do presente Contrato; lll. providenciar para que néo sejam alocados, na execugao dos servigos, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar 0 cénjuge, 0 companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau; IV. observar 0 Codigo de Etica do Sistema BNDES vigente ao tempo da contratacao, bem como a Politica de Canduta e Integridade no ambito das licitagdes e contratos administrativos e a Politica Corporativa Anticorrupgao do Sistema BNDES, assegurando-se de que seus representantes, administradores ¢ todos os profissionais envolvidos na execugao do objeto pautem seu comportamento e sua atuagao pelos principios neles constantes; e V. adotar, na execugdo dos servigos, boas praticas de sustentabilidade ambiental, de otimizagao de recursos, de redugao de desperdicios e de reducdo da poluigao. Pardgrafo Segundo O BNDES recomenda, 4 CONTRATADA, considerar em suas praticas de gestao a implantagao de programa de integridade estruturado, voltado a prevengdo, deteccdo e remediagéo da ocorréncia de fraudes e atos de corrupgao. Pardgrafo Terceiro Verificada uma das situagdes mencionadas nos incisos tl e Ill do Paragrafo Primeiro desta Cldusula, compete 4 CONTRATADA afastar imeciatamente da execugao do Contrato os agentes que impliquem a acorréncia dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuizo de apuragdo de sua responsabilidade, caso tenha agido de ma-ié. Pardgrafo Quarto A CONTRATADA declara ter conhecimento do Cédigo de Etica do Sistema BNDES, bem como da Politica de Conduta ¢ Integridade no ambito das licitagdes e contratos administrativos e da Politica Corporativa Anticorrupgao do Sistema BNDES, que poderao ser consultados por intermédio do sitio eletrénico www.bndes.gov.br ou requisitados ao Gestor do Contrato. Paragrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislagao vigente podem ser denunciados & Ouvidoria por qualquer cidadéo através dos seguintes canais: pagina na internet (www.bndes.gov.br/ouvidoria), correio (Caixa Postal 45054, CEP 20031-120, Rio de Janeiro ~ RU); e telefone (0800 702 6307) Contrato OCS n° 085/2020 Bb ay ontrato Contratante: BNDES ® BNDE Contratada: IBM BRASIL - INDUSTRIA, MAQUINAS & SERVIGOS LTDA Ana Paula So€iro de Britto Advogada - OAB/RJ 137.559 AJAULIC/GLIC3 “pa').
source_page('doc_ocs_085_2020',12,'4) Classificagao do documento: ostensivo. ®. BNDE: Unidade gestora’ AJ1/ULIC CLAUSULA DECIMA TERCEIRA - SIGILO DAS INFORMACOES Caso 0 CONTRATADO venha a ter acesso a dados, materiais, documentos é informagdes de natureza sigilosa, direta ou indiretamente, em decorréncia da execugao do objete contratual, devera manter o sigilo dos mesmos, bem como arientar os profissionais envolvidos a cumprir esta obrigacdo, respeitando-se as diretrizes e normas da Politica Corporativa de Seguranga da Informagado do BNDES. Paragrafo Unico Assim que solicitado pelo Gestor do Contrato, o CONTRATADO devera providenciar a assinatura, por seu representante legal e pelos profissionais que tiverem acesso a informagées sigilosas, dos Termos de Confidencialidade a serem disponibilizados pelo BNDES. CLAUSULA DECIMA QUARTA - OBRIGAGOES DO BNDES Além de outras obrigagdes estipuladas neste Instrumento, em seus anexos ou nas leis, vigentes, particularmente na Lei n° 13.303/2016, ou que entrarem em vigor, constituem obrigagSes do BNDES: |. realizar os pagamentos devidos 4 CONTRATADA, nas condi¢des estabelecidas neste Contrato; ll. designar, como Gestor do Contrato, Felipe Curty do Rego Pinto, que atualmente exerce a fungdo de coordenador de servigos da ATI/DESET/GPRO, a quem cabera 0 acompanhamento, a fiscalizagao e a avaliagao da execugao do servigo, bem como a liguidagao da despesa e o atestado de cumprimento das obrigagdes assumidas; lll. designar como Fiscal do Contrato, Sergio Oddone, analista de sistemas da ATWDESET/GPRO, que auxiliara o Gestor do Contrato no acompanhamento, na tiscalizagdo e na avatiagado da execugao do objeto; lV. alterar, quando conveniente, o Gestor do Contrato efou o seu substituto, por outro profissional, mediante comunicagao escrita a CONTRATADA; Vv. fornecer 4 CONTRATADA, quando solicitado ao Gestor do Contrato, cépia do Cadigo de Etica do Sistema BNDES, da Polltica de Conduta e Integridade no ambito das licitagées e contratos administrativos, da Politica Corporativa Anticorrupgao do Sistema BNDES e da Politica Corporativa de Sequranga da Informacgao do BNDES; VI. enviar A CONTRATADA, no inicio de cada més, o relatério de sub-capacidade do Mainframe em uso como principal; VIL. colocar & disposigao da CONTRATADA todas as informagdes necessarias a perfeita execucao do servigo objeto deste Contrato, e VHL. comunicar 4a CONTRATADA, por escrito: a) quaisquer instrugses ou procedimentos sobre assuntos relacionados ao Contrato; Contrato OCS n° 085/2020 4) ven7 fantrato nr Contratante: BNDES ® BNDES Contratada: IBM BRASIL —INDUSTRIA, MAQUINAS E SERVICOS LTDA. Ana Paula Soetro de Britto Advogada - OAB/RUJ 137.559 AJ/JULIC/GLIC3').
source_page('doc_ocs_085_2020',13,'@)BNDES Szsmesage b) a abertura de procedimento administrative para a apuragéo de condutas irregulares da CONTRATADA, concedendo-Ihe prazo para defesa; e ¢) aaplicagdo de eventual penalidade, nos termos deste Contrato. CLAUSULA DECIMA QUINTA - CESSAO DE CONTRATO OU DE CREDITO, SUCESSAO CONTRATUAL E SUBCONTRATACAO E vedada a cessdo deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissao, por parte da CONTRATADA, de qualquer titulo de crédito em raz4o do mesmo. Paragrafo Primeiro E vedada a sucess4o contratual, salvo nas hipdteses em que a CONTRATADA realizar as operagdes societarias de fus4o, cis&o ou incorporagao, condicionada aos seguintes requisitos: |. aquiescéncia prévia do BNDES, que analisara eventuais riscos ou prejuizos decorrentes de tal alteragdo contratual; e I. manutengao de todas as condigées contratuais e requisites de habilitagao originais, previstos no Projeto Basico. Paragrato Segundo Caso ocorra a sucess4o contratual admitida no Paragrafo anterior, o sucessor assumiré integralmente a posigao do sucedido, passando a ser responsavel pela execugao do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes. Paragrato Tercetro E vedada a subcontratacdo para a execugao do objeto deste Contrato. CLAUSULA DECIMA SEXTA — PENALIDADES Em caso de inexecucdo total ou parcial do Contrato, inclusive de descumprimento de exigéncia expressamente formulada pelo BNDES ou de inobservancia de qualquer obrigagao legal, bem como em casa de mora, sem motivo justificado, a CONTRATADA ficara sujeita as seguintes penalidades: |. adverténcia; ll. multa de até 10% (dez por cento), incidente sobre o valor global do Contrato, em virtude de qualquer descumprimento contratual, apurada de acordo com a gravidade da intragaa; e lll. | suspens4o temporaria de participagao em licitagao e impedimento de contratar com o BNDES, por prazo nao superior a 2 (dois) anos, apurado de acordo com a gravidade da intragaéo. Contrato OCS n° 085/2020 4) BN E Contratante. BNDES . | Contratada. {BM BRASIL — INDUSTRIA, MAQUINAS E SERVIGOS LTDA. 137 Ana Pauta Soeiro de Britto Advagada - OAS/RJ 137.559 AJAIULIC/GLIC3 Ds').
source_page('doc_ocs_085_2020',14,'a | Classificagéo do documento. ostensivo. [Dy BNDES Unidade gestora: AJT/ULIG Paragrafo Primeiro As penalidades indicadas nesta Clausula somente poderdo ser aplicadas apés procedimento administrativo, @ desde que assegurados o contraditério e a ampla defesa, facultada a CONTRATADA a defesa prévia, no prazo de 10 (dez) dias Uteis. Paragrafo Segunda Contra a decisdo de aplicagéo de penalidade, a CONTRATADA podera interpor o recurso cabivel, na forma e no prazo previstos no Regulamento de Formalizagao, Execugao e Fiscalizagao de Contratos Administrativos do Sistema BNDES. Paragrafo Terceiro A imposigao de sancdo prevista nesta Clausula nado impede a extingao do Contrato pelo BNDES, nos termos da legislagdo aplicavel e da Clausuta de Extingao do Contrato. Pardgrafo Quarto O total das multas aplicadas no poder exceder a 30% (trinta por cento) do valor global do contrato. Paragrafo Quinto A multa aplicada 4 CONTRATADA € 0s prejuizos causados ao BNDES serao deduzidos de quaisquer créditos a ela devidos, assim como da garantia prestada, ressalvada a possibilidade de cobranga judicial da diferenga eventualmente nao coberta pelos mencionados créditos. Paragrafo Sexto No caso de uso indevido de informagées sigilosas, observar-se-4o, no que couber, os termos da Lei n° 12.527/2011 e do Decreto n° 7.724/2012. Paragrafo Sétimo No caso de atos lesivos & Administragaéo Publica, nacionat ou estrangeira, observar-se-ao os termos da Lei n° 12.846/2013. Paragrafo Oitavo A sangao prevista no Inciso ill desta Clausuia também podera ser aplicada as sociedades ou profissionais que: 1, tenham sofrido condenagéo definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributes; IL tenham praticado atos ilicitos visando frustrar os objetivos da licitagéo; 147 Contrato OCS n° 085/2020 . Contratante BNDES y BNDES Contratada IBM BRASIL ~ iNDUSTRIA, MAQUINAS E SERVIGOS LTDA Ana Paula Soeiro de Britta Advogada - OAB/RJ 137.559 AJ/AJULIC/GLIC3 tS}').
source_page('doc_ocs_085_2020',15,'BIBNDES ous Baca ie Ill. demonstrem nao possuir idoneidade para contratar com o BNDES em virtude de atos ilicitos praticados. CLAUSULA DECIMA SETIMA — ALTERAGOES CONTRATUAIS © presente Contrato podera ser alterado, por acordo entre as partes, nas hipdieses disciplinadas no art. 81 da Lei n° 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que: las alteragées devem preservar 0 equilibrio econdmico-financeiro do Contrato; e ll. @ vedada a modificagao contratual que desnature o objeto da contratagao ou afete as condigées essenciais previstas no Projeto Basico (Anexo | deste Conirato). Paragrafo Primeiro Em ateng&o aos principios que regem as relagdes contratuais, nas hipdteses em que for imprescindivel a alteragéo deste Contrato para viabilizar sua plena execuc¢do, conforme demonstrado em processo administrativo, néo caberé a recusa das partes 4 respectiva formalizagao, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar. Paragrafo Segundo A parte que, injustificadamente, se recusar a promover a alteragao contratual indicada no Paragrato anterior, deveré responder pelos danos eventualmente causados, sem prejuizo das demais consequéncias previstas neste Instrumento e na legislagdo vigente. Pardgrafo Terceiro As aiteragées contratuais serao formalizadas mediante instrumento aditivo, ressalvadas as hipdteses legais que admitem a alteragao por apostilamento @ os pequenos ajustes necessarios A eventual corregao de erros materiais ou a alteragdo de dados acessdrios do Contrato, que poderao ser formalizados por meio epistolar. CLAUSULA DECIMA OITAVA - EXTINGAO DO CONTRATO O presente Contrato podera ser extinto de acordo com as hipéteses previstas na legislagao, convencionando-se, ainda, que é cabivel a sua resolugao: L em razo do inadimplemento total ou parcial de qualquer de suas obrigacgées, cabendo aA parte inocente notiticar a outra por escrito, assinalando-ihe prazo tazoavel para o cumprimento das obrigagdes, quando o mesmo nao for previamente fixado neste instrumento ou em seus anexos; ll. na auséncia de liberagao, por parte do BNDES, de area, local ou objeto necessario para a sua execugao, nos prazos contratuais; lll. em virtude da suspens4o da execugao do Contrato, por ordem escrita do BNDES, Contrato OCS n° 085/2020 45 BND: Contratante. BNDES . . Contratada: {BM BRASIL - INDUSTRIA, MAQUINAS E SERVICOS LTDA 15/17 Ana Paula Sdeiro de Britto Advogada - OAB/Ru 137.559 AJHULIC/GLIC3 wr').
source_page('doc_ocs_085_2020',16,'rN Classificagao do documento: ostensivo ®. BNDES Unidade gestora. AJ1/ULIC. por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensdes que totalizem o mesmo prazo; IV. quando for decretada a faléncia da CONTRATADA; Vv. caso a CONTRATADA perca uma das condigées de habilitagao exigidas quando da contratagao ; VI. na hipétese de descumprimento do previsto na Clausula de Cess&o de Contrato ou de Crédito, Sucessao Contratual e¢ Subcontratagao; VI. caso a CONTRATADA seja declarada iniddnea pela Unido, por Estado ou pelo Distrito Federal; VII. em fungao da suspensdo do direite de a CONTRATADA iicitar ou contratar com o BNDES; IX. na hipdtese de caracterizagao de ato lesivo a Administragao Publica, nos termos da Lei n° 12.846/2013, cometido pela CONTRATADA no processo de contratagaéo ou por ocasiao da execucao cantratual; X. em razao da dissolugao da CONTRATADA; Xt. quando da ocorréncia de caso fortuito ou de forga maior, reguiarmente comprovado, impeditivo da execucdo do Contrato; e XI em decorréncia de atraso, lentidao ou paralisagao injustificaveis da execugdo do objeto do Contrato, que caracterize a impossibilidade de sua conclus&o no prazo pactuado. Paragrafo Primeiro Caracteriza inadimplemento das obrigagdes de pagamento pecuniario do presente Contrato, a mora superior a 90 (noventa) dias, Pardgrafo Segundo Os casos de extingao contratual convencionados no caput desta Clausula deverao ser precedidos de notificagao escrita A outra partie do Contrato e de oportunidade de defesa, dispensada a necessidade de interpelagao judicial. CLAUSULA DECIMA NONA - DISPOSICGES FINAIS Este Contrato representa todo o acordo entre as partes com relagao ao objeto nele previsto. Paragrafo Primeiro Integram este Contrato o Projeto Basico, a Proposta, ¢ a Matriz de Risco, respectivamente, Anexos |, Hl, II ao presente Instrumente, no que com este nao colidir, bem como com as disposi¢ées legais aplicavels, observando-se que, ocorrendo conflitos de interpretagado entre as disposig6es contratuais e de seus anexos, prevalecera o disposto no Contrato e na legislagao ) B Ss 1617 Contrato OOS n° 085/2020 Contratante: BNDES 7 ® iN DE. Contratada: IBM BRASIL — INDUSTRIA, MAQUINAS E SERVICOS LTDA Ana Pauli’ Kairg de Britto Advogada - OAB/RY 137.559 AJAULIC/GLIC3 Se').
source_page('doc_ocs_085_2020',17,'4 Classificagdo do documento ostensiva @! BNDES (sie oce Sie em vigor. Paragrafo Segundo Caso haja contradigao entre os termos da Proposta da CONTRATADA (Anexo II) e 0 Projeto Basico, a Matriz de Risco, (respectivamente Anexos | e III), prevalecera o estabelecido nestes. Paragrafo Terceiro A omiss&o ou tolerancia quanto 4 exigéncia do estrito cumprimento das obrigagdes contratuais ou ao exercicio de prerrogativa decorrente deste Contrato nao constituira rentincia ou novagdo nem impedira as partes de exercerem os seus direitos a qualquer tempo. CLAUSULA VIGESIMA —- FORO E competente o foro da cidade do Rio de Janeiro para solucionar eventuais litigios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. As folhas deste Contrato sao rubricadas por advogada do BNDES, apenas para a conferéncia de sua redaco, por solicitagao e autorizagdo da representante legal que o assina. E, por estarem assim justos e contratados, firmam o presente Instrumento, tedigido em 2 (duas) vias de igual teor e forma, para um sé efeito, juntamente com as testemunhas abaixo. Rio de Janeiro, Aaa WAY de 2020 Fis BANCO NACIONAL DE DESENVOLVIMENTO ECONOMICO E SOCIAL - BNDES Herilmar Pompennayer Fir “ernando Passer Lavrado ere Chete de Departamento re ATUDESET ~ IBM BRASIL — INDUSTRIA, MAQUINAS E SERVICOS LTDA. Dexgara B. Ruyter Roaergos{1-3 ICPF OSS 345 2) 33 Testemunhas: Woy Se NamelCPF 3 ptatr KEES) BK Nome/CPF: 026 5592 17-0Z (ed tw. O16 P32 Contrato OCS n° 085/2020 >| BNDES Contratante. BNDES . Contratada. 1M BRASIL -INDUSTRIA, MAQUINAS E SERVIGOS LTDA A7N7 Ana Paula Soeiro de Britto Advogada - OAB/Ru 137.559 AUAJULIC/GLICS').
source_page('doc_ocs_085_2020',18,'Ac ANEXO 2 — ESPECIFICACOES TECNICAS Oa BNDES Classificagdo Controlado ate a cata de aprovagdo - Lei n® 12 527/11, art 7°. §3° Restrigae de Acesso Empresas do Sistema BNDES e IBM ANEXO 2 A IP — ESPECIFICAGOES TECNICAS 1 OBJETO Li. Aquisigao e instalagéo de solugao de processamento em ambiente de grande porte, com capacidade minima de 145 MSU, compreendendo Mainframe principal e de contingéncia, com garantia de 36 meses 1.2 Contratacao do servico de manutencao aos equipamentos por até 60 meses 1,3. Contratagdo de cess3o de uso de ficenga dos softwares z/OS, COBOL, DITTO e seus componentes para capacidade de 145 MSU por 24 meses. 14 Contratacdo do servico de suporte técnico para o software Workload Scheduler Server (IWS) por 24 meses. 15. Contratagdo do servico de telessuporte para os softwares 2/OS, COBOL, DITTO, Workload Scheduler Server (IWS) e seus componentes por 24 meses 2. DESCRICAO DO OBJETO 2.1. soLucAO DE PROCESSAMENTO DE AMBIENTE DE GRANDE PORTE 2.1.1. A solugdo de processamento de ambiente de grande porte deve ser composta por Mainframe principal e de contingéncia, ambos do tipo IBM Mainframe Business Class, modelo 214-2R1-3907-2R1 ou superior. 21.2. O Mainframe principal deve ser do tipo IBM Mainframe Business Class, modelo 214-ZR1-3907-NO3, ou superior, ter capacidade de processamento minimo de 145 (cento e quarenta e cinco) MSU e 1.166 (um mil, cento e sessenta & seis) MIPS 2.1.3. O Mainframe de contingéncia deve ser do tipo IBM Business Class, modelo z14- 2R1-3907-A01 ¢ ter a mesma capacidade do principal ficenciada como CBU (Capacity BackUp), 0 que permite: 2.1.3.1. Ser ativado para substituir o processamento do Mainframe principal por até cinco vezes durante a vigéncia do contrato. Essa ativagao permite o uso do Mainframe por até trés meses, totalizando o limite de uso de até 15 meses durante a vigéncia do contrato. Pagina 1 de 21 Elaborado por: i Revisado por! baa 4 \\ : Sega Oddone Marcio dos Sgnics Fernandes Febpe Cunff do Rego Pinto Radrige Simoes Camaia Leo Ana! sta ce Gist ATEDE GET.GPRO — Anabsra ce Si POESET-GPRA | Cosilenator is Semigt ATPDESEMGPRED Gesente ATEDESET GR 1 ae, a8 Mair Ss oy Mate 74244.').
source_page('doc_ocs_085_2020',19,'@: BNIDES 2.1.3.2. 2.1.3.3 ANEXO 2 - ESPECIFICACOES TECNICAS Classificagao Controtado ate a data de aprovacdo -Lein® $2 527/17 amt T™! 63" Restn¢ao de Acessa Empresas do Sistema BNDES e IBM Ser ativado para realizagdo de testes por ate 50 vezes durante a vigéncia do contrato. Essa ativacdo permite o uso do Mainframe para testes por até 10 dias, totalizando o limite de uso de até 500 dias durante a vigéncia do contrato Apesar da capacidade licenciada como CBU, assim como o Mainframe principal, o Mainframe de contingéncta também deve constituir um bem patrimonial da BNDCS, por isso, mesmo apds © encerramento do contrato, continuaré como ativo do BNDES. 2.1.4, Cada Mainframe deve possuir, no minimo, as seguintes caracteristicas técnicas 2.1.4.1. Ser novo e possuir 36 meses de garantia do fabricante 2.1.4.2. Ser compativel com a arquitetura de Mainframes [BM System 2. 2.1.4.3. Ser compativel com o sistema operacional 2/OS, versdo 2 2 ou superior, em modo LPAR (PR/SM}. 2.1.4.4. Permitir a definigao por hardware de no minimo 10 partigdes logicas independentes (LPARs} 2.1.4.5. Possuir 64 gigabytes de meméria principal! ativa e disponivel para uso nas LPARs. 2.1.4.6. Possuir os processadares listados na tabela a seguir {ou superiores), todos independentes um das outros: Quantidade | Tipo : 3 cp Para uso geral, totalizando, no minima de 145 MSU e 1 166 MIPS 1 ZuP Para processamento de cargas especials, sem nenhum tipo de controie de capacidade aplicado (ex capping) 2 | SAP (System Assist Processor) — L ss Papiria 2 de 2h Elaboratio por: Revisado por: Sergio Oddone Marcio doy’ Sathos Fernandes Felipe Gusty de Rega Pinto Rodnge Sundes Camara Lean Anansta de Sistemas ATROESF TOPRO Anarsta de SSlemas ATIDE SE TGPRO Coc deraatt te A ATINESE Dt PRUs erent ATEDESET OPK Mar fake Mat 653054 Ma 7a, a Mote cele “ve we').
source_page('doc_ocs_085_2020',20,'an ANEXO 2 - ESPECIFIGACOES TECNICAS Ds BNDES Classficagao Controiado ate a data de aprovagao - Len? 12 527411 art 7%, §3° Restri¢da de Acesso Empresas do Sistema BNDES ¢ IBM 21.4.7. Permitir a reconfiguracao lagica de memoria e canals entre as LPARs existentes, sem a paralisagao dos sistemas operacionals carregados nestas, 21.48 Possuir recurso que possibilite a utilzagdo de um mesmo canal por todas as particées logicas configuradas no equipamento (EMIF ou equivalente}, 2.1.4.9. Praver alta disponibilidade, através da redundancia dos seguintes componentes processador, fontes de almentacao e sistemas de ventilagao; 2.1.4.10.Admitir ahmentagdo eletrica a partir de duas fontes externas independentes, operando com tenses entre 200 e 220 valts, em corrente alternada com frequéncia de 60H2 Em caso de falha de uma das fontes ou em caso de interrup¢ao de alimentacao eletrica em uma das fontes, o equipamento devera continuar funcionando; 24411 Ter os recursos técnicos necessarios, reconhecidos e aceitos pela IBM, que permitam o licenciamento @ subscriggo de softwares nas modalidades Workload license Charge (WLC) @ Monthly License Charge (MLC). 215 Os Mainframes devem possuir as conexdes listadas (ou superiores) nas tabelas a seguir. 2.1.5.1. Para o Mainframe principal: pees neni cee an | | Quantidade | Tipo i anna Ce ed 12 OSA-Express6S 10 GbE Ethernet | Para acesso a rede do BNDES | a —- { 12 OSA-Express6S 1000BASE-T (2 placas) '' i | Configurada como ICC {integrated Console Controiler), paca ! rede de consoles e terminals Mainframe. }- — - _ - _— | 6 OSA-Express6S LOOOBASE-T | i Dispostas em placas independentes de 2 portas cada, para | | | acesso a rede | Pagina 3de 2t Elaborado por 4 a’ Revisado por wo tee Ab 4 7 Sern Onde Marcio 40s Santes Femandes. Feipe cunt fo Rego Pinta Rodnge S.mdes Camara Anal stat > pervs All DRGET Aca isla ie sore AL DES VOPR Logengenadir 2 5 eyo ATHEESE PRO areas Meet wor').
source_page('doc_ocs_085_2020',21,'©: BNDES ANEXO ? - FSPECIFICACGES TECNICAS Classificagao Controlado até a data de aprovagao - Lene" 12 527/14 an 7 §3" Resirigac de Acesso Empresas do Sistema BNDES e IBM Quantidade Tipo 10 FICON Express16 10KM LX : Dispaostas em placas com, no maximo, 4 portas cada, para conexdo a periféricos. Estas portas FICON deverdo ser do po Long Wave, com taxa minima de transferéncia de 16 Gbps e compativeis com as interfaces dos periféricos de grande porte em uso no BNDES, que utilizam interfacesde4Gbpse | 8 Gbps. FICON Express 16 SX Dispostas em placas com, no maximo, 4 portas cada, para conex4o a perifericos. Estas portas FICON deverdo ser do tipo Short Wave, com taxa minima de transferéncia de 16 Gbps 21.5.2. Para o Mainframe de contingéncia: Quantidade | Tipo 2 OSA-Express6S 10 GbE Ethernet Para acesso a rede do BNDES. 2 OSA-Express6S 1000BASE-T (2 places} Configuraca como ICC {Integrated Console Controller), para rede de consoles e terminais Mainframe 6 OSA-Express6S 1OQ00BASE-T Dispostas em placas independentes de 2 portas cada, para acesso a rede 10 FICON Express16 LOKM LX Dispostas em placas com, no maximo, 4 portas cada, para conex3o a periféricos. Estas portas FICON deverdo ser do tipo Long Wave, com taxa minima de transferéncia de 16 | Gbps e compativers com as interfaces dos perifericos de grande porte em uso no site de contingencia, que utiizam | interfaces de 8 Gbps : 8 FICON Express16 SX Dispostas em placas com, no maxima, 4 portas cada, para conex3o a periféricos Estas portas FICON deverdo ser do tipo Short Wave, com taxa minima de transferéncia de 16 Gbps e compatives com as interfaces dos perifericas de grande porte em uso no site de contingencia, que utilizam interfaces de 4 e 8 Gbps Pagina 4 de 31 Elaborada por: Revisado por: ! agi 4 & Sergio Oddone Mace dos Sitios Femandes Febpe Curty do Rego Pinto Roanigo Smdes Canaia ia Anaiaia ce S.stamas ATUDESEIPGPRO | Anawata ie Siyxemas’ ‘ATENE SE UGPRO Coemeradyr Je Setace ATPDESET GHRED theres: ATO: Ture, hry TGS" Matr D833 Mar OE De Mads 4s').
source_page('doc_ocs_085_2020',22,'- ES TECNICAS ot BNIDES ANEXO 2 - ESPECIFICACOES TECNICA‘ 2.1.6. 2.1.7. 2.2. 2.2.1, Classificagao Controlade ate a data de aprovagdo - Lern® 42 827/11 art 7, hae Restrigdo de Acesso Empresas do Sisterra BNDES e IBM A contratada deve fornecer rack especifico para cada um dos Mainframes, compativel com o padrda de datacenter de 19 (dezenove) polegadas Cada Mainframe deve possuir pelo menos um console de gerenciamento de hardware (Hardware Management Console - HMC) independente, na forma de gabinete tipo rack, padrao 19 polegadas, acompanhado de todos os componentes necessdrios ao seu funcionamento, tais coma cabos, monitor, adaptadores, teclada, mouse, switches, etc. 2.17.1. Os HMCs devem ser instalados nos mesmos racks dos Mainframes. A CONTRATADA deve entregar todos os itens que compéem a solucdo no prazo de até 30 (trinta) dias corridos a contar da convocacdo do BNDES 2.18.1. Os enderecos de entrega e restricdes de entrega sao descritos na secdo 4. 2.1.8.2. Os itens de hardware fornecidos pela Contratada deverdo ser entregues acompanhados de seus respectivos acessdrios necessarios para a instalagdo ¢ operacdo de todos os seus componentes. Alem disso, deverao ser entregues todos os manuais de instalagdo, configuracao e operagao. 2.1.8.3. Apdos a entrega e conferéncia de todos os itens que compéem a solucdo pela Comissdo de Recebimento, cada equipamento sera recebida provisoriamente mediante a emissio do Termo de Recebimento Provisdrio do equipamento. INSTALAGAO DA SOLUCAO O servico de instalagda da solugdo de processamento em ambiente de grande porte, composta por Mainframe principal e de contingéncia, € de responsabilidade da CONTRATADA e deve observar os seguintes requisitos 2.2.1.1, compreende as operagées de movimentacgao, montagem, conexdo a rede elétrica, instalacdo, configuracdo e testes dos itens que compoem a solugdo, conforme pracedimentos definides pelo fabricante, 2.2.1.2. deve ser concluido no prazo de até 30 (trinta) dias corridos, a contar da data de emissdo do Termo de Recebimento Provisdrio de cada Equipamento, Pagina Sue 2b Elaborado por . Revisado por Mlos Femandes as ASLNRSE TPR 6% Man CFs at i Mares 08 5 ao ATHDE SEL GPRC Serante AT why ily to Rego P-nto Redngs Simpes Cama: y ahs ort').
source_page('doc_ocs_085_2020',23,'ai ANEXO 2 - ESPECIFICAGOES TECNICAS Os BNDES Classificagao Controtado ate a data a& aprovacae - Lene’ 12 827/11 ant 7°. §3” Restrigao de Acesso Empresas do Sisiema BNDES e IBM 2.2.1.3. deve ser prestado no interior dos datacenters localizados nos enderecos mencionados nos itens 4.1e 4 2; 2.2.1.4. deve ser realizado corn o acompanhamento e supervisdo de uma equipe técnica designada pelo BNDES, observando as noarmas e procedimentos internos relatives a utilizagdo e acesso aos respectivos datacenters; 2.2.1.5, deve ser prestado em dias e hordrios previamente estipulados pelo BNDES, podendo inclusive acorrer fora do horario comercial e/ou em dias ndo uteis, de modo a minimizar o impacto na disponibilidade do ambiente computacional do BNDES, 2216. deve contemplar a execugao de todos os testes necessdrios 2 validacdo do funcionamento dos itens de hardware e software que compdem a solucao, 2.2.1.7. deve incluir as verificagdes da adequabilidade dos pontos de alimentacdo eletrica que serdo utilizadas. 2.2.2. A CONTRATADA deve conectar e garantir a compatibilidade dos itens da solucdo aos demais perifericas que compdem o parque tecnologico do BNDES. 2.2.2.1. Para o Mainframe principal. a. Um subsistema de armazenamento de dados em disco IBM DS 8870; b. Um subsistema de armazenamento de dados em cartucho 1BM 753500 c. Um subsistema de virtualizacao de cartuchos IBM 187700 d. Uma controladora C06 para gravacdo de fitas 3592 22.2.2. Para o Mainframe de contingéncia a. Um subsistema de armazenamento de dados em disco IBM DS 8870. b. Um subsistema de armazenamento de dados em cartucho IBM TS$3500. c. Um subsistema de virtualizagao de cartuchos 18M TS7700. Payne Gde zt Elaborado por. 4 Revisado por. Sergo Oddone Marcia a fen femandes Falipe Suny do Rege Pinto Rodnge Simaes Cama (3ae eATIIESETOPRO Anatsta ae stemds ATIDESETCPRO — Counfenatot te Servagc ATEDESELGPRS Sarat ATEBUSE Davee oes Mal OBER Aa TES Mak ggtas ” SB').
source_page('doc_ocs_085_2020',24,'Ll ANEXO 2 - ESPECIFICAGOES TECNICAS Da BNDES Classtinagao Controlado ate a data de aprovagao - Lern? 12 527/1t art 7°. §3° Restngde de Acesso Empresas do Sistema BNDES 2 IBM d. Uma controladora CO? para gravagdo de fitas 3592. 2.2.2.3. Acriterio do BNDES, a conexao a estes periféricos podera ser realizada diretamente ou através de um switch SAN, 2.2.3. Apos a instalacdo bem sucedida da solucdo (principal e contingéncia) e validacao das funcionalidades pela Camissdo de Recebimento, 0 BNDES emitira o Termo de Recebimento Definitivo da solugao. 2.3. GARANTIA E SERVICO DE MANUTENCAO 00S MAINFRAMES 2.3.1. A garantia e o servigo manutengao consistem na realizagdo de reparos e na substituigdo de qualquer pega, componente ou acessério dos Mainframes que compdem a sotucdo, com o objetivo de garantir a perfeita operacdo da solugdo, 2.3.2. Oservico de manutengdo também engloba. 2321. A abertura e acompanhamento de chamados tecnicos referente ao Mainframe, Suas pecas, componentes @ acessdérios, bem camo define nivel de servigo para inicio de atendimento e resolugao dos problemas relatados nesses chamados. 2.322. Os servicas de atualizagdo e corregdes de componentes de microcddigos e@ firmwares do Mainframe contratado, bem como o eventual acesso aos laboratorios de fabrica da IBM, de modo a manter o equipamento em plena operagao 2.3.3. Durante o perioda de garantia, caso um dos Mainframes fornecidos nao funcione de acordo com as especificagées ou apresente sucessivas falhas que nado possam ser resolvidas, a CONTRATADA deve substitui-lo por um novo equipamento, equivalente ou superior, observando o prazo estabelecida no item 6.2. 2.3.4. Durante o perioda de vigéncia do servico de manutencdo, a CONTRATADA deve substitu qualquer pega, componente ou acessdrio que apresente defeitos, vicios de arigem ou de projeto, independentemente da vigéncia da garantia do fabricante, observando que: 2.3.4.1. As pegas, componentes e€ acessérios a serem substituidos devem ser providenciados pela Contratada, que arcara com todas as despesas referentes inerentes a substituicao, tals como transporte, tributes, seguros e quaisquer outras. Pagina 7 de 2 Blaborade por. . Revisado por . ‘ fa iy ~ Rhy a tee £ ~ Seng a Oadone Marco dosSanjos Fernandes Felipe Curty de Rege Pinto Rodnga Simges Camas [ear Avabsia ce S sings 4 SEV CPR Avaieis te Ste TERT GPRD Coradenadar de Sas ose ATUDESE TCP RO Tarant ATIDE SF FCP re faa EY Mae ye tye Mar ca 28 ME TGS « We').
source_page('doc_ocs_085_2020',25,'CT ANEXO 2 ~ ESPECIFICACOES TECNICAS Os BNDES Classificacdo Controlado ate a data de aprovagaa - Lein? 1227/11. art 7° §3" Restricao de Acesso Empresas do Sistema BNDES e iEM 2.3.4.2, Todas as pecas, componentes e acessdrios utilizados ou substituidos nos reparos devem ser originais € possuir, no minimo, o mesmo desempenho e caracteristicas daqueles originalmente fornecidas. 2.3.4.3. No caso de descontinuidade do modelo de pega, componente ou acessdrio a ser trocado, a CONTRATADA devera efetuar a reposicdo por outro de modelo compativel com os demais elementos do equipamento, e que possua especificagdes tecnicas iguais ou superiores a0 daqueles descontinuados. 2.3.4.4. O tempo necessario ao recebimento das pecas, componentes ou acessOrios nao serd descontado do tempo para resolugdo do chamado, pata efeito de avaliagdo dos nivels de servico. 2.3.5. Agarantia e o servica de manutengdo devem: 23.5.1. Ser prestados pelo fabricante dos Mainframes. 2.3.5.2. Ser prestados por técnicos especializados da CONTRATADA e com as qualificagdes técnicas apropriadas para exercer as atividades demandadas; 2.3.6. A CONTRATADA deve realizar manutencgdo preventiva, ou seja, sempre que possivel, agendar com o BNDES e realizar a manutencdo antes que as Mainframes fiquem indisponiveis ou tenham o seu desempenho significativamente reduzido. 2.3.7. Amanutencao preventiva deve: 2.3.7.1, Ser agendada com antecedéncia minima de 24 horas quando nao implicar na indisponibilidade ou interrup¢sa do funcionamento do Mainframe 2.3.7.2. Ser agendada com antecedéncia minima de 72 horas quando implicar na indisponibilidade ou interrupgdo do tuncianamento do Mainframe. 2.3.7.3, Ser realizada em dia e horario previamente acardado com o BNDES, inclustve nos finais de semana ou nos horarios de baixo uso do Mainframe. 2.3.8. O servico de manutencdo deve incluir o acionamento autamatico do suporte técnico (coll-home) para os Mainframes, através da internet, por meio de utilizacdo de canal seguro e criptografado, fazendo com que a Contratada seja Pagina Bae 21 @laborado por: Revisade por ‘ sero, . te yl ; Sergio Gudone Marco dosAanths Fernandes Felipe Curty do Regs Pinto Anabsig ve festeras ATHEESET GPRD Avaista de Sigler THESE TGPRO —serdamadar te BOSE NORA NWie= late ENR M, “SBT').
source_page('doc_ocs_085_2020',26,'BS BAIDES ANEXO 2 - ESPECIF ICAGOES TECNICAS 2.3.9 2.4. 2.4.1, 2.4.2. 2.43. Elaborado por’ Serge Gudare Marcio do Arai (te 90% Classficagdo Cortrolade até a data d2 aprovagdo - Lena’ $2 527/11 ad mH Aor Restncac de Acesso Empresas do Sistema BNDES e 1BM contatada automaticamente em ocorréncia de fathas e providencie a solugao dos problemas. As intervencdes para manutengao devem conservar oS equipamentos em condigdes normais de funcionamento, bem camo restaurar estas condigdes em caso de falhas, compreendendo: reparo ¢ prevengdo de quebras ou defeitos, regulagens, ajustes mecanicos ¢ eletrdnicos, lubrificagées, limpeza interna, teste geral de operagdo, substituigdo de pecas defeituosas, gastas ou quebradas pelo uso normal e@ correcdofatualzagéo de microcodigos c firmwares. CESSAO DE USO DE LICENCA DOS SOFTWARES 2/OS, COBOL, DITTO E COMPONENTES O licenciamento tera como base a capacidade de processamento da solugao, que é de 145 MSU Além do Mainframe principal, o licenciamento deve contemplar o Mainframe de contingéncia sem custos adicionais, visto que ele é licenciado em modo CBU, portando esta normalmente desligado. 2.4.2.1. Osoftware do Mainframe de contingéncia deve estar licenciado para a execugdo de testes, respeitando o limite de uso aplicado na modalidade CBU 2.42.2, O software do Mainframe de contingéncia deve estar licenciado caso ocorra falha do Mainframe principal que enseje a ativacdo do Mainframe de contingéncia, respeitando o limite de uso aplicado na modalidade CBU A modatidade de cobranga usada na cessdo de uso de licen¢a dos softwares 2/05, COBOL e seus componentes é a Sub-Capacity AEVWLC {Advanced Entry Variable Workload License Charges) Nesta modalidade de cobranga, o valar a ser pago mensalmente & baseado na maior media de consumo de processamento de um periodo de quatro horas consecutivas aferida no més, limitada a capacidade plena do Mainframe. 2.4.31. Caso o BNDES aplique procedimento para redugdo de capacidade, chamado capping, a nova capacidade passa a fimitar o valor a ser pago referente aquele més. Pagina dae 21 Revisado por. ATES VGPRO Courttadar ae Sevy: ATTDESET-OPRS ATEDESETGPRO — dnalsta te S 5 oe Mano Rt SS albs Fernandes Fehpe Curty da Rego Pinto Radega Sintées Camara Leds, rrsemadT EP SPR y, WEL').
source_page('doc_ocs_085_2020',27,'~~ ANEXO 2 - ESPECIFICACOES TECNIGAS Os BNDES Ciassiticagao Contolado ate a data dé aprovagan -Lern’ t2527/14 art oe §38 Restrig¢aa de Acesso Empresas do Sisterna BNDES « IBM 2.4.4, A modalidade de cobrancga usada na cessda de uso de licenga referente ao software DITTO, a modalidade de cobranga aplicada é a TWLC (Tiered Entry Workload License Charges). Nesta modalidade o valor mensal cabrado é fixo, independente do cansumo efetivo do equipamento. 2.4.5. As duas modalidades de cobranca, AEVWLC e TWLC, abarcam tambem o servico de manutencao e suporte tecnico (5&5), possibilitando ao BNDES efetuar chamacos telefanicos e receber suporte técnico remoto, atualizagdes de subversdes e correcdes dos softwares licenciados. 2.5. SERVICOS DE SUPORTE TECNICO AOS SOFTWARES 25.1, © servico de suporte técnico (5&5) contempla os softwares da IBM: z/OS, COBOL, DITTO, Workload Scheduler Server (IWS) e demais componentes ec permite que o BNDES: 2.5.1.1. Abra chamados para resolucdo de problemas, pedido de informagdes e esclarecimento de dividas; 2.5.12. Receba atualizagées dos softwares, contendo dentre outros, as correcdes de bugs, correcdes de seguranca e novas funcionalidades disponiveis nos softwares, 2.5.1.3. Acesse os codigos-fonte ou executdvels das ultimas versdes e@ subversdes dos softwares. 2.5.2, Oservico telessuporte deve permitir a abertura de chamados com, pelo menos, os seguintes objetivos 25.2.1. Auxilio na investigacado de causa raz de problemas ocorridos (atraves, por exemple, da interpretagao de “traces” e “dumps’), 2.5.2.2. Orientagdo a respeito de instalacdo, atualizagdo e configuragao de software IBM no grande porte, ¢ 2.5.2.3. Onentagdo sobre uso e configuragdo de componentes fisicos (hardware) do ambiente de grande porte, quando este esta correlacionado a algum software IBM instalado 2.5.3. A prestagdo dos servicas de suporte técnico ($&5) e telessuporte deve ser feita por meio de contato telefénico au em site disponibilizado pela BM Pagina 16 Me 21 Elaborado por. wr aye Sergio Oddone Maran 9: tos Anatsta ie ustatras ATEDESETAGh iT) Avalisa de Geuternda At tas inaht a Maw G Revisado por an Rego Pept Rodngn Sundes Camara baa: ATW! PPR Teter AP TCSE TET | 1 Mar has a “SR').
source_page('doc_ocs_085_2020',28,'ANEXO 2 - ESPECIFICAGGES TECNICAS ey 7 Os BNDES Classificagao Controlado ate a data de aprovagao - Lenn? 12 $2711. art 7° ga Restrigdo de Acesso Empresas do Sistema BNDES e IBM 2.5.4. OS 3.1, 3.2 softwares IBM instalados no Mainframe do BNDES encontram-se atualmente nas seguintes versdes: Software Versado 2/0$ 2.2 coBoL 5.2 DITTO 13 IWS Server 9.3 2.5.4.1. Caso os softwares sejam atualizados para novas versdes devidamente suportadas pela IBM, a IBM de suporte tecnico (S&S) e teles: ve continuar prestando os servicos de suporte para as novas versdes, sem custos adicionais ou qualquer prejuizo para o BNDES. VIGENCIA O prazo de vigéncia do contrato sera de 60 meses a contar da data da assinatura, sendo: 3.1.1. 36 meses de garantia, contado Recebimento Definitive da soluca § a partir da emissao do Termo de 0; 3.1.2. até 60 meses para 0 servico de servico de manutencao de equipamenta, cuja prestacdo se inicia a partir da ativacdo da solucao, ¢ 3.1.3. 24 meses para a cessdo de uso de licenca, servico de suporte e telessuporte dos softwares da | prorrogaverss até que se atinja assinatura do contrato, A data de ativagdo da solugdo deve equipamentos {principal e cantingéncia) 3.2.1. @ Mainframe principal é consi BM, a partir da ativacdo da solucgdo, a limite de 60 meses, a contar da ser considerada quando ambas os forem ativados, sendo que: derado ativado quando a LPAR de produc¢So for tberada para accesso dos colaboradores do BNDES; e 3.2.2. o Mainframe de contingéncia é considerado ativado quando estiver recebendo as replicagdes da LPAR de praducao do Mainframe principal Elaborado por. Anatase i Marcie dos A Fermancdes Anaysta we Stamnes! AT EOE IE GOR Ma as Pagina bide 21 _ _ Revisado par: ‘ ARS Feupe Cury dé Rage Pinto Rodnge Simges Camara Led OOMPAICE J OPES ALLE Se T''BREY Leaten le Eyl recon woe').
source_page('doc_ocs_085_2020',29,'OLBAIDES ANEXO 2 ~ ESPECIFICACOES TECNICAS 41 42 43 5.1 5.2 5.3. Giassificagao Controlado até a data de aprovacac - Lern® 12 £27741 an 7° §3° Restrigao de Acesso Empresas do Sistema BNDES e 18M ENTREGA E LOCAL DA PRESTACAO DE SERVICO Para o Mainframe principal, a entrega deve ser realizada em dias uteis, no periodo de 10 as 18h, no datacenter principal do BNDES, situado a Avenida Republica do Chile n¥ 100 — Centro — Rio de Janeira ~ RU, Para o Mainframe de contingéncia, a entrega deve ser realizada em dias uters, no periodo de 10 as 18h, em datacenter a ser indicado pelo BNDES em um raio de 100km do datacenter principal, descrito ne item 4.1. 42.1. Atualmente, o datacenter alternatwo do BNDES é no espaco da IBM — BCRS - MASL, situado a Avenida Pasteur n®? 138 -Botafogo — Rio de Janeiro ~ RI. Os servicos de manutencdo dos Mainframes, cessdo de uso de ficenca de software, suporte técnico e telessuporte dos softwares devem ser prestadas nos enderecos descritos nos itens 4 1e 42 4.3.1. Caso considere vantajoso, o BNDES se reserva a alterar o focal do datacenter principal ou alternativo para outro local, ndéo ultrapassando 100 km das dependéncias do BNDES (Av. Republica do Chile, 100) 4.3.2. Caso o BNDES altere o endereco dos datacenters, a CONTRATADA deve continuar oferecendo os servicos sem custo adicional para a BNDES e sem prejuizo dos niveis de servico. CONDICOES DE PAGAMENTO © faturamento referente a aquisigdo da solugdo pode ser realizado apos a emissdo do Termo de Recebimento Provisério na entrega de cada equipamento @ 0 pagamentoa referente 4 aquisi¢do da solucdo sera realizado apos a ernissao do Termo de Recebimento Definitive da solugao. O pagamento referente ao servico manutengdo dos Mainframes, cessdo de uso de licenca de software, suporte técnico e telessuporte dos softwares sera realizado a partir do inicio de vigéncia de cada servico (detathada no item 3.lie sera efetuado em até 60 parcelas mensais e sucessivas até o final da vigéencia do contrato, sempre no més subsequente ao periodo de referéncia. O pagamento referente ao servico de cessao de uso de licenca de software é limitado a capacidade utilizada, conforme descrito no item 2.4.3. A parcela Pagina tide 21 Elaborado por: Revisado por. i; . Vee . f wot abs Sergio Oddone” Marcie dos) Fermandes Felipe Gurty de Rega Pints Ajsalis''a de Sialumas ATYDEGETGPRO — Apaista de Sister VDESE GPR weedaradie de Garagh ATE Sib LPG Hate Tas Man ia Mal OR EP he').
source_page('doc_ocs_085_2020',30,'A ANEXO 2 ~ ESPECIFICAGOES TECNICAS Os BNDES Ciassificagdo Controiado ate a data de aprovagao «Ler n? 12 527-11. art 7" §3” Restigde de Acesso Empresas do Sistema BNDES e IBM mensal é calculada com base na capacidade efetiva maxima do equipamento em uso 2 meses antes do més de referéncia (N-2), sempre a partir do dia dois de cada més 54 Para toda efetivag3o de pagamento, a Contratada devera apresentar no minimo 2 {duas} vias do documento fiscal, quando emitido em papel, ao Protocolo do Edificio de Servigas do BNDES no Rio de Janeiro — EDSER), localizado na Avenida Republica do Chile n° 100, Terreo, Centro, Rio de faneiro, CEP 20031-917, no perioda compreendido entre 10:00 e 18:00 horas, ou encaminhar o documento fiscal, quando emitido eletranicamente, a caixa de e- mail nfe@bndes.gov br. O documento fiscal devera ser apresentado com antecedéncia minima de 10 (dez) dias Uteis, contados da data de seu vencimento, e conter sempre o numere do contrata. 5.5. OBNDES efetuara o pagamento da objeto do contrato por meio de crédito em conta bancaria em até 10 (dez) dias uteis, a contar da data de apresentacaa da nota fiscal. 56 As faturas serao analisadas pelo Gestor do contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisdo, cabendo a Contratada, caso sejam encontradas divergéncias, emitir novas faturas com o valor correto ou comprovar a corregdo dos valores contestados pelo BNDES. 5.7 No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias Uteis, ou ainda as em que, nos casos de serem contestadas pelo BNDES, seya comprovada a corregao dos valores, sera facuitado a Contratada emitir novo documenta de cobranca com nova data para pagamento, respeitando o prazo minimo de 10 (dez} dias uteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada. 5.8 Havendo erro na Nota Fiscal/Fatura ou circunstancia que impeca a liquidacdo da despesa, aquela sera devolvida 4 Contratada e o pagamento ficard pendente até que a mesma providencie as medidas saneadoras. Nesta hipdtese, o prazo para pagamento inictar-se-A apds a regularizagdo da situagdo ou reapresentagao do documento fiscal, néo acarretando qualquer 6nus para o BNDES Pagina lide 21 Efaborada por Revisade por . on : Seg-o Oddone Marcin dog Saiftes Fernandes Fp Rego Pinto Radngo Simoes Caras iar aa ATED at PAGSPRE: Anaysta te Sidlemas ATLOESE -GPRU Sncdenator TUDESETIGHRO Fiore ATE ee Mar bse # N').
source_page('doc_ocs_085_2020',31,'ost ANEXO 2 - ESPECIFICAGGES TECNICAS Os BNDES Classificagao Cantrolade ate a data de aprovagde - Len 12 527/11 an 7° ga" Resing4o de Acesso Empresas do Sistema BNDES e IBM 5.9. As atividades que devam ser realizadas exclusivamente pela equipe do BNDES nao poderao ser faturadas pela Contratada. 6. ACORDO DE NIVEL DE SERVICO 6.1, Ao abrir um chamada técnico, o BNDES deve classifica-lo de acorda com a severidade, conforme detalhado na tabela a seguir: Severidade e Descricao Critica Falha critica {ou risco iminente} que comprometa o funcionamento do equipamento ou software incorrendo em ® tndisponibilidade (total ou parcial) do servigo ou ambiente. * Desempenho excepcionalmente abaixo do usual que impossibilite o uso | razoavel do equipamento = falha que ocasione perda de dados e seja necessaria a recuperacao via Copia | de seguranca Alta Falha grave que comprometa o funcionamento do equipamento, software ou componente incorrendo em « Falha de componente redundante critico resultando na farmacao de ponte Unico de fatha. e Software ou componente indisponivel ou com funcionamento comprometido | | « Impacto moderado no ambiente :@ Desempenho abaixo do esperado. » Média Problemas com solugdo de contorna disponivel c que pouco impactam 0 50 OU ao desernpenho do equipamento, por exemplo: « Falha em canal de comunicacdo redundante que nao impacte a utilzacgdo dos equipamentos. : 1 « Problemas que criam algumas restrigdes a operacao do sistema Pagina l4dte 21 Elaborado por: Revisado por. a a jh Sergi Oudene Marcio doa Hos Fernandes Feline Qurty da Rego Pints Rednge Simdes Camara Lean ts Sistemas ATLOESETSPRG — Arciat ema ATYDESETGPRO: Countetador ATLLESE DORR EY Gaede AT DESE ott. Man tae” Mae EGA than fs tas) dai te').
source_page('doc_ocs_085_2020',32,'a ANEXO 2 ~ ESPECIFICAC GES TECNICAS Da BNDES Classiicagae Controtade ate a data de aprovagao - Lesn? 12 527.11 art 78, §2° Restricac de Acessa Empresas do Sistema BNDES e [8M Severidade e Descrica0 Baixa | I | | Demais assuntos sem impactos ao uso e operacdo do equipamento ou | software, incluindo servicgos de configuragéo, resolugéo de duvidas e| infarmagées adicionais | 62 A CONTRATADA deve garantir os Niveis Minimos de Servica definidos na tabeia abaixo para o servico de manutencao do Mainframe principal: Inicio para o Limite | '' Severidade Regime | atendimento Resolucao Anual i i eee nee - fe. a ceenece ene oe tedfeneee cei cece cee cen cama tartans ee See ee i 24x7 4 horas 10 horas 2 { Alta 24x? 4 horas 10 horas 5 Media 9x5 1dia 5 dias 10 Baixa 9x5 dda 7 dias - 6.3 A CONTRATADA deve garantir as Niveis Minimos de Servico definidos na tabela abarxo para o servigo de manutengao do Mainframe de contingéncia: | Inicio para o | Limite Severidade | Regime | atendimento Resolugdo =| Anual | Critica 24x? - 4 horas : | 24 horas 2 “al Alta 24x7 4 horas 24 horas 5 (Media x5 lda”~*~S ws 64 ACONTRATADA deve garantir os Niveis Minimos de Servigo definidos na tabela abaixo para o servico de suporte tecnico e telessuporte dos softwares: i Inicio para o | Limite ''Severidade | Regime {| atendimento Resolugéo = Anual ! '' Critica 24x7 1 horas - 2 : | Alta | 24x7 2 horas - | Média 9x | 4 horas 10 Barxa 9x5 11 horas - - Pagiee 15 de 22 Elaborado por - Revisado por SBPRO Goorterader ae Serie ATICESET CPRO Gerente ALLOESE 1 LI Mah erry ai aene Ferrarges Felipe Cumy 46 Rego Pints Roango Simoes Camara bet Qe’ et DRY').
source_page('doc_ocs_085_2020',33,'BL BNDES ANEXO 2 - ESPECIFICACOES TECNICAS 6.5. 65.1 652. 6.5.3 6.5.4. 655 6.6 661. 662. Classificagae Controiado ate 3 data de aprovacae - Lei n? 1252744 art 7 ga Restrieas de Acesso Empresas do Sistema BNDES e IBM Os Niveis Minimas de Servico serao apurados pelo BNDES durante a prestacao do contrato e devem observar que: Os prazos de atendimento e resolucdo sdo contados a partir da abertura do chamado técnico pelo BNDES. Os prazos em regime 24x7 so cantabilizadas de forma continua, independente do horario, dia da semana ou fertado. Ja os prazos em regime 9x5 sdo contabilizados apenas em dia Uteis (considerando apenas os feriados nacionais), das 10h as 19h (horarto de Brasilia). Os limites anuais se referem ao numero maximo de ocorréncias toleravers pelo BNDES — ocorréncias acima do tolerado implicaram em ajustes de pagamento adicionais, conforme deserito no item 7.2 Uma vez que os servi¢os serdo prestados em regime ininterrupto, os tempos de solugdo seréo computados normalmente, mesmo fora do hordrio comercial (compreendido entre 9h e 18h) e em fins de semana e feriados O atendimento dos chamados técnicos deve ser considerado resolvido somente quando o problema que ensejou a abertura do chamado for resolvido. O estabelecrmento do instante de resolucdo do problema é realizado pelo BNDES apos analise do relatorio do tecnico da Contratada que realizar a intervencao no equipamento Entende-se como resolucdéo do problema a corre¢do do defeito ou a implementagao de soluggo de contorno para o retarno dos equipamentas a operacdo. O intervalo de tempo em que o chamado tecnico ficar dependendo exclusivamente de acoes do BNDES, tats como alocacdo de colaborador para acompanhamento do procedimento ou fornecimento de informacées, nado sera considerada no tempo para resolugao do chamado para efeito de avaliacao dos niveis de servico Para o servico de manutencio das Mainframes O atendimento dos chamados técnicas cam severidade Critica ou Alta deve ser obrigatoriamente presencial (on-s:te) e o micio do atendimento @ considerado no momento de chegada do técnico da CONTRATADA ao BNDES. O atendimento dos chamados tecnicos com severidade Média e Baixa pode ser realizado através do telefone ou e-mail quando nao for necessaria a realizagado Pagina 16 de 21 Elaborado por Revisade por . Feit ad 5 i i Marcio act tos Femancdes Falipe Curly do Rego Pinto Anaista to Syttamas ATEDE GET GPRM Scavde ater ty Ser i " Mair tng es sag oe').
source_page('doc_ocs_085_2020',34,'bi BAIDES ANEXO 2 - ESPECIFICACOES TECNICAS. Classificagado Controiado ate a data de aprovagdo Leen? 12 527/11 art 7° 93” Restrigdo de Acesso Empresas do Sistema BNOES ¢ iBM de procedimentos presenciais. QO imcto do atendimento é& considerado no momento do contato efetuado pelo tecnico da CONTRATADA 6.6.3 O tempo necessario ao recebimento das pecas de reposicao nao sera descontado do tempo para resalucao do chamado, para efeito de avaliacdo dos niveis de servico 67 A CONTRATADA deve atuar de forma preventiva para evitar a abertura de chamados tecnicos em quantidades superiores ao nivel de servico acordada 68 A CONTRATADA deve disponibilizar portal e atendimento telefénico para abertura e acompanhamenta de chamados técnicas, em regime de 24 horas por sete dias (24 x 7), inclusive em feriados e finais de semana. 6.9. A CONTRATADA deve apresentar relatorio mensal, em formato eletrdnico, contendo as seguintes infarmacgées para cada chamado técnico’ a) Numero identificador do chamado tecnico, b) Data e hora do inicio e do termino do atendimento; c) Descrigao do defeito, d) Providéncias adotadas; e ®) Tempo para resposta do micial do chamado, f) Tempo para resolucao do chamado, considerando apenas o tempo aferido para questées de SLA. 6.10 A CONTRATADA deve apresentar relatério mensal, em formato eletranica, contende as seguintes informagdes. 3) A medida de disponibilidade do equipamento objeto do servico de assisténcia tecnica; b) A descricgao resumida das intervencdes corretivas e preventivas; Pagina 17 de 2b Elaborado por Revisada por. '' r 20 Oddo: Mare o and Satins Fernandes Felpe Cuny do Rege Pinto Readnge § DESPY PRO aransta ts Satemag ATE SE) PET Seavteradae te Se v1 TEDESE hGPROL 4 Ms: 2sa1g Me').
source_page('doc_ocs_085_2020',35,'a ANEXO 2 - ESPECIFICACOES TECNICAS De BNDES Classificagdo Controlado ate a data de aprovagdo - Lern’ 12 527741 ant 7° §3° Restricdo de Acesso Empresas do Sistema BNDES e IAM 7. AJUSTES DE PAGAMENTOS 7.1. Na hipotese da contratada atrasar na entrega ou instalacdo dos itens previstos nas subsecdes 2,1 e 2.2, ficard sujeita a aplicagao de desconto na fatura mensal, conforme os percentuais definidos a seguir item : Desconto aplicdvel Entrega dos Mainframes ~ item 2.1.8 1% do valor da aquisigao do i Masnframe por dia corrido de atraso Instalagio dos Mainframes — item; 1% do valor da aquisigao do 2.2.1.2 , Mainframe por dia corrido de atraso 7.2 Na hipétese da CONTRATADA deixar de garantir o acordo nivel de servica previstos na secdo 6, ficard sujeita a aplicacdo de desconto na fatura mensal referente ao servigo em que houve descumprimento, conforme os percentuars definidos a seguir: : Severidade | Desconto aplicavel por Desconto aplicavel por : descumprimento do prazo de : descumprimento do numero | atendimento ou resolugdo maximo de ocorréncias i Critica 3% por hora excedente 10% por ocorréncia excedente Alta 2% par hora excedente 10% por ocorréncia excedente Média 3% por dia util excedente 10% por ocorréncia excedente Baixa 2% por dia util excedente - / 7.2.1. Em caso de fracdes de hora ou dia excecente, os descontos estabelecidos serao calculados arredondados para cima 7.2.2. Os tempos de atendimento e resolugao e, consequentemente, seus descontos serdo aplicados de forma independente para cada um dos chamados técnicos, ainda que ocorram em intervalos de tempo concomitantes. 7.2.3. Os descontos efetuados na fatura mensal do servico serdo limitadas em 30% de seu valor. Na hipotese em que a soma dos ajustes de pagamento exceda este limite, além da aplicacdo de desconto de 30%, a Contratada podera incorrer nas demais penalidades previstas no CONTRATO Paginn WS de 21 Elaberado por Revisado por at . a. eet . AR Sergio Oddone Marcio dos Bantok Femandes Felipe Curly de Regu: Pinta Rodrigo Sinees Canara ica. fai sta 4: AT/DESETIGPRO — Anaiga ce Ssiémas ATUDESET CROC onttanador tae ORES tan US2''98 Maw ng ot Plan UH jar ag ATES TBRS* ores ATHDITSE Te WHE').
source_page('doc_ocs_085_2020',36,'2 ~ ESPECIFIGACOES TECNICAS Oo. BNDES ANEXO 2 ~ ESPECIFICAC 81 32. 8.3 84 Classificagao Comtralado ate a data de aprovagae - Lern" 12 82711 an Be Restrigao de Acesso Empresas 60 Sistema BNDES e IBM PENALIDADES £m descumprimento das exigéncias expressamente formuladas pelo BNDES ou inobservancia de quaisquer obrigagdes contratuais e/ou legais, sem motivo justificado, a Contratada ficara sujeita as seguintes penalidades: 8.1.1. Adverténcia, 8.1.2. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infrag3o, incidente sobre o valor global do Contrato, e 8.13 Suspensao temporana de participagao em licitagdo e impedimento de contratar com o 8NDES, por prazo nao superior a 2 (dois) anos, apurado em razao da natureza e gravidade da infracdo cometida. O vator da mutta poderd ser descontado da Nota Fiscai/fatura ou de crédito existente em favor do BNDES em relacdo a Contratada. Caso o valor da multa seja superior ao crédito existente, a diferenca sera cobrada na forma da le! Em qualquer hipotese de aplicagao de sangSes sera assegurado a Contratada o contraditério e a ampla defesa. O total das multas apticadas ndo podera exceder a 30% {trinta por centa) do valor global do contrato A aplicacdo das sangées previstas nao tmpede a extingéo do Contrato pelo BNDES, nas hipoteses legalmente previstas ¢ conforme estabelecido naquele instrumento REAJUSTE © Contrato a ser firmado podera ser reajustada pelo Indice de Custo da Tecnologia da Informac3o - {CTl, divulgado pelo Instituto de Pesquisa Economica Aplicada - IPEA, ou outro indice que wer a substitui-lo, para fins de reajuste anual dos pregos, como forma de compensagdo dos efeitos das variagdes dos custos, decorridos 12 (doze) meses a contar da data da apresenta¢do da proposta, de acordo com a Lei n? 10.192, de 14 de fevereiro de 2001. Paging 19 des 24 Elaborado por Revisade por Sergi Oddane Marcin tos Bidths & TAT ME HOPE anata te Sstdinastal Mae').
source_page('doc_ocs_085_2020',37,'a ANEXO 2 - ESPECIFICACOES TECNICAS Oa BNDES Classificacao Contralado ate a data de aprovagao Lemm 2 527/11 art ?* Ga" Restngao de Acesso Empresas do Sistema BNDES 2 IBM 10. OOCUMENTACAO PARA ACEITACAO DA PROPOSTA DE PRECO 10.1. A CONTRATADA deve apresentar Planilha de Precos, conforme modelo apresentado a seguir: | Valor Mensal Meses Valor Total | Aquisicdo da solucdo (princigal @ Ai contingéncia) Servico de manutencdo durante a 180) 36 meses 1 os Bop garantia do Mainframe principal Servigo de manutengao durante a i . WO} 36 meses ie My ide garantia do Mainframe de contingéncia : Sarviga de manutengao apos a garantia (DO) » 24 meses Ty 34 8} : do Mainframe principal j i : a H se = eee menned : | | Servigo de manutengao apos a garantia HBG) 24 meses tes 2d BOF do Mainframe de cantingéncia | Cessdo de uso de licenca do software ; FOr 24 meses eer 1 2/0S e componentes | Cessao de uso de hieenca do software : iGO} 24 meses iG = 24a.008 COBOL Cessao de usa de licenca do software : «Hoy 24 meses jee 2 HO) oITTO | Servico de suporte tecnico para o H H 1m 24 meses beet sofware IWS Server | \\ ! poe eee a EE Servico de telessuporte para os saftwares | (0) : 24 meses tee Pan sh : Valor Global eB ie bebe GeHe tale | 10.2, Nos pregos cotados devem estar incluidas todas as despesas com salarios, encargos sociais, fiscais @ comerciais, impostos, taxas e qualsquer outros tributos, quando aplicaveis, necessarios ao integral cumprimento do objeto contratado. Deverdo estar contidos ainda todos os custos marginais referentes a prestacdo dos servigos. Papina fds 2 Elaborado por: Revisade por - A : com Nigel . ADS ! Sergio Odaene Marcie dad Sabios Fernandes Felpe Lustde Regs Pinte Anatsta Je Sistanas ATYDE SEY GPR Apalsia ge Sestemas ATLDESET-OPRI Cmadenade de Gee gs ATEDL GL TPG Mar 1088705 May TERA Wars we').
source_page('doc_ocs_085_2020',38,'OL BNDES ANEXO 2 - ESPECIFICAGOES TECNICAS 103 11, 111 V4 1112 12. 12.4 13. 13.1 Classificagéo Controlade até a data de aprovagao Lei n® F252) art 7% 33° Rastncao de Acesso Empresas do Sistema BNDES ¢ 18M A Proposta de Prego deverd ser redigida em lingua portuguesa, salvo quanto as oxpressdes técnicas de uso corrente, com Clareza, sem emendas, rasufas Ou entrelinhas, devidamente datada, sem alternativas de pregos ou qualquer outra condicdo que induza o julgamento a ter mais de um resultado, com todos os precos expressos em Reais (RS). OBRIGACOES ESPECIAIS DA CONTRATADA Cabera a Contratada cumprir as disposigdes regulamentares pertinentes aos servicos a serem prestados, ficando ainda responsavel, alem de outras obrigagées estipuladas no contrato e neste Anexo, por: Informar ao BNDES sobre a descontinuago da comercializagdo do equipamento iBM Mainframe, modelo 214-ZR1, e de suas atualizagdes pela fabricante, com no minimo de seis meses de antecedéncia. No inicio da prestacdo dos servicos, a Contratada deverd designar um profissional responsavel pelo acompanhamento das solicitagdes abertas pelo BNDES. Caberd a este profissional supervisionar os tecnicos da Contratada que forem responsaveis pelo atendimento dos chamados abertos pelo BNDES, ressaltando-se que este mesmo profissional atuard como O preposto perante o BNDES para assuntos relativos a execugdo dos servigos contratados. A comunicacae do BNDES com esse profissional sera realizada obrigatoriamente em portugués do Brasif OBRIGACOES ESPECIAIS DO BNDES O BNDES deve enviar a CONTRATADA, na Inicio de cada més, o relatorio de sub- capacidade do Mainframe ern uso como principal. GARANTIA CONTRATUAL. A Licitante vencedora devera prestar garantia contratual no valor equivalente a 5% sobre o valor total do contrata, na modatidade que vier a escolher, dentre aS previstas no pardgrafo primeiro do artigo 70, da Lei n? 13.303/2016, no prazo maximo de ate 10 dias utes, prorrogavel por igual periodo, a critério do BNDES, contado a partir da convocac¢do do BNDES. Pagina 21 de 21 Etaborado por Revisado por at a do Rego Pinta Roa ATWBIGE PGPRE').
source_page('doc_ocs_085_2020',39,'Proposta Comercial Atualizac4o Tecnoldégica da Plataforma Mainframe IBM Refresh z14 Apresentada ao Cliente: BANCO NACIONAL DE DESENVOLVIMENTO ECONOMICO E SOCIAL - BNDES Pelo Representante de Vendas: Rodrigo Ramos Chagas Cédigo do Cliente: 052700 CNPJ: 33.657.248/0001-89 Endereco: Avenida Republica do Chile, 100. Rio de Janeira/RJ Telefone: (11) 2132 3970 Enderego de E-mail: ramosc@br.ibm.com Data de Emiss§o da Proposta: 04/03/2020 Numero da Proposta: 57-MSYMOU4 Esta Proposta esta condicionada ao aceite, por parte de V.s.as. dos termos e condigdes ora fornecidos, até 21/03/2020 AIBM poderd considerar a mesma rejeitada e, reserva-se 0 direito de recusa-la, dando-a por nao valida, caso a mesma seja devolvida assinada, apds a citada data.').
source_page('doc_ocs_085_2020',40,'IBM BRASIL - Indastria, Maquinas é Servicos Ltda. Avy, Pasteur, 138/146 - Rio de Janeiro - 8 CEP 22296-900 Tel.: (24) 2132-5252 Internet: WWW.IBM.COM.BR CNPI:33.372.251/0001-56 IBM BRASIL - Industria, Maquinas e Servigos Ltda Rodovia $P-101 - Trecho Campinas - Monte Mor, Km9 - Hortalandia - SP CEP 13185-900 Tel. (18)3887-7000 Internet: WWW.1bM COM.BR CNP3: 33.372.251/0062-78 © International Business Machines Corporation 2020 Todos 0s Direitos Reservados. IBM Corporation O contetide desta Proposta destina-se exclusivamente a andlise do BNDES nao sendo permitida a sua divulgacio a qualquer pessoa no envolvida no projeto a que esta se destina ou a terceiros, sema autorizacao prévia da 1BM Brasil - Industria Maquinas e Servicos Ltda. (IBM). Este documento éde propriedade da IBM, nao sendo permitido o uso, cépia ou divulgagéo do todo ou parte do seu conteddo, para quaiquer outro propésito que nao 0 de avaliagdo desta Proposta, sem autorizagdo prévia e por escrito da IBM. Todas as premissas assumidas na elaboragdo desta Proposta sao es- tritamente baseadas em informacGes fornecidas pelo BNDES. Quaisquer alteragGes que venham a ser realizadas no conteddo das infermagdes fornecidas, bern como a emissio / publicagéo de quaisquer documentos que afetem direta ou indiretamente as premissas aqui referidas e defini- das, implicario em revisdo, pela IBM, dos termos e condicdes aqui propostes. Salvo por impasicao legal, a informagao contida nesta Proposta nda deve ser divulgada fora da organizagao do BNDES nao pode ser duplicada, usada ou revelada, no todo ou em parte, para qualquer propésito que nao seja o de avaliacdo da mesma pelo BNDES, ficando entendido que se um contrato for celebrado pela IBM como resultado desta Proposta, O BNDES podera duplicar, usar ou divulgar a informa¢éo conforme disposto no contrato. Esta restricdo nao limita o direlto do BNODES de usar a informagao contida nesta Proposta quando tal informagio tiver sido obtida de outra fonte sem restrigdo. Os precos citados aqui refletem os precos atuais da 1BM a partir da data da cotagdo, para 0 mo- delo/configuragdo aplicdvel. Os Produtos IBM estéo sujeitos a descontinuacgaio mediante aviso sendo certo que alteracdes nas configuragdes dos produtos ou produtos descontinuados podem resultar em alteragGes de pregos. Este documento e todas as informacées aqui contidas so fomecidos NO ESTADO, sem garantia, & nada aqui contida, total ou pa rcialmente, sera considerado como constitui¢so de garantia. As Mé- quinas 1BM esto sujeitas as condigdes do Certificado de Garantia que acompanha a respectiva Maquina. Os Produtos de Programas IBM sao fornecidas sob seus respectivos termos de licenga. AIBM no efetua qualquer declaragaio que seja a respeita do tratamento contabil do BNDES apli- cavel ao presente contrato € suas condigdes de financiamento. A IBM contabiliza a presente de acordo com padrées de contabilidade locais e de acordo com 0s padrdes de contabilidade geral- mente aceitos dos EUA para pro positos de divulgasgo de informacdes em tal pais. Pagina 2 de 46 Proposta Comercial n° 57-MSYMOU4 Confidencial BNDES / IBM a” ~ ‘%®').
source_page('doc_ocs_085_2020',41,'Na IBM, a responsabilidade social é tratada como Cidadania Corporativa, ou seja, a empresa con- duz os seus processos de negocios de forma a produzir um impacto positive na sociedade. A Cida- dania Corporativa 6 para a 1BM um imperativo de negécio e faz parte de suas estratégias e opera- ges. Para isso, alinha os negocios, valores sociais e Interesse dos investidores com impactos am- bientais, sociais e econdmicos. AIBM tema Cidadania Corporativa integrada aos negocios, passando por transparéncia e ética na forma de conduzi-los, praticas de Responsabilidade Social, departamentos qué tratam de segu- ranga e meio ambiente, investimentos macicos em pesquisas para desenvolver produtos e proces- sos para meihorar o meio ambiente, praticas de recursos humanos considerando as necessidades e individualidades dos empregados, politicas de diversidade, processos de Compras com fornece- dores de minorias, relagées com Governo discutindo melhorias na sociedade e relagdes com Insti- tuigdes de ensino ajudando a desenvolver as atuais e as futuras geracdes. Praposta Comercial n° 57-MSYMOU4 Confidencial BNDES /1BM Pagina 3 de 46 Y').
source_page('doc_ocs_085_2020',42,'indice 1 Precos 5 12 Prego Total do Projeto 5 1.2.1 Preco dos Produtos 5 1.2.2 Pregos dos Servicos 6 1.2.3. Encargos Adicionais 6 1.2.4 — Equilibrio 6 13 Programagao de Faturamento 7 1.4 Condigdes de Pagamenta ? 41.4.1 Pagamento 7 1.4.2 Encargos Moratdrios 8 15 Tributes 2] 1.6 Reajuste do Preco dos Servicos 9 17 Encargos por Cancelamento 10 2. Outros Termos e Condigées 21 21 Prazos at 2.2 Enderego de Faturamento dos Produtos e Servigos fan 2.3 Enderego de Entrega dos Produtos e Servicas 12 24 Propriedade e Risco de Perda 12 25 Condic&es Especificas de Software 12 3. Termos Contratuais 17 Anexo 1 - Proposta de SW - Encargos zMLC 19 Anexo 2 - Proposta de SW - Encargos Unicos 38 Proposta Comercial n° 57-MSYMOU4 Gonfidencial BNDES / IBM Pagina 4 de 46 “vo').
source_page('doc_ocs_085_2020',43,'1 Precos 1.2 Prego Total do Projeto PRECO TOTAL ESTIMADO DO PROJETO: R5 18.822.606,04 (Dezoito Mithées, Oitocentos e Vinte e@ Doig Mil, Seiscentos e Seis Reais e Quatro Centavos}. Data-Base do Prego: 01/01/2020. 1.2.1 Prego dos Produtos 1.2.11 Produtos IBM Hardware [BM Tabela 1 - HW O valor total do Hardware IBM acima é de RS 7.746.983,56 (Sete MilhGes, Setecentos e Qua- renta e Seis Mil, Novecentos e Oitentae Trés Reais e Cinquenta e Seis Centavos). O Cliente sera responsavel pela instalagao, a menos que especificado diferente nesta Pro- posta, bem como pelo uso & operacao de Produtos, junto com qualquer resultado obtido. 1.2. Software IBM Encargos zMLC (Monthly License Charges) Q valor total do Software IBM acima é de RS 6.247.282,80 (Seis Mithdes, Duzentos e Qua- renta e Sete Mil, Duzentos e Oftentae Dois Reais e Oitenta Centavos) . Os termos de SW - Encargos 2MLC (Monthly License Charges) mencionado acima estdo des- critos no Anexe 1 - Proposta de SW - Encargos ZMLC desta proposta. SW- Encargos Unicos e Subscrigéo e Suporte (S&S) MLC (WLC) Q valor total do Software IBM acima é de RS 435.201,12 (Quatrocentos e Trinta e Cinco Mil, Duzentos e Um Reais e Doze Centavas). Os termos de Proposta de SW - Encargos Unicos mencionades acima estado descritos no Anexo 2 - Proposta de zSW desta proposta. Proposta Comercial n° 57-MSYMOU4 Confidencial BNDES / IBM Pagina 5 de 46').
source_page('doc_ocs_085_2020',44,'1.2.2 Precos dos Servigos 1.2.2.3 Servicos de Manutencao gute p gé amento ‘SLA na Garantla PROD 1p ae 360 Més Mensal RS 29,252,61 R$ 1.053.093,96 Manutencao + SLA PROD 370 ao 600 Més Mensal RS 43.349,58 RS 1.040.389,92 Pés Garantia SLA na Garantia DR 10 a0 360 Més Mensal RS 1S.891,05, RS 572.077,80 Manutengdo + SLA 370 a0 G00 Més Mensal RG 24 272,79 RS 582.546,96 PésGarantia [| Fn © valor total dos Servicos de Manutengdo acima é de R$ 3.248.108,64 (Trés Milhdes, Duzen- tos e Quarenta e Oito Mil, Centae Oito Reais e Sessenta e Quatro Centavos). 1.2.2.4 Servigos de Telesuporte RS 1.145.029,92 O valor total dos Servicos de Telesuporte acima é de R$ 1.145.029,92 (Um Milhde, Cento e Quarenta e Cinco Mil, Vinte e Nove Reais e Noventa e Dois Centavos). Os Servicos de Manutengao e Telesuporte encontram-se descritos na Proposta Técnica de N@ 57-MSYMOU4, O CLIENTE reconhece que alguns dispositivos (por exemplo, dispositivos de fusdo 1/0 e dispo- sitivos de estado sdlido), tém limitagdes de leitura/escrita ou de desgaste documentados nas especificagdes e/ou restricées do hardware do produto. Quando esses dispositives alcangam as limitagdes de desgaste, eles ndo serdo mais cobertos pelo servigo de manutengdo que a {BM se dispde a prover suporte, manuteng&o, ou reposicgao de pecas defeituosas, inoperantes ou quaisquer outras pecas, exceto quando estes termos especificamente identifiquem o dis- positive pela descrigao e/ou part number e descreva os termos da cobertura de suporte ou manutencdo aplicaveis a ele. 1.2.3. Encargos Adicionais Dependendo do Produto, Service ou circunstancias particulares, poderao ser aplicados encar- gos adicionais, como por exemplo, despesas de viagem. Tais despesas compreendem: despe- sas com alimentagao, hospedagem, tempo de permanéncia na localidade, bem come trans- porte aéreo e terrestre, os quais ser3o reembolsadas pelo Cliente mediante a apresentacao dos respectivos comprovantes & de faturamento complementar, ¢ desde que a viagem tenha sido previamente solicitada & autorizada pelo Cliente. A estes encargos cobrados a titulo de reembolsa de despesas, serdo adicionados todos os tributos incidentes ou que venham a in- cidir sobre tals faturamentos, em conformidade com a legislacao vigente. 1.2.4 Equilibrio ‘As Partes se camprometem a rever o equilibrio contratual sempre que ocorrer um fato ou ato superveniente que resulte na imposiggo de um Gnus excessive para qualquer uma delas, re- fletido nos valores € pregos dos produtos e servicas objeto deste instrumento. Entre outros, considera-se caracterizado o énus excessive quando o valor do Dolar Norte Americano Proposta Comercial n° 57-MSYMOU4 Confidencial BNDES / {BM Pagina 6 de 46').
source_page('doc_ocs_085_2020',45,'acumular uma variacao positiva ou negativa igual ou superior a5 (cinco) pontos percentuais no periodo compreendido entre o dia anterior a emissSo do presente instrumento e o dia imediatamente anterior 4 data do faturamente. A variagao sera calculada de acordo com a taxa média de cambio para a venda, divulgada pelo Sistema de Informacdes do Banco Central do Brasil (SISBACEN), transacado PTAX. Para efeitos de aplicagdo desta disposi¢ao, a Parte que se considerar em desequilibrio contratual devera notificar a outra até o dia imediatamente anterior & emissdo da fatura, apresentando as razdes que justifiquem seu pedido. Apds esta data, a desequilibrio contratual nao mais poderd ser invacado em relagdo a fatura emitida. Fica estabelecido que as Partes terao até 30 {trinta) dias corridos, contados a partir da comu- nicacao formal de uma Parte, para chegarem ao acordo com relago aos pregos dos Produtos e/ou Servigos afetados. Findo 0 prazo acima citado, caso as Partes ndo tenham chegado a um acordo, fica facultado a qualquer das Partes a rescis’o deste instrumento, sendo que neste caso o CLIENTE devera pagar 4 IBM os Produtos entregues ou ja adquiridos pela IBM, 0s Ser- vigos prestados até a data da efetiva rescisao, e eventuais disp€ndios comprovadamente in- corridos pela IBM e que nao possam ser recuperados até a efetivacao da rescisdo. 1.3 Programagdo de Faturamento Hardware 1BM 400% (Cem por cento) Mediante entrega do Hardware Manutencéio 100% (Cem por cento) Mensal a partir da Emisséo do Termo de Recebimento Definitivo Telesuporte 100% (Cem por centa) Mensal a partir da Emissao do Termo de Recebimento Definitive SW - Encargos zMLC (Monthly License Charges) RS 260.303,45 | Mensal — Variavel Medido (24 meses) SW - Encargos Unicos RS 18.133,38 I Fixo mensal (24 meses) L4 Condicées de Pagamento 1.4.1 Pagamento © pagamento dos encargos sera devido contra apresentacéo da Nota Fiscal Fatura (NFF) ou Fatura ao Cliente, conforme especificada no respectivo documento, sendo certo, no entanto, que $6 haverd incidéncia de encargos moratdrios, caso o referido pagamento nao seja efeti- vado dentro dos prazos previstos no item Encargos Moratorios, abaixo. Todas os pagamentos sero feitos nos bancos autorizados ou & pessoa a quem a IBM conferir procuragdo especifica. O Cliente e a IBM decidem, nos termos do artigo 375 da Lei no 10.406/02 (Codigo Civil) excluir para todos os fins de direito o institute da compensacao. Nao poder&o, assim, ser compensa- dos valores devidos pelo Cliente e decorrentes do presente instrumento com outros devidos Proposta Comercia! n° 57-MSYMOU4 Confidencial BNDES / IBM Pagina 7 de 46').
source_page('doc_ocs_085_2020',46,'pela IBM ao Cliente, assim como aqueles decorrentes de outro(s) contrata(s) celebrado(s) en- tre as partes. 4.4.2. Encargos Moratérios Os encargos moratérios, para os casos de encargos mensais, passardo a incidir a partir do primeiro dia do més seguinte em que o servigo foi prestado ou 30 (trinta) dias, contados da data de emisso da NEFF ou Fatura, inclusive, o que ocorrer por ultimo. Para outros encargos {de carater nao continuo), os encargos moratérios passarao a incidir 30 (trinta} dias, contados da data de emissdo da NFF ou Fatura, inclusive. Ondo pagamento de quaisquer valores devidos pelo Cliente nos periodos acima mencionados implicara na incidéncia dos seguintes encargos moratérios, até a data do efetivo pagamento: » Correcio Monetaria com base na evolucda do IGP-M (FGV), mais juros de mora de 1% (um por cento) ao més, ambos calculados "pro rata die"; e Multa moratoria de 2% {dois por cento) sobre o saldo devedor em atraso. Caso 0 |GP-M (FGY) seja extinto, venha a se tornar inaplicavel em virtude de disposi- cao legal ou, por qualquer outro motivo seja imposstvel a sua utilizagao, as Partes concordam na utilizagio do Indice de Precos ao Consumidor da Fundagao Instituto de Pesquisas Econdmicas (IPC-FIPE). Os encargos moratérios constarao do documento de cobranca e deverao ser pagos através desse documento enquanto a fatura permanecer em cobranca bancaria. Poderéio participar das atividades de execugdo do objeto da presente Proposta as seguintes filiais 1BM: Av. Gov. José Matcher, 815 SBLI- SL 11 Belem 33,372251/0103-20 | A ee ivconter-Nazare | PA | 66055-260 ) 15,000.923-0 Belo Hori- Av: Alvares Cabral ,1741 22 andar - 33.372.251, - , a ore 372,251/0028-76 santo Agostinho MG} 30017-001 | 620.020.210.093 Brasilia gaa72251join0-3g | SCN Quadra04 bloco"B’ne100 terre) pe | ayra.a09 733.382.200.284 ''A® sala 701 - 102 Curitiba 33,372.251/0080-50 | AY Marechal Deodoro, 717-208 Ander | ba) gopz0.320 | 1012, 722.814 - Centro Flarianopotis 33.372.251/0123-24 Rua Adalfo Melo, 35 sala 101/102 Cen sc 8015-090 250.166 526 tro Fortaleza 33.372.251/0066-00 Av, Santos Dumont, 1789 2° andar Al- deota CE 0150-160 : 06,100.082-5 Hortolandia 33.372.251/0062-78 Rodovia SP - 101 Trecho Campinas - Mante Mor - Km 69 SP 13185-900 748.000.503 112 Manaus 33,372,251/0093-74 Av. Constantino Nery, 4165 Ed.:Empire Center. Lj204- Chapada am | 69050-002 04106820-3 Porto Alegre 33.372.251/0069-44 Rua Washington Luiz, 820 - Seandar - salas 402 ¢ 403 - Centro RS} 9010-460 960372741 Proposta Comercial n* 57-MSYMOU4 Confidencial BNDES / IBM Pagina 8 de 46 -').
source_page('doc_ocs_085_2020',47,'Cais de Apolo, 222 - 130. e 142andar - av Recife 33.372.251/0085-64 @airro: Recife PE 50030-230 | 181.001.0011: 4 | Rio de Janeiro 33,372,251/0128-39 Av. Pasteur, 138/146 - Urca RI 22290-903 81.213.534 Av. Tancredo Neves, 450 — Sata 3201 - 41.820- i ui 1.124.085, | Salvador _| 33,372.251/0072-40 Bairro: Caminho das Arvores | BA 901 00. 24.08) Sdo Paula | 33.372.251/0126-77 | Aua Tutéla, £157 SP 4007-900 102.631.940.110 '' Av.Nossa Senhora da Penha, 1255 Sala Vitoria 33.372.251/0140-25 | 101/102 - Santa Lucia | | 29055 131 08126052-0 _ 1.5 Tributos 16 Os pregos dos Servi¢os efou Pradutos, objeto desta Proposta, incluem todos os tributos incidentes na data base, 05 quais sao de responsabilidade da IBM. Fica, entretanto, expressamente acordado entre a IBMeo Cliente que, caso ocorra alteragao quanto aaliquota e/ou quanto & forma de calculo e/ou quanto & base de calculo e/ou quanto a forma de recalhimento, e/ou quanto @ tributacdo dos itens que integram o custo dos Servicos/ Produtos, efou quanto a qualquer outro aspecto legal qu decorrente de decisdo judicial relativos aos tributos incidentes na data base, assim como caso ocorra a criagSo e incidéncia de novo tribute sobre a operacao, os pregos contratados sero alterados de forma a refletir a diminuiggo ou o aumento efetivamente ocorrido. Da mesma forma, caso ocorra alteragéo do originalmente previsto quanto aos locais de origem/destino dos Produtos e/ou aos locais de prestagdo dos Servicos, e/ou a alteragao da forma de comercializagao dos Produtos e/ou Servicos, e/ou, ainda, a alteragao da classificagao tributdria dos Servigos, os pregas contratados serio alterados de forma a refletir o aumento ou a diminuigdo efetiva da aliquota de tributos cabiveis, Nos contratos de servigos ndo devera ser deduzido do valor & pagar junto & IBM qualquer retencdo efetuada em cumprimento de norma municipal que esteja em desacordo com a Lei Complementar Federal 116/03 ou norma posterior que altere as regras de retencio que devem ser observadas pelos Municipios na edigao de regras de retengao de ISS. Reajuste do Prego dos Servigos O Contrato a ser firrmado podera ser reajustado pelo {ndice de Custo da Tecnologia da informagio - ICTI, divulgado pelo Instituto de Pesquisa Econémica Aplicada - IPEA, ou outro indice que vier a substituito, para fins de reajuste anual dos precos, como forma de compensagao dos efeitos das variacdes dos custos, decorridos 12 (doze) meses a contar da data da apresentagao da proposta, de acorde com a Lei n®? 10.192, de 14 de fevereiro de 2001. Extinco dos indices: Caso um ou ambos os indices que integram o [ndice composto, sejam extintos, venham a se tornar inaplicdveis em virtude de disposigao legal ou, por qualquer outro motivo, seja impossivel a sua utilizagdo, as Partes concordam na utilizagéo de indice de reconhecida idoneidade e abrangéncia nacional, que reflita de maneira mais acurada a perda do poder aquisitivo da moeda, dentre os legalmente aplicaveis. Proposta Comercial n? 87-MS¥MOU4 Confidencial BNDES / 15M Pagina 9 de 46').
source_page('doc_ocs_085_2020',48,'1.7 Encargos por Cancelamento Para Servicos de Manutencdo com pagamento Mensal No caso dos Servigos de Manutencao o Cliente poder rescindir os Servicos para um ou mais produtos cobertos por este documento, com aviso prévio e por escrito de 30 (trinta) dias, sem énus, depois dele(s} ter(em) estado sob cobertura deste documento ou de outro Contrato de Servigos 1BM equivalente por pelo menos 12 {doze) meses. Ocorrendo a rescisdéo em menos de 12 (doze) meses, o Cliente concorda em pagar um encargo por cancelamento correspondente a 3 (trés) vezes o Preco Mensal de Servicos de Manutengao em vigor correspondente aos) produtos(s) em quest%o constante(s) na relagdo de produtos. Tal encargo devera ser pago dentro de 30 (trinta) dias corridos da data de emissdo da fatura. © Cliente n3o incorrera neste encargo por cancelamento caso venha, de fato, tirar ojs} produto(s) de uso pradutivo dentro da sua Empresa, A IBM podera rescindir 0 Servico de Manutengao para um produto com aviso prévio e por escrito de 30 {trinta) dias, desde que o praduto tenha estado sob cobertura deste documento por pelo menos 12 (doze) meses. Para Servicos de Telesuporte com pagamento Mensal Qualquer das Partes poderd rescindir imotivadamente os Servicos de Suporte Remoto a SW sob Descritivo apés a 122 (décimo - segundo) més de vigéncia, desde que comunique a sua decisdo de rescindir, por escrito a outra parte, com pelo menos um més de antecedéncia; Se o Cliente decidir cancelar os Servicos de Suporte Remoto a SW antes do término de 12 (doze) meses, deverd pagar IBM: 1) 0 valor dos servicos prestados até a efetiva rescisdo; 2) multa de 25% (vinte e cinco por cento) da diferenca entre o valor dos encargos relativos aos Servigos de Suporte Remota a SW menos os encargos efetivamente pagos / recebidos até a solicitagéo do cancelamento. Proposta Comercial n? 57-MSYMOU4 Confidencial BNDES / IBM Pagina 10 de 46 ww').
source_page('doc_ocs_085_2020',49,'2 Outros Termos e Condicées 2.1 Prazos Data de Entrega dos Produtos solicitado pele Cliente: Imediatamente apds assinatura do contrata/erissao da ordem de compra, mediante disponibilidade do(s) equipamento(s). Prazo Estimado de Entrega da IBM: 24/03/2020. AIBM envidard esforcos para atender os prazos solicitados pelo Cliente para a entrega dos Produtos contratados e mantera o Cliente atualizado com relacdo a previsdo de entrega. Prazo de Garantia do Hardware IBM: Conforme descrito na Propaosta Técnica n® 57- MSYMOU4, Data de Inicio da Garantia © periodo de garantia tem inicio: (a) para uma Maquina especificada como de Configuracao pelo Cliente (CSU), no segundo dia Util apds a entrega; (b) para uma Maquina nao especificada como CSU, na data que se verificar primeiro entre o dia util apds a IBM concluir o procedimento de instalagio padrdo e (li) 45 dias apés o envio por parte da IBM. Algumas ofertas de servicos e produtos IBM associados a “Data de Instalagao” de uma Maquina seréo faturados e o seu periodo de vigéncia tera inicio na data de inicio da garantia da Maquina, conforme especificado acima. Prazo de licenclamento do Software: 24 (Vinte e Quatro) meses. Prazo de Servigos de Manutencao: 60 (Sessenta) meses, conforme descrito na Proposta Técnica n? 57-MSYMOU4, Data de Inicio dos Servigos de Manutengao: Conforme descrito na Proposta Técnica n° 57- MSYMOU4. Prazo dos Servicos de Telesuporte: 24 (Vinte e Quatro) meses contados da Data de Inicio dos Servigos de Telesuporte. Data estimada de Inicio do Servico de Telesuporte: Conforme descrito na Proposta Técnica n? 57-MSYMOU4. 2.2 Endereco de Faturamento dos Produtos e Servicos Cédigo do cliente: 052700 CNPJ: 33.657.248/0001-89 Razdo Social: Banco Nacional de Desenvolvimento Econémico e Social Endereso: Avenida Republica do Chile, 100. Rio de Janeiro/RI. Proposta Comercial n? $7-MSYMOU4 Confidencial BNDES / 1BM Pagina 11 de 46 eo”').
source_page('doc_ocs_085_2020',50,'2.3 Endereco de Entrega dos Produtos e Servicos Cédigo do cliente: 052700 CNPJ: 33.657.248/0001-89 Raz&o Social: Banco Nacional de Desenvolvimento Econémico e Social Endereco: Avenida Republica do Chile, 100. Rio de Janeiro/RI. 2.4 Propriedade e Risco de Perda A propriedade de cada Maquina serd transferida da IBM ao CLIENTE ou, se o CLIENTE preferir, seu arrendador, apds o pagamento de todos os valores devidos. Com relacdo a um dispositivo, conversao ou atualizagao das maquinas, a propriedade da(s) nova(s) pega(s) sera transferida ao CLIENTE quando a IBM tiver recebido todos os valores devidos. O CLIENTE declara-se ciente de que as pecas removidas deverdo ser devolvidas a IBM para descarte adequado, cabendo ao CLIENTE a emissao do documento fiscal de traénsito das referidas pecas. Para cada Maquina, a IBM assume 0 risco de perda ou dano até o momento em que a IBM a entrega a transportadora por ela designada para envio ao Cliente ou ao local designado pelo Cliente. A partir da entrega a transportacora, 0 Cliente assume este risco. Cada Maquina sera abjeto de seguro contratado e pago pela IBM, tendo como beneficiario o Cliente, com cobertura até que a Maquina seja entregue ao Cliente ou no local por ele designado. Para qualquer hipétese de perda ou dano, o Cliente devera i) notificar a BM, por escrito, sobre a perda ou dano no prazo de 10 (dez) dias Uiteis contados da data da entrega, e ii) seguir o procedimento de reclamagdo aplicavel. 2.5 Condig6es Especificas de Software 2.5.1. PROGRAMAS SOB LICENCA PARA OS QUAIS ESTA DISPONIVEL O LICENCIAMENTO DE NOVAS VERSOES DO PROGRAMA A aquisicaéo de Licenciamento de Novos Releases (S&5} pelo Cliente, incluidos os servicos técnicos em garantia é regida pelas seguintes disposicdes. O S&S inclui: 1. subscrigfo, como atualizacées de Programa, aprimoramentos, servico preventiva ou novas vers6es/releases; 2. assisténcia técnica via telefone e, se disponivel, por acesso eletrdnico, para consultas envolvendo perguntas relacionadas a defeitos de cddigo; e 3. resposta a regulamentagdo, como informaggo sobre ou mudangas exigidas por érgaos governamentais. O S&S é fornecido apenas para aqueles Programas Elegiveis instalados dentro da Empresa do Cliente ("Empresa" do Cliente é qualquer entidade legal que controle, ou seja, controlada pelo Cliente com mais de 50 por cento de participagdo)} A lista de Programas sob Licenga para os quais estdo disponiveis novas versGes pode ser encontrada em http://www-1.ibm.com/servers/eserver/iseries/sftsol/subscript2.htm ou pode ser obtida do representante de vendas IBM. 1. Para Programas operando na plataforma zSeries ($/390) ou equivalente: Proposta Comercial n° 57-MSYMOU4 Confidencial BNDES / IBM Pagina 12 de 46 Va').
source_page('doc_ocs_085_2020',51,'{a} Programas Elegiveis: Programas sob Licenca para os quais estd disponivel o S&S sao listados em www-1.ibm.com/servers/eserver/zseries/library/swpriceinfo/ . Clique em Exhibits: Subscription and Support. (b) Periodo de Licenciamento de Novos Releases: Um ano. Quando o Cliente efetuar o pedido de S&S junto com um Programa, o Periodo de Licenciamento de Navos Releases inicial comeca na data em que a IBM disponibiliza o Programa para o Cliente. Se o Cliente rescindir o S&S, a IBM no efetuard qualquer crédito relativo & parte ndo utilizada de um Periodo de Licenciamento de Novos Releases. {c) Renovago: A IBM renovara automaticamente um S&S que esteja expirando, de acordo com os termos do presente e encargos em vigor naquela data, a menos que o Cliente solicite a rescisdo do 5&5 por escrito antes de acabar um Periodo de Licenciamento de Novos Releases. Periodos de Licenciamento de Novos Releases subsequentes comecam no dia seguinte ao fim do Periado de Licenciamenta de Novos Releases anterior. (d) Ajuste de Aniversério: Quando o Cliente adquire S&S inicialmente, ou 0 retoma, ou no caso de renova¢Ges feitas antes do fim do Perfodo de Licenciamento de Novos Releases entao vigente, 0 Cliente pode solicitar que a durac&o do Periodo de Licenciamento de Novos Releases seja ajustada para terminar em um més da escolha do Cliente. Se o Cliente ndo escolher uma data, a IBM lhe informard a data de término. O Encargo de Licenciamento de Novos Releases sera calculado proporcionalmente, conforme aplicavel. {e) Subscrigdo e Suporte em garantia: Para a parte inalterada de um Programa, e na medida em que os problemas possam ser recriados no Ambiente Especificado de Operacéo, Subscricdo e Suporte em garantla incluem: {i) Corregées de codigo: cédigo para corrigir desvios substanciais das EspecificagSes entao aplicdveis do Programa que tenham sido relatados; (i) Corregdes: Corregdes de Codigo, restric¢ées ou resolucdo existentes para problemas relatados; (ii) Atualizagdes de Programa: distribuicdo periédica de conjuntos de Corregdes de Cddigo, Correcdes, aprimoramentos funcionais (inclusive modificagdes para cumprir exig&ncias governamentais ) e novas versdes e releases do Programa e da documentacao. {iv) Assisténcia Técnica: assisténcia remota por telefone, carreio, fac-simile (fax) ou e-mail para abordar suspeitas de defeitos de Programa. O centro de suporte da IBM oferece assisténcia técnica no pais do Cliente. Detalhes, incluindo horarios de operacdo, sdo especificados no Manual de Referéncia de Suporte de Software, em techsupport.services.ibm.com/guides/handbook.htm| {f) Encargo de Retomada: Igual ao valor total de todos os Encargos de Licenciamento de Novos Releases que o Cliente teria pago durante o intervalo da interrupgao {i) se o Cliente nao tivesse recusado S&S no momento em que adquiriu a licenga de um Programa para 0 qual o Cliente agora deseja contratar S&S; ou (li) se o Cliente quiser retomar S&S que ele tenha rescindido anteriormente. Um Periodo de Licenciamento de Novos Releases nesse caso tem inicio na data em que a IBM aceitar o pedico do Cliente. (g) Ampliagdo de Licenciamento de Novos Releases: Se o Cliente ampliar S&S devido a um aumento do nivel de uso de uma ficenga, qualquer aumento do Encargo de Licenciamento de Novas Releases sera calculado proporcionalmente até o préximo aniversario. (h) Alteragdes dos Encargos de Licenciamento de Novos Releases: A IBM podera aumentar os Encargos de Licenciamento de Novos Releases a qualquer momento. Um aumento se aplica a Proposta Comercial n° 57-MSYMOU4 Confidencial BNDES /15M Pagina 13 de 46 Ve').
source_page('doc_ocs_085_2020',52,'encargos devidos a partir da data de vigéncia especificada pela IBM, inclusive. O Cliente recebe o beneficio de uma reducdo nos Encargos de Licenciamento de Novos Releases para valores que venham a ser devidos a partir da data de vigéncia da reducdo, inclusive. 2. Para Programas operando em plataforma distribuidas (iSeries, pSeries, xSeries, RSS, outros): (a) Programas Elegiveis: Programas sob Licenga para os quais existe Licenciamento de Novos Releases disponivel so listados em www-1.ibm.com/services/sl/swm/ no caso de Solucdes de Loja de Varejo (RSS), e em www-1.ibm.com/servers/eserver/iseries/sftsol/subscript2.htm para todos os demais Programas. A lista pode ser obtida também junto ao representante de marketing IBM ou Parceiro Comercial IBM do Cliente. (b) Periodo Inicial de Licenciamento de Novos Releases: O Cliente precisa escolher entre o perioda de um ano, caso em que 0 encargo jd pode estar incluido no custo do Programa, ou de trés anos de Licenclamento de Novos Releases mediante um encargo adicional. A selecdo é feita no momento em que o Cliente efetuar 0 pedido do Programa. O Perfode Inicial de Licenciamento de Novos Releases comeca na data em que a IBM disponibiliza o Programa para o Cliente. Se o Programa fizer parte de uma oferta agrupada de iSeries, a durac¢do do Periodo Iniclal de Licenciamento de Novos Releases sera ajustada para que sua expiragao coincida com a dos demais Programas do grupo. Nesse caso, 0 Perioda Inicial de Licenciamento de Novos Releases poderd ser menor que um ano, {c} Periodas Subseqiientes de Licenciamento de Novos Releases (de acordo com esse Presente)}: Um ou trés anos, 4 escolha do Cliente. No caso de iSeries e pSeries, se o Cliente rescindir S&S a IBM nao efetuard qualquer crédito relativo a parte ndo-utilizada de um Periodo de Licenciamento de Novos Releases. (d) Renovagio (de acordo com esse Presente): E responsabilidade do Cliente renovar 5&5 ao fim de cada Periodo de Licenciamento de Novos Releases. A IBM renovaré S&S que estiver expirando de acordo com os termos do Presente e encargos vigente naquela data, se ela receber a solicitagao de renovacdo do Cliente (p.ex., carta-pedido, ordem de compra) no maximo até a data de expiracdo. Periodas de Licenciamento de Novos Releases subsequentes comegam no dia seguinte ao fim do Perfodo de Licenciamento de Novos Releases anterior. (e) Licenciamenta de Novos Releases: (i) AIBM disponibiliza para o Cliente a versao, release ou atualizagao mais recente comercialmente disponivel dos Programas para os quais o Cliente adquire 5&S de acordo com esse Presente, sempre que algum se tornar disponivel. Para Programas pSeries sob esse Presente o Cliente podera obter migragées para qualquer versdo, release ou atualizagdo corrente comercialmente disponivel. (ii) A IBM oferece assisténcia para o Cliente em suas 1) perguntas rotineiras, de curta duracdo, relacionadas ao uso {como fazer) e instalac&o; e 2) perguntas relacionadas ao codigo. {iii} AIBM oferece assisténcia via telefone e, se disponivel, acesso eletrénico, apenas parao pessoal de suporte técnico de Sistemas de Informacao do Cliente, durante o hordrio norma! de expediente (horério comercial publicado pela IBM) do centro de suporte IBM que atende o Cliente. Essa assisténcia nao esta disponivel para os usudrios finais do Cliente. A IBM oferece assisténcia para problemas de Severidade 1 todos os dias do ano, 24 horas por dia. Para obter mais detalhes consulte o Gula de Suporte de Software da IBM, que pode ser encontrado em techsupport.services.ibm.com/guides/handbook.html. Proposta Comerciat n° 57-MSYMOU4 Confidencial BNDES / IBM Pagina 14 de 46').
source_page('doc_ocs_085_2020',53,'bara {iv) Em alguns casos a IBM pode solicitar permisso do Cliente para acessar o sistema dele e assim ajud-lo a isolar a causa de um problema de software. (v) S&S nao inclui assisténcia para 1) projeto e desenvolvimento de aplicativos; 2) uso dos Programas pelo Cliente em ambiente diferente de seu ambiente especificado de operagda; ou falhas causadas por produtos pelos quais a IBM nao é responsavel de acordo com esse Presente. (f) Encargo de Licenciamento de Novos Releases Apos a Licenga: O encargo para retomar 5&5 no caso do Cliente (i) no ter renovado o suporte antes do fim do Periodo de Suporte entdo vigente ; au (ii) ter reseindido o Licenciamento de Novos Releases. Um Periodo de Licenciamento de Novos Releases para retomar SWM S&S comeca na data em que as partes celebram um novo presente. (g) Transferéncia de Licenciamento de Novos Releases I8M em Maquinas iSeries e pSeries: Além do disposto abaixo na SecHo 3. Condicées de Transferéncia de Licenciamento de Novos Releases, S&S para Programas operando em maquinas iSeries ou pSeries (i) se aplica a uma maquina designada (tipo, modelo e numero de série}; & (ii) sé pode ser transferido para outra maquina que esteja licenciada para o mesmo sistema operacional em um nivel de release igual ou mais recente. (h) AlteragSes dos Encargos de Licenciamento de Novos Releases: A IBM poder4 aumentar os Encargos de Licenclamento de Novos Releases sem notificagdc. Um aumento nao seré aplicdvel ao Cliente se a IBM receber o pedido de $&S do Cliente antes da data de antincio do aumento e se até trés meses depois da IBM receber o pedido do Cliente ela disponibilizar S&S para o Cliente. 0 Cliente recebe o beneficio de uma redugdo nos Encargos de Licenciamento de Novos Releases para valores que venham a ser devidos a partir da data de vigéncia da redu¢do, inclusive. 3. Licenciamento de Novos Releases 1, O encargo de S&S durante cada Periodo de Licenciamento de Novos Releases, denominado Encargo de Licenciamento de Novos Releases, é faturaco antecipadamente. 2. O Encargo de Licenciamento de Novos Releases pode variar, dependendo por exemplo da maquina (tipo/modelo), do Programa ou do grupo de Programas. 3. Os valores se tornam devidos e devern ser pagas quando do recebimento da fatura. O Cliente concorda em pagar correspondentemente, inclusive quaisquer encargos moratérios. 4. Se alguma autoridade exigir o pagamento de taxa, Imposto, gravame au encargo, excluindo os pagamentos com base nos rendimentos Ifquidos da IBM, sobre S&S que a IBM fornecer de acordo com esse Contrato, o Cliante concorda em pagar aquele valor conforme especificaco na fatura, ou entdo apresentar documentos comprovando isen¢ao, 4. Transferéncia O Cliente pode transferir S&S apenas para um local dentro de sua Empresa e localizado no Brasil. 5 Responsabilidade do Cliente Praposta Comercra! n° 57-MSYMOU4 Confidencial BNDES / IBM Pagina 15 de 46 ay').
source_page('doc_ocs_085_2020',54,'O Cliente concorda que quando ele adquire S&S para um Programa: 1. ele ir4 adquirir S&S no mesmo nivel de autorizac3o de uso que tem o Programa para 0 qual ele esta adquirindo S&S, bem como para todas as cdpias do Programa usadas naquele mesmo local. {sso inctui Programas que o Cliente ja tenha adquirido, e os que ele possa adquirir depois; 2. O Cliente concarda que ele é responsavel pelos resultados obtidos ao usar S&S; 3. O Cliente é responsavel por proteger adequadamente seu sistema e todos os dadas nele contidos sempre que a IBM efetuar acesso remoto autorizado pelo Cliente para ajuda-lo a isolar a causa de um problema de software; 4. ele deve conceder a IBM acesso suficiente, livre e seguro as suas instalagdes para que a IBM possa cumprir suas obrigagdes; 5. ter equipamento au programas especificados instalados em sua localidade, se S&S for fornecido através de uma ligagdo de telecomunicagées. 6. Garantia de Licenciamento de Novos Releases A IBM garante que o S&S sera fornecido usando cuidado e capacitagdo, e de acardo com sua descrigo atualizada. AS garantias ser&o anuladas no caso de mau uso, acidente, modificacéo, ambiente fisico ou operacional inadequado, operagdo em ambiente diferente do ambiente especificado de operacao au falha causada por um produto pelo qual a IBM nao seja responsavel. A|BM nado garante fornecimento ininterrupte ou livre de erros de S&S. ESTAS GARANTIAS SAO AS UNICAS GARANTIAS DO CLIENTE, E SUBSTITUEM TODAS AS DEMAIS GARANTIAS OU CONDICGES, EXPRESSAS OU IMPLICITAS, INCLUSIVE, MAS NAO SE LIMITANDO A, AS GARANTIAS OU CONDICOES IMPLICITAS DE COMERCIABILIDADE E DE ADEQUACAO A UMA FINALIDADE ESPECIFICA. Proposta Comercial n° 57-MSYMOU4 Confidencial BNDES / IBM Pagina 16 de 46 vy aa').
source_page('doc_ocs_085_2020',55,'Termos Contratuais Mediante a assinatura do presente Instrumento, o Cliente declara ter conhecimento dos termos e condicées do Contrato de Relacionamento com o Cliente, doravante denominado "Contrato", aceitando que o mesmo faca parte integrante do presente Instrumento como se nele estivesse transcrito. O Contrato se encontra registrado no sistema e-Sign sob o n. QP20190729222041, na sua versdo n. Z126-6548-BR-904-2019, que esta disponivel para consulta no endereco da Internet: https://www.ibm.com/easytools/runtime/prod/public/esign/Customer/download.wss?doci d=63554&file=CRA_ LEGAL+BR 2126-6548-09-04-2019-br-pt-br.pdf, 3.1 O Adendo de Processamento de Dados da IBM (“DPA”), que pode ser acessado em https://www.ibm com/support/customer/csol/terms/?ref=Z126-7870-02-03-2019-z22-pt-br, e 0 Apéndice do DPA, aplicam-se e suplementam o Contrato, se a medida em que a Regulamentagdo Geral de Protegdo de Dados da Unido Europeia (EU/2016/679) se aplica ao Conteudo. O Apéndice do DPA aplicdvel ao Servico pode ser encontrado em: https://www- 355.ibm.com/technologyconnect/gdpr/index.xhtml?aliasid=Gdpr 3.2 Protegdo de Dados - O Anexo de Processamento ce Dados (DPA em inglés) que pode ser visualizado em http://ibm.com/dpa e seu Suplemento https://www.ibm.com/mysupport/s/article/support-privacy, aplicam-se e modificam o contrato anteriormente referenciado no caso e a medida em que o Reguiamento Geral de Protegao de Dados UE 2016/679 (GDPR) seja aplicdvel aos Dados Pessoais do Cliente, conforme descrito no DPA. 3.3 O Adendo de Processamento de Dados da IBM (“DPA”), que pode ser acessado em http://www.ibm.com/dpa, e o Apéndice do DPA, aplicam-se e suplementam o Contrato, se a medida em que a Regulamentacao Geral de Protegéo de Dados da Unido Europeia (EU/2016/679) se aplica ao Contetido. O Apéndice do DPA aplicdvel ao Servico pode ser encontrado em http://www.ibm.com/mysupport/s/article/support-privacy Todas as relac¢ées referentes ao objeto deste Instrumento, serdo regidas unica e exclusivamente pelos seus termos e condicdes, Toda e qualquer Pedido ou Ordem de Compra ("Orden"), ou documento equivalente, emitido pelo Cliente, deveré mencionar, explicitamente, o numero deste Instrumento e a emissdo dentro da validade do mesmo, sem © que a Ordem ndo sera aceita pela IBM. Em caso de conflito, os termos e condigées deste Instrumento prevalecer4o sobre a Ordem. Quaisquer condicdes eventualmente existentes na referida Ordem que aqui nao tenham respaldo serdo consideradas sem efeito e nutas de pleno direito, ndo gerando quaisquer obrigagées entre as Partes. Quaisquer sugestées de alteragdo dos termos e condicées deste Instrumento deverdo ser apresentadas pelo Cliente através de contraproposta formal 4 IBM, antes da assinatura deste documento. A cantraproposta devera ser negociada pelas Partes para e produzir qualquer efeito. Todas as Ordens enviados pelo Cliente a IBM antes da apreciacao da contraproposta serdo regidas pelos termos e condi¢des apresentados neste Instrumento. Esta Proposta, seus respectivos Anexos, Contratos e/ou Formularios referenciados na Clausula TERMOS CONTRATUAIS acima, e recebidos pelo Cliente, constituem o acordo completo relativo a esta Proposta e substituem qualquer comunicago prévia, verbal ou escrita, relativa ao objeto aqui especificado. A assinatura pelas Partes, desta Proposta, representa a plena e total aceita¢o dos termos e condigées constantes dos citades documentos. Proposta Comercial n° §7-MSYMOU4 Confidenciat BNDES /1BM Pagina 17 de 46').
source_page('doc_ocs_085_2020',56,'E, por estarem assim justas e contratadas, as Partes, através de seus representantes legais abaixo assinados, assinam o presente Instrumento em 2 (duas) vias, na presenga das testemunhas abaixo firmadas. de de De Acordo: Bance Nacional de Desenvolvimento Econémico Social - BNDES Por. Representante Legal Nome (legivel): CPF; TESTEMUNHAS: Won En DER Tre De Acordo: {BM Brasil — Industria, Maquinas e Servigos LTDA. Por puatane Bud, cast Coa Rapresentante Legal Nome (legivel): awndaya Raver a OF ORB BYE 967-3] Assinatura Nome (legivel): MARHS YI PERK EIB CPEOAE "FI2199 ~ 79 Assinatura Nome (legivel): CPF: Proposta Comercial n° 57-MSYMOU4 Confidencial BNDES / IBM , Pagina 18 de 46 Ge').
source_page('doc_ocs_085_2020',57,'Anexo 1 - Proposta de SW - Encargos zMLC Proposta de Programas IBM Data Prog/ Disp. sobtteensa/ | ye icsy | atde Eneargas Referéncia Part Number Unitdrlos (RS) Totais (RS) (**) 5650Z0S 2/08 1 NC NC 01/01/2020 2/05 V2 _$017291 DFSMS : NC NC - dsshsm _AAC30073 - 1 3.209,34 3.209,31 - _AAC30074 - 1a 84,3 1.180,20 - _AAC30075 - B 843 1.095,90 - _AAC30076 - 35 843 1.264,50 : _AAC30077 - 42 71,62 3.008,04 - _AAC30078 - 58 80,1 4.645,80 . 8017294 hina - NC NC . _ANDP0082 - L 1.109,16 1.109,16 : _01728T im ~ ve - NC NC - _AAAO0073 - L 13,383,78 13,389,78 : _Aaao0074 : 4“ 1.471,80 20.605,20 : _AKAQDO7S - a 1.471,80 19.133,40 - _AAA00076 : 15 1.471,80 22.077,00 ; __-AKAQ0077 : a2 1.197,71 50.303,82 : _Aaaooo78 : 58 1.189,25 68.976,50 - 501729¢ ws ve : NC NC : _AABZ20082 - 1 527,15 527,15 : _Aa820083 : 4 59,04 828,56 : _AABz0084 : 13 59,04 767,52 - __AABZ0085 - 15 59,04 885,6 7 _AAB70086 : 42 50,56 2.123,52 - _AABz0087 : 58 50,56 2.932,48 : 2/08 V2 _SOL729F Security : NC NC - Server _AACHOOB2 - 1 792,83 792,83 - _ARCHOOB3 : 14 101,21 1.416,04 : _AAcHO084 : B Lo1,24 1.315,73 - __AACHOOBS : 15 101,21 1.518,15 - _AACHOO86 : 2 84,3 3.540,60 : _ANCHOO87 - 58 84,3 4.889,40 : Praposta Comercial n° 57-MSYMQU4 Confidencial BNDES / IBM Pagina 19 de 46').
source_page('doc_ocs_085_2020',58,'_s017290 Os 2 : NC NC - _AACDO073 - 1 1.158,12 1,158,12 . _AAcD0074 M4 29,16 408,24 . "_AACDIOO7S ; 3 29.16 379,08 - _AACDOO76 - 15 23.16 4374 - ~_AACDOOTT : a 29,16 1.224,72 - __AACDON7S: - 58 29,16 1.691,28 - Total SWO - - - 236,833,93 - 5635103 prreresa 1 NC NC 01/01/2020 DITTOVESA 5001819 renee - NC NC - FUN __AAAKUODS - 1 4,707,614 4.707,61 - Total SWO - - - 4.707,61 - Enterprise 5655EC6 COBOL for L NC NC 01/01/2020 2/08 VE 1M _SOL7RBR cuerorse - NC NC - 2/08 —_AAABII27, - 1 2.840,42 2.840,42 - __AAABO123, - 4 116,92 1.63688 - __AAABO129 - 13 229,72 2.986,36 - __AAABO130. - 1s 363,35, 5.450,25, - _AAABOL31 : a2 58,48 2.456,16 - _AAABOL32 - 58 58,48 3.391,84 : Total SWO - - - 18.761,91 - Totals (R8) - : 260.303,45, : *BNDES tem 30 dias para a instalagéo da maquina nove a partir da dato de assinatura. Caso contrério, 0 % de 6% sera aplicado em seus pregos unitarios. Proposta de SW - Encargos zMLC (Monthly License Charges) A18M, em resposta a sua solicitacdo, apresenta a presente proposta para o fornecimento de licengas de uso de software dos programas listados neste documento ("Programas"), segundo os termos a seguir expostos que deverdo pautar a emissdo do contrato pelo Cliente. Os Programas esto grotegides por direitos autorais, razéo pela qual sao licenciados e néo vendidos. A propriedade nio é, assim, transferida ao Cliente, sendo que os encargos cobrados referem-se ao direito de uso dos softwares. Os programas somente podem ser usados na(s) maquina(s) para a(s) quallis) o Cliente obteve a(s) licenga(s) @, portanto, fica o Cliente declara estar ciente de que ndo pode sublicenciar, ceder ou transferir a(s) mesma(s), copiar e distribuir a terceiros, reverter a montagem ou a compilacdo ou, de qualquer forma, traduzir os Programas. Proposta Comercial n° 57-MSYMOU4 Confidencial BNDES / IBM Pagina 20 de 46').
source_page('doc_ocs_085_2020',59,'Encargos Os encargos dos Programas, informados na “Configuragéo de Programas", ja incluem todas as despesas de produgiio e envio, bem como os impostos que incidem sobre os mesmos. Condigdes de Pagamento Enecargos Continuos A 1BM faturard mensalmente os encargos continuos (definidos como aqueles devidos durante 0 prazo do contrato}, cabendo ao Cliente paga-lo até o dia 5 (cinco) do més subseqtiente ao més em que o servico for prestado, ou em 30 {trinta) dias corridos da data de emissao da fatura, inclusive, © que ocorrer por Ultimo. Pagamento: Os valores dos encargos deverdo ser pagos na data de vencimento da Nota Fiscal Fatura de Servicos (NFFS). Reajuste Na hipdtese de prazos contratuais, incluindo renovagdes, superiores a 24 {vinte e quatro) meses, as partes deverdo negociar reajuste especifica para o MLC com base no percentual inflaciondrio acumulado dos 24 (vinte e quatro) meses antecedentes, de acordo com a indice oficial estipulado, 0 qual deverd ser formalizado por meio de aditivo contratual. Encargos de Licenca de Software zSeries Qs encargos relativos aos programas executados em uma maquina IBM,devem ser pagos de acordo com os termos e condic¢ées do Anexo de Encargos de Licengas para Capacidade Utilizada {(INTC-6516-10), abaixo. Relatérios de Sub-Capacidade (SCRT), conforme definigao contida no INTC-6516-10, no podem ser usados para efetuar novos pedidos ou descontinuagdes de ticencgas, tampouco para mover as licengas entre maquinas, reportar ampliacées de modelo de maquina ou ativar/desativar dispositivos de Programa. Qualquer alteracdo na configuracado athual da maquina do Cliente e/ou nas licencas de Programa deve ser refletida em um Termo de Alteragdo Contratual (Aditiva), ou mediante a celebrac&o de um novo Contrato, a ser assinado pelas partes, que indicaraé claramente oS encargos revisados. Ambas as partes concordam que o aumento da capacidade da(s) maquina(s), por meio da aquisigao de nova(s) maquina(s} ou ampliagdo de modelo(s) de maquina(s) ja instaladas, sera utilizado como base para a elaboragao do Termo de Alteracdo Contratual (Aditiva) ou a celebragao da um novo Contrato, concomitantemente com a celebracdo do Contrato de Compra e Venda de Maquinas. Os pregos dos softwares MLC (Monthly License Charge) descritos no presente documento foram calculados para utiliza¢do exclusiva sob a familia/tipo de hardware(s) mencionada(s) na tabela "Maquina Designada". Caso © cliente opte por fazer upgrade de processadores dentro da mesma familia/tipo de hardware, por exemplo apenas aumentar o ntimero de processadores de um hardware 213 (tipo 2964), os precos de referéncia serdo mantidos. Propasta Comercial n° 57-MSYMOU4 Gonfidencial BNDES /|BM Pagina 21 de 46').
source_page('doc_ocs_085_2020',60,'Contudo, caso seja ativado um novo hardware de uma nova familia/tipo - por exemplo a substituicdo um 213 (tipo 2964) por um 214 (tipo 3906) - havendo o upgrade de familia/tipo, toda a tabela de preco de referéncia descrita no presente documento deverdser atualizada. Para os casos onde houver multiplos hardwares conectados através de um sysplex, haverda necessidade de atualizacaéo da tabela de precos referéncia somente quando ocorrer o upgrade Para nova familia/tipo de todos hardwares participantes do sysplex. Caso o ambiente seja composto por diferentes familias/tipa de mdquinas, o sysplex deveraseguir 0 os precos de referéncla para ambientes mistos. Os pregas considerando a nova referéncia passarao a ser validos a partir do més subsequente a instalacdo dos softwares no novo hardware comprovado através do relatério de consumo SCRT. Sem prejuizo do dispasto acima, com base na elaborac¢3o do Termo de Alterac3o Contratual (Aditivo) ou a celebracgdo de um novo Contrato, o Cliente autoriza a 1BM a faturar: a) efetuando qualquer aumento ou diminuigao de capacidade conforme Relatdrio de Sub-Capacidade, b) o produto reportado no relatério de sub-capacidade e n3o licenciado para aquela maquina, de acardo com os termos e candigées de licenciamento daquele produto contratado para outra maquina. O Cliente concorda em pagar tais encargos revisados na forma prevista nesta Proposta. Relatdrios de Sub-Capacidade que nado sejam enviados até a data considerada "data timite" (dia 9}, resultardo no faturamento em fungao da Capacidade Plena do Modelo Légico, tendo em vista a configuracao da maquina do Cliente efetivamente em uso a época. Trata-se de uma regra mundial, prevista no link do Subcapacity Corner: hetp://www- 03.ibm.com/systems/z/resources/swprice/subcap/index.html, 9 qual delimita a data de envio do relatorio SCRT como segundo dia do més, com tolerancia até o nono dia. Migracao entre versées de produtos Os programas constantes dos Contratos/Aditivos anteriores, que tiveram suas novas versdes contratadas pelo presente Instrumento, se reportadas no Relatéria de Sub-Capacidade (SCRT), apés assinatura deste, terdo sua cobranca efetuada conforme segue abaixo, Quando a nova versio e a versdo antiga(s) sdo elegiveis para os precos em Sub-Capacidade, a nova versao sera cobrada pela combinacdo entre o pico simultaneo de MSUs de ambas as versSes, como reportado no relatério de Sub-Capacidade do cliente. Quando ambas as versSes do produto estéa em execucaa, 0 SCRT vai reportar a combinac&a corrente do pico de MSUs das duas versées em uma linha contende o nome do produto com um sufixo "{All)", por exemplo, "DB2 for 2/OS (All)", Se apenas uma versdo do produto é relatada pelo SCRT, ent&o, a nova versdo é cobrada conforme o relatério de MSU’s da verso reportada. Quando os encargos de Full-Capacidade se aplicam, os encargos para a nova versio e a versdo antiga(s) sS0 baseados no valor de MSUs da capacidade total da Maquina e faturacas pelo prego da nova versdo a partir da data de licenciamento da nova versdo. Quando o faturamento baseado na capacidade total da maquina se aplicar, a quantidade de MSUs para a nova versao serd a correspondente a capacidade total da maquina. Novos programas contratados, estando o Cliente j4 em sub-capacidade, serfo faturados da seguinte forma: Proposta Comercial n° 57-MSYMOU4 Confidencial BNDES / IBM. Pagina 22 de 46').
source_page('doc_ocs_085_2020',61,'a, més da instalagdo (x-2) - nada sera faturado independente do dia que processau a instalagao. b. més seguinte a instalacdo (x-1) - serd faturado baseado na capacidade utilizada pelo 2fOS, c. dois meses apds a instalacdo em Cliente (x) - par jd estar em sub-capacidade, sera faturado baseado na quantidade de MSUs reportada no relatério enviado com os dados coletados no més x-2, Independente da data de desligamento do SW, os encargos serdo devidos até o tiltimo dia do més em que ocorre referido desligamento. Os produtos de encargos Unicos, que ja tiverem sido pagos pelo Cliente em contratos anteriores, nao serao devidos novamente, a menos que haja alguma diferenca com relacéo a aumento de capacidade, quando deverd ser faturada apenas a diferenca. Cancelamento de Produtos Para o cancelamento de produtos, a IBM nao pratica pro-rata. Cancelamentos solicitados no més corrente serao processados no més seguinte, quando ndo haverd cobranga do referida produto. Migragdo de maquinas Durante uma migracdo entre mdquinas, o cliente se compromete a enviar relatdrios mensais {SCRT) de ambas as maquinas até a conciusdo da migracéo no prazo de um més calendarie - dia 02 de um més atéo dia 01 do més seguinte (més calenddrio segundo os relatérios SCRT). Ourante esse periodo sera considerado o maior consumo entre os relatérios segundo os precos da maquina mais atualizada. Caso a migracdo exceda o prazo de um més, o cliente sera cobrado por ambos os relatérios até a conclusao da migracgao. Caso o cliente utilize qualquer valor acima das MSUs contratadas, deverd haver o acerto de contas no prazo maximo de 30 dias para a cobranga adicional desse uso nao autorizado, apds envio da proposta IBM contemplando esta capacidade. Delivery A IBM nao realiza entrega via midia fisica. O delivery dos produtos sera feito exclusivamente via Shopz. Suporte incluso no licenciamento zMLC Suporte remoto cobrindo busca de solucdo de defeito e busca de determinacdo de problemas dos pradutos MLC (licenca com pagamento mensal} de mainframe. O suporte telefénico esta disponivel através dos niimeros (11) 3885-9966 (SP) ou 0800-728-7378 (demais localidades) e na internet com abertura de um chamado eletrénico (ESR) no seguinte enderego: http://www.ibm.com/support/br/pt/ Hordrio de atendimento: 2% a 6afeira, em hordria comercial (das 8h30m as 17h30m}, exceto feriados, para duvidas ou problema; Diretrizes para Ambiente de Contingéncia e Disaster Recovery Proposta Comercial n° 57-MSYMOU4 Confidencial BNDES / IBM Pagina 23 de 46').
source_page('doc_ocs_085_2020',62,'Classificagées de Ambiente de Contingéncla (Backup) O Hardware por si s6 no é classificado camo backup, apenas os programas que rodam nele serdo classificados numa das seguintes maneiras: COLD Maquina ligada contendo cépias dos programas que podem ser armazenadas para fins de backup no HW desde que os programas nio sejam inicializados ou executados. Nao haverd custos de licenciamento p/ esta modalidade, WARM Maquina ligada contendo cdpias dos programas que podem ser hospedadas para fins de backup no HW, os programas podem ser inicializado contudo devem permanecer inativos sem autorizago para executar qualquer tipo de workload, NAO devendo haver duplexing, espelhamento de dados, atualizacdo de arquivos, sincronizacao de programas, dados e outros recursos e também a comunicacgao com outras maquinas que estejam em produgao, Nao haveré custos de licenciamento p/ esta modalidade. HOT Maquina ligada contendo céplas dos programas podem ser hospedadas para fins de backup no HW e estas serem inicializadas e executarem workload, contuda deve ser aberto um pedido de licenciamento para os programas junto a ISM, podendo neste caso haver duplexing, espelhamento de dados, atualizac¢do de arquivos, sincronizaco de programas, dados e outros recursos ¢ também a comunicagao com outras maquinas que estejam em producao. Havera custos de licenciamento p/ esta modalidade. Esta operacdo suplementar dos programas pode se prolongar por um periodo determinado enquanto o HW de producdo se encontra inoperavel. Se este periodo se tornar excessive (ex. 3 semanas), 0 cliente e a IBM devem rever a situagao de Disaster Recovery (DR) do HW em questao. Para consulta temos os links: http://ww'' 03.1bm.com/software/sla/stadb nsf/pdf/policies/Sfile/Feb-2003-ICA-backup.pdf e também o hitp://www-03.1bm.com/software/sla/sladb.nsf/pdf/nolicies/Sfile/Feb-2003-IP A-backup.pdf P ica de testes de Ambiente de Contingéncia (Backu Quanto aos Testes para Ambiente de Contingéncia, podem ser realizados simultaneamente em Maquina Designada em Producao. Os testes nao incluem Trabalho Produtivo, Desenvolvimento, Manutenc&o de Programa ou Teste de Programa. No haverd custos para testes, havendo limitagdo de 1-3 testes por ana, cada um com 2-3 dias de duracdo, Se mais ou mais testes forem necessdrios, sera necessdria regularizagdo contratual. Testes em CBU — Para CBU, o Cliente deve observar os termos e condigdes estabelecidos no Contrato CBU que prevalecerdo sobre os demais termos e condicGes. ENCARGOS MORATORIOS: Proposta Comercial n° §7-MSYMOU4 Confidencal BNDES / IBM Pagina 24 de 46 —s').
source_page('doc_ocs_085_2020',63,'O nao pagamenta de quaisquer valares devidos pelo Cliente nas datas acima mencianadas das NFF e Faturas Comerciais implicard a incidéncia dos seguintes encargos moratdrios, até a data do efetivo pagamento: * Correcdo Monetdria com base na evalugao do IGP-M (FGV), mais Juros de mora de 1% (um por cento) ao més, ambos calculados "pro rata die"; e * Multa moratoria de 2% (dois por cento) sobre a saldo devedor em atraso Os encargos moratérios constardo do documento de cobranca e dever&o ser pagos através desse documento enquanto a fatura permanecer em cobrang¢a bancaria. Caso 0 IGP-M (FGV) seja extinto, venha a se tornar inaplicavel em virtude de disposigéo legal ou, por qualquer outro motivo, seja impossivel a sua utilizagaa, as Partes concordam na utilizacéo do indice de Pregos a0 Consumidor da Fundacdo Instituto de Pesquisas Econdmicas (IPC-FIPE). Tabela de Encargos de Licenca por Capacidade Utilizada IBM Sistema z (Exhibit) - (INTC 6324-11) 1, Sistemas Operacionais Elegiveis 2/05 5650-ZOS 2/OS 5694-A01 2/0S.e 5655-G52 (o proprio 2/05.e nao é elegivel a WLC) 2/TPF 5748-115 {z/ TPF nao é elegivel para encargos agregados, e nao oferece suporte para a funcHo limitadora) 2. Maquinas Elegiveis Para infarmagées de produto, consulte http://www.ibm.com/zseries/library/swpriceinfo/ 3. Dispositivos de Acoplamento Aplicaveis Facilidades Standalone de Acoplamento em um Sistema z, como listado na coluna de Maquinas da segdo Facilidades Standalone de Acoplamento em http://www. ibm.com/zseries/library/sworiceinfo/. Sistemas de Maquinas z nas quais as LPARs podem ser configurados para atuar come Facilidades de Acoplamento como listado em http://www.ibm.com/zseries/library/swpriceinfo/. MAquinas qualificadas sdo designadas pelas letras "CF" na coluna Facilidade de Acoptamento. Ambos requerem que a Maquina esteja rodando com o cddigo de controle Facilidade de Acoplamenta. 4, Fungées de Habilitacdo de Sistemas 1) Compartilhamento de Dados entre Aplicagées, incluindo: IMS TM com IMS DB ou DB2 CICS: com IMS DB ou DB2 ou VSAM RLS Compartilhamento de dados entre TSO e DB2 Proposta Comercial n° 57-MSYMOU4 Confidencial BNDES /IBM Pagina 25 de 46 A wT').
source_page('doc_ocs_085_2020',64,'ADAPLEX+ (Um produto do Software AG} ORACLE? Servidor Paralela para MVS (Um produto da Oracle Corp.) CA-IDMS Rel 14.0 (Um produto de Computer Associates Corp} CA-Datacom Rel 9.0 (Um produto de Computer Associates Corp) 2) Implementacao de GRS Estrela 3) Checkpoint JES2 no Dispositivo de Acoplamenta 4) Cache do banco de dados RACF 5) Processamento multisistemas SmartBatch 6) Recurso Genéricos VTAM 7) Sess6es Persistentes VTAM MULTINONE 8) Compartilha mento e chaveamento automatico de fitas 9} Log do sistema SYSLOG (OPERLOG) 10) Lag do sistema LOGREC 11) Log do sisterna Resource Recovery Services 12) Filas de mensagens compartilhadas WebSphere MQ. 13} Filas de recall comuns HSM 14) Compartilhamento aprimorado de catéloga ANEXO DE ENCARGOS DE LICENCA POR CAPACIDADE UTILIZADA IBM Sistema z (INTC 6516-10) 1. DEFINICGES EWLC (Entry Workload License Charges) - Modalidade de precificagdo mensal utilizada para equipamentos Business Class (z10BC, z9BC, eServer zSeries 2890 e 2800). A modalidade EWLC permite aos clientes qualificados pagar sub-capacidade software 1BM elegiveis com base na utilizago do LPAR ou LPARs onde esse produto é executado desde que estejam em um Sysplex Paralelo totalmente qualificado. WLC ou VWLC (Workload License Charges) — Modalidade de precificagéo mensal utilizada para equipamentos 18M System z rodando z/OS ou 2/TPF no moda 2/Arquitetura (64-bit). System 210 EC, System 29 EC, eServer zSeries 990, e eServer zSeries 900 servidores podem ser precificados por subcapacidade, quando em um Sysplex Paralelo ou quando stand-alone. AWLC (Advanced Workload License Charges) — Modalidade de precificagao mensal utilizada para equipamentos IBM 213 (z13), IBM zEnterprise EC12 (2EC12}, rodando 2/OS ou z/TPF no modo z/Architecture (64-bit), quando stand alone, ou quando em um Sysplex Paralelo, ou em quando em 2/TPF Loasely Coupled Complex. Os servidores IBM 213s (213s), IBM zEnterprise BC12 (zBC12) e [BM zEnterprise 114 (2114) podem ter AWLC quando em um z / OS ativamente acoplado Sysplex Proposta Comercial n° 57-MSYMOU4 Confidencial BNDES /1BM Pagina 26 de 46 Spee a').
source_page('doc_ocs_085_2020',65,'paralelo ou z / TPF Loosely Coupled Complex for camposto inteiramente de sistemas z ou servidores mais recentes. AEWLC (Advanced Entry Workload License Charges) — Modalidade de precificagdo mensal utilizada para equipamentos a IBM z13s (213s), 1BM zEnterprise BC12 (zBC12) ¢ IBM zEnterprise 114 (2114) rodando z/OS, z/TPF, ou 2/VSE em z/Arquiteture (64-bit). Todos os produtos elegiveis para sub-capacidade serdo tarifados usando a métrica de precos do AEWLC, os restantes produtos elegiveis a nado subcapacidade serdo tarifados utilizando a estrutura de pregos Tiered EWLC {TWLC). O AEWLC 6 precificado quando as mdquinas elegiveis estao em stand-alone, quando agregadas em Parallel Sysplex os pregos sdo mensaurados pela métrica AWLC Capacidade de Utilizag3o de LPAR do Produta — A maior quantidade de MSUs utilizadas pelas particdes ldgicas (“LPARS”) combinadas, nas quais um Programa da IBM sujeito aos encargos VWLC/ WLC/ AWLC/ AEWLC/ EWLC execute simultaneamente durante 0 Periodo de Relatdrio. A quantidade de MSUs é baseada em uma utilizagdo com média continua de quatro horas ("four- hour rolling average"). Capacidade de Utilizagdo do Produto - A maior quantidade de MSUs utilizadas simultaneamente por todas as copias de um Programa da IBM, que estejam executando na mesma Maquina Elegivel durante o Periodo de Relatério. A quantidade de MSUs & baseada em uma utilizagao com média continua de quatro horas ("four-hour rolling average"). Familia de Sistema Operacional - Um sistema operacional da IBM e 0 middleware 1BM que execute sob tal sistema operacional da IBM. Os sistemas operacionais aplicaveis da 1BM sao z/OS, z/TPF e z/VSE V4 ou superiores. LPAR Héspede - z/TPF ou z/OS, quando estiver executando sob 2/VM. Maquina Elegivel — Uma Maquina para a qual um Sistema Operacional Elegivel esté licenciado. As MAquinas Elegiveis est3o especificadas acima, nas descrigdes das modalidades: VWLC/ WLC/ AWLC/ AEWLC/ EWLC MSUs — Milhdes de Unidades de Servigo por hora; medida da capacidade da carga de trabalho de uma Maquina Elegivel. MSUs de Capacidade Total ~ A capacidade total de uma Maquina Elegivel. LPAR Nativo - 2/TPF ou z/OS, quando nao estiver executando sob z/VM. Periodo de Relatério — O periodo que comega no segundo dia de um més é termina no primeiro dia do més seguinte. Prego por Subcapacidade — Estabelecimento de encargos para os Programas da IBM sujeitos aos encargos VWLC/ WLC/ AWLC/ AEWLC/ EWLC e/ou CMLC com base em uma quantidade de MSUs inferior 4 quantidade total de MSUs de uma Maquina. Relatdrio de Subeapacidade — Um relatorio gerado pelo SCRT para permitir que a IBM calcule o Prego por Subcapacidade dos Programas sujeitos aos encargos VWLC/ WLC/ AWLC/ AEWLC/ EWLC e fou CMLC. O Cliente fica obrigado a enviar o relatdrio 4 IBM somente se o Preco por Subcapacidade estiver em vigor. SCRT - A versdo mais recente da Ferramenta de Relatérias de Subcapacidade da IBM (ou “BM $ub-Capacity Reporting Tool”) disponibilizada pela IBM. O SCRT analisa os dados dos Recursos de Gerenciamento do Sistema (“SMF” ou “System Management Facilities”}, os dados do SCRT89 e Proposta Comercial n° 57-MSYMOU4 Confidencial BNDES /1BM Pagina 27 de 46 = Cc').
source_page('doc_ocs_085_2020',66,'outros dados, calculando a Capacidade de Utilizac&o de LPAR do Produto para os Progremas da IBM sujeitos aos encargos VWLC/ WLC/ AWLC/ AEWLC/ EWLC e/ou CMLC. Sistema Operacional Elegivel - Um sistema operacional especificado na Secdo "Demonstrativo AWLC", que execute na modalidade 2/Architecture (64 bits) em ume Maquina Elegivel. 2. ENCARGOS 4) Encargos por Fullcapacity: Quando o cliente opta por nao enviar os relatérios SCRT, ou quando nao se submete as regras de subcapacidade previamente acordadas, os encarges $30 um valor mensal fixo. 2) Encargos por Subcapacidade: a. Encargos mensais se baseiam na quantidade de MSUs que aparecem no Relatério de Sub- Capacidade para o Programa na Maquina especificada durante o Periodo de Relatério. Este valor corresponde a Capacidade de Utilizagaéo da LPAR do Produto, ou, numa Maquina Elegivel nao particionada, precisa ser igual ao valor de MSUs a Capacidade Plena. Caso o Preco por Sub- Capacidade nfo esteja em vigor, os encargos mensais se baseiam nas MSUs a Capacidade Plena; NOTA: Informacio sobre o processo de faturamento da IBM, inclusive como determinar o Periado de Relatério aplicavel para os encargos de um determinado més, pode ser encontrada no web site "Canto de Sub-Capacidade", em http://www.ibm.com/zseries/swprice/subcap/; b. Novas licengas de Sistemas Operacionais sdo cobrados com base em MSUs a Capacidade Plena até que a IBM tenha processado o relatério de Sub-Capacidade Inicial para aquele Sistema Operacional Elegivel naquela Maquina, disponibilizando a precificago por Sub-Capacidade. c. Os encargos iniciais mensais para novas licengas de um sistema ndo-operacional serda baseados nas MSUs do sistema operacional aplicavel. d. depois que a precificacio por Sub-Capacidade tiver comecado para um Sistema Operacional Elegivel em uma Maquina, se um Programa nao aparecer em um Relatdério de Sub-Capacidade subsequente ao encargo mensal inicial, ele seré cobrado cam base no VWLC/ WLC/ AWLC/ AEWLC/ EWLC da quantidade minima de MSUs. @. se o Cliente decidir ter Pregos de Sub-Capacidade para qualquer Programa IBM VWLC/ WLC/ AWLC/ AEWLC/ EWLC em uma Maquina Elegivel, entao ele deve ter Sub-Capacidade para tados os Programas VWLC/ WLC/ AWLC/ AEWLC/ EWLC 18M naquela Maquina Elegivel. f. Data em que o Cliente deverd transmitir para a IBM os Relatérios de Sub-capacidade: Segundo dia do més, com tolerancia até o nono dia. g. O enderego de e-mail para transmissdo dos Relatérios de Sub-Capacidade para a IBM é& scrtrpt@us.iom.com, maiores informagdes verifique o seguinte Web site: http://Awww- Libm.com/servers/eserver/zseries/swprice/scrt, h. Mensalmente todas as parti¢des que radam z/OS devem ser reportadas. i. E necessario que o cliente guarde os registros SMF (70, 89), minimo de 95% para aceitagdo. j. O cliente deve se comprometer a criar um processo para as rodadas mensais da SCRT, além de alocar de um ponto focal para gerenciar este processo. Proposta Comercial n° 57-MSYMOU4 Confidencial BNDES / IBM Pagina 28 de 46 a/').
source_page('doc_ocs_085_2020',67,'3) Quando VWLC/ WLC/ AWLC/ AEWLC/ EWLC agregado se aplica a Programas IBM, os encargos agregados: a. est&o disponiveis apenas para Programas IBM usados numa Maquina Elegivel num Sysplex Paralelo. b. baseiam-se na soma de MSUs nos Relatdérios de Sub-Capacidade que o Cliente submete 4 IBM para cada cépia de um Programa IBM instalada em Maquinas Elegiveis qualificadas num Sysplex Paralelo. Caso nado esteja em vigor o Preco por Sub-Capacidade encargos agregados se baseiam nas MSUs a Capacidade Plena. c. exigern que duas ou mais Maquinas Elegiveis estejam acopladas ativamente usando as ligacdes de acoplamento e o Dispositivo de Acoplamento adequados especiticados na Tabela. d, Para as maquinas estarem ativamente acopladas, os seguintes critérios devem ser atendidos: i. Todas as maquinas do Sysplex Paratelo devem estar fisicamente conectadas por ligagdes de acoplamento a um Dispositive de Acoplamento comum. Além disso, o tempo de sincronizacao deve ser fornecido ao utilizar quaisquer ligacdes de timer a urn mesmo Sysplex Timer ou ae acoplar ligagdes que transportem informagdo de sincranismo do Protocolo de Tempo do Servidor {STP} em uma Rede de Sincronismo STP Coordenada {("CTN")}. Caso o Dispositivo de Acoplamento esteja dividido em LPAR''s, todas as m4quinas devem estar conectadas a mesma LPAR do Dispositivo de Acoplamenta, ii. Todas as imagens de Sistemas Operacionais Elegiveis que compem o ambiente Sysplex Paralelo devem ter pelo menos uma Fun¢io de Habilitagdo de Sistemas, conforme tistada na Tabela, utilizada em comum e ativada para usar © Dispositivo de Acoplamento ao longo de todas as imagens no Sysplex Paralelo. iii. A configurag3o e modas de operacdo descritos neste Anexo deve ser o mado de operacao normal para este ambiente. iv. Uma mquina sé pode estar num unico Sysplex Paralelo para efeito de faturamento. As imagens de Sisternas Operacionais Elegiveis que participam de uma ou mais Fungdes de Habilitagdo de Sistemas precisam ser responsdveis por pelo menos 50 por cento da carga total do Sistema Operacional Elegivel em cada Maquina Elegivel. No caso de existirem duas LPARs, cada uma representando 50 por cento da carga total do Sistema Operacional Elegivel, conectadas a dois Sysplex Paralelos, o Cliente poderd seleclonar em que Sysplex Paralelo a Maquina Operacional Elegivel sera incluida para efeito de faturamento v. Anualmente, se a IBM solicitar, o Cliente devera fornecer a IBM um Pacote de Verificagdo IBM Sysplex Completo (disponivet em: http://www- 03.ibm.com/servers/eserver/zseries/swprice/sysplex/sysplex_valid.html) em quatquer ano, enquanto o Cliente estiver sob a precificagdo WLC. e. Informagdes adicionais relativamente aos aspetos técnicos da agregacgdo Sysplex Paralelo e informacdes detalhadas sobre as ferramentas, processos e procedimentos podem ser encontradas no website da Sysplex Aggregation no URL seguinte: http://ibm.com/zseries/swprice/sysplex/ 3. RESPONSABILIDADES DA IBM AIBM: Proposta Comercial n° 57-MSYMOU4 Confidencial BNDES / IBM. Pagina 29 de 46 a/ ie').
source_page('doc_ocs_085_2020',68,'A) especificard, na Tabela a) as Maquinas Elegiveis e seus MSUs a Capacidade Plena, b) os Dispositivos de Acoplamento aplicdveis, c) Sistemas Operacionais Elegiveis, d) Fungées de Habilitagdo de Sistema, e e) a data e o processo para o Cliente transmitir 4 IBM os Relatorios de Sub-Capacidade; B) forneceré a Ferramenta de Relatério de Sub-Capacidade; C) ajustaré o VWLC/ WLC/ AWLC/ AEWLC/ EWLC em resposta as alteracdes que o Cliente indicar nos Relatorios de Sub-Capacidade que ele submeter; e D) registraré Maquinas Elegiveis quando o Cliente submeter os Relatorios de Sub-Capacidade iniciais. 4. RESPONSABILIDADES DO CLIENTE SOB PRECOS POR RELATORIO DE SUB-CAPACIDADE Q Cliente cancorda em: A) instalar e habifitar prontamente o cddigo para Programas IBM ou a Codificago Interna sob Licenga IBM Sistema z {"LIC"} do IBM zSeries necessario para estabelecimento de Precos por Sub- Capacidade; B) coletar e reter por um perfodo nao menor que seis meses os registros de dados SMF referentes a todas as LPARs, por Maquina, que sejam necessdrios para a Ferramenta de Relatérias de Sub- Capacidade para cada Periodo de Relatério; C) rodar a vers&o mais atuatizada da Ferramenta de Relatério de Sub-Capacidade contra os dados SMF coletadas a fim de produzir um Relatério de Sub-Capacidade. Atualizar o Relatério de Sub- Capacidade com as MSUs de Capacidade de Utilizagdo da LPAR do Produto referentes a qualquer Programa IBM para o qual os dados SMF necessdrlos nao possam ser coletados. Caso tenha havido circunstancias especiais durante o Periodo de Relatério, o Cliente pode ainda fornecer valores alternativos conforme definido no Guia de Utilizago do SCRT, para cada Programa IBM, com uma explicacdo para a discrepancia. D} enviar para a IBM dentro do periodo especificado na Tabela de Encargos de Licenga para Capacidade Utilizada: a. o Relatério de Sub-Capacidade iniclal baseado nos dados referentes ao Periodo de Relatério inicial completo, referente a cada Maquina Elegivel que o Cliente queira que a IBM registre na modalidade de Prego por Sub-Capacidade; e b. os Relatdrios de Sub-Capacidade subseqiientes que sdo baseados nos dados para cada Periodo de Relatério completo para cada Méquina Eleg(vel registrada. Relatérios de Sub- Capacidade ndo podem ser usados para efetuar pedidos ou descontinuar licengas, movimentar licengas entre Maquinas, reportar ampliagdes de modelos de Maquinas, ou para habilitar ou desabilitar dispositivos de Programas IBM. Ambas as partes concordam que Relatérios de Sub-Capacidade que reflitam uma alteragdo a Capacidade de Utiliza¢do da LPAR do Produto serao considerados como sendo pedidos colocados pelo Cliente sem exigir mais nenhuma ag3o por parte do Cliente, e o Cliente autoriza a IBM a efetuar qualquer aumento ou diminuicéo resultante no faturamento. Relatérios de Sub- Capacidade ndo submetides dentro do periodo estabelecido na tabela de Encargos de Licenga para Capacidade Utilizada: irdo resultar em Programas a serem faturacos com base nas MSUs a Capacidade Plena; Proposta Comercial n° 57-MSYMOU4 Confidencial BNDES / IBM Pagina 30 de 46').
source_page('doc_ocs_085_2020',69,'E) configurar sua Maquina para enviar semanalmente a IBM as Transmissées de Dados de Disponibilidade do Sistema ("TSAD") usando o Dispositivo de Suporte Remoto ("RSF", Remote Support Facility). Isto permite que a IBM verifique que as MSUs da Capacidade de Utilizagdo da LPAR do Produto que constam dos Relatérios de Sub-Capacidade que o Cliente transmite a IBM sejam consistentes com a efetiva configuragdo de maquina do Cliente. Uma forma alternativa de o Cliente coletar e transmitir estes dados é fornecida na publicagao "planejamento z/OS para Sub- Capacidade". Se 0 Cliente deixar de submeter os TSAD, isto poder resultar no faturamento dos Programas a base de MSUs a Capacidade Plena; F) designar uma pessoa da organizagdo do Cliente com autoridade para discutir e resolver prontamente quaisquer perguntas relativas a Relatérios de Sub-Capacidade ou a inconsisténcias entre o conteudo do Relatdrio de Sub-Capacidade, ou a autorizacao atual da licenga e os dados de configuracdo reportados através do RSF; e G) notificar a 1BM caso o Cliente decida migrar de Prego por Sub-Capacidade para WLC com base em MSUs a Capacidade Plena. 5, VERIFICACAQ DE CONFORMIDADE Para os propésitos desta secao, os "Termos do Programa CRA" significam os termos aplicdveis aos Programas CRA no Contrato de Cliente IBM e aos documentos de transagGes e anexos {inclusive este anexo}. Apés devida notificagio, a 1BM pode verificar se 0 Cliente esté em conformidade com os Termos do Programa CRA em todos os sites e em todos os ambientes, nos quais o Cliente usa ou instala Programas CRA (para teste, uso produtivo ou de outra forma). Essa verificagdo serd feita durante ohordrio comercial normal do Cliente e de uma maneira que minimize interrupcSes no andamento dos negécios do Cliente. AIBM pode usar um auditor independente para fazer a verificagda, desde que a IBM tenha um acordo de confidencialidade escrito em vigor com esse auditor. Como razoavelmente necessdrio para verificar o uso € a instalagdo dos Programas CRA do Cliente @ 0. cumprimento dos Termas do ProgramaCRA, o Cliente concorda em: 1) criar, manter e fornecer para a IBM e seus auditores registros escritos @ outros, saidas das ferramentas do sisterna e Outras informagées eletrénicas ou impressas do sistema, inclusive informagdes referentes as configuragées do sistema no qual as Programas CRA operam; e 2) permitir que a IBM @ seus auditores estejam presentes e observem o Cliente acessar as maquinas para fornecer tais registros, saidas e outras informagées do sistema. A IBM notificaré © Cliente por escrito se qualquer verificagao indicar que 0 Cliente nao esta em conformidade com os Termos do Programa CRA. O Cliente concorda em pagar prontamente quaisquer despesas adicionais e outros encargos. 0 Cliente se obriga a pagar corn base no uso e implementag&o que fizer dos Programas CRA ou pela n3o conformidade cam os Termos do Programa CRA a quaiquer tempo durante o perfodo que os Programas CRA estiverem licenciados para o Cliente, Os direitos e obrigacdes nesta seco permanecem em vigor durante o periodo em que os Programas CRA estiverem licenciados para o Cliente e por dois anos apds esse perioda. Esta seco aplica-se a todos os Programas CRA licenciados dentro da Empresa do Cliente, inclusive quaisquer licengas em Anexos e Documentos de Transagées separados, ndo obstante quaisquer provisées de auditoria em contrario que possam estar contidas nesses documentos. Ambas as Partes concordam que a integra do acordo entre elas com relacdo a esta transacdo consiste deste Anexo, dos Documentos de Transac&o aplicaveis e do Contrato IBM (au qualquer contrato equivalente em vigor entre elas) e que tais documentos substituem qualquer prévia Proposta Comercial n° 57-MSYMOU4 Confidencial BNDES / IBM Pagina 31 de 46').
source_page('doc_ocs_085_2020',70,'comunicacgao verbal ou escrita entre as Partes, Uma vez assinado, qualquer reproducdéo deste Anexo feita por meios confiaveis (por exemplo, fotocdpia ou facsimile} é considerada um original, desde que permitido pela Legislagado Local. AMBIENTE SYSPLEX PARALELO (INTC-5206-58)} Ambiente Sysplex Paralelo: Para ser elegivel a encargos de licenga Sysplex Paralelo, o Cliente precisa ter duas ou mais maquinas do Grupo A ativamente acopladas, usando os dispositivos e figagdes de acoplamento aplicaveis do Grupo Be operando os programas do Grupo C. Anualmente, se a IBM solicitar, o Cliente devera fornecer & IBM um Pacote de Verificagdo IBM Sysplex Completo (disponivel em http://www- 03.ibm.com/servers/eserver/zseries/swprice/sysplex/sysplex_valid.html} em qualquer ano, enquanto o Cliente estiver sob a precificagao PSLC. Encargos de Licen¢a Sysplex Paralelo serao baseados na soma das unidades de servico (mostradas coma mithdes de unidades de servico por hora (MSU) de todas as maquinas de um ambiente Sysplex Paralelo em que um programa é usado. Para estarem atlvamente acopladas, os seguintes critérios precisam ser atendidos: 1 - Todas as maquinas do Sysplex Paralelo precisam estar fisicamente conectadas através de conexdes de acoplamento a um mesmo Dispositivo de Acoplamento do Grupo B desta Tabela. Além disso, o tempo de sincronizago deve ser fornecido ao utilizar quaisquer ligag6es de timer a um mesmo Sysplex Timer ou ao acoplar ligacSes que transportem informagdo de sincronismo do Protocolo de Tempo do Servidor (STP) em uma Rede de Sincronismo STP Coordenada ("CTN"). OBS; Se um Dispositivo de Acoplamente for dividido em miltiplas Particées Logicas (LPARs), todas as maquinas precisam estar conectadas 4 mesma LPAR do Dispositiva de Acoplamento. 2 - Todas as imagens z/OS, z0S.e, 05/390 e MVS/ESA VS que compdem o ambiente Sysplex Paralelo precisam ter pelo menos uma funcao de capacitacao de sistemas ativada em comum para usar © Dispositivo de Acoplamento ao fongo de todas as imagens do sysplex. As funcées de capacitagdo de sistemas elegivels esto listadas abaixo: . Compartithamento de Dados em nivel de aplicacio, incluindo: fe} IMS/TM: com JMS DB ou DB2 CICS: com IMS DB ou DB2 ou VSAM RLS Compartilhamento de dados entre TSO e DB2 Um Banco de Dados elegivel de Fornecedor Independente de Software do Grupo C desta tabela. GRS em Implementacao Estrela JES2 Checkpoint no Dispositive de Acoplamento Cache da base de dados do RACF Processamento multi-sistema SmartBatch Recursos Genéricos do VTAM Sess6es Persistentes MULTINODE VIAM Compartilhamento e chaveamento automatico de fitas Logger SYSLOG do Sistema (OPERLOG) Logger LOGREC do Sistema Logger "Resource Recovery Services" do Sistema Filas de mensagens compartilhadas WebSphere MQ Filas de recall comuns HSM eoeeeere ee ao°0 Proposta Comercial n° 57-MSYMOU4 Confidencial BNDES / IBM Pagina 32 de 46 a” Ware').
source_page('doc_ocs_085_2020',71,'. Compartilhamento aprimorado de catdlogo 3 - A configuracdo e os modos de operacao descritos nesta tabela precisam ser 0 modo normal de Operacdo para este ambiente. As imagens 2/0S, 2/OS.e, OS/390 e MVS que participam das funcdes Sysplex listadas acima precisam representar pelo menos 50% da carga total z/OS, z/OS.e, 05/390 e@ MVS em cada maquina. Uma maquina s6 pode estar num Sysplex Paralelo, para efeitos de precos. Se a maquina for particionada, e as particdes estiverem em diferentes Sysplex Paralelos elegiveis, 0 Cliente podera selecionar em qual Sysplex Paralelo a maquina estara incluida para efeitos de faturamento. Aumentos em qualquer encargo PSLC de Programa do Sistema z que sejam devidos a mudangas de classificagdo MSU de alguma maquina para a qual o programa estava licenciado entrar’o em vigor por um perioda minimo de um més. O Cliente tem a op¢ao de selecionar o Workload License Charges {"WLC") ou o Parallel Sysplex License Charges ("PSLC")}, se estiver disponivel, mas nao os dois, para todos os programas IBM em uma maquina que tenha 2/OS ou 2/O0S.e licenciado para ela. Entretanto: 1 - Os programas IBM com WLC podem no estar licenciados para a mesma maquina que os programas IBM com PSLC; 2 - Uma vez que vocé selecionou o WLC, vocé nao pode voltar para o PSLC sem a aprovacdo prévia da IBM, que sera concedida a critério exclusivo da iBM; e 3 - Os Programas WLC ¢ os Programas PSLC podem nao ser agregados juntos para efeita de definicdo de precos. Informagées adicionais relativamente aos aspetos técnicos da agregagdo Sysplex Paralelo e informagées detalhadas sobre as ferramentas, processos e procedimentos podem ser encontradas no website da Sysplex Aggregation no URL seguinte: http://ibm.com/zseries/swprice/sysplex/ Grupo A Para informacdes de produtos IBM, Amdahl e HDs, consulte http://www.ibm.com/zseries/library/swpriceinfo/ (Veja Maquinas com PSLC=Sim ou PSLC=Age na coluna PSLC). Nota: A fim de uma Maquina IBM 2066, 2086 ou 2096 seja elegivel, o Cliente precisa assinar também o Anexo de Encargos Licenca de Software para EWLC, TWLC, zELC e z/OS.e, INTC- 6587). Grupo B Dispositivos de Acoplamento elegiveis podem ser um dos seguintes: 1. Dispasitives de Acoplamento isoladas em maquinas IBM ou de outro fabricante, conforme listados na coluna de Maquinas da seco de Dispositivos de Acoplamento Isoladas em http://www.ibm.com/zseries/library/swpriceinfo/ Maquinas Amdahl, Comparex, Fujitsu, HDS, Hitachi e Olivetti precisam ter os dispositivos de acoplamento externas instalados e operacionais. 2. Processadores (maquinas) em que LPARs possam ser configurados para atuar como Dispositivos de Acoplamento conforme listado na secdo apropriada do fabricante em http://www.ibm.com/zseries/library/swpriceinfo/ Proposta Comercial n° §7-MSYMOU4 Confidencial BNDES / IBM Pagina 33 de 46').
source_page('doc_ocs_085_2020',72,'Méquinas que se qualificam sdo designadas pelas letras "CF" na coluna de Dispositivo de Acoplamenta. As seguintes condi¢&es especificas se aplicam a estes processadores (maquinas): Para IBM: Uma maquina com um Dispositivo de Acoplamento Interno (CF), ou Um 9672, 2064, 2066, 2084, 2086, 2096, 2094, 2097, 2098, 2817, 2818, 2827, 2828, 2964, 2965, OU equipamentos mais atualizados com um ou mais complexos eletrénicos centrais (CECs} ou partigdes logicas rodando o cddigo de controle do Dispositivo de Acoplamento, ou Um 9021 com o nivel de engenharia 228270 ou posterior instalado, e uma particdo ldgica rodando 0 codigo de controle do Dispositivo de Acoplamento. Grupo C2 Qs seguintes programas, no nivel de release especificado ou superior, s40 requeridos. Descrigao Cédigo de Programa UM DENTRE 2/05.e (z/OS.e propriamente dito nao é elegivel a PSLC) 5655-G52 Ou 2/08 V2 5650-ZOS Ou Z/OS V1 5694-401 ou 05/390 5645-001 ou 0/390 V2 5647-A01 Ou JES2 5655-068, ou JES3 MVS/ESA Versdo 5 Rel 2.2, f fersdo 5 Release 2.2, @ 5655-069 Proposta Comercial n° 57-MSYMOU4 Confidencial BNDES / IBM Pagina 34 de 46 iY').
source_page('doc_ocs_085_2020',73,'com fungao plena ou qualquer das alternativas 1a5,e ACF/VTAM Vers&o 4 Release 3 5695-117 para MVS/ESA ou MVS/ESA Versdo S Release 1, e JES2 5655-068, ou JESS 5655-069 ACF/VTAM Versa 4 Release 2 para MVS/ESA 5695-117 Um Gerenciador de Banco de Dacias Paralelo - um dos seguintes: IMS/ESA Versdo 14 como dispositivo IMS DB 5635-A05 IBM Database 2 para MVS/ESA Versdo 11 5615-DB2 ADAPLEX+ (3) ORACLE? Paraltel Server para MVS (4} CA-IDMS Rel 14.0 (5) CA-Datacom Rel 9.0 (5) Um Gerenciador de Transagdes Paralelo - um dos seguintes: CICS/ESA Versdo-5 5655-Y04 IMS/ESA Versdo 14 com dispositive 1MS/TM 5635-A05 Tivoli Netview for z/OS Versdo 6 5697-NV6 WebSphere MQ for z/OS Versio 8 5655-W97 Enterprise Cobal for z/OS Versdo 5 5655-W32 Enterprise PL/I Versdo 4 5655-W67 Proposta Comercial n° §7-MSYMOU4 Confidencial BNDES / IBM Pagina 35 de 46 YY we').
source_page('doc_ocs_085_2020',74,'fee aia) (2) Qualquer alteraco a esta lista de programas precisa ser acordada por escrito pela IBM. (3) Um produto da Software AG. {4) Um produto da Oracle Corp. {5) Um produto da Computer Associates Corp. Tributos Os encargos/precos dos Servicos e/ou Produtos, objeto deste Conirato, incluem todos os tributas incidentes na data base, os quais sido de responsabilidade da IBM. Fica, entretanto, expressamente acordado entre a IBM e o CLIENTE que, caso ocorra alteracg&o quanto & aliquota e/ou quanto a forma de calculo e/ou quanto a base de calcula e/ou quanto a forma de recolhimento, e/ou quanto a tributagéo dos itens que integram o custo dos Servicos/Produtos, e/ou quanto a qualquer outro aspecto legal relativo aos tributos incidentes na data base, assim como caso ocorra a criagdo e incidéncia de novo tributo sobre a operagdo, os precos contratados serdo alterados de forma a refletir a diminuigdo ou aumento efetivamente ocorrida. Da mesma forma, caso ocorra alteragdo do originalmente prevista quanto aos locais de origem/destino dos Produtos e/ou aos tocais de prestagao dos Servicos, e/ou a alteragdo da forma de comercializagao dos Produtos e/ou Servicos, e/ou, ainda, a alteragdo da classificagao tributaria dos Servigos, os precos contratados sero alterados de forma a refletir o aumento ou a diminuigéo efetiva da aliquota de tributes cabiveis. Nos contratos que tenham como objeto exclusivamente a prestacdo de Servicas, ndo deverd ser deduzido do valor a pagar junto 4 IBM qualquer retencao efetuada em cumprimento de norma municipal que esteja em desacordo com a Lei Complementar Federal 116/03. Prazos — Prazo de Validade da Proposta: 30 dias a partir da data de emissdo. * Prazo para pagamento sem incidéncia de encargos moratérios: 35 (trinta e cinco) dia(s) apés a data de emissdo da NFF ou Fatura, inclusive. instalagao A instalagao e adaptacao dos Programas ao ambiente aperacional do Cliente, salvo se previsto em contrario neste documento. Se solicitado, a IBM possa prestar tais servicos mediante a cobranga de encargos em separado aprovados pelo Cliente e desde que dentro dos limites legais para aumento do valor contratual, Garantia Em relacao aos Programas, a IBM garante que na data de entrega eles estaréo de acordo com suas especificagGes. Apds aceitacao desta Proposta, o Cliente emitir4 um Instrumento Contratual apropriado com os Termos e CondigGes para formalizar a contratagdo. Proposta Comercial n° §7-MSYMOU4 Confidencial BNDES / IBM Pagina 36 de 46').
source_page('doc_ocs_085_2020',75,'Obrigacées da IBM: 1. AIBM obriga-se a manter durante toda a execucao da contrato, a compatibilidade com as suas obrigagdes assumidas e todas as condigées de habilitagdo e qualificagao comprovadas quando da assinatura do contrato. 2. AIBM sera responsdvel pelos danos diretos que causar ao Cliente e/ou a terceiros, nos termos do art, 70 da jai de ficitagdes. Ficam excluidos os danos indiretos, como por exemplo, perda de lucros ou de receita. 3. A IBM obriga-se a aceitar 0 aumento ou diminuicdo do valor total do contrato corrigido anualmente até o limite de 25% (vinte e cinco por cento). Disposigées Gerais 1. Nos termos da lei aplicdvel, o contrato do Cliente refletira as candigGes desta Proposta, incluindo-a como parte integrante, e incluird as clausulas sabre a completa qualificacao das partes, a forma de contrataco (referéncia ao processo administrativa de licitagdo, dispensa ou inexigibilidade)}, aceitag3o dos servicos (compativel com o objeto), crédito pelo qual correrd a despesa {dotaco orcamentaria e emissdo de nota de empenho), direitos e responsabilidades das partes, casos de rescisdo que poderdo apenas citar o artigo proprio da lei de licitagées, a legislag¢do aplicavel e o foro. 2. A IBM estard faturando o licenciamento da cessio de uso de Programas a partir do estabelecimento prestador cesses Servigos, a Filial Hortolandia - Rodovia SP-101 - Trecho Campinas - Monte Mor, Km 9 - Hortolandia - SP, CNPJ: 33.372.251/0062-78. 3. O Adendo de Processamento de Dados da IBM (“DPA”), que pode ser acessado em hitp:/fwww.ibm.com/dpa, @ o Apéndice do DPA, aplicam-se e suplementam o Contrato, se a medida em que a Regulamentagdo Geral de Protec3o de Dados da Unido Europeia {EU/2016/679) se aplica ao Contetido. O Apéndice do DPA aplicdvel ao Servico pode ser encontrado em http://www.ibm.com/mysupport/s/article/support-privacy Proposta Comercial n° 57-MSYMOQU4 Confidencial BNDES /1BM Pagina 37 de 46 VA SB').
source_page('doc_ocs_085_2020',76,'Anexo 2 - Proposta de zSW Maquina Designada Tipo/Mo Série delo 2059-B17| 02005GO 128.18-Y03| 8219C97 As Maquinas de numeros 2059-B17 e 2063-AG1,se descritas acima, sdo apenas para uso interno dos registros IBM. €ncargos Continues de Subscricao e Suporte Prog./ Descricgdo Qtd} Encargos Data Disp. sob Referéncia Licenga/ VU lUnitd] Totals “) Part rios| (R$) Number (RS) 5698551 |iBM Z Workload Scheduler S&S 1 - NC {01/02/2020 | SOLOCSIMIIBM Z Workload Scheduler S&S 18 - /18.133,38) - Total F - - /18.133,38} - SwOo Totais | - | - |28.133,38| - (RS) Produtos sem Encargos Prog./ Descricdo atd. Encargos Data Disp. sob Referéncia Licenga/ MSUS| Unitari| Totals cm) Part ‘as (RS: RS Number (Rs) (RS) 5698551 |IBM Z Workload Scheduler S&S 1 NC NC 01/02/2020] | SOIOCTNIIBM Z Workload Scheduler S&S 145 NC NC - Totais + - - 0,00 - (RS) Proposta Comercial n° 57-MSYMOU4 Confidencial BNDES / IBM Pagina 38 de 46').
source_page('doc_ocs_085_2020',77,'Proposta de Programas 181M (Cliente Publico) Proposta de SW - Encargos Unicos e Subscri¢do e Suporte (S&S) Cliente Governo Apds defini¢do, justificativas e procedimentos de contrataco aplicaveis realizados pelo Cliente, a 18M em resposta a sua solicitacdo, apresenta a proposta de fornecimento de licengas de uso de Software dos Programas listados neste Documenta, os "Programas", segundo os termos a seguir que poderao ser a base para a emissao do contrato pelo Cliente. Os Programas est&a protegidos por direitos autorais e por isso sdo licenclados e nao vendidos. A propriedade no é transferida ao Cliente, com isso os encargos cobrados referem-se ao direito de uso, Os programas podem ser usados na(s) m4quina(s) para a(s} quai{is) 0 Cliente obteve a(s) licenga(s) @, portanto, fica entendido que o Cliente ndo pode sublicenciar, ceder ou tra nsferir a(s) mesma(s), copiar e distribuir a terceiros, reverter a montagem ou a compilacao ou, de qualquer forma, tra- duzir os Programas. Encargos Os encargos dos Programas, informados na "Configuracdo de Programas", jd incluem todas as des- pesas de producio e envio, bem como os impostos que incidem sobre os mesmos. Condicdes de Pagamento Encargos Continuos A IBM faturard mensalmente os encargos continuos (definidas como aqueles devidos durante o prazo do contrato}, cabendo ao Cliente paga-lo até o dia 5 (cinco) do més subseqiente ao més em que o servico for prestada, ou em 30 {trinta) dias corridos da data de emissao da fatura, inclusive, o que ocorrer por ultimo. Encargos Unicos A IBM faturard os encargos tinicos (definidos como aqueles devidos imediatamente apos a assina- tura do contrato, apenas uma vez durante a sua validade) apdés a remessa do Programa. O paga- mento desses encargos deverao ser efetuados até a data de vencimento da fatura respectiva, que ocorrerd sempre 30 (trinta) dias apds a data de emissio, inclusive, conforme especificado no res- pectivo documento, sendo certo, no entanta, que sé havera incidéncia de encargos moratorios caso o referido pagamento no seja efetivado dentro do prazo previsto acima. Pagamenta: Qs valores dos encargos em Reais deverdo ser pagos na data de vencimento da Nota Fiscal Fatura de Servigos (NFFS). Qualquer pagamento efetuado pelo Cliente sem que sejam identificadas as faturas que estdo sendo pagas, serd aplicado pela IBM nas faturas vencidas e nado pagas, bem como os seus respec- tivos encargos moratdrios, sempre da mais antiga para a mais nova. O pagamento de quaisquer outros encargos devera ser feito conforme especificado na NFF ou Fatura respectiva. Proposta Comercial n° 57-MSYMOU4 Confidenctal BNDES / IBM Pagina 39 de 46').
source_page('doc_ocs_085_2020',78,'ENCARGOS MORATORIOS: O no pagamento de quaisquer valores devidos pelo Cliente nas datas acima mencionadas das NFF e Faturas Comerciais implicara a incidéncia dos seguintes encargos moratdrios, até a data do efe- tivo pagamento: * Corregdo Monataria com base na evolucdo do IGP-M (FG), mais juros de mora de 1% {hum por cento) ao més, ambos calculados "pro rata die"; e * Multa moratdria de 2% (dois por centa) sobre o saldo devedor em atraso Os encargos moratérios constaréo do documento de cobranca e deverdo ser pagos através desse documento enquanto a fatura permanecer em cobranga bancaria. Caso 0 IGP-M (FGV) seja extinto, venha a se tornar inaplicdvel em virtude de disposicde legal ou, por qualquer outro motivo, seja impossivel a sua utilizagdo, as Partes concordam na utilizagdo do indice de Precos ao Consumidor da Fundacdo Instituto de Pesquisas Econémicas (IPC-FIPE). RESPONSABILIDADES DA IBM 1. AIBM: 1) especificara, na Tabela a) as Méquinas Elegivels e seus MSUs a Capacidade Plena, b) os Disposi- tivos de Acoplamento aplicdveis, c) Sistemas Operacianais Elegiveis, d) FuncSes de Habilitagao de Sistema, € e) a data e o processe para o Cliente transmitir A IBM os Relatérios de Sub-Capacidade; 2) fornecera a Ferramenta de Relatério de Sub-Capacidade; 3) ajustaré a VWLC/ WLC/ AWLC/ AEWLC/ EWLC em resposta as alteracdes que o Cliente indicar nos Relatérios de Sub-Capacidade que ele submeter; e 4) registrara Maquinas Elegiveis quando o Cliente submeter os Relatorios de Sub-Capacidade ini- clais. RESPONSABILIDADES DO CLIENTE SOB PRECOS POR RELATORIO DE SUB-CAPACIDADE QO Cliente concorda em: 1) instalar e habilitar prontamente o cédigo para Programas IBM ou a Codificagdo Interna sob Li- cenga IBM Sistema 2 ("LIC") do IBM zSeries necessario para estabelecimento de Precos por Sub- Capacidade; 2) coletar e reter por um periodo naa menor que seis meses os registros de dadas SMF referentes a todas as LPARS, por Maquina, que sejam necessdrios para a Ferramenta de Relatérios de Sub- Capacidade para cada Periodo de Relatério; 3) rodar a verso mais atualizada da Ferramenta de Relatdrio de Sub-Capacidade contra os dados SMF coletados a fim de produzir um Relatério de Sub-Capacidade. Atualizar o Relatério de Sub- Capacidade com as MSUs de Capacidade de Utilizagao da LPAR do Produto referentes a qualquer Programa IBM para 0 qual os dados SMF necessdrios ndo possam ser coletados. Caso tenha havido circunstancias especiais durante o Periodo de Relatério, o Cliente pode ainda fornecer valores al- ternativos conforme definido no Guia de Utilizag’o do SCRT, para cada Programa IBM, com uma explicacdo para a discrepancia. Praposta Comercial n° 57-MSYMOU4 Confidencial BNDES /18M. Pagina 40 de 46').
source_page('doc_ocs_085_2020',79,'4) enviar para a IBM dentro do periodo especificado na Tabela de Encargos de Licenca para Capa- cidade Utilizada: a. 0 Relatério de Sub-Capacidade inicial baseado nos cados referentes ao Periodo de Relatério inicial completo, referente a cada Maquina Elegivel que o Cliente queira que a {BM registre na modalidade de Preco por Sub-Capacidade; e b. os Relatérios de Sub-Capacidade subseqtientes que sdo baseados nos dados para cada Periodo de Relatério completo para cada Maquina Eleg(vel registrada. Relatérios de Sub-Capacidade nao podem ser usados para efetuar pedidos ou descontinuar licencas, movimentar licengas entre Ma- quinas, reportar ampliagdes de modelos de Maquinas, ou para habilitar ou desabilitar dispasitives de Programas IBM. Ambas as partes concordam que Relatérios de Sub-Capacidade que reflitam uma alteracio a Capacidade de Utilizacdo da LPAR do Produto serdo considerados como sendo pedidos colocados pelo Cliente sem exigir mais nenhuma a¢do por parte do Cliente, e o Cliente gutoriza a IBM a efetuar qualquer aumento au diminuicao resultante no faturamento. Relatérios de Sub-Capacidade ndo submetides dentro do periodo estabelecido na tabela de Encargos de Li- cenga para Capacidade Utilizada: ir8o resultar em Programas a serem faturados com base nas MSUs a Capacidade Plena; 5} configurar sua Maquina para enviar semanalmente a IBM as Transmissées de Dados de Dispo- nibilidade do Sistema ("TSAD") usando o Dispositivo de Suporte Remoto ("RSF", Remote Support Facility). Isto permite que a IBM verifique que as MSUs da Capacidade de Utilizagao da LPAR do Produto que constam das Relatorios de Sub-Capacidade que o Cliente transmite a IBM sejam con- sistentes com a efetiva configuracdo de maquina do Cliente. Uma forma alternativa de o Cliente coletar e transmitir estes dados 6 fornecida na publicagdo "Planejamento 2/05 para Sub-Capaci- dade". Se o Cliente deixar de submeter os TSAD, isto poderd resultar no faturamento das Progra- mas a base de MSUs a Capacidade Plena; 6) designar uma pessoa da organizagéo do Cliente com autoridade para discutir e resolver pronta- mente quaisquer perguntas relativas a Relatorios de Sub-Ca pacidade ou a inconsisténcias entre o contetido do Relatério de Sub-Capacidade, ou a autorizacdo atual da licenga e os dados de confi- guracSo reportados através do RSF; e 7) notificar a IBM caso o Cliente decida migrar de Prego por Sub-Capacidade para WLC com base em MSUs a Capacidade Plena. Tributes Os encargos/precos dos Servicos e/ou Produtos, objeto deste Contrato, incluem todos os tributos incidentes na data base, os quais sio de responsabilidade da IBM. Fica, entretanto, expressamente acordado entre a IBM e 0 CLIENTE que, caso ocorra alteracéo quanto a aliquota e/ou quanto a forma de caleulo e/ou quanto 4 base de calcula e/ou quanto 4 forma de recolhimento, e/ou quanto a tributacSo dos itens que integram a custo dos Servicos/Pro- dutos, e/ou quanto a qualquer outro aspecto legal ou decorrente de decisao judicial relativos aos tributos incidentes na data base, assim camo caso ocorra a criacdo e incidéncia de novo tributo sobre a operagSo, os pregos contratados serdo alterados de farma a refletir a diminuiggo ou au- mento efetivamente acorrido. Da mesma forma, casa ocorra alteragao do originalmente previsto quanto aos locais de ori- gem/destino dos Produtos e/ou aos locais de presta¢do dos Servicos, e/ou a alteragdo da forma de comercializagao dos Produtos e/ou Servicas, e/ou, ainda, a alteragdo da classificagao tributaria dos Servicos, os precos contratados serdo alterados de forma a refletir o aumento ou a diminuicgaéo efetiva da al(quota de tributos cabiveis. Proposta Comercial n° §7-MSYMOU4 Confidencial BNDES / IBM Pagina 41 de 46').
source_page('doc_ocs_085_2020',80,'rota Nos contratos que tenham como objeto exclusivamente a prestacdo de Servicos, ndo devera ser deduzido do valor a pagar junto 3 IBM, qualquer retencao efetuada em cumprimento de norma municipal que esteja em desacordo com a Lei Complementar Federal 116/03, Subscrigdo e Suporte (S&S) Aquisi¢io de Subscrigdo e Suporte (INTC-6011-02) A Aquisigao de S&S, incluindo os servigos de suporte técnico em garantia (5&5) pelo Cliente, inclui: 1. subscricao, como atualizagdes de Programa, aprimoramentos, servico preventive ou novas ver- sdes/releases; 2. assisténcia técnica, via telefone e, se disponivel, por acesso eletrénico, para consultas envol- vendo perguntas relacionadas a defeitos de cédigo; e 3. resposta a regulamentacdo, como informagao sobre mudancas exigidas por drgdos governa- mentais. SwWM é fornecido apenas para aqueles Programas Elegiveis instalados dentro da Empresa do Cli- ente. 1. Subscri¢4o e Suporte Para Programas operando na plataforma zSeries (S/390}) ou equivalente: Pragramas Elegiveis: Programas sob Licenca para os quais esta disponivel 0 S&S sao listados em www-1.ibm.com/ser- vers/eserver/zseries/library/swopriceinfo/. Clique em Exhibits: Subscription and Support. Periodo de Subscrig3o e Suporte: Um ano. Quando o Cliente efetuar o pedido de S&S junto com um Programa, o Perfodo de S&S inicial comega na data em que a IBM disponibiliza o Programa para o Cliente. Se o Cliente rescindir o S&S, a IBM nao efetuard qualquer crédito relativo a parte nio utilizada de um Periodo de S&S, $&S: Para a parte inalterada de um Programa, e na medida em que os problemas possam ser re- criados no Ambiente Especificado de Operacao, est&o inclusas: 1. Corregiies de cédigo: cédigo para corrigir desvios substanciais das EspecificagGes ent&o aplica- veis do Programa que tenham sido relatados; 2. CorregSes: correcSes de cddigo, restri¢Ses ou resolucdo existentes para problemas relatados; 3, Atualizagdes de Programa: distribulgao periddica de conjuntos de corre¢des de cdédigo, carre- Ges, aprimoramentos funcionails {inclusive modificagdes para cumprir exigéncias governamen- tais) e novas versGes e releases do Programa e da documentagao. 4. Assisténcia Técnica: assisténcia remota por telefone, correio, fac-simile (fax) ou e-mail para abordar suspeitas de defeitos de Programa. O centro de suporte da IBM oferece assisténcia técnica no pais do Cliente. Detathes, incluindo hordrios de operag3o, sao especificados no Manual de Re- feréncia de Suporte de Software, em www.techsupport.services.ibm.com/guides/handbook.html Encargo de Retomada: Igual ao valor total de todos os Encargos de S&S que o Cliente teria pago durante o intervalo da interrupcdo (i) se o Cliente nao tivesse recusado S&5 no momento em que adquiriu a licenga de um Programa para o qual o Cliente agora deseja contratar S&S; ou (ii) se © Proposta Comercial n° 57-MSYMOU4 Confidencial BNDES / |BM Pagina 42 de 46 Woe').
source_page('doc_ocs_085_2020',81,'Minin oe Cliente quiser retomar S&S que ele tenha rescindido anteriormente. Um Perfodo de S&S neste caso tem inicio na data em que a IBM aceitar o pedido do Cliente. 2. Candigées de Transferéncia de Subscri¢éo e Suporte O Cliente pade transferir S&S apenas para um local dentro de sua Empresa & localizado no Brasil. Uma "Empresa" neste Instrumento é qualquer entidade legal (tal como uma corporagao) e as sub- sididrias de que possui mais de 50 por cento. 3. Responsabilidades do Cliente O Cliente concorda que quando ele adquire S&S para um Programa: ® Ele ir adquirir S&5 no mesmo nivel de autorizagéo de uso que tem o Programa para 0 qual ele esté adquirindo S&S, bem como para todas as cdpias do Programa usadas na- quele mesmo local. Isto inclui Programas que o Cliente jé tenha adquirido, e os que ele possa adquirir depois; ¢ OCliente concorda que ele é responsdvel pelos resultados obtidos aa usar S&S; * OCliente é responsdvel por proteger adequadamente seu sistema e todos os dados nele contidos sempre que a IBM efetuar acesso remoto autorizado pelo Cliente para ajuda-lo aisolar a causa de um problema de software; * Ele deve conceder 4 !BM acesso suficiente, livre e seguro as suas instalagdes para que a IBM possa cumprir suas obrigacées; «Ter equipamento ou programas especificadas instalados em sua {ocalidade, se S&S for fornecido através de uma ligacdo de telecomunicacées; * Nao ceder ou transferir de qualquer outra forma este Instrumento ou seus direitos de acordo com este Instrumento, nem delegar sues obrigagdes sem a prévia autorizacao por escrito da IBM. Qualquer tentativa de fazé-lo sera nula. 4. Principios Gerais do Relacionamento entre as Partes Ambas as partes concordam que de acordo com este Instrumento: * Nenhuma das partes concede a outra o direito de utilizar suas marcas registradas, nomes comerciais ou outras formas de designag3o (ou de qualquer uma de suas Empresas) em qualquer promogao ou publicagéo sem o prévio consentimento por escrito da outra Parte. ¢ Toda informacdo trocada 6 ndo-confidencial. Se qualquer das partes precisar trocar infor- magées confidenciais, isto sera feito sob um Instrumento assinado de confidencialidade; Cada uma das partes 6 livre para celebrar Instrumentos similares com terceiros; ¢ Cada uma das partes pode comunicar-se com a outra por meios eletrénicos, e esta comu- nicagdo sera aceita como um documento por escrito e assinado na medida do que a le- gislacdo aplicavel permitir. Um cddigo de identificacao {denominado "ID do usuario") con- tido em umm documento eletrénico é suficiente para certificar a identidade do remetente ea autenticidade do documento. ¢ AIBM poderd fornecer algumas partes do $&5 através de uma conexao de telecomunica- Ges; * Cada uma das partes dar4 4 outra oportunidade razoavel de sanar a problema antes de declarar que ela deixou de cumprir suas obrigagGes; O Cliente concorda que este Instru- mento nao cria qualquer direito ou causa de agao judicial para qualquer terceiro, nema IBM serd responsavel por qualquer demanda de terceiras contra o Cliente exceto con- forme autorizado pela seco abaixo de Limitag3o de Responsabilidade nos casos de lesGes Proposta Comercial n° §7-MSYMOU4 Confidencial BNDES / IBM. Pagina 43 de 46').
source_page('doc_ocs_085_2020',82,'corporais (inclusive morte) ou dano a propriedade real ou propriedade pessoal tangivel pelo qual a IBM seja legalmente responsdvel; © Os prazos prescricionais observardo 0 dispasto nos Artigos 205 e 206 do Cédigo Civil Brasileiro, Lei no. 10.406 de 10 de janeiro de 2002. © Nenhuma das partes é responsavel por falhas na cumprimento de quaisquer obrigagSes devido a causas fora do seu controle; © Se qualquer proviso deste Instrumento for considerada invalida ou inimputavel, as demais provis6es permanecer3o em pleno vigor e efeito; e © OCliente concarda em permitir que a International Business Machines Corpora- tion e suas subsididrias armazenem e usem a informago de contato do Cliente, inclusive nomes, ndmeros de telefones e enderecos comerciais de e-mail, em qualquer lugar onde operem. Estas informag&es serao pracessadas e usadas em conexdo com as relacdes comerciais entre a IBM e o Cliente, e poderao ser for- necidas a empresas contratadas atuando em beneficio da !BM, Parceiros Comer- ciais IBM que promovam, comercializem e déem suparte a determinados produ- tos e servicos da IBM e cessionérios da Internationa! Business Machines Corpo- ration e de suas subsididrias, para usos compativeis com o relacionamento de negocios entre as partes. 5. Garantia de Subscrigdo e Suporte A|BM garante que S&S sera fornecido usando cuidado e capacitagao, e de acordo com sua descri- ¢3o atualizada. AS garantias serao anuladas no caso de mal uso, acidente, modificagdo, ambiente fisico ou opera- cional inadequado, operacdo em ambiente diferente do ambiente especificado de operacdo ou falha causada por um produto pelo qua! a IBM nao seja responsavel. ESTAS GARANTIAS SAO AS GARANTIAS EXCLUSIVAS DO CLIENTE E SUBSTITUEM TODAS AS DE- MAIS GARANTIAS QU CONDICGES, EXPRESSAS OU IMPLICITAS, INCLUINDO, MAS NAO SE LIM TANDO, AS GARANTIAS IMPLICITAS OU CONDICGES DE COMERCIALIZACAO E ADEQUACAO A UM FIM ESPECIFICO. A1BM nao garante fornecimento ininterrupto ou livre de erros de S&S. 6. Limitag3o de Responsabilidade para Subscrigao e Suporte ($&S) Podem advir circunstancias em que, por falha ou outro ato de responsabilidade da IBM, o Cliente tenha direito a recuperar perdas e danos da IBM. Em cada um desses casos, independentemente do fundamento que qualifica o CLIENTE a reclamar danos e perdas da IBM (incluindo Inadimple- mento contratual, negligéncia, declarag3o falsa ou outra reivindicagdo contratual ou de responsa- bilidade civil extracontratual), a responsabilidade da IBM se limita; 1. a perdas e danos por lesdo corporal (inclusive morte) e danas a imdéveis e bens pessoais tangi- veis; @ 2. o valor referente a qualquer outra perda ou dano direta real, até o maior valor entre USS 100.000,00 (ou equivalente em moeda nacional corrente} ou os encargos relativos a "S&S" que constitui o objeto da reivindicagdo. Este limite se aplica também a qualquer Parceiro Comercial, subcontratado ou desenvolvedor de Programa da IBM. E o maximo pelo qual a 1BM e seus Parceiros Comerciais, subcontratados e de- senvolvedores de Programa sdo coletivamente responsaveis. Proposta Comercial n° §7-MSYMOU4 Confidencial BNDES / IBM. Pagina 44 de 46').
source_page('doc_ocs_085_2020',83,'Toumnstes: oe Prout avataatel Taalniarie Itens pelas quais a 18M nao se responsabiliza Sob nenhuma circunstancia a IBM, seus Parceiros Comerciais, subcontratados ou desenvolvedores de Programas serdo responsaveis por qualquer das seguinte situacdes: 1. reivindicagdes de perdas e danos feitas por terceiros contra o Cliente (exceto aquelas especifi- cadas no primeiro item listado acima); 2. perda de, ou danos a, registros ou dados do Cliente; ou 3. perdas ou danos especiais, incidentais ou indiretos, ou por quaisquer danos de conseqiéncia econémica {inclusive lucros cessantes ou economias nao realizadas), mesmo que a IBM seja infor- mada da possibilidade deles ocorrerem. Prazos « Prazo de Validade da Proposta: 30 dia(s) a partir da data de emissdo. = Prazo para pagamento sem incidéncia de encargos moratérios: 35 (trinta e cinco) dia(s) apdés a data de emissdo da NFF ou Fatura, inclusive. Instalagao A instalagdo e adaptag3o dos Programas ao ambiente operacional do Cliente, salvo se previsto em contraria neste documento. Se solicitado, a IBM possa prestar tais servigas mediante a cobran¢a de encargos em separado aprovados pelo Cliente e desde que dentro dos limites legais para au- mento do valor contratual. Garantia Em relagao aos Programas, a IBM garante que na data de entrega eles estarao de acordo com suas especificagdes. Apés aceitacao desta Proposta, o Cliente emitira um Instrumento Contratual apropriado com os Termas e CondicSes para formalizar a contratacdo. Obrigagées da 1BM: 1. AIBM obriga-se a manter durante toda a execugdo do contrato, a compatibilidade com as suas obrigacdes assumidas e todas as condic¢ées de habilitagao e qualificaggo comprovadas quando da assinatura do contrato. 2. A IBM serd responsdvel pelos danos diretos que causar ao Cliente e/ou a terceiros, nos termos. do art. 70 da lei de licitagdes. Ficam excluidos os danos indiretos, como por exemplo, perda de lucras ou de recelta. 3. A IBM obriga-se a aceitar 0 aumento ou diminuigao do valor total do contrato corrigido anual- mente até o limite de 25% (vinte e cinca por cento). Verificagao de Conformidade Para os propdsitos desta segdo, os "Termos do Programa IPLA" significam o IPLA e os Aditivos apli- caveis (incluindo este Aditivo), além de documentos de transagdes. Proposta Comercial n° 57-MSYMOU4 Confidencial BNDES / IBM Pagina 45 de 46 A’ TAY').
source_page('doc_ocs_085_2020',84,'Apés devida notificaciio, a IBM pode verificar se o Cliente esta em conformidade com os Termos do Programa IPLA em todos os sites e em todos os ambientes, nos quais 0 Cliente usa ou instala Programas IPLA (para teste, uso produtiva ou de outra forma). Essa verificagdo sera feita durante ohordério comercial normal do Cliente e de uma maneira que minimize interrupgdes no andamento dos negécios do Cliente. A IBM pode usar um auditor independente para fazer a verificagdo, desde que a BM tenha um acordo de confidencialidade escrito em vigor com esse auditor. Como razoavelmente necessério para verificar o uso ea instalacdo dos Programas IPLA do Cliente eo cumprimento dos Termos do Programa IPLA, 0 Cliente concorda em: 1) criar, mantere fornecer para a IBM e seus auditores registras escritos e outros, safdas das ferramentas do sistema e outras informacoes eletrdnicas ou impressas do sistema, inclusive informacées referentes as configura- Ges do sistema no qual os Programas IPLA operam; € 2} permitir que a IBM e seus auditores este- jam presentes e observer o Cliente acessar as maquinas para fornecer tais registros, saidas e ou- tras informagées do sistema. A {BM notificard 0 Cliente por escrito se qualquer verificacdo indicar que o Cliente néo esta em conformidade com os Termas do Programa IPLA. O Cliente cancorda em pagar prontamente quais- quer despesas adicionais e outras encargos. O Cliente se obriga a pagar com base no uso e imple- mentagao que fizer dos Programas IPLA ou pela nZo conformidade com os Termos do Programa IPLA a qualquer tempo durante 0 periodo que os Programas IPLA estiverem licenciados para o Cliente. Os direitos e obrigagBes nesta se¢do permanecem em vigor durante o periodo em que os Progra~ mas IPLA estiverem licenciados para 0 Cliente e por dois anos apés esse periodo. Esta segda aplica- se a todos 0s Programas IPLA licenciados dentro da Empresa do Cliente, inclusive quaisquer licen- ¢as em Anexos e Documentos de Transagées separados, no obstante quaisquer provisbes de au- ditoria em contrério que possam estar contidas nesses documentos. Disposicées Gerais 1. Nos termos da lei aplicdvel, o contrato do Cliente refletira as condicgdes desta Proposta, inclu- indo-a como parte integrante, e incluird as cldusulas sobre a completa qualificacdo das partes, a forma de contratagdo (refer€ncia ao processo administrativa de licitagao, dispensa ou inexigibili- dade), aceitacdo dos servicos (compativel com o objeto}, crédito pelo qual correra a despesa (do- tag4o orgamentaria e emissdo de nota de empenho), direitos e responsabilidades das partes, casos de rescisdio que poderio apenas citar o artigo préprio da lei de licitagdes, a legislagdo aplicavel eo foro. 2. AIBM estard faturando o licenciamento da cessdo de uso de Programas a partir do estabeleci- mento prestador desses Servicos, 4 Filial Hortolandla - Rodovia SP-101 - Trecho Campinas - Monte Mor, Km 9 - Hortolandia - SP, CNPJ: 33.372.251/0062-78. 3. © Adendo de Processamento de Dados da IBM (“DPA”), que pode ser acessado em http://www. ibm.com/dpa, e o Apéndice do DPA, aplicam-se e supiementam o Contrato, se a me- dida em que a Regulamentagio Geral de Protegdo de Dados da Unido Europeia (EU/2016/679) se aplica ao Conteddo. O Apéndice do DPA aplicdvel ao Servico pode ser encontrado em http://www. ibm.com/mysupport/s/article/support-privac Proposta Comercial n° 57-MSYMOU4 Confidencial BNDES / IBM Pagina 46 de 46 a').
source_page('doc_ocs_085_2020',85,'Tlassificagao do documento: ostensive Unicade gestora. AJ1JULIC @)BNDES Anexo Il! , Matriz de Riscos Categoria do Descri¢io Consequéncia Medidas Alocagao do Risco Mitigadoras Risco Atraso na execugao Periodo sem Diligéncia da Contratada do objeto contratual | cobertura dos Contratada na por culpa da servigos de execugao Contratada. suporte @ contratual. orientagao técnica e aplicagao de penalidades. Fatos retardadores ou Periodo sem Planejamento Contratada impeditivos da cobertura dos empresarial. execugao do Contrato servicos de proprios do risco suporte e Risco Atinente ordinario da atividade orientagao Ao Tempo da empresarial ou da tecnica. x execugao. Execugao Atraso na execugao Periodo sem Cumprimento BNDES do objeto contratual cobertura dos pelo BNDES por culpa do BNDES servigos de das atividades suporte € necessarias a orientagao regular técnica. execucao contratual. Fatos retardadores ou Aumento do Revisdo de prego. BNDES impeditivos da custo do execugéo do Contrato | produto e/ou do que nao estejam na servigo. sua alea ordinaria, tais como fatos do principe, caso fortuito ou de forga maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no prego contratado, observada a disciplina contratual.').
source_page('doc_ocs_085_2020',86,'Tlassiicagao do doctimento” ostensive Unidade gestora: AJT/JULIC @!BNDES Risco da Alteragao.de Aumento ou Planejamenta Contraiada Atividade. enquadramento diminuigao do triputario. Empresarial tributario, em raza0 lucro da do resultado ou de Contratada. mudanga da atividade empresarial, bem como por erro da Contratada na avaliacdo da hipotese de incidéncia tributaria. Variag&o da inflagao Aumento ou Previsdo de Atéo diminuigao do teajuste anual. indice de custo do reajuste: produto e/ou BNDES; do servigo. acima do indice de reajuste: Contratada Risco Técnico impossibilidade Problemas na_ | Mapeamento de BNDES e/ou Operacional instalagao de operagao do customizagoes 6 atualizagdo e/ou software planejamento na corregao fornecida implementagao de nos termos dos melhorias do servicos de suporte, software em decorréncia de customizagao realizada pelo BNDES e/ou terceiro a seu servigo Responsabilizagao do Gera¢ao de Ressarcimento, Contratada BNDES por verbas custos pela Contratada, trabaihistas e trabalhistas e/ou ou retengao de previdenciarias dos previdenciarios pagamento e Riscos profissionais da para o BNDES, compensagao Trabalhista e Contratada alocados além de com valores a Previdenciario na execucaéo do eventuais esta devidos, da objeto contratual. honordarios quantia advocaticios, despendida pelo multas e verbas BNDES. sucumbenciais. Risco Tributario | Responsabilizagao do Débito ou Ressarcimento, Contratada e Fiscal (néo tributario}. BNDES por recolhimento indevido em valor menor ou maior que o necessario, ou ainda de auséncia de recolhimento, quando devido, sem que haja culpa do BNDES. crédito tributario ou fiscal (nao tributario). pela Contratada, ou retengao de pagamento e compensagao com valores a esta devidos, da quantia despendida pelo BNDES.').
source_page_extraction_method('doc_ocs_085_2020',1,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',2,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',3,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',4,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',5,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',6,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',7,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',8,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',9,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',10,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',11,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',12,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',13,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',14,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',15,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',16,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',17,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',18,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',19,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',20,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',21,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',22,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',23,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',24,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',25,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',26,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',27,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',28,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',29,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',30,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',31,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',32,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',33,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',34,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',35,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',36,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',37,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',38,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',39,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',40,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',41,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',42,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',43,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',44,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',45,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',46,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',47,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',48,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',49,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',50,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',51,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',52,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',53,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',54,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',55,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',56,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',57,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',58,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',59,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',60,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',61,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',62,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',63,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',64,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',65,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',66,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',67,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',68,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',69,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',70,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',71,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',72,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',73,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',74,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',75,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',76,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',77,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',78,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',79,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',80,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',81,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',82,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',83,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',84,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',85,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_085_2020',86,'ocr_english_language_model_portuguese_document').
instance_of('contrato_ocs_085_2020','legal_service_agreement').
instance_of('c085_2020_provider','agent').
instance_of('c085_2020_customer','agent').
contract('contrato_ocs_085_2020').
plays_role('c085_2020_provider','hired_service_provider_role','contrato_ocs_085_2020').
plays_role('c085_2020_customer','service_customer_role','contrato_ocs_085_2020').
contract_metadata('contrato_ocs_085_2020','numero_ocs','085/2020').
contract_metadata_source('contrato_ocs_085_2020','numero_ocs','doc_ocs_085_2020',1).
contract_metadata('contrato_ocs_085_2020','numero_sap','4400004219').
contract_metadata_source('contrato_ocs_085_2020','numero_sap','doc_ocs_085_2020',1).
contract_metadata('contrato_ocs_085_2020','contratado','IBM BRASIL - INDÚSTRIA, MÁQUINAS E SERVIÇOS LTDA.').
contract_metadata_source('contrato_ocs_085_2020','contratado','doc_ocs_085_2020',1).
contract_metadata('contrato_ocs_085_2020','contratante','BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES').
contract_metadata_source('contrato_ocs_085_2020','contratante','doc_ocs_085_2020',1).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00001','Preambulo','A Classificagao do documento: ostensivo y| BNDES Unidade gestora AJIAJULIC').
clause_of('c085_2020_main_00001','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',1,'Preambulo','A Classificagao do documento: ostensivo y| BNDES Unidade gestora AJIAJULIC').
contract_source_location('doc_ocs_085_2020',1,pages([1])).
contract_provenance('c085_2020_main_00001','doc_ocs_085_2020',paragraphs([1])).
contract_provenance_page('c085_2020_main_00001','doc_ocs_085_2020',pages([1])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00002','Preambulo','CONTRATO SAP N° 4400004219').
clause_of('c085_2020_main_00002','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',2,'Preambulo','CONTRATO SAP N° 4400004219').
contract_source_location('doc_ocs_085_2020',2,pages([1])).
contract_provenance('c085_2020_main_00002','doc_ocs_085_2020',paragraphs([2])).
contract_provenance_page('c085_2020_main_00002','doc_ocs_085_2020',pages([1])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00003','Preambulo','CONTRATO DE PRESTAGAO DE SERVICO QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONOMICO E SOCIAL - BNDES E IBM BRASIL - INDUSTRIA, MAQUINAS E SERVICOS LTDA., NA FORMA ABAIXO:').
clause_of('c085_2020_main_00003','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',3,'Preambulo','CONTRATO DE PRESTAGAO DE SERVICO QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONOMICO E SOCIAL - BNDES E IBM BRASIL - INDUSTRIA, MAQUINAS E SERVICOS LTDA., NA FORMA ABAIXO:').
contract_source_location('doc_ocs_085_2020',3,pages([1])).
contract_provenance('c085_2020_main_00003','doc_ocs_085_2020',paragraphs([3])).
contract_provenance_page('c085_2020_main_00003','doc_ocs_085_2020',pages([1])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00004','Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONOMICO E SOCIAL - BNDES, empresa publica federal, com sede em Brasilia - DF e servigos no Rio de Janeiro - AJ, na Av. Repliblica do Chile, n° 100, CEP 20031-917, inscrito no Gadastro Nacional de Pessoas Juridicas sob 0 n° 33.657,248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e a IBM BRASIL — INDUSTRIA, MAQUINAS E SERVIGOS LTDA., com sede na Avenida Pasteur, n° 138/146, CEP 99296-900, Bairro Botafogo, na Cidade do Rio de Janeiro, Estado do Rio de Janeiro, inscrita no Cadastro Nacional de Pessoas Juridicas sob o n° 33.372.251/0001-56 & filiais na Rodovia SP -101 Trecho Campinas, Monte Mor, KM 9, Hortolandia SP, inscrita no Gadastro Nacional de Pessoas Juridicas sob 0 nn 33,372.251/0062-78 e Avenida Pasteur ne 136/164 - Botafogo, Rio de Janeiro, inscrita no Cadastro Nacional de Pessoas Juridicas sob 0 1? 33.372.251/01 28-39 doravante denominada simplesmente CONTRATADA, nesie ato representado na forma de seus atos constitutives, em conformidade com 0 procedimento de Inexigibilidade de Licitagao n° 40/2020, com fundamento no artigo 30, “caput” ofc inciso I da Lei n° 13.303/2016, autorizado em 12/03/2020, por intermédio da Deciséo de Diretoria n° 69/2020- BNDES, de 12/03/2020, conforme previsao orgamentaria gob rubricas ns* 17501 00071, 3101700010, 310100020 e 3102200021, centro de custos ns” BN30005000 e BNGN004000, observado o disposte na Lei n° 43.303/2016 e no Regulamento de Formalizagaeo, Execugao ¢ Fiscalizagao dos Contratos Administrativos do Sistema BNDES, tém, entre si, justo e contratado o que sé cantém nas Clausulas seguintes:').
clause_of('c085_2020_main_00004','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',4,'Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONOMICO E SOCIAL - BNDES, empresa publica federal, com sede em Brasilia - DF e servigos no Rio de Janeiro - AJ, na Av. Repliblica do Chile, n° 100, CEP 20031-917, inscrito no Gadastro Nacional de Pessoas Juridicas sob 0 n° 33.657,248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e a IBM BRASIL — INDUSTRIA, MAQUINAS E SERVIGOS LTDA., com sede na Avenida Pasteur, n° 138/146, CEP 99296-900, Bairro Botafogo, na Cidade do Rio de Janeiro, Estado do Rio de Janeiro, inscrita no Cadastro Nacional de Pessoas Juridicas sob o n° 33.372.251/0001-56 & filiais na Rodovia SP -101 Trecho Campinas, Monte Mor, KM 9, Hortolandia SP, inscrita no Gadastro Nacional de Pessoas Juridicas sob 0 nn 33,372.251/0062-78 e Avenida Pasteur ne 136/164 - Botafogo, Rio de Janeiro, inscrita no Cadastro Nacional de Pessoas Juridicas sob 0 1? 33.372.251/01 28-39 doravante denominada simplesmente CONTRATADA, nesie ato representado na forma de seus atos constitutives, em conformidade com 0 procedimento de Inexigibilidade de Licitagao n° 40/2020, com fundamento no artigo 30, “caput” ofc inciso I da Lei n° 13.303/2016, autorizado em 12/03/2020, por intermédio da Deciséo de Diretoria n° 69/2020- BNDES, de 12/03/2020, conforme previsao orgamentaria gob rubricas ns* 17501 00071, 3101700010, 310100020 e 3102200021, centro de custos ns” BN30005000 e BNGN004000, observado o disposte na Lei n° 43.303/2016 e no Regulamento de Formalizagaeo, Execugao ¢ Fiscalizagao dos Contratos Administrativos do Sistema BNDES, tém, entre si, justo e contratado o que sé cantém nas Clausulas seguintes:').
contract_source_location('doc_ocs_085_2020',4,pages([1])).
contract_provenance('c085_2020_main_00004','doc_ocs_085_2020',paragraphs([4])).
contract_provenance_page('c085_2020_main_00004','doc_ocs_085_2020',pages([1])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00005','CLAUSULA PRIMEIRA — OBJETO','O presente Contrato tem por objeto: (i) a aquisigao & instalagao de solugao de processamento').
clause_of('c085_2020_main_00005','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',5,'CLAUSULA PRIMEIRA — OBJETO','O presente Contrato tem por objeto: (i) a aquisigao & instalagao de solugao de processamento').
contract_source_location('doc_ocs_085_2020',5,pages([1])).
contract_provenance('c085_2020_main_00005','doc_ocs_085_2020',paragraphs([5])).
contract_provenance_page('c085_2020_main_00005','doc_ocs_085_2020',pages([1])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00006','CLAUSULA PRIMEIRA — OBJETO','em ambiente de grande porte, com capacidade minima de 145 MSU, compreendendo').
clause_of('c085_2020_main_00006','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',6,'CLAUSULA PRIMEIRA — OBJETO','em ambiente de grande porte, com capacidade minima de 145 MSU, compreendendo').
contract_source_location('doc_ocs_085_2020',6,pages([1])).
contract_provenance('c085_2020_main_00006','doc_ocs_085_2020',paragraphs([6])).
contract_provenance_page('c085_2020_main_00006','doc_ocs_085_2020',pages([1])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00007','CLAUSULA PRIMEIRA — OBJETO','ANT').
clause_of('c085_2020_main_00007','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',7,'CLAUSULA PRIMEIRA — OBJETO','ANT').
contract_source_location('doc_ocs_085_2020',7,pages([1])).
contract_provenance('c085_2020_main_00007','doc_ocs_085_2020',paragraphs([7])).
contract_provenance_page('c085_2020_main_00007','doc_ocs_085_2020',pages([1])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00008','CLAUSULA PRIMEIRA — OBJETO','i) BNDES').
clause_of('c085_2020_main_00008','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',8,'CLAUSULA PRIMEIRA — OBJETO','i) BNDES').
contract_source_location('doc_ocs_085_2020',8,pages([1])).
contract_provenance('c085_2020_main_00008','doc_ocs_085_2020',paragraphs([8])).
contract_provenance_page('c085_2020_main_00008','doc_ocs_085_2020',pages([1])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00009','CLAUSULA PRIMEIRA — OBJETO','Ana Paula Soeiro de Britto Advogada - OAB/RJ 137.559 AJMULIC/GLICS').
clause_of('c085_2020_main_00009','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',9,'CLAUSULA PRIMEIRA — OBJETO','Ana Paula Soeiro de Britto Advogada - OAB/RJ 137.559 AJMULIC/GLICS').
contract_source_location('doc_ocs_085_2020',9,pages([1])).
contract_provenance('c085_2020_main_00009','doc_ocs_085_2020',paragraphs([9])).
contract_provenance_page('c085_2020_main_00009','doc_ocs_085_2020',pages([1])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00010','CLAUSULA PRIMEIRA — OBJETO','wD').
clause_of('c085_2020_main_00010','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',10,'CLAUSULA PRIMEIRA — OBJETO','wD').
contract_source_location('doc_ocs_085_2020',10,pages([1])).
contract_provenance('c085_2020_main_00010','doc_ocs_085_2020',paragraphs([10])).
contract_provenance_page('c085_2020_main_00010','doc_ocs_085_2020',pages([1])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00011','CLAUSULA PRIMEIRA — OBJETO','BY BNDES cc"2322 08').
clause_of('c085_2020_main_00011','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',11,'CLAUSULA PRIMEIRA — OBJETO','BY BNDES cc"2322 08').
contract_source_location('doc_ocs_085_2020',11,pages([2])).
contract_provenance('c085_2020_main_00011','doc_ocs_085_2020',paragraphs([11])).
contract_provenance_page('c085_2020_main_00011','doc_ocs_085_2020',pages([2])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00012','CLAUSULA PRIMEIRA — OBJETO','Mainframe principal e de contingéncia, com garantia de 36 (trinta e seis) meses, (i) a contratagao de servigo de manutengaéo para os equipamentos por até 60 meses; (ili) a contratagao de cesséo de uso de licenga dos softwares z/OS, COBOL, DITTO e seus componentes para capacidade de 145 MSU por 24 meses, (iv) contratagéo do servigo de suporte técnico para o software Workload Scheduler Server (IWS) por 24 meses @ (vy) contratagao do serviga de telessuporte para os softwares 210$, COBOL, DITTO, Workload Scheduler Server (IWS) @ seus componentes por 24 meses, conforme especificagdes constantes do Projeto Basico e da Proposta apresentada pela CONTRATADA,').
clause_of('c085_2020_main_00012','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',12,'CLAUSULA PRIMEIRA — OBJETO','Mainframe principal e de contingéncia, com garantia de 36 (trinta e seis) meses, (i) a contratagao de servigo de manutengaéo para os equipamentos por até 60 meses; (ili) a contratagao de cesséo de uso de licenga dos softwares z/OS, COBOL, DITTO e seus componentes para capacidade de 145 MSU por 24 meses, (iv) contratagéo do servigo de suporte técnico para o software Workload Scheduler Server (IWS) por 24 meses @ (vy) contratagao do serviga de telessuporte para os softwares 210$, COBOL, DITTO, Workload Scheduler Server (IWS) @ seus componentes por 24 meses, conforme especificagdes constantes do Projeto Basico e da Proposta apresentada pela CONTRATADA,').
contract_source_location('doc_ocs_085_2020',12,pages([2])).
contract_provenance('c085_2020_main_00012','doc_ocs_085_2020',paragraphs([12])).
contract_provenance_page('c085_2020_main_00012','doc_ocs_085_2020',pages([2])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00013','CLAUSULA PRIMEIRA — OBJETO','respectivamente, Anexos | e It deste Contrato.').
clause_of('c085_2020_main_00013','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',13,'CLAUSULA PRIMEIRA — OBJETO','respectivamente, Anexos | e It deste Contrato.').
contract_source_location('doc_ocs_085_2020',13,pages([2])).
contract_provenance('c085_2020_main_00013','doc_ocs_085_2020',paragraphs([13])).
contract_provenance_page('c085_2020_main_00013','doc_ocs_085_2020',pages([2])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00014','CLAUSULA SEGUNDA - VIGENCIA','O presente Contrato tera duragao de 60 (sessenta) meses, a contar da data de sua assinatura,').
clause_of('c085_2020_main_00014','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',14,'CLAUSULA SEGUNDA - VIGENCIA','O presente Contrato tera duragao de 60 (sessenta) meses, a contar da data de sua assinatura,').
contract_source_location('doc_ocs_085_2020',14,pages([2])).
contract_provenance('c085_2020_main_00014','doc_ocs_085_2020',paragraphs([14])).
contract_provenance_page('c085_2020_main_00014','doc_ocs_085_2020',pages([2])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00015','CLAUSULA SEGUNDA - VIGENCIA','sendo:').
clause_of('c085_2020_main_00015','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',15,'CLAUSULA SEGUNDA - VIGENCIA','sendo:').
contract_source_location('doc_ocs_085_2020',15,pages([2])).
contract_provenance('c085_2020_main_00015','doc_ocs_085_2020',paragraphs([15])).
contract_provenance_page('c085_2020_main_00015','doc_ocs_085_2020',pages([2])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00016','CLAUSULA SEGUNDA - VIGENCIA','1. 36 meses de garantia, contades a partir da emissao do Termo de Recebimento').
clause_of('c085_2020_main_00016','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',16,'CLAUSULA SEGUNDA - VIGENCIA','1. 36 meses de garantia, contades a partir da emissao do Termo de Recebimento').
contract_source_location('doc_ocs_085_2020',16,pages([2])).
contract_provenance('c085_2020_main_00016','doc_ocs_085_2020',paragraphs([16])).
contract_provenance_page('c085_2020_main_00016','doc_ocs_085_2020',pages([2])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00017','CLAUSULA SEGUNDA - VIGENCIA','Definitivo da solugao;').
clause_of('c085_2020_main_00017','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',17,'CLAUSULA SEGUNDA - VIGENCIA','Definitivo da solugao;').
contract_source_location('doc_ocs_085_2020',17,pages([2])).
contract_provenance('c085_2020_main_00017','doc_ocs_085_2020',paragraphs([17])).
contract_provenance_page('c085_2020_main_00017','doc_ocs_085_2020',pages([2])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00018','CLAUSULA SEGUNDA - VIGENCIA','I. até 60 meses para o servigo de servigo de manutengao de equipamenta, cuja').
clause_of('c085_2020_main_00018','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',18,'CLAUSULA SEGUNDA - VIGENCIA','I. até 60 meses para o servigo de servigo de manutengao de equipamenta, cuja').
contract_source_location('doc_ocs_085_2020',18,pages([2])).
contract_provenance('c085_2020_main_00018','doc_ocs_085_2020',paragraphs([18])).
contract_provenance_page('c085_2020_main_00018','doc_ocs_085_2020',pages([2])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00019','CLAUSULA SEGUNDA - VIGENCIA','prestacdo se inicia a partir da ativacao da solugao;').
clause_of('c085_2020_main_00019','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',19,'CLAUSULA SEGUNDA - VIGENCIA','prestacdo se inicia a partir da ativacao da solugao;').
contract_source_location('doc_ocs_085_2020',19,pages([2])).
contract_provenance('c085_2020_main_00019','doc_ocs_085_2020',paragraphs([19])).
contract_provenance_page('c085_2020_main_00019','doc_ocs_085_2020',pages([2])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00020','CLAUSULA SEGUNDA - VIGENCIA','All. 24 meses para a cessao de uso de licenga, servigo de suporte e€ telessuporte dos softwares da IBM, a partir da ativagao da solugao, prorrogaveis até que se alinja 0 limite de 60 meses, a contar da assinatura do contrato.').
clause_of('c085_2020_main_00020','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',20,'CLAUSULA SEGUNDA - VIGENCIA','All. 24 meses para a cessao de uso de licenga, servigo de suporte e€ telessuporte dos softwares da IBM, a partir da ativagao da solugao, prorrogaveis até que se alinja 0 limite de 60 meses, a contar da assinatura do contrato.').
contract_source_location('doc_ocs_085_2020',20,pages([2])).
contract_provenance('c085_2020_main_00020','doc_ocs_085_2020',paragraphs([20])).
contract_provenance_page('c085_2020_main_00020','doc_ocs_085_2020',pages([2])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00021','CLAUSULA SEGUNDA - VIGENCIA','Paragrafo Primeiro').
clause_of('c085_2020_main_00021','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',21,'CLAUSULA SEGUNDA - VIGENCIA','Paragrafo Primeiro').
contract_source_location('doc_ocs_085_2020',21,pages([2])).
contract_provenance('c085_2020_main_00021','doc_ocs_085_2020',paragraphs([21])).
contract_provenance_page('c085_2020_main_00021','doc_ocs_085_2020',pages([2])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00022','CLAUSULA SEGUNDA - VIGENCIA','Até 90 (noventa) dias antes do termino de cada periodo de vigéncia contratual, cabe & CONTRATADA comunicar ao Gestor do Contrato, por escrito, 0 seu prapdsito de nao prorrogar a vigéncia por um novo periodo, sob pena de se presumir a sua anuéncia em celebrar o aditivo de prorrogagao.').
clause_of('c085_2020_main_00022','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',22,'CLAUSULA SEGUNDA - VIGENCIA','Até 90 (noventa) dias antes do termino de cada periodo de vigéncia contratual, cabe & CONTRATADA comunicar ao Gestor do Contrato, por escrito, 0 seu prapdsito de nao prorrogar a vigéncia por um novo periodo, sob pena de se presumir a sua anuéncia em celebrar o aditivo de prorrogagao.').
contract_source_location('doc_ocs_085_2020',22,pages([2])).
contract_provenance('c085_2020_main_00022','doc_ocs_085_2020',paragraphs([22])).
contract_provenance_page('c085_2020_main_00022','doc_ocs_085_2020',pages([2])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00023','CLAUSULA SEGUNDA - VIGENCIA','Paragrafo Segundo').
clause_of('c085_2020_main_00023','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',23,'CLAUSULA SEGUNDA - VIGENCIA','Paragrafo Segundo').
contract_source_location('doc_ocs_085_2020',23,pages([2])).
contract_provenance('c085_2020_main_00023','doc_ocs_085_2020',paragraphs([23])).
contract_provenance_page('c085_2020_main_00023','doc_ocs_085_2020',pages([2])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00024','CLAUSULA SEGUNDA - VIGENCIA','Caso a CONTRATADA se recuse a celebrar aditivo contratua! de prorrogagao, tendo antes manifestado sua intengaéo de prorrogar 0 Contrato ou deixado de manifestar seu propésito de nao prorrogar, nos termos do Paragrato Primeiro desta Clausula, ficara sujeita as penalidades previstas na Clausula de Penaiidades deste Contrato.').
clause_of('c085_2020_main_00024','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',24,'CLAUSULA SEGUNDA - VIGENCIA','Caso a CONTRATADA se recuse a celebrar aditivo contratua! de prorrogagao, tendo antes manifestado sua intengaéo de prorrogar 0 Contrato ou deixado de manifestar seu propésito de nao prorrogar, nos termos do Paragrato Primeiro desta Clausula, ficara sujeita as penalidades previstas na Clausula de Penaiidades deste Contrato.').
contract_source_location('doc_ocs_085_2020',24,pages([2])).
contract_provenance('c085_2020_main_00024','doc_ocs_085_2020',paragraphs([24])).
contract_provenance_page('c085_2020_main_00024','doc_ocs_085_2020',pages([2])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00025','CLAUSULA SEGUNDA - VIGENCIA','; r QAT Contrate OCS n? 085/2020 “y| BNDES').
clause_of('c085_2020_main_00025','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',25,'CLAUSULA SEGUNDA - VIGENCIA','; r QAT Contrate OCS n? 085/2020 “y| BNDES').
contract_source_location('doc_ocs_085_2020',25,pages([2])).
contract_provenance('c085_2020_main_00025','doc_ocs_085_2020',paragraphs([25])).
contract_provenance_page('c085_2020_main_00025','doc_ocs_085_2020',pages([2])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00026','CLAUSULA SEGUNDA - VIGENCIA','Contratada’ IBM BRASIL - INDUSTRIA, MAQUINAS E SERVIGOS LTDA Ana Paula Soeiro Ue Britto Advogada - OAB/RJ 137.559 AJ/SULIC/GLIC3').
clause_of('c085_2020_main_00026','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',26,'CLAUSULA SEGUNDA - VIGENCIA','Contratada’ IBM BRASIL - INDUSTRIA, MAQUINAS E SERVIGOS LTDA Ana Paula Soeiro Ue Britto Advogada - OAB/RJ 137.559 AJ/SULIC/GLIC3').
contract_source_location('doc_ocs_085_2020',26,pages([2])).
contract_provenance('c085_2020_main_00026','doc_ocs_085_2020',paragraphs([26])).
contract_provenance_page('c085_2020_main_00026','doc_ocs_085_2020',pages([2])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00027','CLAUSULA SEGUNDA - VIGENCIA','pEc').
clause_of('c085_2020_main_00027','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',27,'CLAUSULA SEGUNDA - VIGENCIA','pEc').
contract_source_location('doc_ocs_085_2020',27,pages([2])).
contract_provenance('c085_2020_main_00027','doc_ocs_085_2020',paragraphs([27])).
contract_provenance_page('c085_2020_main_00027','doc_ocs_085_2020',pages([2])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00028','CLAUSULA SEGUNDA - VIGENCIA','mn Classificagao do dacumento. ostensivo Bu BNDES Unidade gestora AJI/ULIC').
clause_of('c085_2020_main_00028','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',28,'CLAUSULA SEGUNDA - VIGENCIA','mn Classificagao do dacumento. ostensivo Bu BNDES Unidade gestora AJI/ULIC').
contract_source_location('doc_ocs_085_2020',28,pages([3])).
contract_provenance('c085_2020_main_00028','doc_ocs_085_2020',paragraphs([28])).
contract_provenance_page('c085_2020_main_00028','doc_ocs_085_2020',pages([3])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00029','CLAUSULA TERCEIRA — LOCAL, PRAZO E CONDICOES DE EXECUCAO DO OBJETO','A execucao do serviga respeitara as especificagGes constantes da Proposta apresentada pela CONTRATADA e do Projeto Basico, respectivamente, Anexos Wel deste Contrato.').
clause_of('c085_2020_main_00029','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',29,'CLAUSULA TERCEIRA — LOCAL, PRAZO E CONDICOES DE EXECUCAO DO OBJETO','A execucao do serviga respeitara as especificagGes constantes da Proposta apresentada pela CONTRATADA e do Projeto Basico, respectivamente, Anexos Wel deste Contrato.').
contract_source_location('doc_ocs_085_2020',29,pages([3])).
contract_provenance('c085_2020_main_00029','doc_ocs_085_2020',paragraphs([29])).
contract_provenance_page('c085_2020_main_00029','doc_ocs_085_2020',pages([3])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00030','CLAUSULA QUARTA - NIVEIS DE SERVIGO','© servico contratado deveré ser executado de acordo com os padrées de qualidade, disponibilidade e desempenho estipulados pelo BNDES, segundo as metas de nivel de servigo descritas no Projeto Basico (Anexo { deste Contrato}.').
clause_of('c085_2020_main_00030','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',30,'CLAUSULA QUARTA - NIVEIS DE SERVIGO','© servico contratado deveré ser executado de acordo com os padrées de qualidade, disponibilidade e desempenho estipulados pelo BNDES, segundo as metas de nivel de servigo descritas no Projeto Basico (Anexo { deste Contrato}.').
contract_source_location('doc_ocs_085_2020',30,pages([3])).
contract_provenance('c085_2020_main_00030','doc_ocs_085_2020',paragraphs([30])).
contract_provenance_page('c085_2020_main_00030','doc_ocs_085_2020',pages([3])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00031','CLAUSULA QUARTA - NIVEIS DE SERVIGO','Paragrafo Unico').
clause_of('c085_2020_main_00031','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',31,'CLAUSULA QUARTA - NIVEIS DE SERVIGO','Paragrafo Unico').
contract_source_location('doc_ocs_085_2020',31,pages([3])).
contract_provenance('c085_2020_main_00031','doc_ocs_085_2020',paragraphs([31])).
contract_provenance_page('c085_2020_main_00031','doc_ocs_085_2020',pages([3])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00032','CLAUSULA QUARTA - NIVEIS DE SERVIGO','O descumprimento de qualquer meta de nivel de servigo pactuada acarretara a aplicagaéo de indice de redugao do prego previsto no Projeto Basico, sem prejuizo da aplicagdo das penalidades previstas neste Contrato, quando cabiveis.').
clause_of('c085_2020_main_00032','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',32,'CLAUSULA QUARTA - NIVEIS DE SERVIGO','O descumprimento de qualquer meta de nivel de servigo pactuada acarretara a aplicagaéo de indice de redugao do prego previsto no Projeto Basico, sem prejuizo da aplicagdo das penalidades previstas neste Contrato, quando cabiveis.').
contract_source_location('doc_ocs_085_2020',32,pages([3])).
contract_provenance('c085_2020_main_00032','doc_ocs_085_2020',paragraphs([32])).
contract_provenance_page('c085_2020_main_00032','doc_ocs_085_2020',pages([3])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00033','CLAUSULA QUINTA — RECEBIMENTO DO OBJETO','Q BNDES eletuara 0 recebimento do objeto, através da Comissao de Recebimento, mencionada na Clausula de Obrigagdes do BNDES deste Contrato, observado 0 disposto no Projeto Basico (Anexo I deste Contrato).').
clause_of('c085_2020_main_00033','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',33,'CLAUSULA QUINTA — RECEBIMENTO DO OBJETO','Q BNDES eletuara 0 recebimento do objeto, através da Comissao de Recebimento, mencionada na Clausula de Obrigagdes do BNDES deste Contrato, observado 0 disposto no Projeto Basico (Anexo I deste Contrato).').
contract_source_location('doc_ocs_085_2020',33,pages([3])).
contract_provenance('c085_2020_main_00033','doc_ocs_085_2020',paragraphs([33])).
contract_provenance_page('c085_2020_main_00033','doc_ocs_085_2020',pages([3])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00034','CLAUSULA SEXTA — PREGO','O BNDES pagara a CONTRATADA, pela execugao do objeto contratado, o valor de até R$ 18.822,606,04 (dezoito milhdes, oitocentos e vinte e dois mil, seiscentos @ seis reais € quatro centavos), contorme Proposta apresentada (Anexo {I deste Contrato), observado o disposto na Clausula de Pagamento deste instrumento.').
clause_of('c085_2020_main_00034','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',34,'CLAUSULA SEXTA — PREGO','O BNDES pagara a CONTRATADA, pela execugao do objeto contratado, o valor de até R$ 18.822,606,04 (dezoito milhdes, oitocentos e vinte e dois mil, seiscentos @ seis reais € quatro centavos), contorme Proposta apresentada (Anexo {I deste Contrato), observado o disposto na Clausula de Pagamento deste instrumento.').
contract_source_location('doc_ocs_085_2020',34,pages([3])).
contract_provenance('c085_2020_main_00034','doc_ocs_085_2020',paragraphs([34])).
contract_provenance_page('c085_2020_main_00034','doc_ocs_085_2020',pages([3])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00035','CLAUSULA SEXTA — PREGO','Paragrafo Primeiro').
clause_of('c085_2020_main_00035','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',35,'CLAUSULA SEXTA — PREGO','Paragrafo Primeiro').
contract_source_location('doc_ocs_085_2020',35,pages([3])).
contract_provenance('c085_2020_main_00035','doc_ocs_085_2020',paragraphs([35])).
contract_provenance_page('c085_2020_main_00035','doc_ocs_085_2020',pages([3])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00036','CLAUSULA SEXTA — PREGO','No valor ajustado no caput desta Clausula estado incluidos todos os insumos, encargos trabalhistas e tributos, inclusive contribuigdes fiscais € parafiscais, bem como quaisquer outras despesas necessérias a execugdo deste Contrato.').
clause_of('c085_2020_main_00036','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',36,'CLAUSULA SEXTA — PREGO','No valor ajustado no caput desta Clausula estado incluidos todos os insumos, encargos trabalhistas e tributos, inclusive contribuigdes fiscais € parafiscais, bem como quaisquer outras despesas necessérias a execugdo deste Contrato.').
contract_source_location('doc_ocs_085_2020',36,pages([3])).
contract_provenance('c085_2020_main_00036','doc_ocs_085_2020',paragraphs([36])).
contract_provenance_page('c085_2020_main_00036','doc_ocs_085_2020',pages([3])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00037','CLAUSULA SEXTA — PREGO','Paragrafo Segundo').
clause_of('c085_2020_main_00037','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',37,'CLAUSULA SEXTA — PREGO','Paragrafo Segundo').
contract_source_location('doc_ocs_085_2020',37,pages([3])).
contract_provenance('c085_2020_main_00037','doc_ocs_085_2020',paragraphs([37])).
contract_provenance_page('c085_2020_main_00037','doc_ocs_085_2020',pages([3])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00038','CLAUSULA SEXTA — PREGO','Na hipdtese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Clausula serdo proporcionaimente reduzidos, sem prejuizo da aplicagao das penalidades cabiveis.').
clause_of('c085_2020_main_00038','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',38,'CLAUSULA SEXTA — PREGO','Na hipdtese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Clausula serdo proporcionaimente reduzidos, sem prejuizo da aplicagao das penalidades cabiveis.').
contract_source_location('doc_ocs_085_2020',38,pages([3])).
contract_provenance('c085_2020_main_00038','doc_ocs_085_2020',paragraphs([38])).
contract_provenance_page('c085_2020_main_00038','doc_ocs_085_2020',pages([3])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00039','CLAUSULA SEXTA — PREGO','Paragrafo Terceiro Caso o BNDES nao demande o total do objeto previsto neste Contrato, nao sera devida indenizagao 4 CONTRATADA.').
clause_of('c085_2020_main_00039','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',39,'CLAUSULA SEXTA — PREGO','Paragrafo Terceiro Caso o BNDES nao demande o total do objeto previsto neste Contrato, nao sera devida indenizagao 4 CONTRATADA.').
contract_source_location('doc_ocs_085_2020',39,pages([3])).
contract_provenance('c085_2020_main_00039','doc_ocs_085_2020',paragraphs([39])).
contract_provenance_page('c085_2020_main_00039','doc_ocs_085_2020',pages([3])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00040','CLAUSULA SEXTA — PREGO','c OCS n° 85/2020 4] S$ ony ontrato n? 085/202 Contratante BNDES , . ® B ND E Contratada: IBM BRASIL — INDUSTRIA, MAQUINAS E SERVIQOS LTDA Ana Paula Soeiro ritto Advogada - OAB/RJ 137.559').
clause_of('c085_2020_main_00040','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',40,'CLAUSULA SEXTA — PREGO','c OCS n° 85/2020 4] S$ ony ontrato n? 085/202 Contratante BNDES , . ® B ND E Contratada: IBM BRASIL — INDUSTRIA, MAQUINAS E SERVIQOS LTDA Ana Paula Soeiro ritto Advogada - OAB/RJ 137.559').
contract_source_location('doc_ocs_085_2020',40,pages([3])).
contract_provenance('c085_2020_main_00040','doc_ocs_085_2020',paragraphs([40])).
contract_provenance_page('c085_2020_main_00040','doc_ocs_085_2020',pages([3])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00041','CLAUSULA SEXTA — PREGO','AJMULIC/GLICS:').
clause_of('c085_2020_main_00041','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',41,'CLAUSULA SEXTA — PREGO','AJMULIC/GLICS:').
contract_source_location('doc_ocs_085_2020',41,pages([3])).
contract_provenance('c085_2020_main_00041','doc_ocs_085_2020',paragraphs([41])).
contract_provenance_page('c085_2020_main_00041','doc_ocs_085_2020',pages([3])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00042','CLAUSULA SEXTA — PREGO','Woe').
clause_of('c085_2020_main_00042','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',42,'CLAUSULA SEXTA — PREGO','Woe').
contract_source_location('doc_ocs_085_2020',42,pages([3])).
contract_provenance('c085_2020_main_00042','doc_ocs_085_2020',paragraphs([42])).
contract_provenance_page('c085_2020_main_00042','doc_ocs_085_2020',pages([3])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00043','CLAUSULA SEXTA — PREGO','@IBNDES istcsenon we').
clause_of('c085_2020_main_00043','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',43,'CLAUSULA SEXTA — PREGO','@IBNDES istcsenon we').
contract_source_location('doc_ocs_085_2020',43,pages([4])).
contract_provenance('c085_2020_main_00043','doc_ocs_085_2020',paragraphs([43])).
contract_provenance_page('c085_2020_main_00043','doc_ocs_085_2020',pages([4])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00044','CLAUSULA SEXTA — PREGO','Paragrafo Quarto').
clause_of('c085_2020_main_00044','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',44,'CLAUSULA SEXTA — PREGO','Paragrafo Quarto').
contract_source_location('doc_ocs_085_2020',44,pages([4])).
contract_provenance('c085_2020_main_00044','doc_ocs_085_2020',paragraphs([44])).
contract_provenance_page('c085_2020_main_00044','doc_ocs_085_2020',pages([4])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00045','CLAUSULA SEXTA — PREGO','A CONTRATADA devera arcar com os énus decorrentes de eventual equivoco no dimensionamento dos quantitativos de sua Proposta, devendo compiementa-los, caso 0S quantitatives previstos iniciaimente em sua Proposta nao sejam satistatorios para o atendimento ao objeto deste Contrato.').
clause_of('c085_2020_main_00045','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',45,'CLAUSULA SEXTA — PREGO','A CONTRATADA devera arcar com os énus decorrentes de eventual equivoco no dimensionamento dos quantitativos de sua Proposta, devendo compiementa-los, caso 0S quantitatives previstos iniciaimente em sua Proposta nao sejam satistatorios para o atendimento ao objeto deste Contrato.').
contract_source_location('doc_ocs_085_2020',45,pages([4])).
contract_provenance('c085_2020_main_00045','doc_ocs_085_2020',paragraphs([45])).
contract_provenance_page('c085_2020_main_00045','doc_ocs_085_2020',pages([4])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00046','CLAUSULA SETIMA — PAGAM ENTO','O BNDES efetuara o pagamento referente ao objeto deste Contrato, observado 0 disposto no Projeto Basico (Anexo | deste Contrato), por meio de crédito em conta bancaria, em até 10 (dez) dias Uteis a contar da data de apresentagéo do documento fiscal ou equivalente legal (como nota fiscal, fatura, recibo de pagamento a auténomo), desde que tenha sido efetuado aleste pelo Gestor do Contrato das obrigagdes contratuais assumidas pela CONTRATADA.').
clause_of('c085_2020_main_00046','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',46,'CLAUSULA SETIMA — PAGAM ENTO','O BNDES efetuara o pagamento referente ao objeto deste Contrato, observado 0 disposto no Projeto Basico (Anexo | deste Contrato), por meio de crédito em conta bancaria, em até 10 (dez) dias Uteis a contar da data de apresentagéo do documento fiscal ou equivalente legal (como nota fiscal, fatura, recibo de pagamento a auténomo), desde que tenha sido efetuado aleste pelo Gestor do Contrato das obrigagdes contratuais assumidas pela CONTRATADA.').
contract_source_location('doc_ocs_085_2020',46,pages([4])).
contract_provenance('c085_2020_main_00046','doc_ocs_085_2020',paragraphs([46])).
contract_provenance_page('c085_2020_main_00046','doc_ocs_085_2020',pages([4])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00047','CLAUSULA SETIMA — PAGAM ENTO','Paragrafo Primeiro').
clause_of('c085_2020_main_00047','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',47,'CLAUSULA SETIMA — PAGAM ENTO','Paragrafo Primeiro').
contract_source_location('doc_ocs_085_2020',47,pages([4])).
contract_provenance('c085_2020_main_00047','doc_ocs_085_2020',paragraphs([47])).
contract_provenance_page('c085_2020_main_00047','doc_ocs_085_2020',pages([4])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00048','CLAUSULA SETIMA — PAGAM ENTO','Nas hipéteses em que 0 recebimento definitivo ocorrer apos a entrega do documento fiscal ou equivalente legal, o BNDES tera até 10 (dez) dias uteis, a contar da data em que o objeto tiver sido recebido detinitivamente, para efetuar o pagamento.').
clause_of('c085_2020_main_00048','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',48,'CLAUSULA SETIMA — PAGAM ENTO','Nas hipéteses em que 0 recebimento definitivo ocorrer apos a entrega do documento fiscal ou equivalente legal, o BNDES tera até 10 (dez) dias uteis, a contar da data em que o objeto tiver sido recebido detinitivamente, para efetuar o pagamento.').
contract_source_location('doc_ocs_085_2020',48,pages([4])).
contract_provenance('c085_2020_main_00048','doc_ocs_085_2020',paragraphs([48])).
contract_provenance_page('c085_2020_main_00048','doc_ocs_085_2020',pages([4])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00049','CLAUSULA SETIMA — PAGAM ENTO','Pardgrafo Segundo').
clause_of('c085_2020_main_00049','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',49,'CLAUSULA SETIMA — PAGAM ENTO','Pardgrafo Segundo').
contract_source_location('doc_ocs_085_2020',49,pages([4])).
contract_provenance('c085_2020_main_00049','doc_ocs_085_2020',paragraphs([49])).
contract_provenance_page('c085_2020_main_00049','doc_ocs_085_2020',pages([4])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00050','CLAUSULA SETIMA — PAGAM ENTO','Para toda efetivacfo de pagamento, a CONTRATADA deveré encaminhar 1 {uma) via do documento fiscal ou equivalente legal a caixa de e-mail nfe@bndes.gov.br, ou, quando emitido em papel, ao Protocolo do Edificio de Servigos do BNDES no Rio de Janeiro - EDSERJ, localizado na Avenida Republica do Chile n° 100, Térreo, Centro, Rio de Janeiro, CEP 20031- 917, no periodo compreendide entre 10h e 18h.').
clause_of('c085_2020_main_00050','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',50,'CLAUSULA SETIMA — PAGAM ENTO','Para toda efetivacfo de pagamento, a CONTRATADA deveré encaminhar 1 {uma) via do documento fiscal ou equivalente legal a caixa de e-mail nfe@bndes.gov.br, ou, quando emitido em papel, ao Protocolo do Edificio de Servigos do BNDES no Rio de Janeiro - EDSERJ, localizado na Avenida Republica do Chile n° 100, Térreo, Centro, Rio de Janeiro, CEP 20031- 917, no periodo compreendide entre 10h e 18h.').
contract_source_location('doc_ocs_085_2020',50,pages([4])).
contract_provenance('c085_2020_main_00050','doc_ocs_085_2020',paragraphs([50])).
contract_provenance_page('c085_2020_main_00050','doc_ocs_085_2020',pages([4])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00051','CLAUSULA SETIMA — PAGAM ENTO','Paragrafo Terceiro O documento fiscal ou equivalente legal devera respeitar a legislagao tributaria e conter, minimamente, as seguintes informagGes: |. numero da Ordem de Compra/Servico — OCS, Il. niimero SAP do Contrato; lil. descrigdo detalhada do objeto exacutado e dos respectivos valores;').
clause_of('c085_2020_main_00051','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',51,'CLAUSULA SETIMA — PAGAM ENTO','Paragrafo Terceiro O documento fiscal ou equivalente legal devera respeitar a legislagao tributaria e conter, minimamente, as seguintes informagGes: |. numero da Ordem de Compra/Servico — OCS, Il. niimero SAP do Contrato; lil. descrigdo detalhada do objeto exacutado e dos respectivos valores;').
contract_source_location('doc_ocs_085_2020',51,pages([4])).
contract_provenance('c085_2020_main_00051','doc_ocs_085_2020',paragraphs([51])).
contract_provenance_page('c085_2020_main_00051','doc_ocs_085_2020',pages([4])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00052','CLAUSULA SETIMA — PAGAM ENTO','IV. periodo de referéncia da execugdo do objeto; ¥. nome e numero do CNPJ da CONTRATADA, cuja regularidade fiscal tenha sido avaliada na fase de habilitagao, bem como © numero de inserigao na Fazenda Municipal e/ou Estadual, conforme o caso, Vi. nome, telefone e e-mail do responsavel pelo documento fiscal ou equivalente legal;').
clause_of('c085_2020_main_00052','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',52,'CLAUSULA SETIMA — PAGAM ENTO','IV. periodo de referéncia da execugdo do objeto; ¥. nome e numero do CNPJ da CONTRATADA, cuja regularidade fiscal tenha sido avaliada na fase de habilitagao, bem como © numero de inserigao na Fazenda Municipal e/ou Estadual, conforme o caso, Vi. nome, telefone e e-mail do responsavel pelo documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_085_2020',52,pages([4])).
contract_provenance('c085_2020_main_00052','doc_ocs_085_2020',paragraphs([52])).
contract_provenance_page('c085_2020_main_00052','doc_ocs_085_2020',pages([4])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00053','CLAUSULA SETIMA — PAGAM ENTO','| 47 Contratante. BNDES . | 2 BNDES o Contratada: IBM BRASIL - INDUSTRIA, MAQUINAS E SERVIGOS LTDA Ana Paula Soelro de Britto Advogada - OAB/RJ 137.559').
clause_of('c085_2020_main_00053','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',53,'CLAUSULA SETIMA — PAGAM ENTO','| 47 Contratante. BNDES . | 2 BNDES o Contratada: IBM BRASIL - INDUSTRIA, MAQUINAS E SERVIGOS LTDA Ana Paula Soelro de Britto Advogada - OAB/RJ 137.559').
contract_source_location('doc_ocs_085_2020',53,pages([4])).
contract_provenance('c085_2020_main_00053','doc_ocs_085_2020',paragraphs([53])).
contract_provenance_page('c085_2020_main_00053','doc_ocs_085_2020',pages([4])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00054','CLAUSULA SETIMA — PAGAM ENTO','AJMULIC/GLICS').
clause_of('c085_2020_main_00054','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',54,'CLAUSULA SETIMA — PAGAM ENTO','AJMULIC/GLICS').
contract_source_location('doc_ocs_085_2020',54,pages([4])).
contract_provenance('c085_2020_main_00054','doc_ocs_085_2020',paragraphs([54])).
contract_provenance_page('c085_2020_main_00054','doc_ocs_085_2020',pages([4])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00055','CLAUSULA SETIMA — PAGAM ENTO','SBNDES iss acn eae').
clause_of('c085_2020_main_00055','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',55,'CLAUSULA SETIMA — PAGAM ENTO','SBNDES iss acn eae').
contract_source_location('doc_ocs_085_2020',55,pages([5])).
contract_provenance('c085_2020_main_00055','doc_ocs_085_2020',paragraphs([55])).
contract_provenance_page('c085_2020_main_00055','doc_ocs_085_2020',pages([5])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00056','CLAUSULA SETIMA — PAGAM ENTO','VII. nome e numero do banco e da agéncia, bem como o ntimero da conta corrente da CONTRATADA, vinculada 20 CNPJ, constante do documento fiscal ou equivalente lagal, com respectivos digitos verificadores;').
clause_of('c085_2020_main_00056','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',56,'CLAUSULA SETIMA — PAGAM ENTO','VII. nome e numero do banco e da agéncia, bem como o ntimero da conta corrente da CONTRATADA, vinculada 20 CNPJ, constante do documento fiscal ou equivalente lagal, com respectivos digitos verificadores;').
contract_source_location('doc_ocs_085_2020',56,pages([5])).
contract_provenance('c085_2020_main_00056','doc_ocs_085_2020',paragraphs([56])).
contract_provenance_page('c085_2020_main_00056','doc_ocs_085_2020',pages([5])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00057','CLAUSULA SETIMA — PAGAM ENTO','VII. tomador do servigo: Banco Nacional de Desenvolvimento Econémico e Social - BNDES;').
clause_of('c085_2020_main_00057','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',57,'CLAUSULA SETIMA — PAGAM ENTO','VII. tomador do servigo: Banco Nacional de Desenvolvimento Econémico e Social - BNDES;').
contract_source_location('doc_ocs_085_2020',57,pages([5])).
contract_provenance('c085_2020_main_00057','doc_ocs_085_2020',paragraphs([57])).
contract_provenance_page('c085_2020_main_00057','doc_ocs_085_2020',pages([5])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00058','CLAUSULA SETIMA — PAGAM ENTO','IX. CNPJ do tomador do servi¢o: 33.657.248/0001-89;').
clause_of('c085_2020_main_00058','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',58,'CLAUSULA SETIMA — PAGAM ENTO','IX. CNPJ do tomador do servi¢o: 33.657.248/0001-89;').
contract_source_location('doc_ocs_085_2020',58,pages([5])).
contract_provenance('c085_2020_main_00058','doc_ocs_085_2020',paragraphs([58])).
contract_provenance_page('c085_2020_main_00058','doc_ocs_085_2020',pages([5])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00059','CLAUSULA SETIMA — PAGAM ENTO','X. local de execugao do abjeto, emitindo-se um documento fiscal ou equivalente legal para cada Municipio em que o servico seja prestado, se fora caso;').
clause_of('c085_2020_main_00059','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',59,'CLAUSULA SETIMA — PAGAM ENTO','X. local de execugao do abjeto, emitindo-se um documento fiscal ou equivalente legal para cada Municipio em que o servico seja prestado, se fora caso;').
contract_source_location('doc_ocs_085_2020',59,pages([5])).
contract_provenance('c085_2020_main_00059','doc_ocs_085_2020',paragraphs([59])).
contract_provenance_page('c085_2020_main_00059','doc_ocs_085_2020',pages([5])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00060','CLAUSULA SETIMA — PAGAM ENTO','XL cédigo do servigo, nos termos da lista anexa a Lei Complemeniar n° 116/2003, em concordancia com as informagoes inserldas na Declaragao de Informagées para Fornecimento, bem como o cédigo fiscal de operagdes e prestagées (CFOP), se foro').
clause_of('c085_2020_main_00060','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',60,'CLAUSULA SETIMA — PAGAM ENTO','XL cédigo do servigo, nos termos da lista anexa a Lei Complemeniar n° 116/2003, em concordancia com as informagoes inserldas na Declaragao de Informagées para Fornecimento, bem como o cédigo fiscal de operagdes e prestagées (CFOP), se foro').
contract_source_location('doc_ocs_085_2020',60,pages([5])).
contract_provenance('c085_2020_main_00060','doc_ocs_085_2020',paragraphs([60])).
contract_provenance_page('c085_2020_main_00060','doc_ocs_085_2020',pages([5])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00061','CLAUSULA SETIMA — PAGAM ENTO','caso.').
clause_of('c085_2020_main_00061','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',61,'CLAUSULA SETIMA — PAGAM ENTO','caso.').
contract_source_location('doc_ocs_085_2020',61,pages([5])).
contract_provenance('c085_2020_main_00061','doc_ocs_085_2020',paragraphs([61])).
contract_provenance_page('c085_2020_main_00061','doc_ocs_085_2020',pages([5])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00062','CLAUSULA SETIMA — PAGAM ENTO','Paragrafo Quarto Ao documento fiscal ou equivalente legal, deverao ser anexados: |. certidées de regularidade fiscal exigidas na fase de habilitagao; {l. comprovante de que a CONTRATADA € optante do Simples Nacional, se for o caso; ll em caso de isengao/imunidade tributaria, documentos comprobatérios com a indicagao do dispositivo legal que ampara a isengdofimunidade, Iv. demais documentos solicitados pelo Gestor do Contrato, necessarios ao pagamento').
clause_of('c085_2020_main_00062','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',62,'CLAUSULA SETIMA — PAGAM ENTO','Paragrafo Quarto Ao documento fiscal ou equivalente legal, deverao ser anexados: |. certidées de regularidade fiscal exigidas na fase de habilitagao; {l. comprovante de que a CONTRATADA € optante do Simples Nacional, se for o caso; ll em caso de isengao/imunidade tributaria, documentos comprobatérios com a indicagao do dispositivo legal que ampara a isengdofimunidade, Iv. demais documentos solicitados pelo Gestor do Contrato, necessarios ao pagamento').
contract_source_location('doc_ocs_085_2020',62,pages([5])).
contract_provenance('c085_2020_main_00062','doc_ocs_085_2020',paragraphs([62])).
contract_provenance_page('c085_2020_main_00062','doc_ocs_085_2020',pages([5])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00063','CLAUSULA SETIMA — PAGAM ENTO','do objeto contratado.').
clause_of('c085_2020_main_00063','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',63,'CLAUSULA SETIMA — PAGAM ENTO','do objeto contratado.').
contract_source_location('doc_ocs_085_2020',63,pages([5])).
contract_provenance('c085_2020_main_00063','doc_ocs_085_2020',paragraphs([63])).
contract_provenance_page('c085_2020_main_00063','doc_ocs_085_2020',pages([5])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00064','CLAUSULA SETIMA — PAGAM ENTO','Paragrato Quinto').
clause_of('c085_2020_main_00064','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',64,'CLAUSULA SETIMA — PAGAM ENTO','Paragrato Quinto').
contract_source_location('doc_ocs_085_2020',64,pages([5])).
contract_provenance('c085_2020_main_00064','doc_ocs_085_2020',paragraphs([64])).
contract_provenance_page('c085_2020_main_00064','doc_ocs_085_2020',pages([5])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00065','CLAUSULA SETIMA — PAGAM ENTO','Caso sejam verificadas divergéncias, 0 BNDES devolveré o documento fiscal ou equivalente legal a CONTRATADA ou solicitara a emisséo de carta de corregao, quando cabivel, interrompendo-se o prazo de pagamento até que esta providencie as medidas saneadoras ou comprove a corregao dos dados contestados pelo BNDES.').
clause_of('c085_2020_main_00065','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',65,'CLAUSULA SETIMA — PAGAM ENTO','Caso sejam verificadas divergéncias, 0 BNDES devolveré o documento fiscal ou equivalente legal a CONTRATADA ou solicitara a emisséo de carta de corregao, quando cabivel, interrompendo-se o prazo de pagamento até que esta providencie as medidas saneadoras ou comprove a corregao dos dados contestados pelo BNDES.').
contract_source_location('doc_ocs_085_2020',65,pages([5])).
contract_provenance('c085_2020_main_00065','doc_ocs_085_2020',paragraphs([65])).
contract_provenance_page('c085_2020_main_00065','doc_ocs_085_2020',pages([5])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00066','CLAUSULA SETIMA — PAGAM ENTO','Paragrafo Sexto').
clause_of('c085_2020_main_00066','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',66,'CLAUSULA SETIMA — PAGAM ENTO','Paragrafo Sexto').
contract_source_location('doc_ocs_085_2020',66,pages([5])).
contract_provenance('c085_2020_main_00066','doc_ocs_085_2020',paragraphs([66])).
contract_provenance_page('c085_2020_main_00066','doc_ocs_085_2020',pages([5])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00067','CLAUSULA SETIMA — PAGAM ENTO','Os pagamentos a serem efetuados em favor da CONTRATADA estarao sujeitos, no que couber, as retengdes de tributes, nos termos da legislagéo tributaria e com base nas informagSes prestadas pela CONTRATADA.').
clause_of('c085_2020_main_00067','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',67,'CLAUSULA SETIMA — PAGAM ENTO','Os pagamentos a serem efetuados em favor da CONTRATADA estarao sujeitos, no que couber, as retengdes de tributes, nos termos da legislagéo tributaria e com base nas informagSes prestadas pela CONTRATADA.').
contract_source_location('doc_ocs_085_2020',67,pages([5])).
contract_provenance('c085_2020_main_00067','doc_ocs_085_2020',paragraphs([67])).
contract_provenance_page('c085_2020_main_00067','doc_ocs_085_2020',pages([5])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00068','CLAUSULA SETIMA — PAGAM ENTO','Paragrafo Sétimo').
clause_of('c085_2020_main_00068','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',68,'CLAUSULA SETIMA — PAGAM ENTO','Paragrafo Sétimo').
contract_source_location('doc_ocs_085_2020',68,pages([5])).
contract_provenance('c085_2020_main_00068','doc_ocs_085_2020',paragraphs([68])).
contract_provenance_page('c085_2020_main_00068','doc_ocs_085_2020',pages([5])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00069','CLAUSULA SETIMA — PAGAM ENTO','Além de outras hipéteses previsias em lei ou no Gontrato, o BNDES podera descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizagdes apuradas em processo administrativo, bem como qualquer obrigagdo que decorra do descumprimento da legislagao pela CONTRATADA.').
clause_of('c085_2020_main_00069','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',69,'CLAUSULA SETIMA — PAGAM ENTO','Além de outras hipéteses previsias em lei ou no Gontrato, o BNDES podera descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizagdes apuradas em processo administrativo, bem como qualquer obrigagdo que decorra do descumprimento da legislagao pela CONTRATADA.').
contract_source_location('doc_ocs_085_2020',69,pages([5])).
contract_provenance('c085_2020_main_00069','doc_ocs_085_2020',paragraphs([69])).
contract_provenance_page('c085_2020_main_00069','doc_ocs_085_2020',pages([5])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00070','CLAUSULA SETIMA — PAGAM ENTO','5A7').
clause_of('c085_2020_main_00070','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',70,'CLAUSULA SETIMA — PAGAM ENTO','5A7').
contract_source_location('doc_ocs_085_2020',70,pages([5])).
contract_provenance('c085_2020_main_00070','doc_ocs_085_2020',paragraphs([70])).
contract_provenance_page('c085_2020_main_00070','doc_ocs_085_2020',pages([5])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00071','CLAUSULA SETIMA — PAGAM ENTO','Contratante. BNDES - t Contratada: IBM BRASIL —!NDUSTRIA, MAQUINAS E SERVICOS LTDA Ana Paula Soeiro de Britto Advogada - OAB/RJ 137.559 AJ/JULIC/GLIC3').
clause_of('c085_2020_main_00071','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',71,'CLAUSULA SETIMA — PAGAM ENTO','Contratante. BNDES - t Contratada: IBM BRASIL —!NDUSTRIA, MAQUINAS E SERVICOS LTDA Ana Paula Soeiro de Britto Advogada - OAB/RJ 137.559 AJ/JULIC/GLIC3').
contract_source_location('doc_ocs_085_2020',71,pages([5])).
contract_provenance('c085_2020_main_00071','doc_ocs_085_2020',paragraphs([71])).
contract_provenance_page('c085_2020_main_00071','doc_ocs_085_2020',pages([5])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00072','CLAUSULA SETIMA — PAGAM ENTO','Det').
clause_of('c085_2020_main_00072','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',72,'CLAUSULA SETIMA — PAGAM ENTO','Det').
contract_source_location('doc_ocs_085_2020',72,pages([5])).
contract_provenance('c085_2020_main_00072','doc_ocs_085_2020',paragraphs([72])).
contract_provenance_page('c085_2020_main_00072','doc_ocs_085_2020',pages([5])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00073','CLAUSULA SETIMA — PAGAM ENTO','@) BNDES S2ssisscn se ="').
clause_of('c085_2020_main_00073','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',73,'CLAUSULA SETIMA — PAGAM ENTO','@) BNDES S2ssisscn se ="').
contract_source_location('doc_ocs_085_2020',73,pages([6])).
contract_provenance('c085_2020_main_00073','doc_ocs_085_2020',paragraphs([73])).
contract_provenance_page('c085_2020_main_00073','doc_ocs_085_2020',pages([6])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00074','CLAUSULA SETIMA — PAGAM ENTO','Paragrafo Oltave').
clause_of('c085_2020_main_00074','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',74,'CLAUSULA SETIMA — PAGAM ENTO','Paragrafo Oltave').
contract_source_location('doc_ocs_085_2020',74,pages([6])).
contract_provenance('c085_2020_main_00074','doc_ocs_085_2020',paragraphs([74])).
contract_provenance_page('c085_2020_main_00074','doc_ocs_085_2020',pages([6])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00075','CLAUSULA SETIMA — PAGAM ENTO','Caso o BNDES nao efetue o pagamento na forma prevista nesta Clausula, em decorréncia de fato ndo atribuivel 4a CONTRATADA, aos valores devidos sero acrescidos juros de mora de 0,5% (meio por cento) ao més, pro rata tempore, calculados desde o dia do vencimento até a').
clause_of('c085_2020_main_00075','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',75,'CLAUSULA SETIMA — PAGAM ENTO','Caso o BNDES nao efetue o pagamento na forma prevista nesta Clausula, em decorréncia de fato ndo atribuivel 4a CONTRATADA, aos valores devidos sero acrescidos juros de mora de 0,5% (meio por cento) ao més, pro rata tempore, calculados desde o dia do vencimento até a').
contract_source_location('doc_ocs_085_2020',75,pages([6])).
contract_provenance('c085_2020_main_00075','doc_ocs_085_2020',paragraphs([75])).
contract_provenance_page('c085_2020_main_00075','doc_ocs_085_2020',pages([6])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00076','CLAUSULA SETIMA — PAGAM ENTO','data da efetiva liquidagao.').
clause_of('c085_2020_main_00076','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',76,'CLAUSULA SETIMA — PAGAM ENTO','data da efetiva liquidagao.').
contract_source_location('doc_ocs_085_2020',76,pages([6])).
contract_provenance('c085_2020_main_00076','doc_ocs_085_2020',paragraphs([76])).
contract_provenance_page('c085_2020_main_00076','doc_ocs_085_2020',pages([6])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00077','CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','O BNDES e a CONTRATADA tém direito ao equilibrio econémico-financeiro do Contrato, em consonancia com o inciso XXI, do artigo 37, da Constituigaéio Federal, a ser realizado mediante').
clause_of('c085_2020_main_00077','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',77,'CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','O BNDES e a CONTRATADA tém direito ao equilibrio econémico-financeiro do Contrato, em consonancia com o inciso XXI, do artigo 37, da Constituigaéio Federal, a ser realizado mediante').
contract_source_location('doc_ocs_085_2020',77,pages([6])).
contract_provenance('c085_2020_main_00077','doc_ocs_085_2020',paragraphs([77])).
contract_provenance_page('c085_2020_main_00077','doc_ocs_085_2020',pages([6])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00078','CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','reajuste ou revisdo de pregos.').
clause_of('c085_2020_main_00078','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',78,'CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','reajuste ou revisdo de pregos.').
contract_source_location('doc_ocs_085_2020',78,pages([6])).
contract_provenance('c085_2020_main_00078','doc_ocs_085_2020',paragraphs([78])).
contract_provenance_page('c085_2020_main_00078','doc_ocs_085_2020',pages([6])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00079','CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','Paragrafo Primeliro').
clause_of('c085_2020_main_00079','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',79,'CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','Paragrafo Primeliro').
contract_source_location('doc_ocs_085_2020',79,pages([6])).
contract_provenance('c085_2020_main_00079','doc_ocs_085_2020',paragraphs([79])).
contract_provenance_page('c085_2020_main_00079','doc_ocs_085_2020',pages([6])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00080','CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','© reajuste de pregos, na forma prevista na legislagao, poderé ser requerido pela CONTRATADA a cada periodo de 12 (doze) meses, sendo o primeiro contado do dia 04/03/2020, data da apresentagao da Proposta (Anexo Il deste Contrato), @ os seguintes, do fato gerador anterior, adotando-se para tanto a aplicacao do indice de Custo da Tecnologia da Informagao - ICTI, divulgado pelo Instituto de Pesquisa Econémica Aplicada - IPEA, ou outro indice que vier a substitui-lo, sobre o prego referido na Clausula de Prego deste Instrumento.').
clause_of('c085_2020_main_00080','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',80,'CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','© reajuste de pregos, na forma prevista na legislagao, poderé ser requerido pela CONTRATADA a cada periodo de 12 (doze) meses, sendo o primeiro contado do dia 04/03/2020, data da apresentagao da Proposta (Anexo Il deste Contrato), @ os seguintes, do fato gerador anterior, adotando-se para tanto a aplicacao do indice de Custo da Tecnologia da Informagao - ICTI, divulgado pelo Instituto de Pesquisa Econémica Aplicada - IPEA, ou outro indice que vier a substitui-lo, sobre o prego referido na Clausula de Prego deste Instrumento.').
contract_source_location('doc_ocs_085_2020',80,pages([6])).
contract_provenance('c085_2020_main_00080','doc_ocs_085_2020',paragraphs([80])).
contract_provenance_page('c085_2020_main_00080','doc_ocs_085_2020',pages([6])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00081','CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','Paragrafo Segundo').
clause_of('c085_2020_main_00081','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',81,'CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','Paragrafo Segundo').
contract_source_location('doc_ocs_085_2020',81,pages([6])).
contract_provenance('c085_2020_main_00081','doc_ocs_085_2020',paragraphs([81])).
contract_provenance_page('c085_2020_main_00081','doc_ocs_085_2020',pages([6])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00082','CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','A revisao de pregos podera ser realizada por iniciativa do BNDES ou mediante solicitagao da CONTRATADA, quando ocorrer fato imprevisivel ou previsivel, porém, de consequéncias incalculaveis, retardador ou impeditivo da execugao do Contrato, ou ainda em caso de forga maior, caso fortuito ou fato do principe, contigurando alea econdmica extraordinaria @ extracontratual, qué onere ou desonere as obrigagdes pactuadas no presente instrumento, sendo, porém, vedada nas hipdteses em que 0 risco seja alocado 4 CONTRATADA nos termos da Clausula de Matriz de Riscos, respeitando-se 0 seguinte:').
clause_of('c085_2020_main_00082','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',82,'CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','A revisao de pregos podera ser realizada por iniciativa do BNDES ou mediante solicitagao da CONTRATADA, quando ocorrer fato imprevisivel ou previsivel, porém, de consequéncias incalculaveis, retardador ou impeditivo da execugao do Contrato, ou ainda em caso de forga maior, caso fortuito ou fato do principe, contigurando alea econdmica extraordinaria @ extracontratual, qué onere ou desonere as obrigagdes pactuadas no presente instrumento, sendo, porém, vedada nas hipdteses em que 0 risco seja alocado 4 CONTRATADA nos termos da Clausula de Matriz de Riscos, respeitando-se 0 seguinte:').
contract_source_location('doc_ocs_085_2020',82,pages([6])).
contract_provenance('c085_2020_main_00082','doc_ocs_085_2020',paragraphs([82])).
contract_provenance_page('c085_2020_main_00082','doc_ocs_085_2020',pages([6])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00083','CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','1. a CONTRATADA devera formular ao BNDES requerimento para a revisdéo do Contrato, comprovando a ocorréncia do tato gerador;').
clause_of('c085_2020_main_00083','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',83,'CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','1. a CONTRATADA devera formular ao BNDES requerimento para a revisdéo do Contrato, comprovando a ocorréncia do tato gerador;').
contract_source_location('doc_ocs_085_2020',83,pages([6])).
contract_provenance('c085_2020_main_00083','doc_ocs_085_2020',paragraphs([83])).
contract_provenance_page('c085_2020_main_00083','doc_ocs_085_2020',pages([6])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00084','CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','I. a comptovagao sera realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de prego de tabricantes, notas fiscais de aquisi¢aa de matérias-primas, de transporte de mercadorias, alusivas a época da elaboragao da Proposta ou do ultimo reajuste e do momento do pedido de revisao; e').
clause_of('c085_2020_main_00084','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',84,'CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','I. a comptovagao sera realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de prego de tabricantes, notas fiscais de aquisi¢aa de matérias-primas, de transporte de mercadorias, alusivas a época da elaboragao da Proposta ou do ultimo reajuste e do momento do pedido de revisao; e').
contract_source_location('doc_ocs_085_2020',84,pages([6])).
contract_provenance('c085_2020_main_00084','doc_ocs_085_2020',paragraphs([84])).
contract_provenance_page('c085_2020_main_00084','doc_ocs_085_2020',pages([6])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00085','CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','lll. com o requerimento, a CONTRATADA devera apresentar planilhas de custos unitarios, comparativas entre a data da formulagao da Proposta ou do ultimo reajuste @ 0 momento do pedido de revisdo, contemplando os custos unitarios envolvidas e evidenciando 0 quanto o aumento de pregos ocorrido repercute no valor pactuado.').
clause_of('c085_2020_main_00085','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',85,'CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','lll. com o requerimento, a CONTRATADA devera apresentar planilhas de custos unitarios, comparativas entre a data da formulagao da Proposta ou do ultimo reajuste @ 0 momento do pedido de revisdo, contemplando os custos unitarios envolvidas e evidenciando 0 quanto o aumento de pregos ocorrido repercute no valor pactuado.').
contract_source_location('doc_ocs_085_2020',85,pages([6])).
contract_provenance('c085_2020_main_00085','doc_ocs_085_2020',paragraphs([85])).
contract_provenance_page('c085_2020_main_00085','doc_ocs_085_2020',pages([6])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00086','CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','6N7 A Cantrato OCS n° 085/2020 Contratante BNDES | BNDES - Contratada: IBM BRASIL - INDUSTRIA, MAQUINAS £ SERVIGOS LTDA Ana Paula Soeiro de Britto Advogada - OAB/RJ 137.559 AJAULIC/GLIC3').
clause_of('c085_2020_main_00086','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',86,'CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','6N7 A Cantrato OCS n° 085/2020 Contratante BNDES | BNDES - Contratada: IBM BRASIL - INDUSTRIA, MAQUINAS £ SERVIGOS LTDA Ana Paula Soeiro de Britto Advogada - OAB/RJ 137.559 AJAULIC/GLIC3').
contract_source_location('doc_ocs_085_2020',86,pages([6])).
contract_provenance('c085_2020_main_00086','doc_ocs_085_2020',paragraphs([86])).
contract_provenance_page('c085_2020_main_00086','doc_ocs_085_2020',pages([6])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00087','CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','Ay] Classificago do documento. ostensivo a BNDES Unidade gestora: AJ1/ULIG').
clause_of('c085_2020_main_00087','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',87,'CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','Ay] Classificago do documento. ostensivo a BNDES Unidade gestora: AJ1/ULIG').
contract_source_location('doc_ocs_085_2020',87,pages([7])).
contract_provenance('c085_2020_main_00087','doc_ocs_085_2020',paragraphs([87])).
contract_provenance_page('c085_2020_main_00087','doc_ocs_085_2020',pages([7])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00088','CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','Parégrafo Tercelro').
clause_of('c085_2020_main_00088','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',88,'CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','Parégrafo Tercelro').
contract_source_location('doc_ocs_085_2020',88,pages([7])).
contract_provenance('c085_2020_main_00088','doc_ocs_085_2020',paragraphs([88])).
contract_provenance_page('c085_2020_main_00088','doc_ocs_085_2020',pages([7])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00089','CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','Independentemente de solicitagao, 0 BNDES podera convocar a CONTRATADA para negociar a reducéo dos pregos, mantendo o mesmo objeto contratado, na quantidade e nas especificagées indicadas na Proposta, em virtude da redugda dos pregos de mercado, ou de itens que compdem o custo, cabendo & CONTRATADA apresentar as intormagées sclicitadas pelo BNDES.').
clause_of('c085_2020_main_00089','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',89,'CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','Independentemente de solicitagao, 0 BNDES podera convocar a CONTRATADA para negociar a reducéo dos pregos, mantendo o mesmo objeto contratado, na quantidade e nas especificagées indicadas na Proposta, em virtude da redugda dos pregos de mercado, ou de itens que compdem o custo, cabendo & CONTRATADA apresentar as intormagées sclicitadas pelo BNDES.').
contract_source_location('doc_ocs_085_2020',89,pages([7])).
contract_provenance('c085_2020_main_00089','doc_ocs_085_2020',paragraphs([89])).
contract_provenance_page('c085_2020_main_00089','doc_ocs_085_2020',pages([7])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00090','CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','Pardgrafo Quarto').
clause_of('c085_2020_main_00090','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',90,'CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','Pardgrafo Quarto').
contract_source_location('doc_ocs_085_2020',90,pages([7])).
contract_provenance('c085_2020_main_00090','doc_ocs_085_2020',paragraphs([90])).
contract_provenance_page('c085_2020_main_00090','doc_ocs_085_2020',pages([7])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00091','CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','A CONTRATADA devera solicitar 0 reajuste e/ou a revisdo de pregos até a prorrogagao ou oO encerramento do Contrato, hipdtese em que os efeitos financeiros seraéo concedidos de modo retroativo a partir da fato gerador, observando-se, ainda, que:').
clause_of('c085_2020_main_00091','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',91,'CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','A CONTRATADA devera solicitar 0 reajuste e/ou a revisdo de pregos até a prorrogagao ou oO encerramento do Contrato, hipdtese em que os efeitos financeiros seraéo concedidos de modo retroativo a partir da fato gerador, observando-se, ainda, que:').
contract_source_location('doc_ocs_085_2020',91,pages([7])).
contract_provenance('c085_2020_main_00091','doc_ocs_085_2020',paragraphs([91])).
contract_provenance_page('c085_2020_main_00091','doc_ocs_085_2020',pages([7])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00092','CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','caso o fato gerador do reajuste e/ou da revisdo de pregos ou a divulgagao do indice de reajuste ocorra com antecedéncia inferior a 60 (sessenta) dias da prorrogagao ou do encerramento do Contrato, a CONTRATADA tera 0 prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgacdo do indice, para solicitar o reajuste e/ou a revisao de pregos;').
clause_of('c085_2020_main_00092','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',92,'CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','caso o fato gerador do reajuste e/ou da revisdo de pregos ou a divulgagao do indice de reajuste ocorra com antecedéncia inferior a 60 (sessenta) dias da prorrogagao ou do encerramento do Contrato, a CONTRATADA tera 0 prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgacdo do indice, para solicitar o reajuste e/ou a revisao de pregos;').
contract_source_location('doc_ocs_085_2020',92,pages([7])).
contract_provenance('c085_2020_main_00092','doc_ocs_085_2020',paragraphs([92])).
contract_provenance_page('c085_2020_main_00092','doc_ocs_085_2020',pages([7])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00093','CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','ll. caso a assinatura do aditivo de prorrogagao torne supervenienme a ocorréncia do fato gerador do reajuste, ou a divulgagéio do indice de reajuste ocorra apds a prorraga¢ao ou o encerramento do Contrato, a CONTRATADA tera 0 prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgagao do indice, para solicitar 0 reajuste de precos;').
clause_of('c085_2020_main_00093','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',93,'CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','ll. caso a assinatura do aditivo de prorrogagao torne supervenienme a ocorréncia do fato gerador do reajuste, ou a divulgagéio do indice de reajuste ocorra apds a prorraga¢ao ou o encerramento do Contrato, a CONTRATADA tera 0 prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgagao do indice, para solicitar 0 reajuste de precos;').
contract_source_location('doc_ocs_085_2020',93,pages([7])).
contract_provenance('c085_2020_main_00093','doc_ocs_085_2020',paragraphs([93])).
contract_provenance_page('c085_2020_main_00093','doc_ocs_085_2020',pages([7])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00094','CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','lll o BNDES devera analisar 0 pedido de reajuste e/ou revisao de pregos em até 60 (sessenta) dias, contados da solicitagdéo e da entrega pela CONTRATADA dos comprovantes de variagao dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto a CONTRATADA n&o apresentar a documentagéo solicitada para a comprovagao da variagao de custos; €').
clause_of('c085_2020_main_00094','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',94,'CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','lll o BNDES devera analisar 0 pedido de reajuste e/ou revisao de pregos em até 60 (sessenta) dias, contados da solicitagdéo e da entrega pela CONTRATADA dos comprovantes de variagao dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto a CONTRATADA n&o apresentar a documentagéo solicitada para a comprovagao da variagao de custos; €').
contract_source_location('doc_ocs_085_2020',94,pages([7])).
contract_provenance('c085_2020_main_00094','doc_ocs_085_2020',paragraphs([94])).
contract_provenance_page('c085_2020_main_00094','doc_ocs_085_2020',pages([7])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00095','CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','IV. caso a CONTRATADA nao solicite o teajuste e/ou revisao de pregos nos prazos fixados acima, nao fara jus aos efeitos tetroativos ou, caso o Contrato esteja encerrado, operar-se-a a rentincia a eventual direito ao reajuste e/ou a revisao').
clause_of('c085_2020_main_00095','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',95,'CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','IV. caso a CONTRATADA nao solicite o teajuste e/ou revisao de pregos nos prazos fixados acima, nao fara jus aos efeitos tetroativos ou, caso o Contrato esteja encerrado, operar-se-a a rentincia a eventual direito ao reajuste e/ou a revisao').
contract_source_location('doc_ocs_085_2020',95,pages([7])).
contract_provenance('c085_2020_main_00095','doc_ocs_085_2020',paragraphs([95])).
contract_provenance_page('c085_2020_main_00095','doc_ocs_085_2020',pages([7])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00096','CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','Paragrafo Quinto Se 0 processo de reajuste e/ou revisdo de precos n&o for concluido até o vencimento do Contrato, e este for prorragado, sua continuidade apés 0 reequilibrio econémico-financeiro ficara condicionada & manutengao da Proposta da CONTRATADA como a condigaa mais vantajosa para o BNDES, podendo este: |. realizar negociagéo de pregos junto & CONTRATADA, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados apds o reajuste e/ou a revisdo de pregos estiverem acima do patamar apurado no mercado; ou').
clause_of('c085_2020_main_00096','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',96,'CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','Paragrafo Quinto Se 0 processo de reajuste e/ou revisdo de precos n&o for concluido até o vencimento do Contrato, e este for prorragado, sua continuidade apés 0 reequilibrio econémico-financeiro ficara condicionada & manutengao da Proposta da CONTRATADA como a condigaa mais vantajosa para o BNDES, podendo este: |. realizar negociagéo de pregos junto & CONTRATADA, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados apds o reajuste e/ou a revisdo de pregos estiverem acima do patamar apurado no mercado; ou').
contract_source_location('doc_ocs_085_2020',96,pages([7])).
contract_provenance('c085_2020_main_00096','doc_ocs_085_2020',paragraphs([96])).
contract_provenance_page('c085_2020_main_00096','doc_ocs_085_2020',pages([7])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00097','CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','TAT').
clause_of('c085_2020_main_00097','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',97,'CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','TAT').
contract_source_location('doc_ocs_085_2020',97,pages([7])).
contract_provenance('c085_2020_main_00097','doc_ocs_085_2020',paragraphs([97])).
contract_provenance_page('c085_2020_main_00097','doc_ocs_085_2020',pages([7])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00098','CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','Contratante. BNDES Gontratada IBM BRASIL - INOUSTRIA, MAQUINAS E SERVIGOS LTDA. Ana Paula Soeiro de Britto Advogada - OAB/RJ 137.559 AUAULIC/GLIC3').
clause_of('c085_2020_main_00098','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',98,'CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','Contratante. BNDES Gontratada IBM BRASIL - INOUSTRIA, MAQUINAS E SERVIGOS LTDA. Ana Paula Soeiro de Britto Advogada - OAB/RJ 137.559 AUAULIC/GLIC3').
contract_source_location('doc_ocs_085_2020',98,pages([7])).
contract_provenance('c085_2020_main_00098','doc_ocs_085_2020',paragraphs([98])).
contract_provenance_page('c085_2020_main_00098','doc_ocs_085_2020',pages([7])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00099','CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','oN Classificagdio do documento. ostensivo. & BNDES Unidade gestora’ AJT/ULIC').
clause_of('c085_2020_main_00099','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',99,'CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','oN Classificagdio do documento. ostensivo. & BNDES Unidade gestora’ AJT/ULIC').
contract_source_location('doc_ocs_085_2020',99,pages([8])).
contract_provenance('c085_2020_main_00099','doc_ocs_085_2020',paragraphs([99])).
contract_provenance_page('c085_2020_main_00099','doc_ocs_085_2020',pages([8])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00100','CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','I. rescindir 0 Contrato, mediante aviso prévio a CONTRATADA, com antecedéncia de 30 (trinta) dias, quando resultar infrutifera a negociagao indicada no Inciso anterior.').
clause_of('c085_2020_main_00100','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',100,'CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','I. rescindir 0 Contrato, mediante aviso prévio a CONTRATADA, com antecedéncia de 30 (trinta) dias, quando resultar infrutifera a negociagao indicada no Inciso anterior.').
contract_source_location('doc_ocs_085_2020',100,pages([8])).
contract_provenance('c085_2020_main_00100','doc_ocs_085_2020',paragraphs([100])).
contract_provenance_page('c085_2020_main_00100','doc_ocs_085_2020',pages([8])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00101','CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','Paragrafo Sexto').
clause_of('c085_2020_main_00101','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',101,'CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','Paragrafo Sexto').
contract_source_location('doc_ocs_085_2020',101,pages([8])).
contract_provenance('c085_2020_main_00101','doc_ocs_085_2020',paragraphs([101])).
contract_provenance_page('c085_2020_main_00101','doc_ocs_085_2020',pages([8])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00102','CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','Na ocorréncia da hipdtese prevista no Inciso I do Parégrafo anterior, a CONTRATADA fara jus a integralidade dos valores apurados no processo de reajuste e/ou reviséo de pregos até o término do Contrato, n&o podendo, todavia, reclamar qualquer indenizagao em razao da').
clause_of('c085_2020_main_00102','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',102,'CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','Na ocorréncia da hipdtese prevista no Inciso I do Parégrafo anterior, a CONTRATADA fara jus a integralidade dos valores apurados no processo de reajuste e/ou reviséo de pregos até o término do Contrato, n&o podendo, todavia, reclamar qualquer indenizagao em razao da').
contract_source_location('doc_ocs_085_2020',102,pages([8])).
contract_provenance('c085_2020_main_00102','doc_ocs_085_2020',paragraphs([102])).
contract_provenance_page('c085_2020_main_00102','doc_ocs_085_2020',pages([8])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00103','CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','rescisdo do mesmo.').
clause_of('c085_2020_main_00103','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',103,'CLAUSULA OITAVA - EQUILIBRIO ECONOMICO-FINANCEIRO DO CONTRATO','rescisdo do mesmo.').
contract_source_location('doc_ocs_085_2020',103,pages([8])).
contract_provenance('c085_2020_main_00103','doc_ocs_085_2020',paragraphs([103])).
contract_provenance_page('c085_2020_main_00103','doc_ocs_085_2020',pages([8])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00104','CLAUSULA NONA - MATRIZ DE RISCOS','O BNDES e a CONTRATADA, tendo como premissa a obtencao do melhor custo contratual mediante a alocagao do risco 4 parte com maior capacidade para geri-lo @ absorvé-{o, identificam os riscos decorrentes da relagaéo contratual 6, sem prejuizo de outras previsées contratuais, estabelecem os respectivos responsaveis na Matriz de Riscos constante do Anexo ill deste Contrato.').
clause_of('c085_2020_main_00104','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',104,'CLAUSULA NONA - MATRIZ DE RISCOS','O BNDES e a CONTRATADA, tendo como premissa a obtencao do melhor custo contratual mediante a alocagao do risco 4 parte com maior capacidade para geri-lo @ absorvé-{o, identificam os riscos decorrentes da relagaéo contratual 6, sem prejuizo de outras previsées contratuais, estabelecem os respectivos responsaveis na Matriz de Riscos constante do Anexo ill deste Contrato.').
contract_source_location('doc_ocs_085_2020',104,pages([8])).
contract_provenance('c085_2020_main_00104','doc_ocs_085_2020',paragraphs([104])).
contract_provenance_page('c085_2020_main_00104','doc_ocs_085_2020',pages([8])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00105','CLAUSULA NONA - MATRIZ DE RISCOS','Paragrafo Primeiro O reajuste de prego aludido na Matriz de Riscos deve respeltar o disposto na Clausula de Equilibrio Econémico-Financeiro deste Contrato.').
clause_of('c085_2020_main_00105','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',105,'CLAUSULA NONA - MATRIZ DE RISCOS','Paragrafo Primeiro O reajuste de prego aludido na Matriz de Riscos deve respeltar o disposto na Clausula de Equilibrio Econémico-Financeiro deste Contrato.').
contract_source_location('doc_ocs_085_2020',105,pages([8])).
contract_provenance('c085_2020_main_00105','doc_ocs_085_2020',paragraphs([105])).
contract_provenance_page('c085_2020_main_00105','doc_ocs_085_2020',pages([8])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00106','CLAUSULA NONA - MATRIZ DE RISCOS','Parégrafo Segundo E vedada a celebragao de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade da CONTRATADA.').
clause_of('c085_2020_main_00106','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',106,'CLAUSULA NONA - MATRIZ DE RISCOS','Parégrafo Segundo E vedada a celebragao de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade da CONTRATADA.').
contract_source_location('doc_ocs_085_2020',106,pages([8])).
contract_provenance('c085_2020_main_00106','doc_ocs_085_2020',paragraphs([106])).
contract_provenance_page('c085_2020_main_00106','doc_ocs_085_2020',pages([8])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00107','CLAUSULA DECIMA - GARANTIA CONTRATUAL','A CONTRATADA prestara garantia contratual, no prazo de até 10 (dez) dias Uteis, contados da convocagao, sob pena de aplicagao de penalidade nos termos deste Contrato, observadas as condig6es para a sua acsitagao estipuladas no Projeto Basico, no valor de R$ 941.355,79 (novecentos e quarenta e um mil, trezentos @ cinquenta e cinco reais e setenta e nove centavos), correspondente a 5% (cinco por cento) do vaior do prasente Contrata, que Ihe seré devotvida apés a verificagéo do cumprimento fiel, correto e integral dos termos contratuais.').
clause_of('c085_2020_main_00107','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',107,'CLAUSULA DECIMA - GARANTIA CONTRATUAL','A CONTRATADA prestara garantia contratual, no prazo de até 10 (dez) dias Uteis, contados da convocagao, sob pena de aplicagao de penalidade nos termos deste Contrato, observadas as condig6es para a sua acsitagao estipuladas no Projeto Basico, no valor de R$ 941.355,79 (novecentos e quarenta e um mil, trezentos @ cinquenta e cinco reais e setenta e nove centavos), correspondente a 5% (cinco por cento) do vaior do prasente Contrata, que Ihe seré devotvida apés a verificagéo do cumprimento fiel, correto e integral dos termos contratuais.').
contract_source_location('doc_ocs_085_2020',107,pages([8])).
contract_provenance('c085_2020_main_00107','doc_ocs_085_2020',paragraphs([107])).
contract_provenance_page('c085_2020_main_00107','doc_ocs_085_2020',pages([8])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00108','CLAUSULA DECIMA - GARANTIA CONTRATUAL','Pardgrafo Primeiro').
clause_of('c085_2020_main_00108','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',108,'CLAUSULA DECIMA - GARANTIA CONTRATUAL','Pardgrafo Primeiro').
contract_source_location('doc_ocs_085_2020',108,pages([8])).
contract_provenance('c085_2020_main_00108','doc_ocs_085_2020',paragraphs([108])).
contract_provenance_page('c085_2020_main_00108','doc_ocs_085_2020',pages([8])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00109','CLAUSULA DECIMA - GARANTIA CONTRATUAL','O prazo previsto para a apresentagdo da garantia podera ser prarragado, por igual periodo, quando solicitado pela CONTRATADA durante o respectivo transcurso, & desde que ocorra motivo justificado € aceito pelo BNDES.').
clause_of('c085_2020_main_00109','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',109,'CLAUSULA DECIMA - GARANTIA CONTRATUAL','O prazo previsto para a apresentagdo da garantia podera ser prarragado, por igual periodo, quando solicitado pela CONTRATADA durante o respectivo transcurso, & desde que ocorra motivo justificado € aceito pelo BNDES.').
contract_source_location('doc_ocs_085_2020',109,pages([8])).
contract_provenance('c085_2020_main_00109','doc_ocs_085_2020',paragraphs([109])).
contract_provenance_page('c085_2020_main_00109','doc_ocs_085_2020',pages([8])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00110','CLAUSULA DECIMA - GARANTIA CONTRATUAL','Contrata OCS n° 085/2020 ry] BNDES').
clause_of('c085_2020_main_00110','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',110,'CLAUSULA DECIMA - GARANTIA CONTRATUAL','Contrata OCS n° 085/2020 ry] BNDES').
contract_source_location('doc_ocs_085_2020',110,pages([8])).
contract_provenance('c085_2020_main_00110','doc_ocs_085_2020',paragraphs([110])).
contract_provenance_page('c085_2020_main_00110','doc_ocs_085_2020',pages([8])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00111','CLAUSULA DECIMA - GARANTIA CONTRATUAL','Contratante’: BNOES Contratada: IBM BRASIL - INDUSTRIA, MAQUINAS E SERVIGOS LTDA Ana Paula Soeiro de Britto Advogada - OAB/RJ 137.559 AJ/JULIC/GLICS').
clause_of('c085_2020_main_00111','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',111,'CLAUSULA DECIMA - GARANTIA CONTRATUAL','Contratante’: BNOES Contratada: IBM BRASIL - INDUSTRIA, MAQUINAS E SERVIGOS LTDA Ana Paula Soeiro de Britto Advogada - OAB/RJ 137.559 AJ/JULIC/GLICS').
contract_source_location('doc_ocs_085_2020',111,pages([8])).
contract_provenance('c085_2020_main_00111','doc_ocs_085_2020',paragraphs([111])).
contract_provenance_page('c085_2020_main_00111','doc_ocs_085_2020',pages([8])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00112','CLAUSULA DECIMA - GARANTIA CONTRATUAL','A Classiftcagéo do documento. ostensivo a) BNDE: Umnidade gestora AJ1/ULIC').
clause_of('c085_2020_main_00112','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',112,'CLAUSULA DECIMA - GARANTIA CONTRATUAL','A Classiftcagéo do documento. ostensivo a) BNDE: Umnidade gestora AJ1/ULIC').
contract_source_location('doc_ocs_085_2020',112,pages([9])).
contract_provenance('c085_2020_main_00112','doc_ocs_085_2020',paragraphs([112])).
contract_provenance_page('c085_2020_main_00112','doc_ocs_085_2020',pages([9])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00113','CLAUSULA DECIMA - GARANTIA CONTRATUAL','Paragrafo Segundo').
clause_of('c085_2020_main_00113','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',113,'CLAUSULA DECIMA - GARANTIA CONTRATUAL','Paragrafo Segundo').
contract_source_location('doc_ocs_085_2020',113,pages([9])).
contract_provenance('c085_2020_main_00113','doc_ocs_085_2020',paragraphs([113])).
contract_provenance_page('c085_2020_main_00113','doc_ocs_085_2020',pages([9])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00114','CLAUSULA DECIMA - GARANTIA CONTRATUAL','Em caso de alteragéo do valor contratual, prorrogagéo do prazo de vigéncia do Contrato, utilizac4o total ou parcial da garantia pelo BNDES, ou em situagdes outras que impliquem em perda ou insuficiéneia da garantia, a CONTRATADA devera providenciar a complementacao ou substituigao da garantia prestada no prazo determinado pelo BNDES ou pactuado em aditive ou em apostilamento, observadas as condigées originais para aceitagao da garantia estipuladas nesta Clausula e no Projeto Basico.').
clause_of('c085_2020_main_00114','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',114,'CLAUSULA DECIMA - GARANTIA CONTRATUAL','Em caso de alteragéo do valor contratual, prorrogagéo do prazo de vigéncia do Contrato, utilizac4o total ou parcial da garantia pelo BNDES, ou em situagdes outras que impliquem em perda ou insuficiéneia da garantia, a CONTRATADA devera providenciar a complementacao ou substituigao da garantia prestada no prazo determinado pelo BNDES ou pactuado em aditive ou em apostilamento, observadas as condigées originais para aceitagao da garantia estipuladas nesta Clausula e no Projeto Basico.').
contract_source_location('doc_ocs_085_2020',114,pages([9])).
contract_provenance('c085_2020_main_00114','doc_ocs_085_2020',paragraphs([114])).
contract_provenance_page('c085_2020_main_00114','doc_ocs_085_2020',pages([9])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00115','CLAUSULA DECIMA - GARANTIA CONTRATUAL','Paragrafo Tercelro').
clause_of('c085_2020_main_00115','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',115,'CLAUSULA DECIMA - GARANTIA CONTRATUAL','Paragrafo Tercelro').
contract_source_location('doc_ocs_085_2020',115,pages([9])).
contract_provenance('c085_2020_main_00115','doc_ocs_085_2020',paragraphs([115])).
contract_provenance_page('c085_2020_main_00115','doc_ocs_085_2020',pages([9])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00116','CLAUSULA DECIMA - GARANTIA CONTRATUAL','Nos demais casos de alteragéo do Contrato, sempre que 0 mesmo for garantido por fian¢a bancaria ou seguro garantia, a CONTRATADA deve obter do garantidor anuéncia em relagao a manutengéo da garantia, no prazo de 10 (dez) dias uteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se 0 garantidor a manter a garantia, cabe A CONTRATADA obter nova garantia no mesmo prazo, prorrogavel por igual periodo a critério do BNDES.').
clause_of('c085_2020_main_00116','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',116,'CLAUSULA DECIMA - GARANTIA CONTRATUAL','Nos demais casos de alteragéo do Contrato, sempre que 0 mesmo for garantido por fian¢a bancaria ou seguro garantia, a CONTRATADA deve obter do garantidor anuéncia em relagao a manutengéo da garantia, no prazo de 10 (dez) dias uteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se 0 garantidor a manter a garantia, cabe A CONTRATADA obter nova garantia no mesmo prazo, prorrogavel por igual periodo a critério do BNDES.').
contract_source_location('doc_ocs_085_2020',116,pages([9])).
contract_provenance('c085_2020_main_00116','doc_ocs_085_2020',paragraphs([116])).
contract_provenance_page('c085_2020_main_00116','doc_ocs_085_2020',pages([9])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00117','CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','Alam de outras obrigagdes estabelecidas neste instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei n° 13.303/2016, ou que entrarem em vigor, constituem obrigagdes da CONTRATADA:').
clause_of('c085_2020_main_00117','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',117,'CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','Alam de outras obrigagdes estabelecidas neste instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei n° 13.303/2016, ou que entrarem em vigor, constituem obrigagdes da CONTRATADA:').
contract_source_location('doc_ocs_085_2020',117,pages([9])).
contract_provenance('c085_2020_main_00117','doc_ocs_085_2020',paragraphs([117])).
contract_provenance_page('c085_2020_main_00117','doc_ocs_085_2020',pages([9])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00118','CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','|. manter durante a vigéncia deste Contrato todas as condigdes de habilitagao e qualificag&o exigidas quando da contratagaéo, comprovando-as sempre que solicitado pelo BNDES;').
clause_of('c085_2020_main_00118','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',118,'CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','|. manter durante a vigéncia deste Contrato todas as condigdes de habilitagao e qualificag&o exigidas quando da contratagaéo, comprovando-as sempre que solicitado pelo BNDES;').
contract_source_location('doc_ocs_085_2020',118,pages([9])).
contract_provenance('c085_2020_main_00118','doc_ocs_085_2020',paragraphs([118])).
contract_provenance_page('c085_2020_main_00118','doc_ocs_085_2020',pages([9])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00119','CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','Il comunicar a imposicdo a si,de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a inexigibilidade de licitagao;').
clause_of('c085_2020_main_00119','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',119,'CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','Il comunicar a imposicdo a si,de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a inexigibilidade de licitagao;').
contract_source_location('doc_ocs_085_2020',119,pages([9])).
contract_provenance('c085_2020_main_00119','doc_ocs_085_2020',paragraphs([119])).
contract_provenance_page('c085_2020_main_00119','doc_ocs_085_2020',pages([9])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00120','CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','i. reparar, corrigir, remover, reconstruir ou substituir, 2s suas expensas, no total ou em parte, 0 objeto do Contrato em que se verificarem vicios, defeitos ou incorregdes decorrentes da execugao ou de materiais empregados;').
clause_of('c085_2020_main_00120','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',120,'CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','i. reparar, corrigir, remover, reconstruir ou substituir, 2s suas expensas, no total ou em parte, 0 objeto do Contrato em que se verificarem vicios, defeitos ou incorregdes decorrentes da execugao ou de materiais empregados;').
contract_source_location('doc_ocs_085_2020',120,pages([9])).
contract_provenance('c085_2020_main_00120','doc_ocs_085_2020',paragraphs([120])).
contract_provenance_page('c085_2020_main_00120','doc_ocs_085_2020',pages([9])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00121','CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','IV. reparar todos os danos e prejuizos causados ac BNDES ou a terceiros, nao restando excluida ou reduzida esta responsabilidade pela presenga de fiscalizag&o ou pelo acompanhamento da execucao por parte do Gestor do Contrato;').
clause_of('c085_2020_main_00121','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',121,'CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','IV. reparar todos os danos e prejuizos causados ac BNDES ou a terceiros, nao restando excluida ou reduzida esta responsabilidade pela presenga de fiscalizag&o ou pelo acompanhamento da execucao por parte do Gestor do Contrato;').
contract_source_location('doc_ocs_085_2020',121,pages([9])).
contract_provenance('c085_2020_main_00121','doc_ocs_085_2020',paragraphs([121])).
contract_provenance_page('c085_2020_main_00121','doc_ocs_085_2020',pages([9])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00122','CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre 0 objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir da CONTRATADA a comprovacao de sua regularidade;').
clause_of('c085_2020_main_00122','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',122,'CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre 0 objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir da CONTRATADA a comprovacao de sua regularidade;').
contract_source_location('doc_ocs_085_2020',122,pages([9])).
contract_provenance('c085_2020_main_00122','doc_ocs_085_2020',paragraphs([122])).
contract_provenance_page('c085_2020_main_00122','doc_ocs_085_2020',pages([9])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00123','CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','Vi. providenciar, perante a Receita Federal! do Brasil - RFB, comprovando ao BNDES, sua exclus4o obrigatéria do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar n° 123/2006, se a CONTRATADA, quando optante:').
clause_of('c085_2020_main_00123','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',123,'CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','Vi. providenciar, perante a Receita Federal! do Brasil - RFB, comprovando ao BNDES, sua exclus4o obrigatéria do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar n° 123/2006, se a CONTRATADA, quando optante:').
contract_source_location('doc_ocs_085_2020',123,pages([9])).
contract_provenance('c085_2020_main_00123','doc_ocs_085_2020',paragraphs([123])).
contract_provenance_page('c085_2020_main_00123','doc_ocs_085_2020',pages([9])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00124','CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','Contratada: IBM BRASIL - INDUSTRIA, MAQUINAS E SEAVIGOS LTDA.').
clause_of('c085_2020_main_00124','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',124,'CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','Contratada: IBM BRASIL - INDUSTRIA, MAQUINAS E SEAVIGOS LTDA.').
contract_source_location('doc_ocs_085_2020',124,pages([9])).
contract_provenance('c085_2020_main_00124','doc_ocs_085_2020',paragraphs([124])).
contract_provenance_page('c085_2020_main_00124','doc_ocs_085_2020',pages([9])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00125','CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','9N7').
clause_of('c085_2020_main_00125','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',125,'CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','9N7').
contract_source_location('doc_ocs_085_2020',125,pages([9])).
contract_provenance('c085_2020_main_00125','doc_ocs_085_2020',paragraphs([125])).
contract_provenance_page('c085_2020_main_00125','doc_ocs_085_2020',pages([9])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00126','CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','Ana Paula Soeiro de Britto Advogada - OAB/RJ 137.559 AJAULIC/GLIC3').
clause_of('c085_2020_main_00126','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',126,'CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','Ana Paula Soeiro de Britto Advogada - OAB/RJ 137.559 AJAULIC/GLIC3').
contract_source_location('doc_ocs_085_2020',126,pages([9])).
contract_provenance('c085_2020_main_00126','doc_ocs_085_2020',paragraphs([126])).
contract_provenance_page('c085_2020_main_00126','doc_ocs_085_2020',pages([9])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00127','CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','SBT').
clause_of('c085_2020_main_00127','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',127,'CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','SBT').
contract_source_location('doc_ocs_085_2020',127,pages([9])).
contract_provenance('c085_2020_main_00127','doc_ocs_085_2020',paragraphs([127])).
contract_provenance_page('c085_2020_main_00127','doc_ocs_085_2020',pages([9])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00128','CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','[Ae | Classificag&o do documento. ostensivo oa] BNDES Unidade gestora. AJ1/ULIC').
clause_of('c085_2020_main_00128','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',128,'CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','[Ae | Classificag&o do documento. ostensivo oa] BNDES Unidade gestora. AJ1/ULIC').
contract_source_location('doc_ocs_085_2020',128,pages([10])).
contract_provenance('c085_2020_main_00128','doc_ocs_085_2020',paragraphs([128])).
contract_provenance_page('c085_2020_main_00128','doc_ocs_085_2020',pages([10])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00129','CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','VIL. VU.').
clause_of('c085_2020_main_00129','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',129,'CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','VIL. VU.').
contract_source_location('doc_ocs_085_2020',129,pages([10])).
contract_provenance('c085_2020_main_00129','doc_ocs_085_2020',paragraphs([129])).
contract_provenance_page('c085_2020_main_00129','doc_ocs_085_2020',pages([10])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00130','CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','Xl,').
clause_of('c085_2020_main_00130','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',130,'CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','Xl,').
contract_source_location('doc_ocs_085_2020',130,pages([10])).
contract_provenance('c085_2020_main_00130','doc_ocs_085_2020',paragraphs([130])).
contract_provenance_page('c085_2020_main_00130','doc_ocs_085_2020',pages([10])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00131','CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','XH.').
clause_of('c085_2020_main_00131','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',131,'CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','XH.').
contract_source_location('doc_ocs_085_2020',131,pages([10])).
contract_provenance('c085_2020_main_00131','doc_ocs_085_2020',paragraphs([131])).
contract_provenance_page('c085_2020_main_00131','doc_ocs_085_2020',pages([10])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00132','CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','a) extrapolar o limite de receita bruta anual previsto no artigo 3° da Lei Complementar n° 123/2006, ao longo da vigéncia deste Contrato; ou').
clause_of('c085_2020_main_00132','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',132,'CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','a) extrapolar o limite de receita bruta anual previsto no artigo 3° da Lei Complementar n° 123/2006, ao longo da vigéncia deste Contrato; ou').
contract_source_location('doc_ocs_085_2020',132,pages([10])).
contract_provenance('c085_2020_main_00132','doc_ocs_085_2020',paragraphs([132])).
contract_provenance_page('c085_2020_main_00132','doc_ocs_085_2020',pages([10])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00133','CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','b) enquadrar-se em alguma das excegdes previstas no artigo 17 da Lei Compiementar n° + 23/2006;').
clause_of('c085_2020_main_00133','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',133,'CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','b) enquadrar-se em alguma das excegdes previstas no artigo 17 da Lei Compiementar n° + 23/2006;').
contract_source_location('doc_ocs_085_2020',133,pages([10])).
contract_provenance('c085_2020_main_00133','doc_ocs_085_2020',paragraphs([133])).
contract_provenance_page('c085_2020_main_00133','doc_ocs_085_2020',pages([10])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00134','CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','permitir vistorias e acompanhamento da execugéo do objeto pelo Gestor do Contrato;').
clause_of('c085_2020_main_00134','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',134,'CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','permitir vistorias e acompanhamento da execugéo do objeto pelo Gestor do Contrato;').
contract_source_location('doc_ocs_085_2020',134,pages([10])).
contract_provenance('c085_2020_main_00134','doc_ocs_085_2020',paragraphs([134])).
contract_provenance_page('c085_2020_main_00134','doc_ocs_085_2020',pages([10])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00135','CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','obedecer as instrugdes e aos procedimentos estabelecidos pelo BNDES para a').
clause_of('c085_2020_main_00135','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',135,'CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','obedecer as instrugdes e aos procedimentos estabelecidos pelo BNDES para a').
contract_source_location('doc_ocs_085_2020',135,pages([10])).
contract_provenance('c085_2020_main_00135','doc_ocs_085_2020',paragraphs([135])).
contract_provenance_page('c085_2020_main_00135','doc_ocs_085_2020',pages([10])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00136','CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','adequada execugdo do Contrato;').
clause_of('c085_2020_main_00136','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',136,'CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','adequada execugdo do Contrato;').
contract_source_location('doc_ocs_085_2020',136,pages([10])).
contract_provenance('c085_2020_main_00136','doc_ocs_085_2020',paragraphs([136])).
contract_provenance_page('c085_2020_main_00136','doc_ocs_085_2020',pages([10])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00137','CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','designar 1 (um) preposto como responsavel pelo Contrato firmado com o BNDES,').
clause_of('c085_2020_main_00137','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',137,'CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','designar 1 (um) preposto como responsavel pelo Contrato firmado com o BNDES,').
contract_source_location('doc_ocs_085_2020',137,pages([10])).
contract_provenance('c085_2020_main_00137','doc_ocs_085_2020',paragraphs([137])).
contract_provenance_page('c085_2020_main_00137','doc_ocs_085_2020',pages([10])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00138','CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','para participar de eventuais reuniées e ser o interlocutor da CONTRATADA, zelando').
clause_of('c085_2020_main_00138','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',138,'CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','para participar de eventuais reuniées e ser o interlocutor da CONTRATADA, zelando').
contract_source_location('doc_ocs_085_2020',138,pages([10])).
contract_provenance('c085_2020_main_00138','doc_ocs_085_2020',paragraphs([138])).
contract_provenance_page('c085_2020_main_00138','doc_ocs_085_2020',pages([10])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00139','CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','pelo fiel cumprimento das obrigagdes previstas neste Instrumento;').
clause_of('c085_2020_main_00139','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',139,'CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','pelo fiel cumprimento das obrigagdes previstas neste Instrumento;').
contract_source_location('doc_ocs_085_2020',139,pages([10])).
contract_provenance('c085_2020_main_00139','doc_ocs_085_2020',paragraphs([139])).
contract_provenance_page('c085_2020_main_00139','doc_ocs_085_2020',pages([10])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00140','CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','permitir ao Banco Central do Brasil acesso a termos firmados, documentos @').
clause_of('c085_2020_main_00140','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',140,'CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','permitir ao Banco Central do Brasil acesso a termos firmados, documentos @').
contract_source_location('doc_ocs_085_2020',140,pages([10])).
contract_provenance('c085_2020_main_00140','doc_ocs_085_2020',paragraphs([140])).
contract_provenance_page('c085_2020_main_00140','doc_ocs_085_2020',pages([10])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00141','CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','informagées atinentes aos servicos prestados, bem como as suas dependéncias, nos').
clause_of('c085_2020_main_00141','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',141,'CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','informagées atinentes aos servicos prestados, bem como as suas dependéncias, nos').
contract_source_location('doc_ocs_085_2020',141,pages([10])).
contract_provenance('c085_2020_main_00141','doc_ocs_085_2020',paragraphs([141])).
contract_provenance_page('c085_2020_main_00141','doc_ocs_085_2020',pages([10])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00142','CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','termos do § 1° do artigo 33 da Resolugdo CMN n° 4.557/2017;').
clause_of('c085_2020_main_00142','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',142,'CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','termos do § 1° do artigo 33 da Resolugdo CMN n° 4.557/2017;').
contract_source_location('doc_ocs_085_2020',142,pages([10])).
contract_provenance('c085_2020_main_00142','doc_ocs_085_2020',paragraphs([142])).
contract_provenance_page('c085_2020_main_00142','doc_ocs_085_2020',pages([10])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00143','CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','informar ac BNDES sobre a descontinuagao da comercializagéo do equipamento IBM').
clause_of('c085_2020_main_00143','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',143,'CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','informar ac BNDES sobre a descontinuagao da comercializagéo do equipamento IBM').
contract_source_location('doc_ocs_085_2020',143,pages([10])).
contract_provenance('c085_2020_main_00143','doc_ocs_085_2020',paragraphs([143])).
contract_provenance_page('c085_2020_main_00143','doc_ocs_085_2020',pages([10])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00144','CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','Mainframe, modelo 214-ZR1, e de suas atualizagdes pela fabricante, com no minimo').
clause_of('c085_2020_main_00144','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',144,'CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','Mainframe, modelo 214-ZR1, e de suas atualizagdes pela fabricante, com no minimo').
contract_source_location('doc_ocs_085_2020',144,pages([10])).
contract_provenance('c085_2020_main_00144','doc_ocs_085_2020',paragraphs([144])).
contract_provenance_page('c085_2020_main_00144','doc_ocs_085_2020',pages([10])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00145','CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','de seis meses de antecedéncia.').
clause_of('c085_2020_main_00145','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',145,'CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','de seis meses de antecedéncia.').
contract_source_location('doc_ocs_085_2020',145,pages([10])).
contract_provenance('c085_2020_main_00145','doc_ocs_085_2020',paragraphs([145])).
contract_provenance_page('c085_2020_main_00145','doc_ocs_085_2020',pages([10])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00146','CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','garantir que o objeto do Contrato nao infringe quaisquer direitos autorais, patentes ou').
clause_of('c085_2020_main_00146','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',146,'CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','garantir que o objeto do Contrato nao infringe quaisquer direitos autorais, patentes ou').
contract_source_location('doc_ocs_085_2020',146,pages([10])).
contract_provenance('c085_2020_main_00146','doc_ocs_085_2020',paragraphs([146])).
contract_provenance_page('c085_2020_main_00146','doc_ocs_085_2020',pages([10])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00147','CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','registros, inclusive marcas, know-how ou trade-secrets, sendo responsavel pelos').
clause_of('c085_2020_main_00147','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',147,'CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','registros, inclusive marcas, know-how ou trade-secrets, sendo responsavel pelos').
contract_source_location('doc_ocs_085_2020',147,pages([10])).
contract_provenance('c085_2020_main_00147','doc_ocs_085_2020',paragraphs([147])).
contract_provenance_page('c085_2020_main_00147','doc_ocs_085_2020',pages([10])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00148','CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','prejuizos, inclusive honordrios de advogado, custas e despesas decorrentes de').
clause_of('c085_2020_main_00148','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',148,'CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','prejuizos, inclusive honordrios de advogado, custas e despesas decorrentes de').
contract_source_location('doc_ocs_085_2020',148,pages([10])).
contract_provenance('c085_2020_main_00148','doc_ocs_085_2020',paragraphs([148])).
contract_provenance_page('c085_2020_main_00148','doc_ocs_085_2020',pages([10])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00149','CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES,').
clause_of('c085_2020_main_00149','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',149,'CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES,').
contract_source_location('doc_ocs_085_2020',149,pages([10])).
contract_provenance('c085_2020_main_00149','doc_ocs_085_2020',paragraphs([149])).
contract_provenance_page('c085_2020_main_00149','doc_ocs_085_2020',pages([10])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00150','CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','por acusacdo da espécie, podendo a CONTRATADA ser instada a intervir no').
clause_of('c085_2020_main_00150','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',150,'CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','por acusacdo da espécie, podendo a CONTRATADA ser instada a intervir no').
contract_source_location('doc_ocs_085_2020',150,pages([10])).
contract_provenance('c085_2020_main_00150','doc_ocs_085_2020',paragraphs([150])).
contract_provenance_page('c085_2020_main_00150','doc_ocs_085_2020',pages([10])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00151','CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','processo').
clause_of('c085_2020_main_00151','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',151,'CLAUSULA DECIMA PRIMEIRA — OBRIGAGOES DA CONTRATADA','processo').
contract_source_location('doc_ocs_085_2020',151,pages([10])).
contract_provenance('c085_2020_main_00151','doc_ocs_085_2020',paragraphs([151])).
contract_provenance_page('c085_2020_main_00151','doc_ocs_085_2020',pages([10])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00152','CLAUSULA DECIMA SEGUNDA — CONDUTA ETICA DA CONTRATADA E DO BNDES','A CONTRATADA e o BNDES comprometem-se a manter a integridade nas relagées publico-').
clause_of('c085_2020_main_00152','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',152,'CLAUSULA DECIMA SEGUNDA — CONDUTA ETICA DA CONTRATADA E DO BNDES','A CONTRATADA e o BNDES comprometem-se a manter a integridade nas relagées publico-').
contract_source_location('doc_ocs_085_2020',152,pages([10])).
contract_provenance('c085_2020_main_00152','doc_ocs_085_2020',paragraphs([152])).
contract_provenance_page('c085_2020_main_00152','doc_ocs_085_2020',pages([10])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00153','CLAUSULA DECIMA SEGUNDA — CONDUTA ETICA DA CONTRATADA E DO BNDES','privadas,').
clause_of('c085_2020_main_00153','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',153,'CLAUSULA DECIMA SEGUNDA — CONDUTA ETICA DA CONTRATADA E DO BNDES','privadas,').
contract_source_location('doc_ocs_085_2020',153,pages([10])).
contract_provenance('c085_2020_main_00153','doc_ocs_085_2020',paragraphs([153])).
contract_provenance_page('c085_2020_main_00153','doc_ocs_085_2020',pages([10])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00154','CLAUSULA DECIMA SEGUNDA — CONDUTA ETICA DA CONTRATADA E DO BNDES','agindo de boa-fé e de acordo com os principios da moralidade administrativa e da').
clause_of('c085_2020_main_00154','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',154,'CLAUSULA DECIMA SEGUNDA — CONDUTA ETICA DA CONTRATADA E DO BNDES','agindo de boa-fé e de acordo com os principios da moralidade administrativa e da').
contract_source_location('doc_ocs_085_2020',154,pages([10])).
contract_provenance('c085_2020_main_00154','doc_ocs_085_2020',paragraphs([154])).
contract_provenance_page('c085_2020_main_00154','doc_ocs_085_2020',pages([10])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00155','CLAUSULA DECIMA SEGUNDA — CONDUTA ETICA DA CONTRATADA E DO BNDES','impessoalidade, além de pautar sua conduta em preceitos éticos e, em especial, na sua responsabilidade socioambiental.').
clause_of('c085_2020_main_00155','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',155,'CLAUSULA DECIMA SEGUNDA — CONDUTA ETICA DA CONTRATADA E DO BNDES','impessoalidade, além de pautar sua conduta em preceitos éticos e, em especial, na sua responsabilidade socioambiental.').
contract_source_location('doc_ocs_085_2020',155,pages([10])).
contract_provenance('c085_2020_main_00155','doc_ocs_085_2020',paragraphs([155])).
contract_provenance_page('c085_2020_main_00155','doc_ocs_085_2020',pages([10])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00156','CLAUSULA DECIMA SEGUNDA — CONDUTA ETICA DA CONTRATADA E DO BNDES','Paragrafo Primeiro Em atendimento ao disposto no caput desta Clausula, a CONTRATADA obriga-se, inclusive, a:').
clause_of('c085_2020_main_00156','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',156,'CLAUSULA DECIMA SEGUNDA — CONDUTA ETICA DA CONTRATADA E DO BNDES','Paragrafo Primeiro Em atendimento ao disposto no caput desta Clausula, a CONTRATADA obriga-se, inclusive, a:').
contract_source_location('doc_ocs_085_2020',156,pages([10])).
contract_provenance('c085_2020_main_00156','doc_ocs_085_2020',paragraphs([156])).
contract_provenance_page('c085_2020_main_00156','doc_ocs_085_2020',pages([10])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00157','CLAUSULA DECIMA SEGUNDA — CONDUTA ETICA DA CONTRATADA E DO BNDES','nao oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniaria ou de outra natureza, consistente em fraude, ato de corrupg&o ou qualquer outra violagado de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregadas, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazé-lo;').
clause_of('c085_2020_main_00157','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',157,'CLAUSULA DECIMA SEGUNDA — CONDUTA ETICA DA CONTRATADA E DO BNDES','nao oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniaria ou de outra natureza, consistente em fraude, ato de corrupg&o ou qualquer outra violagado de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregadas, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazé-lo;').
contract_source_location('doc_ocs_085_2020',157,pages([10])).
contract_provenance('c085_2020_main_00157','doc_ocs_085_2020',paragraphs([157])).
contract_provenance_page('c085_2020_main_00157','doc_ocs_085_2020',pages([10])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00158','CLAUSULA DECIMA SEGUNDA — CONDUTA ETICA DA CONTRATADA E DO BNDES','impedir o favorecimento ou a participagao de empregado ou dirigente do Sistema').
clause_of('c085_2020_main_00158','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',158,'CLAUSULA DECIMA SEGUNDA — CONDUTA ETICA DA CONTRATADA E DO BNDES','impedir o favorecimento ou a participagao de empregado ou dirigente do Sistema').
contract_source_location('doc_ocs_085_2020',158,pages([10])).
contract_provenance('c085_2020_main_00158','doc_ocs_085_2020',paragraphs([158])).
contract_provenance_page('c085_2020_main_00158','doc_ocs_085_2020',pages([10])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00159','CLAUSULA DECIMA SEGUNDA — CONDUTA ETICA DA CONTRATADA E DO BNDES','10N7').
clause_of('c085_2020_main_00159','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',159,'CLAUSULA DECIMA SEGUNDA — CONDUTA ETICA DA CONTRATADA E DO BNDES','10N7').
contract_source_location('doc_ocs_085_2020',159,pages([10])).
contract_provenance('c085_2020_main_00159','doc_ocs_085_2020',paragraphs([159])).
contract_provenance_page('c085_2020_main_00159','doc_ocs_085_2020',pages([10])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00160','CLAUSULA DECIMA SEGUNDA — CONDUTA ETICA DA CONTRATADA E DO BNDES','Contrato OCS n? 085/2020 @) BNDES').
clause_of('c085_2020_main_00160','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',160,'CLAUSULA DECIMA SEGUNDA — CONDUTA ETICA DA CONTRATADA E DO BNDES','Contrato OCS n? 085/2020 @) BNDES').
contract_source_location('doc_ocs_085_2020',160,pages([10])).
contract_provenance('c085_2020_main_00160','doc_ocs_085_2020',paragraphs([160])).
contract_provenance_page('c085_2020_main_00160','doc_ocs_085_2020',pages([10])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00161','CLAUSULA DECIMA SEGUNDA — CONDUTA ETICA DA CONTRATADA E DO BNDES','Contratada').
clause_of('c085_2020_main_00161','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',161,'CLAUSULA DECIMA SEGUNDA — CONDUTA ETICA DA CONTRATADA E DO BNDES','Contratada').
contract_source_location('doc_ocs_085_2020',161,pages([10])).
contract_provenance('c085_2020_main_00161','doc_ocs_085_2020',paragraphs([161])).
contract_provenance_page('c085_2020_main_00161','doc_ocs_085_2020',pages([10])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00162','CLAUSULA DECIMA SEGUNDA — CONDUTA ETICA DA CONTRATADA E DO BNDES','IBM BRASIL — INDUSTRIA, MAQUINAS E SERVIGOS LTDA Ana Paula Soeiro de Britto Advogada - OAB/RJ 137.559 AJ/ULIC/GLIC3').
clause_of('c085_2020_main_00162','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',162,'CLAUSULA DECIMA SEGUNDA — CONDUTA ETICA DA CONTRATADA E DO BNDES','IBM BRASIL — INDUSTRIA, MAQUINAS E SERVIGOS LTDA Ana Paula Soeiro de Britto Advogada - OAB/RJ 137.559 AJ/ULIC/GLIC3').
contract_source_location('doc_ocs_085_2020',162,pages([10])).
contract_provenance('c085_2020_main_00162','doc_ocs_085_2020',paragraphs([162])).
contract_provenance_page('c085_2020_main_00162','doc_ocs_085_2020',pages([10])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00163','CLAUSULA DECIMA SEGUNDA — CONDUTA ETICA DA CONTRATADA E DO BNDES','—').
clause_of('c085_2020_main_00163','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',163,'CLAUSULA DECIMA SEGUNDA — CONDUTA ETICA DA CONTRATADA E DO BNDES','—').
contract_source_location('doc_ocs_085_2020',163,pages([10])).
contract_provenance('c085_2020_main_00163','doc_ocs_085_2020',paragraphs([163])).
contract_provenance_page('c085_2020_main_00163','doc_ocs_085_2020',pages([10])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00164','CLAUSULA DECIMA SEGUNDA — CONDUTA ETICA DA CONTRATADA E DO BNDES','BIBNDES sswca ate').
clause_of('c085_2020_main_00164','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',164,'CLAUSULA DECIMA SEGUNDA — CONDUTA ETICA DA CONTRATADA E DO BNDES','BIBNDES sswca ate').
contract_source_location('doc_ocs_085_2020',164,pages([11])).
contract_provenance('c085_2020_main_00164','doc_ocs_085_2020',paragraphs([164])).
contract_provenance_page('c085_2020_main_00164','doc_ocs_085_2020',pages([11])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00165','CLAUSULA DECIMA SEGUNDA — CONDUTA ETICA DA CONTRATADA E DO BNDES','BNDES (BNDES e suas subsididrias) na execugdo do objeto do presente Contrato;').
clause_of('c085_2020_main_00165','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',165,'CLAUSULA DECIMA SEGUNDA — CONDUTA ETICA DA CONTRATADA E DO BNDES','BNDES (BNDES e suas subsididrias) na execugdo do objeto do presente Contrato;').
contract_source_location('doc_ocs_085_2020',165,pages([11])).
contract_provenance('c085_2020_main_00165','doc_ocs_085_2020',paragraphs([165])).
contract_provenance_page('c085_2020_main_00165','doc_ocs_085_2020',pages([11])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00166','CLAUSULA DECIMA SEGUNDA — CONDUTA ETICA DA CONTRATADA E DO BNDES','lll. providenciar para que néo sejam alocados, na execugao dos servigos, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar 0 cénjuge, 0 companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
clause_of('c085_2020_main_00166','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',166,'CLAUSULA DECIMA SEGUNDA — CONDUTA ETICA DA CONTRATADA E DO BNDES','lll. providenciar para que néo sejam alocados, na execugao dos servigos, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar 0 cénjuge, 0 companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
contract_source_location('doc_ocs_085_2020',166,pages([11])).
contract_provenance('c085_2020_main_00166','doc_ocs_085_2020',paragraphs([166])).
contract_provenance_page('c085_2020_main_00166','doc_ocs_085_2020',pages([11])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00167','CLAUSULA DECIMA SEGUNDA — CONDUTA ETICA DA CONTRATADA E DO BNDES','IV. observar 0 Codigo de Etica do Sistema BNDES vigente ao tempo da contratacao, bem como a Politica de Canduta e Integridade no ambito das licitagdes e contratos administrativos e a Politica Corporativa Anticorrupgao do Sistema BNDES, assegurando-se de que seus representantes, administradores ¢ todos os profissionais envolvidos na execugao do objeto pautem seu comportamento e sua atuagao pelos principios neles constantes; e').
clause_of('c085_2020_main_00167','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',167,'CLAUSULA DECIMA SEGUNDA — CONDUTA ETICA DA CONTRATADA E DO BNDES','IV. observar 0 Codigo de Etica do Sistema BNDES vigente ao tempo da contratacao, bem como a Politica de Canduta e Integridade no ambito das licitagdes e contratos administrativos e a Politica Corporativa Anticorrupgao do Sistema BNDES, assegurando-se de que seus representantes, administradores ¢ todos os profissionais envolvidos na execugao do objeto pautem seu comportamento e sua atuagao pelos principios neles constantes; e').
contract_source_location('doc_ocs_085_2020',167,pages([11])).
contract_provenance('c085_2020_main_00167','doc_ocs_085_2020',paragraphs([167])).
contract_provenance_page('c085_2020_main_00167','doc_ocs_085_2020',pages([11])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00168','CLAUSULA DECIMA SEGUNDA — CONDUTA ETICA DA CONTRATADA E DO BNDES','V. adotar, na execugdo dos servigos, boas praticas de sustentabilidade ambiental, de otimizagao de recursos, de redugao de desperdicios e de reducdo da poluigao.').
clause_of('c085_2020_main_00168','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',168,'CLAUSULA DECIMA SEGUNDA — CONDUTA ETICA DA CONTRATADA E DO BNDES','V. adotar, na execugdo dos servigos, boas praticas de sustentabilidade ambiental, de otimizagao de recursos, de redugao de desperdicios e de reducdo da poluigao.').
contract_source_location('doc_ocs_085_2020',168,pages([11])).
contract_provenance('c085_2020_main_00168','doc_ocs_085_2020',paragraphs([168])).
contract_provenance_page('c085_2020_main_00168','doc_ocs_085_2020',pages([11])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00169','CLAUSULA DECIMA SEGUNDA — CONDUTA ETICA DA CONTRATADA E DO BNDES','Pardgrafo Segundo').
clause_of('c085_2020_main_00169','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',169,'CLAUSULA DECIMA SEGUNDA — CONDUTA ETICA DA CONTRATADA E DO BNDES','Pardgrafo Segundo').
contract_source_location('doc_ocs_085_2020',169,pages([11])).
contract_provenance('c085_2020_main_00169','doc_ocs_085_2020',paragraphs([169])).
contract_provenance_page('c085_2020_main_00169','doc_ocs_085_2020',pages([11])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00170','CLAUSULA DECIMA SEGUNDA — CONDUTA ETICA DA CONTRATADA E DO BNDES','O BNDES recomenda, 4 CONTRATADA, considerar em suas praticas de gestao a implantagao de programa de integridade estruturado, voltado a prevengdo, deteccdo e remediagéo da ocorréncia de fraudes e atos de corrupgao.').
clause_of('c085_2020_main_00170','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',170,'CLAUSULA DECIMA SEGUNDA — CONDUTA ETICA DA CONTRATADA E DO BNDES','O BNDES recomenda, 4 CONTRATADA, considerar em suas praticas de gestao a implantagao de programa de integridade estruturado, voltado a prevengdo, deteccdo e remediagéo da ocorréncia de fraudes e atos de corrupgao.').
contract_source_location('doc_ocs_085_2020',170,pages([11])).
contract_provenance('c085_2020_main_00170','doc_ocs_085_2020',paragraphs([170])).
contract_provenance_page('c085_2020_main_00170','doc_ocs_085_2020',pages([11])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00171','CLAUSULA DECIMA SEGUNDA — CONDUTA ETICA DA CONTRATADA E DO BNDES','Pardgrafo Terceiro').
clause_of('c085_2020_main_00171','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',171,'CLAUSULA DECIMA SEGUNDA — CONDUTA ETICA DA CONTRATADA E DO BNDES','Pardgrafo Terceiro').
contract_source_location('doc_ocs_085_2020',171,pages([11])).
contract_provenance('c085_2020_main_00171','doc_ocs_085_2020',paragraphs([171])).
contract_provenance_page('c085_2020_main_00171','doc_ocs_085_2020',pages([11])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00172','CLAUSULA DECIMA SEGUNDA — CONDUTA ETICA DA CONTRATADA E DO BNDES','Verificada uma das situagdes mencionadas nos incisos tl e Ill do Paragrafo Primeiro desta Cldusula, compete 4 CONTRATADA afastar imeciatamente da execugao do Contrato os agentes que impliquem a acorréncia dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuizo de apuragdo de sua responsabilidade, caso tenha agido de ma-ié.').
clause_of('c085_2020_main_00172','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',172,'CLAUSULA DECIMA SEGUNDA — CONDUTA ETICA DA CONTRATADA E DO BNDES','Verificada uma das situagdes mencionadas nos incisos tl e Ill do Paragrafo Primeiro desta Cldusula, compete 4 CONTRATADA afastar imeciatamente da execugao do Contrato os agentes que impliquem a acorréncia dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuizo de apuragdo de sua responsabilidade, caso tenha agido de ma-ié.').
contract_source_location('doc_ocs_085_2020',172,pages([11])).
contract_provenance('c085_2020_main_00172','doc_ocs_085_2020',paragraphs([172])).
contract_provenance_page('c085_2020_main_00172','doc_ocs_085_2020',pages([11])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00173','CLAUSULA DECIMA SEGUNDA — CONDUTA ETICA DA CONTRATADA E DO BNDES','Pardgrafo Quarto').
clause_of('c085_2020_main_00173','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',173,'CLAUSULA DECIMA SEGUNDA — CONDUTA ETICA DA CONTRATADA E DO BNDES','Pardgrafo Quarto').
contract_source_location('doc_ocs_085_2020',173,pages([11])).
contract_provenance('c085_2020_main_00173','doc_ocs_085_2020',paragraphs([173])).
contract_provenance_page('c085_2020_main_00173','doc_ocs_085_2020',pages([11])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00174','CLAUSULA DECIMA SEGUNDA — CONDUTA ETICA DA CONTRATADA E DO BNDES','A CONTRATADA declara ter conhecimento do Cédigo de Etica do Sistema BNDES, bem como da Politica de Conduta ¢ Integridade no ambito das licitagdes e contratos administrativos e da Politica Corporativa Anticorrupgao do Sistema BNDES, que poderao ser consultados por intermédio do sitio eletrénico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
clause_of('c085_2020_main_00174','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',174,'CLAUSULA DECIMA SEGUNDA — CONDUTA ETICA DA CONTRATADA E DO BNDES','A CONTRATADA declara ter conhecimento do Cédigo de Etica do Sistema BNDES, bem como da Politica de Conduta ¢ Integridade no ambito das licitagdes e contratos administrativos e da Politica Corporativa Anticorrupgao do Sistema BNDES, que poderao ser consultados por intermédio do sitio eletrénico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
contract_source_location('doc_ocs_085_2020',174,pages([11])).
contract_provenance('c085_2020_main_00174','doc_ocs_085_2020',paragraphs([174])).
contract_provenance_page('c085_2020_main_00174','doc_ocs_085_2020',pages([11])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00175','CLAUSULA DECIMA SEGUNDA — CONDUTA ETICA DA CONTRATADA E DO BNDES','Paragrafo Quinto').
clause_of('c085_2020_main_00175','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',175,'CLAUSULA DECIMA SEGUNDA — CONDUTA ETICA DA CONTRATADA E DO BNDES','Paragrafo Quinto').
contract_source_location('doc_ocs_085_2020',175,pages([11])).
contract_provenance('c085_2020_main_00175','doc_ocs_085_2020',paragraphs([175])).
contract_provenance_page('c085_2020_main_00175','doc_ocs_085_2020',pages([11])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00176','CLAUSULA DECIMA SEGUNDA — CONDUTA ETICA DA CONTRATADA E DO BNDES','Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislagao vigente podem ser denunciados & Ouvidoria por qualquer cidadéo através dos seguintes canais: pagina na internet (www.bndes.gov.br/ouvidoria), correio (Caixa Postal 45054, CEP 20031-120, Rio de Janeiro ~ RU); e telefone (0800 702 6307)').
clause_of('c085_2020_main_00176','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',176,'CLAUSULA DECIMA SEGUNDA — CONDUTA ETICA DA CONTRATADA E DO BNDES','Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislagao vigente podem ser denunciados & Ouvidoria por qualquer cidadéo através dos seguintes canais: pagina na internet (www.bndes.gov.br/ouvidoria), correio (Caixa Postal 45054, CEP 20031-120, Rio de Janeiro ~ RU); e telefone (0800 702 6307)').
contract_source_location('doc_ocs_085_2020',176,pages([11])).
contract_provenance('c085_2020_main_00176','doc_ocs_085_2020',paragraphs([176])).
contract_provenance_page('c085_2020_main_00176','doc_ocs_085_2020',pages([11])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00177','CLAUSULA DECIMA SEGUNDA — CONDUTA ETICA DA CONTRATADA E DO BNDES','ontrato Contratada: IBM BRASIL - INDUSTRIA, MAQUINAS & SERVIGOS LTDA Ana Paula So€iro de Britto Advogada - OAB/RJ 137.559 AJAULIC/GLIC3').
clause_of('c085_2020_main_00177','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',177,'CLAUSULA DECIMA SEGUNDA — CONDUTA ETICA DA CONTRATADA E DO BNDES','ontrato Contratada: IBM BRASIL - INDUSTRIA, MAQUINAS & SERVIGOS LTDA Ana Paula So€iro de Britto Advogada - OAB/RJ 137.559 AJAULIC/GLIC3').
contract_source_location('doc_ocs_085_2020',177,pages([11])).
contract_provenance('c085_2020_main_00177','doc_ocs_085_2020',paragraphs([177])).
contract_provenance_page('c085_2020_main_00177','doc_ocs_085_2020',pages([11])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00178','CLAUSULA DECIMA SEGUNDA — CONDUTA ETICA DA CONTRATADA E DO BNDES','“pa').
clause_of('c085_2020_main_00178','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',178,'CLAUSULA DECIMA SEGUNDA — CONDUTA ETICA DA CONTRATADA E DO BNDES','“pa').
contract_source_location('doc_ocs_085_2020',178,pages([11])).
contract_provenance('c085_2020_main_00178','doc_ocs_085_2020',paragraphs([178])).
contract_provenance_page('c085_2020_main_00178','doc_ocs_085_2020',pages([11])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00179','CLAUSULA DECIMA SEGUNDA — CONDUTA ETICA DA CONTRATADA E DO BNDES','4) Classificagao do documento: ostensivo. ®. BNDE: Unidade gestora’ AJ1/ULIC').
clause_of('c085_2020_main_00179','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',179,'CLAUSULA DECIMA SEGUNDA — CONDUTA ETICA DA CONTRATADA E DO BNDES','4) Classificagao do documento: ostensivo. ®. BNDE: Unidade gestora’ AJ1/ULIC').
contract_source_location('doc_ocs_085_2020',179,pages([12])).
contract_provenance('c085_2020_main_00179','doc_ocs_085_2020',paragraphs([179])).
contract_provenance_page('c085_2020_main_00179','doc_ocs_085_2020',pages([12])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00180','CLAUSULA DECIMA TERCEIRA - SIGILO DAS INFORMACOES','Caso 0 CONTRATADO venha a ter acesso a dados, materiais, documentos é informagdes de natureza sigilosa, direta ou indiretamente, em decorréncia da execugao do objete contratual, devera manter o sigilo dos mesmos, bem como arientar os profissionais envolvidos a cumprir esta obrigacdo, respeitando-se as diretrizes e normas da Politica Corporativa de Seguranga da Informagado do BNDES.').
clause_of('c085_2020_main_00180','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',180,'CLAUSULA DECIMA TERCEIRA - SIGILO DAS INFORMACOES','Caso 0 CONTRATADO venha a ter acesso a dados, materiais, documentos é informagdes de natureza sigilosa, direta ou indiretamente, em decorréncia da execugao do objete contratual, devera manter o sigilo dos mesmos, bem como arientar os profissionais envolvidos a cumprir esta obrigacdo, respeitando-se as diretrizes e normas da Politica Corporativa de Seguranga da Informagado do BNDES.').
contract_source_location('doc_ocs_085_2020',180,pages([12])).
contract_provenance('c085_2020_main_00180','doc_ocs_085_2020',paragraphs([180])).
contract_provenance_page('c085_2020_main_00180','doc_ocs_085_2020',pages([12])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00181','CLAUSULA DECIMA TERCEIRA - SIGILO DAS INFORMACOES','Paragrafo Unico').
clause_of('c085_2020_main_00181','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',181,'CLAUSULA DECIMA TERCEIRA - SIGILO DAS INFORMACOES','Paragrafo Unico').
contract_source_location('doc_ocs_085_2020',181,pages([12])).
contract_provenance('c085_2020_main_00181','doc_ocs_085_2020',paragraphs([181])).
contract_provenance_page('c085_2020_main_00181','doc_ocs_085_2020',pages([12])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00182','CLAUSULA DECIMA TERCEIRA - SIGILO DAS INFORMACOES','Assim que solicitado pelo Gestor do Contrato, o CONTRATADO devera providenciar a assinatura, por seu representante legal e pelos profissionais que tiverem acesso a informagées sigilosas, dos Termos de Confidencialidade a serem disponibilizados pelo BNDES.').
clause_of('c085_2020_main_00182','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',182,'CLAUSULA DECIMA TERCEIRA - SIGILO DAS INFORMACOES','Assim que solicitado pelo Gestor do Contrato, o CONTRATADO devera providenciar a assinatura, por seu representante legal e pelos profissionais que tiverem acesso a informagées sigilosas, dos Termos de Confidencialidade a serem disponibilizados pelo BNDES.').
contract_source_location('doc_ocs_085_2020',182,pages([12])).
contract_provenance('c085_2020_main_00182','doc_ocs_085_2020',paragraphs([182])).
contract_provenance_page('c085_2020_main_00182','doc_ocs_085_2020',pages([12])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00183','CLAUSULA DECIMA QUARTA - OBRIGAGOES DO BNDES','Além de outras obrigagdes estipuladas neste Instrumento, em seus anexos ou nas leis, vigentes, particularmente na Lei n° 13.303/2016, ou que entrarem em vigor, constituem obrigagSes do BNDES:').
clause_of('c085_2020_main_00183','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',183,'CLAUSULA DECIMA QUARTA - OBRIGAGOES DO BNDES','Além de outras obrigagdes estipuladas neste Instrumento, em seus anexos ou nas leis, vigentes, particularmente na Lei n° 13.303/2016, ou que entrarem em vigor, constituem obrigagSes do BNDES:').
contract_source_location('doc_ocs_085_2020',183,pages([12])).
contract_provenance('c085_2020_main_00183','doc_ocs_085_2020',paragraphs([183])).
contract_provenance_page('c085_2020_main_00183','doc_ocs_085_2020',pages([12])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00184','CLAUSULA DECIMA QUARTA - OBRIGAGOES DO BNDES','|. realizar os pagamentos devidos 4 CONTRATADA, nas condi¢des estabelecidas neste Contrato;').
clause_of('c085_2020_main_00184','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',184,'CLAUSULA DECIMA QUARTA - OBRIGAGOES DO BNDES','|. realizar os pagamentos devidos 4 CONTRATADA, nas condi¢des estabelecidas neste Contrato;').
contract_source_location('doc_ocs_085_2020',184,pages([12])).
contract_provenance('c085_2020_main_00184','doc_ocs_085_2020',paragraphs([184])).
contract_provenance_page('c085_2020_main_00184','doc_ocs_085_2020',pages([12])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00185','CLAUSULA DECIMA QUARTA - OBRIGAGOES DO BNDES','ll. designar, como Gestor do Contrato, Felipe Curty do Rego Pinto, que atualmente exerce a fungdo de coordenador de servigos da ATI/DESET/GPRO, a quem cabera 0 acompanhamento, a fiscalizagao e a avaliagao da execugao do servigo, bem como a liguidagao da despesa e o atestado de cumprimento das obrigagdes assumidas;').
clause_of('c085_2020_main_00185','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',185,'CLAUSULA DECIMA QUARTA - OBRIGAGOES DO BNDES','ll. designar, como Gestor do Contrato, Felipe Curty do Rego Pinto, que atualmente exerce a fungdo de coordenador de servigos da ATI/DESET/GPRO, a quem cabera 0 acompanhamento, a fiscalizagao e a avaliagao da execugao do servigo, bem como a liguidagao da despesa e o atestado de cumprimento das obrigagdes assumidas;').
contract_source_location('doc_ocs_085_2020',185,pages([12])).
contract_provenance('c085_2020_main_00185','doc_ocs_085_2020',paragraphs([185])).
contract_provenance_page('c085_2020_main_00185','doc_ocs_085_2020',pages([12])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00186','CLAUSULA DECIMA QUARTA - OBRIGAGOES DO BNDES','lll. designar como Fiscal do Contrato, Sergio Oddone, analista de sistemas da ATWDESET/GPRO, que auxiliara o Gestor do Contrato no acompanhamento, na tiscalizagdo e na avatiagado da execugao do objeto;').
clause_of('c085_2020_main_00186','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',186,'CLAUSULA DECIMA QUARTA - OBRIGAGOES DO BNDES','lll. designar como Fiscal do Contrato, Sergio Oddone, analista de sistemas da ATWDESET/GPRO, que auxiliara o Gestor do Contrato no acompanhamento, na tiscalizagdo e na avatiagado da execugao do objeto;').
contract_source_location('doc_ocs_085_2020',186,pages([12])).
contract_provenance('c085_2020_main_00186','doc_ocs_085_2020',paragraphs([186])).
contract_provenance_page('c085_2020_main_00186','doc_ocs_085_2020',pages([12])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00187','CLAUSULA DECIMA QUARTA - OBRIGAGOES DO BNDES','lV. alterar, quando conveniente, o Gestor do Contrato efou o seu substituto, por outro profissional, mediante comunicagao escrita a CONTRATADA;').
clause_of('c085_2020_main_00187','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',187,'CLAUSULA DECIMA QUARTA - OBRIGAGOES DO BNDES','lV. alterar, quando conveniente, o Gestor do Contrato efou o seu substituto, por outro profissional, mediante comunicagao escrita a CONTRATADA;').
contract_source_location('doc_ocs_085_2020',187,pages([12])).
contract_provenance('c085_2020_main_00187','doc_ocs_085_2020',paragraphs([187])).
contract_provenance_page('c085_2020_main_00187','doc_ocs_085_2020',pages([12])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00188','CLAUSULA DECIMA QUARTA - OBRIGAGOES DO BNDES','Vv. fornecer 4 CONTRATADA, quando solicitado ao Gestor do Contrato, cépia do Cadigo de Etica do Sistema BNDES, da Polltica de Conduta e Integridade no ambito das licitagées e contratos administrativos, da Politica Corporativa Anticorrupgao do Sistema BNDES e da Politica Corporativa de Sequranga da Informacgao do BNDES;').
clause_of('c085_2020_main_00188','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',188,'CLAUSULA DECIMA QUARTA - OBRIGAGOES DO BNDES','Vv. fornecer 4 CONTRATADA, quando solicitado ao Gestor do Contrato, cépia do Cadigo de Etica do Sistema BNDES, da Polltica de Conduta e Integridade no ambito das licitagées e contratos administrativos, da Politica Corporativa Anticorrupgao do Sistema BNDES e da Politica Corporativa de Sequranga da Informacgao do BNDES;').
contract_source_location('doc_ocs_085_2020',188,pages([12])).
contract_provenance('c085_2020_main_00188','doc_ocs_085_2020',paragraphs([188])).
contract_provenance_page('c085_2020_main_00188','doc_ocs_085_2020',pages([12])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00189','CLAUSULA DECIMA QUARTA - OBRIGAGOES DO BNDES','VI. enviar A CONTRATADA, no inicio de cada més, o relatério de sub-capacidade do Mainframe em uso como principal;').
clause_of('c085_2020_main_00189','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',189,'CLAUSULA DECIMA QUARTA - OBRIGAGOES DO BNDES','VI. enviar A CONTRATADA, no inicio de cada més, o relatério de sub-capacidade do Mainframe em uso como principal;').
contract_source_location('doc_ocs_085_2020',189,pages([12])).
contract_provenance('c085_2020_main_00189','doc_ocs_085_2020',paragraphs([189])).
contract_provenance_page('c085_2020_main_00189','doc_ocs_085_2020',pages([12])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00190','CLAUSULA DECIMA QUARTA - OBRIGAGOES DO BNDES','VIL. colocar & disposigao da CONTRATADA todas as informagdes necessarias a perfeita execucao do servigo objeto deste Contrato, e').
clause_of('c085_2020_main_00190','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',190,'CLAUSULA DECIMA QUARTA - OBRIGAGOES DO BNDES','VIL. colocar & disposigao da CONTRATADA todas as informagdes necessarias a perfeita execucao do servigo objeto deste Contrato, e').
contract_source_location('doc_ocs_085_2020',190,pages([12])).
contract_provenance('c085_2020_main_00190','doc_ocs_085_2020',paragraphs([190])).
contract_provenance_page('c085_2020_main_00190','doc_ocs_085_2020',pages([12])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00191','CLAUSULA DECIMA QUARTA - OBRIGAGOES DO BNDES','VHL. comunicar 4a CONTRATADA, por escrito:').
clause_of('c085_2020_main_00191','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',191,'CLAUSULA DECIMA QUARTA - OBRIGAGOES DO BNDES','VHL. comunicar 4a CONTRATADA, por escrito:').
contract_source_location('doc_ocs_085_2020',191,pages([12])).
contract_provenance('c085_2020_main_00191','doc_ocs_085_2020',paragraphs([191])).
contract_provenance_page('c085_2020_main_00191','doc_ocs_085_2020',pages([12])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00192','CLAUSULA DECIMA QUARTA - OBRIGAGOES DO BNDES','a) quaisquer instrugses ou procedimentos sobre assuntos relacionados ao Contrato;').
clause_of('c085_2020_main_00192','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',192,'CLAUSULA DECIMA QUARTA - OBRIGAGOES DO BNDES','a) quaisquer instrugses ou procedimentos sobre assuntos relacionados ao Contrato;').
contract_source_location('doc_ocs_085_2020',192,pages([12])).
contract_provenance('c085_2020_main_00192','doc_ocs_085_2020',paragraphs([192])).
contract_provenance_page('c085_2020_main_00192','doc_ocs_085_2020',pages([12])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00193','CLAUSULA DECIMA QUARTA - OBRIGAGOES DO BNDES','fantrato nr Contratada: IBM BRASIL —INDUSTRIA, MAQUINAS E SERVICOS LTDA. Ana Paula Soetro de Britto Advogada - OAB/RUJ 137.559 AJ/JULIC/GLIC3').
clause_of('c085_2020_main_00193','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',193,'CLAUSULA DECIMA QUARTA - OBRIGAGOES DO BNDES','fantrato nr Contratada: IBM BRASIL —INDUSTRIA, MAQUINAS E SERVICOS LTDA. Ana Paula Soetro de Britto Advogada - OAB/RUJ 137.559 AJ/JULIC/GLIC3').
contract_source_location('doc_ocs_085_2020',193,pages([12])).
contract_provenance('c085_2020_main_00193','doc_ocs_085_2020',paragraphs([193])).
contract_provenance_page('c085_2020_main_00193','doc_ocs_085_2020',pages([12])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00194','CLAUSULA DECIMA QUARTA - OBRIGAGOES DO BNDES','@)BNDES Szsmesage').
clause_of('c085_2020_main_00194','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',194,'CLAUSULA DECIMA QUARTA - OBRIGAGOES DO BNDES','@)BNDES Szsmesage').
contract_source_location('doc_ocs_085_2020',194,pages([13])).
contract_provenance('c085_2020_main_00194','doc_ocs_085_2020',paragraphs([194])).
contract_provenance_page('c085_2020_main_00194','doc_ocs_085_2020',pages([13])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00195','CLAUSULA DECIMA QUARTA - OBRIGAGOES DO BNDES','b) a abertura de procedimento administrative para a apuragéo de condutas irregulares da CONTRATADA, concedendo-Ihe prazo para defesa; e ¢) aaplicagdo de eventual penalidade, nos termos deste Contrato.').
clause_of('c085_2020_main_00195','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',195,'CLAUSULA DECIMA QUARTA - OBRIGAGOES DO BNDES','b) a abertura de procedimento administrative para a apuragéo de condutas irregulares da CONTRATADA, concedendo-Ihe prazo para defesa; e ¢) aaplicagdo de eventual penalidade, nos termos deste Contrato.').
contract_source_location('doc_ocs_085_2020',195,pages([13])).
contract_provenance('c085_2020_main_00195','doc_ocs_085_2020',paragraphs([195])).
contract_provenance_page('c085_2020_main_00195','doc_ocs_085_2020',pages([13])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00196','CLAUSULA DECIMA QUINTA - CESSAO DE CONTRATO OU DE CREDITO, SUCESSAO','CONTRATUAL E SUBCONTRATACAO').
clause_of('c085_2020_main_00196','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',196,'CLAUSULA DECIMA QUINTA - CESSAO DE CONTRATO OU DE CREDITO, SUCESSAO','CONTRATUAL E SUBCONTRATACAO').
contract_source_location('doc_ocs_085_2020',196,pages([13])).
contract_provenance('c085_2020_main_00196','doc_ocs_085_2020',paragraphs([196])).
contract_provenance_page('c085_2020_main_00196','doc_ocs_085_2020',pages([13])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00197','CLAUSULA DECIMA QUINTA - CESSAO DE CONTRATO OU DE CREDITO, SUCESSAO','E vedada a cessdo deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissao, por parte da CONTRATADA, de qualquer titulo de crédito').
clause_of('c085_2020_main_00197','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',197,'CLAUSULA DECIMA QUINTA - CESSAO DE CONTRATO OU DE CREDITO, SUCESSAO','E vedada a cessdo deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissao, por parte da CONTRATADA, de qualquer titulo de crédito').
contract_source_location('doc_ocs_085_2020',197,pages([13])).
contract_provenance('c085_2020_main_00197','doc_ocs_085_2020',paragraphs([197])).
contract_provenance_page('c085_2020_main_00197','doc_ocs_085_2020',pages([13])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00198','CLAUSULA DECIMA QUINTA - CESSAO DE CONTRATO OU DE CREDITO, SUCESSAO','em raz4o do mesmo.').
clause_of('c085_2020_main_00198','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',198,'CLAUSULA DECIMA QUINTA - CESSAO DE CONTRATO OU DE CREDITO, SUCESSAO','em raz4o do mesmo.').
contract_source_location('doc_ocs_085_2020',198,pages([13])).
contract_provenance('c085_2020_main_00198','doc_ocs_085_2020',paragraphs([198])).
contract_provenance_page('c085_2020_main_00198','doc_ocs_085_2020',pages([13])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00199','CLAUSULA DECIMA QUINTA - CESSAO DE CONTRATO OU DE CREDITO, SUCESSAO','Paragrafo Primeiro E vedada a sucess4o contratual, salvo nas hipdteses em que a CONTRATADA realizar as operagdes societarias de fus4o, cis&o ou incorporagao, condicionada aos seguintes requisitos: |. aquiescéncia prévia do BNDES, que analisara eventuais riscos ou prejuizos decorrentes de tal alteragdo contratual; e').
clause_of('c085_2020_main_00199','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',199,'CLAUSULA DECIMA QUINTA - CESSAO DE CONTRATO OU DE CREDITO, SUCESSAO','Paragrafo Primeiro E vedada a sucess4o contratual, salvo nas hipdteses em que a CONTRATADA realizar as operagdes societarias de fus4o, cis&o ou incorporagao, condicionada aos seguintes requisitos: |. aquiescéncia prévia do BNDES, que analisara eventuais riscos ou prejuizos decorrentes de tal alteragdo contratual; e').
contract_source_location('doc_ocs_085_2020',199,pages([13])).
contract_provenance('c085_2020_main_00199','doc_ocs_085_2020',paragraphs([199])).
contract_provenance_page('c085_2020_main_00199','doc_ocs_085_2020',pages([13])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00200','CLAUSULA DECIMA QUINTA - CESSAO DE CONTRATO OU DE CREDITO, SUCESSAO','I. manutengao de todas as condigées contratuais e requisites de habilitagao originais, previstos no Projeto Basico.').
clause_of('c085_2020_main_00200','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',200,'CLAUSULA DECIMA QUINTA - CESSAO DE CONTRATO OU DE CREDITO, SUCESSAO','I. manutengao de todas as condigées contratuais e requisites de habilitagao originais, previstos no Projeto Basico.').
contract_source_location('doc_ocs_085_2020',200,pages([13])).
contract_provenance('c085_2020_main_00200','doc_ocs_085_2020',paragraphs([200])).
contract_provenance_page('c085_2020_main_00200','doc_ocs_085_2020',pages([13])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00201','CLAUSULA DECIMA QUINTA - CESSAO DE CONTRATO OU DE CREDITO, SUCESSAO','Paragrato Segundo').
clause_of('c085_2020_main_00201','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',201,'CLAUSULA DECIMA QUINTA - CESSAO DE CONTRATO OU DE CREDITO, SUCESSAO','Paragrato Segundo').
contract_source_location('doc_ocs_085_2020',201,pages([13])).
contract_provenance('c085_2020_main_00201','doc_ocs_085_2020',paragraphs([201])).
contract_provenance_page('c085_2020_main_00201','doc_ocs_085_2020',pages([13])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00202','CLAUSULA DECIMA QUINTA - CESSAO DE CONTRATO OU DE CREDITO, SUCESSAO','Caso ocorra a sucess4o contratual admitida no Paragrafo anterior, o sucessor assumiré integralmente a posigao do sucedido, passando a ser responsavel pela execugao do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
clause_of('c085_2020_main_00202','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',202,'CLAUSULA DECIMA QUINTA - CESSAO DE CONTRATO OU DE CREDITO, SUCESSAO','Caso ocorra a sucess4o contratual admitida no Paragrafo anterior, o sucessor assumiré integralmente a posigao do sucedido, passando a ser responsavel pela execugao do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
contract_source_location('doc_ocs_085_2020',202,pages([13])).
contract_provenance('c085_2020_main_00202','doc_ocs_085_2020',paragraphs([202])).
contract_provenance_page('c085_2020_main_00202','doc_ocs_085_2020',pages([13])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00203','CLAUSULA DECIMA QUINTA - CESSAO DE CONTRATO OU DE CREDITO, SUCESSAO','Paragrato Tercetro E vedada a subcontratacdo para a execugao do objeto deste Contrato.').
clause_of('c085_2020_main_00203','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',203,'CLAUSULA DECIMA QUINTA - CESSAO DE CONTRATO OU DE CREDITO, SUCESSAO','Paragrato Tercetro E vedada a subcontratacdo para a execugao do objeto deste Contrato.').
contract_source_location('doc_ocs_085_2020',203,pages([13])).
contract_provenance('c085_2020_main_00203','doc_ocs_085_2020',paragraphs([203])).
contract_provenance_page('c085_2020_main_00203','doc_ocs_085_2020',pages([13])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00204','CLAUSULA DECIMA SEXTA — PENALIDADES','Em caso de inexecucdo total ou parcial do Contrato, inclusive de descumprimento de exigéncia expressamente formulada pelo BNDES ou de inobservancia de qualquer obrigagao legal, bem como em casa de mora, sem motivo justificado, a CONTRATADA ficara sujeita as seguintes penalidades:').
clause_of('c085_2020_main_00204','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',204,'CLAUSULA DECIMA SEXTA — PENALIDADES','Em caso de inexecucdo total ou parcial do Contrato, inclusive de descumprimento de exigéncia expressamente formulada pelo BNDES ou de inobservancia de qualquer obrigagao legal, bem como em casa de mora, sem motivo justificado, a CONTRATADA ficara sujeita as seguintes penalidades:').
contract_source_location('doc_ocs_085_2020',204,pages([13])).
contract_provenance('c085_2020_main_00204','doc_ocs_085_2020',paragraphs([204])).
contract_provenance_page('c085_2020_main_00204','doc_ocs_085_2020',pages([13])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00205','CLAUSULA DECIMA SEXTA — PENALIDADES','|. adverténcia;').
clause_of('c085_2020_main_00205','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',205,'CLAUSULA DECIMA SEXTA — PENALIDADES','|. adverténcia;').
contract_source_location('doc_ocs_085_2020',205,pages([13])).
contract_provenance('c085_2020_main_00205','doc_ocs_085_2020',paragraphs([205])).
contract_provenance_page('c085_2020_main_00205','doc_ocs_085_2020',pages([13])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00206','CLAUSULA DECIMA SEXTA — PENALIDADES','ll. multa de até 10% (dez por cento), incidente sobre o valor global do Contrato, em virtude de qualquer descumprimento contratual, apurada de acordo com a gravidade da intragaa; e').
clause_of('c085_2020_main_00206','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',206,'CLAUSULA DECIMA SEXTA — PENALIDADES','ll. multa de até 10% (dez por cento), incidente sobre o valor global do Contrato, em virtude de qualquer descumprimento contratual, apurada de acordo com a gravidade da intragaa; e').
contract_source_location('doc_ocs_085_2020',206,pages([13])).
contract_provenance('c085_2020_main_00206','doc_ocs_085_2020',paragraphs([206])).
contract_provenance_page('c085_2020_main_00206','doc_ocs_085_2020',pages([13])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00207','CLAUSULA DECIMA SEXTA — PENALIDADES','lll. | suspens4o temporaria de participagao em licitagao e impedimento de contratar com o BNDES, por prazo nao superior a 2 (dois) anos, apurado de acordo com a gravidade da intragaéo.').
clause_of('c085_2020_main_00207','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',207,'CLAUSULA DECIMA SEXTA — PENALIDADES','lll. | suspens4o temporaria de participagao em licitagao e impedimento de contratar com o BNDES, por prazo nao superior a 2 (dois) anos, apurado de acordo com a gravidade da intragaéo.').
contract_source_location('doc_ocs_085_2020',207,pages([13])).
contract_provenance('c085_2020_main_00207','doc_ocs_085_2020',paragraphs([207])).
contract_provenance_page('c085_2020_main_00207','doc_ocs_085_2020',pages([13])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00208','CLAUSULA DECIMA SEXTA — PENALIDADES','Contratante. BNDES . | Contratada. {BM BRASIL — INDUSTRIA, MAQUINAS E SERVIGOS LTDA.').
clause_of('c085_2020_main_00208','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',208,'CLAUSULA DECIMA SEXTA — PENALIDADES','Contratante. BNDES . | Contratada. {BM BRASIL — INDUSTRIA, MAQUINAS E SERVIGOS LTDA.').
contract_source_location('doc_ocs_085_2020',208,pages([13])).
contract_provenance('c085_2020_main_00208','doc_ocs_085_2020',paragraphs([208])).
contract_provenance_page('c085_2020_main_00208','doc_ocs_085_2020',pages([13])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00209','CLAUSULA DECIMA SEXTA — PENALIDADES','Ana Pauta Soeiro de Britto Advagada - OAS/RJ 137.559 AJAIULIC/GLIC3').
clause_of('c085_2020_main_00209','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',209,'CLAUSULA DECIMA SEXTA — PENALIDADES','Ana Pauta Soeiro de Britto Advagada - OAS/RJ 137.559 AJAIULIC/GLIC3').
contract_source_location('doc_ocs_085_2020',209,pages([13])).
contract_provenance('c085_2020_main_00209','doc_ocs_085_2020',paragraphs([209])).
contract_provenance_page('c085_2020_main_00209','doc_ocs_085_2020',pages([13])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00210','CLAUSULA DECIMA SEXTA — PENALIDADES','Ds').
clause_of('c085_2020_main_00210','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',210,'CLAUSULA DECIMA SEXTA — PENALIDADES','Ds').
contract_source_location('doc_ocs_085_2020',210,pages([13])).
contract_provenance('c085_2020_main_00210','doc_ocs_085_2020',paragraphs([210])).
contract_provenance_page('c085_2020_main_00210','doc_ocs_085_2020',pages([13])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00211','CLAUSULA DECIMA SEXTA — PENALIDADES','a | Classificagéo do documento. ostensivo. [Dy BNDES Unidade gestora: AJT/ULIG').
clause_of('c085_2020_main_00211','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',211,'CLAUSULA DECIMA SEXTA — PENALIDADES','a | Classificagéo do documento. ostensivo. [Dy BNDES Unidade gestora: AJT/ULIG').
contract_source_location('doc_ocs_085_2020',211,pages([14])).
contract_provenance('c085_2020_main_00211','doc_ocs_085_2020',paragraphs([211])).
contract_provenance_page('c085_2020_main_00211','doc_ocs_085_2020',pages([14])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00212','CLAUSULA DECIMA SEXTA — PENALIDADES','Paragrafo Primeiro').
clause_of('c085_2020_main_00212','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',212,'CLAUSULA DECIMA SEXTA — PENALIDADES','Paragrafo Primeiro').
contract_source_location('doc_ocs_085_2020',212,pages([14])).
contract_provenance('c085_2020_main_00212','doc_ocs_085_2020',paragraphs([212])).
contract_provenance_page('c085_2020_main_00212','doc_ocs_085_2020',pages([14])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00213','CLAUSULA DECIMA SEXTA — PENALIDADES','As penalidades indicadas nesta Clausula somente poderdo ser aplicadas apés procedimento administrativo, @ desde que assegurados o contraditério e a ampla defesa, facultada a CONTRATADA a defesa prévia, no prazo de 10 (dez) dias Uteis.').
clause_of('c085_2020_main_00213','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',213,'CLAUSULA DECIMA SEXTA — PENALIDADES','As penalidades indicadas nesta Clausula somente poderdo ser aplicadas apés procedimento administrativo, @ desde que assegurados o contraditério e a ampla defesa, facultada a CONTRATADA a defesa prévia, no prazo de 10 (dez) dias Uteis.').
contract_source_location('doc_ocs_085_2020',213,pages([14])).
contract_provenance('c085_2020_main_00213','doc_ocs_085_2020',paragraphs([213])).
contract_provenance_page('c085_2020_main_00213','doc_ocs_085_2020',pages([14])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00214','CLAUSULA DECIMA SEXTA — PENALIDADES','Paragrafo Segunda').
clause_of('c085_2020_main_00214','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',214,'CLAUSULA DECIMA SEXTA — PENALIDADES','Paragrafo Segunda').
contract_source_location('doc_ocs_085_2020',214,pages([14])).
contract_provenance('c085_2020_main_00214','doc_ocs_085_2020',paragraphs([214])).
contract_provenance_page('c085_2020_main_00214','doc_ocs_085_2020',pages([14])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00215','CLAUSULA DECIMA SEXTA — PENALIDADES','Contra a decisdo de aplicagéo de penalidade, a CONTRATADA podera interpor o recurso cabivel, na forma e no prazo previstos no Regulamento de Formalizagao, Execugao e Fiscalizagao de Contratos Administrativos do Sistema BNDES.').
clause_of('c085_2020_main_00215','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',215,'CLAUSULA DECIMA SEXTA — PENALIDADES','Contra a decisdo de aplicagéo de penalidade, a CONTRATADA podera interpor o recurso cabivel, na forma e no prazo previstos no Regulamento de Formalizagao, Execugao e Fiscalizagao de Contratos Administrativos do Sistema BNDES.').
contract_source_location('doc_ocs_085_2020',215,pages([14])).
contract_provenance('c085_2020_main_00215','doc_ocs_085_2020',paragraphs([215])).
contract_provenance_page('c085_2020_main_00215','doc_ocs_085_2020',pages([14])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00216','CLAUSULA DECIMA SEXTA — PENALIDADES','Paragrafo Terceiro A imposigao de sancdo prevista nesta Clausula nado impede a extingao do Contrato pelo BNDES, nos termos da legislagdo aplicavel e da Clausuta de Extingao do Contrato.').
clause_of('c085_2020_main_00216','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',216,'CLAUSULA DECIMA SEXTA — PENALIDADES','Paragrafo Terceiro A imposigao de sancdo prevista nesta Clausula nado impede a extingao do Contrato pelo BNDES, nos termos da legislagdo aplicavel e da Clausuta de Extingao do Contrato.').
contract_source_location('doc_ocs_085_2020',216,pages([14])).
contract_provenance('c085_2020_main_00216','doc_ocs_085_2020',paragraphs([216])).
contract_provenance_page('c085_2020_main_00216','doc_ocs_085_2020',pages([14])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00217','CLAUSULA DECIMA SEXTA — PENALIDADES','Pardgrafo Quarto O total das multas aplicadas no poder exceder a 30% (trinta por cento) do valor global do').
clause_of('c085_2020_main_00217','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',217,'CLAUSULA DECIMA SEXTA — PENALIDADES','Pardgrafo Quarto O total das multas aplicadas no poder exceder a 30% (trinta por cento) do valor global do').
contract_source_location('doc_ocs_085_2020',217,pages([14])).
contract_provenance('c085_2020_main_00217','doc_ocs_085_2020',paragraphs([217])).
contract_provenance_page('c085_2020_main_00217','doc_ocs_085_2020',pages([14])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00218','CLAUSULA DECIMA SEXTA — PENALIDADES','contrato.').
clause_of('c085_2020_main_00218','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',218,'CLAUSULA DECIMA SEXTA — PENALIDADES','contrato.').
contract_source_location('doc_ocs_085_2020',218,pages([14])).
contract_provenance('c085_2020_main_00218','doc_ocs_085_2020',paragraphs([218])).
contract_provenance_page('c085_2020_main_00218','doc_ocs_085_2020',pages([14])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00219','CLAUSULA DECIMA SEXTA — PENALIDADES','Paragrafo Quinto').
clause_of('c085_2020_main_00219','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',219,'CLAUSULA DECIMA SEXTA — PENALIDADES','Paragrafo Quinto').
contract_source_location('doc_ocs_085_2020',219,pages([14])).
contract_provenance('c085_2020_main_00219','doc_ocs_085_2020',paragraphs([219])).
contract_provenance_page('c085_2020_main_00219','doc_ocs_085_2020',pages([14])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00220','CLAUSULA DECIMA SEXTA — PENALIDADES','A multa aplicada 4 CONTRATADA € 0s prejuizos causados ao BNDES serao deduzidos de quaisquer créditos a ela devidos, assim como da garantia prestada, ressalvada a possibilidade de cobranga judicial da diferenga eventualmente nao coberta pelos mencionados créditos.').
clause_of('c085_2020_main_00220','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',220,'CLAUSULA DECIMA SEXTA — PENALIDADES','A multa aplicada 4 CONTRATADA € 0s prejuizos causados ao BNDES serao deduzidos de quaisquer créditos a ela devidos, assim como da garantia prestada, ressalvada a possibilidade de cobranga judicial da diferenga eventualmente nao coberta pelos mencionados créditos.').
contract_source_location('doc_ocs_085_2020',220,pages([14])).
contract_provenance('c085_2020_main_00220','doc_ocs_085_2020',paragraphs([220])).
contract_provenance_page('c085_2020_main_00220','doc_ocs_085_2020',pages([14])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00221','CLAUSULA DECIMA SEXTA — PENALIDADES','Paragrafo Sexto No caso de uso indevido de informagées sigilosas, observar-se-4o, no que couber, os termos da Lei n° 12.527/2011 e do Decreto n° 7.724/2012.').
clause_of('c085_2020_main_00221','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',221,'CLAUSULA DECIMA SEXTA — PENALIDADES','Paragrafo Sexto No caso de uso indevido de informagées sigilosas, observar-se-4o, no que couber, os termos da Lei n° 12.527/2011 e do Decreto n° 7.724/2012.').
contract_source_location('doc_ocs_085_2020',221,pages([14])).
contract_provenance('c085_2020_main_00221','doc_ocs_085_2020',paragraphs([221])).
contract_provenance_page('c085_2020_main_00221','doc_ocs_085_2020',pages([14])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00222','CLAUSULA DECIMA SEXTA — PENALIDADES','Paragrafo Sétimo No caso de atos lesivos & Administragaéo Publica, nacionat ou estrangeira, observar-se-ao os termos da Lei n° 12.846/2013.').
clause_of('c085_2020_main_00222','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',222,'CLAUSULA DECIMA SEXTA — PENALIDADES','Paragrafo Sétimo No caso de atos lesivos & Administragaéo Publica, nacionat ou estrangeira, observar-se-ao os termos da Lei n° 12.846/2013.').
contract_source_location('doc_ocs_085_2020',222,pages([14])).
contract_provenance('c085_2020_main_00222','doc_ocs_085_2020',paragraphs([222])).
contract_provenance_page('c085_2020_main_00222','doc_ocs_085_2020',pages([14])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00223','CLAUSULA DECIMA SEXTA — PENALIDADES','Paragrafo Oitavo A sangao prevista no Inciso ill desta Clausuia também podera ser aplicada as sociedades ou profissionais que: 1, tenham sofrido condenagéo definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributes; IL tenham praticado atos ilicitos visando frustrar os objetivos da licitagéo;').
clause_of('c085_2020_main_00223','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',223,'CLAUSULA DECIMA SEXTA — PENALIDADES','Paragrafo Oitavo A sangao prevista no Inciso ill desta Clausuia também podera ser aplicada as sociedades ou profissionais que: 1, tenham sofrido condenagéo definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributes; IL tenham praticado atos ilicitos visando frustrar os objetivos da licitagéo;').
contract_source_location('doc_ocs_085_2020',223,pages([14])).
contract_provenance('c085_2020_main_00223','doc_ocs_085_2020',paragraphs([223])).
contract_provenance_page('c085_2020_main_00223','doc_ocs_085_2020',pages([14])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00224','CLAUSULA DECIMA SEXTA — PENALIDADES','Contratante BNDES y BNDES Contratada IBM BRASIL ~ iNDUSTRIA, MAQUINAS E SERVIGOS LTDA Ana Paula Soeiro de Britta Advogada - OAB/RJ 137.559 AJ/AJULIC/GLIC3').
clause_of('c085_2020_main_00224','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',224,'CLAUSULA DECIMA SEXTA — PENALIDADES','Contratante BNDES y BNDES Contratada IBM BRASIL ~ iNDUSTRIA, MAQUINAS E SERVIGOS LTDA Ana Paula Soeiro de Britta Advogada - OAB/RJ 137.559 AJ/AJULIC/GLIC3').
contract_source_location('doc_ocs_085_2020',224,pages([14])).
contract_provenance('c085_2020_main_00224','doc_ocs_085_2020',paragraphs([224])).
contract_provenance_page('c085_2020_main_00224','doc_ocs_085_2020',pages([14])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00225','CLAUSULA DECIMA SEXTA — PENALIDADES','tS}').
clause_of('c085_2020_main_00225','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',225,'CLAUSULA DECIMA SEXTA — PENALIDADES','tS}').
contract_source_location('doc_ocs_085_2020',225,pages([14])).
contract_provenance('c085_2020_main_00225','doc_ocs_085_2020',paragraphs([225])).
contract_provenance_page('c085_2020_main_00225','doc_ocs_085_2020',pages([14])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00226','CLAUSULA DECIMA SEXTA — PENALIDADES','BIBNDES ous Baca ie').
clause_of('c085_2020_main_00226','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',226,'CLAUSULA DECIMA SEXTA — PENALIDADES','BIBNDES ous Baca ie').
contract_source_location('doc_ocs_085_2020',226,pages([15])).
contract_provenance('c085_2020_main_00226','doc_ocs_085_2020',paragraphs([226])).
contract_provenance_page('c085_2020_main_00226','doc_ocs_085_2020',pages([15])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00227','CLAUSULA DECIMA SEXTA — PENALIDADES','Ill. demonstrem nao possuir idoneidade para contratar com o BNDES em virtude de atos').
clause_of('c085_2020_main_00227','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',227,'CLAUSULA DECIMA SEXTA — PENALIDADES','Ill. demonstrem nao possuir idoneidade para contratar com o BNDES em virtude de atos').
contract_source_location('doc_ocs_085_2020',227,pages([15])).
contract_provenance('c085_2020_main_00227','doc_ocs_085_2020',paragraphs([227])).
contract_provenance_page('c085_2020_main_00227','doc_ocs_085_2020',pages([15])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00228','CLAUSULA DECIMA SEXTA — PENALIDADES','ilicitos praticados.').
clause_of('c085_2020_main_00228','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',228,'CLAUSULA DECIMA SEXTA — PENALIDADES','ilicitos praticados.').
contract_source_location('doc_ocs_085_2020',228,pages([15])).
contract_provenance('c085_2020_main_00228','doc_ocs_085_2020',paragraphs([228])).
contract_provenance_page('c085_2020_main_00228','doc_ocs_085_2020',pages([15])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00229','CLAUSULA DECIMA SETIMA — ALTERAGOES CONTRATUAIS','© presente Contrato podera ser alterado, por acordo entre as partes, nas hipdieses disciplinadas no art. 81 da Lei n° 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que: las alteragées devem preservar 0 equilibrio econdmico-financeiro do Contrato; e ll. @ vedada a modificagao contratual que desnature o objeto da contratagao ou afete as condigées essenciais previstas no Projeto Basico (Anexo | deste Conirato).').
clause_of('c085_2020_main_00229','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',229,'CLAUSULA DECIMA SETIMA — ALTERAGOES CONTRATUAIS','© presente Contrato podera ser alterado, por acordo entre as partes, nas hipdieses disciplinadas no art. 81 da Lei n° 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que: las alteragées devem preservar 0 equilibrio econdmico-financeiro do Contrato; e ll. @ vedada a modificagao contratual que desnature o objeto da contratagao ou afete as condigées essenciais previstas no Projeto Basico (Anexo | deste Conirato).').
contract_source_location('doc_ocs_085_2020',229,pages([15])).
contract_provenance('c085_2020_main_00229','doc_ocs_085_2020',paragraphs([229])).
contract_provenance_page('c085_2020_main_00229','doc_ocs_085_2020',pages([15])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00230','CLAUSULA DECIMA SETIMA — ALTERAGOES CONTRATUAIS','Paragrafo Primeiro').
clause_of('c085_2020_main_00230','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',230,'CLAUSULA DECIMA SETIMA — ALTERAGOES CONTRATUAIS','Paragrafo Primeiro').
contract_source_location('doc_ocs_085_2020',230,pages([15])).
contract_provenance('c085_2020_main_00230','doc_ocs_085_2020',paragraphs([230])).
contract_provenance_page('c085_2020_main_00230','doc_ocs_085_2020',pages([15])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00231','CLAUSULA DECIMA SETIMA — ALTERAGOES CONTRATUAIS','Em ateng&o aos principios que regem as relagdes contratuais, nas hipdteses em que for imprescindivel a alteragéo deste Contrato para viabilizar sua plena execuc¢do, conforme demonstrado em processo administrativo, néo caberé a recusa das partes 4 respectiva formalizagao, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
clause_of('c085_2020_main_00231','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',231,'CLAUSULA DECIMA SETIMA — ALTERAGOES CONTRATUAIS','Em ateng&o aos principios que regem as relagdes contratuais, nas hipdteses em que for imprescindivel a alteragéo deste Contrato para viabilizar sua plena execuc¢do, conforme demonstrado em processo administrativo, néo caberé a recusa das partes 4 respectiva formalizagao, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
contract_source_location('doc_ocs_085_2020',231,pages([15])).
contract_provenance('c085_2020_main_00231','doc_ocs_085_2020',paragraphs([231])).
contract_provenance_page('c085_2020_main_00231','doc_ocs_085_2020',pages([15])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00232','CLAUSULA DECIMA SETIMA — ALTERAGOES CONTRATUAIS','Paragrafo Segundo').
clause_of('c085_2020_main_00232','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',232,'CLAUSULA DECIMA SETIMA — ALTERAGOES CONTRATUAIS','Paragrafo Segundo').
contract_source_location('doc_ocs_085_2020',232,pages([15])).
contract_provenance('c085_2020_main_00232','doc_ocs_085_2020',paragraphs([232])).
contract_provenance_page('c085_2020_main_00232','doc_ocs_085_2020',pages([15])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00233','CLAUSULA DECIMA SETIMA — ALTERAGOES CONTRATUAIS','A parte que, injustificadamente, se recusar a promover a alteragao contratual indicada no Paragrato anterior, deveré responder pelos danos eventualmente causados, sem prejuizo das demais consequéncias previstas neste Instrumento e na legislagdo vigente.').
clause_of('c085_2020_main_00233','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',233,'CLAUSULA DECIMA SETIMA — ALTERAGOES CONTRATUAIS','A parte que, injustificadamente, se recusar a promover a alteragao contratual indicada no Paragrato anterior, deveré responder pelos danos eventualmente causados, sem prejuizo das demais consequéncias previstas neste Instrumento e na legislagdo vigente.').
contract_source_location('doc_ocs_085_2020',233,pages([15])).
contract_provenance('c085_2020_main_00233','doc_ocs_085_2020',paragraphs([233])).
contract_provenance_page('c085_2020_main_00233','doc_ocs_085_2020',pages([15])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00234','CLAUSULA DECIMA SETIMA — ALTERAGOES CONTRATUAIS','Pardgrafo Terceiro').
clause_of('c085_2020_main_00234','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',234,'CLAUSULA DECIMA SETIMA — ALTERAGOES CONTRATUAIS','Pardgrafo Terceiro').
contract_source_location('doc_ocs_085_2020',234,pages([15])).
contract_provenance('c085_2020_main_00234','doc_ocs_085_2020',paragraphs([234])).
contract_provenance_page('c085_2020_main_00234','doc_ocs_085_2020',pages([15])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00235','CLAUSULA DECIMA SETIMA — ALTERAGOES CONTRATUAIS','As aiteragées contratuais serao formalizadas mediante instrumento aditivo, ressalvadas as hipdteses legais que admitem a alteragao por apostilamento @ os pequenos ajustes necessarios A eventual corregao de erros materiais ou a alteragdo de dados acessdrios do Contrato, que poderao ser formalizados por meio epistolar.').
clause_of('c085_2020_main_00235','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',235,'CLAUSULA DECIMA SETIMA — ALTERAGOES CONTRATUAIS','As aiteragées contratuais serao formalizadas mediante instrumento aditivo, ressalvadas as hipdteses legais que admitem a alteragao por apostilamento @ os pequenos ajustes necessarios A eventual corregao de erros materiais ou a alteragdo de dados acessdrios do Contrato, que poderao ser formalizados por meio epistolar.').
contract_source_location('doc_ocs_085_2020',235,pages([15])).
contract_provenance('c085_2020_main_00235','doc_ocs_085_2020',paragraphs([235])).
contract_provenance_page('c085_2020_main_00235','doc_ocs_085_2020',pages([15])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00236','CLAUSULA DECIMA OITAVA - EXTINGAO DO CONTRATO','O presente Contrato podera ser extinto de acordo com as hipéteses previstas na legislagao, convencionando-se, ainda, que é cabivel a sua resolugao:').
clause_of('c085_2020_main_00236','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',236,'CLAUSULA DECIMA OITAVA - EXTINGAO DO CONTRATO','O presente Contrato podera ser extinto de acordo com as hipéteses previstas na legislagao, convencionando-se, ainda, que é cabivel a sua resolugao:').
contract_source_location('doc_ocs_085_2020',236,pages([15])).
contract_provenance('c085_2020_main_00236','doc_ocs_085_2020',paragraphs([236])).
contract_provenance_page('c085_2020_main_00236','doc_ocs_085_2020',pages([15])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00237','CLAUSULA DECIMA OITAVA - EXTINGAO DO CONTRATO','L em razo do inadimplemento total ou parcial de qualquer de suas obrigacgées, cabendo aA parte inocente notiticar a outra por escrito, assinalando-ihe prazo tazoavel para o cumprimento das obrigagdes, quando o mesmo nao for previamente fixado neste instrumento ou em seus anexos;').
clause_of('c085_2020_main_00237','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',237,'CLAUSULA DECIMA OITAVA - EXTINGAO DO CONTRATO','L em razo do inadimplemento total ou parcial de qualquer de suas obrigacgées, cabendo aA parte inocente notiticar a outra por escrito, assinalando-ihe prazo tazoavel para o cumprimento das obrigagdes, quando o mesmo nao for previamente fixado neste instrumento ou em seus anexos;').
contract_source_location('doc_ocs_085_2020',237,pages([15])).
contract_provenance('c085_2020_main_00237','doc_ocs_085_2020',paragraphs([237])).
contract_provenance_page('c085_2020_main_00237','doc_ocs_085_2020',pages([15])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00238','CLAUSULA DECIMA OITAVA - EXTINGAO DO CONTRATO','ll. na auséncia de liberagao, por parte do BNDES, de area, local ou objeto necessario para a sua execugao, nos prazos contratuais;').
clause_of('c085_2020_main_00238','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',238,'CLAUSULA DECIMA OITAVA - EXTINGAO DO CONTRATO','ll. na auséncia de liberagao, por parte do BNDES, de area, local ou objeto necessario para a sua execugao, nos prazos contratuais;').
contract_source_location('doc_ocs_085_2020',238,pages([15])).
contract_provenance('c085_2020_main_00238','doc_ocs_085_2020',paragraphs([238])).
contract_provenance_page('c085_2020_main_00238','doc_ocs_085_2020',pages([15])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00239','CLAUSULA DECIMA OITAVA - EXTINGAO DO CONTRATO','lll. em virtude da suspens4o da execugao do Contrato, por ordem escrita do BNDES,').
clause_of('c085_2020_main_00239','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',239,'CLAUSULA DECIMA OITAVA - EXTINGAO DO CONTRATO','lll. em virtude da suspens4o da execugao do Contrato, por ordem escrita do BNDES,').
contract_source_location('doc_ocs_085_2020',239,pages([15])).
contract_provenance('c085_2020_main_00239','doc_ocs_085_2020',paragraphs([239])).
contract_provenance_page('c085_2020_main_00239','doc_ocs_085_2020',pages([15])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00240','CLAUSULA DECIMA OITAVA - EXTINGAO DO CONTRATO','Contratante. BNDES . . Contratada: {BM BRASIL - INDUSTRIA, MAQUINAS E SERVICOS LTDA').
clause_of('c085_2020_main_00240','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',240,'CLAUSULA DECIMA OITAVA - EXTINGAO DO CONTRATO','Contratante. BNDES . . Contratada: {BM BRASIL - INDUSTRIA, MAQUINAS E SERVICOS LTDA').
contract_source_location('doc_ocs_085_2020',240,pages([15])).
contract_provenance('c085_2020_main_00240','doc_ocs_085_2020',paragraphs([240])).
contract_provenance_page('c085_2020_main_00240','doc_ocs_085_2020',pages([15])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00241','CLAUSULA DECIMA OITAVA - EXTINGAO DO CONTRATO','15/17').
clause_of('c085_2020_main_00241','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',241,'CLAUSULA DECIMA OITAVA - EXTINGAO DO CONTRATO','15/17').
contract_source_location('doc_ocs_085_2020',241,pages([15])).
contract_provenance('c085_2020_main_00241','doc_ocs_085_2020',paragraphs([241])).
contract_provenance_page('c085_2020_main_00241','doc_ocs_085_2020',pages([15])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00242','CLAUSULA DECIMA OITAVA - EXTINGAO DO CONTRATO','Ana Paula Sdeiro de Britto Advogada - OAB/Ru 137.559 AJHULIC/GLIC3').
clause_of('c085_2020_main_00242','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',242,'CLAUSULA DECIMA OITAVA - EXTINGAO DO CONTRATO','Ana Paula Sdeiro de Britto Advogada - OAB/Ru 137.559 AJHULIC/GLIC3').
contract_source_location('doc_ocs_085_2020',242,pages([15])).
contract_provenance('c085_2020_main_00242','doc_ocs_085_2020',paragraphs([242])).
contract_provenance_page('c085_2020_main_00242','doc_ocs_085_2020',pages([15])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00243','CLAUSULA DECIMA OITAVA - EXTINGAO DO CONTRATO','wr').
clause_of('c085_2020_main_00243','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',243,'CLAUSULA DECIMA OITAVA - EXTINGAO DO CONTRATO','wr').
contract_source_location('doc_ocs_085_2020',243,pages([15])).
contract_provenance('c085_2020_main_00243','doc_ocs_085_2020',paragraphs([243])).
contract_provenance_page('c085_2020_main_00243','doc_ocs_085_2020',pages([15])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00244','CLAUSULA DECIMA OITAVA - EXTINGAO DO CONTRATO','rN Classificagao do documento: ostensivo ®. BNDES Unidade gestora. AJ1/ULIC.').
clause_of('c085_2020_main_00244','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',244,'CLAUSULA DECIMA OITAVA - EXTINGAO DO CONTRATO','rN Classificagao do documento: ostensivo ®. BNDES Unidade gestora. AJ1/ULIC.').
contract_source_location('doc_ocs_085_2020',244,pages([16])).
contract_provenance('c085_2020_main_00244','doc_ocs_085_2020',paragraphs([244])).
contract_provenance_page('c085_2020_main_00244','doc_ocs_085_2020',pages([16])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00245','CLAUSULA DECIMA OITAVA - EXTINGAO DO CONTRATO','por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensdes que totalizem o mesmo prazo;').
clause_of('c085_2020_main_00245','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',245,'CLAUSULA DECIMA OITAVA - EXTINGAO DO CONTRATO','por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensdes que totalizem o mesmo prazo;').
contract_source_location('doc_ocs_085_2020',245,pages([16])).
contract_provenance('c085_2020_main_00245','doc_ocs_085_2020',paragraphs([245])).
contract_provenance_page('c085_2020_main_00245','doc_ocs_085_2020',pages([16])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00246','CLAUSULA DECIMA OITAVA - EXTINGAO DO CONTRATO','IV. quando for decretada a faléncia da CONTRATADA;').
clause_of('c085_2020_main_00246','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',246,'CLAUSULA DECIMA OITAVA - EXTINGAO DO CONTRATO','IV. quando for decretada a faléncia da CONTRATADA;').
contract_source_location('doc_ocs_085_2020',246,pages([16])).
contract_provenance('c085_2020_main_00246','doc_ocs_085_2020',paragraphs([246])).
contract_provenance_page('c085_2020_main_00246','doc_ocs_085_2020',pages([16])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00247','CLAUSULA DECIMA OITAVA - EXTINGAO DO CONTRATO','Vv. caso a CONTRATADA perca uma das condigées de habilitagao exigidas quando da contratagao ;').
clause_of('c085_2020_main_00247','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',247,'CLAUSULA DECIMA OITAVA - EXTINGAO DO CONTRATO','Vv. caso a CONTRATADA perca uma das condigées de habilitagao exigidas quando da contratagao ;').
contract_source_location('doc_ocs_085_2020',247,pages([16])).
contract_provenance('c085_2020_main_00247','doc_ocs_085_2020',paragraphs([247])).
contract_provenance_page('c085_2020_main_00247','doc_ocs_085_2020',pages([16])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00248','CLAUSULA DECIMA OITAVA - EXTINGAO DO CONTRATO','VI. na hipétese de descumprimento do previsto na Clausula de Cess&o de Contrato ou de Crédito, Sucessao Contratual e¢ Subcontratagao;').
clause_of('c085_2020_main_00248','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',248,'CLAUSULA DECIMA OITAVA - EXTINGAO DO CONTRATO','VI. na hipétese de descumprimento do previsto na Clausula de Cess&o de Contrato ou de Crédito, Sucessao Contratual e¢ Subcontratagao;').
contract_source_location('doc_ocs_085_2020',248,pages([16])).
contract_provenance('c085_2020_main_00248','doc_ocs_085_2020',paragraphs([248])).
contract_provenance_page('c085_2020_main_00248','doc_ocs_085_2020',pages([16])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00249','CLAUSULA DECIMA OITAVA - EXTINGAO DO CONTRATO','VI. caso a CONTRATADA seja declarada iniddnea pela Unido, por Estado ou pelo Distrito Federal;').
clause_of('c085_2020_main_00249','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',249,'CLAUSULA DECIMA OITAVA - EXTINGAO DO CONTRATO','VI. caso a CONTRATADA seja declarada iniddnea pela Unido, por Estado ou pelo Distrito Federal;').
contract_source_location('doc_ocs_085_2020',249,pages([16])).
contract_provenance('c085_2020_main_00249','doc_ocs_085_2020',paragraphs([249])).
contract_provenance_page('c085_2020_main_00249','doc_ocs_085_2020',pages([16])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00250','CLAUSULA DECIMA OITAVA - EXTINGAO DO CONTRATO','VII. em fungao da suspensdo do direite de a CONTRATADA iicitar ou contratar com o BNDES;').
clause_of('c085_2020_main_00250','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',250,'CLAUSULA DECIMA OITAVA - EXTINGAO DO CONTRATO','VII. em fungao da suspensdo do direite de a CONTRATADA iicitar ou contratar com o BNDES;').
contract_source_location('doc_ocs_085_2020',250,pages([16])).
contract_provenance('c085_2020_main_00250','doc_ocs_085_2020',paragraphs([250])).
contract_provenance_page('c085_2020_main_00250','doc_ocs_085_2020',pages([16])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00251','CLAUSULA DECIMA OITAVA - EXTINGAO DO CONTRATO','IX. na hipdtese de caracterizagao de ato lesivo a Administragao Publica, nos termos da Lei n° 12.846/2013, cometido pela CONTRATADA no processo de contratagaéo ou por ocasiao da execucao cantratual;').
clause_of('c085_2020_main_00251','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',251,'CLAUSULA DECIMA OITAVA - EXTINGAO DO CONTRATO','IX. na hipdtese de caracterizagao de ato lesivo a Administragao Publica, nos termos da Lei n° 12.846/2013, cometido pela CONTRATADA no processo de contratagaéo ou por ocasiao da execucao cantratual;').
contract_source_location('doc_ocs_085_2020',251,pages([16])).
contract_provenance('c085_2020_main_00251','doc_ocs_085_2020',paragraphs([251])).
contract_provenance_page('c085_2020_main_00251','doc_ocs_085_2020',pages([16])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00252','CLAUSULA DECIMA OITAVA - EXTINGAO DO CONTRATO','X. em razao da dissolugao da CONTRATADA;').
clause_of('c085_2020_main_00252','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',252,'CLAUSULA DECIMA OITAVA - EXTINGAO DO CONTRATO','X. em razao da dissolugao da CONTRATADA;').
contract_source_location('doc_ocs_085_2020',252,pages([16])).
contract_provenance('c085_2020_main_00252','doc_ocs_085_2020',paragraphs([252])).
contract_provenance_page('c085_2020_main_00252','doc_ocs_085_2020',pages([16])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00253','CLAUSULA DECIMA OITAVA - EXTINGAO DO CONTRATO','Xt. quando da ocorréncia de caso fortuito ou de forga maior, reguiarmente comprovado, impeditivo da execucdo do Contrato; e').
clause_of('c085_2020_main_00253','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',253,'CLAUSULA DECIMA OITAVA - EXTINGAO DO CONTRATO','Xt. quando da ocorréncia de caso fortuito ou de forga maior, reguiarmente comprovado, impeditivo da execucdo do Contrato; e').
contract_source_location('doc_ocs_085_2020',253,pages([16])).
contract_provenance('c085_2020_main_00253','doc_ocs_085_2020',paragraphs([253])).
contract_provenance_page('c085_2020_main_00253','doc_ocs_085_2020',pages([16])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00254','CLAUSULA DECIMA OITAVA - EXTINGAO DO CONTRATO','XI em decorréncia de atraso, lentidao ou paralisagao injustificaveis da execugdo do objeto do Contrato, que caracterize a impossibilidade de sua conclus&o no prazo pactuado.').
clause_of('c085_2020_main_00254','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',254,'CLAUSULA DECIMA OITAVA - EXTINGAO DO CONTRATO','XI em decorréncia de atraso, lentidao ou paralisagao injustificaveis da execugdo do objeto do Contrato, que caracterize a impossibilidade de sua conclus&o no prazo pactuado.').
contract_source_location('doc_ocs_085_2020',254,pages([16])).
contract_provenance('c085_2020_main_00254','doc_ocs_085_2020',paragraphs([254])).
contract_provenance_page('c085_2020_main_00254','doc_ocs_085_2020',pages([16])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00255','CLAUSULA DECIMA OITAVA - EXTINGAO DO CONTRATO','Paragrafo Primeiro Caracteriza inadimplemento das obrigagdes de pagamento pecuniario do presente Contrato, a mora superior a 90 (noventa) dias,').
clause_of('c085_2020_main_00255','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',255,'CLAUSULA DECIMA OITAVA - EXTINGAO DO CONTRATO','Paragrafo Primeiro Caracteriza inadimplemento das obrigagdes de pagamento pecuniario do presente Contrato, a mora superior a 90 (noventa) dias,').
contract_source_location('doc_ocs_085_2020',255,pages([16])).
contract_provenance('c085_2020_main_00255','doc_ocs_085_2020',paragraphs([255])).
contract_provenance_page('c085_2020_main_00255','doc_ocs_085_2020',pages([16])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00256','CLAUSULA DECIMA OITAVA - EXTINGAO DO CONTRATO','Pardgrafo Segundo').
clause_of('c085_2020_main_00256','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',256,'CLAUSULA DECIMA OITAVA - EXTINGAO DO CONTRATO','Pardgrafo Segundo').
contract_source_location('doc_ocs_085_2020',256,pages([16])).
contract_provenance('c085_2020_main_00256','doc_ocs_085_2020',paragraphs([256])).
contract_provenance_page('c085_2020_main_00256','doc_ocs_085_2020',pages([16])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00257','CLAUSULA DECIMA OITAVA - EXTINGAO DO CONTRATO','Os casos de extingao contratual convencionados no caput desta Clausula deverao ser precedidos de notificagao escrita A outra partie do Contrato e de oportunidade de defesa, dispensada a necessidade de interpelagao judicial.').
clause_of('c085_2020_main_00257','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',257,'CLAUSULA DECIMA OITAVA - EXTINGAO DO CONTRATO','Os casos de extingao contratual convencionados no caput desta Clausula deverao ser precedidos de notificagao escrita A outra partie do Contrato e de oportunidade de defesa, dispensada a necessidade de interpelagao judicial.').
contract_source_location('doc_ocs_085_2020',257,pages([16])).
contract_provenance('c085_2020_main_00257','doc_ocs_085_2020',paragraphs([257])).
contract_provenance_page('c085_2020_main_00257','doc_ocs_085_2020',pages([16])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00258','CLAUSULA DECIMA NONA - DISPOSICGES FINAIS','Este Contrato representa todo o acordo entre as partes com relagao ao objeto nele previsto.').
clause_of('c085_2020_main_00258','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',258,'CLAUSULA DECIMA NONA - DISPOSICGES FINAIS','Este Contrato representa todo o acordo entre as partes com relagao ao objeto nele previsto.').
contract_source_location('doc_ocs_085_2020',258,pages([16])).
contract_provenance('c085_2020_main_00258','doc_ocs_085_2020',paragraphs([258])).
contract_provenance_page('c085_2020_main_00258','doc_ocs_085_2020',pages([16])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00259','CLAUSULA DECIMA NONA - DISPOSICGES FINAIS','Paragrafo Primeiro').
clause_of('c085_2020_main_00259','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',259,'CLAUSULA DECIMA NONA - DISPOSICGES FINAIS','Paragrafo Primeiro').
contract_source_location('doc_ocs_085_2020',259,pages([16])).
contract_provenance('c085_2020_main_00259','doc_ocs_085_2020',paragraphs([259])).
contract_provenance_page('c085_2020_main_00259','doc_ocs_085_2020',pages([16])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00260','CLAUSULA DECIMA NONA - DISPOSICGES FINAIS','Integram este Contrato o Projeto Basico, a Proposta, ¢ a Matriz de Risco, respectivamente, Anexos |, Hl, II ao presente Instrumente, no que com este nao colidir, bem como com as disposi¢ées legais aplicavels, observando-se que, ocorrendo conflitos de interpretagado entre as disposig6es contratuais e de seus anexos, prevalecera o disposto no Contrato e na legislagao').
clause_of('c085_2020_main_00260','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',260,'CLAUSULA DECIMA NONA - DISPOSICGES FINAIS','Integram este Contrato o Projeto Basico, a Proposta, ¢ a Matriz de Risco, respectivamente, Anexos |, Hl, II ao presente Instrumente, no que com este nao colidir, bem como com as disposi¢ées legais aplicavels, observando-se que, ocorrendo conflitos de interpretagado entre as disposig6es contratuais e de seus anexos, prevalecera o disposto no Contrato e na legislagao').
contract_source_location('doc_ocs_085_2020',260,pages([16])).
contract_provenance('c085_2020_main_00260','doc_ocs_085_2020',paragraphs([260])).
contract_provenance_page('c085_2020_main_00260','doc_ocs_085_2020',pages([16])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00261','CLAUSULA DECIMA NONA - DISPOSICGES FINAIS',') B Ss 1617 Contrato OOS n° 085/2020 Contratada: IBM BRASIL — INDUSTRIA, MAQUINAS E SERVICOS LTDA Ana Pauli’ Kairg de Britto').
clause_of('c085_2020_main_00261','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',261,'CLAUSULA DECIMA NONA - DISPOSICGES FINAIS',') B Ss 1617 Contrato OOS n° 085/2020 Contratada: IBM BRASIL — INDUSTRIA, MAQUINAS E SERVICOS LTDA Ana Pauli’ Kairg de Britto').
contract_source_location('doc_ocs_085_2020',261,pages([16])).
contract_provenance('c085_2020_main_00261','doc_ocs_085_2020',paragraphs([261])).
contract_provenance_page('c085_2020_main_00261','doc_ocs_085_2020',pages([16])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00262','CLAUSULA DECIMA NONA - DISPOSICGES FINAIS','Advogada - OAB/RY 137.559 AJAULIC/GLIC3').
clause_of('c085_2020_main_00262','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',262,'CLAUSULA DECIMA NONA - DISPOSICGES FINAIS','Advogada - OAB/RY 137.559 AJAULIC/GLIC3').
contract_source_location('doc_ocs_085_2020',262,pages([16])).
contract_provenance('c085_2020_main_00262','doc_ocs_085_2020',paragraphs([262])).
contract_provenance_page('c085_2020_main_00262','doc_ocs_085_2020',pages([16])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00263','CLAUSULA DECIMA NONA - DISPOSICGES FINAIS','Se').
clause_of('c085_2020_main_00263','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',263,'CLAUSULA DECIMA NONA - DISPOSICGES FINAIS','Se').
contract_source_location('doc_ocs_085_2020',263,pages([16])).
contract_provenance('c085_2020_main_00263','doc_ocs_085_2020',paragraphs([263])).
contract_provenance_page('c085_2020_main_00263','doc_ocs_085_2020',pages([16])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00264','CLAUSULA DECIMA NONA - DISPOSICGES FINAIS','4 Classificagdo do documento ostensiva @! BNDES (sie oce Sie em vigor.').
clause_of('c085_2020_main_00264','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',264,'CLAUSULA DECIMA NONA - DISPOSICGES FINAIS','4 Classificagdo do documento ostensiva @! BNDES (sie oce Sie em vigor.').
contract_source_location('doc_ocs_085_2020',264,pages([17])).
contract_provenance('c085_2020_main_00264','doc_ocs_085_2020',paragraphs([264])).
contract_provenance_page('c085_2020_main_00264','doc_ocs_085_2020',pages([17])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00265','CLAUSULA DECIMA NONA - DISPOSICGES FINAIS','Paragrafo Segundo Caso haja contradigao entre os termos da Proposta da CONTRATADA (Anexo II) e 0 Projeto').
clause_of('c085_2020_main_00265','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',265,'CLAUSULA DECIMA NONA - DISPOSICGES FINAIS','Paragrafo Segundo Caso haja contradigao entre os termos da Proposta da CONTRATADA (Anexo II) e 0 Projeto').
contract_source_location('doc_ocs_085_2020',265,pages([17])).
contract_provenance('c085_2020_main_00265','doc_ocs_085_2020',paragraphs([265])).
contract_provenance_page('c085_2020_main_00265','doc_ocs_085_2020',pages([17])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00266','CLAUSULA DECIMA NONA - DISPOSICGES FINAIS','Basico, a Matriz de Risco, (respectivamente Anexos | e III), prevalecera o estabelecido nestes.').
clause_of('c085_2020_main_00266','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',266,'CLAUSULA DECIMA NONA - DISPOSICGES FINAIS','Basico, a Matriz de Risco, (respectivamente Anexos | e III), prevalecera o estabelecido nestes.').
contract_source_location('doc_ocs_085_2020',266,pages([17])).
contract_provenance('c085_2020_main_00266','doc_ocs_085_2020',paragraphs([266])).
contract_provenance_page('c085_2020_main_00266','doc_ocs_085_2020',pages([17])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00267','CLAUSULA DECIMA NONA - DISPOSICGES FINAIS','Paragrafo Terceiro A omiss&o ou tolerancia quanto 4 exigéncia do estrito cumprimento das obrigagdes contratuais ou ao exercicio de prerrogativa decorrente deste Contrato nao constituira rentincia ou novagdo').
clause_of('c085_2020_main_00267','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',267,'CLAUSULA DECIMA NONA - DISPOSICGES FINAIS','Paragrafo Terceiro A omiss&o ou tolerancia quanto 4 exigéncia do estrito cumprimento das obrigagdes contratuais ou ao exercicio de prerrogativa decorrente deste Contrato nao constituira rentincia ou novagdo').
contract_source_location('doc_ocs_085_2020',267,pages([17])).
contract_provenance('c085_2020_main_00267','doc_ocs_085_2020',paragraphs([267])).
contract_provenance_page('c085_2020_main_00267','doc_ocs_085_2020',pages([17])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00268','CLAUSULA DECIMA NONA - DISPOSICGES FINAIS','nem impedira as partes de exercerem os seus direitos a qualquer tempo.').
clause_of('c085_2020_main_00268','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',268,'CLAUSULA DECIMA NONA - DISPOSICGES FINAIS','nem impedira as partes de exercerem os seus direitos a qualquer tempo.').
contract_source_location('doc_ocs_085_2020',268,pages([17])).
contract_provenance('c085_2020_main_00268','doc_ocs_085_2020',paragraphs([268])).
contract_provenance_page('c085_2020_main_00268','doc_ocs_085_2020',pages([17])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00269','CLAUSULA VIGESIMA —- FORO','E competente o foro da cidade do Rio de Janeiro para solucionar eventuais litigios decorrentes').
clause_of('c085_2020_main_00269','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',269,'CLAUSULA VIGESIMA —- FORO','E competente o foro da cidade do Rio de Janeiro para solucionar eventuais litigios decorrentes').
contract_source_location('doc_ocs_085_2020',269,pages([17])).
contract_provenance('c085_2020_main_00269','doc_ocs_085_2020',paragraphs([269])).
contract_provenance_page('c085_2020_main_00269','doc_ocs_085_2020',pages([17])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00270','CLAUSULA VIGESIMA —- FORO','deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
clause_of('c085_2020_main_00270','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',270,'CLAUSULA VIGESIMA —- FORO','deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
contract_source_location('doc_ocs_085_2020',270,pages([17])).
contract_provenance('c085_2020_main_00270','doc_ocs_085_2020',paragraphs([270])).
contract_provenance_page('c085_2020_main_00270','doc_ocs_085_2020',pages([17])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00271','CLAUSULA VIGESIMA —- FORO','As folhas deste Contrato sao rubricadas por advogada do BNDES, apenas para a conferéncia').
clause_of('c085_2020_main_00271','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',271,'CLAUSULA VIGESIMA —- FORO','As folhas deste Contrato sao rubricadas por advogada do BNDES, apenas para a conferéncia').
contract_source_location('doc_ocs_085_2020',271,pages([17])).
contract_provenance('c085_2020_main_00271','doc_ocs_085_2020',paragraphs([271])).
contract_provenance_page('c085_2020_main_00271','doc_ocs_085_2020',pages([17])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00272','CLAUSULA VIGESIMA —- FORO','de sua redaco, por solicitagao e autorizagdo da representante legal que o assina.').
clause_of('c085_2020_main_00272','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',272,'CLAUSULA VIGESIMA —- FORO','de sua redaco, por solicitagao e autorizagdo da representante legal que o assina.').
contract_source_location('doc_ocs_085_2020',272,pages([17])).
contract_provenance('c085_2020_main_00272','doc_ocs_085_2020',paragraphs([272])).
contract_provenance_page('c085_2020_main_00272','doc_ocs_085_2020',pages([17])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00273','CLAUSULA VIGESIMA —- FORO','E, por estarem assim justos e contratados, firmam o presente Instrumento, tedigido em 2 (duas) vias de igual teor e forma, para um sé efeito, juntamente com as testemunhas abaixo.').
clause_of('c085_2020_main_00273','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',273,'CLAUSULA VIGESIMA —- FORO','E, por estarem assim justos e contratados, firmam o presente Instrumento, tedigido em 2 (duas) vias de igual teor e forma, para um sé efeito, juntamente com as testemunhas abaixo.').
contract_source_location('doc_ocs_085_2020',273,pages([17])).
contract_provenance('c085_2020_main_00273','doc_ocs_085_2020',paragraphs([273])).
contract_provenance_page('c085_2020_main_00273','doc_ocs_085_2020',pages([17])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00274','CLAUSULA VIGESIMA —- FORO','Rio de Janeiro, Aaa WAY de 2020 Fis').
clause_of('c085_2020_main_00274','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',274,'CLAUSULA VIGESIMA —- FORO','Rio de Janeiro, Aaa WAY de 2020 Fis').
contract_source_location('doc_ocs_085_2020',274,pages([17])).
contract_provenance('c085_2020_main_00274','doc_ocs_085_2020',paragraphs([274])).
contract_provenance_page('c085_2020_main_00274','doc_ocs_085_2020',pages([17])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00275','CLAUSULA VIGESIMA —- FORO','BANCO NACIONAL DE DESENVOLVIMENTO ECONOMICO E SOCIAL - BNDES').
clause_of('c085_2020_main_00275','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',275,'CLAUSULA VIGESIMA —- FORO','BANCO NACIONAL DE DESENVOLVIMENTO ECONOMICO E SOCIAL - BNDES').
contract_source_location('doc_ocs_085_2020',275,pages([17])).
contract_provenance('c085_2020_main_00275','doc_ocs_085_2020',paragraphs([275])).
contract_provenance_page('c085_2020_main_00275','doc_ocs_085_2020',pages([17])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00276','CLAUSULA VIGESIMA —- FORO','Herilmar Pompennayer Fir “ernando Passer Lavrado ere Chete de Departamento re ATUDESET ~').
clause_of('c085_2020_main_00276','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',276,'CLAUSULA VIGESIMA —- FORO','Herilmar Pompennayer Fir “ernando Passer Lavrado ere Chete de Departamento re ATUDESET ~').
contract_source_location('doc_ocs_085_2020',276,pages([17])).
contract_provenance('c085_2020_main_00276','doc_ocs_085_2020',paragraphs([276])).
contract_provenance_page('c085_2020_main_00276','doc_ocs_085_2020',pages([17])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00277','CLAUSULA VIGESIMA —- FORO','IBM BRASIL — INDUSTRIA, MAQUINAS E SERVICOS LTDA. Dexgara B. Ruyter Roaergos{1-3 ICPF OSS 345 2) 33').
clause_of('c085_2020_main_00277','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',277,'CLAUSULA VIGESIMA —- FORO','IBM BRASIL — INDUSTRIA, MAQUINAS E SERVICOS LTDA. Dexgara B. Ruyter Roaergos{1-3 ICPF OSS 345 2) 33').
contract_source_location('doc_ocs_085_2020',277,pages([17])).
contract_provenance('c085_2020_main_00277','doc_ocs_085_2020',paragraphs([277])).
contract_provenance_page('c085_2020_main_00277','doc_ocs_085_2020',pages([17])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00278','CLAUSULA VIGESIMA —- FORO','Testemunhas: Woy Se NamelCPF 3 ptatr KEES) BK Nome/CPF: 026 5592 17-0Z (ed tw.').
clause_of('c085_2020_main_00278','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',278,'CLAUSULA VIGESIMA —- FORO','Testemunhas: Woy Se NamelCPF 3 ptatr KEES) BK Nome/CPF: 026 5592 17-0Z (ed tw.').
contract_source_location('doc_ocs_085_2020',278,pages([17])).
contract_provenance('c085_2020_main_00278','doc_ocs_085_2020',paragraphs([278])).
contract_provenance_page('c085_2020_main_00278','doc_ocs_085_2020',pages([17])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00279','CLAUSULA VIGESIMA —- FORO','O16 P32').
clause_of('c085_2020_main_00279','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',279,'CLAUSULA VIGESIMA —- FORO','O16 P32').
contract_source_location('doc_ocs_085_2020',279,pages([17])).
contract_provenance('c085_2020_main_00279','doc_ocs_085_2020',paragraphs([279])).
contract_provenance_page('c085_2020_main_00279','doc_ocs_085_2020',pages([17])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00280','CLAUSULA VIGESIMA —- FORO','Contratante. BNDES . Contratada. 1M BRASIL -INDUSTRIA, MAQUINAS E SERVIGOS LTDA').
clause_of('c085_2020_main_00280','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',280,'CLAUSULA VIGESIMA —- FORO','Contratante. BNDES . Contratada. 1M BRASIL -INDUSTRIA, MAQUINAS E SERVIGOS LTDA').
contract_source_location('doc_ocs_085_2020',280,pages([17])).
contract_provenance('c085_2020_main_00280','doc_ocs_085_2020',paragraphs([280])).
contract_provenance_page('c085_2020_main_00280','doc_ocs_085_2020',pages([17])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00281','CLAUSULA VIGESIMA —- FORO','A7N7').
clause_of('c085_2020_main_00281','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',281,'CLAUSULA VIGESIMA —- FORO','A7N7').
contract_source_location('doc_ocs_085_2020',281,pages([17])).
contract_provenance('c085_2020_main_00281','doc_ocs_085_2020',paragraphs([281])).
contract_provenance_page('c085_2020_main_00281','doc_ocs_085_2020',pages([17])).
contract_clause('contrato_ocs_085_2020','c085_2020_main_00282','CLAUSULA VIGESIMA —- FORO','Ana Paula Soeiro de Britto Advogada - OAB/Ru 137.559 AUAJULIC/GLICS').
clause_of('c085_2020_main_00282','contrato_ocs_085_2020').
contract_source_unit('doc_ocs_085_2020',282,'CLAUSULA VIGESIMA —- FORO','Ana Paula Soeiro de Britto Advogada - OAB/Ru 137.559 AUAJULIC/GLICS').
contract_source_location('doc_ocs_085_2020',282,pages([17])).
contract_provenance('c085_2020_main_00282','doc_ocs_085_2020',paragraphs([282])).
contract_provenance_page('c085_2020_main_00282','doc_ocs_085_2020',pages([17])).
contract_clause('contrato_ocs_085_2020','c085_2020_et_00001','Preambulo','Ac ANEXO 2 — ESPECIFICACOES TECNICAS Oa BNDES Classificagdo Controlado ate a cata de aprovagdo - Lei n® 12 527/11, art 7°. §3° Restrigae de Acesso Empresas do Sistema BNDES e IBM').
clause_of('c085_2020_et_00001','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',1,'Ac ANEXO 2 — ESPECIFICACOES TECNICAS Oa BNDES Classificagdo Controlado ate a cata de aprovagdo - Lei n® 12 527/11, art 7°. §3° Restrigae de Acesso Empresas do Sistema BNDES e IBM').
et_source_item('et_ocs_085_2020',1,'pagina_18').
et_source_location('et_ocs_085_2020',1,pages([18])).
et_specification('et_ocs_085_2020',1,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Ac ANEXO 2 — ESPECIFICACOES TECNICAS Oa BNDES Classificagdo Controlado ate a cata de aprovagdo - Lei n® 12 527/11, art 7°. §3° Restrigae de Acesso Empresas do Sistema BNDES e IBM').
et_provenance('c085_2020_et_00001','et_ocs_085_2020',paragraphs([1])).
et_provenance_page('c085_2020_et_00001','et_ocs_085_2020',pages([18])).
et_clause_scope('c085_2020_et_00001','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00002','Preambulo','ANEXO 2 A IP — ESPECIFICAGOES TECNICAS').
clause_of('c085_2020_et_00002','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',2,'ANEXO 2 A IP — ESPECIFICAGOES TECNICAS').
et_source_item('et_ocs_085_2020',2,'pagina_18').
et_source_location('et_ocs_085_2020',2,pages([18])).
et_specification('et_ocs_085_2020',2,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','ANEXO 2 A IP — ESPECIFICAGOES TECNICAS').
et_provenance('c085_2020_et_00002','et_ocs_085_2020',paragraphs([2])).
et_provenance_page('c085_2020_et_00002','et_ocs_085_2020',pages([18])).
et_clause_scope('c085_2020_et_00002','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00003','Preambulo','1 OBJETO').
clause_of('c085_2020_et_00003','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',3,'1 OBJETO').
et_source_item('et_ocs_085_2020',3,'pagina_18').
et_source_location('et_ocs_085_2020',3,pages([18])).
et_specification('et_ocs_085_2020',3,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','1 OBJETO').
et_provenance('c085_2020_et_00003','et_ocs_085_2020',paragraphs([3])).
et_provenance_page('c085_2020_et_00003','et_ocs_085_2020',pages([18])).
et_clause_scope('c085_2020_et_00003','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00004','Preambulo','Li. Aquisigao e instalagéo de solugao de processamento em ambiente de grande porte, com capacidade minima de 145 MSU, compreendendo Mainframe').
clause_of('c085_2020_et_00004','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',4,'Li. Aquisigao e instalagéo de solugao de processamento em ambiente de grande porte, com capacidade minima de 145 MSU, compreendendo Mainframe').
et_source_item('et_ocs_085_2020',4,'pagina_18').
et_source_location('et_ocs_085_2020',4,pages([18])).
et_specification('et_ocs_085_2020',4,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Li. Aquisigao e instalagéo de solugao de processamento em ambiente de grande porte, com capacidade minima de 145 MSU, compreendendo Mainframe').
et_provenance('c085_2020_et_00004','et_ocs_085_2020',paragraphs([4])).
et_provenance_page('c085_2020_et_00004','et_ocs_085_2020',pages([18])).
et_clause_scope('c085_2020_et_00004','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00005','Preambulo','principal e de contingéncia, com garantia de 36 meses').
clause_of('c085_2020_et_00005','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',5,'principal e de contingéncia, com garantia de 36 meses').
et_source_item('et_ocs_085_2020',5,'pagina_18').
et_source_location('et_ocs_085_2020',5,pages([18])).
et_specification('et_ocs_085_2020',5,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','principal e de contingéncia, com garantia de 36 meses').
et_provenance('c085_2020_et_00005','et_ocs_085_2020',paragraphs([5])).
et_provenance_page('c085_2020_et_00005','et_ocs_085_2020',pages([18])).
et_clause_scope('c085_2020_et_00005','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00006','ET 1.2','1.2 Contratacao do servico de manutencao aos equipamentos por até 60 meses').
clause_of('c085_2020_et_00006','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',6,'1.2 Contratacao do servico de manutencao aos equipamentos por até 60 meses').
et_source_item('et_ocs_085_2020',6,'1.2').
et_source_location('et_ocs_085_2020',6,pages([18])).
et_specification('et_ocs_085_2020',6,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','1.2 Contratacao do servico de manutencao aos equipamentos por até 60 meses').
et_provenance('c085_2020_et_00006','et_ocs_085_2020',paragraphs([6])).
et_provenance_page('c085_2020_et_00006','et_ocs_085_2020',pages([18])).
et_clause_scope('c085_2020_et_00006','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00007','ET 1.2','1,3. Contratagdo de cess3o de uso de ficenga dos softwares z/OS, COBOL, DITTO e seus componentes para capacidade de 145 MSU por 24 meses.').
clause_of('c085_2020_et_00007','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',7,'1,3. Contratagdo de cess3o de uso de ficenga dos softwares z/OS, COBOL, DITTO e seus componentes para capacidade de 145 MSU por 24 meses.').
et_source_item('et_ocs_085_2020',7,'pagina_18').
et_source_location('et_ocs_085_2020',7,pages([18])).
et_specification('et_ocs_085_2020',7,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','1,3. Contratagdo de cess3o de uso de ficenga dos softwares z/OS, COBOL, DITTO e seus componentes para capacidade de 145 MSU por 24 meses.').
et_provenance('c085_2020_et_00007','et_ocs_085_2020',paragraphs([7])).
et_provenance_page('c085_2020_et_00007','et_ocs_085_2020',pages([18])).
et_clause_scope('c085_2020_et_00007','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00008','ET 1.2','14 Contratacdo do servico de suporte técnico para o software Workload Scheduler Server (IWS) por 24 meses.').
clause_of('c085_2020_et_00008','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',8,'14 Contratacdo do servico de suporte técnico para o software Workload Scheduler Server (IWS) por 24 meses.').
et_source_item('et_ocs_085_2020',8,'pagina_18').
et_source_location('et_ocs_085_2020',8,pages([18])).
et_specification('et_ocs_085_2020',8,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','14 Contratacdo do servico de suporte técnico para o software Workload Scheduler Server (IWS) por 24 meses.').
et_provenance('c085_2020_et_00008','et_ocs_085_2020',paragraphs([8])).
et_provenance_page('c085_2020_et_00008','et_ocs_085_2020',pages([18])).
et_clause_scope('c085_2020_et_00008','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00009','ET 15','15. Contratagdo do servico de telessuporte para os softwares 2/OS, COBOL, DITTO, Workload Scheduler Server (IWS) e seus componentes por 24 meses').
clause_of('c085_2020_et_00009','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',9,'15. Contratagdo do servico de telessuporte para os softwares 2/OS, COBOL, DITTO, Workload Scheduler Server (IWS) e seus componentes por 24 meses').
et_source_item('et_ocs_085_2020',9,'15').
et_source_location('et_ocs_085_2020',9,pages([18])).
et_specification('et_ocs_085_2020',9,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','15. Contratagdo do servico de telessuporte para os softwares 2/OS, COBOL, DITTO, Workload Scheduler Server (IWS) e seus componentes por 24 meses').
et_provenance('c085_2020_et_00009','et_ocs_085_2020',paragraphs([9])).
et_provenance_page('c085_2020_et_00009','et_ocs_085_2020',pages([18])).
et_clause_scope('c085_2020_et_00009','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00010','ET 2','2. DESCRICAO DO OBJETO').
clause_of('c085_2020_et_00010','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',10,'2. DESCRICAO DO OBJETO').
et_source_item('et_ocs_085_2020',10,'2').
et_source_location('et_ocs_085_2020',10,pages([18])).
et_specification('et_ocs_085_2020',10,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2. DESCRICAO DO OBJETO').
et_provenance('c085_2020_et_00010','et_ocs_085_2020',paragraphs([10])).
et_provenance_page('c085_2020_et_00010','et_ocs_085_2020',pages([18])).
et_clause_scope('c085_2020_et_00010','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00011','ET 2.1','2.1. soLucAO DE PROCESSAMENTO DE AMBIENTE DE GRANDE PORTE').
clause_of('c085_2020_et_00011','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',11,'2.1. soLucAO DE PROCESSAMENTO DE AMBIENTE DE GRANDE PORTE').
et_source_item('et_ocs_085_2020',11,'2.1').
et_source_location('et_ocs_085_2020',11,pages([18])).
et_specification('et_ocs_085_2020',11,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.1. soLucAO DE PROCESSAMENTO DE AMBIENTE DE GRANDE PORTE').
et_provenance('c085_2020_et_00011','et_ocs_085_2020',paragraphs([11])).
et_provenance_page('c085_2020_et_00011','et_ocs_085_2020',pages([18])).
et_clause_scope('c085_2020_et_00011','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00012','ET 2.1.1','2.1.1. A solugdo de processamento de ambiente de grande porte deve ser composta por Mainframe principal e de contingéncia, ambos do tipo IBM Mainframe').
clause_of('c085_2020_et_00012','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',12,'2.1.1. A solugdo de processamento de ambiente de grande porte deve ser composta por Mainframe principal e de contingéncia, ambos do tipo IBM Mainframe').
et_source_item('et_ocs_085_2020',12,'2.1.1').
et_source_location('et_ocs_085_2020',12,pages([18])).
et_specification('et_ocs_085_2020',12,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.1.1. A solugdo de processamento de ambiente de grande porte deve ser composta por Mainframe principal e de contingéncia, ambos do tipo IBM Mainframe').
et_provenance('c085_2020_et_00012','et_ocs_085_2020',paragraphs([12])).
et_provenance_page('c085_2020_et_00012','et_ocs_085_2020',pages([18])).
et_clause_scope('c085_2020_et_00012','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00013','ET 2.1.1','Business Class, modelo 214-2R1-3907-2R1 ou superior.').
clause_of('c085_2020_et_00013','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',13,'Business Class, modelo 214-2R1-3907-2R1 ou superior.').
et_source_item('et_ocs_085_2020',13,'pagina_18').
et_source_location('et_ocs_085_2020',13,pages([18])).
et_specification('et_ocs_085_2020',13,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Business Class, modelo 214-2R1-3907-2R1 ou superior.').
et_provenance('c085_2020_et_00013','et_ocs_085_2020',paragraphs([13])).
et_provenance_page('c085_2020_et_00013','et_ocs_085_2020',pages([18])).
et_clause_scope('c085_2020_et_00013','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00014','ET 21.2','21.2. O Mainframe principal deve ser do tipo IBM Mainframe Business Class, modelo 214-ZR1-3907-NO3, ou superior, ter capacidade de processamento minimo de 145 (cento e quarenta e cinco) MSU e 1.166 (um mil, cento e sessenta & seis) MIPS').
clause_of('c085_2020_et_00014','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',14,'21.2. O Mainframe principal deve ser do tipo IBM Mainframe Business Class, modelo 214-ZR1-3907-NO3, ou superior, ter capacidade de processamento minimo de 145 (cento e quarenta e cinco) MSU e 1.166 (um mil, cento e sessenta & seis) MIPS').
et_source_item('et_ocs_085_2020',14,'21.2').
et_source_location('et_ocs_085_2020',14,pages([18])).
et_specification('et_ocs_085_2020',14,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','21.2. O Mainframe principal deve ser do tipo IBM Mainframe Business Class, modelo 214-ZR1-3907-NO3, ou superior, ter capacidade de processamento minimo de 145 (cento e quarenta e cinco) MSU e 1.166 (um mil, cento e sessenta & seis) MIPS').
et_provenance('c085_2020_et_00014','et_ocs_085_2020',paragraphs([14])).
et_provenance_page('c085_2020_et_00014','et_ocs_085_2020',pages([18])).
et_clause_scope('c085_2020_et_00014','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00015','ET 2.1.3','2.1.3. O Mainframe de contingéncia deve ser do tipo IBM Business Class, modelo z14- 2R1-3907-A01 ¢ ter a mesma capacidade do principal ficenciada como CBU (Capacity BackUp), 0 que permite:').
clause_of('c085_2020_et_00015','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',15,'2.1.3. O Mainframe de contingéncia deve ser do tipo IBM Business Class, modelo z14- 2R1-3907-A01 ¢ ter a mesma capacidade do principal ficenciada como CBU (Capacity BackUp), 0 que permite:').
et_source_item('et_ocs_085_2020',15,'2.1.3').
et_source_location('et_ocs_085_2020',15,pages([18])).
et_specification('et_ocs_085_2020',15,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.1.3. O Mainframe de contingéncia deve ser do tipo IBM Business Class, modelo z14- 2R1-3907-A01 ¢ ter a mesma capacidade do principal ficenciada como CBU (Capacity BackUp), 0 que permite:').
et_provenance('c085_2020_et_00015','et_ocs_085_2020',paragraphs([15])).
et_provenance_page('c085_2020_et_00015','et_ocs_085_2020',pages([18])).
et_clause_scope('c085_2020_et_00015','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00016','ET 2.1.3.1','2.1.3.1. Ser ativado para substituir o processamento do Mainframe principal por até cinco vezes durante a vigéncia do contrato. Essa ativagao permite o uso do Mainframe por até trés meses, totalizando o limite de uso de até 15 meses durante a vigéncia do contrato.').
clause_of('c085_2020_et_00016','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',16,'2.1.3.1. Ser ativado para substituir o processamento do Mainframe principal por até cinco vezes durante a vigéncia do contrato. Essa ativagao permite o uso do Mainframe por até trés meses, totalizando o limite de uso de até 15 meses durante a vigéncia do contrato.').
et_source_item('et_ocs_085_2020',16,'2.1.3.1').
et_source_location('et_ocs_085_2020',16,pages([18])).
et_specification('et_ocs_085_2020',16,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.1.3.1. Ser ativado para substituir o processamento do Mainframe principal por até cinco vezes durante a vigéncia do contrato. Essa ativagao permite o uso do Mainframe por até trés meses, totalizando o limite de uso de até 15 meses durante a vigéncia do contrato.').
et_provenance('c085_2020_et_00016','et_ocs_085_2020',paragraphs([16])).
et_provenance_page('c085_2020_et_00016','et_ocs_085_2020',pages([18])).
et_clause_scope('c085_2020_et_00016','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00017','ET 2.1.3.1','Pagina 1 de 21').
clause_of('c085_2020_et_00017','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',17,'Pagina 1 de 21').
et_source_item('et_ocs_085_2020',17,'pagina_18').
et_source_location('et_ocs_085_2020',17,pages([18])).
et_specification('et_ocs_085_2020',17,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Pagina 1 de 21').
et_provenance('c085_2020_et_00017','et_ocs_085_2020',paragraphs([17])).
et_provenance_page('c085_2020_et_00017','et_ocs_085_2020',pages([18])).
et_clause_scope('c085_2020_et_00017','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00018','ET 2.1.3.1','@: BNIDES').
clause_of('c085_2020_et_00018','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',18,'@: BNIDES').
et_source_item('et_ocs_085_2020',18,'pagina_19').
et_source_location('et_ocs_085_2020',18,pages([19])).
et_specification('et_ocs_085_2020',18,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','@: BNIDES').
et_provenance('c085_2020_et_00018','et_ocs_085_2020',paragraphs([18])).
et_provenance_page('c085_2020_et_00018','et_ocs_085_2020',pages([19])).
et_clause_scope('c085_2020_et_00018','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00019','ET 2.1.3.2','2.1.3.2.').
clause_of('c085_2020_et_00019','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',19,'2.1.3.2.').
et_source_item('et_ocs_085_2020',19,'2.1.3.2').
et_source_location('et_ocs_085_2020',19,pages([19])).
et_specification('et_ocs_085_2020',19,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.1.3.2.').
et_provenance('c085_2020_et_00019','et_ocs_085_2020',paragraphs([19])).
et_provenance_page('c085_2020_et_00019','et_ocs_085_2020',pages([19])).
et_clause_scope('c085_2020_et_00019','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00020','ET 2.1.3','2.1.3.3').
clause_of('c085_2020_et_00020','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',20,'2.1.3.3').
et_source_item('et_ocs_085_2020',20,'2.1.3').
et_source_location('et_ocs_085_2020',20,pages([19])).
et_specification('et_ocs_085_2020',20,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.1.3.3').
et_provenance('c085_2020_et_00020','et_ocs_085_2020',paragraphs([20])).
et_provenance_page('c085_2020_et_00020','et_ocs_085_2020',pages([19])).
et_clause_scope('c085_2020_et_00020','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00021','ET 2.1.3','ANEXO 2 - ESPECIFICACOES TECNICAS Classificagao Controtado ate a data de aprovacdo -Lein® $2 527/17 amt T™! 63" Restn¢ao de Acessa Empresas do Sistema BNDES e IBM Ser ativado para realizagdo de testes por ate 50 vezes durante a vigéncia do contrato. Essa ativacdo permite o uso do Mainframe para testes por até 10 dias, totalizando o limite de uso de até 500 dias durante a vigéncia do contrato').
clause_of('c085_2020_et_00021','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',21,'ANEXO 2 - ESPECIFICACOES TECNICAS Classificagao Controtado ate a data de aprovacdo -Lein® $2 527/17 amt T™! 63" Restn¢ao de Acessa Empresas do Sistema BNDES e IBM Ser ativado para realizagdo de testes por ate 50 vezes durante a vigéncia do contrato. Essa ativacdo permite o uso do Mainframe para testes por até 10 dias, totalizando o limite de uso de até 500 dias durante a vigéncia do contrato').
et_source_item('et_ocs_085_2020',21,'pagina_19').
et_source_location('et_ocs_085_2020',21,pages([19])).
et_specification('et_ocs_085_2020',21,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','ANEXO 2 - ESPECIFICACOES TECNICAS Classificagao Controtado ate a data de aprovacdo -Lein® $2 527/17 amt T™! 63" Restn¢ao de Acessa Empresas do Sistema BNDES e IBM Ser ativado para realizagdo de testes por ate 50 vezes durante a vigéncia do contrato. Essa ativacdo permite o uso do Mainframe para testes por até 10 dias, totalizando o limite de uso de até 500 dias durante a vigéncia do contrato').
et_provenance('c085_2020_et_00021','et_ocs_085_2020',paragraphs([21])).
et_provenance_page('c085_2020_et_00021','et_ocs_085_2020',pages([19])).
et_clause_scope('c085_2020_et_00021','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00022','ET 2.1.3','Apesar da capacidade licenciada como CBU, assim como o Mainframe principal, o Mainframe de contingéncta também deve constituir um bem patrimonial da BNDCS, por isso, mesmo apds © encerramento do').
clause_of('c085_2020_et_00022','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',22,'Apesar da capacidade licenciada como CBU, assim como o Mainframe principal, o Mainframe de contingéncta também deve constituir um bem patrimonial da BNDCS, por isso, mesmo apds © encerramento do').
et_source_item('et_ocs_085_2020',22,'pagina_19').
et_source_location('et_ocs_085_2020',22,pages([19])).
et_specification('et_ocs_085_2020',22,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Apesar da capacidade licenciada como CBU, assim como o Mainframe principal, o Mainframe de contingéncta também deve constituir um bem patrimonial da BNDCS, por isso, mesmo apds © encerramento do').
et_provenance('c085_2020_et_00022','et_ocs_085_2020',paragraphs([22])).
et_provenance_page('c085_2020_et_00022','et_ocs_085_2020',pages([19])).
et_clause_scope('c085_2020_et_00022','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00023','ET 2.1.3','contrato, continuaré como ativo do BNDES.').
clause_of('c085_2020_et_00023','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',23,'contrato, continuaré como ativo do BNDES.').
et_source_item('et_ocs_085_2020',23,'pagina_19').
et_source_location('et_ocs_085_2020',23,pages([19])).
et_specification('et_ocs_085_2020',23,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','contrato, continuaré como ativo do BNDES.').
et_provenance('c085_2020_et_00023','et_ocs_085_2020',paragraphs([23])).
et_provenance_page('c085_2020_et_00023','et_ocs_085_2020',pages([19])).
et_clause_scope('c085_2020_et_00023','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00024','ET 2.1.4','2.1.4, Cada Mainframe deve possuir, no minimo, as seguintes caracteristicas técnicas').
clause_of('c085_2020_et_00024','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',24,'2.1.4, Cada Mainframe deve possuir, no minimo, as seguintes caracteristicas técnicas').
et_source_item('et_ocs_085_2020',24,'2.1.4').
et_source_location('et_ocs_085_2020',24,pages([19])).
et_specification('et_ocs_085_2020',24,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.1.4, Cada Mainframe deve possuir, no minimo, as seguintes caracteristicas técnicas').
et_provenance('c085_2020_et_00024','et_ocs_085_2020',paragraphs([24])).
et_provenance_page('c085_2020_et_00024','et_ocs_085_2020',pages([19])).
et_clause_scope('c085_2020_et_00024','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00025','ET 2.1.4.1','2.1.4.1. Ser novo e possuir 36 meses de garantia do fabricante').
clause_of('c085_2020_et_00025','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',25,'2.1.4.1. Ser novo e possuir 36 meses de garantia do fabricante').
et_source_item('et_ocs_085_2020',25,'2.1.4.1').
et_source_location('et_ocs_085_2020',25,pages([19])).
et_specification('et_ocs_085_2020',25,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.1.4.1. Ser novo e possuir 36 meses de garantia do fabricante').
et_provenance('c085_2020_et_00025','et_ocs_085_2020',paragraphs([25])).
et_provenance_page('c085_2020_et_00025','et_ocs_085_2020',pages([19])).
et_clause_scope('c085_2020_et_00025','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00026','ET 2.1.4.2','2.1.4.2. Ser compativel com a arquitetura de Mainframes [BM System 2.').
clause_of('c085_2020_et_00026','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',26,'2.1.4.2. Ser compativel com a arquitetura de Mainframes [BM System 2.').
et_source_item('et_ocs_085_2020',26,'2.1.4.2').
et_source_location('et_ocs_085_2020',26,pages([19])).
et_specification('et_ocs_085_2020',26,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.1.4.2. Ser compativel com a arquitetura de Mainframes [BM System 2.').
et_provenance('c085_2020_et_00026','et_ocs_085_2020',paragraphs([26])).
et_provenance_page('c085_2020_et_00026','et_ocs_085_2020',pages([19])).
et_clause_scope('c085_2020_et_00026','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00027','ET 2.1.4.3','2.1.4.3. Ser compativel com o sistema operacional 2/OS, versdo 2 2 ou superior, em modo LPAR (PR/SM}.').
clause_of('c085_2020_et_00027','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',27,'2.1.4.3. Ser compativel com o sistema operacional 2/OS, versdo 2 2 ou superior, em modo LPAR (PR/SM}.').
et_source_item('et_ocs_085_2020',27,'2.1.4.3').
et_source_location('et_ocs_085_2020',27,pages([19])).
et_specification('et_ocs_085_2020',27,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.1.4.3. Ser compativel com o sistema operacional 2/OS, versdo 2 2 ou superior, em modo LPAR (PR/SM}.').
et_provenance('c085_2020_et_00027','et_ocs_085_2020',paragraphs([27])).
et_provenance_page('c085_2020_et_00027','et_ocs_085_2020',pages([19])).
et_clause_scope('c085_2020_et_00027','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00028','ET 2.1.4.4','2.1.4.4. Permitir a definigao por hardware de no minimo 10 partigdes logicas independentes (LPARs}').
clause_of('c085_2020_et_00028','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',28,'2.1.4.4. Permitir a definigao por hardware de no minimo 10 partigdes logicas independentes (LPARs}').
et_source_item('et_ocs_085_2020',28,'2.1.4.4').
et_source_location('et_ocs_085_2020',28,pages([19])).
et_specification('et_ocs_085_2020',28,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.1.4.4. Permitir a definigao por hardware de no minimo 10 partigdes logicas independentes (LPARs}').
et_provenance('c085_2020_et_00028','et_ocs_085_2020',paragraphs([28])).
et_provenance_page('c085_2020_et_00028','et_ocs_085_2020',pages([19])).
et_clause_scope('c085_2020_et_00028','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00029','ET 2.1.4.5','2.1.4.5. Possuir 64 gigabytes de meméria principal! ativa e disponivel para uso nas LPARs.').
clause_of('c085_2020_et_00029','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',29,'2.1.4.5. Possuir 64 gigabytes de meméria principal! ativa e disponivel para uso nas LPARs.').
et_source_item('et_ocs_085_2020',29,'2.1.4.5').
et_source_location('et_ocs_085_2020',29,pages([19])).
et_specification('et_ocs_085_2020',29,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.1.4.5. Possuir 64 gigabytes de meméria principal! ativa e disponivel para uso nas LPARs.').
et_provenance('c085_2020_et_00029','et_ocs_085_2020',paragraphs([29])).
et_provenance_page('c085_2020_et_00029','et_ocs_085_2020',pages([19])).
et_clause_scope('c085_2020_et_00029','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00030','ET 2.1.4.6','2.1.4.6. Possuir os processadares listados na tabela a seguir {ou superiores), todos independentes um das outros: Quantidade | Tipo : 3 cp Para uso geral, totalizando, no minima de 145 MSU e 1 166 MIPS 1 ZuP Para processamento de cargas especials, sem nenhum tipo de controie de capacidade aplicado (ex capping) 2 | SAP (System Assist Processor) — L ss Papiria 2 de 2h Elaboratio por: Revisado por: Sergio Oddone Marcio doy’ Sathos Fernandes Felipe Gusty de Rega Pinto Rodnge Sundes Camara Lean Anansta de Sistemas ATROESF TOPRO Anarsta de SSlemas ATIDE SE TGPRO Coc deraatt te A ATINESE Dt PRUs erent ATEDESET OPK Mar fake Mat 653054 Ma 7a, a Mote cele').
clause_of('c085_2020_et_00030','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',30,'2.1.4.6. Possuir os processadares listados na tabela a seguir {ou superiores), todos independentes um das outros: Quantidade | Tipo : 3 cp Para uso geral, totalizando, no minima de 145 MSU e 1 166 MIPS 1 ZuP Para processamento de cargas especials, sem nenhum tipo de controie de capacidade aplicado (ex capping) 2 | SAP (System Assist Processor) — L ss Papiria 2 de 2h Elaboratio por: Revisado por: Sergio Oddone Marcio doy’ Sathos Fernandes Felipe Gusty de Rega Pinto Rodnge Sundes Camara Lean Anansta de Sistemas ATROESF TOPRO Anarsta de SSlemas ATIDE SE TGPRO Coc deraatt te A ATINESE Dt PRUs erent ATEDESET OPK Mar fake Mat 653054 Ma 7a, a Mote cele').
et_source_item('et_ocs_085_2020',30,'2.1.4.6').
et_source_location('et_ocs_085_2020',30,pages([19])).
et_specification('et_ocs_085_2020',30,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.1.4.6. Possuir os processadares listados na tabela a seguir {ou superiores), todos independentes um das outros: Quantidade | Tipo : 3 cp Para uso geral, totalizando, no minima de 145 MSU e 1 166 MIPS 1 ZuP Para processamento de cargas especials, sem nenhum tipo de controie de capacidade aplicado (ex capping) 2 | SAP (System Assist Processor) — L ss Papiria 2 de 2h Elaboratio por: Revisado por: Sergio Oddone Marcio doy’ Sathos Fernandes Felipe Gusty de Rega Pinto Rodnge Sundes Camara Lean Anansta de Sistemas ATROESF TOPRO Anarsta de SSlemas ATIDE SE TGPRO Coc deraatt te A ATINESE Dt PRUs erent ATEDESET OPK Mar fake Mat 653054 Ma 7a, a Mote cele').
et_provenance('c085_2020_et_00030','et_ocs_085_2020',paragraphs([30])).
et_provenance_page('c085_2020_et_00030','et_ocs_085_2020',pages([19])).
et_clause_scope('c085_2020_et_00030','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00031','ET 2.1.4.6','“ve').
clause_of('c085_2020_et_00031','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',31,'“ve').
et_source_item('et_ocs_085_2020',31,'pagina_19').
et_source_location('et_ocs_085_2020',31,pages([19])).
et_specification('et_ocs_085_2020',31,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','“ve').
et_provenance('c085_2020_et_00031','et_ocs_085_2020',paragraphs([31])).
et_provenance_page('c085_2020_et_00031','et_ocs_085_2020',pages([19])).
et_clause_scope('c085_2020_et_00031','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00032','ET 2.1.4.6','we').
clause_of('c085_2020_et_00032','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',32,'we').
et_source_item('et_ocs_085_2020',32,'pagina_19').
et_source_location('et_ocs_085_2020',32,pages([19])).
et_specification('et_ocs_085_2020',32,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','we').
et_provenance('c085_2020_et_00032','et_ocs_085_2020',paragraphs([32])).
et_provenance_page('c085_2020_et_00032','et_ocs_085_2020',pages([19])).
et_clause_scope('c085_2020_et_00032','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00033','ET 2.1.4.6','an ANEXO 2 - ESPECIFIGACOES TECNICAS Ds BNDES Classficagao Controiado ate a data de aprovagao - Len? 12 527411 art 7%, §3° Restri¢da de Acesso Empresas do Sistema BNDES ¢ IBM').
clause_of('c085_2020_et_00033','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',33,'an ANEXO 2 - ESPECIFIGACOES TECNICAS Ds BNDES Classficagao Controiado ate a data de aprovagao - Len? 12 527411 art 7%, §3° Restri¢da de Acesso Empresas do Sistema BNDES ¢ IBM').
et_source_item('et_ocs_085_2020',33,'pagina_20').
et_source_location('et_ocs_085_2020',33,pages([20])).
et_specification('et_ocs_085_2020',33,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','an ANEXO 2 - ESPECIFIGACOES TECNICAS Ds BNDES Classficagao Controiado ate a data de aprovagao - Len? 12 527411 art 7%, §3° Restri¢da de Acesso Empresas do Sistema BNDES ¢ IBM').
et_provenance('c085_2020_et_00033','et_ocs_085_2020',paragraphs([33])).
et_provenance_page('c085_2020_et_00033','et_ocs_085_2020',pages([20])).
et_clause_scope('c085_2020_et_00033','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00034','ET 21.4.7','21.4.7. Permitir a reconfiguracao lagica de memoria e canals entre as LPARs existentes, sem a paralisagao dos sistemas operacionals carregados').
clause_of('c085_2020_et_00034','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',34,'21.4.7. Permitir a reconfiguracao lagica de memoria e canals entre as LPARs existentes, sem a paralisagao dos sistemas operacionals carregados').
et_source_item('et_ocs_085_2020',34,'21.4.7').
et_source_location('et_ocs_085_2020',34,pages([20])).
et_specification('et_ocs_085_2020',34,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','21.4.7. Permitir a reconfiguracao lagica de memoria e canals entre as LPARs existentes, sem a paralisagao dos sistemas operacionals carregados').
et_provenance('c085_2020_et_00034','et_ocs_085_2020',paragraphs([34])).
et_provenance_page('c085_2020_et_00034','et_ocs_085_2020',pages([20])).
et_clause_scope('c085_2020_et_00034','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00035','ET 21.4.7','nestas,').
clause_of('c085_2020_et_00035','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',35,'nestas,').
et_source_item('et_ocs_085_2020',35,'pagina_20').
et_source_location('et_ocs_085_2020',35,pages([20])).
et_specification('et_ocs_085_2020',35,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','nestas,').
et_provenance('c085_2020_et_00035','et_ocs_085_2020',paragraphs([35])).
et_provenance_page('c085_2020_et_00035','et_ocs_085_2020',pages([20])).
et_clause_scope('c085_2020_et_00035','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00036','ET 21.48','21.48 Possuir recurso que possibilite a utilzagdo de um mesmo canal por todas as particées logicas configuradas no equipamento (EMIF ou').
clause_of('c085_2020_et_00036','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',36,'21.48 Possuir recurso que possibilite a utilzagdo de um mesmo canal por todas as particées logicas configuradas no equipamento (EMIF ou').
et_source_item('et_ocs_085_2020',36,'21.48').
et_source_location('et_ocs_085_2020',36,pages([20])).
et_specification('et_ocs_085_2020',36,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','21.48 Possuir recurso que possibilite a utilzagdo de um mesmo canal por todas as particées logicas configuradas no equipamento (EMIF ou').
et_provenance('c085_2020_et_00036','et_ocs_085_2020',paragraphs([36])).
et_provenance_page('c085_2020_et_00036','et_ocs_085_2020',pages([20])).
et_clause_scope('c085_2020_et_00036','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00037','ET 21.48','equivalente},').
clause_of('c085_2020_et_00037','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',37,'equivalente},').
et_source_item('et_ocs_085_2020',37,'pagina_20').
et_source_location('et_ocs_085_2020',37,pages([20])).
et_specification('et_ocs_085_2020',37,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','equivalente},').
et_provenance('c085_2020_et_00037','et_ocs_085_2020',paragraphs([37])).
et_provenance_page('c085_2020_et_00037','et_ocs_085_2020',pages([20])).
et_clause_scope('c085_2020_et_00037','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00038','ET 2.1.4.9','2.1.4.9. Praver alta disponibilidade, através da redundancia dos seguintes componentes processador, fontes de almentacao e sistemas de').
clause_of('c085_2020_et_00038','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',38,'2.1.4.9. Praver alta disponibilidade, através da redundancia dos seguintes componentes processador, fontes de almentacao e sistemas de').
et_source_item('et_ocs_085_2020',38,'2.1.4.9').
et_source_location('et_ocs_085_2020',38,pages([20])).
et_specification('et_ocs_085_2020',38,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.1.4.9. Praver alta disponibilidade, através da redundancia dos seguintes componentes processador, fontes de almentacao e sistemas de').
et_provenance('c085_2020_et_00038','et_ocs_085_2020',paragraphs([38])).
et_provenance_page('c085_2020_et_00038','et_ocs_085_2020',pages([20])).
et_clause_scope('c085_2020_et_00038','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00039','ET 2.1.4.9','ventilagao;').
clause_of('c085_2020_et_00039','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',39,'ventilagao;').
et_source_item('et_ocs_085_2020',39,'pagina_20').
et_source_location('et_ocs_085_2020',39,pages([20])).
et_specification('et_ocs_085_2020',39,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','ventilagao;').
et_provenance('c085_2020_et_00039','et_ocs_085_2020',paragraphs([39])).
et_provenance_page('c085_2020_et_00039','et_ocs_085_2020',pages([20])).
et_clause_scope('c085_2020_et_00039','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00040','ET 2.1.4.10','2.1.4.10.Admitir ahmentagdo eletrica a partir de duas fontes externas independentes, operando com tenses entre 200 e 220 valts, em corrente alternada com frequéncia de 60H2 Em caso de falha de uma das fontes ou em caso de interrup¢ao de alimentacao eletrica em uma das fontes, o equipamento devera continuar funcionando;').
clause_of('c085_2020_et_00040','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',40,'2.1.4.10.Admitir ahmentagdo eletrica a partir de duas fontes externas independentes, operando com tenses entre 200 e 220 valts, em corrente alternada com frequéncia de 60H2 Em caso de falha de uma das fontes ou em caso de interrup¢ao de alimentacao eletrica em uma das fontes, o equipamento devera continuar funcionando;').
et_source_item('et_ocs_085_2020',40,'2.1.4.10').
et_source_location('et_ocs_085_2020',40,pages([20])).
et_specification('et_ocs_085_2020',40,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.1.4.10.Admitir ahmentagdo eletrica a partir de duas fontes externas independentes, operando com tenses entre 200 e 220 valts, em corrente alternada com frequéncia de 60H2 Em caso de falha de uma das fontes ou em caso de interrup¢ao de alimentacao eletrica em uma das fontes, o equipamento devera continuar funcionando;').
et_provenance('c085_2020_et_00040','et_ocs_085_2020',paragraphs([40])).
et_provenance_page('c085_2020_et_00040','et_ocs_085_2020',pages([20])).
et_clause_scope('c085_2020_et_00040','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00041','ET 2.1.4.10','24411 Ter os recursos técnicos necessarios, reconhecidos e aceitos pela IBM, que permitam o licenciamento @ subscriggo de softwares nas modalidades Workload license Charge (WLC) @ Monthly License Charge (MLC).').
clause_of('c085_2020_et_00041','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',41,'24411 Ter os recursos técnicos necessarios, reconhecidos e aceitos pela IBM, que permitam o licenciamento @ subscriggo de softwares nas modalidades Workload license Charge (WLC) @ Monthly License Charge (MLC).').
et_source_item('et_ocs_085_2020',41,'pagina_20').
et_source_location('et_ocs_085_2020',41,pages([20])).
et_specification('et_ocs_085_2020',41,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','24411 Ter os recursos técnicos necessarios, reconhecidos e aceitos pela IBM, que permitam o licenciamento @ subscriggo de softwares nas modalidades Workload license Charge (WLC) @ Monthly License Charge (MLC).').
et_provenance('c085_2020_et_00041','et_ocs_085_2020',paragraphs([41])).
et_provenance_page('c085_2020_et_00041','et_ocs_085_2020',pages([20])).
et_clause_scope('c085_2020_et_00041','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00042','ET 2.1.4.10','215 Os Mainframes devem possuir as conexdes listadas (ou superiores) nas tabelas').
clause_of('c085_2020_et_00042','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',42,'215 Os Mainframes devem possuir as conexdes listadas (ou superiores) nas tabelas').
et_source_item('et_ocs_085_2020',42,'pagina_20').
et_source_location('et_ocs_085_2020',42,pages([20])).
et_specification('et_ocs_085_2020',42,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','215 Os Mainframes devem possuir as conexdes listadas (ou superiores) nas tabelas').
et_provenance('c085_2020_et_00042','et_ocs_085_2020',paragraphs([42])).
et_provenance_page('c085_2020_et_00042','et_ocs_085_2020',pages([20])).
et_clause_scope('c085_2020_et_00042','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00043','ET 2.1.4.10','a seguir.').
clause_of('c085_2020_et_00043','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',43,'a seguir.').
et_source_item('et_ocs_085_2020',43,'pagina_20').
et_source_location('et_ocs_085_2020',43,pages([20])).
et_specification('et_ocs_085_2020',43,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','a seguir.').
et_provenance('c085_2020_et_00043','et_ocs_085_2020',paragraphs([43])).
et_provenance_page('c085_2020_et_00043','et_ocs_085_2020',pages([20])).
et_clause_scope('c085_2020_et_00043','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00044','ET 2.1.5.1','2.1.5.1. Para o Mainframe principal:').
clause_of('c085_2020_et_00044','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',44,'2.1.5.1. Para o Mainframe principal:').
et_source_item('et_ocs_085_2020',44,'2.1.5.1').
et_source_location('et_ocs_085_2020',44,pages([20])).
et_specification('et_ocs_085_2020',44,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.1.5.1. Para o Mainframe principal:').
et_provenance('c085_2020_et_00044','et_ocs_085_2020',paragraphs([44])).
et_provenance_page('c085_2020_et_00044','et_ocs_085_2020',pages([20])).
et_clause_scope('c085_2020_et_00044','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00045','ET 2.1.5.1','pees neni cee an | | Quantidade | Tipo i anna Ce ed 12 OSA-Express6S 10 GbE Ethernet | Para acesso a rede do BNDES | a —- { 12 OSA-Express6S 1000BASE-T (2 placas) '' i | Configurada como ICC {integrated Console Controiler), paca ! rede de consoles e terminals Mainframe. }- — - _ - _— | 6 OSA-Express6S LOOOBASE-T | i Dispostas em placas independentes de 2 portas cada, para | | | acesso a rede | Pagina 3de 2t').
clause_of('c085_2020_et_00045','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',45,'pees neni cee an | | Quantidade | Tipo i anna Ce ed 12 OSA-Express6S 10 GbE Ethernet | Para acesso a rede do BNDES | a —- { 12 OSA-Express6S 1000BASE-T (2 placas) '' i | Configurada como ICC {integrated Console Controiler), paca ! rede de consoles e terminals Mainframe. }- — - _ - _— | 6 OSA-Express6S LOOOBASE-T | i Dispostas em placas independentes de 2 portas cada, para | | | acesso a rede | Pagina 3de 2t').
et_source_item('et_ocs_085_2020',45,'pagina_20').
et_source_location('et_ocs_085_2020',45,pages([20])).
et_specification('et_ocs_085_2020',45,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','pees neni cee an | | Quantidade | Tipo i anna Ce ed 12 OSA-Express6S 10 GbE Ethernet | Para acesso a rede do BNDES | a —- { 12 OSA-Express6S 1000BASE-T (2 placas) '' i | Configurada como ICC {integrated Console Controiler), paca ! rede de consoles e terminals Mainframe. }- — - _ - _— | 6 OSA-Express6S LOOOBASE-T | i Dispostas em placas independentes de 2 portas cada, para | | | acesso a rede | Pagina 3de 2t').
et_provenance('c085_2020_et_00045','et_ocs_085_2020',paragraphs([45])).
et_provenance_page('c085_2020_et_00045','et_ocs_085_2020',pages([20])).
et_clause_scope('c085_2020_et_00045','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00046','ET 2.1.5.1','©: BNDES').
clause_of('c085_2020_et_00046','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',46,'©: BNDES').
et_source_item('et_ocs_085_2020',46,'pagina_21').
et_source_location('et_ocs_085_2020',46,pages([21])).
et_specification('et_ocs_085_2020',46,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','©: BNDES').
et_provenance('c085_2020_et_00046','et_ocs_085_2020',paragraphs([46])).
et_provenance_page('c085_2020_et_00046','et_ocs_085_2020',pages([21])).
et_clause_scope('c085_2020_et_00046','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00047','ET 2.1.5.1','ANEXO ? - FSPECIFICACGES TECNICAS').
clause_of('c085_2020_et_00047','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',47,'ANEXO ? - FSPECIFICACGES TECNICAS').
et_source_item('et_ocs_085_2020',47,'pagina_21').
et_source_location('et_ocs_085_2020',47,pages([21])).
et_specification('et_ocs_085_2020',47,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','ANEXO ? - FSPECIFICACGES TECNICAS').
et_provenance('c085_2020_et_00047','et_ocs_085_2020',paragraphs([47])).
et_provenance_page('c085_2020_et_00047','et_ocs_085_2020',pages([21])).
et_clause_scope('c085_2020_et_00047','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00048','ET 2.1.5.1','Classificagao Controlado até a data de aprovagao - Lene" 12 527/14 an 7 §3"').
clause_of('c085_2020_et_00048','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',48,'Classificagao Controlado até a data de aprovagao - Lene" 12 527/14 an 7 §3"').
et_source_item('et_ocs_085_2020',48,'pagina_21').
et_source_location('et_ocs_085_2020',48,pages([21])).
et_specification('et_ocs_085_2020',48,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Classificagao Controlado até a data de aprovagao - Lene" 12 527/14 an 7 §3"').
et_provenance('c085_2020_et_00048','et_ocs_085_2020',paragraphs([48])).
et_provenance_page('c085_2020_et_00048','et_ocs_085_2020',pages([21])).
et_clause_scope('c085_2020_et_00048','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00049','ET 2.1.5.1','Resirigac de Acesso Empresas do Sistema BNDES e IBM').
clause_of('c085_2020_et_00049','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',49,'Resirigac de Acesso Empresas do Sistema BNDES e IBM').
et_source_item('et_ocs_085_2020',49,'pagina_21').
et_source_location('et_ocs_085_2020',49,pages([21])).
et_specification('et_ocs_085_2020',49,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Resirigac de Acesso Empresas do Sistema BNDES e IBM').
et_provenance('c085_2020_et_00049','et_ocs_085_2020',paragraphs([49])).
et_provenance_page('c085_2020_et_00049','et_ocs_085_2020',pages([21])).
et_clause_scope('c085_2020_et_00049','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00050','ET 2.1.5.1','Quantidade').
clause_of('c085_2020_et_00050','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',50,'Quantidade').
et_source_item('et_ocs_085_2020',50,'pagina_21').
et_source_location('et_ocs_085_2020',50,pages([21])).
et_specification('et_ocs_085_2020',50,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Quantidade').
et_provenance('c085_2020_et_00050','et_ocs_085_2020',paragraphs([50])).
et_provenance_page('c085_2020_et_00050','et_ocs_085_2020',pages([21])).
et_clause_scope('c085_2020_et_00050','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00051','ET 2.1.5.1','Tipo').
clause_of('c085_2020_et_00051','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',51,'Tipo').
et_source_item('et_ocs_085_2020',51,'pagina_21').
et_source_location('et_ocs_085_2020',51,pages([21])).
et_specification('et_ocs_085_2020',51,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Tipo').
et_provenance('c085_2020_et_00051','et_ocs_085_2020',paragraphs([51])).
et_provenance_page('c085_2020_et_00051','et_ocs_085_2020',pages([21])).
et_clause_scope('c085_2020_et_00051','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00052','ET 2.1.5.1','FICON Express16 10KM LX :').
clause_of('c085_2020_et_00052','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',52,'FICON Express16 10KM LX :').
et_source_item('et_ocs_085_2020',52,'pagina_21').
et_source_location('et_ocs_085_2020',52,pages([21])).
et_specification('et_ocs_085_2020',52,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','FICON Express16 10KM LX :').
et_provenance('c085_2020_et_00052','et_ocs_085_2020',paragraphs([52])).
et_provenance_page('c085_2020_et_00052','et_ocs_085_2020',pages([21])).
et_clause_scope('c085_2020_et_00052','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00053','ET 2.1.5.1','Dispaostas em placas com, no maximo, 4 portas cada, para conexdo a periféricos. Estas portas FICON deverdo ser do po Long Wave, com taxa minima de transferéncia de 16 Gbps e compativeis com as interfaces dos periféricos de grande porte em uso no BNDES, que utilizam interfacesde4Gbpse | 8 Gbps.').
clause_of('c085_2020_et_00053','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',53,'Dispaostas em placas com, no maximo, 4 portas cada, para conexdo a periféricos. Estas portas FICON deverdo ser do po Long Wave, com taxa minima de transferéncia de 16 Gbps e compativeis com as interfaces dos periféricos de grande porte em uso no BNDES, que utilizam interfacesde4Gbpse | 8 Gbps.').
et_source_item('et_ocs_085_2020',53,'pagina_21').
et_source_location('et_ocs_085_2020',53,pages([21])).
et_specification('et_ocs_085_2020',53,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Dispaostas em placas com, no maximo, 4 portas cada, para conexdo a periféricos. Estas portas FICON deverdo ser do po Long Wave, com taxa minima de transferéncia de 16 Gbps e compativeis com as interfaces dos periféricos de grande porte em uso no BNDES, que utilizam interfacesde4Gbpse | 8 Gbps.').
et_provenance('c085_2020_et_00053','et_ocs_085_2020',paragraphs([53])).
et_provenance_page('c085_2020_et_00053','et_ocs_085_2020',pages([21])).
et_clause_scope('c085_2020_et_00053','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00054','ET 2.1.5.1','FICON Express 16 SX').
clause_of('c085_2020_et_00054','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',54,'FICON Express 16 SX').
et_source_item('et_ocs_085_2020',54,'pagina_21').
et_source_location('et_ocs_085_2020',54,pages([21])).
et_specification('et_ocs_085_2020',54,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','FICON Express 16 SX').
et_provenance('c085_2020_et_00054','et_ocs_085_2020',paragraphs([54])).
et_provenance_page('c085_2020_et_00054','et_ocs_085_2020',pages([21])).
et_clause_scope('c085_2020_et_00054','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00055','ET 2.1.5.1','Dispostas em placas com, no maximo, 4 portas cada, para conex4o a perifericos. Estas portas FICON deverdo ser do tipo Short Wave, com taxa minima de transferéncia de 16 Gbps').
clause_of('c085_2020_et_00055','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',55,'Dispostas em placas com, no maximo, 4 portas cada, para conex4o a perifericos. Estas portas FICON deverdo ser do tipo Short Wave, com taxa minima de transferéncia de 16 Gbps').
et_source_item('et_ocs_085_2020',55,'pagina_21').
et_source_location('et_ocs_085_2020',55,pages([21])).
et_specification('et_ocs_085_2020',55,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Dispostas em placas com, no maximo, 4 portas cada, para conex4o a perifericos. Estas portas FICON deverdo ser do tipo Short Wave, com taxa minima de transferéncia de 16 Gbps').
et_provenance('c085_2020_et_00055','et_ocs_085_2020',paragraphs([55])).
et_provenance_page('c085_2020_et_00055','et_ocs_085_2020',pages([21])).
et_clause_scope('c085_2020_et_00055','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00056','ET 21.5.2','21.5.2. Para o Mainframe de contingéncia:').
clause_of('c085_2020_et_00056','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',56,'21.5.2. Para o Mainframe de contingéncia:').
et_source_item('et_ocs_085_2020',56,'21.5.2').
et_source_location('et_ocs_085_2020',56,pages([21])).
et_specification('et_ocs_085_2020',56,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','21.5.2. Para o Mainframe de contingéncia:').
et_provenance('c085_2020_et_00056','et_ocs_085_2020',paragraphs([56])).
et_provenance_page('c085_2020_et_00056','et_ocs_085_2020',pages([21])).
et_clause_scope('c085_2020_et_00056','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00057','ET 21.5.2','Quantidade | Tipo 2 OSA-Express6S 10 GbE Ethernet Para acesso a rede do BNDES. 2 OSA-Express6S 1000BASE-T (2 places} Configuraca como ICC {Integrated Console Controller), para rede de consoles e terminais Mainframe 6 OSA-Express6S 1OQ00BASE-T Dispostas em placas independentes de 2 portas cada, para acesso a rede 10 FICON Express16 LOKM LX Dispostas em placas com, no maximo, 4 portas cada, para conex3o a periféricos. Estas portas FICON deverdo ser do tipo Long Wave, com taxa minima de transferéncia de 16 | Gbps e compativers com as interfaces dos perifericos de grande porte em uso no site de contingencia, que utiizam | interfaces de 8 Gbps : 8 FICON Express16 SX Dispostas em placas com, no maxima, 4 portas cada, para conex3o a periféricos Estas portas FICON deverdo ser do tipo Short Wave, com taxa minima de transferéncia de 16 Gbps e compatives com as interfaces dos perifericas de grande porte em uso no site de contingencia, que utilizam interfaces de 4 e 8 Gbps Pagina 4 de 31 Elaborada por: Revisado por: ! agi 4 & Sergio Oddone Mace dos Sitios Femandes Febpe Curty do Rego Pinto Roanigo Smdes Canaia ia Anaiaia ce S.stamas ATUDESEIPGPRO | Anawata ie Siyxemas’ ‘ATENE SE UGPRO Coemeradyr Je Setace ATPDESET GHRED theres: ATO: Ture, hry TGS" Matr D833 Mar OE De Mads 4s').
clause_of('c085_2020_et_00057','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',57,'Quantidade | Tipo 2 OSA-Express6S 10 GbE Ethernet Para acesso a rede do BNDES. 2 OSA-Express6S 1000BASE-T (2 places} Configuraca como ICC {Integrated Console Controller), para rede de consoles e terminais Mainframe 6 OSA-Express6S 1OQ00BASE-T Dispostas em placas independentes de 2 portas cada, para acesso a rede 10 FICON Express16 LOKM LX Dispostas em placas com, no maximo, 4 portas cada, para conex3o a periféricos. Estas portas FICON deverdo ser do tipo Long Wave, com taxa minima de transferéncia de 16 | Gbps e compativers com as interfaces dos perifericos de grande porte em uso no site de contingencia, que utiizam | interfaces de 8 Gbps : 8 FICON Express16 SX Dispostas em placas com, no maxima, 4 portas cada, para conex3o a periféricos Estas portas FICON deverdo ser do tipo Short Wave, com taxa minima de transferéncia de 16 Gbps e compatives com as interfaces dos perifericas de grande porte em uso no site de contingencia, que utilizam interfaces de 4 e 8 Gbps Pagina 4 de 31 Elaborada por: Revisado por: ! agi 4 & Sergio Oddone Mace dos Sitios Femandes Febpe Curty do Rego Pinto Roanigo Smdes Canaia ia Anaiaia ce S.stamas ATUDESEIPGPRO | Anawata ie Siyxemas’ ‘ATENE SE UGPRO Coemeradyr Je Setace ATPDESET GHRED theres: ATO: Ture, hry TGS" Matr D833 Mar OE De Mads 4s').
et_source_item('et_ocs_085_2020',57,'pagina_21').
et_source_location('et_ocs_085_2020',57,pages([21])).
et_specification('et_ocs_085_2020',57,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Quantidade | Tipo 2 OSA-Express6S 10 GbE Ethernet Para acesso a rede do BNDES. 2 OSA-Express6S 1000BASE-T (2 places} Configuraca como ICC {Integrated Console Controller), para rede de consoles e terminais Mainframe 6 OSA-Express6S 1OQ00BASE-T Dispostas em placas independentes de 2 portas cada, para acesso a rede 10 FICON Express16 LOKM LX Dispostas em placas com, no maximo, 4 portas cada, para conex3o a periféricos. Estas portas FICON deverdo ser do tipo Long Wave, com taxa minima de transferéncia de 16 | Gbps e compativers com as interfaces dos perifericos de grande porte em uso no site de contingencia, que utiizam | interfaces de 8 Gbps : 8 FICON Express16 SX Dispostas em placas com, no maxima, 4 portas cada, para conex3o a periféricos Estas portas FICON deverdo ser do tipo Short Wave, com taxa minima de transferéncia de 16 Gbps e compatives com as interfaces dos perifericas de grande porte em uso no site de contingencia, que utilizam interfaces de 4 e 8 Gbps Pagina 4 de 31 Elaborada por: Revisado por: ! agi 4 & Sergio Oddone Mace dos Sitios Femandes Febpe Curty do Rego Pinto Roanigo Smdes Canaia ia Anaiaia ce S.stamas ATUDESEIPGPRO | Anawata ie Siyxemas’ ‘ATENE SE UGPRO Coemeradyr Je Setace ATPDESET GHRED theres: ATO: Ture, hry TGS" Matr D833 Mar OE De Mads 4s').
et_provenance('c085_2020_et_00057','et_ocs_085_2020',paragraphs([57])).
et_provenance_page('c085_2020_et_00057','et_ocs_085_2020',pages([21])).
et_clause_scope('c085_2020_et_00057','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00058','ET 21.5.2','- ES TECNICAS ot BNIDES ANEXO 2 - ESPECIFICACOES TECNICA‘').
clause_of('c085_2020_et_00058','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',58,'- ES TECNICAS ot BNIDES ANEXO 2 - ESPECIFICACOES TECNICA‘').
et_source_item('et_ocs_085_2020',58,'pagina_22').
et_source_location('et_ocs_085_2020',58,pages([22])).
et_specification('et_ocs_085_2020',58,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','- ES TECNICAS ot BNIDES ANEXO 2 - ESPECIFICACOES TECNICA‘').
et_provenance('c085_2020_et_00058','et_ocs_085_2020',paragraphs([58])).
et_provenance_page('c085_2020_et_00058','et_ocs_085_2020',pages([22])).
et_clause_scope('c085_2020_et_00058','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00059','ET 2.1.6','2.1.6.').
clause_of('c085_2020_et_00059','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',59,'2.1.6.').
et_source_item('et_ocs_085_2020',59,'2.1.6').
et_source_location('et_ocs_085_2020',59,pages([22])).
et_specification('et_ocs_085_2020',59,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.1.6.').
et_provenance('c085_2020_et_00059','et_ocs_085_2020',paragraphs([59])).
et_provenance_page('c085_2020_et_00059','et_ocs_085_2020',pages([22])).
et_clause_scope('c085_2020_et_00059','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00060','ET 2.1.7','2.1.7.').
clause_of('c085_2020_et_00060','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',60,'2.1.7.').
et_source_item('et_ocs_085_2020',60,'2.1.7').
et_source_location('et_ocs_085_2020',60,pages([22])).
et_specification('et_ocs_085_2020',60,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.1.7.').
et_provenance('c085_2020_et_00060','et_ocs_085_2020',paragraphs([60])).
et_provenance_page('c085_2020_et_00060','et_ocs_085_2020',pages([22])).
et_clause_scope('c085_2020_et_00060','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00061','ET 2.2','2.2.').
clause_of('c085_2020_et_00061','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',61,'2.2.').
et_source_item('et_ocs_085_2020',61,'2.2').
et_source_location('et_ocs_085_2020',61,pages([22])).
et_specification('et_ocs_085_2020',61,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.2.').
et_provenance('c085_2020_et_00061','et_ocs_085_2020',paragraphs([61])).
et_provenance_page('c085_2020_et_00061','et_ocs_085_2020',pages([22])).
et_clause_scope('c085_2020_et_00061','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00062','ET 2.2.1','2.2.1,').
clause_of('c085_2020_et_00062','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',62,'2.2.1,').
et_source_item('et_ocs_085_2020',62,'2.2.1').
et_source_location('et_ocs_085_2020',62,pages([22])).
et_specification('et_ocs_085_2020',62,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.2.1,').
et_provenance('c085_2020_et_00062','et_ocs_085_2020',paragraphs([62])).
et_provenance_page('c085_2020_et_00062','et_ocs_085_2020',pages([22])).
et_clause_scope('c085_2020_et_00062','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00063','ET 2.2.1','Classificagao Controlade ate a data de aprovagdo - Lern® 42 827/11 art 7, hae Restrigdo de Acesso Empresas do Sisterra BNDES e IBM A contratada deve fornecer rack especifico para cada um dos Mainframes,').
clause_of('c085_2020_et_00063','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',63,'Classificagao Controlade ate a data de aprovagdo - Lern® 42 827/11 art 7, hae Restrigdo de Acesso Empresas do Sisterra BNDES e IBM A contratada deve fornecer rack especifico para cada um dos Mainframes,').
et_source_item('et_ocs_085_2020',63,'pagina_22').
et_source_location('et_ocs_085_2020',63,pages([22])).
et_specification('et_ocs_085_2020',63,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Classificagao Controlade ate a data de aprovagdo - Lern® 42 827/11 art 7, hae Restrigdo de Acesso Empresas do Sisterra BNDES e IBM A contratada deve fornecer rack especifico para cada um dos Mainframes,').
et_provenance('c085_2020_et_00063','et_ocs_085_2020',paragraphs([63])).
et_provenance_page('c085_2020_et_00063','et_ocs_085_2020',pages([22])).
et_clause_scope('c085_2020_et_00063','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00064','ET 2.2.1','compativel com o padrda de datacenter de 19 (dezenove) polegadas').
clause_of('c085_2020_et_00064','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',64,'compativel com o padrda de datacenter de 19 (dezenove) polegadas').
et_source_item('et_ocs_085_2020',64,'pagina_22').
et_source_location('et_ocs_085_2020',64,pages([22])).
et_specification('et_ocs_085_2020',64,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','compativel com o padrda de datacenter de 19 (dezenove) polegadas').
et_provenance('c085_2020_et_00064','et_ocs_085_2020',paragraphs([64])).
et_provenance_page('c085_2020_et_00064','et_ocs_085_2020',pages([22])).
et_clause_scope('c085_2020_et_00064','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00065','ET 2.2.1','Cada Mainframe deve possuir pelo menos um console de gerenciamento de hardware (Hardware Management Console - HMC) independente, na forma de gabinete tipo rack, padrao 19 polegadas, acompanhado de todos os componentes necessdrios ao seu funcionamento, tais coma cabos, monitor,').
clause_of('c085_2020_et_00065','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',65,'Cada Mainframe deve possuir pelo menos um console de gerenciamento de hardware (Hardware Management Console - HMC) independente, na forma de gabinete tipo rack, padrao 19 polegadas, acompanhado de todos os componentes necessdrios ao seu funcionamento, tais coma cabos, monitor,').
et_source_item('et_ocs_085_2020',65,'pagina_22').
et_source_location('et_ocs_085_2020',65,pages([22])).
et_specification('et_ocs_085_2020',65,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Cada Mainframe deve possuir pelo menos um console de gerenciamento de hardware (Hardware Management Console - HMC) independente, na forma de gabinete tipo rack, padrao 19 polegadas, acompanhado de todos os componentes necessdrios ao seu funcionamento, tais coma cabos, monitor,').
et_provenance('c085_2020_et_00065','et_ocs_085_2020',paragraphs([65])).
et_provenance_page('c085_2020_et_00065','et_ocs_085_2020',pages([22])).
et_clause_scope('c085_2020_et_00065','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00066','ET 2.2.1','adaptadores, teclada, mouse, switches, etc.').
clause_of('c085_2020_et_00066','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',66,'adaptadores, teclada, mouse, switches, etc.').
et_source_item('et_ocs_085_2020',66,'pagina_22').
et_source_location('et_ocs_085_2020',66,pages([22])).
et_specification('et_ocs_085_2020',66,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','adaptadores, teclada, mouse, switches, etc.').
et_provenance('c085_2020_et_00066','et_ocs_085_2020',paragraphs([66])).
et_provenance_page('c085_2020_et_00066','et_ocs_085_2020',pages([22])).
et_clause_scope('c085_2020_et_00066','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00067','ET 2.17.1','2.17.1. Os HMCs devem ser instalados nos mesmos racks dos Mainframes.').
clause_of('c085_2020_et_00067','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',67,'2.17.1. Os HMCs devem ser instalados nos mesmos racks dos Mainframes.').
et_source_item('et_ocs_085_2020',67,'2.17.1').
et_source_location('et_ocs_085_2020',67,pages([22])).
et_specification('et_ocs_085_2020',67,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.17.1. Os HMCs devem ser instalados nos mesmos racks dos Mainframes.').
et_provenance('c085_2020_et_00067','et_ocs_085_2020',paragraphs([67])).
et_provenance_page('c085_2020_et_00067','et_ocs_085_2020',pages([22])).
et_clause_scope('c085_2020_et_00067','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00068','ET 2.17.1','A CONTRATADA deve entregar todos os itens que compéem a solucdo no prazo de até 30 (trinta) dias corridos a contar da convocacdo do BNDES').
clause_of('c085_2020_et_00068','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',68,'A CONTRATADA deve entregar todos os itens que compéem a solucdo no prazo de até 30 (trinta) dias corridos a contar da convocacdo do BNDES').
et_source_item('et_ocs_085_2020',68,'pagina_22').
et_source_location('et_ocs_085_2020',68,pages([22])).
et_specification('et_ocs_085_2020',68,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','A CONTRATADA deve entregar todos os itens que compéem a solucdo no prazo de até 30 (trinta) dias corridos a contar da convocacdo do BNDES').
et_provenance('c085_2020_et_00068','et_ocs_085_2020',paragraphs([68])).
et_provenance_page('c085_2020_et_00068','et_ocs_085_2020',pages([22])).
et_clause_scope('c085_2020_et_00068','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00069','ET 2.18.1','2.18.1. Os enderecos de entrega e restricdes de entrega sao descritos na').
clause_of('c085_2020_et_00069','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',69,'2.18.1. Os enderecos de entrega e restricdes de entrega sao descritos na').
et_source_item('et_ocs_085_2020',69,'2.18.1').
et_source_location('et_ocs_085_2020',69,pages([22])).
et_specification('et_ocs_085_2020',69,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.18.1. Os enderecos de entrega e restricdes de entrega sao descritos na').
et_provenance('c085_2020_et_00069','et_ocs_085_2020',paragraphs([69])).
et_provenance_page('c085_2020_et_00069','et_ocs_085_2020',pages([22])).
et_clause_scope('c085_2020_et_00069','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00070','ET 2.18.1','secdo 4.').
clause_of('c085_2020_et_00070','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',70,'secdo 4.').
et_source_item('et_ocs_085_2020',70,'pagina_22').
et_source_location('et_ocs_085_2020',70,pages([22])).
et_specification('et_ocs_085_2020',70,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','secdo 4.').
et_provenance('c085_2020_et_00070','et_ocs_085_2020',paragraphs([70])).
et_provenance_page('c085_2020_et_00070','et_ocs_085_2020',pages([22])).
et_clause_scope('c085_2020_et_00070','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00071','ET 2.1.8.2','2.1.8.2. Os itens de hardware fornecidos pela Contratada deverdo ser entregues acompanhados de seus respectivos acessdrios necessarios para a instalagdo ¢ operacdo de todos os seus componentes. Alem disso, deverao ser entregues todos os manuais de instalagdo,').
clause_of('c085_2020_et_00071','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',71,'2.1.8.2. Os itens de hardware fornecidos pela Contratada deverdo ser entregues acompanhados de seus respectivos acessdrios necessarios para a instalagdo ¢ operacdo de todos os seus componentes. Alem disso, deverao ser entregues todos os manuais de instalagdo,').
et_source_item('et_ocs_085_2020',71,'2.1.8.2').
et_source_location('et_ocs_085_2020',71,pages([22])).
et_specification('et_ocs_085_2020',71,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.1.8.2. Os itens de hardware fornecidos pela Contratada deverdo ser entregues acompanhados de seus respectivos acessdrios necessarios para a instalagdo ¢ operacdo de todos os seus componentes. Alem disso, deverao ser entregues todos os manuais de instalagdo,').
et_provenance('c085_2020_et_00071','et_ocs_085_2020',paragraphs([71])).
et_provenance_page('c085_2020_et_00071','et_ocs_085_2020',pages([22])).
et_clause_scope('c085_2020_et_00071','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00072','ET 2.1.8.2','configuracao e operagao.').
clause_of('c085_2020_et_00072','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',72,'configuracao e operagao.').
et_source_item('et_ocs_085_2020',72,'pagina_22').
et_source_location('et_ocs_085_2020',72,pages([22])).
et_specification('et_ocs_085_2020',72,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','configuracao e operagao.').
et_provenance('c085_2020_et_00072','et_ocs_085_2020',paragraphs([72])).
et_provenance_page('c085_2020_et_00072','et_ocs_085_2020',pages([22])).
et_clause_scope('c085_2020_et_00072','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00073','ET 2.1.8.3','2.1.8.3. Apdos a entrega e conferéncia de todos os itens que compéem a solucdo pela Comissdo de Recebimento, cada equipamento sera recebida provisoriamente mediante a emissio do Termo de').
clause_of('c085_2020_et_00073','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',73,'2.1.8.3. Apdos a entrega e conferéncia de todos os itens que compéem a solucdo pela Comissdo de Recebimento, cada equipamento sera recebida provisoriamente mediante a emissio do Termo de').
et_source_item('et_ocs_085_2020',73,'2.1.8.3').
et_source_location('et_ocs_085_2020',73,pages([22])).
et_specification('et_ocs_085_2020',73,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.1.8.3. Apdos a entrega e conferéncia de todos os itens que compéem a solucdo pela Comissdo de Recebimento, cada equipamento sera recebida provisoriamente mediante a emissio do Termo de').
et_provenance('c085_2020_et_00073','et_ocs_085_2020',paragraphs([73])).
et_provenance_page('c085_2020_et_00073','et_ocs_085_2020',pages([22])).
et_clause_scope('c085_2020_et_00073','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00074','ET 2.1.8.3','Recebimento Provisdrio do equipamento. INSTALAGAO DA SOLUCAO O servico de instalagda da solugdo de processamento em ambiente de grande porte, composta por Mainframe principal e de contingéncia, € de responsabilidade da CONTRATADA e deve observar os seguintes requisitos').
clause_of('c085_2020_et_00074','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',74,'Recebimento Provisdrio do equipamento. INSTALAGAO DA SOLUCAO O servico de instalagda da solugdo de processamento em ambiente de grande porte, composta por Mainframe principal e de contingéncia, € de responsabilidade da CONTRATADA e deve observar os seguintes requisitos').
et_source_item('et_ocs_085_2020',74,'pagina_22').
et_source_location('et_ocs_085_2020',74,pages([22])).
et_specification('et_ocs_085_2020',74,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Recebimento Provisdrio do equipamento. INSTALAGAO DA SOLUCAO O servico de instalagda da solugdo de processamento em ambiente de grande porte, composta por Mainframe principal e de contingéncia, € de responsabilidade da CONTRATADA e deve observar os seguintes requisitos').
et_provenance('c085_2020_et_00074','et_ocs_085_2020',paragraphs([74])).
et_provenance_page('c085_2020_et_00074','et_ocs_085_2020',pages([22])).
et_clause_scope('c085_2020_et_00074','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00075','ET 2.2.1.1','2.2.1.1, compreende as operagées de movimentacgao, montagem, conexdo a').
clause_of('c085_2020_et_00075','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',75,'2.2.1.1, compreende as operagées de movimentacgao, montagem, conexdo a').
et_source_item('et_ocs_085_2020',75,'2.2.1.1').
et_source_location('et_ocs_085_2020',75,pages([22])).
et_specification('et_ocs_085_2020',75,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.2.1.1, compreende as operagées de movimentacgao, montagem, conexdo a').
et_provenance('c085_2020_et_00075','et_ocs_085_2020',paragraphs([75])).
et_provenance_page('c085_2020_et_00075','et_ocs_085_2020',pages([22])).
et_clause_scope('c085_2020_et_00075','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00076','ET 2.2.1.1','rede elétrica, instalacdo, configuracdo e testes dos itens que compoem a solugdo, conforme pracedimentos definides pelo fabricante,').
clause_of('c085_2020_et_00076','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',76,'rede elétrica, instalacdo, configuracdo e testes dos itens que compoem a solugdo, conforme pracedimentos definides pelo fabricante,').
et_source_item('et_ocs_085_2020',76,'pagina_22').
et_source_location('et_ocs_085_2020',76,pages([22])).
et_specification('et_ocs_085_2020',76,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','rede elétrica, instalacdo, configuracdo e testes dos itens que compoem a solugdo, conforme pracedimentos definides pelo fabricante,').
et_provenance('c085_2020_et_00076','et_ocs_085_2020',paragraphs([76])).
et_provenance_page('c085_2020_et_00076','et_ocs_085_2020',pages([22])).
et_clause_scope('c085_2020_et_00076','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00077','ET 2.2.1.2','2.2.1.2. deve ser concluido no prazo de até 30 (trinta) dias corridos, a contar da data de emissdo do Termo de Recebimento Provisdrio de cada Equipamento,').
clause_of('c085_2020_et_00077','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',77,'2.2.1.2. deve ser concluido no prazo de até 30 (trinta) dias corridos, a contar da data de emissdo do Termo de Recebimento Provisdrio de cada Equipamento,').
et_source_item('et_ocs_085_2020',77,'2.2.1.2').
et_source_location('et_ocs_085_2020',77,pages([22])).
et_specification('et_ocs_085_2020',77,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.2.1.2. deve ser concluido no prazo de até 30 (trinta) dias corridos, a contar da data de emissdo do Termo de Recebimento Provisdrio de cada Equipamento,').
et_provenance('c085_2020_et_00077','et_ocs_085_2020',paragraphs([77])).
et_provenance_page('c085_2020_et_00077','et_ocs_085_2020',pages([22])).
et_clause_scope('c085_2020_et_00077','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00078','ET 2.2.1.2','Pagina Sue 2b').
clause_of('c085_2020_et_00078','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',78,'Pagina Sue 2b').
et_source_item('et_ocs_085_2020',78,'pagina_22').
et_source_location('et_ocs_085_2020',78,pages([22])).
et_specification('et_ocs_085_2020',78,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Pagina Sue 2b').
et_provenance('c085_2020_et_00078','et_ocs_085_2020',paragraphs([78])).
et_provenance_page('c085_2020_et_00078','et_ocs_085_2020',pages([22])).
et_clause_scope('c085_2020_et_00078','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00079','ET 2.2.1.2','ai ANEXO 2 - ESPECIFICAGOES TECNICAS Os BNDES Classificagao Controtado ate a data a& aprovacae - Lene’ 12 827/11 ant 7°. §3” Restrigao de Acesso Empresas do Sisiema BNDES e IBM').
clause_of('c085_2020_et_00079','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',79,'ai ANEXO 2 - ESPECIFICAGOES TECNICAS Os BNDES Classificagao Controtado ate a data a& aprovacae - Lene’ 12 827/11 ant 7°. §3” Restrigao de Acesso Empresas do Sisiema BNDES e IBM').
et_source_item('et_ocs_085_2020',79,'pagina_23').
et_source_location('et_ocs_085_2020',79,pages([23])).
et_specification('et_ocs_085_2020',79,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','ai ANEXO 2 - ESPECIFICAGOES TECNICAS Os BNDES Classificagao Controtado ate a data a& aprovacae - Lene’ 12 827/11 ant 7°. §3” Restrigao de Acesso Empresas do Sisiema BNDES e IBM').
et_provenance('c085_2020_et_00079','et_ocs_085_2020',paragraphs([79])).
et_provenance_page('c085_2020_et_00079','et_ocs_085_2020',pages([23])).
et_clause_scope('c085_2020_et_00079','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00080','ET 2.2.1.3','2.2.1.3. deve ser prestado no interior dos datacenters localizados nos enderecos mencionados nos itens 4.1e 4 2;').
clause_of('c085_2020_et_00080','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',80,'2.2.1.3. deve ser prestado no interior dos datacenters localizados nos enderecos mencionados nos itens 4.1e 4 2;').
et_source_item('et_ocs_085_2020',80,'2.2.1.3').
et_source_location('et_ocs_085_2020',80,pages([23])).
et_specification('et_ocs_085_2020',80,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.2.1.3. deve ser prestado no interior dos datacenters localizados nos enderecos mencionados nos itens 4.1e 4 2;').
et_provenance('c085_2020_et_00080','et_ocs_085_2020',paragraphs([80])).
et_provenance_page('c085_2020_et_00080','et_ocs_085_2020',pages([23])).
et_clause_scope('c085_2020_et_00080','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00081','ET 2.2.1.4','2.2.1.4. deve ser realizado corn o acompanhamento e supervisdo de uma equipe técnica designada pelo BNDES, observando as noarmas e procedimentos internos relatives a utilizagdo e acesso aos respectivos').
clause_of('c085_2020_et_00081','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',81,'2.2.1.4. deve ser realizado corn o acompanhamento e supervisdo de uma equipe técnica designada pelo BNDES, observando as noarmas e procedimentos internos relatives a utilizagdo e acesso aos respectivos').
et_source_item('et_ocs_085_2020',81,'2.2.1.4').
et_source_location('et_ocs_085_2020',81,pages([23])).
et_specification('et_ocs_085_2020',81,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.2.1.4. deve ser realizado corn o acompanhamento e supervisdo de uma equipe técnica designada pelo BNDES, observando as noarmas e procedimentos internos relatives a utilizagdo e acesso aos respectivos').
et_provenance('c085_2020_et_00081','et_ocs_085_2020',paragraphs([81])).
et_provenance_page('c085_2020_et_00081','et_ocs_085_2020',pages([23])).
et_clause_scope('c085_2020_et_00081','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00082','ET 2.2.1.4','datacenters;').
clause_of('c085_2020_et_00082','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',82,'datacenters;').
et_source_item('et_ocs_085_2020',82,'pagina_23').
et_source_location('et_ocs_085_2020',82,pages([23])).
et_specification('et_ocs_085_2020',82,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','datacenters;').
et_provenance('c085_2020_et_00082','et_ocs_085_2020',paragraphs([82])).
et_provenance_page('c085_2020_et_00082','et_ocs_085_2020',pages([23])).
et_clause_scope('c085_2020_et_00082','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00083','ET 2.2.1.5','2.2.1.5, deve ser prestado em dias e hordrios previamente estipulados pelo BNDES, podendo inclusive acorrer fora do horario comercial e/ou em dias ndo uteis, de modo a minimizar o impacto na disponibilidade do ambiente computacional do BNDES,').
clause_of('c085_2020_et_00083','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',83,'2.2.1.5, deve ser prestado em dias e hordrios previamente estipulados pelo BNDES, podendo inclusive acorrer fora do horario comercial e/ou em dias ndo uteis, de modo a minimizar o impacto na disponibilidade do ambiente computacional do BNDES,').
et_source_item('et_ocs_085_2020',83,'2.2.1.5').
et_source_location('et_ocs_085_2020',83,pages([23])).
et_specification('et_ocs_085_2020',83,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.2.1.5, deve ser prestado em dias e hordrios previamente estipulados pelo BNDES, podendo inclusive acorrer fora do horario comercial e/ou em dias ndo uteis, de modo a minimizar o impacto na disponibilidade do ambiente computacional do BNDES,').
et_provenance('c085_2020_et_00083','et_ocs_085_2020',paragraphs([83])).
et_provenance_page('c085_2020_et_00083','et_ocs_085_2020',pages([23])).
et_clause_scope('c085_2020_et_00083','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00084','ET 2216','2216. deve contemplar a execugao de todos os testes necessdrios 2 validacdo do funcionamento dos itens de hardware e software que').
clause_of('c085_2020_et_00084','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',84,'2216. deve contemplar a execugao de todos os testes necessdrios 2 validacdo do funcionamento dos itens de hardware e software que').
et_source_item('et_ocs_085_2020',84,'2216').
et_source_location('et_ocs_085_2020',84,pages([23])).
et_specification('et_ocs_085_2020',84,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2216. deve contemplar a execugao de todos os testes necessdrios 2 validacdo do funcionamento dos itens de hardware e software que').
et_provenance('c085_2020_et_00084','et_ocs_085_2020',paragraphs([84])).
et_provenance_page('c085_2020_et_00084','et_ocs_085_2020',pages([23])).
et_clause_scope('c085_2020_et_00084','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00085','ET 2216','compdem a solucao,').
clause_of('c085_2020_et_00085','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',85,'compdem a solucao,').
et_source_item('et_ocs_085_2020',85,'pagina_23').
et_source_location('et_ocs_085_2020',85,pages([23])).
et_specification('et_ocs_085_2020',85,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','compdem a solucao,').
et_provenance('c085_2020_et_00085','et_ocs_085_2020',paragraphs([85])).
et_provenance_page('c085_2020_et_00085','et_ocs_085_2020',pages([23])).
et_clause_scope('c085_2020_et_00085','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00086','ET 2.2.1.7','2.2.1.7. deve incluir as verificagdes da adequabilidade dos pontos de alimentacdo eletrica que serdo utilizadas.').
clause_of('c085_2020_et_00086','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',86,'2.2.1.7. deve incluir as verificagdes da adequabilidade dos pontos de alimentacdo eletrica que serdo utilizadas.').
et_source_item('et_ocs_085_2020',86,'2.2.1.7').
et_source_location('et_ocs_085_2020',86,pages([23])).
et_specification('et_ocs_085_2020',86,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.2.1.7. deve incluir as verificagdes da adequabilidade dos pontos de alimentacdo eletrica que serdo utilizadas.').
et_provenance('c085_2020_et_00086','et_ocs_085_2020',paragraphs([86])).
et_provenance_page('c085_2020_et_00086','et_ocs_085_2020',pages([23])).
et_clause_scope('c085_2020_et_00086','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00087','ET 2.2.2','2.2.2. A CONTRATADA deve conectar e garantir a compatibilidade dos itens da solucdo aos demais perifericas que compdem o parque tecnologico do BNDES.').
clause_of('c085_2020_et_00087','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',87,'2.2.2. A CONTRATADA deve conectar e garantir a compatibilidade dos itens da solucdo aos demais perifericas que compdem o parque tecnologico do BNDES.').
et_source_item('et_ocs_085_2020',87,'2.2.2').
et_source_location('et_ocs_085_2020',87,pages([23])).
et_specification('et_ocs_085_2020',87,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.2.2. A CONTRATADA deve conectar e garantir a compatibilidade dos itens da solucdo aos demais perifericas que compdem o parque tecnologico do BNDES.').
et_provenance('c085_2020_et_00087','et_ocs_085_2020',paragraphs([87])).
et_provenance_page('c085_2020_et_00087','et_ocs_085_2020',pages([23])).
et_clause_scope('c085_2020_et_00087','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00088','ET 2.2.2.1','2.2.2.1. Para o Mainframe principal.').
clause_of('c085_2020_et_00088','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',88,'2.2.2.1. Para o Mainframe principal.').
et_source_item('et_ocs_085_2020',88,'2.2.2.1').
et_source_location('et_ocs_085_2020',88,pages([23])).
et_specification('et_ocs_085_2020',88,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.2.2.1. Para o Mainframe principal.').
et_provenance('c085_2020_et_00088','et_ocs_085_2020',paragraphs([88])).
et_provenance_page('c085_2020_et_00088','et_ocs_085_2020',pages([23])).
et_clause_scope('c085_2020_et_00088','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00089','ET 2.2.2.1','a. Um subsistema de armazenamento de dados em disco IBM DS 8870;').
clause_of('c085_2020_et_00089','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',89,'a. Um subsistema de armazenamento de dados em disco IBM DS 8870;').
et_source_item('et_ocs_085_2020',89,'pagina_23').
et_source_location('et_ocs_085_2020',89,pages([23])).
et_specification('et_ocs_085_2020',89,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','a. Um subsistema de armazenamento de dados em disco IBM DS 8870;').
et_provenance('c085_2020_et_00089','et_ocs_085_2020',paragraphs([89])).
et_provenance_page('c085_2020_et_00089','et_ocs_085_2020',pages([23])).
et_clause_scope('c085_2020_et_00089','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00090','ET 2.2.2.1','b. Um subsistema de armazenamento de dados em cartucho 1BM').
clause_of('c085_2020_et_00090','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',90,'b. Um subsistema de armazenamento de dados em cartucho 1BM').
et_source_item('et_ocs_085_2020',90,'pagina_23').
et_source_location('et_ocs_085_2020',90,pages([23])).
et_specification('et_ocs_085_2020',90,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','b. Um subsistema de armazenamento de dados em cartucho 1BM').
et_provenance('c085_2020_et_00090','et_ocs_085_2020',paragraphs([90])).
et_provenance_page('c085_2020_et_00090','et_ocs_085_2020',pages([23])).
et_clause_scope('c085_2020_et_00090','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00091','ET 2.2.2.1','c. Um subsistema de virtualizacao de cartuchos IBM 187700 d. Uma controladora C06 para gravacdo de fitas 3592').
clause_of('c085_2020_et_00091','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',91,'c. Um subsistema de virtualizacao de cartuchos IBM 187700 d. Uma controladora C06 para gravacdo de fitas 3592').
et_source_item('et_ocs_085_2020',91,'pagina_23').
et_source_location('et_ocs_085_2020',91,pages([23])).
et_specification('et_ocs_085_2020',91,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','c. Um subsistema de virtualizacao de cartuchos IBM 187700 d. Uma controladora C06 para gravacdo de fitas 3592').
et_provenance('c085_2020_et_00091','et_ocs_085_2020',paragraphs([91])).
et_provenance_page('c085_2020_et_00091','et_ocs_085_2020',pages([23])).
et_clause_scope('c085_2020_et_00091','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00092','ET 22.2.2','22.2.2. Para o Mainframe de contingéncia').
clause_of('c085_2020_et_00092','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',92,'22.2.2. Para o Mainframe de contingéncia').
et_source_item('et_ocs_085_2020',92,'22.2.2').
et_source_location('et_ocs_085_2020',92,pages([23])).
et_specification('et_ocs_085_2020',92,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','22.2.2. Para o Mainframe de contingéncia').
et_provenance('c085_2020_et_00092','et_ocs_085_2020',paragraphs([92])).
et_provenance_page('c085_2020_et_00092','et_ocs_085_2020',pages([23])).
et_clause_scope('c085_2020_et_00092','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00093','ET 22.2.2','a. Um subsistema de armazenamento de dados em disco IBM DS').
clause_of('c085_2020_et_00093','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',93,'a. Um subsistema de armazenamento de dados em disco IBM DS').
et_source_item('et_ocs_085_2020',93,'pagina_23').
et_source_location('et_ocs_085_2020',93,pages([23])).
et_specification('et_ocs_085_2020',93,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','a. Um subsistema de armazenamento de dados em disco IBM DS').
et_provenance('c085_2020_et_00093','et_ocs_085_2020',paragraphs([93])).
et_provenance_page('c085_2020_et_00093','et_ocs_085_2020',pages([23])).
et_clause_scope('c085_2020_et_00093','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00094','ET 8870','8870.').
clause_of('c085_2020_et_00094','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',94,'8870.').
et_source_item('et_ocs_085_2020',94,'8870').
et_source_location('et_ocs_085_2020',94,pages([23])).
et_specification('et_ocs_085_2020',94,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','8870.').
et_provenance('c085_2020_et_00094','et_ocs_085_2020',paragraphs([94])).
et_provenance_page('c085_2020_et_00094','et_ocs_085_2020',pages([23])).
et_clause_scope('c085_2020_et_00094','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00095','ET 8870','b. Um subsistema de armazenamento de dados em cartucho IBM TS$3500.').
clause_of('c085_2020_et_00095','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',95,'b. Um subsistema de armazenamento de dados em cartucho IBM TS$3500.').
et_source_item('et_ocs_085_2020',95,'pagina_23').
et_source_location('et_ocs_085_2020',95,pages([23])).
et_specification('et_ocs_085_2020',95,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','b. Um subsistema de armazenamento de dados em cartucho IBM TS$3500.').
et_provenance('c085_2020_et_00095','et_ocs_085_2020',paragraphs([95])).
et_provenance_page('c085_2020_et_00095','et_ocs_085_2020',pages([23])).
et_clause_scope('c085_2020_et_00095','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00096','ET 8870','c. Um subsistema de virtualizagao de cartuchos 18M TS7700.').
clause_of('c085_2020_et_00096','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',96,'c. Um subsistema de virtualizagao de cartuchos 18M TS7700.').
et_source_item('et_ocs_085_2020',96,'pagina_23').
et_source_location('et_ocs_085_2020',96,pages([23])).
et_specification('et_ocs_085_2020',96,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','c. Um subsistema de virtualizagao de cartuchos 18M TS7700.').
et_provenance('c085_2020_et_00096','et_ocs_085_2020',paragraphs([96])).
et_provenance_page('c085_2020_et_00096','et_ocs_085_2020',pages([23])).
et_clause_scope('c085_2020_et_00096','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00097','ET 8870','Payne Gde zt').
clause_of('c085_2020_et_00097','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',97,'Payne Gde zt').
et_source_item('et_ocs_085_2020',97,'pagina_23').
et_source_location('et_ocs_085_2020',97,pages([23])).
et_specification('et_ocs_085_2020',97,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Payne Gde zt').
et_provenance('c085_2020_et_00097','et_ocs_085_2020',paragraphs([97])).
et_provenance_page('c085_2020_et_00097','et_ocs_085_2020',pages([23])).
et_clause_scope('c085_2020_et_00097','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00098','ET 8870','Ll ANEXO 2 - ESPECIFICAGOES TECNICAS Da BNDES Classtinagao Controlado ate a data de aprovagao - Lern? 12 527/1t art 7°. §3° Restngde de Acesso Empresas do Sistema BNDES 2 IBM').
clause_of('c085_2020_et_00098','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',98,'Ll ANEXO 2 - ESPECIFICAGOES TECNICAS Da BNDES Classtinagao Controlado ate a data de aprovagao - Lern? 12 527/1t art 7°. §3° Restngde de Acesso Empresas do Sistema BNDES 2 IBM').
et_source_item('et_ocs_085_2020',98,'pagina_24').
et_source_location('et_ocs_085_2020',98,pages([24])).
et_specification('et_ocs_085_2020',98,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Ll ANEXO 2 - ESPECIFICAGOES TECNICAS Da BNDES Classtinagao Controlado ate a data de aprovagao - Lern? 12 527/1t art 7°. §3° Restngde de Acesso Empresas do Sistema BNDES 2 IBM').
et_provenance('c085_2020_et_00098','et_ocs_085_2020',paragraphs([98])).
et_provenance_page('c085_2020_et_00098','et_ocs_085_2020',pages([24])).
et_clause_scope('c085_2020_et_00098','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00099','ET 8870','d. Uma controladora CO? para gravagdo de fitas 3592.').
clause_of('c085_2020_et_00099','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',99,'d. Uma controladora CO? para gravagdo de fitas 3592.').
et_source_item('et_ocs_085_2020',99,'pagina_24').
et_source_location('et_ocs_085_2020',99,pages([24])).
et_specification('et_ocs_085_2020',99,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','d. Uma controladora CO? para gravagdo de fitas 3592.').
et_provenance('c085_2020_et_00099','et_ocs_085_2020',paragraphs([99])).
et_provenance_page('c085_2020_et_00099','et_ocs_085_2020',pages([24])).
et_clause_scope('c085_2020_et_00099','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00100','ET 2.2.2.3','2.2.2.3. Acriterio do BNDES, a conexao a estes periféricos podera ser realizada diretamente ou através de um switch SAN,').
clause_of('c085_2020_et_00100','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',100,'2.2.2.3. Acriterio do BNDES, a conexao a estes periféricos podera ser realizada diretamente ou através de um switch SAN,').
et_source_item('et_ocs_085_2020',100,'2.2.2.3').
et_source_location('et_ocs_085_2020',100,pages([24])).
et_specification('et_ocs_085_2020',100,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.2.2.3. Acriterio do BNDES, a conexao a estes periféricos podera ser realizada diretamente ou através de um switch SAN,').
et_provenance('c085_2020_et_00100','et_ocs_085_2020',paragraphs([100])).
et_provenance_page('c085_2020_et_00100','et_ocs_085_2020',pages([24])).
et_clause_scope('c085_2020_et_00100','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00101','ET 2.2.3','2.2.3. Apos a instalacdo bem sucedida da solucdo (principal e contingéncia) e validacao das funcionalidades pela Camissdo de Recebimento, 0 BNDES emitira').
clause_of('c085_2020_et_00101','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',101,'2.2.3. Apos a instalacdo bem sucedida da solucdo (principal e contingéncia) e validacao das funcionalidades pela Camissdo de Recebimento, 0 BNDES emitira').
et_source_item('et_ocs_085_2020',101,'2.2.3').
et_source_location('et_ocs_085_2020',101,pages([24])).
et_specification('et_ocs_085_2020',101,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.2.3. Apos a instalacdo bem sucedida da solucdo (principal e contingéncia) e validacao das funcionalidades pela Camissdo de Recebimento, 0 BNDES emitira').
et_provenance('c085_2020_et_00101','et_ocs_085_2020',paragraphs([101])).
et_provenance_page('c085_2020_et_00101','et_ocs_085_2020',pages([24])).
et_clause_scope('c085_2020_et_00101','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00102','ET 2.2.3','o Termo de Recebimento Definitivo da solugao.').
clause_of('c085_2020_et_00102','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',102,'o Termo de Recebimento Definitivo da solugao.').
et_source_item('et_ocs_085_2020',102,'pagina_24').
et_source_location('et_ocs_085_2020',102,pages([24])).
et_specification('et_ocs_085_2020',102,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','o Termo de Recebimento Definitivo da solugao.').
et_provenance('c085_2020_et_00102','et_ocs_085_2020',paragraphs([102])).
et_provenance_page('c085_2020_et_00102','et_ocs_085_2020',pages([24])).
et_clause_scope('c085_2020_et_00102','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00103','ET 2.3','2.3. GARANTIA E SERVICO DE MANUTENCAO 00S MAINFRAMES').
clause_of('c085_2020_et_00103','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',103,'2.3. GARANTIA E SERVICO DE MANUTENCAO 00S MAINFRAMES').
et_source_item('et_ocs_085_2020',103,'2.3').
et_source_location('et_ocs_085_2020',103,pages([24])).
et_specification('et_ocs_085_2020',103,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.3. GARANTIA E SERVICO DE MANUTENCAO 00S MAINFRAMES').
et_provenance('c085_2020_et_00103','et_ocs_085_2020',paragraphs([103])).
et_provenance_page('c085_2020_et_00103','et_ocs_085_2020',pages([24])).
et_clause_scope('c085_2020_et_00103','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00104','ET 2.3.1','2.3.1. A garantia e o servigo manutengao consistem na realizagdo de reparos e na substituigdo de qualquer pega, componente ou acessério dos Mainframes que').
clause_of('c085_2020_et_00104','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',104,'2.3.1. A garantia e o servigo manutengao consistem na realizagdo de reparos e na substituigdo de qualquer pega, componente ou acessério dos Mainframes que').
et_source_item('et_ocs_085_2020',104,'2.3.1').
et_source_location('et_ocs_085_2020',104,pages([24])).
et_specification('et_ocs_085_2020',104,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.3.1. A garantia e o servigo manutengao consistem na realizagdo de reparos e na substituigdo de qualquer pega, componente ou acessério dos Mainframes que').
et_provenance('c085_2020_et_00104','et_ocs_085_2020',paragraphs([104])).
et_provenance_page('c085_2020_et_00104','et_ocs_085_2020',pages([24])).
et_clause_scope('c085_2020_et_00104','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00105','ET 2.3.1','compdem a sotucdo, com o objetivo de garantir a perfeita operacdo da solugdo,').
clause_of('c085_2020_et_00105','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',105,'compdem a sotucdo, com o objetivo de garantir a perfeita operacdo da solugdo,').
et_source_item('et_ocs_085_2020',105,'pagina_24').
et_source_location('et_ocs_085_2020',105,pages([24])).
et_specification('et_ocs_085_2020',105,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','compdem a sotucdo, com o objetivo de garantir a perfeita operacdo da solugdo,').
et_provenance('c085_2020_et_00105','et_ocs_085_2020',paragraphs([105])).
et_provenance_page('c085_2020_et_00105','et_ocs_085_2020',pages([24])).
et_clause_scope('c085_2020_et_00105','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00106','ET 2.3.2','2.3.2. Oservico de manutengdo também engloba.').
clause_of('c085_2020_et_00106','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',106,'2.3.2. Oservico de manutengdo também engloba.').
et_source_item('et_ocs_085_2020',106,'2.3.2').
et_source_location('et_ocs_085_2020',106,pages([24])).
et_specification('et_ocs_085_2020',106,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.3.2. Oservico de manutengdo também engloba.').
et_provenance('c085_2020_et_00106','et_ocs_085_2020',paragraphs([106])).
et_provenance_page('c085_2020_et_00106','et_ocs_085_2020',pages([24])).
et_clause_scope('c085_2020_et_00106','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00107','ET 2321','2321. A abertura e acompanhamento de chamados tecnicos referente ao Mainframe, Suas pecas, componentes @ acessdérios, bem camo define nivel de servigo para inicio de atendimento e resolugao dos problemas').
clause_of('c085_2020_et_00107','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',107,'2321. A abertura e acompanhamento de chamados tecnicos referente ao Mainframe, Suas pecas, componentes @ acessdérios, bem camo define nivel de servigo para inicio de atendimento e resolugao dos problemas').
et_source_item('et_ocs_085_2020',107,'2321').
et_source_location('et_ocs_085_2020',107,pages([24])).
et_specification('et_ocs_085_2020',107,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2321. A abertura e acompanhamento de chamados tecnicos referente ao Mainframe, Suas pecas, componentes @ acessdérios, bem camo define nivel de servigo para inicio de atendimento e resolugao dos problemas').
et_provenance('c085_2020_et_00107','et_ocs_085_2020',paragraphs([107])).
et_provenance_page('c085_2020_et_00107','et_ocs_085_2020',pages([24])).
et_clause_scope('c085_2020_et_00107','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00108','ET 2321','relatados nesses chamados.').
clause_of('c085_2020_et_00108','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',108,'relatados nesses chamados.').
et_source_item('et_ocs_085_2020',108,'pagina_24').
et_source_location('et_ocs_085_2020',108,pages([24])).
et_specification('et_ocs_085_2020',108,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','relatados nesses chamados.').
et_provenance('c085_2020_et_00108','et_ocs_085_2020',paragraphs([108])).
et_provenance_page('c085_2020_et_00108','et_ocs_085_2020',pages([24])).
et_clause_scope('c085_2020_et_00108','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00109','ET 2.322','2.322. Os servicas de atualizagdo e corregdes de componentes de microcddigos e@ firmwares do Mainframe contratado, bem como o eventual acesso aos laboratorios de fabrica da IBM, de modo a manter').
clause_of('c085_2020_et_00109','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',109,'2.322. Os servicas de atualizagdo e corregdes de componentes de microcddigos e@ firmwares do Mainframe contratado, bem como o eventual acesso aos laboratorios de fabrica da IBM, de modo a manter').
et_source_item('et_ocs_085_2020',109,'2.322').
et_source_location('et_ocs_085_2020',109,pages([24])).
et_specification('et_ocs_085_2020',109,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.322. Os servicas de atualizagdo e corregdes de componentes de microcddigos e@ firmwares do Mainframe contratado, bem como o eventual acesso aos laboratorios de fabrica da IBM, de modo a manter').
et_provenance('c085_2020_et_00109','et_ocs_085_2020',paragraphs([109])).
et_provenance_page('c085_2020_et_00109','et_ocs_085_2020',pages([24])).
et_clause_scope('c085_2020_et_00109','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00110','ET 2.322','o equipamento em plena operagao').
clause_of('c085_2020_et_00110','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',110,'o equipamento em plena operagao').
et_source_item('et_ocs_085_2020',110,'pagina_24').
et_source_location('et_ocs_085_2020',110,pages([24])).
et_specification('et_ocs_085_2020',110,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','o equipamento em plena operagao').
et_provenance('c085_2020_et_00110','et_ocs_085_2020',paragraphs([110])).
et_provenance_page('c085_2020_et_00110','et_ocs_085_2020',pages([24])).
et_clause_scope('c085_2020_et_00110','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00111','ET 2.3.3','2.3.3. Durante o perioda de garantia, caso um dos Mainframes fornecidos nao funcione de acordo com as especificagées ou apresente sucessivas falhas que nado possam ser resolvidas, a CONTRATADA deve substitui-lo por um novo equipamento, equivalente ou superior, observando o prazo estabelecida no item 6.2.').
clause_of('c085_2020_et_00111','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',111,'2.3.3. Durante o perioda de garantia, caso um dos Mainframes fornecidos nao funcione de acordo com as especificagées ou apresente sucessivas falhas que nado possam ser resolvidas, a CONTRATADA deve substitui-lo por um novo equipamento, equivalente ou superior, observando o prazo estabelecida no item 6.2.').
et_source_item('et_ocs_085_2020',111,'2.3.3').
et_source_location('et_ocs_085_2020',111,pages([24])).
et_specification('et_ocs_085_2020',111,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.3.3. Durante o perioda de garantia, caso um dos Mainframes fornecidos nao funcione de acordo com as especificagées ou apresente sucessivas falhas que nado possam ser resolvidas, a CONTRATADA deve substitui-lo por um novo equipamento, equivalente ou superior, observando o prazo estabelecida no item 6.2.').
et_provenance('c085_2020_et_00111','et_ocs_085_2020',paragraphs([111])).
et_provenance_page('c085_2020_et_00111','et_ocs_085_2020',pages([24])).
et_clause_scope('c085_2020_et_00111','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00112','ET 2.3.4','2.3.4. Durante o perioda de vigéncia do servico de manutencdo, a CONTRATADA deve substitu qualquer pega, componente ou acessdrio que apresente defeitos, vicios de arigem ou de projeto, independentemente da vigéncia da garantia do fabricante, observando que:').
clause_of('c085_2020_et_00112','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',112,'2.3.4. Durante o perioda de vigéncia do servico de manutencdo, a CONTRATADA deve substitu qualquer pega, componente ou acessdrio que apresente defeitos, vicios de arigem ou de projeto, independentemente da vigéncia da garantia do fabricante, observando que:').
et_source_item('et_ocs_085_2020',112,'2.3.4').
et_source_location('et_ocs_085_2020',112,pages([24])).
et_specification('et_ocs_085_2020',112,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.3.4. Durante o perioda de vigéncia do servico de manutencdo, a CONTRATADA deve substitu qualquer pega, componente ou acessdrio que apresente defeitos, vicios de arigem ou de projeto, independentemente da vigéncia da garantia do fabricante, observando que:').
et_provenance('c085_2020_et_00112','et_ocs_085_2020',paragraphs([112])).
et_provenance_page('c085_2020_et_00112','et_ocs_085_2020',pages([24])).
et_clause_scope('c085_2020_et_00112','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00113','ET 2.3.4.1','2.3.4.1. As pegas, componentes e€ acessérios a serem substituidos devem ser providenciados pela Contratada, que arcara com todas as despesas referentes inerentes a substituicao, tals como transporte, tributes,').
clause_of('c085_2020_et_00113','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',113,'2.3.4.1. As pegas, componentes e€ acessérios a serem substituidos devem ser providenciados pela Contratada, que arcara com todas as despesas referentes inerentes a substituicao, tals como transporte, tributes,').
et_source_item('et_ocs_085_2020',113,'2.3.4.1').
et_source_location('et_ocs_085_2020',113,pages([24])).
et_specification('et_ocs_085_2020',113,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.3.4.1. As pegas, componentes e€ acessérios a serem substituidos devem ser providenciados pela Contratada, que arcara com todas as despesas referentes inerentes a substituicao, tals como transporte, tributes,').
et_provenance('c085_2020_et_00113','et_ocs_085_2020',paragraphs([113])).
et_provenance_page('c085_2020_et_00113','et_ocs_085_2020',pages([24])).
et_clause_scope('c085_2020_et_00113','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00114','ET 2.3.4.1','seguros e quaisquer outras.').
clause_of('c085_2020_et_00114','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',114,'seguros e quaisquer outras.').
et_source_item('et_ocs_085_2020',114,'pagina_24').
et_source_location('et_ocs_085_2020',114,pages([24])).
et_specification('et_ocs_085_2020',114,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','seguros e quaisquer outras.').
et_provenance('c085_2020_et_00114','et_ocs_085_2020',paragraphs([114])).
et_provenance_page('c085_2020_et_00114','et_ocs_085_2020',pages([24])).
et_clause_scope('c085_2020_et_00114','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00115','ET 2.3.4.1','Pagina 7 de 2').
clause_of('c085_2020_et_00115','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',115,'Pagina 7 de 2').
et_source_item('et_ocs_085_2020',115,'pagina_24').
et_source_location('et_ocs_085_2020',115,pages([24])).
et_specification('et_ocs_085_2020',115,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Pagina 7 de 2').
et_provenance('c085_2020_et_00115','et_ocs_085_2020',paragraphs([115])).
et_provenance_page('c085_2020_et_00115','et_ocs_085_2020',pages([24])).
et_clause_scope('c085_2020_et_00115','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00116','ET 2.3.4.1','Blaborade por. . Revisado por . ‘ fa iy ~ Rhy a tee £ ~ Seng a Oadone Marco dosSanjos Fernandes Felipe Curty de Rege Pinto Rodnga Simges Camas [ear Avabsia ce S sings 4 SEV CPR Avaieis te Ste TERT GPRD Coradenadar de Sas ose ATUDESE TCP RO Tarant ATIDE SF FCP re faa EY Mae ye tye Mar ca 28 ME TGS «').
clause_of('c085_2020_et_00116','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',116,'Blaborade por. . Revisado por . ‘ fa iy ~ Rhy a tee £ ~ Seng a Oadone Marco dosSanjos Fernandes Felipe Curty de Rege Pinto Rodnga Simges Camas [ear Avabsia ce S sings 4 SEV CPR Avaieis te Ste TERT GPRD Coradenadar de Sas ose ATUDESE TCP RO Tarant ATIDE SF FCP re faa EY Mae ye tye Mar ca 28 ME TGS «').
et_source_item('et_ocs_085_2020',116,'pagina_24').
et_source_location('et_ocs_085_2020',116,pages([24])).
et_specification('et_ocs_085_2020',116,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Blaborade por. . Revisado por . ‘ fa iy ~ Rhy a tee £ ~ Seng a Oadone Marco dosSanjos Fernandes Felipe Curty de Rege Pinto Rodnga Simges Camas [ear Avabsia ce S sings 4 SEV CPR Avaieis te Ste TERT GPRD Coradenadar de Sas ose ATUDESE TCP RO Tarant ATIDE SF FCP re faa EY Mae ye tye Mar ca 28 ME TGS «').
et_provenance('c085_2020_et_00116','et_ocs_085_2020',paragraphs([116])).
et_provenance_page('c085_2020_et_00116','et_ocs_085_2020',pages([24])).
et_clause_scope('c085_2020_et_00116','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00117','ET 2.3.4.1','We').
clause_of('c085_2020_et_00117','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',117,'We').
et_source_item('et_ocs_085_2020',117,'pagina_24').
et_source_location('et_ocs_085_2020',117,pages([24])).
et_specification('et_ocs_085_2020',117,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','We').
et_provenance('c085_2020_et_00117','et_ocs_085_2020',paragraphs([117])).
et_provenance_page('c085_2020_et_00117','et_ocs_085_2020',pages([24])).
et_clause_scope('c085_2020_et_00117','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00118','ET 2.3.4.1','CT ANEXO 2 ~ ESPECIFICACOES TECNICAS Os BNDES Classificacdo Controlado ate a data de aprovagaa - Lein? 1227/11. art 7° §3" Restricao de Acesso Empresas do Sistema BNDES e iEM').
clause_of('c085_2020_et_00118','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',118,'CT ANEXO 2 ~ ESPECIFICACOES TECNICAS Os BNDES Classificacdo Controlado ate a data de aprovagaa - Lein? 1227/11. art 7° §3" Restricao de Acesso Empresas do Sistema BNDES e iEM').
et_source_item('et_ocs_085_2020',118,'pagina_25').
et_source_location('et_ocs_085_2020',118,pages([25])).
et_specification('et_ocs_085_2020',118,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','CT ANEXO 2 ~ ESPECIFICACOES TECNICAS Os BNDES Classificacdo Controlado ate a data de aprovagaa - Lein? 1227/11. art 7° §3" Restricao de Acesso Empresas do Sistema BNDES e iEM').
et_provenance('c085_2020_et_00118','et_ocs_085_2020',paragraphs([118])).
et_provenance_page('c085_2020_et_00118','et_ocs_085_2020',pages([25])).
et_clause_scope('c085_2020_et_00118','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00119','ET 2.3.4.2','2.3.4.2, Todas as pecas, componentes e acessdrios utilizados ou substituidos nos reparos devem ser originais € possuir, no minimo, o mesmo').
clause_of('c085_2020_et_00119','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',119,'2.3.4.2, Todas as pecas, componentes e acessdrios utilizados ou substituidos nos reparos devem ser originais € possuir, no minimo, o mesmo').
et_source_item('et_ocs_085_2020',119,'2.3.4.2').
et_source_location('et_ocs_085_2020',119,pages([25])).
et_specification('et_ocs_085_2020',119,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.3.4.2, Todas as pecas, componentes e acessdrios utilizados ou substituidos nos reparos devem ser originais € possuir, no minimo, o mesmo').
et_provenance('c085_2020_et_00119','et_ocs_085_2020',paragraphs([119])).
et_provenance_page('c085_2020_et_00119','et_ocs_085_2020',pages([25])).
et_clause_scope('c085_2020_et_00119','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00120','ET 2.3.4.2','desempenho e caracteristicas daqueles originalmente fornecidas.').
clause_of('c085_2020_et_00120','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',120,'desempenho e caracteristicas daqueles originalmente fornecidas.').
et_source_item('et_ocs_085_2020',120,'pagina_25').
et_source_location('et_ocs_085_2020',120,pages([25])).
et_specification('et_ocs_085_2020',120,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','desempenho e caracteristicas daqueles originalmente fornecidas.').
et_provenance('c085_2020_et_00120','et_ocs_085_2020',paragraphs([120])).
et_provenance_page('c085_2020_et_00120','et_ocs_085_2020',pages([25])).
et_clause_scope('c085_2020_et_00120','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00121','ET 2.3.4.3','2.3.4.3. No caso de descontinuidade do modelo de pega, componente ou acessdrio a ser trocado, a CONTRATADA devera efetuar a reposicdo por outro de modelo compativel com os demais elementos do equipamento, e que possua especificagdes tecnicas iguais ou').
clause_of('c085_2020_et_00121','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',121,'2.3.4.3. No caso de descontinuidade do modelo de pega, componente ou acessdrio a ser trocado, a CONTRATADA devera efetuar a reposicdo por outro de modelo compativel com os demais elementos do equipamento, e que possua especificagdes tecnicas iguais ou').
et_source_item('et_ocs_085_2020',121,'2.3.4.3').
et_source_location('et_ocs_085_2020',121,pages([25])).
et_specification('et_ocs_085_2020',121,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.3.4.3. No caso de descontinuidade do modelo de pega, componente ou acessdrio a ser trocado, a CONTRATADA devera efetuar a reposicdo por outro de modelo compativel com os demais elementos do equipamento, e que possua especificagdes tecnicas iguais ou').
et_provenance('c085_2020_et_00121','et_ocs_085_2020',paragraphs([121])).
et_provenance_page('c085_2020_et_00121','et_ocs_085_2020',pages([25])).
et_clause_scope('c085_2020_et_00121','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00122','ET 2.3.4.3','superiores a0 daqueles descontinuados.').
clause_of('c085_2020_et_00122','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',122,'superiores a0 daqueles descontinuados.').
et_source_item('et_ocs_085_2020',122,'pagina_25').
et_source_location('et_ocs_085_2020',122,pages([25])).
et_specification('et_ocs_085_2020',122,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','superiores a0 daqueles descontinuados.').
et_provenance('c085_2020_et_00122','et_ocs_085_2020',paragraphs([122])).
et_provenance_page('c085_2020_et_00122','et_ocs_085_2020',pages([25])).
et_clause_scope('c085_2020_et_00122','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00123','ET 2.3.4.4','2.3.4.4. O tempo necessario ao recebimento das pecas, componentes ou acessOrios nao serd descontado do tempo para resolugdo do chamado, pata efeito de avaliagdo dos nivels de servico.').
clause_of('c085_2020_et_00123','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',123,'2.3.4.4. O tempo necessario ao recebimento das pecas, componentes ou acessOrios nao serd descontado do tempo para resolugdo do chamado, pata efeito de avaliagdo dos nivels de servico.').
et_source_item('et_ocs_085_2020',123,'2.3.4.4').
et_source_location('et_ocs_085_2020',123,pages([25])).
et_specification('et_ocs_085_2020',123,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.3.4.4. O tempo necessario ao recebimento das pecas, componentes ou acessOrios nao serd descontado do tempo para resolugdo do chamado, pata efeito de avaliagdo dos nivels de servico.').
et_provenance('c085_2020_et_00123','et_ocs_085_2020',paragraphs([123])).
et_provenance_page('c085_2020_et_00123','et_ocs_085_2020',pages([25])).
et_clause_scope('c085_2020_et_00123','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00124','ET 2.3.5','2.3.5. Agarantia e o servica de manutengdo devem:').
clause_of('c085_2020_et_00124','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',124,'2.3.5. Agarantia e o servica de manutengdo devem:').
et_source_item('et_ocs_085_2020',124,'2.3.5').
et_source_location('et_ocs_085_2020',124,pages([25])).
et_specification('et_ocs_085_2020',124,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.3.5. Agarantia e o servica de manutengdo devem:').
et_provenance('c085_2020_et_00124','et_ocs_085_2020',paragraphs([124])).
et_provenance_page('c085_2020_et_00124','et_ocs_085_2020',pages([25])).
et_clause_scope('c085_2020_et_00124','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00125','ET 23.5.1','23.5.1. Ser prestados pelo fabricante dos Mainframes.').
clause_of('c085_2020_et_00125','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',125,'23.5.1. Ser prestados pelo fabricante dos Mainframes.').
et_source_item('et_ocs_085_2020',125,'23.5.1').
et_source_location('et_ocs_085_2020',125,pages([25])).
et_specification('et_ocs_085_2020',125,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','23.5.1. Ser prestados pelo fabricante dos Mainframes.').
et_provenance('c085_2020_et_00125','et_ocs_085_2020',paragraphs([125])).
et_provenance_page('c085_2020_et_00125','et_ocs_085_2020',pages([25])).
et_clause_scope('c085_2020_et_00125','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00126','ET 2.3.5.2','2.3.5.2. Ser prestados por técnicos especializados da CONTRATADA e com as qualificagdes técnicas apropriadas para exercer as atividades').
clause_of('c085_2020_et_00126','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',126,'2.3.5.2. Ser prestados por técnicos especializados da CONTRATADA e com as qualificagdes técnicas apropriadas para exercer as atividades').
et_source_item('et_ocs_085_2020',126,'2.3.5.2').
et_source_location('et_ocs_085_2020',126,pages([25])).
et_specification('et_ocs_085_2020',126,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.3.5.2. Ser prestados por técnicos especializados da CONTRATADA e com as qualificagdes técnicas apropriadas para exercer as atividades').
et_provenance('c085_2020_et_00126','et_ocs_085_2020',paragraphs([126])).
et_provenance_page('c085_2020_et_00126','et_ocs_085_2020',pages([25])).
et_clause_scope('c085_2020_et_00126','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00127','ET 2.3.5.2','demandadas;').
clause_of('c085_2020_et_00127','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',127,'demandadas;').
et_source_item('et_ocs_085_2020',127,'pagina_25').
et_source_location('et_ocs_085_2020',127,pages([25])).
et_specification('et_ocs_085_2020',127,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','demandadas;').
et_provenance('c085_2020_et_00127','et_ocs_085_2020',paragraphs([127])).
et_provenance_page('c085_2020_et_00127','et_ocs_085_2020',pages([25])).
et_clause_scope('c085_2020_et_00127','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00128','ET 2.3.6','2.3.6. A CONTRATADA deve realizar manutencgdo preventiva, ou seja, sempre que possivel, agendar com o BNDES e realizar a manutencdo antes que as Mainframes fiquem indisponiveis ou tenham o seu desempenho significativamente reduzido.').
clause_of('c085_2020_et_00128','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',128,'2.3.6. A CONTRATADA deve realizar manutencgdo preventiva, ou seja, sempre que possivel, agendar com o BNDES e realizar a manutencdo antes que as Mainframes fiquem indisponiveis ou tenham o seu desempenho significativamente reduzido.').
et_source_item('et_ocs_085_2020',128,'2.3.6').
et_source_location('et_ocs_085_2020',128,pages([25])).
et_specification('et_ocs_085_2020',128,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.3.6. A CONTRATADA deve realizar manutencgdo preventiva, ou seja, sempre que possivel, agendar com o BNDES e realizar a manutencdo antes que as Mainframes fiquem indisponiveis ou tenham o seu desempenho significativamente reduzido.').
et_provenance('c085_2020_et_00128','et_ocs_085_2020',paragraphs([128])).
et_provenance_page('c085_2020_et_00128','et_ocs_085_2020',pages([25])).
et_clause_scope('c085_2020_et_00128','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00129','ET 2.3.7','2.3.7. Amanutencao preventiva deve:').
clause_of('c085_2020_et_00129','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',129,'2.3.7. Amanutencao preventiva deve:').
et_source_item('et_ocs_085_2020',129,'2.3.7').
et_source_location('et_ocs_085_2020',129,pages([25])).
et_specification('et_ocs_085_2020',129,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.3.7. Amanutencao preventiva deve:').
et_provenance('c085_2020_et_00129','et_ocs_085_2020',paragraphs([129])).
et_provenance_page('c085_2020_et_00129','et_ocs_085_2020',pages([25])).
et_clause_scope('c085_2020_et_00129','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00130','ET 2.3.7.1','2.3.7.1, Ser agendada com antecedéncia minima de 24 horas quando nao implicar na indisponibilidade ou interrup¢sa do funcionamento do').
clause_of('c085_2020_et_00130','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',130,'2.3.7.1, Ser agendada com antecedéncia minima de 24 horas quando nao implicar na indisponibilidade ou interrup¢sa do funcionamento do').
et_source_item('et_ocs_085_2020',130,'2.3.7.1').
et_source_location('et_ocs_085_2020',130,pages([25])).
et_specification('et_ocs_085_2020',130,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.3.7.1, Ser agendada com antecedéncia minima de 24 horas quando nao implicar na indisponibilidade ou interrup¢sa do funcionamento do').
et_provenance('c085_2020_et_00130','et_ocs_085_2020',paragraphs([130])).
et_provenance_page('c085_2020_et_00130','et_ocs_085_2020',pages([25])).
et_clause_scope('c085_2020_et_00130','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00131','ET 2.3.7.1','Mainframe').
clause_of('c085_2020_et_00131','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',131,'Mainframe').
et_source_item('et_ocs_085_2020',131,'pagina_25').
et_source_location('et_ocs_085_2020',131,pages([25])).
et_specification('et_ocs_085_2020',131,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Mainframe').
et_provenance('c085_2020_et_00131','et_ocs_085_2020',paragraphs([131])).
et_provenance_page('c085_2020_et_00131','et_ocs_085_2020',pages([25])).
et_clause_scope('c085_2020_et_00131','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00132','ET 2.3.7.2','2.3.7.2. Ser agendada com antecedéncia minima de 72 horas quando implicar').
clause_of('c085_2020_et_00132','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',132,'2.3.7.2. Ser agendada com antecedéncia minima de 72 horas quando implicar').
et_source_item('et_ocs_085_2020',132,'2.3.7.2').
et_source_location('et_ocs_085_2020',132,pages([25])).
et_specification('et_ocs_085_2020',132,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.3.7.2. Ser agendada com antecedéncia minima de 72 horas quando implicar').
et_provenance('c085_2020_et_00132','et_ocs_085_2020',paragraphs([132])).
et_provenance_page('c085_2020_et_00132','et_ocs_085_2020',pages([25])).
et_clause_scope('c085_2020_et_00132','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00133','ET 2.3.7.2','na indisponibilidade ou interrupgdo do tuncianamento do Mainframe.').
clause_of('c085_2020_et_00133','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',133,'na indisponibilidade ou interrupgdo do tuncianamento do Mainframe.').
et_source_item('et_ocs_085_2020',133,'pagina_25').
et_source_location('et_ocs_085_2020',133,pages([25])).
et_specification('et_ocs_085_2020',133,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','na indisponibilidade ou interrupgdo do tuncianamento do Mainframe.').
et_provenance('c085_2020_et_00133','et_ocs_085_2020',paragraphs([133])).
et_provenance_page('c085_2020_et_00133','et_ocs_085_2020',pages([25])).
et_clause_scope('c085_2020_et_00133','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00134','ET 2.3.7.3','2.3.7.3, Ser realizada em dia e horario previamente acardado com o BNDES, inclustve nos finais de semana ou nos horarios de baixo uso do').
clause_of('c085_2020_et_00134','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',134,'2.3.7.3, Ser realizada em dia e horario previamente acardado com o BNDES, inclustve nos finais de semana ou nos horarios de baixo uso do').
et_source_item('et_ocs_085_2020',134,'2.3.7.3').
et_source_location('et_ocs_085_2020',134,pages([25])).
et_specification('et_ocs_085_2020',134,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.3.7.3, Ser realizada em dia e horario previamente acardado com o BNDES, inclustve nos finais de semana ou nos horarios de baixo uso do').
et_provenance('c085_2020_et_00134','et_ocs_085_2020',paragraphs([134])).
et_provenance_page('c085_2020_et_00134','et_ocs_085_2020',pages([25])).
et_clause_scope('c085_2020_et_00134','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00135','ET 2.3.7.3','Mainframe.').
clause_of('c085_2020_et_00135','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',135,'Mainframe.').
et_source_item('et_ocs_085_2020',135,'pagina_25').
et_source_location('et_ocs_085_2020',135,pages([25])).
et_specification('et_ocs_085_2020',135,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Mainframe.').
et_provenance('c085_2020_et_00135','et_ocs_085_2020',paragraphs([135])).
et_provenance_page('c085_2020_et_00135','et_ocs_085_2020',pages([25])).
et_clause_scope('c085_2020_et_00135','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00136','ET 2.3.8','2.3.8. O servico de manutencdo deve incluir o acionamento autamatico do suporte técnico (coll-home) para os Mainframes, através da internet, por meio de').
clause_of('c085_2020_et_00136','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',136,'2.3.8. O servico de manutencdo deve incluir o acionamento autamatico do suporte técnico (coll-home) para os Mainframes, através da internet, por meio de').
et_source_item('et_ocs_085_2020',136,'2.3.8').
et_source_location('et_ocs_085_2020',136,pages([25])).
et_specification('et_ocs_085_2020',136,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.3.8. O servico de manutencdo deve incluir o acionamento autamatico do suporte técnico (coll-home) para os Mainframes, através da internet, por meio de').
et_provenance('c085_2020_et_00136','et_ocs_085_2020',paragraphs([136])).
et_provenance_page('c085_2020_et_00136','et_ocs_085_2020',pages([25])).
et_clause_scope('c085_2020_et_00136','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00137','ET 2.3.8','utilizacdo de canal seguro e criptografado, fazendo com que a Contratada seja').
clause_of('c085_2020_et_00137','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',137,'utilizacdo de canal seguro e criptografado, fazendo com que a Contratada seja').
et_source_item('et_ocs_085_2020',137,'pagina_25').
et_source_location('et_ocs_085_2020',137,pages([25])).
et_specification('et_ocs_085_2020',137,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','utilizacdo de canal seguro e criptografado, fazendo com que a Contratada seja').
et_provenance('c085_2020_et_00137','et_ocs_085_2020',paragraphs([137])).
et_provenance_page('c085_2020_et_00137','et_ocs_085_2020',pages([25])).
et_clause_scope('c085_2020_et_00137','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00138','ET 2.3.8','Pagina Bae 21 @laborado por: Revisade por ‘ sero, . te yl ; Sergio Gudone Marco dosAanths Fernandes Felipe Curty do Regs Pinto Anabsig ve festeras ATHEESET GPRD Avaista de Sigler THESE TGPRO —serdamadar te BOSE NORA NWie= late ENR M,').
clause_of('c085_2020_et_00138','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',138,'Pagina Bae 21 @laborado por: Revisade por ‘ sero, . te yl ; Sergio Gudone Marco dosAanths Fernandes Felipe Curty do Regs Pinto Anabsig ve festeras ATHEESET GPRD Avaista de Sigler THESE TGPRO —serdamadar te BOSE NORA NWie= late ENR M,').
et_source_item('et_ocs_085_2020',138,'pagina_25').
et_source_location('et_ocs_085_2020',138,pages([25])).
et_specification('et_ocs_085_2020',138,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Pagina Bae 21 @laborado por: Revisade por ‘ sero, . te yl ; Sergio Gudone Marco dosAanths Fernandes Felipe Curty do Regs Pinto Anabsig ve festeras ATHEESET GPRD Avaista de Sigler THESE TGPRO —serdamadar te BOSE NORA NWie= late ENR M,').
et_provenance('c085_2020_et_00138','et_ocs_085_2020',paragraphs([138])).
et_provenance_page('c085_2020_et_00138','et_ocs_085_2020',pages([25])).
et_clause_scope('c085_2020_et_00138','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00139','ET 2.3.8','“SBT').
clause_of('c085_2020_et_00139','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',139,'“SBT').
et_source_item('et_ocs_085_2020',139,'pagina_25').
et_source_location('et_ocs_085_2020',139,pages([25])).
et_specification('et_ocs_085_2020',139,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','“SBT').
et_provenance('c085_2020_et_00139','et_ocs_085_2020',paragraphs([139])).
et_provenance_page('c085_2020_et_00139','et_ocs_085_2020',pages([25])).
et_clause_scope('c085_2020_et_00139','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00140','ET 2.3.8','BS BAIDES ANEXO 2 - ESPECIF ICAGOES TECNICAS').
clause_of('c085_2020_et_00140','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',140,'BS BAIDES ANEXO 2 - ESPECIF ICAGOES TECNICAS').
et_source_item('et_ocs_085_2020',140,'pagina_26').
et_source_location('et_ocs_085_2020',140,pages([26])).
et_specification('et_ocs_085_2020',140,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','BS BAIDES ANEXO 2 - ESPECIF ICAGOES TECNICAS').
et_provenance('c085_2020_et_00140','et_ocs_085_2020',paragraphs([140])).
et_provenance_page('c085_2020_et_00140','et_ocs_085_2020',pages([26])).
et_clause_scope('c085_2020_et_00140','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00141','ET 2.3','2.3.9').
clause_of('c085_2020_et_00141','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',141,'2.3.9').
et_source_item('et_ocs_085_2020',141,'2.3').
et_source_location('et_ocs_085_2020',141,pages([26])).
et_specification('et_ocs_085_2020',141,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.3.9').
et_provenance('c085_2020_et_00141','et_ocs_085_2020',paragraphs([141])).
et_provenance_page('c085_2020_et_00141','et_ocs_085_2020',pages([26])).
et_clause_scope('c085_2020_et_00141','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00142','ET 2.4','2.4.').
clause_of('c085_2020_et_00142','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',142,'2.4.').
et_source_item('et_ocs_085_2020',142,'2.4').
et_source_location('et_ocs_085_2020',142,pages([26])).
et_specification('et_ocs_085_2020',142,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.4.').
et_provenance('c085_2020_et_00142','et_ocs_085_2020',paragraphs([142])).
et_provenance_page('c085_2020_et_00142','et_ocs_085_2020',pages([26])).
et_clause_scope('c085_2020_et_00142','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00143','ET 2.4.1','2.4.1,').
clause_of('c085_2020_et_00143','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',143,'2.4.1,').
et_source_item('et_ocs_085_2020',143,'2.4.1').
et_source_location('et_ocs_085_2020',143,pages([26])).
et_specification('et_ocs_085_2020',143,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.4.1,').
et_provenance('c085_2020_et_00143','et_ocs_085_2020',paragraphs([143])).
et_provenance_page('c085_2020_et_00143','et_ocs_085_2020',pages([26])).
et_clause_scope('c085_2020_et_00143','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00144','ET 2.4.2','2.4.2.').
clause_of('c085_2020_et_00144','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',144,'2.4.2.').
et_source_item('et_ocs_085_2020',144,'2.4.2').
et_source_location('et_ocs_085_2020',144,pages([26])).
et_specification('et_ocs_085_2020',144,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.4.2.').
et_provenance('c085_2020_et_00144','et_ocs_085_2020',paragraphs([144])).
et_provenance_page('c085_2020_et_00144','et_ocs_085_2020',pages([26])).
et_clause_scope('c085_2020_et_00144','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00145','ET 2.43','2.43.').
clause_of('c085_2020_et_00145','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',145,'2.43.').
et_source_item('et_ocs_085_2020',145,'2.43').
et_source_location('et_ocs_085_2020',145,pages([26])).
et_specification('et_ocs_085_2020',145,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.43.').
et_provenance('c085_2020_et_00145','et_ocs_085_2020',paragraphs([145])).
et_provenance_page('c085_2020_et_00145','et_ocs_085_2020',pages([26])).
et_clause_scope('c085_2020_et_00145','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00146','ET 2.43','~~ ANEXO 2 - ESPECIFICACOES TECNIGAS Os BNDES Ciassiticagao Contolado ate a data dé aprovagan -Lern’ t2527/14 art oe §38 Restrig¢aa de Acesso Empresas do Sisterna BNDES « IBM').
clause_of('c085_2020_et_00146','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',146,'~~ ANEXO 2 - ESPECIFICACOES TECNIGAS Os BNDES Ciassiticagao Contolado ate a data dé aprovagan -Lern’ t2527/14 art oe §38 Restrig¢aa de Acesso Empresas do Sisterna BNDES « IBM').
et_source_item('et_ocs_085_2020',146,'pagina_27').
et_source_location('et_ocs_085_2020',146,pages([27])).
et_specification('et_ocs_085_2020',146,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','~~ ANEXO 2 - ESPECIFICACOES TECNIGAS Os BNDES Ciassiticagao Contolado ate a data dé aprovagan -Lern’ t2527/14 art oe §38 Restrig¢aa de Acesso Empresas do Sisterna BNDES « IBM').
et_provenance('c085_2020_et_00146','et_ocs_085_2020',paragraphs([146])).
et_provenance_page('c085_2020_et_00146','et_ocs_085_2020',pages([27])).
et_clause_scope('c085_2020_et_00146','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00147','ET 2.4.4','2.4.4, A modalidade de cobrancga usada na cessda de uso de licenga referente ao software DITTO, a modalidade de cobranga aplicada é a TWLC (Tiered Entry Workload License Charges). Nesta modalidade o valor mensal cabrado é fixo,').
clause_of('c085_2020_et_00147','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',147,'2.4.4, A modalidade de cobrancga usada na cessda de uso de licenga referente ao software DITTO, a modalidade de cobranga aplicada é a TWLC (Tiered Entry Workload License Charges). Nesta modalidade o valor mensal cabrado é fixo,').
et_source_item('et_ocs_085_2020',147,'2.4.4').
et_source_location('et_ocs_085_2020',147,pages([27])).
et_specification('et_ocs_085_2020',147,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.4.4, A modalidade de cobrancga usada na cessda de uso de licenga referente ao software DITTO, a modalidade de cobranga aplicada é a TWLC (Tiered Entry Workload License Charges). Nesta modalidade o valor mensal cabrado é fixo,').
et_provenance('c085_2020_et_00147','et_ocs_085_2020',paragraphs([147])).
et_provenance_page('c085_2020_et_00147','et_ocs_085_2020',pages([27])).
et_clause_scope('c085_2020_et_00147','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00148','ET 2.4.4','independente do cansumo efetivo do equipamento.').
clause_of('c085_2020_et_00148','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',148,'independente do cansumo efetivo do equipamento.').
et_source_item('et_ocs_085_2020',148,'pagina_27').
et_source_location('et_ocs_085_2020',148,pages([27])).
et_specification('et_ocs_085_2020',148,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','independente do cansumo efetivo do equipamento.').
et_provenance('c085_2020_et_00148','et_ocs_085_2020',paragraphs([148])).
et_provenance_page('c085_2020_et_00148','et_ocs_085_2020',pages([27])).
et_clause_scope('c085_2020_et_00148','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00149','ET 2.4.5','2.4.5. As duas modalidades de cobranca, AEVWLC e TWLC, abarcam tambem o servico de manutencao e suporte tecnico (5&5), possibilitando ao BNDES efetuar chamacos telefanicos e receber suporte técnico remoto, atualizagdes').
clause_of('c085_2020_et_00149','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',149,'2.4.5. As duas modalidades de cobranca, AEVWLC e TWLC, abarcam tambem o servico de manutencao e suporte tecnico (5&5), possibilitando ao BNDES efetuar chamacos telefanicos e receber suporte técnico remoto, atualizagdes').
et_source_item('et_ocs_085_2020',149,'2.4.5').
et_source_location('et_ocs_085_2020',149,pages([27])).
et_specification('et_ocs_085_2020',149,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.4.5. As duas modalidades de cobranca, AEVWLC e TWLC, abarcam tambem o servico de manutencao e suporte tecnico (5&5), possibilitando ao BNDES efetuar chamacos telefanicos e receber suporte técnico remoto, atualizagdes').
et_provenance('c085_2020_et_00149','et_ocs_085_2020',paragraphs([149])).
et_provenance_page('c085_2020_et_00149','et_ocs_085_2020',pages([27])).
et_clause_scope('c085_2020_et_00149','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00150','ET 2.4.5','de subversdes e correcdes dos softwares licenciados.').
clause_of('c085_2020_et_00150','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',150,'de subversdes e correcdes dos softwares licenciados.').
et_source_item('et_ocs_085_2020',150,'pagina_27').
et_source_location('et_ocs_085_2020',150,pages([27])).
et_specification('et_ocs_085_2020',150,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','de subversdes e correcdes dos softwares licenciados.').
et_provenance('c085_2020_et_00150','et_ocs_085_2020',paragraphs([150])).
et_provenance_page('c085_2020_et_00150','et_ocs_085_2020',pages([27])).
et_clause_scope('c085_2020_et_00150','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00151','ET 2.5','2.5. SERVICOS DE SUPORTE TECNICO AOS SOFTWARES').
clause_of('c085_2020_et_00151','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',151,'2.5. SERVICOS DE SUPORTE TECNICO AOS SOFTWARES').
et_source_item('et_ocs_085_2020',151,'2.5').
et_source_location('et_ocs_085_2020',151,pages([27])).
et_specification('et_ocs_085_2020',151,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.5. SERVICOS DE SUPORTE TECNICO AOS SOFTWARES').
et_provenance('c085_2020_et_00151','et_ocs_085_2020',paragraphs([151])).
et_provenance_page('c085_2020_et_00151','et_ocs_085_2020',pages([27])).
et_clause_scope('c085_2020_et_00151','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00152','ET 25.1','25.1, © servico de suporte técnico (5&5) contempla os softwares da IBM: z/OS, COBOL, DITTO, Workload Scheduler Server (IWS) e demais componentes ec permite que o BNDES:').
clause_of('c085_2020_et_00152','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',152,'25.1, © servico de suporte técnico (5&5) contempla os softwares da IBM: z/OS, COBOL, DITTO, Workload Scheduler Server (IWS) e demais componentes ec permite que o BNDES:').
et_source_item('et_ocs_085_2020',152,'25.1').
et_source_location('et_ocs_085_2020',152,pages([27])).
et_specification('et_ocs_085_2020',152,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','25.1, © servico de suporte técnico (5&5) contempla os softwares da IBM: z/OS, COBOL, DITTO, Workload Scheduler Server (IWS) e demais componentes ec permite que o BNDES:').
et_provenance('c085_2020_et_00152','et_ocs_085_2020',paragraphs([152])).
et_provenance_page('c085_2020_et_00152','et_ocs_085_2020',pages([27])).
et_clause_scope('c085_2020_et_00152','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00153','ET 2.5.1.1','2.5.1.1. Abra chamados para resolucdo de problemas, pedido de informagdes').
clause_of('c085_2020_et_00153','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',153,'2.5.1.1. Abra chamados para resolucdo de problemas, pedido de informagdes').
et_source_item('et_ocs_085_2020',153,'2.5.1.1').
et_source_location('et_ocs_085_2020',153,pages([27])).
et_specification('et_ocs_085_2020',153,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.5.1.1. Abra chamados para resolucdo de problemas, pedido de informagdes').
et_provenance('c085_2020_et_00153','et_ocs_085_2020',paragraphs([153])).
et_provenance_page('c085_2020_et_00153','et_ocs_085_2020',pages([27])).
et_clause_scope('c085_2020_et_00153','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00154','ET 2.5.1.1','e esclarecimento de dividas;').
clause_of('c085_2020_et_00154','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',154,'e esclarecimento de dividas;').
et_source_item('et_ocs_085_2020',154,'pagina_27').
et_source_location('et_ocs_085_2020',154,pages([27])).
et_specification('et_ocs_085_2020',154,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','e esclarecimento de dividas;').
et_provenance('c085_2020_et_00154','et_ocs_085_2020',paragraphs([154])).
et_provenance_page('c085_2020_et_00154','et_ocs_085_2020',pages([27])).
et_clause_scope('c085_2020_et_00154','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00155','ET 2.5.12','2.5.12. Receba atualizagées dos softwares, contendo dentre outros, as correcdes de bugs, correcdes de seguranca e novas funcionalidades').
clause_of('c085_2020_et_00155','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',155,'2.5.12. Receba atualizagées dos softwares, contendo dentre outros, as correcdes de bugs, correcdes de seguranca e novas funcionalidades').
et_source_item('et_ocs_085_2020',155,'2.5.12').
et_source_location('et_ocs_085_2020',155,pages([27])).
et_specification('et_ocs_085_2020',155,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.5.12. Receba atualizagées dos softwares, contendo dentre outros, as correcdes de bugs, correcdes de seguranca e novas funcionalidades').
et_provenance('c085_2020_et_00155','et_ocs_085_2020',paragraphs([155])).
et_provenance_page('c085_2020_et_00155','et_ocs_085_2020',pages([27])).
et_clause_scope('c085_2020_et_00155','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00156','ET 2.5.12','disponiveis nos softwares,').
clause_of('c085_2020_et_00156','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',156,'disponiveis nos softwares,').
et_source_item('et_ocs_085_2020',156,'pagina_27').
et_source_location('et_ocs_085_2020',156,pages([27])).
et_specification('et_ocs_085_2020',156,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','disponiveis nos softwares,').
et_provenance('c085_2020_et_00156','et_ocs_085_2020',paragraphs([156])).
et_provenance_page('c085_2020_et_00156','et_ocs_085_2020',pages([27])).
et_clause_scope('c085_2020_et_00156','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00157','ET 2.5.1.3','2.5.1.3. Acesse os codigos-fonte ou executdvels das ultimas versdes e@').
clause_of('c085_2020_et_00157','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',157,'2.5.1.3. Acesse os codigos-fonte ou executdvels das ultimas versdes e@').
et_source_item('et_ocs_085_2020',157,'2.5.1.3').
et_source_location('et_ocs_085_2020',157,pages([27])).
et_specification('et_ocs_085_2020',157,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.5.1.3. Acesse os codigos-fonte ou executdvels das ultimas versdes e@').
et_provenance('c085_2020_et_00157','et_ocs_085_2020',paragraphs([157])).
et_provenance_page('c085_2020_et_00157','et_ocs_085_2020',pages([27])).
et_clause_scope('c085_2020_et_00157','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00158','ET 2.5.1.3','subversdes dos softwares.').
clause_of('c085_2020_et_00158','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',158,'subversdes dos softwares.').
et_source_item('et_ocs_085_2020',158,'pagina_27').
et_source_location('et_ocs_085_2020',158,pages([27])).
et_specification('et_ocs_085_2020',158,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','subversdes dos softwares.').
et_provenance('c085_2020_et_00158','et_ocs_085_2020',paragraphs([158])).
et_provenance_page('c085_2020_et_00158','et_ocs_085_2020',pages([27])).
et_clause_scope('c085_2020_et_00158','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00159','ET 2.5.2','2.5.2, Oservico telessuporte deve permitir a abertura de chamados com, pelo menos,').
clause_of('c085_2020_et_00159','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',159,'2.5.2, Oservico telessuporte deve permitir a abertura de chamados com, pelo menos,').
et_source_item('et_ocs_085_2020',159,'2.5.2').
et_source_location('et_ocs_085_2020',159,pages([27])).
et_specification('et_ocs_085_2020',159,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.5.2, Oservico telessuporte deve permitir a abertura de chamados com, pelo menos,').
et_provenance('c085_2020_et_00159','et_ocs_085_2020',paragraphs([159])).
et_provenance_page('c085_2020_et_00159','et_ocs_085_2020',pages([27])).
et_clause_scope('c085_2020_et_00159','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00160','ET 2.5.2','os seguintes objetivos').
clause_of('c085_2020_et_00160','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',160,'os seguintes objetivos').
et_source_item('et_ocs_085_2020',160,'pagina_27').
et_source_location('et_ocs_085_2020',160,pages([27])).
et_specification('et_ocs_085_2020',160,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','os seguintes objetivos').
et_provenance('c085_2020_et_00160','et_ocs_085_2020',paragraphs([160])).
et_provenance_page('c085_2020_et_00160','et_ocs_085_2020',pages([27])).
et_clause_scope('c085_2020_et_00160','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00161','ET 25.2.1','25.2.1. Auxilio na investigacado de causa raz de problemas ocorridos (atraves,').
clause_of('c085_2020_et_00161','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',161,'25.2.1. Auxilio na investigacado de causa raz de problemas ocorridos (atraves,').
et_source_item('et_ocs_085_2020',161,'25.2.1').
et_source_location('et_ocs_085_2020',161,pages([27])).
et_specification('et_ocs_085_2020',161,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','25.2.1. Auxilio na investigacado de causa raz de problemas ocorridos (atraves,').
et_provenance('c085_2020_et_00161','et_ocs_085_2020',paragraphs([161])).
et_provenance_page('c085_2020_et_00161','et_ocs_085_2020',pages([27])).
et_clause_scope('c085_2020_et_00161','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00162','ET 25.2.1','por exemple, da interpretagao de “traces” e “dumps’),').
clause_of('c085_2020_et_00162','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',162,'por exemple, da interpretagao de “traces” e “dumps’),').
et_source_item('et_ocs_085_2020',162,'pagina_27').
et_source_location('et_ocs_085_2020',162,pages([27])).
et_specification('et_ocs_085_2020',162,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','por exemple, da interpretagao de “traces” e “dumps’),').
et_provenance('c085_2020_et_00162','et_ocs_085_2020',paragraphs([162])).
et_provenance_page('c085_2020_et_00162','et_ocs_085_2020',pages([27])).
et_clause_scope('c085_2020_et_00162','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00163','ET 2.5.2.2','2.5.2.2. Orientagdo a respeito de instalacdo, atualizagdo e configuragao de').
clause_of('c085_2020_et_00163','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',163,'2.5.2.2. Orientagdo a respeito de instalacdo, atualizagdo e configuragao de').
et_source_item('et_ocs_085_2020',163,'2.5.2.2').
et_source_location('et_ocs_085_2020',163,pages([27])).
et_specification('et_ocs_085_2020',163,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.5.2.2. Orientagdo a respeito de instalacdo, atualizagdo e configuragao de').
et_provenance('c085_2020_et_00163','et_ocs_085_2020',paragraphs([163])).
et_provenance_page('c085_2020_et_00163','et_ocs_085_2020',pages([27])).
et_clause_scope('c085_2020_et_00163','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00164','ET 2.5.2.2','software IBM no grande porte, ¢').
clause_of('c085_2020_et_00164','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',164,'software IBM no grande porte, ¢').
et_source_item('et_ocs_085_2020',164,'pagina_27').
et_source_location('et_ocs_085_2020',164,pages([27])).
et_specification('et_ocs_085_2020',164,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','software IBM no grande porte, ¢').
et_provenance('c085_2020_et_00164','et_ocs_085_2020',paragraphs([164])).
et_provenance_page('c085_2020_et_00164','et_ocs_085_2020',pages([27])).
et_clause_scope('c085_2020_et_00164','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00165','ET 2.5.2.3','2.5.2.3. Onentagdo sobre uso e configuragdo de componentes fisicos (hardware) do ambiente de grande porte, quando este esta correlacionado a algum software IBM instalado').
clause_of('c085_2020_et_00165','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',165,'2.5.2.3. Onentagdo sobre uso e configuragdo de componentes fisicos (hardware) do ambiente de grande porte, quando este esta correlacionado a algum software IBM instalado').
et_source_item('et_ocs_085_2020',165,'2.5.2.3').
et_source_location('et_ocs_085_2020',165,pages([27])).
et_specification('et_ocs_085_2020',165,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.5.2.3. Onentagdo sobre uso e configuragdo de componentes fisicos (hardware) do ambiente de grande porte, quando este esta correlacionado a algum software IBM instalado').
et_provenance('c085_2020_et_00165','et_ocs_085_2020',paragraphs([165])).
et_provenance_page('c085_2020_et_00165','et_ocs_085_2020',pages([27])).
et_clause_scope('c085_2020_et_00165','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00166','ET 2.5.3','2.5.3. A prestagdo dos servicas de suporte técnico ($&5) e telessuporte deve ser feita por meio de contato telefénico au em site disponibilizado pela BM').
clause_of('c085_2020_et_00166','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',166,'2.5.3. A prestagdo dos servicas de suporte técnico ($&5) e telessuporte deve ser feita por meio de contato telefénico au em site disponibilizado pela BM').
et_source_item('et_ocs_085_2020',166,'2.5.3').
et_source_location('et_ocs_085_2020',166,pages([27])).
et_specification('et_ocs_085_2020',166,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.5.3. A prestagdo dos servicas de suporte técnico ($&5) e telessuporte deve ser feita por meio de contato telefénico au em site disponibilizado pela BM').
et_provenance('c085_2020_et_00166','et_ocs_085_2020',paragraphs([166])).
et_provenance_page('c085_2020_et_00166','et_ocs_085_2020',pages([27])).
et_clause_scope('c085_2020_et_00166','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00167','ET 2.5.3','Pagina 16 Me 21').
clause_of('c085_2020_et_00167','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',167,'Pagina 16 Me 21').
et_source_item('et_ocs_085_2020',167,'pagina_27').
et_source_location('et_ocs_085_2020',167,pages([27])).
et_specification('et_ocs_085_2020',167,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Pagina 16 Me 21').
et_provenance('c085_2020_et_00167','et_ocs_085_2020',paragraphs([167])).
et_provenance_page('c085_2020_et_00167','et_ocs_085_2020',pages([27])).
et_clause_scope('c085_2020_et_00167','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00168','ET 2.5.3','ANEXO 2 - ESPECIFICAGGES TECNICAS').
clause_of('c085_2020_et_00168','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',168,'ANEXO 2 - ESPECIFICAGGES TECNICAS').
et_source_item('et_ocs_085_2020',168,'pagina_28').
et_source_location('et_ocs_085_2020',168,pages([28])).
et_specification('et_ocs_085_2020',168,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','ANEXO 2 - ESPECIFICAGGES TECNICAS').
et_provenance('c085_2020_et_00168','et_ocs_085_2020',paragraphs([168])).
et_provenance_page('c085_2020_et_00168','et_ocs_085_2020',pages([28])).
et_clause_scope('c085_2020_et_00168','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00169','ET 2.5.3','ey 7 Os BNDES Classificagao Controlado ate a data de aprovagao - Lenn? 12 $2711. art 7° ga Restrigdo de Acesso Empresas do Sistema BNDES e IBM').
clause_of('c085_2020_et_00169','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',169,'ey 7 Os BNDES Classificagao Controlado ate a data de aprovagao - Lenn? 12 $2711. art 7° ga Restrigdo de Acesso Empresas do Sistema BNDES e IBM').
et_source_item('et_ocs_085_2020',169,'pagina_28').
et_source_location('et_ocs_085_2020',169,pages([28])).
et_specification('et_ocs_085_2020',169,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','ey 7 Os BNDES Classificagao Controlado ate a data de aprovagao - Lenn? 12 $2711. art 7° ga Restrigdo de Acesso Empresas do Sistema BNDES e IBM').
et_provenance('c085_2020_et_00169','et_ocs_085_2020',paragraphs([169])).
et_provenance_page('c085_2020_et_00169','et_ocs_085_2020',pages([28])).
et_clause_scope('c085_2020_et_00169','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00170','ET 2.5.4','2.5.4. OS').
clause_of('c085_2020_et_00170','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',170,'2.5.4. OS').
et_source_item('et_ocs_085_2020',170,'2.5.4').
et_source_location('et_ocs_085_2020',170,pages([28])).
et_specification('et_ocs_085_2020',170,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.5.4. OS').
et_provenance('c085_2020_et_00170','et_ocs_085_2020',paragraphs([170])).
et_provenance_page('c085_2020_et_00170','et_ocs_085_2020',pages([28])).
et_clause_scope('c085_2020_et_00170','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00171','ET 3.1','3.1,').
clause_of('c085_2020_et_00171','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',171,'3.1,').
et_source_item('et_ocs_085_2020',171,'3.1').
et_source_location('et_ocs_085_2020',171,pages([28])).
et_specification('et_ocs_085_2020',171,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','3.1,').
et_provenance('c085_2020_et_00171','et_ocs_085_2020',paragraphs([171])).
et_provenance_page('c085_2020_et_00171','et_ocs_085_2020',pages([28])).
et_clause_scope('c085_2020_et_00171','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00172','ET 3','3.2').
clause_of('c085_2020_et_00172','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',172,'3.2').
et_source_item('et_ocs_085_2020',172,'3').
et_source_location('et_ocs_085_2020',172,pages([28])).
et_specification('et_ocs_085_2020',172,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','3.2').
et_provenance('c085_2020_et_00172','et_ocs_085_2020',paragraphs([172])).
et_provenance_page('c085_2020_et_00172','et_ocs_085_2020',pages([28])).
et_clause_scope('c085_2020_et_00172','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00173','ET 3','softwares IBM instalados no Mainframe do BNDES encontram-se atualmente nas seguintes versdes: Software Versado 2/0$ 2.2 coBoL 5.2 DITTO 13 IWS Server 9.3').
clause_of('c085_2020_et_00173','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',173,'softwares IBM instalados no Mainframe do BNDES encontram-se atualmente nas seguintes versdes: Software Versado 2/0$ 2.2 coBoL 5.2 DITTO 13 IWS Server 9.3').
et_source_item('et_ocs_085_2020',173,'pagina_28').
et_source_location('et_ocs_085_2020',173,pages([28])).
et_specification('et_ocs_085_2020',173,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','softwares IBM instalados no Mainframe do BNDES encontram-se atualmente nas seguintes versdes: Software Versado 2/0$ 2.2 coBoL 5.2 DITTO 13 IWS Server 9.3').
et_provenance('c085_2020_et_00173','et_ocs_085_2020',paragraphs([173])).
et_provenance_page('c085_2020_et_00173','et_ocs_085_2020',pages([28])).
et_clause_scope('c085_2020_et_00173','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00174','ET 2.5.4.1','2.5.4.1. Caso os softwares sejam atualizados para novas versdes devidamente').
clause_of('c085_2020_et_00174','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',174,'2.5.4.1. Caso os softwares sejam atualizados para novas versdes devidamente').
et_source_item('et_ocs_085_2020',174,'2.5.4.1').
et_source_location('et_ocs_085_2020',174,pages([28])).
et_specification('et_ocs_085_2020',174,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.5.4.1. Caso os softwares sejam atualizados para novas versdes devidamente').
et_provenance('c085_2020_et_00174','et_ocs_085_2020',paragraphs([174])).
et_provenance_page('c085_2020_et_00174','et_ocs_085_2020',pages([28])).
et_clause_scope('c085_2020_et_00174','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00175','ET 2.5.4.1','suportadas pela IBM, a IBM de suporte tecnico (S&S) e teles:').
clause_of('c085_2020_et_00175','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',175,'suportadas pela IBM, a IBM de suporte tecnico (S&S) e teles:').
et_source_item('et_ocs_085_2020',175,'pagina_28').
et_source_location('et_ocs_085_2020',175,pages([28])).
et_specification('et_ocs_085_2020',175,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','suportadas pela IBM, a IBM de suporte tecnico (S&S) e teles:').
et_provenance('c085_2020_et_00175','et_ocs_085_2020',paragraphs([175])).
et_provenance_page('c085_2020_et_00175','et_ocs_085_2020',pages([28])).
et_clause_scope('c085_2020_et_00175','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00176','ET 2.5.4.1','ve continuar prestando os servicos de').
clause_of('c085_2020_et_00176','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',176,'ve continuar prestando os servicos de').
et_source_item('et_ocs_085_2020',176,'pagina_28').
et_source_location('et_ocs_085_2020',176,pages([28])).
et_specification('et_ocs_085_2020',176,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','ve continuar prestando os servicos de').
et_provenance('c085_2020_et_00176','et_ocs_085_2020',paragraphs([176])).
et_provenance_page('c085_2020_et_00176','et_ocs_085_2020',pages([28])).
et_clause_scope('c085_2020_et_00176','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00177','ET 2.5.4.1','suporte para as novas versdes, sem').
clause_of('c085_2020_et_00177','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',177,'suporte para as novas versdes, sem').
et_source_item('et_ocs_085_2020',177,'pagina_28').
et_source_location('et_ocs_085_2020',177,pages([28])).
et_specification('et_ocs_085_2020',177,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','suporte para as novas versdes, sem').
et_provenance('c085_2020_et_00177','et_ocs_085_2020',paragraphs([177])).
et_provenance_page('c085_2020_et_00177','et_ocs_085_2020',pages([28])).
et_clause_scope('c085_2020_et_00177','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00178','ET 2.5.4.1','custos adicionais ou qualquer prejuizo para o BNDES.').
clause_of('c085_2020_et_00178','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',178,'custos adicionais ou qualquer prejuizo para o BNDES.').
et_source_item('et_ocs_085_2020',178,'pagina_28').
et_source_location('et_ocs_085_2020',178,pages([28])).
et_specification('et_ocs_085_2020',178,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','custos adicionais ou qualquer prejuizo para o BNDES.').
et_provenance('c085_2020_et_00178','et_ocs_085_2020',paragraphs([178])).
et_provenance_page('c085_2020_et_00178','et_ocs_085_2020',pages([28])).
et_clause_scope('c085_2020_et_00178','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00179','ET 2.5.4.1','VIGENCIA').
clause_of('c085_2020_et_00179','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',179,'VIGENCIA').
et_source_item('et_ocs_085_2020',179,'pagina_28').
et_source_location('et_ocs_085_2020',179,pages([28])).
et_specification('et_ocs_085_2020',179,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','VIGENCIA').
et_provenance('c085_2020_et_00179','et_ocs_085_2020',paragraphs([179])).
et_provenance_page('c085_2020_et_00179','et_ocs_085_2020',pages([28])).
et_clause_scope('c085_2020_et_00179','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00180','ET 2.5.4.1','O prazo de vigéncia do contrato sera de 60 meses a contar da data da').
clause_of('c085_2020_et_00180','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',180,'O prazo de vigéncia do contrato sera de 60 meses a contar da data da').
et_source_item('et_ocs_085_2020',180,'pagina_28').
et_source_location('et_ocs_085_2020',180,pages([28])).
et_specification('et_ocs_085_2020',180,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','O prazo de vigéncia do contrato sera de 60 meses a contar da data da').
et_provenance('c085_2020_et_00180','et_ocs_085_2020',paragraphs([180])).
et_provenance_page('c085_2020_et_00180','et_ocs_085_2020',pages([28])).
et_clause_scope('c085_2020_et_00180','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00181','ET 2.5.4.1','assinatura, sendo:').
clause_of('c085_2020_et_00181','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',181,'assinatura, sendo:').
et_source_item('et_ocs_085_2020',181,'pagina_28').
et_source_location('et_ocs_085_2020',181,pages([28])).
et_specification('et_ocs_085_2020',181,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','assinatura, sendo:').
et_provenance('c085_2020_et_00181','et_ocs_085_2020',paragraphs([181])).
et_provenance_page('c085_2020_et_00181','et_ocs_085_2020',pages([28])).
et_clause_scope('c085_2020_et_00181','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00182','ET 3.1.1.36','3.1.1. 36 meses de garantia, contado').
clause_of('c085_2020_et_00182','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',182,'3.1.1. 36 meses de garantia, contado').
et_source_item('et_ocs_085_2020',182,'3.1.1.36').
et_source_location('et_ocs_085_2020',182,pages([28])).
et_specification('et_ocs_085_2020',182,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','3.1.1. 36 meses de garantia, contado').
et_provenance('c085_2020_et_00182','et_ocs_085_2020',paragraphs([182])).
et_provenance_page('c085_2020_et_00182','et_ocs_085_2020',pages([28])).
et_clause_scope('c085_2020_et_00182','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00183','ET 3.1.1.36','Recebimento Definitive da soluca').
clause_of('c085_2020_et_00183','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',183,'Recebimento Definitive da soluca').
et_source_item('et_ocs_085_2020',183,'pagina_28').
et_source_location('et_ocs_085_2020',183,pages([28])).
et_specification('et_ocs_085_2020',183,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Recebimento Definitive da soluca').
et_provenance('c085_2020_et_00183','et_ocs_085_2020',paragraphs([183])).
et_provenance_page('c085_2020_et_00183','et_ocs_085_2020',pages([28])).
et_clause_scope('c085_2020_et_00183','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00184','ET 3.1.1.36','§ a partir da emissao do Termo de').
clause_of('c085_2020_et_00184','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',184,'§ a partir da emissao do Termo de').
et_source_item('et_ocs_085_2020',184,'pagina_28').
et_source_location('et_ocs_085_2020',184,pages([28])).
et_specification('et_ocs_085_2020',184,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','§ a partir da emissao do Termo de').
et_provenance('c085_2020_et_00184','et_ocs_085_2020',paragraphs([184])).
et_provenance_page('c085_2020_et_00184','et_ocs_085_2020',pages([28])).
et_clause_scope('c085_2020_et_00184','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00185','ET 3.1.1.36','0;').
clause_of('c085_2020_et_00185','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',185,'0;').
et_source_item('et_ocs_085_2020',185,'pagina_28').
et_source_location('et_ocs_085_2020',185,pages([28])).
et_specification('et_ocs_085_2020',185,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','0;').
et_provenance('c085_2020_et_00185','et_ocs_085_2020',paragraphs([185])).
et_provenance_page('c085_2020_et_00185','et_ocs_085_2020',pages([28])).
et_clause_scope('c085_2020_et_00185','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00186','ET 3.1.2','3.1.2. até 60 meses para 0 servico de servico de manutencao de equipamenta,').
clause_of('c085_2020_et_00186','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',186,'3.1.2. até 60 meses para 0 servico de servico de manutencao de equipamenta,').
et_source_item('et_ocs_085_2020',186,'3.1.2').
et_source_location('et_ocs_085_2020',186,pages([28])).
et_specification('et_ocs_085_2020',186,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','3.1.2. até 60 meses para 0 servico de servico de manutencao de equipamenta,').
et_provenance('c085_2020_et_00186','et_ocs_085_2020',paragraphs([186])).
et_provenance_page('c085_2020_et_00186','et_ocs_085_2020',pages([28])).
et_clause_scope('c085_2020_et_00186','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00187','ET 3.1.2','cuja prestacdo se inicia a partir da ativacdo da solucao, ¢').
clause_of('c085_2020_et_00187','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',187,'cuja prestacdo se inicia a partir da ativacdo da solucao, ¢').
et_source_item('et_ocs_085_2020',187,'pagina_28').
et_source_location('et_ocs_085_2020',187,pages([28])).
et_specification('et_ocs_085_2020',187,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','cuja prestacdo se inicia a partir da ativacdo da solucao, ¢').
et_provenance('c085_2020_et_00187','et_ocs_085_2020',paragraphs([187])).
et_provenance_page('c085_2020_et_00187','et_ocs_085_2020',pages([28])).
et_clause_scope('c085_2020_et_00187','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00188','ET 3.1.3.24','3.1.3. 24 meses para a cessdo de uso de licenca, servico de suporte e').
clause_of('c085_2020_et_00188','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',188,'3.1.3. 24 meses para a cessdo de uso de licenca, servico de suporte e').
et_source_item('et_ocs_085_2020',188,'3.1.3.24').
et_source_location('et_ocs_085_2020',188,pages([28])).
et_specification('et_ocs_085_2020',188,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','3.1.3. 24 meses para a cessdo de uso de licenca, servico de suporte e').
et_provenance('c085_2020_et_00188','et_ocs_085_2020',paragraphs([188])).
et_provenance_page('c085_2020_et_00188','et_ocs_085_2020',pages([28])).
et_clause_scope('c085_2020_et_00188','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00189','ET 3.1.3.24','telessuporte dos softwares da | prorrogaverss até que se atinja assinatura do contrato,').
clause_of('c085_2020_et_00189','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',189,'telessuporte dos softwares da | prorrogaverss até que se atinja assinatura do contrato,').
et_source_item('et_ocs_085_2020',189,'pagina_28').
et_source_location('et_ocs_085_2020',189,pages([28])).
et_specification('et_ocs_085_2020',189,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','telessuporte dos softwares da | prorrogaverss até que se atinja assinatura do contrato,').
et_provenance('c085_2020_et_00189','et_ocs_085_2020',paragraphs([189])).
et_provenance_page('c085_2020_et_00189','et_ocs_085_2020',pages([28])).
et_clause_scope('c085_2020_et_00189','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00190','ET 3.1.3.24','A data de ativagdo da solugdo deve').
clause_of('c085_2020_et_00190','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',190,'A data de ativagdo da solugdo deve').
et_source_item('et_ocs_085_2020',190,'pagina_28').
et_source_location('et_ocs_085_2020',190,pages([28])).
et_specification('et_ocs_085_2020',190,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','A data de ativagdo da solugdo deve').
et_provenance('c085_2020_et_00190','et_ocs_085_2020',paragraphs([190])).
et_provenance_page('c085_2020_et_00190','et_ocs_085_2020',pages([28])).
et_clause_scope('c085_2020_et_00190','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00191','ET 3.1.3.24','equipamentos {principal e cantingéncia)').
clause_of('c085_2020_et_00191','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',191,'equipamentos {principal e cantingéncia)').
et_source_item('et_ocs_085_2020',191,'pagina_28').
et_source_location('et_ocs_085_2020',191,pages([28])).
et_specification('et_ocs_085_2020',191,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','equipamentos {principal e cantingéncia)').
et_provenance('c085_2020_et_00191','et_ocs_085_2020',paragraphs([191])).
et_provenance_page('c085_2020_et_00191','et_ocs_085_2020',pages([28])).
et_clause_scope('c085_2020_et_00191','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00192','ET 3.2.1','3.2.1. @ Mainframe principal é consi').
clause_of('c085_2020_et_00192','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',192,'3.2.1. @ Mainframe principal é consi').
et_source_item('et_ocs_085_2020',192,'3.2.1').
et_source_location('et_ocs_085_2020',192,pages([28])).
et_specification('et_ocs_085_2020',192,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','3.2.1. @ Mainframe principal é consi').
et_provenance('c085_2020_et_00192','et_ocs_085_2020',paragraphs([192])).
et_provenance_page('c085_2020_et_00192','et_ocs_085_2020',pages([28])).
et_clause_scope('c085_2020_et_00192','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00193','ET 3.2.1','BM, a partir da ativacdo da solucgdo,').
clause_of('c085_2020_et_00193','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',193,'BM, a partir da ativacdo da solucgdo,').
et_source_item('et_ocs_085_2020',193,'pagina_28').
et_source_location('et_ocs_085_2020',193,pages([28])).
et_specification('et_ocs_085_2020',193,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','BM, a partir da ativacdo da solucgdo,').
et_provenance('c085_2020_et_00193','et_ocs_085_2020',paragraphs([193])).
et_provenance_page('c085_2020_et_00193','et_ocs_085_2020',pages([28])).
et_clause_scope('c085_2020_et_00193','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00194','ET 3.2.1','a limite de 60 meses, a contar da').
clause_of('c085_2020_et_00194','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',194,'a limite de 60 meses, a contar da').
et_source_item('et_ocs_085_2020',194,'pagina_28').
et_source_location('et_ocs_085_2020',194,pages([28])).
et_specification('et_ocs_085_2020',194,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','a limite de 60 meses, a contar da').
et_provenance('c085_2020_et_00194','et_ocs_085_2020',paragraphs([194])).
et_provenance_page('c085_2020_et_00194','et_ocs_085_2020',pages([28])).
et_clause_scope('c085_2020_et_00194','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00195','ET 3.2.1','ser considerada quando ambas os forem ativados, sendo que:').
clause_of('c085_2020_et_00195','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',195,'ser considerada quando ambas os forem ativados, sendo que:').
et_source_item('et_ocs_085_2020',195,'pagina_28').
et_source_location('et_ocs_085_2020',195,pages([28])).
et_specification('et_ocs_085_2020',195,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','ser considerada quando ambas os forem ativados, sendo que:').
et_provenance('c085_2020_et_00195','et_ocs_085_2020',paragraphs([195])).
et_provenance_page('c085_2020_et_00195','et_ocs_085_2020',pages([28])).
et_clause_scope('c085_2020_et_00195','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00196','ET 3.2.1','derado ativado quando a LPAR de').
clause_of('c085_2020_et_00196','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',196,'derado ativado quando a LPAR de').
et_source_item('et_ocs_085_2020',196,'pagina_28').
et_source_location('et_ocs_085_2020',196,pages([28])).
et_specification('et_ocs_085_2020',196,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','derado ativado quando a LPAR de').
et_provenance('c085_2020_et_00196','et_ocs_085_2020',paragraphs([196])).
et_provenance_page('c085_2020_et_00196','et_ocs_085_2020',pages([28])).
et_clause_scope('c085_2020_et_00196','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00197','ET 3.2.1','produc¢So for tberada para accesso dos colaboradores do BNDES; e').
clause_of('c085_2020_et_00197','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',197,'produc¢So for tberada para accesso dos colaboradores do BNDES; e').
et_source_item('et_ocs_085_2020',197,'pagina_28').
et_source_location('et_ocs_085_2020',197,pages([28])).
et_specification('et_ocs_085_2020',197,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','produc¢So for tberada para accesso dos colaboradores do BNDES; e').
et_provenance('c085_2020_et_00197','et_ocs_085_2020',paragraphs([197])).
et_provenance_page('c085_2020_et_00197','et_ocs_085_2020',pages([28])).
et_clause_scope('c085_2020_et_00197','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00198','ET 3.2.2','3.2.2. o Mainframe de contingéncia é').
clause_of('c085_2020_et_00198','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',198,'3.2.2. o Mainframe de contingéncia é').
et_source_item('et_ocs_085_2020',198,'3.2.2').
et_source_location('et_ocs_085_2020',198,pages([28])).
et_specification('et_ocs_085_2020',198,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','3.2.2. o Mainframe de contingéncia é').
et_provenance('c085_2020_et_00198','et_ocs_085_2020',paragraphs([198])).
et_provenance_page('c085_2020_et_00198','et_ocs_085_2020',pages([28])).
et_clause_scope('c085_2020_et_00198','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00199','ET 3.2.2','considerado ativado quando estiver').
clause_of('c085_2020_et_00199','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',199,'considerado ativado quando estiver').
et_source_item('et_ocs_085_2020',199,'pagina_28').
et_source_location('et_ocs_085_2020',199,pages([28])).
et_specification('et_ocs_085_2020',199,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','considerado ativado quando estiver').
et_provenance('c085_2020_et_00199','et_ocs_085_2020',paragraphs([199])).
et_provenance_page('c085_2020_et_00199','et_ocs_085_2020',pages([28])).
et_clause_scope('c085_2020_et_00199','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00200','ET 3.2.2','recebendo as replicagdes da LPAR de praducao do Mainframe principal').
clause_of('c085_2020_et_00200','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',200,'recebendo as replicagdes da LPAR de praducao do Mainframe principal').
et_source_item('et_ocs_085_2020',200,'pagina_28').
et_source_location('et_ocs_085_2020',200,pages([28])).
et_specification('et_ocs_085_2020',200,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','recebendo as replicagdes da LPAR de praducao do Mainframe principal').
et_provenance('c085_2020_et_00200','et_ocs_085_2020',paragraphs([200])).
et_provenance_page('c085_2020_et_00200','et_ocs_085_2020',pages([28])).
et_clause_scope('c085_2020_et_00200','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00201','ET 3.2.2','OLBAIDES ANEXO 2 ~ ESPECIFICACOES TECNICAS').
clause_of('c085_2020_et_00201','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',201,'OLBAIDES ANEXO 2 ~ ESPECIFICACOES TECNICAS').
et_source_item('et_ocs_085_2020',201,'pagina_29').
et_source_location('et_ocs_085_2020',201,pages([29])).
et_specification('et_ocs_085_2020',201,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','OLBAIDES ANEXO 2 ~ ESPECIFICACOES TECNICAS').
et_provenance('c085_2020_et_00201','et_ocs_085_2020',paragraphs([201])).
et_provenance_page('c085_2020_et_00201','et_ocs_085_2020',pages([29])).
et_clause_scope('c085_2020_et_00201','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00202','ET 5','5.1').
clause_of('c085_2020_et_00202','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',202,'5.1').
et_source_item('et_ocs_085_2020',202,'5').
et_source_location('et_ocs_085_2020',202,pages([29])).
et_specification('et_ocs_085_2020',202,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','5.1').
et_provenance('c085_2020_et_00202','et_ocs_085_2020',paragraphs([202])).
et_provenance_page('c085_2020_et_00202','et_ocs_085_2020',pages([29])).
et_clause_scope('c085_2020_et_00202','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00203','ET 5','5.2').
clause_of('c085_2020_et_00203','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',203,'5.2').
et_source_item('et_ocs_085_2020',203,'5').
et_source_location('et_ocs_085_2020',203,pages([29])).
et_specification('et_ocs_085_2020',203,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','5.2').
et_provenance('c085_2020_et_00203','et_ocs_085_2020',paragraphs([203])).
et_provenance_page('c085_2020_et_00203','et_ocs_085_2020',pages([29])).
et_clause_scope('c085_2020_et_00203','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00204','ET 5.3','5.3.').
clause_of('c085_2020_et_00204','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',204,'5.3.').
et_source_item('et_ocs_085_2020',204,'5.3').
et_source_location('et_ocs_085_2020',204,pages([29])).
et_specification('et_ocs_085_2020',204,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','5.3.').
et_provenance('c085_2020_et_00204','et_ocs_085_2020',paragraphs([204])).
et_provenance_page('c085_2020_et_00204','et_ocs_085_2020',pages([29])).
et_clause_scope('c085_2020_et_00204','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00205','ET 5.3','Giassificagao Controlado até a data de aprovacac - Lern® 12 £27741 an 7° §3° Restrigao de Acesso Empresas do Sistema BNDES e 18M').
clause_of('c085_2020_et_00205','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',205,'Giassificagao Controlado até a data de aprovacac - Lern® 12 £27741 an 7° §3° Restrigao de Acesso Empresas do Sistema BNDES e 18M').
et_source_item('et_ocs_085_2020',205,'pagina_29').
et_source_location('et_ocs_085_2020',205,pages([29])).
et_specification('et_ocs_085_2020',205,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Giassificagao Controlado até a data de aprovacac - Lern® 12 £27741 an 7° §3° Restrigao de Acesso Empresas do Sistema BNDES e 18M').
et_provenance('c085_2020_et_00205','et_ocs_085_2020',paragraphs([205])).
et_provenance_page('c085_2020_et_00205','et_ocs_085_2020',pages([29])).
et_clause_scope('c085_2020_et_00205','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00206','ET 5.3','ENTREGA E LOCAL DA PRESTACAO DE SERVICO').
clause_of('c085_2020_et_00206','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',206,'ENTREGA E LOCAL DA PRESTACAO DE SERVICO').
et_source_item('et_ocs_085_2020',206,'pagina_29').
et_source_location('et_ocs_085_2020',206,pages([29])).
et_specification('et_ocs_085_2020',206,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','ENTREGA E LOCAL DA PRESTACAO DE SERVICO').
et_provenance('c085_2020_et_00206','et_ocs_085_2020',paragraphs([206])).
et_provenance_page('c085_2020_et_00206','et_ocs_085_2020',pages([29])).
et_clause_scope('c085_2020_et_00206','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00207','ET 5.3','Para o Mainframe principal, a entrega deve ser realizada em dias uteis, no periodo de 10 as 18h, no datacenter principal do BNDES, situado a Avenida Republica do Chile n¥ 100 — Centro — Rio de Janeira ~ RU,').
clause_of('c085_2020_et_00207','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',207,'Para o Mainframe principal, a entrega deve ser realizada em dias uteis, no periodo de 10 as 18h, no datacenter principal do BNDES, situado a Avenida Republica do Chile n¥ 100 — Centro — Rio de Janeira ~ RU,').
et_source_item('et_ocs_085_2020',207,'pagina_29').
et_source_location('et_ocs_085_2020',207,pages([29])).
et_specification('et_ocs_085_2020',207,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Para o Mainframe principal, a entrega deve ser realizada em dias uteis, no periodo de 10 as 18h, no datacenter principal do BNDES, situado a Avenida Republica do Chile n¥ 100 — Centro — Rio de Janeira ~ RU,').
et_provenance('c085_2020_et_00207','et_ocs_085_2020',paragraphs([207])).
et_provenance_page('c085_2020_et_00207','et_ocs_085_2020',pages([29])).
et_clause_scope('c085_2020_et_00207','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00208','ET 5.3','Para o Mainframe de contingéncia, a entrega deve ser realizada em dias uters, no periodo de 10 as 18h, em datacenter a ser indicado pelo BNDES em um raio de 100km do datacenter principal, descrito ne item 4.1.').
clause_of('c085_2020_et_00208','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',208,'Para o Mainframe de contingéncia, a entrega deve ser realizada em dias uters, no periodo de 10 as 18h, em datacenter a ser indicado pelo BNDES em um raio de 100km do datacenter principal, descrito ne item 4.1.').
et_source_item('et_ocs_085_2020',208,'pagina_29').
et_source_location('et_ocs_085_2020',208,pages([29])).
et_specification('et_ocs_085_2020',208,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Para o Mainframe de contingéncia, a entrega deve ser realizada em dias uters, no periodo de 10 as 18h, em datacenter a ser indicado pelo BNDES em um raio de 100km do datacenter principal, descrito ne item 4.1.').
et_provenance('c085_2020_et_00208','et_ocs_085_2020',paragraphs([208])).
et_provenance_page('c085_2020_et_00208','et_ocs_085_2020',pages([29])).
et_clause_scope('c085_2020_et_00208','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00209','ET 42.1','42.1. Atualmente, o datacenter alternatwo do BNDES é no espaco da IBM — BCRS - MASL, situado a Avenida Pasteur n®? 138 -Botafogo — Rio de Janeiro ~ RI.').
clause_of('c085_2020_et_00209','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',209,'42.1. Atualmente, o datacenter alternatwo do BNDES é no espaco da IBM — BCRS - MASL, situado a Avenida Pasteur n®? 138 -Botafogo — Rio de Janeiro ~ RI.').
et_source_item('et_ocs_085_2020',209,'42.1').
et_source_location('et_ocs_085_2020',209,pages([29])).
et_specification('et_ocs_085_2020',209,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','42.1. Atualmente, o datacenter alternatwo do BNDES é no espaco da IBM — BCRS - MASL, situado a Avenida Pasteur n®? 138 -Botafogo — Rio de Janeiro ~ RI.').
et_provenance('c085_2020_et_00209','et_ocs_085_2020',paragraphs([209])).
et_provenance_page('c085_2020_et_00209','et_ocs_085_2020',pages([29])).
et_clause_scope('c085_2020_et_00209','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00210','ET 42.1','Os servicos de manutencdo dos Mainframes, cessdo de uso de ficenca de software, suporte técnico e telessuporte dos softwares devem ser prestadas').
clause_of('c085_2020_et_00210','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',210,'Os servicos de manutencdo dos Mainframes, cessdo de uso de ficenca de software, suporte técnico e telessuporte dos softwares devem ser prestadas').
et_source_item('et_ocs_085_2020',210,'pagina_29').
et_source_location('et_ocs_085_2020',210,pages([29])).
et_specification('et_ocs_085_2020',210,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Os servicos de manutencdo dos Mainframes, cessdo de uso de ficenca de software, suporte técnico e telessuporte dos softwares devem ser prestadas').
et_provenance('c085_2020_et_00210','et_ocs_085_2020',paragraphs([210])).
et_provenance_page('c085_2020_et_00210','et_ocs_085_2020',pages([29])).
et_clause_scope('c085_2020_et_00210','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00211','ET 42.1','nos enderecos descritos nos itens 4 1e 42').
clause_of('c085_2020_et_00211','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',211,'nos enderecos descritos nos itens 4 1e 42').
et_source_item('et_ocs_085_2020',211,'pagina_29').
et_source_location('et_ocs_085_2020',211,pages([29])).
et_specification('et_ocs_085_2020',211,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','nos enderecos descritos nos itens 4 1e 42').
et_provenance('c085_2020_et_00211','et_ocs_085_2020',paragraphs([211])).
et_provenance_page('c085_2020_et_00211','et_ocs_085_2020',pages([29])).
et_clause_scope('c085_2020_et_00211','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00212','ET 4.3.1','4.3.1. Caso considere vantajoso, o BNDES se reserva a alterar o focal do datacenter principal ou alternativo para outro local, ndéo ultrapassando 100 km das dependéncias do BNDES (Av. Republica do Chile, 100)').
clause_of('c085_2020_et_00212','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',212,'4.3.1. Caso considere vantajoso, o BNDES se reserva a alterar o focal do datacenter principal ou alternativo para outro local, ndéo ultrapassando 100 km das dependéncias do BNDES (Av. Republica do Chile, 100)').
et_source_item('et_ocs_085_2020',212,'4.3.1').
et_source_location('et_ocs_085_2020',212,pages([29])).
et_specification('et_ocs_085_2020',212,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','4.3.1. Caso considere vantajoso, o BNDES se reserva a alterar o focal do datacenter principal ou alternativo para outro local, ndéo ultrapassando 100 km das dependéncias do BNDES (Av. Republica do Chile, 100)').
et_provenance('c085_2020_et_00212','et_ocs_085_2020',paragraphs([212])).
et_provenance_page('c085_2020_et_00212','et_ocs_085_2020',pages([29])).
et_clause_scope('c085_2020_et_00212','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00213','ET 4.3.2','4.3.2. Caso o BNDES altere o endereco dos datacenters, a CONTRATADA deve continuar oferecendo os servicos sem custo adicional para a BNDES e').
clause_of('c085_2020_et_00213','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',213,'4.3.2. Caso o BNDES altere o endereco dos datacenters, a CONTRATADA deve continuar oferecendo os servicos sem custo adicional para a BNDES e').
et_source_item('et_ocs_085_2020',213,'4.3.2').
et_source_location('et_ocs_085_2020',213,pages([29])).
et_specification('et_ocs_085_2020',213,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','4.3.2. Caso o BNDES altere o endereco dos datacenters, a CONTRATADA deve continuar oferecendo os servicos sem custo adicional para a BNDES e').
et_provenance('c085_2020_et_00213','et_ocs_085_2020',paragraphs([213])).
et_provenance_page('c085_2020_et_00213','et_ocs_085_2020',pages([29])).
et_clause_scope('c085_2020_et_00213','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00214','ET 4.3.2','sem prejuizo dos niveis de servico.').
clause_of('c085_2020_et_00214','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',214,'sem prejuizo dos niveis de servico.').
et_source_item('et_ocs_085_2020',214,'pagina_29').
et_source_location('et_ocs_085_2020',214,pages([29])).
et_specification('et_ocs_085_2020',214,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','sem prejuizo dos niveis de servico.').
et_provenance('c085_2020_et_00214','et_ocs_085_2020',paragraphs([214])).
et_provenance_page('c085_2020_et_00214','et_ocs_085_2020',pages([29])).
et_clause_scope('c085_2020_et_00214','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00215','ET 4.3.2','CONDICOES DE PAGAMENTO').
clause_of('c085_2020_et_00215','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',215,'CONDICOES DE PAGAMENTO').
et_source_item('et_ocs_085_2020',215,'pagina_29').
et_source_location('et_ocs_085_2020',215,pages([29])).
et_specification('et_ocs_085_2020',215,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','CONDICOES DE PAGAMENTO').
et_provenance('c085_2020_et_00215','et_ocs_085_2020',paragraphs([215])).
et_provenance_page('c085_2020_et_00215','et_ocs_085_2020',pages([29])).
et_clause_scope('c085_2020_et_00215','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00216','ET 4.3.2','© faturamento referente a aquisigdo da solugdo pode ser realizado apos a emissdo do Termo de Recebimento Provisério na entrega de cada equipamento @ 0 pagamentoa referente 4 aquisi¢do da solucdo sera realizado apos a ernissao do Termo de Recebimento Definitive da solugao.').
clause_of('c085_2020_et_00216','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',216,'© faturamento referente a aquisigdo da solugdo pode ser realizado apos a emissdo do Termo de Recebimento Provisério na entrega de cada equipamento @ 0 pagamentoa referente 4 aquisi¢do da solucdo sera realizado apos a ernissao do Termo de Recebimento Definitive da solugao.').
et_source_item('et_ocs_085_2020',216,'pagina_29').
et_source_location('et_ocs_085_2020',216,pages([29])).
et_specification('et_ocs_085_2020',216,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','© faturamento referente a aquisigdo da solugdo pode ser realizado apos a emissdo do Termo de Recebimento Provisério na entrega de cada equipamento @ 0 pagamentoa referente 4 aquisi¢do da solucdo sera realizado apos a ernissao do Termo de Recebimento Definitive da solugao.').
et_provenance('c085_2020_et_00216','et_ocs_085_2020',paragraphs([216])).
et_provenance_page('c085_2020_et_00216','et_ocs_085_2020',pages([29])).
et_clause_scope('c085_2020_et_00216','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00217','ET 4.3.2','O pagamento referente ao servico manutengdo dos Mainframes, cessdo de uso de licenca de software, suporte técnico e telessuporte dos softwares sera realizado a partir do inicio de vigéncia de cada servico (detathada no item 3.lie sera efetuado em até 60 parcelas mensais e sucessivas até o final da vigéencia do contrato, sempre no més subsequente ao periodo de referéncia.').
clause_of('c085_2020_et_00217','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',217,'O pagamento referente ao servico manutengdo dos Mainframes, cessdo de uso de licenca de software, suporte técnico e telessuporte dos softwares sera realizado a partir do inicio de vigéncia de cada servico (detathada no item 3.lie sera efetuado em até 60 parcelas mensais e sucessivas até o final da vigéencia do contrato, sempre no més subsequente ao periodo de referéncia.').
et_source_item('et_ocs_085_2020',217,'pagina_29').
et_source_location('et_ocs_085_2020',217,pages([29])).
et_specification('et_ocs_085_2020',217,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','O pagamento referente ao servico manutengdo dos Mainframes, cessdo de uso de licenca de software, suporte técnico e telessuporte dos softwares sera realizado a partir do inicio de vigéncia de cada servico (detathada no item 3.lie sera efetuado em até 60 parcelas mensais e sucessivas até o final da vigéencia do contrato, sempre no més subsequente ao periodo de referéncia.').
et_provenance('c085_2020_et_00217','et_ocs_085_2020',paragraphs([217])).
et_provenance_page('c085_2020_et_00217','et_ocs_085_2020',pages([29])).
et_clause_scope('c085_2020_et_00217','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00218','ET 4.3.2','O pagamento referente ao servico de cessao de uso de licenca de software é limitado a capacidade utilizada, conforme descrito no item 2.4.3. A parcela').
clause_of('c085_2020_et_00218','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',218,'O pagamento referente ao servico de cessao de uso de licenca de software é limitado a capacidade utilizada, conforme descrito no item 2.4.3. A parcela').
et_source_item('et_ocs_085_2020',218,'pagina_29').
et_source_location('et_ocs_085_2020',218,pages([29])).
et_specification('et_ocs_085_2020',218,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','O pagamento referente ao servico de cessao de uso de licenca de software é limitado a capacidade utilizada, conforme descrito no item 2.4.3. A parcela').
et_provenance('c085_2020_et_00218','et_ocs_085_2020',paragraphs([218])).
et_provenance_page('c085_2020_et_00218','et_ocs_085_2020',pages([29])).
et_clause_scope('c085_2020_et_00218','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00219','ET 4.3.2','Pagina tide 21').
clause_of('c085_2020_et_00219','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',219,'Pagina tide 21').
et_source_item('et_ocs_085_2020',219,'pagina_29').
et_source_location('et_ocs_085_2020',219,pages([29])).
et_specification('et_ocs_085_2020',219,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Pagina tide 21').
et_provenance('c085_2020_et_00219','et_ocs_085_2020',paragraphs([219])).
et_provenance_page('c085_2020_et_00219','et_ocs_085_2020',pages([29])).
et_clause_scope('c085_2020_et_00219','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00220','ET 4.3.2','A ANEXO 2 ~ ESPECIFICAGOES TECNICAS Os BNDES Ciassificagdo Controiado ate a data de aprovagao «Ler n? 12 527-11. art 7" §3” Restigde de Acesso Empresas do Sistema BNDES e IBM mensal é calculada com base na capacidade efetiva maxima do equipamento em uso 2 meses antes do més de referéncia (N-2), sempre a partir do dia dois').
clause_of('c085_2020_et_00220','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',220,'A ANEXO 2 ~ ESPECIFICAGOES TECNICAS Os BNDES Ciassificagdo Controiado ate a data de aprovagao «Ler n? 12 527-11. art 7" §3” Restigde de Acesso Empresas do Sistema BNDES e IBM mensal é calculada com base na capacidade efetiva maxima do equipamento em uso 2 meses antes do més de referéncia (N-2), sempre a partir do dia dois').
et_source_item('et_ocs_085_2020',220,'pagina_30').
et_source_location('et_ocs_085_2020',220,pages([30])).
et_specification('et_ocs_085_2020',220,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','A ANEXO 2 ~ ESPECIFICAGOES TECNICAS Os BNDES Ciassificagdo Controiado ate a data de aprovagao «Ler n? 12 527-11. art 7" §3” Restigde de Acesso Empresas do Sistema BNDES e IBM mensal é calculada com base na capacidade efetiva maxima do equipamento em uso 2 meses antes do més de referéncia (N-2), sempre a partir do dia dois').
et_provenance('c085_2020_et_00220','et_ocs_085_2020',paragraphs([220])).
et_provenance_page('c085_2020_et_00220','et_ocs_085_2020',pages([30])).
et_clause_scope('c085_2020_et_00220','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00221','ET 4.3.2','de cada més').
clause_of('c085_2020_et_00221','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',221,'de cada més').
et_source_item('et_ocs_085_2020',221,'pagina_30').
et_source_location('et_ocs_085_2020',221,pages([30])).
et_specification('et_ocs_085_2020',221,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','de cada més').
et_provenance('c085_2020_et_00221','et_ocs_085_2020',paragraphs([221])).
et_provenance_page('c085_2020_et_00221','et_ocs_085_2020',pages([30])).
et_clause_scope('c085_2020_et_00221','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00222','ET 4.3.2','54 Para toda efetivag3o de pagamento, a Contratada devera apresentar no minimo 2 {duas} vias do documento fiscal, quando emitido em papel, ao Protocolo do Edificio de Servigas do BNDES no Rio de Janeiro — EDSER), localizado na Avenida Republica do Chile n° 100, Terreo, Centro, Rio de faneiro, CEP 20031-917, no perioda compreendido entre 10:00 e 18:00 horas, ou encaminhar o documento fiscal, quando emitido eletranicamente, a caixa de e- mail nfe@bndes.gov br. O documento fiscal devera ser apresentado com antecedéncia minima de 10 (dez) dias Uteis, contados da data de seu').
clause_of('c085_2020_et_00222','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',222,'54 Para toda efetivag3o de pagamento, a Contratada devera apresentar no minimo 2 {duas} vias do documento fiscal, quando emitido em papel, ao Protocolo do Edificio de Servigas do BNDES no Rio de Janeiro — EDSER), localizado na Avenida Republica do Chile n° 100, Terreo, Centro, Rio de faneiro, CEP 20031-917, no perioda compreendido entre 10:00 e 18:00 horas, ou encaminhar o documento fiscal, quando emitido eletranicamente, a caixa de e- mail nfe@bndes.gov br. O documento fiscal devera ser apresentado com antecedéncia minima de 10 (dez) dias Uteis, contados da data de seu').
et_source_item('et_ocs_085_2020',222,'pagina_30').
et_source_location('et_ocs_085_2020',222,pages([30])).
et_specification('et_ocs_085_2020',222,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','54 Para toda efetivag3o de pagamento, a Contratada devera apresentar no minimo 2 {duas} vias do documento fiscal, quando emitido em papel, ao Protocolo do Edificio de Servigas do BNDES no Rio de Janeiro — EDSER), localizado na Avenida Republica do Chile n° 100, Terreo, Centro, Rio de faneiro, CEP 20031-917, no perioda compreendido entre 10:00 e 18:00 horas, ou encaminhar o documento fiscal, quando emitido eletranicamente, a caixa de e- mail nfe@bndes.gov br. O documento fiscal devera ser apresentado com antecedéncia minima de 10 (dez) dias Uteis, contados da data de seu').
et_provenance('c085_2020_et_00222','et_ocs_085_2020',paragraphs([222])).
et_provenance_page('c085_2020_et_00222','et_ocs_085_2020',pages([30])).
et_clause_scope('c085_2020_et_00222','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00223','ET 4.3.2','vencimento, e conter sempre o numere do contrata.').
clause_of('c085_2020_et_00223','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',223,'vencimento, e conter sempre o numere do contrata.').
et_source_item('et_ocs_085_2020',223,'pagina_30').
et_source_location('et_ocs_085_2020',223,pages([30])).
et_specification('et_ocs_085_2020',223,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','vencimento, e conter sempre o numere do contrata.').
et_provenance('c085_2020_et_00223','et_ocs_085_2020',paragraphs([223])).
et_provenance_page('c085_2020_et_00223','et_ocs_085_2020',pages([30])).
et_clause_scope('c085_2020_et_00223','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00224','ET 5.5','5.5. OBNDES efetuara o pagamento da objeto do contrato por meio de crédito em conta bancaria em até 10 (dez) dias uteis, a contar da data de apresentacaa da').
clause_of('c085_2020_et_00224','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',224,'5.5. OBNDES efetuara o pagamento da objeto do contrato por meio de crédito em conta bancaria em até 10 (dez) dias uteis, a contar da data de apresentacaa da').
et_source_item('et_ocs_085_2020',224,'5.5').
et_source_location('et_ocs_085_2020',224,pages([30])).
et_specification('et_ocs_085_2020',224,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','5.5. OBNDES efetuara o pagamento da objeto do contrato por meio de crédito em conta bancaria em até 10 (dez) dias uteis, a contar da data de apresentacaa da').
et_provenance('c085_2020_et_00224','et_ocs_085_2020',paragraphs([224])).
et_provenance_page('c085_2020_et_00224','et_ocs_085_2020',pages([30])).
et_clause_scope('c085_2020_et_00224','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00225','ET 5.5','nota fiscal.').
clause_of('c085_2020_et_00225','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',225,'nota fiscal.').
et_source_item('et_ocs_085_2020',225,'pagina_30').
et_source_location('et_ocs_085_2020',225,pages([30])).
et_specification('et_ocs_085_2020',225,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','nota fiscal.').
et_provenance('c085_2020_et_00225','et_ocs_085_2020',paragraphs([225])).
et_provenance_page('c085_2020_et_00225','et_ocs_085_2020',pages([30])).
et_clause_scope('c085_2020_et_00225','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00226','ET 5.5','56 As faturas serao analisadas pelo Gestor do contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisdo, cabendo a Contratada, caso sejam encontradas divergéncias, emitir novas faturas com o valor correto ou').
clause_of('c085_2020_et_00226','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',226,'56 As faturas serao analisadas pelo Gestor do contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisdo, cabendo a Contratada, caso sejam encontradas divergéncias, emitir novas faturas com o valor correto ou').
et_source_item('et_ocs_085_2020',226,'pagina_30').
et_source_location('et_ocs_085_2020',226,pages([30])).
et_specification('et_ocs_085_2020',226,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','56 As faturas serao analisadas pelo Gestor do contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisdo, cabendo a Contratada, caso sejam encontradas divergéncias, emitir novas faturas com o valor correto ou').
et_provenance('c085_2020_et_00226','et_ocs_085_2020',paragraphs([226])).
et_provenance_page('c085_2020_et_00226','et_ocs_085_2020',pages([30])).
et_clause_scope('c085_2020_et_00226','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00227','ET 5.5','comprovar a corregdo dos valores contestados pelo BNDES.').
clause_of('c085_2020_et_00227','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',227,'comprovar a corregdo dos valores contestados pelo BNDES.').
et_source_item('et_ocs_085_2020',227,'pagina_30').
et_source_location('et_ocs_085_2020',227,pages([30])).
et_specification('et_ocs_085_2020',227,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','comprovar a corregdo dos valores contestados pelo BNDES.').
et_provenance('c085_2020_et_00227','et_ocs_085_2020',paragraphs([227])).
et_provenance_page('c085_2020_et_00227','et_ocs_085_2020',pages([30])).
et_clause_scope('c085_2020_et_00227','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00228','ET 5.7','5.7 No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias Uteis, ou ainda as em que, nos casos de serem contestadas pelo BNDES, seya comprovada a corregao dos valores, sera facuitado a Contratada emitir novo documenta de cobranca com nova data para pagamento, respeitando o prazo minimo de 10 (dez} dias uteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da').
clause_of('c085_2020_et_00228','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',228,'5.7 No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias Uteis, ou ainda as em que, nos casos de serem contestadas pelo BNDES, seya comprovada a corregao dos valores, sera facuitado a Contratada emitir novo documenta de cobranca com nova data para pagamento, respeitando o prazo minimo de 10 (dez} dias uteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da').
et_source_item('et_ocs_085_2020',228,'5.7').
et_source_location('et_ocs_085_2020',228,pages([30])).
et_specification('et_ocs_085_2020',228,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','5.7 No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias Uteis, ou ainda as em que, nos casos de serem contestadas pelo BNDES, seya comprovada a corregao dos valores, sera facuitado a Contratada emitir novo documenta de cobranca com nova data para pagamento, respeitando o prazo minimo de 10 (dez} dias uteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da').
et_provenance('c085_2020_et_00228','et_ocs_085_2020',paragraphs([228])).
et_provenance_page('c085_2020_et_00228','et_ocs_085_2020',pages([30])).
et_clause_scope('c085_2020_et_00228','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00229','ET 5.7','fatura enviada.').
clause_of('c085_2020_et_00229','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',229,'fatura enviada.').
et_source_item('et_ocs_085_2020',229,'pagina_30').
et_source_location('et_ocs_085_2020',229,pages([30])).
et_specification('et_ocs_085_2020',229,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','fatura enviada.').
et_provenance('c085_2020_et_00229','et_ocs_085_2020',paragraphs([229])).
et_provenance_page('c085_2020_et_00229','et_ocs_085_2020',pages([30])).
et_clause_scope('c085_2020_et_00229','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00230','ET 5.8','5.8 Havendo erro na Nota Fiscal/Fatura ou circunstancia que impeca a liquidacdo da despesa, aquela sera devolvida 4 Contratada e o pagamento ficard pendente até que a mesma providencie as medidas saneadoras. Nesta hipdtese, o prazo para pagamento inictar-se-A apds a regularizagdo da situagdo ou').
clause_of('c085_2020_et_00230','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',230,'5.8 Havendo erro na Nota Fiscal/Fatura ou circunstancia que impeca a liquidacdo da despesa, aquela sera devolvida 4 Contratada e o pagamento ficard pendente até que a mesma providencie as medidas saneadoras. Nesta hipdtese, o prazo para pagamento inictar-se-A apds a regularizagdo da situagdo ou').
et_source_item('et_ocs_085_2020',230,'5.8').
et_source_location('et_ocs_085_2020',230,pages([30])).
et_specification('et_ocs_085_2020',230,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','5.8 Havendo erro na Nota Fiscal/Fatura ou circunstancia que impeca a liquidacdo da despesa, aquela sera devolvida 4 Contratada e o pagamento ficard pendente até que a mesma providencie as medidas saneadoras. Nesta hipdtese, o prazo para pagamento inictar-se-A apds a regularizagdo da situagdo ou').
et_provenance('c085_2020_et_00230','et_ocs_085_2020',paragraphs([230])).
et_provenance_page('c085_2020_et_00230','et_ocs_085_2020',pages([30])).
et_clause_scope('c085_2020_et_00230','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00231','ET 5.8','reapresentagao do documento fiscal, néo acarretando qualquer 6nus para o').
clause_of('c085_2020_et_00231','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',231,'reapresentagao do documento fiscal, néo acarretando qualquer 6nus para o').
et_source_item('et_ocs_085_2020',231,'pagina_30').
et_source_location('et_ocs_085_2020',231,pages([30])).
et_specification('et_ocs_085_2020',231,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','reapresentagao do documento fiscal, néo acarretando qualquer 6nus para o').
et_provenance('c085_2020_et_00231','et_ocs_085_2020',paragraphs([231])).
et_provenance_page('c085_2020_et_00231','et_ocs_085_2020',pages([30])).
et_clause_scope('c085_2020_et_00231','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00232','ET 5.8','BNDES Pagina lide 21 Efaborada por Revisade por . on : Seg-o Oddone Marcin dog Saiftes Fernandes Fp Rego Pinto Radngo Simoes Caras iar aa ATED at PAGSPRE: Anaysta te Sidlemas ATLOESE -GPRU Sncdenator TUDESETIGHRO Fiore ATE ee').
clause_of('c085_2020_et_00232','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',232,'BNDES Pagina lide 21 Efaborada por Revisade por . on : Seg-o Oddone Marcin dog Saiftes Fernandes Fp Rego Pinto Radngo Simoes Caras iar aa ATED at PAGSPRE: Anaysta te Sidlemas ATLOESE -GPRU Sncdenator TUDESETIGHRO Fiore ATE ee').
et_source_item('et_ocs_085_2020',232,'pagina_30').
et_source_location('et_ocs_085_2020',232,pages([30])).
et_specification('et_ocs_085_2020',232,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','BNDES Pagina lide 21 Efaborada por Revisade por . on : Seg-o Oddone Marcin dog Saiftes Fernandes Fp Rego Pinto Radngo Simoes Caras iar aa ATED at PAGSPRE: Anaysta te Sidlemas ATLOESE -GPRU Sncdenator TUDESETIGHRO Fiore ATE ee').
et_provenance('c085_2020_et_00232','et_ocs_085_2020',paragraphs([232])).
et_provenance_page('c085_2020_et_00232','et_ocs_085_2020',pages([30])).
et_clause_scope('c085_2020_et_00232','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00233','ET 5.8','Mar bse # N').
clause_of('c085_2020_et_00233','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',233,'Mar bse # N').
et_source_item('et_ocs_085_2020',233,'pagina_30').
et_source_location('et_ocs_085_2020',233,pages([30])).
et_specification('et_ocs_085_2020',233,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Mar bse # N').
et_provenance('c085_2020_et_00233','et_ocs_085_2020',paragraphs([233])).
et_provenance_page('c085_2020_et_00233','et_ocs_085_2020',pages([30])).
et_clause_scope('c085_2020_et_00233','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00234','ET 5.8','ost ANEXO 2 - ESPECIFICAGGES TECNICAS Os BNDES Classificagao Cantrolade ate a data de aprovagde - Len 12 527/11 an 7° ga" Resing4o de Acesso Empresas do Sistema BNDES e IBM').
clause_of('c085_2020_et_00234','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',234,'ost ANEXO 2 - ESPECIFICAGGES TECNICAS Os BNDES Classificagao Cantrolade ate a data de aprovagde - Len 12 527/11 an 7° ga" Resing4o de Acesso Empresas do Sistema BNDES e IBM').
et_source_item('et_ocs_085_2020',234,'pagina_31').
et_source_location('et_ocs_085_2020',234,pages([31])).
et_specification('et_ocs_085_2020',234,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','ost ANEXO 2 - ESPECIFICAGGES TECNICAS Os BNDES Classificagao Cantrolade ate a data de aprovagde - Len 12 527/11 an 7° ga" Resing4o de Acesso Empresas do Sistema BNDES e IBM').
et_provenance('c085_2020_et_00234','et_ocs_085_2020',paragraphs([234])).
et_provenance_page('c085_2020_et_00234','et_ocs_085_2020',pages([31])).
et_clause_scope('c085_2020_et_00234','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00235','ET 5.9','5.9. As atividades que devam ser realizadas exclusivamente pela equipe do BNDES').
clause_of('c085_2020_et_00235','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',235,'5.9. As atividades que devam ser realizadas exclusivamente pela equipe do BNDES').
et_source_item('et_ocs_085_2020',235,'5.9').
et_source_location('et_ocs_085_2020',235,pages([31])).
et_specification('et_ocs_085_2020',235,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','5.9. As atividades que devam ser realizadas exclusivamente pela equipe do BNDES').
et_provenance('c085_2020_et_00235','et_ocs_085_2020',paragraphs([235])).
et_provenance_page('c085_2020_et_00235','et_ocs_085_2020',pages([31])).
et_clause_scope('c085_2020_et_00235','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00236','ET 5.9','nao poderao ser faturadas pela Contratada.').
clause_of('c085_2020_et_00236','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',236,'nao poderao ser faturadas pela Contratada.').
et_source_item('et_ocs_085_2020',236,'pagina_31').
et_source_location('et_ocs_085_2020',236,pages([31])).
et_specification('et_ocs_085_2020',236,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','nao poderao ser faturadas pela Contratada.').
et_provenance('c085_2020_et_00236','et_ocs_085_2020',paragraphs([236])).
et_provenance_page('c085_2020_et_00236','et_ocs_085_2020',pages([31])).
et_clause_scope('c085_2020_et_00236','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00237','ET 6','6. ACORDO DE NIVEL DE SERVICO').
clause_of('c085_2020_et_00237','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',237,'6. ACORDO DE NIVEL DE SERVICO').
et_source_item('et_ocs_085_2020',237,'6').
et_source_location('et_ocs_085_2020',237,pages([31])).
et_specification('et_ocs_085_2020',237,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','6. ACORDO DE NIVEL DE SERVICO').
et_provenance('c085_2020_et_00237','et_ocs_085_2020',paragraphs([237])).
et_provenance_page('c085_2020_et_00237','et_ocs_085_2020',pages([31])).
et_clause_scope('c085_2020_et_00237','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00238','ET 6.1','6.1, Ao abrir um chamada técnico, o BNDES deve classifica-lo de acorda com a').
clause_of('c085_2020_et_00238','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',238,'6.1, Ao abrir um chamada técnico, o BNDES deve classifica-lo de acorda com a').
et_source_item('et_ocs_085_2020',238,'6.1').
et_source_location('et_ocs_085_2020',238,pages([31])).
et_specification('et_ocs_085_2020',238,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','6.1, Ao abrir um chamada técnico, o BNDES deve classifica-lo de acorda com a').
et_provenance('c085_2020_et_00238','et_ocs_085_2020',paragraphs([238])).
et_provenance_page('c085_2020_et_00238','et_ocs_085_2020',pages([31])).
et_clause_scope('c085_2020_et_00238','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00239','ET 6.1','severidade, conforme detalhado na tabela a seguir:').
clause_of('c085_2020_et_00239','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',239,'severidade, conforme detalhado na tabela a seguir:').
et_source_item('et_ocs_085_2020',239,'pagina_31').
et_source_location('et_ocs_085_2020',239,pages([31])).
et_specification('et_ocs_085_2020',239,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','severidade, conforme detalhado na tabela a seguir:').
et_provenance('c085_2020_et_00239','et_ocs_085_2020',paragraphs([239])).
et_provenance_page('c085_2020_et_00239','et_ocs_085_2020',pages([31])).
et_clause_scope('c085_2020_et_00239','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00240','ET 6.1','Severidade e Descricao').
clause_of('c085_2020_et_00240','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',240,'Severidade e Descricao').
et_source_item('et_ocs_085_2020',240,'pagina_31').
et_source_location('et_ocs_085_2020',240,pages([31])).
et_specification('et_ocs_085_2020',240,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Severidade e Descricao').
et_provenance('c085_2020_et_00240','et_ocs_085_2020',paragraphs([240])).
et_provenance_page('c085_2020_et_00240','et_ocs_085_2020',pages([31])).
et_clause_scope('c085_2020_et_00240','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00241','ET 6.1','Critica').
clause_of('c085_2020_et_00241','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',241,'Critica').
et_source_item('et_ocs_085_2020',241,'pagina_31').
et_source_location('et_ocs_085_2020',241,pages([31])).
et_specification('et_ocs_085_2020',241,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Critica').
et_provenance('c085_2020_et_00241','et_ocs_085_2020',paragraphs([241])).
et_provenance_page('c085_2020_et_00241','et_ocs_085_2020',pages([31])).
et_clause_scope('c085_2020_et_00241','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00242','ET 6.1','Falha critica {ou risco iminente} que comprometa o funcionamento do equipamento ou software incorrendo em').
clause_of('c085_2020_et_00242','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',242,'Falha critica {ou risco iminente} que comprometa o funcionamento do equipamento ou software incorrendo em').
et_source_item('et_ocs_085_2020',242,'pagina_31').
et_source_location('et_ocs_085_2020',242,pages([31])).
et_specification('et_ocs_085_2020',242,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Falha critica {ou risco iminente} que comprometa o funcionamento do equipamento ou software incorrendo em').
et_provenance('c085_2020_et_00242','et_ocs_085_2020',paragraphs([242])).
et_provenance_page('c085_2020_et_00242','et_ocs_085_2020',pages([31])).
et_clause_scope('c085_2020_et_00242','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00243','ET 6.1','® tndisponibilidade (total ou parcial) do servigo ou ambiente.').
clause_of('c085_2020_et_00243','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',243,'® tndisponibilidade (total ou parcial) do servigo ou ambiente.').
et_source_item('et_ocs_085_2020',243,'pagina_31').
et_source_location('et_ocs_085_2020',243,pages([31])).
et_specification('et_ocs_085_2020',243,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','® tndisponibilidade (total ou parcial) do servigo ou ambiente.').
et_provenance('c085_2020_et_00243','et_ocs_085_2020',paragraphs([243])).
et_provenance_page('c085_2020_et_00243','et_ocs_085_2020',pages([31])).
et_clause_scope('c085_2020_et_00243','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00244','ET 6.1','* Desempenho excepcionalmente abaixo do usual que impossibilite o uso | razoavel do equipamento = falha que ocasione perda de dados e seja necessaria a recuperacao via Copia | de seguranca').
clause_of('c085_2020_et_00244','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',244,'* Desempenho excepcionalmente abaixo do usual que impossibilite o uso | razoavel do equipamento = falha que ocasione perda de dados e seja necessaria a recuperacao via Copia | de seguranca').
et_source_item('et_ocs_085_2020',244,'pagina_31').
et_source_location('et_ocs_085_2020',244,pages([31])).
et_specification('et_ocs_085_2020',244,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','* Desempenho excepcionalmente abaixo do usual que impossibilite o uso | razoavel do equipamento = falha que ocasione perda de dados e seja necessaria a recuperacao via Copia | de seguranca').
et_provenance('c085_2020_et_00244','et_ocs_085_2020',paragraphs([244])).
et_provenance_page('c085_2020_et_00244','et_ocs_085_2020',pages([31])).
et_clause_scope('c085_2020_et_00244','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00245','ET 6.1','Alta').
clause_of('c085_2020_et_00245','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',245,'Alta').
et_source_item('et_ocs_085_2020',245,'pagina_31').
et_source_location('et_ocs_085_2020',245,pages([31])).
et_specification('et_ocs_085_2020',245,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Alta').
et_provenance('c085_2020_et_00245','et_ocs_085_2020',paragraphs([245])).
et_provenance_page('c085_2020_et_00245','et_ocs_085_2020',pages([31])).
et_clause_scope('c085_2020_et_00245','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00246','ET 6.1','Falha grave que comprometa o funcionamento do equipamento, software ou componente incorrendo em').
clause_of('c085_2020_et_00246','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',246,'Falha grave que comprometa o funcionamento do equipamento, software ou componente incorrendo em').
et_source_item('et_ocs_085_2020',246,'pagina_31').
et_source_location('et_ocs_085_2020',246,pages([31])).
et_specification('et_ocs_085_2020',246,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Falha grave que comprometa o funcionamento do equipamento, software ou componente incorrendo em').
et_provenance('c085_2020_et_00246','et_ocs_085_2020',paragraphs([246])).
et_provenance_page('c085_2020_et_00246','et_ocs_085_2020',pages([31])).
et_clause_scope('c085_2020_et_00246','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00247','ET 6.1','« Falha de componente redundante critico resultando na farmacao de ponte Unico de fatha.').
clause_of('c085_2020_et_00247','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',247,'« Falha de componente redundante critico resultando na farmacao de ponte Unico de fatha.').
et_source_item('et_ocs_085_2020',247,'pagina_31').
et_source_location('et_ocs_085_2020',247,pages([31])).
et_specification('et_ocs_085_2020',247,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','« Falha de componente redundante critico resultando na farmacao de ponte Unico de fatha.').
et_provenance('c085_2020_et_00247','et_ocs_085_2020',paragraphs([247])).
et_provenance_page('c085_2020_et_00247','et_ocs_085_2020',pages([31])).
et_clause_scope('c085_2020_et_00247','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00248','ET 6.1','e Software ou componente indisponivel ou com funcionamento comprometido').
clause_of('c085_2020_et_00248','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',248,'e Software ou componente indisponivel ou com funcionamento comprometido').
et_source_item('et_ocs_085_2020',248,'pagina_31').
et_source_location('et_ocs_085_2020',248,pages([31])).
et_specification('et_ocs_085_2020',248,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','e Software ou componente indisponivel ou com funcionamento comprometido').
et_provenance('c085_2020_et_00248','et_ocs_085_2020',paragraphs([248])).
et_provenance_page('c085_2020_et_00248','et_ocs_085_2020',pages([31])).
et_clause_scope('c085_2020_et_00248','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00249','ET 6.1','| |').
clause_of('c085_2020_et_00249','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',249,'| |').
et_source_item('et_ocs_085_2020',249,'pagina_31').
et_source_location('et_ocs_085_2020',249,pages([31])).
et_specification('et_ocs_085_2020',249,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','| |').
et_provenance('c085_2020_et_00249','et_ocs_085_2020',paragraphs([249])).
et_provenance_page('c085_2020_et_00249','et_ocs_085_2020',pages([31])).
et_clause_scope('c085_2020_et_00249','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00250','ET 6.1','« Impacto moderado no ambiente').
clause_of('c085_2020_et_00250','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',250,'« Impacto moderado no ambiente').
et_source_item('et_ocs_085_2020',250,'pagina_31').
et_source_location('et_ocs_085_2020',250,pages([31])).
et_specification('et_ocs_085_2020',250,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','« Impacto moderado no ambiente').
et_provenance('c085_2020_et_00250','et_ocs_085_2020',paragraphs([250])).
et_provenance_page('c085_2020_et_00250','et_ocs_085_2020',pages([31])).
et_clause_scope('c085_2020_et_00250','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00251','ET 6.1',':@ Desempenho abaixo do esperado.').
clause_of('c085_2020_et_00251','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',251,':@ Desempenho abaixo do esperado.').
et_source_item('et_ocs_085_2020',251,'pagina_31').
et_source_location('et_ocs_085_2020',251,pages([31])).
et_specification('et_ocs_085_2020',251,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item',':@ Desempenho abaixo do esperado.').
et_provenance('c085_2020_et_00251','et_ocs_085_2020',paragraphs([251])).
et_provenance_page('c085_2020_et_00251','et_ocs_085_2020',pages([31])).
et_clause_scope('c085_2020_et_00251','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00252','ET 6.1','» Média Problemas com solugdo de contorna disponivel c que pouco impactam 0 50 OU ao desernpenho do equipamento, por exemplo:').
clause_of('c085_2020_et_00252','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',252,'» Média Problemas com solugdo de contorna disponivel c que pouco impactam 0 50 OU ao desernpenho do equipamento, por exemplo:').
et_source_item('et_ocs_085_2020',252,'pagina_31').
et_source_location('et_ocs_085_2020',252,pages([31])).
et_specification('et_ocs_085_2020',252,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','» Média Problemas com solugdo de contorna disponivel c que pouco impactam 0 50 OU ao desernpenho do equipamento, por exemplo:').
et_provenance('c085_2020_et_00252','et_ocs_085_2020',paragraphs([252])).
et_provenance_page('c085_2020_et_00252','et_ocs_085_2020',pages([31])).
et_clause_scope('c085_2020_et_00252','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00253','ET 6.1','« Falha em canal de comunicacdo redundante que nao impacte a utilzacgdo dos equipamentos. :').
clause_of('c085_2020_et_00253','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',253,'« Falha em canal de comunicacdo redundante que nao impacte a utilzacgdo dos equipamentos. :').
et_source_item('et_ocs_085_2020',253,'pagina_31').
et_source_location('et_ocs_085_2020',253,pages([31])).
et_specification('et_ocs_085_2020',253,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','« Falha em canal de comunicacdo redundante que nao impacte a utilzacgdo dos equipamentos. :').
et_provenance('c085_2020_et_00253','et_ocs_085_2020',paragraphs([253])).
et_provenance_page('c085_2020_et_00253','et_ocs_085_2020',pages([31])).
et_clause_scope('c085_2020_et_00253','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00254','ET 6.1','« Problemas que criam algumas restrigdes a operacao do sistema').
clause_of('c085_2020_et_00254','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',254,'« Problemas que criam algumas restrigdes a operacao do sistema').
et_source_item('et_ocs_085_2020',254,'pagina_31').
et_source_location('et_ocs_085_2020',254,pages([31])).
et_specification('et_ocs_085_2020',254,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','« Problemas que criam algumas restrigdes a operacao do sistema').
et_provenance('c085_2020_et_00254','et_ocs_085_2020',paragraphs([254])).
et_provenance_page('c085_2020_et_00254','et_ocs_085_2020',pages([31])).
et_clause_scope('c085_2020_et_00254','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00255','ET 6.1','Pagina l4dte 21').
clause_of('c085_2020_et_00255','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',255,'Pagina l4dte 21').
et_source_item('et_ocs_085_2020',255,'pagina_31').
et_source_location('et_ocs_085_2020',255,pages([31])).
et_specification('et_ocs_085_2020',255,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Pagina l4dte 21').
et_provenance('c085_2020_et_00255','et_ocs_085_2020',paragraphs([255])).
et_provenance_page('c085_2020_et_00255','et_ocs_085_2020',pages([31])).
et_clause_scope('c085_2020_et_00255','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00256','ET 6.1','a ANEXO 2 ~ ESPECIFICAC GES TECNICAS Da BNDES Classiicagae Controtade ate a data de aprovagao - Lesn? 12 527.11 art 78, §2° Restricac de Acessa Empresas do Sistema BNDES e [8M').
clause_of('c085_2020_et_00256','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',256,'a ANEXO 2 ~ ESPECIFICAC GES TECNICAS Da BNDES Classiicagae Controtade ate a data de aprovagao - Lesn? 12 527.11 art 78, §2° Restricac de Acessa Empresas do Sistema BNDES e [8M').
et_source_item('et_ocs_085_2020',256,'pagina_32').
et_source_location('et_ocs_085_2020',256,pages([32])).
et_specification('et_ocs_085_2020',256,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','a ANEXO 2 ~ ESPECIFICAC GES TECNICAS Da BNDES Classiicagae Controtade ate a data de aprovagao - Lesn? 12 527.11 art 78, §2° Restricac de Acessa Empresas do Sistema BNDES e [8M').
et_provenance('c085_2020_et_00256','et_ocs_085_2020',paragraphs([256])).
et_provenance_page('c085_2020_et_00256','et_ocs_085_2020',pages([32])).
et_clause_scope('c085_2020_et_00256','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00257','ET 6.1','Severidade e Descrica0').
clause_of('c085_2020_et_00257','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',257,'Severidade e Descrica0').
et_source_item('et_ocs_085_2020',257,'pagina_32').
et_source_location('et_ocs_085_2020',257,pages([32])).
et_specification('et_ocs_085_2020',257,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Severidade e Descrica0').
et_provenance('c085_2020_et_00257','et_ocs_085_2020',paragraphs([257])).
et_provenance_page('c085_2020_et_00257','et_ocs_085_2020',pages([32])).
et_clause_scope('c085_2020_et_00257','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00258','ET 6.1','Baixa').
clause_of('c085_2020_et_00258','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',258,'Baixa').
et_source_item('et_ocs_085_2020',258,'pagina_32').
et_source_location('et_ocs_085_2020',258,pages([32])).
et_specification('et_ocs_085_2020',258,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Baixa').
et_provenance('c085_2020_et_00258','et_ocs_085_2020',paragraphs([258])).
et_provenance_page('c085_2020_et_00258','et_ocs_085_2020',pages([32])).
et_clause_scope('c085_2020_et_00258','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00259','ET 6.1','| I | | Demais assuntos sem impactos ao uso e operacdo do equipamento ou | software, incluindo servicgos de configuragéo, resolugéo de duvidas e| infarmagées adicionais |').
clause_of('c085_2020_et_00259','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',259,'| I | | Demais assuntos sem impactos ao uso e operacdo do equipamento ou | software, incluindo servicgos de configuragéo, resolugéo de duvidas e| infarmagées adicionais |').
et_source_item('et_ocs_085_2020',259,'pagina_32').
et_source_location('et_ocs_085_2020',259,pages([32])).
et_specification('et_ocs_085_2020',259,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','| I | | Demais assuntos sem impactos ao uso e operacdo do equipamento ou | software, incluindo servicgos de configuragéo, resolugéo de duvidas e| infarmagées adicionais |').
et_provenance('c085_2020_et_00259','et_ocs_085_2020',paragraphs([259])).
et_provenance_page('c085_2020_et_00259','et_ocs_085_2020',pages([32])).
et_clause_scope('c085_2020_et_00259','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00260','ET 6.1','62 A CONTRATADA deve garantir os Niveis Minimos de Servica definidos na tabeia abaixo para o servico de manutencao do Mainframe principal:').
clause_of('c085_2020_et_00260','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',260,'62 A CONTRATADA deve garantir os Niveis Minimos de Servica definidos na tabeia abaixo para o servico de manutencao do Mainframe principal:').
et_source_item('et_ocs_085_2020',260,'pagina_32').
et_source_location('et_ocs_085_2020',260,pages([32])).
et_specification('et_ocs_085_2020',260,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','62 A CONTRATADA deve garantir os Niveis Minimos de Servica definidos na tabeia abaixo para o servico de manutencao do Mainframe principal:').
et_provenance('c085_2020_et_00260','et_ocs_085_2020',paragraphs([260])).
et_provenance_page('c085_2020_et_00260','et_ocs_085_2020',pages([32])).
et_clause_scope('c085_2020_et_00260','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00261','ET 6.1','Inicio para o Limite | '' Severidade Regime | atendimento Resolucao Anual i i eee nee - fe. a ceenece ene oe tedfeneee cei cece cee cen cama tartans ee See ee i 24x7 4 horas 10 horas 2').
clause_of('c085_2020_et_00261','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',261,'Inicio para o Limite | '' Severidade Regime | atendimento Resolucao Anual i i eee nee - fe. a ceenece ene oe tedfeneee cei cece cee cen cama tartans ee See ee i 24x7 4 horas 10 horas 2').
et_source_item('et_ocs_085_2020',261,'pagina_32').
et_source_location('et_ocs_085_2020',261,pages([32])).
et_specification('et_ocs_085_2020',261,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Inicio para o Limite | '' Severidade Regime | atendimento Resolucao Anual i i eee nee - fe. a ceenece ene oe tedfeneee cei cece cee cen cama tartans ee See ee i 24x7 4 horas 10 horas 2').
et_provenance('c085_2020_et_00261','et_ocs_085_2020',paragraphs([261])).
et_provenance_page('c085_2020_et_00261','et_ocs_085_2020',pages([32])).
et_clause_scope('c085_2020_et_00261','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00262','ET 6.1','{').
clause_of('c085_2020_et_00262','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',262,'{').
et_source_item('et_ocs_085_2020',262,'pagina_32').
et_source_location('et_ocs_085_2020',262,pages([32])).
et_specification('et_ocs_085_2020',262,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','{').
et_provenance('c085_2020_et_00262','et_ocs_085_2020',paragraphs([262])).
et_provenance_page('c085_2020_et_00262','et_ocs_085_2020',pages([32])).
et_clause_scope('c085_2020_et_00262','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00263','ET 6.1','Alta 24x? 4 horas 10 horas 5 Media 9x5 1dia 5 dias 10').
clause_of('c085_2020_et_00263','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',263,'Alta 24x? 4 horas 10 horas 5 Media 9x5 1dia 5 dias 10').
et_source_item('et_ocs_085_2020',263,'pagina_32').
et_source_location('et_ocs_085_2020',263,pages([32])).
et_specification('et_ocs_085_2020',263,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Alta 24x? 4 horas 10 horas 5 Media 9x5 1dia 5 dias 10').
et_provenance('c085_2020_et_00263','et_ocs_085_2020',paragraphs([263])).
et_provenance_page('c085_2020_et_00263','et_ocs_085_2020',pages([32])).
et_clause_scope('c085_2020_et_00263','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00264','ET 6.1','Baixa 9x5 dda 7 dias -').
clause_of('c085_2020_et_00264','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',264,'Baixa 9x5 dda 7 dias -').
et_source_item('et_ocs_085_2020',264,'pagina_32').
et_source_location('et_ocs_085_2020',264,pages([32])).
et_specification('et_ocs_085_2020',264,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Baixa 9x5 dda 7 dias -').
et_provenance('c085_2020_et_00264','et_ocs_085_2020',paragraphs([264])).
et_provenance_page('c085_2020_et_00264','et_ocs_085_2020',pages([32])).
et_clause_scope('c085_2020_et_00264','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00265','ET 6.3','6.3 A CONTRATADA deve garantir as Niveis Minimos de Servico definidos na tabela').
clause_of('c085_2020_et_00265','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',265,'6.3 A CONTRATADA deve garantir as Niveis Minimos de Servico definidos na tabela').
et_source_item('et_ocs_085_2020',265,'6.3').
et_source_location('et_ocs_085_2020',265,pages([32])).
et_specification('et_ocs_085_2020',265,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','6.3 A CONTRATADA deve garantir as Niveis Minimos de Servico definidos na tabela').
et_provenance('c085_2020_et_00265','et_ocs_085_2020',paragraphs([265])).
et_provenance_page('c085_2020_et_00265','et_ocs_085_2020',pages([32])).
et_clause_scope('c085_2020_et_00265','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00266','ET 6.3','abarxo para o servigo de manutengao do Mainframe de contingéncia:').
clause_of('c085_2020_et_00266','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',266,'abarxo para o servigo de manutengao do Mainframe de contingéncia:').
et_source_item('et_ocs_085_2020',266,'pagina_32').
et_source_location('et_ocs_085_2020',266,pages([32])).
et_specification('et_ocs_085_2020',266,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','abarxo para o servigo de manutengao do Mainframe de contingéncia:').
et_provenance('c085_2020_et_00266','et_ocs_085_2020',paragraphs([266])).
et_provenance_page('c085_2020_et_00266','et_ocs_085_2020',pages([32])).
et_clause_scope('c085_2020_et_00266','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00267','ET 6.3','| Inicio para o | Limite Severidade | Regime | atendimento Resolugdo =| Anual | Critica 24x? - 4 horas : | 24 horas 2 “al Alta 24x7 4 horas 24 horas 5').
clause_of('c085_2020_et_00267','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',267,'| Inicio para o | Limite Severidade | Regime | atendimento Resolugdo =| Anual | Critica 24x? - 4 horas : | 24 horas 2 “al Alta 24x7 4 horas 24 horas 5').
et_source_item('et_ocs_085_2020',267,'pagina_32').
et_source_location('et_ocs_085_2020',267,pages([32])).
et_specification('et_ocs_085_2020',267,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','| Inicio para o | Limite Severidade | Regime | atendimento Resolugdo =| Anual | Critica 24x? - 4 horas : | 24 horas 2 “al Alta 24x7 4 horas 24 horas 5').
et_provenance('c085_2020_et_00267','et_ocs_085_2020',paragraphs([267])).
et_provenance_page('c085_2020_et_00267','et_ocs_085_2020',pages([32])).
et_clause_scope('c085_2020_et_00267','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00268','ET 6.3','(Media x5 lda”~*~S ws').
clause_of('c085_2020_et_00268','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',268,'(Media x5 lda”~*~S ws').
et_source_item('et_ocs_085_2020',268,'pagina_32').
et_source_location('et_ocs_085_2020',268,pages([32])).
et_specification('et_ocs_085_2020',268,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','(Media x5 lda”~*~S ws').
et_provenance('c085_2020_et_00268','et_ocs_085_2020',paragraphs([268])).
et_provenance_page('c085_2020_et_00268','et_ocs_085_2020',pages([32])).
et_clause_scope('c085_2020_et_00268','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00269','ET 6.3','64 ACONTRATADA deve garantir os Niveis Minimos de Servigo definidos na tabela').
clause_of('c085_2020_et_00269','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',269,'64 ACONTRATADA deve garantir os Niveis Minimos de Servigo definidos na tabela').
et_source_item('et_ocs_085_2020',269,'pagina_32').
et_source_location('et_ocs_085_2020',269,pages([32])).
et_specification('et_ocs_085_2020',269,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','64 ACONTRATADA deve garantir os Niveis Minimos de Servigo definidos na tabela').
et_provenance('c085_2020_et_00269','et_ocs_085_2020',paragraphs([269])).
et_provenance_page('c085_2020_et_00269','et_ocs_085_2020',pages([32])).
et_clause_scope('c085_2020_et_00269','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00270','ET 6.3','abaixo para o servico de suporte tecnico e telessuporte dos softwares:').
clause_of('c085_2020_et_00270','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',270,'abaixo para o servico de suporte tecnico e telessuporte dos softwares:').
et_source_item('et_ocs_085_2020',270,'pagina_32').
et_source_location('et_ocs_085_2020',270,pages([32])).
et_specification('et_ocs_085_2020',270,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','abaixo para o servico de suporte tecnico e telessuporte dos softwares:').
et_provenance('c085_2020_et_00270','et_ocs_085_2020',paragraphs([270])).
et_provenance_page('c085_2020_et_00270','et_ocs_085_2020',pages([32])).
et_clause_scope('c085_2020_et_00270','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00271','ET 6.3','i Inicio para o | Limite ''Severidade | Regime {| atendimento Resolugéo = Anual ! '' Critica 24x7 1 horas - 2 : | Alta | 24x7 2 horas - |').
clause_of('c085_2020_et_00271','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',271,'i Inicio para o | Limite ''Severidade | Regime {| atendimento Resolugéo = Anual ! '' Critica 24x7 1 horas - 2 : | Alta | 24x7 2 horas - |').
et_source_item('et_ocs_085_2020',271,'pagina_32').
et_source_location('et_ocs_085_2020',271,pages([32])).
et_specification('et_ocs_085_2020',271,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','i Inicio para o | Limite ''Severidade | Regime {| atendimento Resolugéo = Anual ! '' Critica 24x7 1 horas - 2 : | Alta | 24x7 2 horas - |').
et_provenance('c085_2020_et_00271','et_ocs_085_2020',paragraphs([271])).
et_provenance_page('c085_2020_et_00271','et_ocs_085_2020',pages([32])).
et_clause_scope('c085_2020_et_00271','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00272','ET 6.3','Média 9x | 4 horas 10').
clause_of('c085_2020_et_00272','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',272,'Média 9x | 4 horas 10').
et_source_item('et_ocs_085_2020',272,'pagina_32').
et_source_location('et_ocs_085_2020',272,pages([32])).
et_specification('et_ocs_085_2020',272,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Média 9x | 4 horas 10').
et_provenance('c085_2020_et_00272','et_ocs_085_2020',paragraphs([272])).
et_provenance_page('c085_2020_et_00272','et_ocs_085_2020',pages([32])).
et_clause_scope('c085_2020_et_00272','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00273','ET 6.3','Barxa 9x5 11 horas - -').
clause_of('c085_2020_et_00273','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',273,'Barxa 9x5 11 horas - -').
et_source_item('et_ocs_085_2020',273,'pagina_32').
et_source_location('et_ocs_085_2020',273,pages([32])).
et_specification('et_ocs_085_2020',273,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Barxa 9x5 11 horas - -').
et_provenance('c085_2020_et_00273','et_ocs_085_2020',paragraphs([273])).
et_provenance_page('c085_2020_et_00273','et_ocs_085_2020',pages([32])).
et_clause_scope('c085_2020_et_00273','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00274','ET 6.3','Pagiee 15 de 22').
clause_of('c085_2020_et_00274','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',274,'Pagiee 15 de 22').
et_source_item('et_ocs_085_2020',274,'pagina_32').
et_source_location('et_ocs_085_2020',274,pages([32])).
et_specification('et_ocs_085_2020',274,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Pagiee 15 de 22').
et_provenance('c085_2020_et_00274','et_ocs_085_2020',paragraphs([274])).
et_provenance_page('c085_2020_et_00274','et_ocs_085_2020',pages([32])).
et_clause_scope('c085_2020_et_00274','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00275','ET 6.3','BL BNDES ANEXO 2 - ESPECIFICACOES TECNICAS').
clause_of('c085_2020_et_00275','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',275,'BL BNDES ANEXO 2 - ESPECIFICACOES TECNICAS').
et_source_item('et_ocs_085_2020',275,'pagina_33').
et_source_location('et_ocs_085_2020',275,pages([33])).
et_specification('et_ocs_085_2020',275,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','BL BNDES ANEXO 2 - ESPECIFICACOES TECNICAS').
et_provenance('c085_2020_et_00275','et_ocs_085_2020',paragraphs([275])).
et_provenance_page('c085_2020_et_00275','et_ocs_085_2020',pages([33])).
et_clause_scope('c085_2020_et_00275','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00276','ET 6.5','6.5.').
clause_of('c085_2020_et_00276','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',276,'6.5.').
et_source_item('et_ocs_085_2020',276,'6.5').
et_source_location('et_ocs_085_2020',276,pages([33])).
et_specification('et_ocs_085_2020',276,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','6.5.').
et_provenance('c085_2020_et_00276','et_ocs_085_2020',paragraphs([276])).
et_provenance_page('c085_2020_et_00276','et_ocs_085_2020',pages([33])).
et_clause_scope('c085_2020_et_00276','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00277','ET 65','65.1').
clause_of('c085_2020_et_00277','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',277,'65.1').
et_source_item('et_ocs_085_2020',277,'65').
et_source_location('et_ocs_085_2020',277,pages([33])).
et_specification('et_ocs_085_2020',277,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','65.1').
et_provenance('c085_2020_et_00277','et_ocs_085_2020',paragraphs([277])).
et_provenance_page('c085_2020_et_00277','et_ocs_085_2020',pages([33])).
et_clause_scope('c085_2020_et_00277','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00278','ET 652','652.').
clause_of('c085_2020_et_00278','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',278,'652.').
et_source_item('et_ocs_085_2020',278,'652').
et_source_location('et_ocs_085_2020',278,pages([33])).
et_specification('et_ocs_085_2020',278,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','652.').
et_provenance('c085_2020_et_00278','et_ocs_085_2020',paragraphs([278])).
et_provenance_page('c085_2020_et_00278','et_ocs_085_2020',pages([33])).
et_clause_scope('c085_2020_et_00278','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00279','ET 6.5','6.5.3').
clause_of('c085_2020_et_00279','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',279,'6.5.3').
et_source_item('et_ocs_085_2020',279,'6.5').
et_source_location('et_ocs_085_2020',279,pages([33])).
et_specification('et_ocs_085_2020',279,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','6.5.3').
et_provenance('c085_2020_et_00279','et_ocs_085_2020',paragraphs([279])).
et_provenance_page('c085_2020_et_00279','et_ocs_085_2020',pages([33])).
et_clause_scope('c085_2020_et_00279','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00280','ET 6.5.4','6.5.4.').
clause_of('c085_2020_et_00280','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',280,'6.5.4.').
et_source_item('et_ocs_085_2020',280,'6.5.4').
et_source_location('et_ocs_085_2020',280,pages([33])).
et_specification('et_ocs_085_2020',280,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','6.5.4.').
et_provenance('c085_2020_et_00280','et_ocs_085_2020',paragraphs([280])).
et_provenance_page('c085_2020_et_00280','et_ocs_085_2020',pages([33])).
et_clause_scope('c085_2020_et_00280','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00281','ET 6','6.6').
clause_of('c085_2020_et_00281','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',281,'6.6').
et_source_item('et_ocs_085_2020',281,'6').
et_source_location('et_ocs_085_2020',281,pages([33])).
et_specification('et_ocs_085_2020',281,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','6.6').
et_provenance('c085_2020_et_00281','et_ocs_085_2020',paragraphs([281])).
et_provenance_page('c085_2020_et_00281','et_ocs_085_2020',pages([33])).
et_clause_scope('c085_2020_et_00281','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00282','ET 661','661.').
clause_of('c085_2020_et_00282','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',282,'661.').
et_source_item('et_ocs_085_2020',282,'661').
et_source_location('et_ocs_085_2020',282,pages([33])).
et_specification('et_ocs_085_2020',282,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','661.').
et_provenance('c085_2020_et_00282','et_ocs_085_2020',paragraphs([282])).
et_provenance_page('c085_2020_et_00282','et_ocs_085_2020',pages([33])).
et_clause_scope('c085_2020_et_00282','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00283','ET 662','662.').
clause_of('c085_2020_et_00283','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',283,'662.').
et_source_item('et_ocs_085_2020',283,'662').
et_source_location('et_ocs_085_2020',283,pages([33])).
et_specification('et_ocs_085_2020',283,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','662.').
et_provenance('c085_2020_et_00283','et_ocs_085_2020',paragraphs([283])).
et_provenance_page('c085_2020_et_00283','et_ocs_085_2020',pages([33])).
et_clause_scope('c085_2020_et_00283','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00284','ET 662','Classificagae Controiado ate 3 data de aprovacae - Lei n? 1252744 art 7 ga Restrieas de Acesso Empresas do Sistema BNDES e IBM Os Niveis Minimas de Servico serao apurados pelo BNDES durante a prestacao').
clause_of('c085_2020_et_00284','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',284,'Classificagae Controiado ate 3 data de aprovacae - Lei n? 1252744 art 7 ga Restrieas de Acesso Empresas do Sistema BNDES e IBM Os Niveis Minimas de Servico serao apurados pelo BNDES durante a prestacao').
et_source_item('et_ocs_085_2020',284,'pagina_33').
et_source_location('et_ocs_085_2020',284,pages([33])).
et_specification('et_ocs_085_2020',284,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Classificagae Controiado ate 3 data de aprovacae - Lei n? 1252744 art 7 ga Restrieas de Acesso Empresas do Sistema BNDES e IBM Os Niveis Minimas de Servico serao apurados pelo BNDES durante a prestacao').
et_provenance('c085_2020_et_00284','et_ocs_085_2020',paragraphs([284])).
et_provenance_page('c085_2020_et_00284','et_ocs_085_2020',pages([33])).
et_clause_scope('c085_2020_et_00284','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00285','ET 662','do contrato e devem observar que:').
clause_of('c085_2020_et_00285','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',285,'do contrato e devem observar que:').
et_source_item('et_ocs_085_2020',285,'pagina_33').
et_source_location('et_ocs_085_2020',285,pages([33])).
et_specification('et_ocs_085_2020',285,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','do contrato e devem observar que:').
et_provenance('c085_2020_et_00285','et_ocs_085_2020',paragraphs([285])).
et_provenance_page('c085_2020_et_00285','et_ocs_085_2020',pages([33])).
et_clause_scope('c085_2020_et_00285','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00286','ET 662','Os prazos de atendimento e resolucdo sdo contados a partir da abertura do chamado técnico pelo BNDES.').
clause_of('c085_2020_et_00286','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',286,'Os prazos de atendimento e resolucdo sdo contados a partir da abertura do chamado técnico pelo BNDES.').
et_source_item('et_ocs_085_2020',286,'pagina_33').
et_source_location('et_ocs_085_2020',286,pages([33])).
et_specification('et_ocs_085_2020',286,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Os prazos de atendimento e resolucdo sdo contados a partir da abertura do chamado técnico pelo BNDES.').
et_provenance('c085_2020_et_00286','et_ocs_085_2020',paragraphs([286])).
et_provenance_page('c085_2020_et_00286','et_ocs_085_2020',pages([33])).
et_clause_scope('c085_2020_et_00286','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00287','ET 662','Os prazos em regime 24x7 so cantabilizadas de forma continua, independente do horario, dia da semana ou fertado. Ja os prazos em regime 9x5 sdo contabilizados apenas em dia Uteis (considerando apenas os feriados nacionais), das 10h as 19h (horarto de Brasilia).').
clause_of('c085_2020_et_00287','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',287,'Os prazos em regime 24x7 so cantabilizadas de forma continua, independente do horario, dia da semana ou fertado. Ja os prazos em regime 9x5 sdo contabilizados apenas em dia Uteis (considerando apenas os feriados nacionais), das 10h as 19h (horarto de Brasilia).').
et_source_item('et_ocs_085_2020',287,'pagina_33').
et_source_location('et_ocs_085_2020',287,pages([33])).
et_specification('et_ocs_085_2020',287,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Os prazos em regime 24x7 so cantabilizadas de forma continua, independente do horario, dia da semana ou fertado. Ja os prazos em regime 9x5 sdo contabilizados apenas em dia Uteis (considerando apenas os feriados nacionais), das 10h as 19h (horarto de Brasilia).').
et_provenance('c085_2020_et_00287','et_ocs_085_2020',paragraphs([287])).
et_provenance_page('c085_2020_et_00287','et_ocs_085_2020',pages([33])).
et_clause_scope('c085_2020_et_00287','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00288','ET 662','Os limites anuais se referem ao numero maximo de ocorréncias toleravers pelo BNDES — ocorréncias acima do tolerado implicaram em ajustes de pagamento').
clause_of('c085_2020_et_00288','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',288,'Os limites anuais se referem ao numero maximo de ocorréncias toleravers pelo BNDES — ocorréncias acima do tolerado implicaram em ajustes de pagamento').
et_source_item('et_ocs_085_2020',288,'pagina_33').
et_source_location('et_ocs_085_2020',288,pages([33])).
et_specification('et_ocs_085_2020',288,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Os limites anuais se referem ao numero maximo de ocorréncias toleravers pelo BNDES — ocorréncias acima do tolerado implicaram em ajustes de pagamento').
et_provenance('c085_2020_et_00288','et_ocs_085_2020',paragraphs([288])).
et_provenance_page('c085_2020_et_00288','et_ocs_085_2020',pages([33])).
et_clause_scope('c085_2020_et_00288','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00289','ET 662','adicionais, conforme deserito no item 7.2').
clause_of('c085_2020_et_00289','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',289,'adicionais, conforme deserito no item 7.2').
et_source_item('et_ocs_085_2020',289,'pagina_33').
et_source_location('et_ocs_085_2020',289,pages([33])).
et_specification('et_ocs_085_2020',289,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','adicionais, conforme deserito no item 7.2').
et_provenance('c085_2020_et_00289','et_ocs_085_2020',paragraphs([289])).
et_provenance_page('c085_2020_et_00289','et_ocs_085_2020',pages([33])).
et_clause_scope('c085_2020_et_00289','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00290','ET 662','Uma vez que os servi¢os serdo prestados em regime ininterrupto, os tempos de solugdo seréo computados normalmente, mesmo fora do hordrio comercial (compreendido entre 9h e 18h) e em fins de semana e feriados O atendimento dos chamados técnicos deve ser considerado resolvido somente quando o problema que ensejou a abertura do chamado for resolvido. O estabelecrmento do instante de resolucdo do problema é realizado pelo BNDES apos analise do relatorio do tecnico da Contratada que realizar a intervencao no equipamento Entende-se como resolucdéo do problema a corre¢do do defeito ou a implementagao de soluggo de contorno para o retarno dos equipamentas a').
clause_of('c085_2020_et_00290','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',290,'Uma vez que os servi¢os serdo prestados em regime ininterrupto, os tempos de solugdo seréo computados normalmente, mesmo fora do hordrio comercial (compreendido entre 9h e 18h) e em fins de semana e feriados O atendimento dos chamados técnicos deve ser considerado resolvido somente quando o problema que ensejou a abertura do chamado for resolvido. O estabelecrmento do instante de resolucdo do problema é realizado pelo BNDES apos analise do relatorio do tecnico da Contratada que realizar a intervencao no equipamento Entende-se como resolucdéo do problema a corre¢do do defeito ou a implementagao de soluggo de contorno para o retarno dos equipamentas a').
et_source_item('et_ocs_085_2020',290,'pagina_33').
et_source_location('et_ocs_085_2020',290,pages([33])).
et_specification('et_ocs_085_2020',290,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Uma vez que os servi¢os serdo prestados em regime ininterrupto, os tempos de solugdo seréo computados normalmente, mesmo fora do hordrio comercial (compreendido entre 9h e 18h) e em fins de semana e feriados O atendimento dos chamados técnicos deve ser considerado resolvido somente quando o problema que ensejou a abertura do chamado for resolvido. O estabelecrmento do instante de resolucdo do problema é realizado pelo BNDES apos analise do relatorio do tecnico da Contratada que realizar a intervencao no equipamento Entende-se como resolucdéo do problema a corre¢do do defeito ou a implementagao de soluggo de contorno para o retarno dos equipamentas a').
et_provenance('c085_2020_et_00290','et_ocs_085_2020',paragraphs([290])).
et_provenance_page('c085_2020_et_00290','et_ocs_085_2020',pages([33])).
et_clause_scope('c085_2020_et_00290','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00291','ET 662','operacdo.').
clause_of('c085_2020_et_00291','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',291,'operacdo.').
et_source_item('et_ocs_085_2020',291,'pagina_33').
et_source_location('et_ocs_085_2020',291,pages([33])).
et_specification('et_ocs_085_2020',291,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','operacdo.').
et_provenance('c085_2020_et_00291','et_ocs_085_2020',paragraphs([291])).
et_provenance_page('c085_2020_et_00291','et_ocs_085_2020',pages([33])).
et_clause_scope('c085_2020_et_00291','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00292','ET 662','O intervalo de tempo em que o chamado tecnico ficar dependendo exclusivamente de acoes do BNDES, tats como alocacdo de colaborador para acompanhamento do procedimento ou fornecimento de informacées, nado sera considerada no tempo para resolugao do chamado para efeito de avaliacao dos').
clause_of('c085_2020_et_00292','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',292,'O intervalo de tempo em que o chamado tecnico ficar dependendo exclusivamente de acoes do BNDES, tats como alocacdo de colaborador para acompanhamento do procedimento ou fornecimento de informacées, nado sera considerada no tempo para resolugao do chamado para efeito de avaliacao dos').
et_source_item('et_ocs_085_2020',292,'pagina_33').
et_source_location('et_ocs_085_2020',292,pages([33])).
et_specification('et_ocs_085_2020',292,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','O intervalo de tempo em que o chamado tecnico ficar dependendo exclusivamente de acoes do BNDES, tats como alocacdo de colaborador para acompanhamento do procedimento ou fornecimento de informacées, nado sera considerada no tempo para resolugao do chamado para efeito de avaliacao dos').
et_provenance('c085_2020_et_00292','et_ocs_085_2020',paragraphs([292])).
et_provenance_page('c085_2020_et_00292','et_ocs_085_2020',pages([33])).
et_clause_scope('c085_2020_et_00292','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00293','ET 662','niveis de servico Para o servico de manutencio das Mainframes').
clause_of('c085_2020_et_00293','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',293,'niveis de servico Para o servico de manutencio das Mainframes').
et_source_item('et_ocs_085_2020',293,'pagina_33').
et_source_location('et_ocs_085_2020',293,pages([33])).
et_specification('et_ocs_085_2020',293,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','niveis de servico Para o servico de manutencio das Mainframes').
et_provenance('c085_2020_et_00293','et_ocs_085_2020',paragraphs([293])).
et_provenance_page('c085_2020_et_00293','et_ocs_085_2020',pages([33])).
et_clause_scope('c085_2020_et_00293','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00294','ET 662','O atendimento dos chamados técnicas cam severidade Critica ou Alta deve ser obrigatoriamente presencial (on-s:te) e o micio do atendimento @ considerado no momento de chegada do técnico da CONTRATADA ao BNDES.').
clause_of('c085_2020_et_00294','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',294,'O atendimento dos chamados técnicas cam severidade Critica ou Alta deve ser obrigatoriamente presencial (on-s:te) e o micio do atendimento @ considerado no momento de chegada do técnico da CONTRATADA ao BNDES.').
et_source_item('et_ocs_085_2020',294,'pagina_33').
et_source_location('et_ocs_085_2020',294,pages([33])).
et_specification('et_ocs_085_2020',294,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','O atendimento dos chamados técnicas cam severidade Critica ou Alta deve ser obrigatoriamente presencial (on-s:te) e o micio do atendimento @ considerado no momento de chegada do técnico da CONTRATADA ao BNDES.').
et_provenance('c085_2020_et_00294','et_ocs_085_2020',paragraphs([294])).
et_provenance_page('c085_2020_et_00294','et_ocs_085_2020',pages([33])).
et_clause_scope('c085_2020_et_00294','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00295','ET 662','O atendimento dos chamados tecnicos com severidade Média e Baixa pode ser').
clause_of('c085_2020_et_00295','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',295,'O atendimento dos chamados tecnicos com severidade Média e Baixa pode ser').
et_source_item('et_ocs_085_2020',295,'pagina_33').
et_source_location('et_ocs_085_2020',295,pages([33])).
et_specification('et_ocs_085_2020',295,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','O atendimento dos chamados tecnicos com severidade Média e Baixa pode ser').
et_provenance('c085_2020_et_00295','et_ocs_085_2020',paragraphs([295])).
et_provenance_page('c085_2020_et_00295','et_ocs_085_2020',pages([33])).
et_clause_scope('c085_2020_et_00295','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00296','ET 662','realizado através do telefone ou e-mail quando nao for necessaria a realizagado').
clause_of('c085_2020_et_00296','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',296,'realizado através do telefone ou e-mail quando nao for necessaria a realizagado').
et_source_item('et_ocs_085_2020',296,'pagina_33').
et_source_location('et_ocs_085_2020',296,pages([33])).
et_specification('et_ocs_085_2020',296,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','realizado através do telefone ou e-mail quando nao for necessaria a realizagado').
et_provenance('c085_2020_et_00296','et_ocs_085_2020',paragraphs([296])).
et_provenance_page('c085_2020_et_00296','et_ocs_085_2020',pages([33])).
et_clause_scope('c085_2020_et_00296','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00297','ET 662','Pagina 16 de 21').
clause_of('c085_2020_et_00297','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',297,'Pagina 16 de 21').
et_source_item('et_ocs_085_2020',297,'pagina_33').
et_source_location('et_ocs_085_2020',297,pages([33])).
et_specification('et_ocs_085_2020',297,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Pagina 16 de 21').
et_provenance('c085_2020_et_00297','et_ocs_085_2020',paragraphs([297])).
et_provenance_page('c085_2020_et_00297','et_ocs_085_2020',pages([33])).
et_clause_scope('c085_2020_et_00297','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00298','ET 662','bi BAIDES ANEXO 2 - ESPECIFICACOES TECNICAS.').
clause_of('c085_2020_et_00298','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',298,'bi BAIDES ANEXO 2 - ESPECIFICACOES TECNICAS.').
et_source_item('et_ocs_085_2020',298,'pagina_34').
et_source_location('et_ocs_085_2020',298,pages([34])).
et_specification('et_ocs_085_2020',298,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','bi BAIDES ANEXO 2 - ESPECIFICACOES TECNICAS.').
et_provenance('c085_2020_et_00298','et_ocs_085_2020',paragraphs([298])).
et_provenance_page('c085_2020_et_00298','et_ocs_085_2020',pages([34])).
et_clause_scope('c085_2020_et_00298','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00299','ET 662','Classificagado Controiado ate a data de aprovagdo Leen? 12 527/11 art 7° 93” Restrigdo de Acesso Empresas do Sistema BNOES ¢ iBM').
clause_of('c085_2020_et_00299','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',299,'Classificagado Controiado ate a data de aprovagdo Leen? 12 527/11 art 7° 93” Restrigdo de Acesso Empresas do Sistema BNOES ¢ iBM').
et_source_item('et_ocs_085_2020',299,'pagina_34').
et_source_location('et_ocs_085_2020',299,pages([34])).
et_specification('et_ocs_085_2020',299,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Classificagado Controiado ate a data de aprovagdo Leen? 12 527/11 art 7° 93” Restrigdo de Acesso Empresas do Sistema BNOES ¢ iBM').
et_provenance('c085_2020_et_00299','et_ocs_085_2020',paragraphs([299])).
et_provenance_page('c085_2020_et_00299','et_ocs_085_2020',pages([34])).
et_clause_scope('c085_2020_et_00299','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00300','ET 662','de procedimentos presenciais. QO imcto do atendimento é& considerado no momento do contato efetuado pelo tecnico da CONTRATADA').
clause_of('c085_2020_et_00300','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',300,'de procedimentos presenciais. QO imcto do atendimento é& considerado no momento do contato efetuado pelo tecnico da CONTRATADA').
et_source_item('et_ocs_085_2020',300,'pagina_34').
et_source_location('et_ocs_085_2020',300,pages([34])).
et_specification('et_ocs_085_2020',300,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','de procedimentos presenciais. QO imcto do atendimento é& considerado no momento do contato efetuado pelo tecnico da CONTRATADA').
et_provenance('c085_2020_et_00300','et_ocs_085_2020',paragraphs([300])).
et_provenance_page('c085_2020_et_00300','et_ocs_085_2020',pages([34])).
et_clause_scope('c085_2020_et_00300','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00301','ET 6.6.3','6.6.3 O tempo necessario ao recebimento das pecas de reposicao nao sera descontado do tempo para resalucao do chamado, para efeito de avaliacdo dos niveis de servico').
clause_of('c085_2020_et_00301','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',301,'6.6.3 O tempo necessario ao recebimento das pecas de reposicao nao sera descontado do tempo para resalucao do chamado, para efeito de avaliacdo dos niveis de servico').
et_source_item('et_ocs_085_2020',301,'6.6.3').
et_source_location('et_ocs_085_2020',301,pages([34])).
et_specification('et_ocs_085_2020',301,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','6.6.3 O tempo necessario ao recebimento das pecas de reposicao nao sera descontado do tempo para resalucao do chamado, para efeito de avaliacdo dos niveis de servico').
et_provenance('c085_2020_et_00301','et_ocs_085_2020',paragraphs([301])).
et_provenance_page('c085_2020_et_00301','et_ocs_085_2020',pages([34])).
et_clause_scope('c085_2020_et_00301','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00302','ET 6.6.3','67 A CONTRATADA deve atuar de forma preventiva para evitar a abertura de chamados tecnicos em quantidades superiores ao nivel de servico acordada').
clause_of('c085_2020_et_00302','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',302,'67 A CONTRATADA deve atuar de forma preventiva para evitar a abertura de chamados tecnicos em quantidades superiores ao nivel de servico acordada').
et_source_item('et_ocs_085_2020',302,'pagina_34').
et_source_location('et_ocs_085_2020',302,pages([34])).
et_specification('et_ocs_085_2020',302,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','67 A CONTRATADA deve atuar de forma preventiva para evitar a abertura de chamados tecnicos em quantidades superiores ao nivel de servico acordada').
et_provenance('c085_2020_et_00302','et_ocs_085_2020',paragraphs([302])).
et_provenance_page('c085_2020_et_00302','et_ocs_085_2020',pages([34])).
et_clause_scope('c085_2020_et_00302','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00303','ET 6.6.3','68 A CONTRATADA deve disponibilizar portal e atendimento telefénico para abertura e acompanhamenta de chamados técnicas, em regime de 24 horas por sete dias (24 x 7), inclusive em feriados e finais de semana.').
clause_of('c085_2020_et_00303','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',303,'68 A CONTRATADA deve disponibilizar portal e atendimento telefénico para abertura e acompanhamenta de chamados técnicas, em regime de 24 horas por sete dias (24 x 7), inclusive em feriados e finais de semana.').
et_source_item('et_ocs_085_2020',303,'pagina_34').
et_source_location('et_ocs_085_2020',303,pages([34])).
et_specification('et_ocs_085_2020',303,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','68 A CONTRATADA deve disponibilizar portal e atendimento telefénico para abertura e acompanhamenta de chamados técnicas, em regime de 24 horas por sete dias (24 x 7), inclusive em feriados e finais de semana.').
et_provenance('c085_2020_et_00303','et_ocs_085_2020',paragraphs([303])).
et_provenance_page('c085_2020_et_00303','et_ocs_085_2020',pages([34])).
et_clause_scope('c085_2020_et_00303','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00304','ET 6.9','6.9. A CONTRATADA deve apresentar relatorio mensal, em formato eletrdnico, contendo as seguintes infarmacgées para cada chamado técnico’').
clause_of('c085_2020_et_00304','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',304,'6.9. A CONTRATADA deve apresentar relatorio mensal, em formato eletrdnico, contendo as seguintes infarmacgées para cada chamado técnico’').
et_source_item('et_ocs_085_2020',304,'6.9').
et_source_location('et_ocs_085_2020',304,pages([34])).
et_specification('et_ocs_085_2020',304,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','6.9. A CONTRATADA deve apresentar relatorio mensal, em formato eletrdnico, contendo as seguintes infarmacgées para cada chamado técnico’').
et_provenance('c085_2020_et_00304','et_ocs_085_2020',paragraphs([304])).
et_provenance_page('c085_2020_et_00304','et_ocs_085_2020',pages([34])).
et_clause_scope('c085_2020_et_00304','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00305','ET 6.9','a) Numero identificador do chamado tecnico,').
clause_of('c085_2020_et_00305','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',305,'a) Numero identificador do chamado tecnico,').
et_source_item('et_ocs_085_2020',305,'pagina_34').
et_source_location('et_ocs_085_2020',305,pages([34])).
et_specification('et_ocs_085_2020',305,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','a) Numero identificador do chamado tecnico,').
et_provenance('c085_2020_et_00305','et_ocs_085_2020',paragraphs([305])).
et_provenance_page('c085_2020_et_00305','et_ocs_085_2020',pages([34])).
et_clause_scope('c085_2020_et_00305','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00306','ET 6.9','b) Data e hora do inicio e do termino do atendimento;').
clause_of('c085_2020_et_00306','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',306,'b) Data e hora do inicio e do termino do atendimento;').
et_source_item('et_ocs_085_2020',306,'pagina_34').
et_source_location('et_ocs_085_2020',306,pages([34])).
et_specification('et_ocs_085_2020',306,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','b) Data e hora do inicio e do termino do atendimento;').
et_provenance('c085_2020_et_00306','et_ocs_085_2020',paragraphs([306])).
et_provenance_page('c085_2020_et_00306','et_ocs_085_2020',pages([34])).
et_clause_scope('c085_2020_et_00306','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00307','ET 6.9','c) Descrigao do defeito,').
clause_of('c085_2020_et_00307','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',307,'c) Descrigao do defeito,').
et_source_item('et_ocs_085_2020',307,'pagina_34').
et_source_location('et_ocs_085_2020',307,pages([34])).
et_specification('et_ocs_085_2020',307,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','c) Descrigao do defeito,').
et_provenance('c085_2020_et_00307','et_ocs_085_2020',paragraphs([307])).
et_provenance_page('c085_2020_et_00307','et_ocs_085_2020',pages([34])).
et_clause_scope('c085_2020_et_00307','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00308','ET 6.9','d) Providéncias adotadas; e').
clause_of('c085_2020_et_00308','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',308,'d) Providéncias adotadas; e').
et_source_item('et_ocs_085_2020',308,'pagina_34').
et_source_location('et_ocs_085_2020',308,pages([34])).
et_specification('et_ocs_085_2020',308,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','d) Providéncias adotadas; e').
et_provenance('c085_2020_et_00308','et_ocs_085_2020',paragraphs([308])).
et_provenance_page('c085_2020_et_00308','et_ocs_085_2020',pages([34])).
et_clause_scope('c085_2020_et_00308','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00309','ET 6.9','®) Tempo para resposta do micial do chamado,').
clause_of('c085_2020_et_00309','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',309,'®) Tempo para resposta do micial do chamado,').
et_source_item('et_ocs_085_2020',309,'pagina_34').
et_source_location('et_ocs_085_2020',309,pages([34])).
et_specification('et_ocs_085_2020',309,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','®) Tempo para resposta do micial do chamado,').
et_provenance('c085_2020_et_00309','et_ocs_085_2020',paragraphs([309])).
et_provenance_page('c085_2020_et_00309','et_ocs_085_2020',pages([34])).
et_clause_scope('c085_2020_et_00309','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00310','ET 6.9','f) Tempo para resolucao do chamado, considerando apenas o tempo aferido para questées de SLA.').
clause_of('c085_2020_et_00310','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',310,'f) Tempo para resolucao do chamado, considerando apenas o tempo aferido para questées de SLA.').
et_source_item('et_ocs_085_2020',310,'pagina_34').
et_source_location('et_ocs_085_2020',310,pages([34])).
et_specification('et_ocs_085_2020',310,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','f) Tempo para resolucao do chamado, considerando apenas o tempo aferido para questées de SLA.').
et_provenance('c085_2020_et_00310','et_ocs_085_2020',paragraphs([310])).
et_provenance_page('c085_2020_et_00310','et_ocs_085_2020',pages([34])).
et_clause_scope('c085_2020_et_00310','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00311','ET 6.10','6.10 A CONTRATADA deve apresentar relatério mensal, em formato eletranica, contende as seguintes informagdes.').
clause_of('c085_2020_et_00311','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',311,'6.10 A CONTRATADA deve apresentar relatério mensal, em formato eletranica, contende as seguintes informagdes.').
et_source_item('et_ocs_085_2020',311,'6.10').
et_source_location('et_ocs_085_2020',311,pages([34])).
et_specification('et_ocs_085_2020',311,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','6.10 A CONTRATADA deve apresentar relatério mensal, em formato eletranica, contende as seguintes informagdes.').
et_provenance('c085_2020_et_00311','et_ocs_085_2020',paragraphs([311])).
et_provenance_page('c085_2020_et_00311','et_ocs_085_2020',pages([34])).
et_clause_scope('c085_2020_et_00311','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00312','ET 6.10','3) A medida de disponibilidade do equipamento objeto do servico de assisténcia tecnica; b) A descricgao resumida das intervencdes corretivas e preventivas; Pagina 17 de 2b').
clause_of('c085_2020_et_00312','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',312,'3) A medida de disponibilidade do equipamento objeto do servico de assisténcia tecnica; b) A descricgao resumida das intervencdes corretivas e preventivas; Pagina 17 de 2b').
et_source_item('et_ocs_085_2020',312,'pagina_34').
et_source_location('et_ocs_085_2020',312,pages([34])).
et_specification('et_ocs_085_2020',312,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','3) A medida de disponibilidade do equipamento objeto do servico de assisténcia tecnica; b) A descricgao resumida das intervencdes corretivas e preventivas; Pagina 17 de 2b').
et_provenance('c085_2020_et_00312','et_ocs_085_2020',paragraphs([312])).
et_provenance_page('c085_2020_et_00312','et_ocs_085_2020',pages([34])).
et_clause_scope('c085_2020_et_00312','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00313','ET 6.10','a ANEXO 2 - ESPECIFICACOES TECNICAS De BNDES Classificagdo Controlado ate a data de aprovagdo - Lern’ 12 527741 ant 7° §3° Restricdo de Acesso Empresas do Sistema BNDES e IAM').
clause_of('c085_2020_et_00313','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',313,'a ANEXO 2 - ESPECIFICACOES TECNICAS De BNDES Classificagdo Controlado ate a data de aprovagdo - Lern’ 12 527741 ant 7° §3° Restricdo de Acesso Empresas do Sistema BNDES e IAM').
et_source_item('et_ocs_085_2020',313,'pagina_35').
et_source_location('et_ocs_085_2020',313,pages([35])).
et_specification('et_ocs_085_2020',313,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','a ANEXO 2 - ESPECIFICACOES TECNICAS De BNDES Classificagdo Controlado ate a data de aprovagdo - Lern’ 12 527741 ant 7° §3° Restricdo de Acesso Empresas do Sistema BNDES e IAM').
et_provenance('c085_2020_et_00313','et_ocs_085_2020',paragraphs([313])).
et_provenance_page('c085_2020_et_00313','et_ocs_085_2020',pages([35])).
et_clause_scope('c085_2020_et_00313','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00314','ET 7','7. AJUSTES DE PAGAMENTOS').
clause_of('c085_2020_et_00314','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',314,'7. AJUSTES DE PAGAMENTOS').
et_source_item('et_ocs_085_2020',314,'7').
et_source_location('et_ocs_085_2020',314,pages([35])).
et_specification('et_ocs_085_2020',314,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','7. AJUSTES DE PAGAMENTOS').
et_provenance('c085_2020_et_00314','et_ocs_085_2020',paragraphs([314])).
et_provenance_page('c085_2020_et_00314','et_ocs_085_2020',pages([35])).
et_clause_scope('c085_2020_et_00314','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00315','ET 7.1','7.1. Na hipotese da contratada atrasar na entrega ou instalacdo dos itens previstos nas subsecdes 2,1 e 2.2, ficard sujeita a aplicagao de desconto na fatura mensal,').
clause_of('c085_2020_et_00315','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',315,'7.1. Na hipotese da contratada atrasar na entrega ou instalacdo dos itens previstos nas subsecdes 2,1 e 2.2, ficard sujeita a aplicagao de desconto na fatura mensal,').
et_source_item('et_ocs_085_2020',315,'7.1').
et_source_location('et_ocs_085_2020',315,pages([35])).
et_specification('et_ocs_085_2020',315,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','7.1. Na hipotese da contratada atrasar na entrega ou instalacdo dos itens previstos nas subsecdes 2,1 e 2.2, ficard sujeita a aplicagao de desconto na fatura mensal,').
et_provenance('c085_2020_et_00315','et_ocs_085_2020',paragraphs([315])).
et_provenance_page('c085_2020_et_00315','et_ocs_085_2020',pages([35])).
et_clause_scope('c085_2020_et_00315','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00316','ET 7.1','conforme os percentuais definidos a seguir').
clause_of('c085_2020_et_00316','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',316,'conforme os percentuais definidos a seguir').
et_source_item('et_ocs_085_2020',316,'pagina_35').
et_source_location('et_ocs_085_2020',316,pages([35])).
et_specification('et_ocs_085_2020',316,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','conforme os percentuais definidos a seguir').
et_provenance('c085_2020_et_00316','et_ocs_085_2020',paragraphs([316])).
et_provenance_page('c085_2020_et_00316','et_ocs_085_2020',pages([35])).
et_clause_scope('c085_2020_et_00316','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00317','ET 7.1','item : Desconto aplicdvel').
clause_of('c085_2020_et_00317','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',317,'item : Desconto aplicdvel').
et_source_item('et_ocs_085_2020',317,'pagina_35').
et_source_location('et_ocs_085_2020',317,pages([35])).
et_specification('et_ocs_085_2020',317,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','item : Desconto aplicdvel').
et_provenance('c085_2020_et_00317','et_ocs_085_2020',paragraphs([317])).
et_provenance_page('c085_2020_et_00317','et_ocs_085_2020',pages([35])).
et_clause_scope('c085_2020_et_00317','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00318','ET 7.1','Entrega dos Mainframes ~ item 2.1.8 1% do valor da aquisigao do i Masnframe por dia corrido de atraso').
clause_of('c085_2020_et_00318','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',318,'Entrega dos Mainframes ~ item 2.1.8 1% do valor da aquisigao do i Masnframe por dia corrido de atraso').
et_source_item('et_ocs_085_2020',318,'pagina_35').
et_source_location('et_ocs_085_2020',318,pages([35])).
et_specification('et_ocs_085_2020',318,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Entrega dos Mainframes ~ item 2.1.8 1% do valor da aquisigao do i Masnframe por dia corrido de atraso').
et_provenance('c085_2020_et_00318','et_ocs_085_2020',paragraphs([318])).
et_provenance_page('c085_2020_et_00318','et_ocs_085_2020',pages([35])).
et_clause_scope('c085_2020_et_00318','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00319','ET 7.1','Instalagio dos Mainframes — item; 1% do valor da aquisigao do').
clause_of('c085_2020_et_00319','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',319,'Instalagio dos Mainframes — item; 1% do valor da aquisigao do').
et_source_item('et_ocs_085_2020',319,'pagina_35').
et_source_location('et_ocs_085_2020',319,pages([35])).
et_specification('et_ocs_085_2020',319,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Instalagio dos Mainframes — item; 1% do valor da aquisigao do').
et_provenance('c085_2020_et_00319','et_ocs_085_2020',paragraphs([319])).
et_provenance_page('c085_2020_et_00319','et_ocs_085_2020',pages([35])).
et_clause_scope('c085_2020_et_00319','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00320','ET 2.2.1.2','2.2.1.2 , Mainframe por dia corrido de atraso').
clause_of('c085_2020_et_00320','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',320,'2.2.1.2 , Mainframe por dia corrido de atraso').
et_source_item('et_ocs_085_2020',320,'2.2.1.2').
et_source_location('et_ocs_085_2020',320,pages([35])).
et_specification('et_ocs_085_2020',320,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2.2.1.2 , Mainframe por dia corrido de atraso').
et_provenance('c085_2020_et_00320','et_ocs_085_2020',paragraphs([320])).
et_provenance_page('c085_2020_et_00320','et_ocs_085_2020',pages([35])).
et_clause_scope('c085_2020_et_00320','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00321','ET 7.2','7.2 Na hipétese da CONTRATADA deixar de garantir o acordo nivel de servica previstos na secdo 6, ficard sujeita a aplicacdo de desconto na fatura mensal referente ao servigo em que houve descumprimento, conforme os percentuars definidos a seguir:').
clause_of('c085_2020_et_00321','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',321,'7.2 Na hipétese da CONTRATADA deixar de garantir o acordo nivel de servica previstos na secdo 6, ficard sujeita a aplicacdo de desconto na fatura mensal referente ao servigo em que houve descumprimento, conforme os percentuars definidos a seguir:').
et_source_item('et_ocs_085_2020',321,'7.2').
et_source_location('et_ocs_085_2020',321,pages([35])).
et_specification('et_ocs_085_2020',321,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','7.2 Na hipétese da CONTRATADA deixar de garantir o acordo nivel de servica previstos na secdo 6, ficard sujeita a aplicacdo de desconto na fatura mensal referente ao servigo em que houve descumprimento, conforme os percentuars definidos a seguir:').
et_provenance('c085_2020_et_00321','et_ocs_085_2020',paragraphs([321])).
et_provenance_page('c085_2020_et_00321','et_ocs_085_2020',pages([35])).
et_clause_scope('c085_2020_et_00321','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00322','ET 7.2',': Severidade | Desconto aplicavel por Desconto aplicavel por : descumprimento do prazo de : descumprimento do numero | atendimento ou resolugdo maximo de ocorréncias i Critica 3% por hora excedente 10% por ocorréncia excedente Alta 2% par hora excedente 10% por ocorréncia excedente Média 3% por dia util excedente 10% por ocorréncia excedente Baixa 2% por dia util excedente - /').
clause_of('c085_2020_et_00322','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',322,': Severidade | Desconto aplicavel por Desconto aplicavel por : descumprimento do prazo de : descumprimento do numero | atendimento ou resolugdo maximo de ocorréncias i Critica 3% por hora excedente 10% por ocorréncia excedente Alta 2% par hora excedente 10% por ocorréncia excedente Média 3% por dia util excedente 10% por ocorréncia excedente Baixa 2% por dia util excedente - /').
et_source_item('et_ocs_085_2020',322,'pagina_35').
et_source_location('et_ocs_085_2020',322,pages([35])).
et_specification('et_ocs_085_2020',322,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item',': Severidade | Desconto aplicavel por Desconto aplicavel por : descumprimento do prazo de : descumprimento do numero | atendimento ou resolugdo maximo de ocorréncias i Critica 3% por hora excedente 10% por ocorréncia excedente Alta 2% par hora excedente 10% por ocorréncia excedente Média 3% por dia util excedente 10% por ocorréncia excedente Baixa 2% por dia util excedente - /').
et_provenance('c085_2020_et_00322','et_ocs_085_2020',paragraphs([322])).
et_provenance_page('c085_2020_et_00322','et_ocs_085_2020',pages([35])).
et_clause_scope('c085_2020_et_00322','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00323','ET 7.2.1','7.2.1. Em caso de fracdes de hora ou dia excecente, os descontos estabelecidos serao').
clause_of('c085_2020_et_00323','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',323,'7.2.1. Em caso de fracdes de hora ou dia excecente, os descontos estabelecidos serao').
et_source_item('et_ocs_085_2020',323,'7.2.1').
et_source_location('et_ocs_085_2020',323,pages([35])).
et_specification('et_ocs_085_2020',323,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','7.2.1. Em caso de fracdes de hora ou dia excecente, os descontos estabelecidos serao').
et_provenance('c085_2020_et_00323','et_ocs_085_2020',paragraphs([323])).
et_provenance_page('c085_2020_et_00323','et_ocs_085_2020',pages([35])).
et_clause_scope('c085_2020_et_00323','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00324','ET 7.2.1','calculados arredondados para cima').
clause_of('c085_2020_et_00324','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',324,'calculados arredondados para cima').
et_source_item('et_ocs_085_2020',324,'pagina_35').
et_source_location('et_ocs_085_2020',324,pages([35])).
et_specification('et_ocs_085_2020',324,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','calculados arredondados para cima').
et_provenance('c085_2020_et_00324','et_ocs_085_2020',paragraphs([324])).
et_provenance_page('c085_2020_et_00324','et_ocs_085_2020',pages([35])).
et_clause_scope('c085_2020_et_00324','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00325','ET 7.2.2','7.2.2. Os tempos de atendimento e resolugao e, consequentemente, seus descontos serdo aplicados de forma independente para cada um dos chamados técnicos,').
clause_of('c085_2020_et_00325','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',325,'7.2.2. Os tempos de atendimento e resolugao e, consequentemente, seus descontos serdo aplicados de forma independente para cada um dos chamados técnicos,').
et_source_item('et_ocs_085_2020',325,'7.2.2').
et_source_location('et_ocs_085_2020',325,pages([35])).
et_specification('et_ocs_085_2020',325,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','7.2.2. Os tempos de atendimento e resolugao e, consequentemente, seus descontos serdo aplicados de forma independente para cada um dos chamados técnicos,').
et_provenance('c085_2020_et_00325','et_ocs_085_2020',paragraphs([325])).
et_provenance_page('c085_2020_et_00325','et_ocs_085_2020',pages([35])).
et_clause_scope('c085_2020_et_00325','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00326','ET 7.2.2','ainda que ocorram em intervalos de tempo concomitantes.').
clause_of('c085_2020_et_00326','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',326,'ainda que ocorram em intervalos de tempo concomitantes.').
et_source_item('et_ocs_085_2020',326,'pagina_35').
et_source_location('et_ocs_085_2020',326,pages([35])).
et_specification('et_ocs_085_2020',326,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','ainda que ocorram em intervalos de tempo concomitantes.').
et_provenance('c085_2020_et_00326','et_ocs_085_2020',paragraphs([326])).
et_provenance_page('c085_2020_et_00326','et_ocs_085_2020',pages([35])).
et_clause_scope('c085_2020_et_00326','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00327','ET 7.2.3','7.2.3. Os descontos efetuados na fatura mensal do servico serdo limitadas em 30% de seu valor. Na hipotese em que a soma dos ajustes de pagamento exceda este limite, além da aplicacdo de desconto de 30%, a Contratada podera incorrer nas demais penalidades previstas no CONTRATO').
clause_of('c085_2020_et_00327','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',327,'7.2.3. Os descontos efetuados na fatura mensal do servico serdo limitadas em 30% de seu valor. Na hipotese em que a soma dos ajustes de pagamento exceda este limite, além da aplicacdo de desconto de 30%, a Contratada podera incorrer nas demais penalidades previstas no CONTRATO').
et_source_item('et_ocs_085_2020',327,'7.2.3').
et_source_location('et_ocs_085_2020',327,pages([35])).
et_specification('et_ocs_085_2020',327,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','7.2.3. Os descontos efetuados na fatura mensal do servico serdo limitadas em 30% de seu valor. Na hipotese em que a soma dos ajustes de pagamento exceda este limite, além da aplicacdo de desconto de 30%, a Contratada podera incorrer nas demais penalidades previstas no CONTRATO').
et_provenance('c085_2020_et_00327','et_ocs_085_2020',paragraphs([327])).
et_provenance_page('c085_2020_et_00327','et_ocs_085_2020',pages([35])).
et_clause_scope('c085_2020_et_00327','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00328','ET 7.2.3','Paginn WS de 21').
clause_of('c085_2020_et_00328','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',328,'Paginn WS de 21').
et_source_item('et_ocs_085_2020',328,'pagina_35').
et_source_location('et_ocs_085_2020',328,pages([35])).
et_specification('et_ocs_085_2020',328,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Paginn WS de 21').
et_provenance('c085_2020_et_00328','et_ocs_085_2020',paragraphs([328])).
et_provenance_page('c085_2020_et_00328','et_ocs_085_2020',pages([35])).
et_clause_scope('c085_2020_et_00328','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00329','ET 7.2.3','Elaberado por Revisado por at . a. eet . AR Sergio Oddone Marcio dos Bantok Femandes Felipe Curly de Regu: Pinta Rodrigo Sinees Canara ica.').
clause_of('c085_2020_et_00329','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',329,'Elaberado por Revisado por at . a. eet . AR Sergio Oddone Marcio dos Bantok Femandes Felipe Curly de Regu: Pinta Rodrigo Sinees Canara ica.').
et_source_item('et_ocs_085_2020',329,'pagina_35').
et_source_location('et_ocs_085_2020',329,pages([35])).
et_specification('et_ocs_085_2020',329,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Elaberado por Revisado por at . a. eet . AR Sergio Oddone Marcio dos Bantok Femandes Felipe Curly de Regu: Pinta Rodrigo Sinees Canara ica.').
et_provenance('c085_2020_et_00329','et_ocs_085_2020',paragraphs([329])).
et_provenance_page('c085_2020_et_00329','et_ocs_085_2020',pages([35])).
et_clause_scope('c085_2020_et_00329','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00330','ET 7.2.3','fai sta').
clause_of('c085_2020_et_00330','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',330,'fai sta').
et_source_item('et_ocs_085_2020',330,'pagina_35').
et_source_location('et_ocs_085_2020',330,pages([35])).
et_specification('et_ocs_085_2020',330,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','fai sta').
et_provenance('c085_2020_et_00330','et_ocs_085_2020',paragraphs([330])).
et_provenance_page('c085_2020_et_00330','et_ocs_085_2020',pages([35])).
et_clause_scope('c085_2020_et_00330','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00331','ET 7.2.3','4: AT/DESETIGPRO — Anaiga ce Ssiémas ATUDESET CROC onttanador tae ORES tan US2''98 Maw ng ot Plan UH').
clause_of('c085_2020_et_00331','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',331,'4: AT/DESETIGPRO — Anaiga ce Ssiémas ATUDESET CROC onttanador tae ORES tan US2''98 Maw ng ot Plan UH').
et_source_item('et_ocs_085_2020',331,'pagina_35').
et_source_location('et_ocs_085_2020',331,pages([35])).
et_specification('et_ocs_085_2020',331,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','4: AT/DESETIGPRO — Anaiga ce Ssiémas ATUDESET CROC onttanador tae ORES tan US2''98 Maw ng ot Plan UH').
et_provenance('c085_2020_et_00331','et_ocs_085_2020',paragraphs([331])).
et_provenance_page('c085_2020_et_00331','et_ocs_085_2020',pages([35])).
et_clause_scope('c085_2020_et_00331','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00332','ET 7.2.3','jar ag ATES TBRS* ores ATHDITSE Te').
clause_of('c085_2020_et_00332','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',332,'jar ag ATES TBRS* ores ATHDITSE Te').
et_source_item('et_ocs_085_2020',332,'pagina_35').
et_source_location('et_ocs_085_2020',332,pages([35])).
et_specification('et_ocs_085_2020',332,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','jar ag ATES TBRS* ores ATHDITSE Te').
et_provenance('c085_2020_et_00332','et_ocs_085_2020',paragraphs([332])).
et_provenance_page('c085_2020_et_00332','et_ocs_085_2020',pages([35])).
et_clause_scope('c085_2020_et_00332','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00333','ET 7.2.3','WHE').
clause_of('c085_2020_et_00333','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',333,'WHE').
et_source_item('et_ocs_085_2020',333,'pagina_35').
et_source_location('et_ocs_085_2020',333,pages([35])).
et_specification('et_ocs_085_2020',333,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','WHE').
et_provenance('c085_2020_et_00333','et_ocs_085_2020',paragraphs([333])).
et_provenance_page('c085_2020_et_00333','et_ocs_085_2020',pages([35])).
et_clause_scope('c085_2020_et_00333','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00334','ET 7.2.3','2 ~ ESPECIFIGACOES TECNICAS Oo. BNDES ANEXO 2 ~ ESPECIFICAC').
clause_of('c085_2020_et_00334','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',334,'2 ~ ESPECIFIGACOES TECNICAS Oo. BNDES ANEXO 2 ~ ESPECIFICAC').
et_source_item('et_ocs_085_2020',334,'pagina_36').
et_source_location('et_ocs_085_2020',334,pages([36])).
et_specification('et_ocs_085_2020',334,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','2 ~ ESPECIFIGACOES TECNICAS Oo. BNDES ANEXO 2 ~ ESPECIFICAC').
et_provenance('c085_2020_et_00334','et_ocs_085_2020',paragraphs([334])).
et_provenance_page('c085_2020_et_00334','et_ocs_085_2020',pages([36])).
et_clause_scope('c085_2020_et_00334','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00335','ET 32','32.').
clause_of('c085_2020_et_00335','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',335,'32.').
et_source_item('et_ocs_085_2020',335,'32').
et_source_location('et_ocs_085_2020',335,pages([36])).
et_specification('et_ocs_085_2020',335,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','32.').
et_provenance('c085_2020_et_00335','et_ocs_085_2020',paragraphs([335])).
et_provenance_page('c085_2020_et_00335','et_ocs_085_2020',pages([36])).
et_clause_scope('c085_2020_et_00335','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00336','ET 8','8.3').
clause_of('c085_2020_et_00336','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',336,'8.3').
et_source_item('et_ocs_085_2020',336,'8').
et_source_location('et_ocs_085_2020',336,pages([36])).
et_specification('et_ocs_085_2020',336,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','8.3').
et_provenance('c085_2020_et_00336','et_ocs_085_2020',paragraphs([336])).
et_provenance_page('c085_2020_et_00336','et_ocs_085_2020',pages([36])).
et_clause_scope('c085_2020_et_00336','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00337','ET 8','Classificagao Comtralado ate a data de aprovagae - Lern" 12 82711 an Be Restrigao de Acesso Empresas 60 Sistema BNDES e IBM').
clause_of('c085_2020_et_00337','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',337,'Classificagao Comtralado ate a data de aprovagae - Lern" 12 82711 an Be Restrigao de Acesso Empresas 60 Sistema BNDES e IBM').
et_source_item('et_ocs_085_2020',337,'pagina_36').
et_source_location('et_ocs_085_2020',337,pages([36])).
et_specification('et_ocs_085_2020',337,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Classificagao Comtralado ate a data de aprovagae - Lern" 12 82711 an Be Restrigao de Acesso Empresas 60 Sistema BNDES e IBM').
et_provenance('c085_2020_et_00337','et_ocs_085_2020',paragraphs([337])).
et_provenance_page('c085_2020_et_00337','et_ocs_085_2020',pages([36])).
et_clause_scope('c085_2020_et_00337','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00338','ET 8','PENALIDADES').
clause_of('c085_2020_et_00338','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',338,'PENALIDADES').
et_source_item('et_ocs_085_2020',338,'pagina_36').
et_source_location('et_ocs_085_2020',338,pages([36])).
et_specification('et_ocs_085_2020',338,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','PENALIDADES').
et_provenance('c085_2020_et_00338','et_ocs_085_2020',paragraphs([338])).
et_provenance_page('c085_2020_et_00338','et_ocs_085_2020',pages([36])).
et_clause_scope('c085_2020_et_00338','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00339','ET 8','£m descumprimento das exigéncias expressamente formuladas pelo BNDES ou inobservancia de quaisquer obrigagdes contratuais e/ou legais, sem motivo').
clause_of('c085_2020_et_00339','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',339,'£m descumprimento das exigéncias expressamente formuladas pelo BNDES ou inobservancia de quaisquer obrigagdes contratuais e/ou legais, sem motivo').
et_source_item('et_ocs_085_2020',339,'pagina_36').
et_source_location('et_ocs_085_2020',339,pages([36])).
et_specification('et_ocs_085_2020',339,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','£m descumprimento das exigéncias expressamente formuladas pelo BNDES ou inobservancia de quaisquer obrigagdes contratuais e/ou legais, sem motivo').
et_provenance('c085_2020_et_00339','et_ocs_085_2020',paragraphs([339])).
et_provenance_page('c085_2020_et_00339','et_ocs_085_2020',pages([36])).
et_clause_scope('c085_2020_et_00339','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00340','ET 8','justificado, a Contratada ficara sujeita as seguintes penalidades:').
clause_of('c085_2020_et_00340','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',340,'justificado, a Contratada ficara sujeita as seguintes penalidades:').
et_source_item('et_ocs_085_2020',340,'pagina_36').
et_source_location('et_ocs_085_2020',340,pages([36])).
et_specification('et_ocs_085_2020',340,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','justificado, a Contratada ficara sujeita as seguintes penalidades:').
et_provenance('c085_2020_et_00340','et_ocs_085_2020',paragraphs([340])).
et_provenance_page('c085_2020_et_00340','et_ocs_085_2020',pages([36])).
et_clause_scope('c085_2020_et_00340','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00341','ET 8.1.1','8.1.1. Adverténcia,').
clause_of('c085_2020_et_00341','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',341,'8.1.1. Adverténcia,').
et_source_item('et_ocs_085_2020',341,'8.1.1').
et_source_location('et_ocs_085_2020',341,pages([36])).
et_specification('et_ocs_085_2020',341,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','8.1.1. Adverténcia,').
et_provenance('c085_2020_et_00341','et_ocs_085_2020',paragraphs([341])).
et_provenance_page('c085_2020_et_00341','et_ocs_085_2020',pages([36])).
et_clause_scope('c085_2020_et_00341','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00342','ET 8.1.2','8.1.2. Multa de até 10% (dez por cento), apurada de acordo com a gravidade').
clause_of('c085_2020_et_00342','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',342,'8.1.2. Multa de até 10% (dez por cento), apurada de acordo com a gravidade').
et_source_item('et_ocs_085_2020',342,'8.1.2').
et_source_location('et_ocs_085_2020',342,pages([36])).
et_specification('et_ocs_085_2020',342,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','8.1.2. Multa de até 10% (dez por cento), apurada de acordo com a gravidade').
et_provenance('c085_2020_et_00342','et_ocs_085_2020',paragraphs([342])).
et_provenance_page('c085_2020_et_00342','et_ocs_085_2020',pages([36])).
et_clause_scope('c085_2020_et_00342','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00343','ET 8.1.2','da infrag3o, incidente sobre o valor global do Contrato, e').
clause_of('c085_2020_et_00343','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',343,'da infrag3o, incidente sobre o valor global do Contrato, e').
et_source_item('et_ocs_085_2020',343,'pagina_36').
et_source_location('et_ocs_085_2020',343,pages([36])).
et_specification('et_ocs_085_2020',343,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','da infrag3o, incidente sobre o valor global do Contrato, e').
et_provenance('c085_2020_et_00343','et_ocs_085_2020',paragraphs([343])).
et_provenance_page('c085_2020_et_00343','et_ocs_085_2020',pages([36])).
et_clause_scope('c085_2020_et_00343','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00344','ET 8.13','8.13 Suspensao temporana de participagao em licitagdo e impedimento de contratar com o 8NDES, por prazo nao superior a 2 (dois) anos, apurado').
clause_of('c085_2020_et_00344','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',344,'8.13 Suspensao temporana de participagao em licitagdo e impedimento de contratar com o 8NDES, por prazo nao superior a 2 (dois) anos, apurado').
et_source_item('et_ocs_085_2020',344,'8.13').
et_source_location('et_ocs_085_2020',344,pages([36])).
et_specification('et_ocs_085_2020',344,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','8.13 Suspensao temporana de participagao em licitagdo e impedimento de contratar com o 8NDES, por prazo nao superior a 2 (dois) anos, apurado').
et_provenance('c085_2020_et_00344','et_ocs_085_2020',paragraphs([344])).
et_provenance_page('c085_2020_et_00344','et_ocs_085_2020',pages([36])).
et_clause_scope('c085_2020_et_00344','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00345','ET 8.13','em razao da natureza e gravidade da infracdo cometida.').
clause_of('c085_2020_et_00345','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',345,'em razao da natureza e gravidade da infracdo cometida.').
et_source_item('et_ocs_085_2020',345,'pagina_36').
et_source_location('et_ocs_085_2020',345,pages([36])).
et_specification('et_ocs_085_2020',345,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','em razao da natureza e gravidade da infracdo cometida.').
et_provenance('c085_2020_et_00345','et_ocs_085_2020',paragraphs([345])).
et_provenance_page('c085_2020_et_00345','et_ocs_085_2020',pages([36])).
et_clause_scope('c085_2020_et_00345','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00346','ET 8.13','O vator da mutta poderd ser descontado da Nota Fiscai/fatura ou de crédito existente em favor do BNDES em relacdo a Contratada. Caso o valor da multa seja superior ao crédito existente, a diferenca sera cobrada na forma da le!').
clause_of('c085_2020_et_00346','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',346,'O vator da mutta poderd ser descontado da Nota Fiscai/fatura ou de crédito existente em favor do BNDES em relacdo a Contratada. Caso o valor da multa seja superior ao crédito existente, a diferenca sera cobrada na forma da le!').
et_source_item('et_ocs_085_2020',346,'pagina_36').
et_source_location('et_ocs_085_2020',346,pages([36])).
et_specification('et_ocs_085_2020',346,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','O vator da mutta poderd ser descontado da Nota Fiscai/fatura ou de crédito existente em favor do BNDES em relacdo a Contratada. Caso o valor da multa seja superior ao crédito existente, a diferenca sera cobrada na forma da le!').
et_provenance('c085_2020_et_00346','et_ocs_085_2020',paragraphs([346])).
et_provenance_page('c085_2020_et_00346','et_ocs_085_2020',pages([36])).
et_clause_scope('c085_2020_et_00346','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00347','ET 8.13','Em qualquer hipotese de aplicagao de sangSes sera assegurado a Contratada o').
clause_of('c085_2020_et_00347','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',347,'Em qualquer hipotese de aplicagao de sangSes sera assegurado a Contratada o').
et_source_item('et_ocs_085_2020',347,'pagina_36').
et_source_location('et_ocs_085_2020',347,pages([36])).
et_specification('et_ocs_085_2020',347,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Em qualquer hipotese de aplicagao de sangSes sera assegurado a Contratada o').
et_provenance('c085_2020_et_00347','et_ocs_085_2020',paragraphs([347])).
et_provenance_page('c085_2020_et_00347','et_ocs_085_2020',pages([36])).
et_clause_scope('c085_2020_et_00347','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00348','ET 8.13','contraditério e a ampla defesa.').
clause_of('c085_2020_et_00348','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',348,'contraditério e a ampla defesa.').
et_source_item('et_ocs_085_2020',348,'pagina_36').
et_source_location('et_ocs_085_2020',348,pages([36])).
et_specification('et_ocs_085_2020',348,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','contraditério e a ampla defesa.').
et_provenance('c085_2020_et_00348','et_ocs_085_2020',paragraphs([348])).
et_provenance_page('c085_2020_et_00348','et_ocs_085_2020',pages([36])).
et_clause_scope('c085_2020_et_00348','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00349','ET 8.13','O total das multas apticadas ndo podera exceder a 30% {trinta por centa) do').
clause_of('c085_2020_et_00349','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',349,'O total das multas apticadas ndo podera exceder a 30% {trinta por centa) do').
et_source_item('et_ocs_085_2020',349,'pagina_36').
et_source_location('et_ocs_085_2020',349,pages([36])).
et_specification('et_ocs_085_2020',349,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','O total das multas apticadas ndo podera exceder a 30% {trinta por centa) do').
et_provenance('c085_2020_et_00349','et_ocs_085_2020',paragraphs([349])).
et_provenance_page('c085_2020_et_00349','et_ocs_085_2020',pages([36])).
et_clause_scope('c085_2020_et_00349','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00350','ET 8.13','valor global do contrato').
clause_of('c085_2020_et_00350','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',350,'valor global do contrato').
et_source_item('et_ocs_085_2020',350,'pagina_36').
et_source_location('et_ocs_085_2020',350,pages([36])).
et_specification('et_ocs_085_2020',350,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','valor global do contrato').
et_provenance('c085_2020_et_00350','et_ocs_085_2020',paragraphs([350])).
et_provenance_page('c085_2020_et_00350','et_ocs_085_2020',pages([36])).
et_clause_scope('c085_2020_et_00350','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00351','ET 8.13','A aplicacdo das sangées previstas nao tmpede a extingéo do Contrato pelo BNDES, nas hipoteses legalmente previstas ¢ conforme estabelecido naquele').
clause_of('c085_2020_et_00351','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',351,'A aplicacdo das sangées previstas nao tmpede a extingéo do Contrato pelo BNDES, nas hipoteses legalmente previstas ¢ conforme estabelecido naquele').
et_source_item('et_ocs_085_2020',351,'pagina_36').
et_source_location('et_ocs_085_2020',351,pages([36])).
et_specification('et_ocs_085_2020',351,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','A aplicacdo das sangées previstas nao tmpede a extingéo do Contrato pelo BNDES, nas hipoteses legalmente previstas ¢ conforme estabelecido naquele').
et_provenance('c085_2020_et_00351','et_ocs_085_2020',paragraphs([351])).
et_provenance_page('c085_2020_et_00351','et_ocs_085_2020',pages([36])).
et_clause_scope('c085_2020_et_00351','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00352','ET 8.13','instrumento').
clause_of('c085_2020_et_00352','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',352,'instrumento').
et_source_item('et_ocs_085_2020',352,'pagina_36').
et_source_location('et_ocs_085_2020',352,pages([36])).
et_specification('et_ocs_085_2020',352,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','instrumento').
et_provenance('c085_2020_et_00352','et_ocs_085_2020',paragraphs([352])).
et_provenance_page('c085_2020_et_00352','et_ocs_085_2020',pages([36])).
et_clause_scope('c085_2020_et_00352','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00353','ET 8.13','REAJUSTE').
clause_of('c085_2020_et_00353','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',353,'REAJUSTE').
et_source_item('et_ocs_085_2020',353,'pagina_36').
et_source_location('et_ocs_085_2020',353,pages([36])).
et_specification('et_ocs_085_2020',353,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','REAJUSTE').
et_provenance('c085_2020_et_00353','et_ocs_085_2020',paragraphs([353])).
et_provenance_page('c085_2020_et_00353','et_ocs_085_2020',pages([36])).
et_clause_scope('c085_2020_et_00353','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00354','ET 8.13','© Contrato a ser firmado podera ser reajustada pelo Indice de Custo da Tecnologia da Informac3o - {CTl, divulgado pelo Instituto de Pesquisa Economica Aplicada - IPEA, ou outro indice que wer a substitui-lo, para fins de reajuste anual dos pregos, como forma de compensagdo dos efeitos das variagdes dos custos, decorridos 12 (doze) meses a contar da data da apresenta¢do da proposta, de acordo com a Lei n? 10.192, de 14 de fevereiro de 2001.').
clause_of('c085_2020_et_00354','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',354,'© Contrato a ser firmado podera ser reajustada pelo Indice de Custo da Tecnologia da Informac3o - {CTl, divulgado pelo Instituto de Pesquisa Economica Aplicada - IPEA, ou outro indice que wer a substitui-lo, para fins de reajuste anual dos pregos, como forma de compensagdo dos efeitos das variagdes dos custos, decorridos 12 (doze) meses a contar da data da apresenta¢do da proposta, de acordo com a Lei n? 10.192, de 14 de fevereiro de 2001.').
et_source_item('et_ocs_085_2020',354,'pagina_36').
et_source_location('et_ocs_085_2020',354,pages([36])).
et_specification('et_ocs_085_2020',354,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','© Contrato a ser firmado podera ser reajustada pelo Indice de Custo da Tecnologia da Informac3o - {CTl, divulgado pelo Instituto de Pesquisa Economica Aplicada - IPEA, ou outro indice que wer a substitui-lo, para fins de reajuste anual dos pregos, como forma de compensagdo dos efeitos das variagdes dos custos, decorridos 12 (doze) meses a contar da data da apresenta¢do da proposta, de acordo com a Lei n? 10.192, de 14 de fevereiro de 2001.').
et_provenance('c085_2020_et_00354','et_ocs_085_2020',paragraphs([354])).
et_provenance_page('c085_2020_et_00354','et_ocs_085_2020',pages([36])).
et_clause_scope('c085_2020_et_00354','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00355','ET 8.13','Paging 19 des 24').
clause_of('c085_2020_et_00355','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',355,'Paging 19 des 24').
et_source_item('et_ocs_085_2020',355,'pagina_36').
et_source_location('et_ocs_085_2020',355,pages([36])).
et_specification('et_ocs_085_2020',355,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Paging 19 des 24').
et_provenance('c085_2020_et_00355','et_ocs_085_2020',paragraphs([355])).
et_provenance_page('c085_2020_et_00355','et_ocs_085_2020',pages([36])).
et_clause_scope('c085_2020_et_00355','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00356','ET 8.13','a ANEXO 2 - ESPECIFICACOES TECNICAS Oa BNDES Classificacao Contralado ate a data de aprovagao Lemm 2 527/11 art ?* Ga" Restngao de Acesso Empresas do Sistema BNDES 2 IBM').
clause_of('c085_2020_et_00356','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',356,'a ANEXO 2 - ESPECIFICACOES TECNICAS Oa BNDES Classificacao Contralado ate a data de aprovagao Lemm 2 527/11 art ?* Ga" Restngao de Acesso Empresas do Sistema BNDES 2 IBM').
et_source_item('et_ocs_085_2020',356,'pagina_37').
et_source_location('et_ocs_085_2020',356,pages([37])).
et_specification('et_ocs_085_2020',356,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','a ANEXO 2 - ESPECIFICACOES TECNICAS Oa BNDES Classificacao Contralado ate a data de aprovagao Lemm 2 527/11 art ?* Ga" Restngao de Acesso Empresas do Sistema BNDES 2 IBM').
et_provenance('c085_2020_et_00356','et_ocs_085_2020',paragraphs([356])).
et_provenance_page('c085_2020_et_00356','et_ocs_085_2020',pages([37])).
et_clause_scope('c085_2020_et_00356','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00357','ET 10','10. OOCUMENTACAO PARA ACEITACAO DA PROPOSTA DE PRECO').
clause_of('c085_2020_et_00357','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',357,'10. OOCUMENTACAO PARA ACEITACAO DA PROPOSTA DE PRECO').
et_source_item('et_ocs_085_2020',357,'10').
et_source_location('et_ocs_085_2020',357,pages([37])).
et_specification('et_ocs_085_2020',357,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','10. OOCUMENTACAO PARA ACEITACAO DA PROPOSTA DE PRECO').
et_provenance('c085_2020_et_00357','et_ocs_085_2020',paragraphs([357])).
et_provenance_page('c085_2020_et_00357','et_ocs_085_2020',pages([37])).
et_clause_scope('c085_2020_et_00357','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00358','ET 10.1','10.1. A CONTRATADA deve apresentar Planilha de Precos, conforme modelo').
clause_of('c085_2020_et_00358','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',358,'10.1. A CONTRATADA deve apresentar Planilha de Precos, conforme modelo').
et_source_item('et_ocs_085_2020',358,'10.1').
et_source_location('et_ocs_085_2020',358,pages([37])).
et_specification('et_ocs_085_2020',358,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','10.1. A CONTRATADA deve apresentar Planilha de Precos, conforme modelo').
et_provenance('c085_2020_et_00358','et_ocs_085_2020',paragraphs([358])).
et_provenance_page('c085_2020_et_00358','et_ocs_085_2020',pages([37])).
et_clause_scope('c085_2020_et_00358','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00359','ET 10.1','apresentado a seguir:').
clause_of('c085_2020_et_00359','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',359,'apresentado a seguir:').
et_source_item('et_ocs_085_2020',359,'pagina_37').
et_source_location('et_ocs_085_2020',359,pages([37])).
et_specification('et_ocs_085_2020',359,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','apresentado a seguir:').
et_provenance('c085_2020_et_00359','et_ocs_085_2020',paragraphs([359])).
et_provenance_page('c085_2020_et_00359','et_ocs_085_2020',pages([37])).
et_clause_scope('c085_2020_et_00359','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00360','ET 10.1','| Valor Mensal Meses Valor Total | Aquisicdo da solucdo (princigal @ Ai contingéncia) Servico de manutencdo durante a 180) 36 meses 1 os Bop garantia do Mainframe principal Servigo de manutengao durante a i . WO} 36 meses ie My ide garantia do Mainframe de contingéncia : Sarviga de manutengao apos a garantia (DO) » 24 meses Ty 34 8} : do Mainframe principal j i : a H se = eee menned : | | Servigo de manutengao apos a garantia HBG) 24 meses tes 2d BOF do Mainframe de cantingéncia | Cessdo de uso de licenca do software ; FOr 24 meses eer 1 2/0S e componentes | Cessao de uso de hieenca do software : iGO} 24 meses iG = 24a.008 COBOL Cessao de usa de licenca do software : «Hoy 24 meses jee 2 HO) oITTO | Servico de suporte tecnico para o H H 1m 24 meses beet sofware IWS Server | \\ ! poe eee a EE Servico de telessuporte para os saftwares | (0) : 24 meses tee Pan sh : Valor Global eB ie bebe GeHe tale |').
clause_of('c085_2020_et_00360','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',360,'| Valor Mensal Meses Valor Total | Aquisicdo da solucdo (princigal @ Ai contingéncia) Servico de manutencdo durante a 180) 36 meses 1 os Bop garantia do Mainframe principal Servigo de manutengao durante a i . WO} 36 meses ie My ide garantia do Mainframe de contingéncia : Sarviga de manutengao apos a garantia (DO) » 24 meses Ty 34 8} : do Mainframe principal j i : a H se = eee menned : | | Servigo de manutengao apos a garantia HBG) 24 meses tes 2d BOF do Mainframe de cantingéncia | Cessdo de uso de licenca do software ; FOr 24 meses eer 1 2/0S e componentes | Cessao de uso de hieenca do software : iGO} 24 meses iG = 24a.008 COBOL Cessao de usa de licenca do software : «Hoy 24 meses jee 2 HO) oITTO | Servico de suporte tecnico para o H H 1m 24 meses beet sofware IWS Server | \\ ! poe eee a EE Servico de telessuporte para os saftwares | (0) : 24 meses tee Pan sh : Valor Global eB ie bebe GeHe tale |').
et_source_item('et_ocs_085_2020',360,'pagina_37').
et_source_location('et_ocs_085_2020',360,pages([37])).
et_specification('et_ocs_085_2020',360,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','| Valor Mensal Meses Valor Total | Aquisicdo da solucdo (princigal @ Ai contingéncia) Servico de manutencdo durante a 180) 36 meses 1 os Bop garantia do Mainframe principal Servigo de manutengao durante a i . WO} 36 meses ie My ide garantia do Mainframe de contingéncia : Sarviga de manutengao apos a garantia (DO) » 24 meses Ty 34 8} : do Mainframe principal j i : a H se = eee menned : | | Servigo de manutengao apos a garantia HBG) 24 meses tes 2d BOF do Mainframe de cantingéncia | Cessdo de uso de licenca do software ; FOr 24 meses eer 1 2/0S e componentes | Cessao de uso de hieenca do software : iGO} 24 meses iG = 24a.008 COBOL Cessao de usa de licenca do software : «Hoy 24 meses jee 2 HO) oITTO | Servico de suporte tecnico para o H H 1m 24 meses beet sofware IWS Server | \\ ! poe eee a EE Servico de telessuporte para os saftwares | (0) : 24 meses tee Pan sh : Valor Global eB ie bebe GeHe tale |').
et_provenance('c085_2020_et_00360','et_ocs_085_2020',paragraphs([360])).
et_provenance_page('c085_2020_et_00360','et_ocs_085_2020',pages([37])).
et_clause_scope('c085_2020_et_00360','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00361','ET 10.2','10.2, Nos pregos cotados devem estar incluidas todas as despesas com salarios, encargos sociais, fiscais @ comerciais, impostos, taxas e qualsquer outros tributos, quando aplicaveis, necessarios ao integral cumprimento do objeto contratado. Deverdo estar contidos ainda todos os custos marginais referentes').
clause_of('c085_2020_et_00361','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',361,'10.2, Nos pregos cotados devem estar incluidas todas as despesas com salarios, encargos sociais, fiscais @ comerciais, impostos, taxas e qualsquer outros tributos, quando aplicaveis, necessarios ao integral cumprimento do objeto contratado. Deverdo estar contidos ainda todos os custos marginais referentes').
et_source_item('et_ocs_085_2020',361,'10.2').
et_source_location('et_ocs_085_2020',361,pages([37])).
et_specification('et_ocs_085_2020',361,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','10.2, Nos pregos cotados devem estar incluidas todas as despesas com salarios, encargos sociais, fiscais @ comerciais, impostos, taxas e qualsquer outros tributos, quando aplicaveis, necessarios ao integral cumprimento do objeto contratado. Deverdo estar contidos ainda todos os custos marginais referentes').
et_provenance('c085_2020_et_00361','et_ocs_085_2020',paragraphs([361])).
et_provenance_page('c085_2020_et_00361','et_ocs_085_2020',pages([37])).
et_clause_scope('c085_2020_et_00361','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00362','ET 10.2','a prestacdo dos servigos.').
clause_of('c085_2020_et_00362','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',362,'a prestacdo dos servigos.').
et_source_item('et_ocs_085_2020',362,'pagina_37').
et_source_location('et_ocs_085_2020',362,pages([37])).
et_specification('et_ocs_085_2020',362,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','a prestacdo dos servigos.').
et_provenance('c085_2020_et_00362','et_ocs_085_2020',paragraphs([362])).
et_provenance_page('c085_2020_et_00362','et_ocs_085_2020',pages([37])).
et_clause_scope('c085_2020_et_00362','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00363','ET 10.2','Papina fds 2').
clause_of('c085_2020_et_00363','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',363,'Papina fds 2').
et_source_item('et_ocs_085_2020',363,'pagina_37').
et_source_location('et_ocs_085_2020',363,pages([37])).
et_specification('et_ocs_085_2020',363,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Papina fds 2').
et_provenance('c085_2020_et_00363','et_ocs_085_2020',paragraphs([363])).
et_provenance_page('c085_2020_et_00363','et_ocs_085_2020',pages([37])).
et_clause_scope('c085_2020_et_00363','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00364','ET 10.2','OL BNDES ANEXO 2 - ESPECIFICAGOES TECNICAS').
clause_of('c085_2020_et_00364','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',364,'OL BNDES ANEXO 2 - ESPECIFICAGOES TECNICAS').
et_source_item('et_ocs_085_2020',364,'pagina_38').
et_source_location('et_ocs_085_2020',364,pages([38])).
et_specification('et_ocs_085_2020',364,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','OL BNDES ANEXO 2 - ESPECIFICAGOES TECNICAS').
et_provenance('c085_2020_et_00364','et_ocs_085_2020',paragraphs([364])).
et_provenance_page('c085_2020_et_00364','et_ocs_085_2020',pages([38])).
et_clause_scope('c085_2020_et_00364','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00365','ET 10.2','11,').
clause_of('c085_2020_et_00365','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',365,'11,').
et_source_item('et_ocs_085_2020',365,'pagina_38').
et_source_location('et_ocs_085_2020',365,pages([38])).
et_specification('et_ocs_085_2020',365,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','11,').
et_provenance('c085_2020_et_00365','et_ocs_085_2020',paragraphs([365])).
et_provenance_page('c085_2020_et_00365','et_ocs_085_2020',pages([38])).
et_clause_scope('c085_2020_et_00365','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00366','ET 10.2','V4').
clause_of('c085_2020_et_00366','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',366,'V4').
et_source_item('et_ocs_085_2020',366,'pagina_38').
et_source_location('et_ocs_085_2020',366,pages([38])).
et_specification('et_ocs_085_2020',366,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','V4').
et_provenance('c085_2020_et_00366','et_ocs_085_2020',paragraphs([366])).
et_provenance_page('c085_2020_et_00366','et_ocs_085_2020',pages([38])).
et_clause_scope('c085_2020_et_00366','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00367','ET 12','12.').
clause_of('c085_2020_et_00367','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',367,'12.').
et_source_item('et_ocs_085_2020',367,'12').
et_source_location('et_ocs_085_2020',367,pages([38])).
et_specification('et_ocs_085_2020',367,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','12.').
et_provenance('c085_2020_et_00367','et_ocs_085_2020',paragraphs([367])).
et_provenance_page('c085_2020_et_00367','et_ocs_085_2020',pages([38])).
et_clause_scope('c085_2020_et_00367','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00368','ET 12','12.4').
clause_of('c085_2020_et_00368','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',368,'12.4').
et_source_item('et_ocs_085_2020',368,'12').
et_source_location('et_ocs_085_2020',368,pages([38])).
et_specification('et_ocs_085_2020',368,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','12.4').
et_provenance('c085_2020_et_00368','et_ocs_085_2020',paragraphs([368])).
et_provenance_page('c085_2020_et_00368','et_ocs_085_2020',pages([38])).
et_clause_scope('c085_2020_et_00368','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00369','ET 13','13.').
clause_of('c085_2020_et_00369','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',369,'13.').
et_source_item('et_ocs_085_2020',369,'13').
et_source_location('et_ocs_085_2020',369,pages([38])).
et_specification('et_ocs_085_2020',369,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','13.').
et_provenance('c085_2020_et_00369','et_ocs_085_2020',paragraphs([369])).
et_provenance_page('c085_2020_et_00369','et_ocs_085_2020',pages([38])).
et_clause_scope('c085_2020_et_00369','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00370','ET 13','13.1').
clause_of('c085_2020_et_00370','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',370,'13.1').
et_source_item('et_ocs_085_2020',370,'13').
et_source_location('et_ocs_085_2020',370,pages([38])).
et_specification('et_ocs_085_2020',370,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','13.1').
et_provenance('c085_2020_et_00370','et_ocs_085_2020',paragraphs([370])).
et_provenance_page('c085_2020_et_00370','et_ocs_085_2020',pages([38])).
et_clause_scope('c085_2020_et_00370','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00371','ET 13','Classificagéo Controlade até a data de aprovagao Lei n® F252) art 7% 33°').
clause_of('c085_2020_et_00371','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',371,'Classificagéo Controlade até a data de aprovagao Lei n® F252) art 7% 33°').
et_source_item('et_ocs_085_2020',371,'pagina_38').
et_source_location('et_ocs_085_2020',371,pages([38])).
et_specification('et_ocs_085_2020',371,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Classificagéo Controlade até a data de aprovagao Lei n® F252) art 7% 33°').
et_provenance('c085_2020_et_00371','et_ocs_085_2020',paragraphs([371])).
et_provenance_page('c085_2020_et_00371','et_ocs_085_2020',pages([38])).
et_clause_scope('c085_2020_et_00371','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00372','ET 13','Rastncao de Acesso Empresas do Sistema BNDES ¢ 18M').
clause_of('c085_2020_et_00372','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',372,'Rastncao de Acesso Empresas do Sistema BNDES ¢ 18M').
et_source_item('et_ocs_085_2020',372,'pagina_38').
et_source_location('et_ocs_085_2020',372,pages([38])).
et_specification('et_ocs_085_2020',372,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Rastncao de Acesso Empresas do Sistema BNDES ¢ 18M').
et_provenance('c085_2020_et_00372','et_ocs_085_2020',paragraphs([372])).
et_provenance_page('c085_2020_et_00372','et_ocs_085_2020',pages([38])).
et_clause_scope('c085_2020_et_00372','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00373','ET 13','A Proposta de Prego deverd ser redigida em lingua portuguesa, salvo quanto as oxpressdes técnicas de uso corrente, com Clareza, sem emendas, rasufas Ou entrelinhas, devidamente datada, sem alternativas de pregos ou qualquer outra condicdo que induza o julgamento a ter mais de um resultado, com todos os').
clause_of('c085_2020_et_00373','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',373,'A Proposta de Prego deverd ser redigida em lingua portuguesa, salvo quanto as oxpressdes técnicas de uso corrente, com Clareza, sem emendas, rasufas Ou entrelinhas, devidamente datada, sem alternativas de pregos ou qualquer outra condicdo que induza o julgamento a ter mais de um resultado, com todos os').
et_source_item('et_ocs_085_2020',373,'pagina_38').
et_source_location('et_ocs_085_2020',373,pages([38])).
et_specification('et_ocs_085_2020',373,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','A Proposta de Prego deverd ser redigida em lingua portuguesa, salvo quanto as oxpressdes técnicas de uso corrente, com Clareza, sem emendas, rasufas Ou entrelinhas, devidamente datada, sem alternativas de pregos ou qualquer outra condicdo que induza o julgamento a ter mais de um resultado, com todos os').
et_provenance('c085_2020_et_00373','et_ocs_085_2020',paragraphs([373])).
et_provenance_page('c085_2020_et_00373','et_ocs_085_2020',pages([38])).
et_clause_scope('c085_2020_et_00373','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00374','ET 13','precos expressos em Reais (RS).').
clause_of('c085_2020_et_00374','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',374,'precos expressos em Reais (RS).').
et_source_item('et_ocs_085_2020',374,'pagina_38').
et_source_location('et_ocs_085_2020',374,pages([38])).
et_specification('et_ocs_085_2020',374,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','precos expressos em Reais (RS).').
et_provenance('c085_2020_et_00374','et_ocs_085_2020',paragraphs([374])).
et_provenance_page('c085_2020_et_00374','et_ocs_085_2020',pages([38])).
et_clause_scope('c085_2020_et_00374','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00375','ET 13','OBRIGACOES ESPECIAIS DA CONTRATADA').
clause_of('c085_2020_et_00375','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',375,'OBRIGACOES ESPECIAIS DA CONTRATADA').
et_source_item('et_ocs_085_2020',375,'pagina_38').
et_source_location('et_ocs_085_2020',375,pages([38])).
et_specification('et_ocs_085_2020',375,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','OBRIGACOES ESPECIAIS DA CONTRATADA').
et_provenance('c085_2020_et_00375','et_ocs_085_2020',paragraphs([375])).
et_provenance_page('c085_2020_et_00375','et_ocs_085_2020',pages([38])).
et_clause_scope('c085_2020_et_00375','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00376','ET 13','Cabera a Contratada cumprir as disposigdes regulamentares pertinentes aos servicos a serem prestados, ficando ainda responsavel, alem de outras').
clause_of('c085_2020_et_00376','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',376,'Cabera a Contratada cumprir as disposigdes regulamentares pertinentes aos servicos a serem prestados, ficando ainda responsavel, alem de outras').
et_source_item('et_ocs_085_2020',376,'pagina_38').
et_source_location('et_ocs_085_2020',376,pages([38])).
et_specification('et_ocs_085_2020',376,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Cabera a Contratada cumprir as disposigdes regulamentares pertinentes aos servicos a serem prestados, ficando ainda responsavel, alem de outras').
et_provenance('c085_2020_et_00376','et_ocs_085_2020',paragraphs([376])).
et_provenance_page('c085_2020_et_00376','et_ocs_085_2020',pages([38])).
et_clause_scope('c085_2020_et_00376','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00377','ET 13','obrigagées estipuladas no contrato e neste Anexo, por:').
clause_of('c085_2020_et_00377','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',377,'obrigagées estipuladas no contrato e neste Anexo, por:').
et_source_item('et_ocs_085_2020',377,'pagina_38').
et_source_location('et_ocs_085_2020',377,pages([38])).
et_specification('et_ocs_085_2020',377,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','obrigagées estipuladas no contrato e neste Anexo, por:').
et_provenance('c085_2020_et_00377','et_ocs_085_2020',paragraphs([377])).
et_provenance_page('c085_2020_et_00377','et_ocs_085_2020',pages([38])).
et_clause_scope('c085_2020_et_00377','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00378','ET 13','Informar ao BNDES sobre a descontinuago da comercializagdo do equipamento iBM Mainframe, modelo 214-ZR1, e de suas atualizagdes pela fabricante, com no minimo de seis meses de antecedéncia.').
clause_of('c085_2020_et_00378','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',378,'Informar ao BNDES sobre a descontinuago da comercializagdo do equipamento iBM Mainframe, modelo 214-ZR1, e de suas atualizagdes pela fabricante, com no minimo de seis meses de antecedéncia.').
et_source_item('et_ocs_085_2020',378,'pagina_38').
et_source_location('et_ocs_085_2020',378,pages([38])).
et_specification('et_ocs_085_2020',378,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Informar ao BNDES sobre a descontinuago da comercializagdo do equipamento iBM Mainframe, modelo 214-ZR1, e de suas atualizagdes pela fabricante, com no minimo de seis meses de antecedéncia.').
et_provenance('c085_2020_et_00378','et_ocs_085_2020',paragraphs([378])).
et_provenance_page('c085_2020_et_00378','et_ocs_085_2020',pages([38])).
et_clause_scope('c085_2020_et_00378','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00379','ET 13','No inicio da prestacdo dos servicos, a Contratada deverd designar um profissional responsavel pelo acompanhamento das solicitagdes abertas pelo BNDES. Caberd a este profissional supervisionar os tecnicos da Contratada que forem responsaveis pelo atendimento dos chamados abertos pelo BNDES, ressaltando-se que este mesmo profissional atuard como O preposto perante o BNDES para assuntos relativos a execugdo dos servigos contratados. A comunicacae do BNDES com esse profissional sera realizada obrigatoriamente').
clause_of('c085_2020_et_00379','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',379,'No inicio da prestacdo dos servicos, a Contratada deverd designar um profissional responsavel pelo acompanhamento das solicitagdes abertas pelo BNDES. Caberd a este profissional supervisionar os tecnicos da Contratada que forem responsaveis pelo atendimento dos chamados abertos pelo BNDES, ressaltando-se que este mesmo profissional atuard como O preposto perante o BNDES para assuntos relativos a execugdo dos servigos contratados. A comunicacae do BNDES com esse profissional sera realizada obrigatoriamente').
et_source_item('et_ocs_085_2020',379,'pagina_38').
et_source_location('et_ocs_085_2020',379,pages([38])).
et_specification('et_ocs_085_2020',379,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','No inicio da prestacdo dos servicos, a Contratada deverd designar um profissional responsavel pelo acompanhamento das solicitagdes abertas pelo BNDES. Caberd a este profissional supervisionar os tecnicos da Contratada que forem responsaveis pelo atendimento dos chamados abertos pelo BNDES, ressaltando-se que este mesmo profissional atuard como O preposto perante o BNDES para assuntos relativos a execugdo dos servigos contratados. A comunicacae do BNDES com esse profissional sera realizada obrigatoriamente').
et_provenance('c085_2020_et_00379','et_ocs_085_2020',paragraphs([379])).
et_provenance_page('c085_2020_et_00379','et_ocs_085_2020',pages([38])).
et_clause_scope('c085_2020_et_00379','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00380','ET 13','em portugués do Brasif').
clause_of('c085_2020_et_00380','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',380,'em portugués do Brasif').
et_source_item('et_ocs_085_2020',380,'pagina_38').
et_source_location('et_ocs_085_2020',380,pages([38])).
et_specification('et_ocs_085_2020',380,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','em portugués do Brasif').
et_provenance('c085_2020_et_00380','et_ocs_085_2020',paragraphs([380])).
et_provenance_page('c085_2020_et_00380','et_ocs_085_2020',pages([38])).
et_clause_scope('c085_2020_et_00380','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00381','ET 13','OBRIGACOES ESPECIAIS DO BNDES').
clause_of('c085_2020_et_00381','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',381,'OBRIGACOES ESPECIAIS DO BNDES').
et_source_item('et_ocs_085_2020',381,'pagina_38').
et_source_location('et_ocs_085_2020',381,pages([38])).
et_specification('et_ocs_085_2020',381,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','OBRIGACOES ESPECIAIS DO BNDES').
et_provenance('c085_2020_et_00381','et_ocs_085_2020',paragraphs([381])).
et_provenance_page('c085_2020_et_00381','et_ocs_085_2020',pages([38])).
et_clause_scope('c085_2020_et_00381','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00382','ET 13','O BNDES deve enviar a CONTRATADA, na Inicio de cada més, o relatorio de sub-').
clause_of('c085_2020_et_00382','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',382,'O BNDES deve enviar a CONTRATADA, na Inicio de cada més, o relatorio de sub-').
et_source_item('et_ocs_085_2020',382,'pagina_38').
et_source_location('et_ocs_085_2020',382,pages([38])).
et_specification('et_ocs_085_2020',382,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','O BNDES deve enviar a CONTRATADA, na Inicio de cada més, o relatorio de sub-').
et_provenance('c085_2020_et_00382','et_ocs_085_2020',paragraphs([382])).
et_provenance_page('c085_2020_et_00382','et_ocs_085_2020',pages([38])).
et_clause_scope('c085_2020_et_00382','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00383','ET 13','capacidade do Mainframe ern uso como principal.').
clause_of('c085_2020_et_00383','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',383,'capacidade do Mainframe ern uso como principal.').
et_source_item('et_ocs_085_2020',383,'pagina_38').
et_source_location('et_ocs_085_2020',383,pages([38])).
et_specification('et_ocs_085_2020',383,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','capacidade do Mainframe ern uso como principal.').
et_provenance('c085_2020_et_00383','et_ocs_085_2020',paragraphs([383])).
et_provenance_page('c085_2020_et_00383','et_ocs_085_2020',pages([38])).
et_clause_scope('c085_2020_et_00383','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00384','ET 13','GARANTIA CONTRATUAL.').
clause_of('c085_2020_et_00384','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',384,'GARANTIA CONTRATUAL.').
et_source_item('et_ocs_085_2020',384,'pagina_38').
et_source_location('et_ocs_085_2020',384,pages([38])).
et_specification('et_ocs_085_2020',384,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','GARANTIA CONTRATUAL.').
et_provenance('c085_2020_et_00384','et_ocs_085_2020',paragraphs([384])).
et_provenance_page('c085_2020_et_00384','et_ocs_085_2020',pages([38])).
et_clause_scope('c085_2020_et_00384','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00385','ET 13','A Licitante vencedora devera prestar garantia contratual no valor equivalente a 5% sobre o valor total do contrata, na modatidade que vier a escolher, dentre aS previstas no pardgrafo primeiro do artigo 70, da Lei n? 13.303/2016, no prazo maximo de ate 10 dias utes, prorrogavel por igual periodo, a critério do BNDES, contado a partir da convocac¢do do BNDES.').
clause_of('c085_2020_et_00385','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',385,'A Licitante vencedora devera prestar garantia contratual no valor equivalente a 5% sobre o valor total do contrata, na modatidade que vier a escolher, dentre aS previstas no pardgrafo primeiro do artigo 70, da Lei n? 13.303/2016, no prazo maximo de ate 10 dias utes, prorrogavel por igual periodo, a critério do BNDES, contado a partir da convocac¢do do BNDES.').
et_source_item('et_ocs_085_2020',385,'pagina_38').
et_source_location('et_ocs_085_2020',385,pages([38])).
et_specification('et_ocs_085_2020',385,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','A Licitante vencedora devera prestar garantia contratual no valor equivalente a 5% sobre o valor total do contrata, na modatidade que vier a escolher, dentre aS previstas no pardgrafo primeiro do artigo 70, da Lei n? 13.303/2016, no prazo maximo de ate 10 dias utes, prorrogavel por igual periodo, a critério do BNDES, contado a partir da convocac¢do do BNDES.').
et_provenance('c085_2020_et_00385','et_ocs_085_2020',paragraphs([385])).
et_provenance_page('c085_2020_et_00385','et_ocs_085_2020',pages([38])).
et_clause_scope('c085_2020_et_00385','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00386','ET 13','Pagina 21 de 21').
clause_of('c085_2020_et_00386','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',386,'Pagina 21 de 21').
et_source_item('et_ocs_085_2020',386,'pagina_38').
et_source_location('et_ocs_085_2020',386,pages([38])).
et_specification('et_ocs_085_2020',386,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Pagina 21 de 21').
et_provenance('c085_2020_et_00386','et_ocs_085_2020',paragraphs([386])).
et_provenance_page('c085_2020_et_00386','et_ocs_085_2020',pages([38])).
et_clause_scope('c085_2020_et_00386','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00387','ET 13','Etaborado por Revisado por').
clause_of('c085_2020_et_00387','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',387,'Etaborado por Revisado por').
et_source_item('et_ocs_085_2020',387,'pagina_38').
et_source_location('et_ocs_085_2020',387,pages([38])).
et_specification('et_ocs_085_2020',387,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','Etaborado por Revisado por').
et_provenance('c085_2020_et_00387','et_ocs_085_2020',paragraphs([387])).
et_provenance_page('c085_2020_et_00387','et_ocs_085_2020',pages([38])).
et_clause_scope('c085_2020_et_00387','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00388','ET 13','at').
clause_of('c085_2020_et_00388','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',388,'at').
et_source_item('et_ocs_085_2020',388,'pagina_38').
et_source_location('et_ocs_085_2020',388,pages([38])).
et_specification('et_ocs_085_2020',388,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','at').
et_provenance('c085_2020_et_00388','et_ocs_085_2020',paragraphs([388])).
et_provenance_page('c085_2020_et_00388','et_ocs_085_2020',pages([38])).
et_clause_scope('c085_2020_et_00388','general').
contract_clause('contrato_ocs_085_2020','c085_2020_et_00389','ET 13','a do Rego Pinta Roa ATWBIGE PGPRE').
clause_of('c085_2020_et_00389','contrato_ocs_085_2020').
et_source_paragraph('et_ocs_085_2020',389,'a do Rego Pinta Roa ATWBIGE PGPRE').
et_source_item('et_ocs_085_2020',389,'pagina_38').
et_source_location('et_ocs_085_2020',389,pages([38])).
et_specification('et_ocs_085_2020',389,'mainframe_acquisition_installation_maintenance_software_licensing_and_support','documented_item','a do Rego Pinta Roa ATWBIGE PGPRE').
et_provenance('c085_2020_et_00389','et_ocs_085_2020',paragraphs([389])).
et_provenance_page('c085_2020_et_00389','et_ocs_085_2020',pages([38])).
et_clause_scope('c085_2020_et_00389','general').
et_document('et_ocs_085_2020','Contrato_OCS_085_2020.pdf','93917ab5dfb46acffdbdcca820f510cd4f9550f8fd2df71b9b321ffa9df7bdb6').
et_document_for_contract('et_ocs_085_2020','contrato_ocs_085_2020').
et_document_pdf_pages('et_ocs_085_2020',[18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38]).
et_document_link('et_ocs_085_2020','contrato_ocs_085_2020','c085_2020_main_00005').
annex_document_status('contrato_ocs_085_2020',2,'contract_annex_document').
annex_source_unit('doc_ocs_085_2020',2,'page_39',[39],'Proposta Comercial Atualizac4o Tecnoldégica da Plataforma Mainframe IBM Refresh z14 Apresentada ao Cliente: BANCO NACIONAL DE DESENVOLVIMENTO ECONOMICO E SOCIAL - BNDES Pelo Representante de Vendas: Rodrigo Ramos Chagas Cédigo do Cliente: 052700 CNPJ: 33.657.248/0001-89 Endereco: Avenida Republica do Chile, 100. Rio de Janeira/RJ Telefone: (11) 2132 3970 Enderego de E-mail: ramosc@br.ibm.com Data de Emiss§o da Proposta: 04/03/2020 Numero da Proposta: 57-MSYMOU4 Esta Proposta esta condicionada ao aceite, por parte de V.s.as. dos termos e condigdes ora fornecidos, até 21/03/2020 AIBM poderd considerar a mesma rejeitada e, reserva-se 0 direito de recusa-la, dando-a por nao valida, caso a mesma seja devolvida assinada, apds a citada data.').
annex_source_unit('doc_ocs_085_2020',2,'page_40',[40],'IBM BRASIL - Indastria, Maquinas é Servicos Ltda. Avy, Pasteur, 138/146 - Rio de Janeiro - 8 CEP 22296-900 Tel.: (24) 2132-5252 Internet: WWW.IBM.COM.BR CNPI:33.372.251/0001-56 IBM BRASIL - Industria, Maquinas e Servigos Ltda Rodovia $P-101 - Trecho Campinas - Monte Mor, Km9 - Hortalandia - SP CEP 13185-900 Tel. (18)3887-7000 Internet: WWW.1bM COM.BR CNP3: 33.372.251/0062-78 © International Business Machines Corporation 2020 Todos 0s Direitos Reservados. IBM Corporation O contetide desta Proposta destina-se exclusivamente a andlise do BNDES nao sendo permitida a sua divulgacio a qualquer pessoa no envolvida no projeto a que esta se destina ou a terceiros, sema autorizacao prévia da 1BM Brasil - Industria Maquinas e Servicos Ltda. (IBM). Este documento éde propriedade da IBM, nao sendo permitido o uso, cépia ou divulgagéo do todo ou parte do seu conteddo, para quaiquer outro propésito que nao 0 de avaliagdo desta Proposta, sem autorizagdo prévia e por escrito da IBM. Todas as premissas assumidas na elaboragdo desta Proposta sao es- tritamente baseadas em informacGes fornecidas pelo BNDES. Quaisquer alteragGes que venham a ser realizadas no conteddo das infermagdes fornecidas, bern como a emissio / publicagéo de quaisquer documentos que afetem direta ou indiretamente as premissas aqui referidas e defini- das, implicario em revisdo, pela IBM, dos termos e condicdes aqui propostes. Salvo por impasicao legal, a informagao contida nesta Proposta nda deve ser divulgada fora da organizagao do BNDES nao pode ser duplicada, usada ou revelada, no todo ou em parte, para qualquer propésito que nao seja o de avaliacdo da mesma pelo BNDES, ficando entendido que se um contrato for celebrado pela IBM como resultado desta Proposta, O BNDES podera duplicar, usar ou divulgar a informa¢éo conforme disposto no contrato. Esta restricdo nao limita o direlto do BNODES de usar a informagao contida nesta Proposta quando tal informagio tiver sido obtida de outra fonte sem restrigdo. Os precos citados aqui refletem os precos atuais da 1BM a partir da data da cotagdo, para 0 mo- delo/configuragdo aplicdvel. Os Produtos IBM estéo sujeitos a descontinuacgaio mediante aviso sendo certo que alteracdes nas configuragdes dos produtos ou produtos descontinuados podem resultar em alteragGes de pregos. Este documento e todas as informacées aqui contidas so fomecidos NO ESTADO, sem garantia, & nada aqui contida, total ou pa rcialmente, sera considerado como constitui¢so de garantia. As Mé- quinas 1BM esto sujeitas as condigdes do Certificado de Garantia que acompanha a respectiva Maquina. Os Produtos de Programas IBM sao fornecidas sob seus respectivos termos de licenga. AIBM no efetua qualquer declaragaio que seja a respeita do tratamento contabil do BNDES apli- cavel ao presente contrato € suas condigdes de financiamento. A IBM contabiliza a presente de acordo com padrées de contabilidade locais e de acordo com 0s padrdes de contabilidade geral- mente aceitos dos EUA para pro positos de divulgasgo de informacdes em tal pais. Pagina 2 de 46 Proposta Comercial n° 57-MSYMOU4 Confidencial BNDES / IBM a” ~ ‘%®').
annex_source_unit('doc_ocs_085_2020',2,'page_41',[41],'Na IBM, a responsabilidade social é tratada como Cidadania Corporativa, ou seja, a empresa con- duz os seus processos de negocios de forma a produzir um impacto positive na sociedade. A Cida- dania Corporativa 6 para a 1BM um imperativo de negécio e faz parte de suas estratégias e opera- ges. Para isso, alinha os negocios, valores sociais e Interesse dos investidores com impactos am- bientais, sociais e econdmicos. AIBM tema Cidadania Corporativa integrada aos negocios, passando por transparéncia e ética na forma de conduzi-los, praticas de Responsabilidade Social, departamentos qué tratam de segu- ranga e meio ambiente, investimentos macicos em pesquisas para desenvolver produtos e proces- sos para meihorar o meio ambiente, praticas de recursos humanos considerando as necessidades e individualidades dos empregados, politicas de diversidade, processos de Compras com fornece- dores de minorias, relagées com Governo discutindo melhorias na sociedade e relagdes com Insti- tuigdes de ensino ajudando a desenvolver as atuais e as futuras geracdes. Praposta Comercial n° 57-MSYMOU4 Confidencial BNDES /1BM Pagina 3 de 46 Y').
annex_source_unit('doc_ocs_085_2020',2,'page_42',[42],'indice 1 Precos 5 12 Prego Total do Projeto 5 1.2.1 Preco dos Produtos 5 1.2.2 Pregos dos Servicos 6 1.2.3. Encargos Adicionais 6 1.2.4 — Equilibrio 6 13 Programagao de Faturamento 7 1.4 Condigdes de Pagamenta ? 41.4.1 Pagamento 7 1.4.2 Encargos Moratdrios 8 15 Tributes 2] 1.6 Reajuste do Preco dos Servicos 9 17 Encargos por Cancelamento 10 2. Outros Termos e Condigées 21 21 Prazos at 2.2 Enderego de Faturamento dos Produtos e Servigos fan 2.3 Enderego de Entrega dos Produtos e Servicas 12 24 Propriedade e Risco de Perda 12 25 Condic&es Especificas de Software 12 3. Termos Contratuais 17 Anexo 1 - Proposta de SW - Encargos zMLC 19 Anexo 2 - Proposta de SW - Encargos Unicos 38 Proposta Comercial n° 57-MSYMOU4 Gonfidencial BNDES / IBM Pagina 4 de 46 “vo').
annex_source_unit('doc_ocs_085_2020',2,'page_43',[43],'1 Precos 1.2 Prego Total do Projeto PRECO TOTAL ESTIMADO DO PROJETO: R5 18.822.606,04 (Dezoito Mithées, Oitocentos e Vinte e@ Doig Mil, Seiscentos e Seis Reais e Quatro Centavos}. Data-Base do Prego: 01/01/2020. 1.2.1 Prego dos Produtos 1.2.11 Produtos IBM Hardware [BM Tabela 1 - HW O valor total do Hardware IBM acima é de RS 7.746.983,56 (Sete MilhGes, Setecentos e Qua- renta e Seis Mil, Novecentos e Oitentae Trés Reais e Cinquenta e Seis Centavos). O Cliente sera responsavel pela instalagao, a menos que especificado diferente nesta Pro- posta, bem como pelo uso & operacao de Produtos, junto com qualquer resultado obtido. 1.2. Software IBM Encargos zMLC (Monthly License Charges) Q valor total do Software IBM acima é de RS 6.247.282,80 (Seis Mithdes, Duzentos e Qua- renta e Sete Mil, Duzentos e Oftentae Dois Reais e Oitenta Centavos) . Os termos de SW - Encargos 2MLC (Monthly License Charges) mencionado acima estdo des- critos no Anexe 1 - Proposta de SW - Encargos ZMLC desta proposta. SW- Encargos Unicos e Subscrigéo e Suporte (S&S) MLC (WLC) Q valor total do Software IBM acima é de RS 435.201,12 (Quatrocentos e Trinta e Cinco Mil, Duzentos e Um Reais e Doze Centavas). Os termos de Proposta de SW - Encargos Unicos mencionades acima estado descritos no Anexo 2 - Proposta de zSW desta proposta. Proposta Comercial n° 57-MSYMOU4 Confidencial BNDES / IBM Pagina 5 de 46').
annex_source_unit('doc_ocs_085_2020',2,'page_44',[44],'1.2.2 Precos dos Servigos 1.2.2.3 Servicos de Manutencao gute p gé amento ‘SLA na Garantla PROD 1p ae 360 Més Mensal RS 29,252,61 R$ 1.053.093,96 Manutencao + SLA PROD 370 ao 600 Més Mensal RS 43.349,58 RS 1.040.389,92 Pés Garantia SLA na Garantia DR 10 a0 360 Més Mensal RS 1S.891,05, RS 572.077,80 Manutengdo + SLA 370 a0 G00 Més Mensal RG 24 272,79 RS 582.546,96 PésGarantia [| Fn © valor total dos Servicos de Manutengdo acima é de R$ 3.248.108,64 (Trés Milhdes, Duzen- tos e Quarenta e Oito Mil, Centae Oito Reais e Sessenta e Quatro Centavos). 1.2.2.4 Servigos de Telesuporte RS 1.145.029,92 O valor total dos Servicos de Telesuporte acima é de R$ 1.145.029,92 (Um Milhde, Cento e Quarenta e Cinco Mil, Vinte e Nove Reais e Noventa e Dois Centavos). Os Servicos de Manutengao e Telesuporte encontram-se descritos na Proposta Técnica de N@ 57-MSYMOU4, O CLIENTE reconhece que alguns dispositivos (por exemplo, dispositivos de fusdo 1/0 e dispo- sitivos de estado sdlido), tém limitagdes de leitura/escrita ou de desgaste documentados nas especificagdes e/ou restricées do hardware do produto. Quando esses dispositives alcangam as limitagdes de desgaste, eles ndo serdo mais cobertos pelo servigo de manutengdo que a {BM se dispde a prover suporte, manuteng&o, ou reposicgao de pecas defeituosas, inoperantes ou quaisquer outras pecas, exceto quando estes termos especificamente identifiquem o dis- positive pela descrigao e/ou part number e descreva os termos da cobertura de suporte ou manutencdo aplicaveis a ele. 1.2.3. Encargos Adicionais Dependendo do Produto, Service ou circunstancias particulares, poderao ser aplicados encar- gos adicionais, como por exemplo, despesas de viagem. Tais despesas compreendem: despe- sas com alimentagao, hospedagem, tempo de permanéncia na localidade, bem come trans- porte aéreo e terrestre, os quais ser3o reembolsadas pelo Cliente mediante a apresentacao dos respectivos comprovantes & de faturamento complementar, ¢ desde que a viagem tenha sido previamente solicitada & autorizada pelo Cliente. A estes encargos cobrados a titulo de reembolsa de despesas, serdo adicionados todos os tributos incidentes ou que venham a in- cidir sobre tals faturamentos, em conformidade com a legislacao vigente. 1.2.4 Equilibrio ‘As Partes se camprometem a rever o equilibrio contratual sempre que ocorrer um fato ou ato superveniente que resulte na imposiggo de um Gnus excessive para qualquer uma delas, re- fletido nos valores € pregos dos produtos e servicas objeto deste instrumento. Entre outros, considera-se caracterizado o énus excessive quando o valor do Dolar Norte Americano Proposta Comercial n° 57-MSYMOU4 Confidencial BNDES / {BM Pagina 6 de 46').
annex_source_unit('doc_ocs_085_2020',2,'page_45',[45],'acumular uma variacao positiva ou negativa igual ou superior a5 (cinco) pontos percentuais no periodo compreendido entre o dia anterior a emissSo do presente instrumento e o dia imediatamente anterior 4 data do faturamente. A variagao sera calculada de acordo com a taxa média de cambio para a venda, divulgada pelo Sistema de Informacdes do Banco Central do Brasil (SISBACEN), transacado PTAX. Para efeitos de aplicagdo desta disposi¢ao, a Parte que se considerar em desequilibrio contratual devera notificar a outra até o dia imediatamente anterior & emissdo da fatura, apresentando as razdes que justifiquem seu pedido. Apds esta data, a desequilibrio contratual nao mais poderd ser invacado em relagdo a fatura emitida. Fica estabelecido que as Partes terao até 30 {trinta) dias corridos, contados a partir da comu- nicacao formal de uma Parte, para chegarem ao acordo com relago aos pregos dos Produtos e/ou Servigos afetados. Findo 0 prazo acima citado, caso as Partes ndo tenham chegado a um acordo, fica facultado a qualquer das Partes a rescis’o deste instrumento, sendo que neste caso o CLIENTE devera pagar 4 IBM os Produtos entregues ou ja adquiridos pela IBM, 0s Ser- vigos prestados até a data da efetiva rescisao, e eventuais disp€ndios comprovadamente in- corridos pela IBM e que nao possam ser recuperados até a efetivacao da rescisdo. 1.3 Programagdo de Faturamento Hardware 1BM 400% (Cem por cento) Mediante entrega do Hardware Manutencéio 100% (Cem por cento) Mensal a partir da Emisséo do Termo de Recebimento Definitivo Telesuporte 100% (Cem por centa) Mensal a partir da Emissao do Termo de Recebimento Definitive SW - Encargos zMLC (Monthly License Charges) RS 260.303,45 | Mensal — Variavel Medido (24 meses) SW - Encargos Unicos RS 18.133,38 I Fixo mensal (24 meses) L4 Condicées de Pagamento 1.4.1 Pagamento © pagamento dos encargos sera devido contra apresentacéo da Nota Fiscal Fatura (NFF) ou Fatura ao Cliente, conforme especificada no respectivo documento, sendo certo, no entanto, que $6 haverd incidéncia de encargos moratdrios, caso o referido pagamento nao seja efeti- vado dentro dos prazos previstos no item Encargos Moratorios, abaixo. Todas os pagamentos sero feitos nos bancos autorizados ou & pessoa a quem a IBM conferir procuragdo especifica. O Cliente e a IBM decidem, nos termos do artigo 375 da Lei no 10.406/02 (Codigo Civil) excluir para todos os fins de direito o institute da compensacao. Nao poder&o, assim, ser compensa- dos valores devidos pelo Cliente e decorrentes do presente instrumento com outros devidos Proposta Comercia! n° 57-MSYMOU4 Confidencial BNDES / IBM Pagina 7 de 46').
annex_source_unit('doc_ocs_085_2020',2,'page_46',[46],'pela IBM ao Cliente, assim como aqueles decorrentes de outro(s) contrata(s) celebrado(s) en- tre as partes. 4.4.2. Encargos Moratérios Os encargos moratérios, para os casos de encargos mensais, passardo a incidir a partir do primeiro dia do més seguinte em que o servigo foi prestado ou 30 (trinta) dias, contados da data de emisso da NEFF ou Fatura, inclusive, o que ocorrer por ultimo. Para outros encargos {de carater nao continuo), os encargos moratérios passarao a incidir 30 (trinta} dias, contados da data de emissdo da NFF ou Fatura, inclusive. Ondo pagamento de quaisquer valores devidos pelo Cliente nos periodos acima mencionados implicara na incidéncia dos seguintes encargos moratérios, até a data do efetivo pagamento: » Correcio Monetaria com base na evolucda do IGP-M (FGV), mais juros de mora de 1% (um por cento) ao més, ambos calculados "pro rata die"; e Multa moratoria de 2% {dois por cento) sobre o saldo devedor em atraso. Caso 0 |GP-M (FGY) seja extinto, venha a se tornar inaplicavel em virtude de disposi- cao legal ou, por qualquer outro motivo seja imposstvel a sua utilizagao, as Partes concordam na utilizagio do Indice de Precos ao Consumidor da Fundagao Instituto de Pesquisas Econdmicas (IPC-FIPE). Os encargos moratérios constarao do documento de cobranca e deverao ser pagos através desse documento enquanto a fatura permanecer em cobranca bancaria. Poderéio participar das atividades de execugdo do objeto da presente Proposta as seguintes filiais 1BM: Av. Gov. José Matcher, 815 SBLI- SL 11 Belem 33,372251/0103-20 | A ee ivconter-Nazare | PA | 66055-260 ) 15,000.923-0 Belo Hori- Av: Alvares Cabral ,1741 22 andar - 33.372.251, - , a ore 372,251/0028-76 santo Agostinho MG} 30017-001 | 620.020.210.093 Brasilia gaa72251join0-3g | SCN Quadra04 bloco"B’ne100 terre) pe | ayra.a09 733.382.200.284 ''A® sala 701 - 102 Curitiba 33,372.251/0080-50 | AY Marechal Deodoro, 717-208 Ander | ba) gopz0.320 | 1012, 722.814 - Centro Flarianopotis 33.372.251/0123-24 Rua Adalfo Melo, 35 sala 101/102 Cen sc 8015-090 250.166 526 tro Fortaleza 33.372.251/0066-00 Av, Santos Dumont, 1789 2° andar Al- deota CE 0150-160 : 06,100.082-5 Hortolandia 33.372.251/0062-78 Rodovia SP - 101 Trecho Campinas - Mante Mor - Km 69 SP 13185-900 748.000.503 112 Manaus 33,372,251/0093-74 Av. Constantino Nery, 4165 Ed.:Empire Center. Lj204- Chapada am | 69050-002 04106820-3 Porto Alegre 33.372.251/0069-44 Rua Washington Luiz, 820 - Seandar - salas 402 ¢ 403 - Centro RS} 9010-460 960372741 Proposta Comercial n* 57-MSYMOU4 Confidencial BNDES / IBM Pagina 8 de 46 -').
annex_source_unit('doc_ocs_085_2020',2,'page_47',[47],'Cais de Apolo, 222 - 130. e 142andar - av Recife 33.372.251/0085-64 @airro: Recife PE 50030-230 | 181.001.0011: 4 | Rio de Janeiro 33,372,251/0128-39 Av. Pasteur, 138/146 - Urca RI 22290-903 81.213.534 Av. Tancredo Neves, 450 — Sata 3201 - 41.820- i ui 1.124.085, | Salvador _| 33,372.251/0072-40 Bairro: Caminho das Arvores | BA 901 00. 24.08) Sdo Paula | 33.372.251/0126-77 | Aua Tutéla, £157 SP 4007-900 102.631.940.110 '' Av.Nossa Senhora da Penha, 1255 Sala Vitoria 33.372.251/0140-25 | 101/102 - Santa Lucia | | 29055 131 08126052-0 _ 1.5 Tributos 16 Os pregos dos Servi¢os efou Pradutos, objeto desta Proposta, incluem todos os tributos incidentes na data base, 05 quais sao de responsabilidade da IBM. Fica, entretanto, expressamente acordado entre a IBMeo Cliente que, caso ocorra alteragao quanto aaliquota e/ou quanto & forma de calculo e/ou quanto & base de calculo e/ou quanto a forma de recalhimento, e/ou quanto @ tributacdo dos itens que integram o custo dos Servicos/ Produtos, efou quanto a qualquer outro aspecto legal qu decorrente de decisdo judicial relativos aos tributos incidentes na data base, assim como caso ocorra a criagSo e incidéncia de novo tribute sobre a operacao, os pregos contratados sero alterados de forma a refletir a diminuiggo ou o aumento efetivamente ocorrido. Da mesma forma, caso ocorra alteragéo do originalmente previsto quanto aos locais de origem/destino dos Produtos e/ou aos locais de prestagdo dos Servicos, e/ou a alteragao da forma de comercializagao dos Produtos e/ou Servicos, e/ou, ainda, a alteragao da classificagao tributdria dos Servigos, os pregas contratados serio alterados de forma a refletir o aumento ou a diminuigdo efetiva da aliquota de tributos cabiveis, Nos contratos de servigos ndo devera ser deduzido do valor & pagar junto & IBM qualquer retencdo efetuada em cumprimento de norma municipal que esteja em desacordo com a Lei Complementar Federal 116/03 ou norma posterior que altere as regras de retencio que devem ser observadas pelos Municipios na edigao de regras de retengao de ISS. Reajuste do Prego dos Servigos O Contrato a ser firrmado podera ser reajustado pelo {ndice de Custo da Tecnologia da informagio - ICTI, divulgado pelo Instituto de Pesquisa Econémica Aplicada - IPEA, ou outro indice que vier a substituito, para fins de reajuste anual dos precos, como forma de compensagao dos efeitos das variacdes dos custos, decorridos 12 (doze) meses a contar da data da apresentagao da proposta, de acorde com a Lei n®? 10.192, de 14 de fevereiro de 2001. Extinco dos indices: Caso um ou ambos os indices que integram o [ndice composto, sejam extintos, venham a se tornar inaplicdveis em virtude de disposigao legal ou, por qualquer outro motivo, seja impossivel a sua utilizagdo, as Partes concordam na utilizagéo de indice de reconhecida idoneidade e abrangéncia nacional, que reflita de maneira mais acurada a perda do poder aquisitivo da moeda, dentre os legalmente aplicaveis. Proposta Comercial n? 87-MS¥MOU4 Confidencial BNDES / 15M Pagina 9 de 46').
annex_source_unit('doc_ocs_085_2020',2,'page_48',[48],'1.7 Encargos por Cancelamento Para Servicos de Manutencdo com pagamento Mensal No caso dos Servigos de Manutencao o Cliente poder rescindir os Servicos para um ou mais produtos cobertos por este documento, com aviso prévio e por escrito de 30 (trinta) dias, sem énus, depois dele(s} ter(em) estado sob cobertura deste documento ou de outro Contrato de Servigos 1BM equivalente por pelo menos 12 {doze) meses. Ocorrendo a rescisdéo em menos de 12 (doze) meses, o Cliente concorda em pagar um encargo por cancelamento correspondente a 3 (trés) vezes o Preco Mensal de Servicos de Manutengao em vigor correspondente aos) produtos(s) em quest%o constante(s) na relagdo de produtos. Tal encargo devera ser pago dentro de 30 (trinta) dias corridos da data de emissdo da fatura. © Cliente n3o incorrera neste encargo por cancelamento caso venha, de fato, tirar ojs} produto(s) de uso pradutivo dentro da sua Empresa, A IBM podera rescindir 0 Servico de Manutengao para um produto com aviso prévio e por escrito de 30 {trinta) dias, desde que o praduto tenha estado sob cobertura deste documento por pelo menos 12 (doze) meses. Para Servicos de Telesuporte com pagamento Mensal Qualquer das Partes poderd rescindir imotivadamente os Servicos de Suporte Remoto a SW sob Descritivo apés a 122 (décimo - segundo) més de vigéncia, desde que comunique a sua decisdo de rescindir, por escrito a outra parte, com pelo menos um més de antecedéncia; Se o Cliente decidir cancelar os Servicos de Suporte Remoto a SW antes do término de 12 (doze) meses, deverd pagar IBM: 1) 0 valor dos servicos prestados até a efetiva rescisdo; 2) multa de 25% (vinte e cinco por cento) da diferenca entre o valor dos encargos relativos aos Servigos de Suporte Remota a SW menos os encargos efetivamente pagos / recebidos até a solicitagéo do cancelamento. Proposta Comercial n? 57-MSYMOU4 Confidencial BNDES / IBM Pagina 10 de 46 ww').
annex_source_unit('doc_ocs_085_2020',2,'page_49',[49],'2 Outros Termos e Condicées 2.1 Prazos Data de Entrega dos Produtos solicitado pele Cliente: Imediatamente apds assinatura do contrata/erissao da ordem de compra, mediante disponibilidade do(s) equipamento(s). Prazo Estimado de Entrega da IBM: 24/03/2020. AIBM envidard esforcos para atender os prazos solicitados pelo Cliente para a entrega dos Produtos contratados e mantera o Cliente atualizado com relacdo a previsdo de entrega. Prazo de Garantia do Hardware IBM: Conforme descrito na Propaosta Técnica n® 57- MSYMOU4, Data de Inicio da Garantia © periodo de garantia tem inicio: (a) para uma Maquina especificada como de Configuracao pelo Cliente (CSU), no segundo dia Util apds a entrega; (b) para uma Maquina nao especificada como CSU, na data que se verificar primeiro entre o dia util apds a IBM concluir o procedimento de instalagio padrdo e (li) 45 dias apés o envio por parte da IBM. Algumas ofertas de servicos e produtos IBM associados a “Data de Instalagao” de uma Maquina seréo faturados e o seu periodo de vigéncia tera inicio na data de inicio da garantia da Maquina, conforme especificado acima. Prazo de licenclamento do Software: 24 (Vinte e Quatro) meses. Prazo de Servigos de Manutencao: 60 (Sessenta) meses, conforme descrito na Proposta Técnica n? 57-MSYMOU4, Data de Inicio dos Servigos de Manutengao: Conforme descrito na Proposta Técnica n° 57- MSYMOU4. Prazo dos Servicos de Telesuporte: 24 (Vinte e Quatro) meses contados da Data de Inicio dos Servigos de Telesuporte. Data estimada de Inicio do Servico de Telesuporte: Conforme descrito na Proposta Técnica n? 57-MSYMOU4. 2.2 Endereco de Faturamento dos Produtos e Servicos Cédigo do cliente: 052700 CNPJ: 33.657.248/0001-89 Razdo Social: Banco Nacional de Desenvolvimento Econémico e Social Endereso: Avenida Republica do Chile, 100. Rio de Janeiro/RI. Proposta Comercial n? $7-MSYMOU4 Confidencial BNDES / 1BM Pagina 11 de 46 eo”').
annex_source_unit('doc_ocs_085_2020',2,'page_50',[50],'2.3 Endereco de Entrega dos Produtos e Servicos Cédigo do cliente: 052700 CNPJ: 33.657.248/0001-89 Raz&o Social: Banco Nacional de Desenvolvimento Econémico e Social Endereco: Avenida Republica do Chile, 100. Rio de Janeiro/RI. 2.4 Propriedade e Risco de Perda A propriedade de cada Maquina serd transferida da IBM ao CLIENTE ou, se o CLIENTE preferir, seu arrendador, apds o pagamento de todos os valores devidos. Com relacdo a um dispositivo, conversao ou atualizagao das maquinas, a propriedade da(s) nova(s) pega(s) sera transferida ao CLIENTE quando a IBM tiver recebido todos os valores devidos. O CLIENTE declara-se ciente de que as pecas removidas deverdo ser devolvidas a IBM para descarte adequado, cabendo ao CLIENTE a emissao do documento fiscal de traénsito das referidas pecas. Para cada Maquina, a IBM assume 0 risco de perda ou dano até o momento em que a IBM a entrega a transportadora por ela designada para envio ao Cliente ou ao local designado pelo Cliente. A partir da entrega a transportacora, 0 Cliente assume este risco. Cada Maquina sera abjeto de seguro contratado e pago pela IBM, tendo como beneficiario o Cliente, com cobertura até que a Maquina seja entregue ao Cliente ou no local por ele designado. Para qualquer hipétese de perda ou dano, o Cliente devera i) notificar a BM, por escrito, sobre a perda ou dano no prazo de 10 (dez) dias Uiteis contados da data da entrega, e ii) seguir o procedimento de reclamagdo aplicavel. 2.5 Condig6es Especificas de Software 2.5.1. PROGRAMAS SOB LICENCA PARA OS QUAIS ESTA DISPONIVEL O LICENCIAMENTO DE NOVAS VERSOES DO PROGRAMA A aquisicaéo de Licenciamento de Novos Releases (S&5} pelo Cliente, incluidos os servicos técnicos em garantia é regida pelas seguintes disposicdes. O S&S inclui: 1. subscrigfo, como atualizacées de Programa, aprimoramentos, servico preventiva ou novas vers6es/releases; 2. assisténcia técnica via telefone e, se disponivel, por acesso eletrdnico, para consultas envolvendo perguntas relacionadas a defeitos de cddigo; e 3. resposta a regulamentagdo, como informaggo sobre ou mudangas exigidas por érgaos governamentais. O S&S é fornecido apenas para aqueles Programas Elegiveis instalados dentro da Empresa do Cliente ("Empresa" do Cliente é qualquer entidade legal que controle, ou seja, controlada pelo Cliente com mais de 50 por cento de participagdo)} A lista de Programas sob Licenga para os quais estdo disponiveis novas versGes pode ser encontrada em http://www-1.ibm.com/servers/eserver/iseries/sftsol/subscript2.htm ou pode ser obtida do representante de vendas IBM. 1. Para Programas operando na plataforma zSeries ($/390) ou equivalente: Proposta Comercial n° 57-MSYMOU4 Confidencial BNDES / IBM Pagina 12 de 46 Va').
annex_source_unit('doc_ocs_085_2020',2,'page_51',[51],'{a} Programas Elegiveis: Programas sob Licenca para os quais estd disponivel o S&S sao listados em www-1.ibm.com/servers/eserver/zseries/library/swpriceinfo/ . Clique em Exhibits: Subscription and Support. (b) Periodo de Licenciamento de Novos Releases: Um ano. Quando o Cliente efetuar o pedido de S&S junto com um Programa, o Periodo de Licenciamento de Navos Releases inicial comeca na data em que a IBM disponibiliza o Programa para o Cliente. Se o Cliente rescindir o S&S, a IBM no efetuard qualquer crédito relativo & parte ndo utilizada de um Periodo de Licenciamento de Novos Releases. {c) Renovago: A IBM renovara automaticamente um S&S que esteja expirando, de acordo com os termos do presente e encargos em vigor naquela data, a menos que o Cliente solicite a rescisdo do 5&5 por escrito antes de acabar um Periodo de Licenciamento de Novos Releases. Periodos de Licenciamento de Novos Releases subsequentes comecam no dia seguinte ao fim do Periado de Licenciamenta de Novos Releases anterior. (d) Ajuste de Aniversério: Quando o Cliente adquire S&S inicialmente, ou 0 retoma, ou no caso de renova¢Ges feitas antes do fim do Perfodo de Licenciamento de Novos Releases entao vigente, 0 Cliente pode solicitar que a durac&o do Periodo de Licenciamento de Novos Releases seja ajustada para terminar em um més da escolha do Cliente. Se o Cliente ndo escolher uma data, a IBM lhe informard a data de término. O Encargo de Licenciamento de Novos Releases sera calculado proporcionalmente, conforme aplicavel. {e) Subscrigdo e Suporte em garantia: Para a parte inalterada de um Programa, e na medida em que os problemas possam ser recriados no Ambiente Especificado de Operacéo, Subscricdo e Suporte em garantla incluem: {i) Corregées de codigo: cédigo para corrigir desvios substanciais das EspecificagSes entao aplicdveis do Programa que tenham sido relatados; (i) Corregdes: Corregdes de Codigo, restric¢ées ou resolucdo existentes para problemas relatados; (ii) Atualizagdes de Programa: distribuicdo periédica de conjuntos de Corregdes de Cddigo, Correcdes, aprimoramentos funcionais (inclusive modificagdes para cumprir exig&ncias governamentais ) e novas versdes e releases do Programa e da documentacao. {iv) Assisténcia Técnica: assisténcia remota por telefone, carreio, fac-simile (fax) ou e-mail para abordar suspeitas de defeitos de Programa. O centro de suporte da IBM oferece assisténcia técnica no pais do Cliente. Detalhes, incluindo horarios de operacdo, sdo especificados no Manual de Referéncia de Suporte de Software, em techsupport.services.ibm.com/guides/handbook.htm| {f) Encargo de Retomada: Igual ao valor total de todos os Encargos de Licenciamento de Novos Releases que o Cliente teria pago durante o intervalo da interrupgao {i) se o Cliente nao tivesse recusado S&S no momento em que adquiriu a licenga de um Programa para 0 qual o Cliente agora deseja contratar S&S; ou (li) se o Cliente quiser retomar S&S que ele tenha rescindido anteriormente. Um Periodo de Licenciamento de Novos Releases nesse caso tem inicio na data em que a IBM aceitar o pedico do Cliente. (g) Ampliagdo de Licenciamento de Novos Releases: Se o Cliente ampliar S&S devido a um aumento do nivel de uso de uma ficenga, qualquer aumento do Encargo de Licenciamento de Novas Releases sera calculado proporcionalmente até o préximo aniversario. (h) Alteragdes dos Encargos de Licenciamento de Novos Releases: A IBM podera aumentar os Encargos de Licenciamento de Novos Releases a qualquer momento. Um aumento se aplica a Proposta Comercial n° 57-MSYMOU4 Confidencial BNDES /15M Pagina 13 de 46 Ve').
annex_source_unit('doc_ocs_085_2020',2,'page_52',[52],'encargos devidos a partir da data de vigéncia especificada pela IBM, inclusive. O Cliente recebe o beneficio de uma reducdo nos Encargos de Licenciamento de Novos Releases para valores que venham a ser devidos a partir da data de vigéncia da reducdo, inclusive. 2. Para Programas operando em plataforma distribuidas (iSeries, pSeries, xSeries, RSS, outros): (a) Programas Elegiveis: Programas sob Licenga para os quais existe Licenciamento de Novos Releases disponivel so listados em www-1.ibm.com/services/sl/swm/ no caso de Solucdes de Loja de Varejo (RSS), e em www-1.ibm.com/servers/eserver/iseries/sftsol/subscript2.htm para todos os demais Programas. A lista pode ser obtida também junto ao representante de marketing IBM ou Parceiro Comercial IBM do Cliente. (b) Periodo Inicial de Licenciamento de Novos Releases: O Cliente precisa escolher entre o perioda de um ano, caso em que 0 encargo jd pode estar incluido no custo do Programa, ou de trés anos de Licenclamento de Novos Releases mediante um encargo adicional. A selecdo é feita no momento em que o Cliente efetuar 0 pedido do Programa. O Perfode Inicial de Licenciamento de Novos Releases comeca na data em que a IBM disponibiliza o Programa para o Cliente. Se o Programa fizer parte de uma oferta agrupada de iSeries, a durac¢do do Periodo Iniclal de Licenciamento de Novos Releases sera ajustada para que sua expiragao coincida com a dos demais Programas do grupo. Nesse caso, 0 Perioda Inicial de Licenciamento de Novos Releases poderd ser menor que um ano, {c} Periodas Subseqiientes de Licenciamento de Novos Releases (de acordo com esse Presente)}: Um ou trés anos, 4 escolha do Cliente. No caso de iSeries e pSeries, se o Cliente rescindir S&S a IBM nao efetuard qualquer crédito relativo a parte ndo-utilizada de um Periodo de Licenciamento de Novos Releases. (d) Renovagio (de acordo com esse Presente): E responsabilidade do Cliente renovar 5&5 ao fim de cada Periodo de Licenciamento de Novos Releases. A IBM renovaré S&S que estiver expirando de acordo com os termos do Presente e encargos vigente naquela data, se ela receber a solicitagao de renovacdo do Cliente (p.ex., carta-pedido, ordem de compra) no maximo até a data de expiracdo. Periodas de Licenciamento de Novos Releases subsequentes comegam no dia seguinte ao fim do Perfodo de Licenciamento de Novos Releases anterior. (e) Licenciamenta de Novos Releases: (i) AIBM disponibiliza para o Cliente a versao, release ou atualizagao mais recente comercialmente disponivel dos Programas para os quais o Cliente adquire 5&S de acordo com esse Presente, sempre que algum se tornar disponivel. Para Programas pSeries sob esse Presente o Cliente podera obter migragées para qualquer versdo, release ou atualizagdo corrente comercialmente disponivel. (ii) A IBM oferece assisténcia para o Cliente em suas 1) perguntas rotineiras, de curta duracdo, relacionadas ao uso {como fazer) e instalac&o; e 2) perguntas relacionadas ao codigo. {iii} AIBM oferece assisténcia via telefone e, se disponivel, acesso eletrénico, apenas parao pessoal de suporte técnico de Sistemas de Informacao do Cliente, durante o hordrio norma! de expediente (horério comercial publicado pela IBM) do centro de suporte IBM que atende o Cliente. Essa assisténcia nao esta disponivel para os usudrios finais do Cliente. A IBM oferece assisténcia para problemas de Severidade 1 todos os dias do ano, 24 horas por dia. Para obter mais detalhes consulte o Gula de Suporte de Software da IBM, que pode ser encontrado em techsupport.services.ibm.com/guides/handbook.html. Proposta Comerciat n° 57-MSYMOU4 Confidencial BNDES / IBM Pagina 14 de 46').
annex_source_unit('doc_ocs_085_2020',2,'page_53',[53],'bara {iv) Em alguns casos a IBM pode solicitar permisso do Cliente para acessar o sistema dele e assim ajud-lo a isolar a causa de um problema de software. (v) S&S nao inclui assisténcia para 1) projeto e desenvolvimento de aplicativos; 2) uso dos Programas pelo Cliente em ambiente diferente de seu ambiente especificado de operagda; ou falhas causadas por produtos pelos quais a IBM nao é responsavel de acordo com esse Presente. (f) Encargo de Licenciamento de Novos Releases Apos a Licenga: O encargo para retomar 5&5 no caso do Cliente (i) no ter renovado o suporte antes do fim do Periodo de Suporte entdo vigente ; au (ii) ter reseindido o Licenciamento de Novos Releases. Um Periodo de Licenciamento de Novos Releases para retomar SWM S&S comeca na data em que as partes celebram um novo presente. (g) Transferéncia de Licenciamento de Novos Releases I8M em Maquinas iSeries e pSeries: Além do disposto abaixo na SecHo 3. Condicées de Transferéncia de Licenciamento de Novos Releases, S&S para Programas operando em maquinas iSeries ou pSeries (i) se aplica a uma maquina designada (tipo, modelo e numero de série}; & (ii) sé pode ser transferido para outra maquina que esteja licenciada para o mesmo sistema operacional em um nivel de release igual ou mais recente. (h) AlteragSes dos Encargos de Licenciamento de Novos Releases: A IBM poder4 aumentar os Encargos de Licenclamento de Novos Releases sem notificagdc. Um aumento nao seré aplicdvel ao Cliente se a IBM receber o pedido de $&S do Cliente antes da data de antincio do aumento e se até trés meses depois da IBM receber o pedido do Cliente ela disponibilizar S&S para o Cliente. 0 Cliente recebe o beneficio de uma redugdo nos Encargos de Licenciamento de Novos Releases para valores que venham a ser devidos a partir da data de vigéncia da redu¢do, inclusive. 3. Licenciamento de Novos Releases 1, O encargo de S&S durante cada Periodo de Licenciamento de Novos Releases, denominado Encargo de Licenciamento de Novos Releases, é faturaco antecipadamente. 2. O Encargo de Licenciamento de Novos Releases pode variar, dependendo por exemplo da maquina (tipo/modelo), do Programa ou do grupo de Programas. 3. Os valores se tornam devidos e devern ser pagas quando do recebimento da fatura. O Cliente concorda em pagar correspondentemente, inclusive quaisquer encargos moratérios. 4. Se alguma autoridade exigir o pagamento de taxa, Imposto, gravame au encargo, excluindo os pagamentos com base nos rendimentos Ifquidos da IBM, sobre S&S que a IBM fornecer de acordo com esse Contrato, o Cliante concorda em pagar aquele valor conforme especificaco na fatura, ou entdo apresentar documentos comprovando isen¢ao, 4. Transferéncia O Cliente pode transferir S&S apenas para um local dentro de sua Empresa e localizado no Brasil. 5 Responsabilidade do Cliente Praposta Comercra! n° 57-MSYMOU4 Confidencial BNDES / IBM Pagina 15 de 46 ay').
annex_source_unit('doc_ocs_085_2020',2,'page_54',[54],'O Cliente concorda que quando ele adquire S&S para um Programa: 1. ele ir4 adquirir S&S no mesmo nivel de autorizac3o de uso que tem o Programa para 0 qual ele esta adquirindo S&S, bem como para todas as cdpias do Programa usadas naquele mesmo local. {sso inctui Programas que o Cliente ja tenha adquirido, e os que ele possa adquirir depois; 2. O Cliente concarda que ele é responsavel pelos resultados obtidos ao usar S&S; 3. O Cliente é responsavel por proteger adequadamente seu sistema e todos os dadas nele contidos sempre que a IBM efetuar acesso remoto autorizado pelo Cliente para ajuda-lo a isolar a causa de um problema de software; 4. ele deve conceder a IBM acesso suficiente, livre e seguro as suas instalagdes para que a IBM possa cumprir suas obrigagdes; 5. ter equipamento au programas especificados instalados em sua localidade, se S&S for fornecido através de uma ligagdo de telecomunicagées. 6. Garantia de Licenciamento de Novos Releases A IBM garante que o S&S sera fornecido usando cuidado e capacitagdo, e de acardo com sua descrigo atualizada. AS garantias ser&o anuladas no caso de mau uso, acidente, modificacéo, ambiente fisico ou operacional inadequado, operagdo em ambiente diferente do ambiente especificado de operacao au falha causada por um produto pelo qual a IBM nao seja responsavel. A|BM nado garante fornecimento ininterrupte ou livre de erros de S&S. ESTAS GARANTIAS SAO AS UNICAS GARANTIAS DO CLIENTE, E SUBSTITUEM TODAS AS DEMAIS GARANTIAS OU CONDICGES, EXPRESSAS OU IMPLICITAS, INCLUSIVE, MAS NAO SE LIMITANDO A, AS GARANTIAS OU CONDICOES IMPLICITAS DE COMERCIABILIDADE E DE ADEQUACAO A UMA FINALIDADE ESPECIFICA. Proposta Comercial n° 57-MSYMOU4 Confidencial BNDES / IBM Pagina 16 de 46 vy aa').
annex_source_unit('doc_ocs_085_2020',2,'page_55',[55],'Termos Contratuais Mediante a assinatura do presente Instrumento, o Cliente declara ter conhecimento dos termos e condicées do Contrato de Relacionamento com o Cliente, doravante denominado "Contrato", aceitando que o mesmo faca parte integrante do presente Instrumento como se nele estivesse transcrito. O Contrato se encontra registrado no sistema e-Sign sob o n. QP20190729222041, na sua versdo n. Z126-6548-BR-904-2019, que esta disponivel para consulta no endereco da Internet: https://www.ibm.com/easytools/runtime/prod/public/esign/Customer/download.wss?doci d=63554&file=CRA_ LEGAL+BR 2126-6548-09-04-2019-br-pt-br.pdf, 3.1 O Adendo de Processamento de Dados da IBM (“DPA”), que pode ser acessado em https://www.ibm com/support/customer/csol/terms/?ref=Z126-7870-02-03-2019-z22-pt-br, e 0 Apéndice do DPA, aplicam-se e suplementam o Contrato, se a medida em que a Regulamentagdo Geral de Protegdo de Dados da Unido Europeia (EU/2016/679) se aplica ao Conteudo. O Apéndice do DPA aplicdvel ao Servico pode ser encontrado em: https://www- 355.ibm.com/technologyconnect/gdpr/index.xhtml?aliasid=Gdpr 3.2 Protegdo de Dados - O Anexo de Processamento ce Dados (DPA em inglés) que pode ser visualizado em http://ibm.com/dpa e seu Suplemento https://www.ibm.com/mysupport/s/article/support-privacy, aplicam-se e modificam o contrato anteriormente referenciado no caso e a medida em que o Reguiamento Geral de Protegao de Dados UE 2016/679 (GDPR) seja aplicdvel aos Dados Pessoais do Cliente, conforme descrito no DPA. 3.3 O Adendo de Processamento de Dados da IBM (“DPA”), que pode ser acessado em http://www.ibm.com/dpa, e o Apéndice do DPA, aplicam-se e suplementam o Contrato, se a medida em que a Regulamentacao Geral de Protegéo de Dados da Unido Europeia (EU/2016/679) se aplica ao Contetido. O Apéndice do DPA aplicdvel ao Servico pode ser encontrado em http://www.ibm.com/mysupport/s/article/support-privacy Todas as relac¢ées referentes ao objeto deste Instrumento, serdo regidas unica e exclusivamente pelos seus termos e condicdes, Toda e qualquer Pedido ou Ordem de Compra ("Orden"), ou documento equivalente, emitido pelo Cliente, deveré mencionar, explicitamente, o numero deste Instrumento e a emissdo dentro da validade do mesmo, sem © que a Ordem ndo sera aceita pela IBM. Em caso de conflito, os termos e condigées deste Instrumento prevalecer4o sobre a Ordem. Quaisquer condicdes eventualmente existentes na referida Ordem que aqui nao tenham respaldo serdo consideradas sem efeito e nutas de pleno direito, ndo gerando quaisquer obrigagées entre as Partes. Quaisquer sugestées de alteragdo dos termos e condicées deste Instrumento deverdo ser apresentadas pelo Cliente através de contraproposta formal 4 IBM, antes da assinatura deste documento. A cantraproposta devera ser negociada pelas Partes para e produzir qualquer efeito. Todas as Ordens enviados pelo Cliente a IBM antes da apreciacao da contraproposta serdo regidas pelos termos e condi¢des apresentados neste Instrumento. Esta Proposta, seus respectivos Anexos, Contratos e/ou Formularios referenciados na Clausula TERMOS CONTRATUAIS acima, e recebidos pelo Cliente, constituem o acordo completo relativo a esta Proposta e substituem qualquer comunicago prévia, verbal ou escrita, relativa ao objeto aqui especificado. A assinatura pelas Partes, desta Proposta, representa a plena e total aceita¢o dos termos e condigées constantes dos citades documentos. Proposta Comercial n° §7-MSYMOU4 Confidenciat BNDES /1BM Pagina 17 de 46').
annex_source_unit('doc_ocs_085_2020',2,'page_56',[56],'E, por estarem assim justas e contratadas, as Partes, através de seus representantes legais abaixo assinados, assinam o presente Instrumento em 2 (duas) vias, na presenga das testemunhas abaixo firmadas. de de De Acordo: Bance Nacional de Desenvolvimento Econémico Social - BNDES Por. Representante Legal Nome (legivel): CPF; TESTEMUNHAS: Won En DER Tre De Acordo: {BM Brasil — Industria, Maquinas e Servigos LTDA. Por puatane Bud, cast Coa Rapresentante Legal Nome (legivel): awndaya Raver a OF ORB BYE 967-3] Assinatura Nome (legivel): MARHS YI PERK EIB CPEOAE "FI2199 ~ 79 Assinatura Nome (legivel): CPF: Proposta Comercial n° 57-MSYMOU4 Confidencial BNDES / IBM , Pagina 18 de 46 Ge').
annex_source_unit('doc_ocs_085_2020',2,'page_57',[57],'Anexo 1 - Proposta de SW - Encargos zMLC Proposta de Programas IBM Data Prog/ Disp. sobtteensa/ | ye icsy | atde Eneargas Referéncia Part Number Unitdrlos (RS) Totais (RS) (**) 5650Z0S 2/08 1 NC NC 01/01/2020 2/05 V2 _$017291 DFSMS : NC NC - dsshsm _AAC30073 - 1 3.209,34 3.209,31 - _AAC30074 - 1a 84,3 1.180,20 - _AAC30075 - B 843 1.095,90 - _AAC30076 - 35 843 1.264,50 : _AAC30077 - 42 71,62 3.008,04 - _AAC30078 - 58 80,1 4.645,80 . 8017294 hina - NC NC . _ANDP0082 - L 1.109,16 1.109,16 : _01728T im ~ ve - NC NC - _AAAO0073 - L 13,383,78 13,389,78 : _Aaao0074 : 4“ 1.471,80 20.605,20 : _AKAQDO7S - a 1.471,80 19.133,40 - _AAA00076 : 15 1.471,80 22.077,00 ; __-AKAQ0077 : a2 1.197,71 50.303,82 : _Aaaooo78 : 58 1.189,25 68.976,50 - 501729¢ ws ve : NC NC : _AABZ20082 - 1 527,15 527,15 : _Aa820083 : 4 59,04 828,56 : _AABz0084 : 13 59,04 767,52 - __AABZ0085 - 15 59,04 885,6 7 _AAB70086 : 42 50,56 2.123,52 - _AABz0087 : 58 50,56 2.932,48 : 2/08 V2 _SOL729F Security : NC NC - Server _AACHOOB2 - 1 792,83 792,83 - _ARCHOOB3 : 14 101,21 1.416,04 : _AAcHO084 : B Lo1,24 1.315,73 - __AACHOOBS : 15 101,21 1.518,15 - _AACHOO86 : 2 84,3 3.540,60 : _ANCHOO87 - 58 84,3 4.889,40 : Praposta Comercial n° 57-MSYMQU4 Confidencial BNDES / IBM Pagina 19 de 46').
annex_source_unit('doc_ocs_085_2020',2,'page_58',[58],'_s017290 Os 2 : NC NC - _AACDO073 - 1 1.158,12 1,158,12 . _AAcD0074 M4 29,16 408,24 . "_AACDIOO7S ; 3 29.16 379,08 - _AACDOO76 - 15 23.16 4374 - ~_AACDOOTT : a 29,16 1.224,72 - __AACDON7S: - 58 29,16 1.691,28 - Total SWO - - - 236,833,93 - 5635103 prreresa 1 NC NC 01/01/2020 DITTOVESA 5001819 renee - NC NC - FUN __AAAKUODS - 1 4,707,614 4.707,61 - Total SWO - - - 4.707,61 - Enterprise 5655EC6 COBOL for L NC NC 01/01/2020 2/08 VE 1M _SOL7RBR cuerorse - NC NC - 2/08 —_AAABII27, - 1 2.840,42 2.840,42 - __AAABO123, - 4 116,92 1.63688 - __AAABO129 - 13 229,72 2.986,36 - __AAABO130. - 1s 363,35, 5.450,25, - _AAABOL31 : a2 58,48 2.456,16 - _AAABOL32 - 58 58,48 3.391,84 : Total SWO - - - 18.761,91 - Totals (R8) - : 260.303,45, : *BNDES tem 30 dias para a instalagéo da maquina nove a partir da dato de assinatura. Caso contrério, 0 % de 6% sera aplicado em seus pregos unitarios. Proposta de SW - Encargos zMLC (Monthly License Charges) A18M, em resposta a sua solicitacdo, apresenta a presente proposta para o fornecimento de licengas de uso de software dos programas listados neste documento ("Programas"), segundo os termos a seguir expostos que deverdo pautar a emissdo do contrato pelo Cliente. Os Programas esto grotegides por direitos autorais, razéo pela qual sao licenciados e néo vendidos. A propriedade nio é, assim, transferida ao Cliente, sendo que os encargos cobrados referem-se ao direito de uso dos softwares. Os programas somente podem ser usados na(s) maquina(s) para a(s) quallis) o Cliente obteve a(s) licenga(s) @, portanto, fica o Cliente declara estar ciente de que ndo pode sublicenciar, ceder ou transferir a(s) mesma(s), copiar e distribuir a terceiros, reverter a montagem ou a compilacdo ou, de qualquer forma, traduzir os Programas. Proposta Comercial n° 57-MSYMOU4 Confidencial BNDES / IBM Pagina 20 de 46').
annex_source_unit('doc_ocs_085_2020',2,'page_59',[59],'Encargos Os encargos dos Programas, informados na “Configuragéo de Programas", ja incluem todas as despesas de produgiio e envio, bem como os impostos que incidem sobre os mesmos. Condigdes de Pagamento Enecargos Continuos A 1BM faturard mensalmente os encargos continuos (definidos como aqueles devidos durante 0 prazo do contrato}, cabendo ao Cliente paga-lo até o dia 5 (cinco) do més subseqtiente ao més em que o servico for prestado, ou em 30 {trinta) dias corridos da data de emissao da fatura, inclusive, © que ocorrer por Ultimo. Pagamento: Os valores dos encargos deverdo ser pagos na data de vencimento da Nota Fiscal Fatura de Servicos (NFFS). Reajuste Na hipdtese de prazos contratuais, incluindo renovagdes, superiores a 24 {vinte e quatro) meses, as partes deverdo negociar reajuste especifica para o MLC com base no percentual inflaciondrio acumulado dos 24 (vinte e quatro) meses antecedentes, de acordo com a indice oficial estipulado, 0 qual deverd ser formalizado por meio de aditivo contratual. Encargos de Licenca de Software zSeries Qs encargos relativos aos programas executados em uma maquina IBM,devem ser pagos de acordo com os termos e condic¢ées do Anexo de Encargos de Licengas para Capacidade Utilizada {(INTC-6516-10), abaixo. Relatérios de Sub-Capacidade (SCRT), conforme definigao contida no INTC-6516-10, no podem ser usados para efetuar novos pedidos ou descontinuagdes de ticencgas, tampouco para mover as licengas entre maquinas, reportar ampliacées de modelo de maquina ou ativar/desativar dispositivos de Programa. Qualquer alteracdo na configuracado athual da maquina do Cliente e/ou nas licencas de Programa deve ser refletida em um Termo de Alteragdo Contratual (Aditiva), ou mediante a celebrac&o de um novo Contrato, a ser assinado pelas partes, que indicaraé claramente oS encargos revisados. Ambas as partes concordam que o aumento da capacidade da(s) maquina(s), por meio da aquisigao de nova(s) maquina(s} ou ampliagdo de modelo(s) de maquina(s) ja instaladas, sera utilizado como base para a elaboragao do Termo de Alteracdo Contratual (Aditiva) ou a celebragao da um novo Contrato, concomitantemente com a celebracdo do Contrato de Compra e Venda de Maquinas. Os pregos dos softwares MLC (Monthly License Charge) descritos no presente documento foram calculados para utiliza¢do exclusiva sob a familia/tipo de hardware(s) mencionada(s) na tabela "Maquina Designada". Caso © cliente opte por fazer upgrade de processadores dentro da mesma familia/tipo de hardware, por exemplo apenas aumentar o ntimero de processadores de um hardware 213 (tipo 2964), os precos de referéncia serdo mantidos. Propasta Comercial n° 57-MSYMOU4 Gonfidencial BNDES /|BM Pagina 21 de 46').
annex_source_unit('doc_ocs_085_2020',2,'page_60',[60],'Contudo, caso seja ativado um novo hardware de uma nova familia/tipo - por exemplo a substituicdo um 213 (tipo 2964) por um 214 (tipo 3906) - havendo o upgrade de familia/tipo, toda a tabela de preco de referéncia descrita no presente documento deverdser atualizada. Para os casos onde houver multiplos hardwares conectados através de um sysplex, haverda necessidade de atualizacaéo da tabela de precos referéncia somente quando ocorrer o upgrade Para nova familia/tipo de todos hardwares participantes do sysplex. Caso o ambiente seja composto por diferentes familias/tipa de mdquinas, o sysplex deveraseguir 0 os precos de referéncla para ambientes mistos. Os pregas considerando a nova referéncia passarao a ser validos a partir do més subsequente a instalacdo dos softwares no novo hardware comprovado através do relatério de consumo SCRT. Sem prejuizo do dispasto acima, com base na elaborac¢3o do Termo de Alterac3o Contratual (Aditivo) ou a celebracgdo de um novo Contrato, o Cliente autoriza a 1BM a faturar: a) efetuando qualquer aumento ou diminuigao de capacidade conforme Relatdrio de Sub-Capacidade, b) o produto reportado no relatério de sub-capacidade e n3o licenciado para aquela maquina, de acardo com os termos e candigées de licenciamento daquele produto contratado para outra maquina. O Cliente concorda em pagar tais encargos revisados na forma prevista nesta Proposta. Relatdrios de Sub-Capacidade que nado sejam enviados até a data considerada "data timite" (dia 9}, resultardo no faturamento em fungao da Capacidade Plena do Modelo Légico, tendo em vista a configuracao da maquina do Cliente efetivamente em uso a época. Trata-se de uma regra mundial, prevista no link do Subcapacity Corner: hetp://www- 03.ibm.com/systems/z/resources/swprice/subcap/index.html, 9 qual delimita a data de envio do relatorio SCRT como segundo dia do més, com tolerancia até o nono dia. Migracao entre versées de produtos Os programas constantes dos Contratos/Aditivos anteriores, que tiveram suas novas versdes contratadas pelo presente Instrumento, se reportadas no Relatéria de Sub-Capacidade (SCRT), apés assinatura deste, terdo sua cobranca efetuada conforme segue abaixo, Quando a nova versio e a versdo antiga(s) sdo elegiveis para os precos em Sub-Capacidade, a nova versao sera cobrada pela combinacdo entre o pico simultaneo de MSUs de ambas as versSes, como reportado no relatério de Sub-Capacidade do cliente. Quando ambas as versSes do produto estéa em execucaa, 0 SCRT vai reportar a combinac&a corrente do pico de MSUs das duas versées em uma linha contende o nome do produto com um sufixo "{All)", por exemplo, "DB2 for 2/OS (All)", Se apenas uma versdo do produto é relatada pelo SCRT, ent&o, a nova versdo é cobrada conforme o relatério de MSU’s da verso reportada. Quando os encargos de Full-Capacidade se aplicam, os encargos para a nova versio e a versdo antiga(s) sS0 baseados no valor de MSUs da capacidade total da Maquina e faturacas pelo prego da nova versdo a partir da data de licenciamento da nova versdo. Quando o faturamento baseado na capacidade total da maquina se aplicar, a quantidade de MSUs para a nova versao serd a correspondente a capacidade total da maquina. Novos programas contratados, estando o Cliente j4 em sub-capacidade, serfo faturados da seguinte forma: Proposta Comercial n° 57-MSYMOU4 Confidencial BNDES / IBM. Pagina 22 de 46').
annex_source_unit('doc_ocs_085_2020',2,'page_61',[61],'a, més da instalagdo (x-2) - nada sera faturado independente do dia que processau a instalagao. b. més seguinte a instalacdo (x-1) - serd faturado baseado na capacidade utilizada pelo 2fOS, c. dois meses apds a instalacdo em Cliente (x) - par jd estar em sub-capacidade, sera faturado baseado na quantidade de MSUs reportada no relatério enviado com os dados coletados no més x-2, Independente da data de desligamento do SW, os encargos serdo devidos até o tiltimo dia do més em que ocorre referido desligamento. Os produtos de encargos Unicos, que ja tiverem sido pagos pelo Cliente em contratos anteriores, nao serao devidos novamente, a menos que haja alguma diferenca com relacéo a aumento de capacidade, quando deverd ser faturada apenas a diferenca. Cancelamento de Produtos Para o cancelamento de produtos, a IBM nao pratica pro-rata. Cancelamentos solicitados no més corrente serao processados no més seguinte, quando ndo haverd cobranga do referida produto. Migragdo de maquinas Durante uma migracdo entre mdquinas, o cliente se compromete a enviar relatdrios mensais {SCRT) de ambas as maquinas até a conciusdo da migracéo no prazo de um més calendarie - dia 02 de um més atéo dia 01 do més seguinte (més calenddrio segundo os relatérios SCRT). Ourante esse periodo sera considerado o maior consumo entre os relatérios segundo os precos da maquina mais atualizada. Caso a migracdo exceda o prazo de um més, o cliente sera cobrado por ambos os relatérios até a conclusao da migracgao. Caso o cliente utilize qualquer valor acima das MSUs contratadas, deverd haver o acerto de contas no prazo maximo de 30 dias para a cobranga adicional desse uso nao autorizado, apds envio da proposta IBM contemplando esta capacidade. Delivery A IBM nao realiza entrega via midia fisica. O delivery dos produtos sera feito exclusivamente via Shopz. Suporte incluso no licenciamento zMLC Suporte remoto cobrindo busca de solucdo de defeito e busca de determinacdo de problemas dos pradutos MLC (licenca com pagamento mensal} de mainframe. O suporte telefénico esta disponivel através dos niimeros (11) 3885-9966 (SP) ou 0800-728-7378 (demais localidades) e na internet com abertura de um chamado eletrénico (ESR) no seguinte enderego: http://www.ibm.com/support/br/pt/ Hordrio de atendimento: 2% a 6afeira, em hordria comercial (das 8h30m as 17h30m}, exceto feriados, para duvidas ou problema; Diretrizes para Ambiente de Contingéncia e Disaster Recovery Proposta Comercial n° 57-MSYMOU4 Confidencial BNDES / IBM Pagina 23 de 46').
annex_source_unit('doc_ocs_085_2020',2,'page_62',[62],'Classificagées de Ambiente de Contingéncla (Backup) O Hardware por si s6 no é classificado camo backup, apenas os programas que rodam nele serdo classificados numa das seguintes maneiras: COLD Maquina ligada contendo cépias dos programas que podem ser armazenadas para fins de backup no HW desde que os programas nio sejam inicializados ou executados. Nao haverd custos de licenciamento p/ esta modalidade, WARM Maquina ligada contendo cdpias dos programas que podem ser hospedadas para fins de backup no HW, os programas podem ser inicializado contudo devem permanecer inativos sem autorizago para executar qualquer tipo de workload, NAO devendo haver duplexing, espelhamento de dados, atualizacdo de arquivos, sincronizacao de programas, dados e outros recursos e também a comunicacgao com outras maquinas que estejam em produgao, Nao haveré custos de licenciamento p/ esta modalidade. HOT Maquina ligada contendo céplas dos programas podem ser hospedadas para fins de backup no HW e estas serem inicializadas e executarem workload, contuda deve ser aberto um pedido de licenciamento para os programas junto a ISM, podendo neste caso haver duplexing, espelhamento de dados, atualizac¢do de arquivos, sincronizaco de programas, dados e outros recursos ¢ também a comunicagao com outras maquinas que estejam em producao. Havera custos de licenciamento p/ esta modalidade. Esta operacdo suplementar dos programas pode se prolongar por um periodo determinado enquanto o HW de producdo se encontra inoperavel. Se este periodo se tornar excessive (ex. 3 semanas), 0 cliente e a IBM devem rever a situagao de Disaster Recovery (DR) do HW em questao. Para consulta temos os links: http://ww'' 03.1bm.com/software/sla/stadb nsf/pdf/policies/Sfile/Feb-2003-ICA-backup.pdf e também o hitp://www-03.1bm.com/software/sla/sladb.nsf/pdf/nolicies/Sfile/Feb-2003-IP A-backup.pdf P ica de testes de Ambiente de Contingéncia (Backu Quanto aos Testes para Ambiente de Contingéncia, podem ser realizados simultaneamente em Maquina Designada em Producao. Os testes nao incluem Trabalho Produtivo, Desenvolvimento, Manutenc&o de Programa ou Teste de Programa. No haverd custos para testes, havendo limitagdo de 1-3 testes por ana, cada um com 2-3 dias de duracdo, Se mais ou mais testes forem necessdrios, sera necessdria regularizagdo contratual. Testes em CBU — Para CBU, o Cliente deve observar os termos e condigdes estabelecidos no Contrato CBU que prevalecerdo sobre os demais termos e condicGes. ENCARGOS MORATORIOS: Proposta Comercial n° §7-MSYMOU4 Confidencal BNDES / IBM Pagina 24 de 46 —s').
annex_source_unit('doc_ocs_085_2020',2,'page_63',[63],'O nao pagamenta de quaisquer valares devidos pelo Cliente nas datas acima mencianadas das NFF e Faturas Comerciais implicard a incidéncia dos seguintes encargos moratdrios, até a data do efetivo pagamento: * Correcdo Monetdria com base na evalugao do IGP-M (FGV), mais Juros de mora de 1% (um por cento) ao més, ambos calculados "pro rata die"; e * Multa moratoria de 2% (dois por cento) sobre a saldo devedor em atraso Os encargos moratérios constardo do documento de cobranca e dever&o ser pagos através desse documento enquanto a fatura permanecer em cobrang¢a bancaria. Caso 0 IGP-M (FGV) seja extinto, venha a se tornar inaplicavel em virtude de disposigéo legal ou, por qualquer outro motivo, seja impossivel a sua utilizagaa, as Partes concordam na utilizacéo do indice de Pregos a0 Consumidor da Fundacdo Instituto de Pesquisas Econdmicas (IPC-FIPE). Tabela de Encargos de Licenca por Capacidade Utilizada IBM Sistema z (Exhibit) - (INTC 6324-11) 1, Sistemas Operacionais Elegiveis 2/05 5650-ZOS 2/OS 5694-A01 2/0S.e 5655-G52 (o proprio 2/05.e nao é elegivel a WLC) 2/TPF 5748-115 {z/ TPF nao é elegivel para encargos agregados, e nao oferece suporte para a funcHo limitadora) 2. Maquinas Elegiveis Para infarmagées de produto, consulte http://www.ibm.com/zseries/library/swpriceinfo/ 3. Dispositivos de Acoplamento Aplicaveis Facilidades Standalone de Acoplamento em um Sistema z, como listado na coluna de Maquinas da segdo Facilidades Standalone de Acoplamento em http://www. ibm.com/zseries/library/sworiceinfo/. Sistemas de Maquinas z nas quais as LPARs podem ser configurados para atuar come Facilidades de Acoplamento como listado em http://www.ibm.com/zseries/library/swpriceinfo/. MAquinas qualificadas sdo designadas pelas letras "CF" na coluna Facilidade de Acoptamento. Ambos requerem que a Maquina esteja rodando com o cddigo de controle Facilidade de Acoplamenta. 4, Fungées de Habilitacdo de Sistemas 1) Compartilhamento de Dados entre Aplicagées, incluindo: IMS TM com IMS DB ou DB2 CICS: com IMS DB ou DB2 ou VSAM RLS Compartilhamento de dados entre TSO e DB2 Proposta Comercial n° 57-MSYMOU4 Confidencial BNDES /IBM Pagina 25 de 46 A wT').
annex_source_unit('doc_ocs_085_2020',2,'page_64',[64],'ADAPLEX+ (Um produto do Software AG} ORACLE? Servidor Paralela para MVS (Um produto da Oracle Corp.) CA-IDMS Rel 14.0 (Um produto de Computer Associates Corp} CA-Datacom Rel 9.0 (Um produto de Computer Associates Corp) 2) Implementacao de GRS Estrela 3) Checkpoint JES2 no Dispositivo de Acoplamenta 4) Cache do banco de dados RACF 5) Processamento multisistemas SmartBatch 6) Recurso Genéricos VTAM 7) Sess6es Persistentes VTAM MULTINONE 8) Compartilha mento e chaveamento automatico de fitas 9} Log do sistema SYSLOG (OPERLOG) 10) Lag do sistema LOGREC 11) Log do sisterna Resource Recovery Services 12) Filas de mensagens compartilhadas WebSphere MQ. 13} Filas de recall comuns HSM 14) Compartilhamento aprimorado de catéloga ANEXO DE ENCARGOS DE LICENCA POR CAPACIDADE UTILIZADA IBM Sistema z (INTC 6516-10) 1. DEFINICGES EWLC (Entry Workload License Charges) - Modalidade de precificagdo mensal utilizada para equipamentos Business Class (z10BC, z9BC, eServer zSeries 2890 e 2800). A modalidade EWLC permite aos clientes qualificados pagar sub-capacidade software 1BM elegiveis com base na utilizago do LPAR ou LPARs onde esse produto é executado desde que estejam em um Sysplex Paralelo totalmente qualificado. WLC ou VWLC (Workload License Charges) — Modalidade de precificagéo mensal utilizada para equipamentos 18M System z rodando z/OS ou 2/TPF no moda 2/Arquitetura (64-bit). System 210 EC, System 29 EC, eServer zSeries 990, e eServer zSeries 900 servidores podem ser precificados por subcapacidade, quando em um Sysplex Paralelo ou quando stand-alone. AWLC (Advanced Workload License Charges) — Modalidade de precificagao mensal utilizada para equipamentos IBM 213 (z13), IBM zEnterprise EC12 (2EC12}, rodando 2/OS ou z/TPF no modo z/Architecture (64-bit), quando stand alone, ou quando em um Sysplex Paralelo, ou em quando em 2/TPF Loasely Coupled Complex. Os servidores IBM 213s (213s), IBM zEnterprise BC12 (zBC12) e [BM zEnterprise 114 (2114) podem ter AWLC quando em um z / OS ativamente acoplado Sysplex Proposta Comercial n° 57-MSYMOU4 Confidencial BNDES /1BM Pagina 26 de 46 Spee a').
annex_source_unit('doc_ocs_085_2020',2,'page_65',[65],'paralelo ou z / TPF Loosely Coupled Complex for camposto inteiramente de sistemas z ou servidores mais recentes. AEWLC (Advanced Entry Workload License Charges) — Modalidade de precificagdo mensal utilizada para equipamentos a IBM z13s (213s), 1BM zEnterprise BC12 (zBC12) ¢ IBM zEnterprise 114 (2114) rodando z/OS, z/TPF, ou 2/VSE em z/Arquiteture (64-bit). Todos os produtos elegiveis para sub-capacidade serdo tarifados usando a métrica de precos do AEWLC, os restantes produtos elegiveis a nado subcapacidade serdo tarifados utilizando a estrutura de pregos Tiered EWLC {TWLC). O AEWLC 6 precificado quando as mdquinas elegiveis estao em stand-alone, quando agregadas em Parallel Sysplex os pregos sdo mensaurados pela métrica AWLC Capacidade de Utilizag3o de LPAR do Produta — A maior quantidade de MSUs utilizadas pelas particdes ldgicas (“LPARS”) combinadas, nas quais um Programa da IBM sujeito aos encargos VWLC/ WLC/ AWLC/ AEWLC/ EWLC execute simultaneamente durante 0 Periodo de Relatdrio. A quantidade de MSUs é baseada em uma utilizagdo com média continua de quatro horas ("four- hour rolling average"). Capacidade de Utilizagdo do Produto - A maior quantidade de MSUs utilizadas simultaneamente por todas as copias de um Programa da IBM, que estejam executando na mesma Maquina Elegivel durante o Periodo de Relatério. A quantidade de MSUs & baseada em uma utilizagao com média continua de quatro horas ("four-hour rolling average"). Familia de Sistema Operacional - Um sistema operacional da IBM e 0 middleware 1BM que execute sob tal sistema operacional da IBM. Os sistemas operacionais aplicaveis da 1BM sao z/OS, z/TPF e z/VSE V4 ou superiores. LPAR Héspede - z/TPF ou z/OS, quando estiver executando sob 2/VM. Maquina Elegivel — Uma Maquina para a qual um Sistema Operacional Elegivel esté licenciado. As MAquinas Elegiveis est3o especificadas acima, nas descrigdes das modalidades: VWLC/ WLC/ AWLC/ AEWLC/ EWLC MSUs — Milhdes de Unidades de Servigo por hora; medida da capacidade da carga de trabalho de uma Maquina Elegivel. MSUs de Capacidade Total ~ A capacidade total de uma Maquina Elegivel. LPAR Nativo - 2/TPF ou z/OS, quando nao estiver executando sob z/VM. Periodo de Relatério — O periodo que comega no segundo dia de um més é termina no primeiro dia do més seguinte. Prego por Subcapacidade — Estabelecimento de encargos para os Programas da IBM sujeitos aos encargos VWLC/ WLC/ AWLC/ AEWLC/ EWLC e/ou CMLC com base em uma quantidade de MSUs inferior 4 quantidade total de MSUs de uma Maquina. Relatdrio de Subeapacidade — Um relatorio gerado pelo SCRT para permitir que a IBM calcule o Prego por Subcapacidade dos Programas sujeitos aos encargos VWLC/ WLC/ AWLC/ AEWLC/ EWLC e fou CMLC. O Cliente fica obrigado a enviar o relatdrio 4 IBM somente se o Preco por Subcapacidade estiver em vigor. SCRT - A versdo mais recente da Ferramenta de Relatérias de Subcapacidade da IBM (ou “BM $ub-Capacity Reporting Tool”) disponibilizada pela IBM. O SCRT analisa os dados dos Recursos de Gerenciamento do Sistema (“SMF” ou “System Management Facilities”}, os dados do SCRT89 e Proposta Comercial n° 57-MSYMOU4 Confidencial BNDES /1BM Pagina 27 de 46 = Cc').
annex_source_unit('doc_ocs_085_2020',2,'page_66',[66],'outros dados, calculando a Capacidade de Utilizac&o de LPAR do Produto para os Progremas da IBM sujeitos aos encargos VWLC/ WLC/ AWLC/ AEWLC/ EWLC e/ou CMLC. Sistema Operacional Elegivel - Um sistema operacional especificado na Secdo "Demonstrativo AWLC", que execute na modalidade 2/Architecture (64 bits) em ume Maquina Elegivel. 2. ENCARGOS 4) Encargos por Fullcapacity: Quando o cliente opta por nao enviar os relatérios SCRT, ou quando nao se submete as regras de subcapacidade previamente acordadas, os encarges $30 um valor mensal fixo. 2) Encargos por Subcapacidade: a. Encargos mensais se baseiam na quantidade de MSUs que aparecem no Relatério de Sub- Capacidade para o Programa na Maquina especificada durante o Periodo de Relatério. Este valor corresponde a Capacidade de Utilizagaéo da LPAR do Produto, ou, numa Maquina Elegivel nao particionada, precisa ser igual ao valor de MSUs a Capacidade Plena. Caso o Preco por Sub- Capacidade nfo esteja em vigor, os encargos mensais se baseiam nas MSUs a Capacidade Plena; NOTA: Informacio sobre o processo de faturamento da IBM, inclusive como determinar o Periado de Relatério aplicavel para os encargos de um determinado més, pode ser encontrada no web site "Canto de Sub-Capacidade", em http://www.ibm.com/zseries/swprice/subcap/; b. Novas licengas de Sistemas Operacionais sdo cobrados com base em MSUs a Capacidade Plena até que a IBM tenha processado o relatério de Sub-Capacidade Inicial para aquele Sistema Operacional Elegivel naquela Maquina, disponibilizando a precificago por Sub-Capacidade. c. Os encargos iniciais mensais para novas licengas de um sistema ndo-operacional serda baseados nas MSUs do sistema operacional aplicavel. d. depois que a precificacio por Sub-Capacidade tiver comecado para um Sistema Operacional Elegivel em uma Maquina, se um Programa nao aparecer em um Relatdério de Sub-Capacidade subsequente ao encargo mensal inicial, ele seré cobrado cam base no VWLC/ WLC/ AWLC/ AEWLC/ EWLC da quantidade minima de MSUs. @. se o Cliente decidir ter Pregos de Sub-Capacidade para qualquer Programa IBM VWLC/ WLC/ AWLC/ AEWLC/ EWLC em uma Maquina Elegivel, entao ele deve ter Sub-Capacidade para tados os Programas VWLC/ WLC/ AWLC/ AEWLC/ EWLC 18M naquela Maquina Elegivel. f. Data em que o Cliente deverd transmitir para a IBM os Relatérios de Sub-capacidade: Segundo dia do més, com tolerancia até o nono dia. g. O enderego de e-mail para transmissdo dos Relatérios de Sub-Capacidade para a IBM é& scrtrpt@us.iom.com, maiores informagdes verifique o seguinte Web site: http://Awww- Libm.com/servers/eserver/zseries/swprice/scrt, h. Mensalmente todas as parti¢des que radam z/OS devem ser reportadas. i. E necessario que o cliente guarde os registros SMF (70, 89), minimo de 95% para aceitagdo. j. O cliente deve se comprometer a criar um processo para as rodadas mensais da SCRT, além de alocar de um ponto focal para gerenciar este processo. Proposta Comercial n° 57-MSYMOU4 Confidencial BNDES / IBM Pagina 28 de 46 a/').
annex_source_unit('doc_ocs_085_2020',2,'page_67',[67],'3) Quando VWLC/ WLC/ AWLC/ AEWLC/ EWLC agregado se aplica a Programas IBM, os encargos agregados: a. est&o disponiveis apenas para Programas IBM usados numa Maquina Elegivel num Sysplex Paralelo. b. baseiam-se na soma de MSUs nos Relatdérios de Sub-Capacidade que o Cliente submete 4 IBM para cada cépia de um Programa IBM instalada em Maquinas Elegiveis qualificadas num Sysplex Paralelo. Caso nado esteja em vigor o Preco por Sub-Capacidade encargos agregados se baseiam nas MSUs a Capacidade Plena. c. exigern que duas ou mais Maquinas Elegiveis estejam acopladas ativamente usando as ligacdes de acoplamento e o Dispositivo de Acoplamento adequados especiticados na Tabela. d, Para as maquinas estarem ativamente acopladas, os seguintes critérios devem ser atendidos: i. Todas as maquinas do Sysplex Paratelo devem estar fisicamente conectadas por ligagdes de acoplamento a um Dispositive de Acoplamento comum. Além disso, o tempo de sincronizacao deve ser fornecido ao utilizar quaisquer ligacdes de timer a urn mesmo Sysplex Timer ou ae acoplar ligagdes que transportem informagdo de sincranismo do Protocolo de Tempo do Servidor {STP} em uma Rede de Sincronismo STP Coordenada {("CTN")}. Caso o Dispositivo de Acoplamento esteja dividido em LPAR''s, todas as m4quinas devem estar conectadas a mesma LPAR do Dispositivo de Acoplamenta, ii. Todas as imagens de Sistemas Operacionais Elegiveis que compem o ambiente Sysplex Paralelo devem ter pelo menos uma Fun¢io de Habilitagdo de Sistemas, conforme tistada na Tabela, utilizada em comum e ativada para usar © Dispositivo de Acoplamento ao longo de todas as imagens no Sysplex Paralelo. iii. A configurag3o e modas de operacdo descritos neste Anexo deve ser o mado de operacao normal para este ambiente. iv. Uma mquina sé pode estar num unico Sysplex Paralelo para efeito de faturamento. As imagens de Sisternas Operacionais Elegiveis que participam de uma ou mais Fungdes de Habilitagdo de Sistemas precisam ser responsdveis por pelo menos 50 por cento da carga total do Sistema Operacional Elegivel em cada Maquina Elegivel. No caso de existirem duas LPARs, cada uma representando 50 por cento da carga total do Sistema Operacional Elegivel, conectadas a dois Sysplex Paralelos, o Cliente poderd seleclonar em que Sysplex Paralelo a Maquina Operacional Elegivel sera incluida para efeito de faturamento v. Anualmente, se a IBM solicitar, o Cliente devera fornecer a IBM um Pacote de Verificagdo IBM Sysplex Completo (disponivet em: http://www- 03.ibm.com/servers/eserver/zseries/swprice/sysplex/sysplex_valid.html) em quatquer ano, enquanto o Cliente estiver sob a precificagdo WLC. e. Informagdes adicionais relativamente aos aspetos técnicos da agregacgdo Sysplex Paralelo e informacdes detalhadas sobre as ferramentas, processos e procedimentos podem ser encontradas no website da Sysplex Aggregation no URL seguinte: http://ibm.com/zseries/swprice/sysplex/ 3. RESPONSABILIDADES DA IBM AIBM: Proposta Comercial n° 57-MSYMOU4 Confidencial BNDES / IBM. Pagina 29 de 46 a/ ie').
annex_source_unit('doc_ocs_085_2020',2,'page_68',[68],'A) especificard, na Tabela a) as Maquinas Elegiveis e seus MSUs a Capacidade Plena, b) os Dispositivos de Acoplamento aplicdveis, c) Sistemas Operacionais Elegiveis, d) Fungées de Habilitagdo de Sistema, e e) a data e o processo para o Cliente transmitir 4 IBM os Relatorios de Sub-Capacidade; B) forneceré a Ferramenta de Relatério de Sub-Capacidade; C) ajustaré o VWLC/ WLC/ AWLC/ AEWLC/ EWLC em resposta as alteracdes que o Cliente indicar nos Relatorios de Sub-Capacidade que ele submeter; e D) registraré Maquinas Elegiveis quando o Cliente submeter os Relatorios de Sub-Capacidade iniciais. 4. RESPONSABILIDADES DO CLIENTE SOB PRECOS POR RELATORIO DE SUB-CAPACIDADE Q Cliente cancorda em: A) instalar e habifitar prontamente o cddigo para Programas IBM ou a Codificago Interna sob Licenga IBM Sistema z {"LIC"} do IBM zSeries necessario para estabelecimento de Precos por Sub- Capacidade; B) coletar e reter por um perfodo nao menor que seis meses os registros de dados SMF referentes a todas as LPARs, por Maquina, que sejam necessdrios para a Ferramenta de Relatérias de Sub- Capacidade para cada Periodo de Relatério; C) rodar a vers&o mais atuatizada da Ferramenta de Relatério de Sub-Capacidade contra os dados SMF coletadas a fim de produzir um Relatério de Sub-Capacidade. Atualizar o Relatério de Sub- Capacidade com as MSUs de Capacidade de Utilizagdo da LPAR do Produto referentes a qualquer Programa IBM para o qual os dados SMF necessdrlos nao possam ser coletados. Caso tenha havido circunstancias especiais durante o Periodo de Relatério, o Cliente pode ainda fornecer valores alternativos conforme definido no Guia de Utilizago do SCRT, para cada Programa IBM, com uma explicacdo para a discrepancia. D} enviar para a IBM dentro do periodo especificado na Tabela de Encargos de Licenga para Capacidade Utilizada: a. o Relatério de Sub-Capacidade iniclal baseado nos dados referentes ao Periodo de Relatério inicial completo, referente a cada Maquina Elegivel que o Cliente queira que a IBM registre na modalidade de Prego por Sub-Capacidade; e b. os Relatdrios de Sub-Capacidade subseqiientes que sdo baseados nos dados para cada Periodo de Relatério completo para cada Méquina Eleg(vel registrada. Relatérios de Sub- Capacidade ndo podem ser usados para efetuar pedidos ou descontinuar licengas, movimentar licengas entre Maquinas, reportar ampliagdes de modelos de Maquinas, ou para habilitar ou desabilitar dispositivos de Programas IBM. Ambas as partes concordam que Relatérios de Sub-Capacidade que reflitam uma alteragdo a Capacidade de Utiliza¢do da LPAR do Produto serao considerados como sendo pedidos colocados pelo Cliente sem exigir mais nenhuma ag3o por parte do Cliente, e o Cliente autoriza a IBM a efetuar qualquer aumento ou diminuicéo resultante no faturamento. Relatérios de Sub- Capacidade ndo submetides dentro do periodo estabelecido na tabela de Encargos de Licenga para Capacidade Utilizada: irdo resultar em Programas a serem faturacos com base nas MSUs a Capacidade Plena; Proposta Comercial n° 57-MSYMOU4 Confidencial BNDES / IBM Pagina 30 de 46').
annex_source_unit('doc_ocs_085_2020',2,'page_69',[69],'E) configurar sua Maquina para enviar semanalmente a IBM as Transmissées de Dados de Disponibilidade do Sistema ("TSAD") usando o Dispositivo de Suporte Remoto ("RSF", Remote Support Facility). Isto permite que a IBM verifique que as MSUs da Capacidade de Utilizagdo da LPAR do Produto que constam dos Relatérios de Sub-Capacidade que o Cliente transmite a IBM sejam consistentes com a efetiva configuragdo de maquina do Cliente. Uma forma alternativa de o Cliente coletar e transmitir estes dados é fornecida na publicagao "planejamento z/OS para Sub- Capacidade". Se 0 Cliente deixar de submeter os TSAD, isto poder resultar no faturamento dos Programas a base de MSUs a Capacidade Plena; F) designar uma pessoa da organizagdo do Cliente com autoridade para discutir e resolver prontamente quaisquer perguntas relativas a Relatérios de Sub-Capacidade ou a inconsisténcias entre o conteudo do Relatdrio de Sub-Capacidade, ou a autorizacao atual da licenga e os dados de configuracdo reportados através do RSF; e G) notificar a 1BM caso o Cliente decida migrar de Prego por Sub-Capacidade para WLC com base em MSUs a Capacidade Plena. 5, VERIFICACAQ DE CONFORMIDADE Para os propésitos desta secao, os "Termos do Programa CRA" significam os termos aplicdveis aos Programas CRA no Contrato de Cliente IBM e aos documentos de transagGes e anexos {inclusive este anexo}. Apés devida notificagio, a 1BM pode verificar se 0 Cliente esté em conformidade com os Termos do Programa CRA em todos os sites e em todos os ambientes, nos quais o Cliente usa ou instala Programas CRA (para teste, uso produtivo ou de outra forma). Essa verificagdo serd feita durante ohordrio comercial normal do Cliente e de uma maneira que minimize interrupcSes no andamento dos negécios do Cliente. AIBM pode usar um auditor independente para fazer a verificagda, desde que a IBM tenha um acordo de confidencialidade escrito em vigor com esse auditor. Como razoavelmente necessdrio para verificar o uso € a instalagdo dos Programas CRA do Cliente @ 0. cumprimento dos Termas do ProgramaCRA, o Cliente concorda em: 1) criar, manter e fornecer para a IBM e seus auditores registros escritos @ outros, saidas das ferramentas do sisterna e Outras informagées eletrénicas ou impressas do sistema, inclusive informagdes referentes as configuragées do sistema no qual as Programas CRA operam; e 2) permitir que a IBM @ seus auditores estejam presentes e observem o Cliente acessar as maquinas para fornecer tais registros, saidas e outras informagées do sistema. A IBM notificaré © Cliente por escrito se qualquer verificagao indicar que 0 Cliente nao esta em conformidade com os Termos do Programa CRA. O Cliente concorda em pagar prontamente quaisquer despesas adicionais e outros encargos. 0 Cliente se obriga a pagar corn base no uso e implementag&o que fizer dos Programas CRA ou pela n3o conformidade cam os Termos do Programa CRA a quaiquer tempo durante o perfodo que os Programas CRA estiverem licenciados para o Cliente, Os direitos e obrigacdes nesta seco permanecem em vigor durante o periodo em que os Programas CRA estiverem licenciados para o Cliente e por dois anos apds esse perioda. Esta seco aplica-se a todos os Programas CRA licenciados dentro da Empresa do Cliente, inclusive quaisquer licengas em Anexos e Documentos de Transagées separados, ndo obstante quaisquer provisées de auditoria em contrario que possam estar contidas nesses documentos. Ambas as Partes concordam que a integra do acordo entre elas com relacdo a esta transacdo consiste deste Anexo, dos Documentos de Transac&o aplicaveis e do Contrato IBM (au qualquer contrato equivalente em vigor entre elas) e que tais documentos substituem qualquer prévia Proposta Comercial n° 57-MSYMOU4 Confidencial BNDES / IBM Pagina 31 de 46').
annex_source_unit('doc_ocs_085_2020',2,'page_70',[70],'comunicacgao verbal ou escrita entre as Partes, Uma vez assinado, qualquer reproducdéo deste Anexo feita por meios confiaveis (por exemplo, fotocdpia ou facsimile} é considerada um original, desde que permitido pela Legislagado Local. AMBIENTE SYSPLEX PARALELO (INTC-5206-58)} Ambiente Sysplex Paralelo: Para ser elegivel a encargos de licenga Sysplex Paralelo, o Cliente precisa ter duas ou mais maquinas do Grupo A ativamente acopladas, usando os dispositivos e figagdes de acoplamento aplicaveis do Grupo Be operando os programas do Grupo C. Anualmente, se a IBM solicitar, o Cliente devera fornecer & IBM um Pacote de Verificagdo IBM Sysplex Completo (disponivel em http://www- 03.ibm.com/servers/eserver/zseries/swprice/sysplex/sysplex_valid.html} em qualquer ano, enquanto o Cliente estiver sob a precificagao PSLC. Encargos de Licen¢a Sysplex Paralelo serao baseados na soma das unidades de servico (mostradas coma mithdes de unidades de servico por hora (MSU) de todas as maquinas de um ambiente Sysplex Paralelo em que um programa é usado. Para estarem atlvamente acopladas, os seguintes critérios precisam ser atendidos: 1 - Todas as maquinas do Sysplex Paralelo precisam estar fisicamente conectadas através de conexdes de acoplamento a um mesmo Dispositivo de Acoplamento do Grupo B desta Tabela. Além disso, o tempo de sincronizago deve ser fornecido ao utilizar quaisquer ligag6es de timer a um mesmo Sysplex Timer ou ao acoplar ligacSes que transportem informagdo de sincronismo do Protocolo de Tempo do Servidor (STP) em uma Rede de Sincronismo STP Coordenada ("CTN"). OBS; Se um Dispositivo de Acoplamente for dividido em miltiplas Particées Logicas (LPARs), todas as maquinas precisam estar conectadas 4 mesma LPAR do Dispositiva de Acoplamento. 2 - Todas as imagens z/OS, z0S.e, 05/390 e MVS/ESA VS que compdem o ambiente Sysplex Paralelo precisam ter pelo menos uma funcao de capacitacao de sistemas ativada em comum para usar © Dispositivo de Acoplamento ao fongo de todas as imagens do sysplex. As funcées de capacitagdo de sistemas elegivels esto listadas abaixo: . Compartithamento de Dados em nivel de aplicacio, incluindo: fe} IMS/TM: com JMS DB ou DB2 CICS: com IMS DB ou DB2 ou VSAM RLS Compartilhamento de dados entre TSO e DB2 Um Banco de Dados elegivel de Fornecedor Independente de Software do Grupo C desta tabela. GRS em Implementacao Estrela JES2 Checkpoint no Dispositive de Acoplamento Cache da base de dados do RACF Processamento multi-sistema SmartBatch Recursos Genéricos do VTAM Sess6es Persistentes MULTINODE VIAM Compartilhamento e chaveamento automatico de fitas Logger SYSLOG do Sistema (OPERLOG) Logger LOGREC do Sistema Logger "Resource Recovery Services" do Sistema Filas de mensagens compartilhadas WebSphere MQ Filas de recall comuns HSM eoeeeere ee ao°0 Proposta Comercial n° 57-MSYMOU4 Confidencial BNDES / IBM Pagina 32 de 46 a” Ware').
annex_source_unit('doc_ocs_085_2020',2,'page_71',[71],'. Compartilhamento aprimorado de catdlogo 3 - A configuracdo e os modos de operacao descritos nesta tabela precisam ser 0 modo normal de Operacdo para este ambiente. As imagens 2/0S, 2/OS.e, OS/390 e MVS que participam das funcdes Sysplex listadas acima precisam representar pelo menos 50% da carga total z/OS, z/OS.e, 05/390 e@ MVS em cada maquina. Uma maquina s6 pode estar num Sysplex Paralelo, para efeitos de precos. Se a maquina for particionada, e as particdes estiverem em diferentes Sysplex Paralelos elegiveis, 0 Cliente podera selecionar em qual Sysplex Paralelo a maquina estara incluida para efeitos de faturamento. Aumentos em qualquer encargo PSLC de Programa do Sistema z que sejam devidos a mudangas de classificagdo MSU de alguma maquina para a qual o programa estava licenciado entrar’o em vigor por um perioda minimo de um més. O Cliente tem a op¢ao de selecionar o Workload License Charges {"WLC") ou o Parallel Sysplex License Charges ("PSLC")}, se estiver disponivel, mas nao os dois, para todos os programas IBM em uma maquina que tenha 2/OS ou 2/O0S.e licenciado para ela. Entretanto: 1 - Os programas IBM com WLC podem no estar licenciados para a mesma maquina que os programas IBM com PSLC; 2 - Uma vez que vocé selecionou o WLC, vocé nao pode voltar para o PSLC sem a aprovacdo prévia da IBM, que sera concedida a critério exclusivo da iBM; e 3 - Os Programas WLC ¢ os Programas PSLC podem nao ser agregados juntos para efeita de definicdo de precos. Informagées adicionais relativamente aos aspetos técnicos da agregagdo Sysplex Paralelo e informagées detalhadas sobre as ferramentas, processos e procedimentos podem ser encontradas no website da Sysplex Aggregation no URL seguinte: http://ibm.com/zseries/swprice/sysplex/ Grupo A Para informacdes de produtos IBM, Amdahl e HDs, consulte http://www.ibm.com/zseries/library/swpriceinfo/ (Veja Maquinas com PSLC=Sim ou PSLC=Age na coluna PSLC). Nota: A fim de uma Maquina IBM 2066, 2086 ou 2096 seja elegivel, o Cliente precisa assinar também o Anexo de Encargos Licenca de Software para EWLC, TWLC, zELC e z/OS.e, INTC- 6587). Grupo B Dispositivos de Acoplamento elegiveis podem ser um dos seguintes: 1. Dispasitives de Acoplamento isoladas em maquinas IBM ou de outro fabricante, conforme listados na coluna de Maquinas da seco de Dispositivos de Acoplamento Isoladas em http://www.ibm.com/zseries/library/swpriceinfo/ Maquinas Amdahl, Comparex, Fujitsu, HDS, Hitachi e Olivetti precisam ter os dispositivos de acoplamento externas instalados e operacionais. 2. Processadores (maquinas) em que LPARs possam ser configurados para atuar como Dispositivos de Acoplamento conforme listado na secdo apropriada do fabricante em http://www.ibm.com/zseries/library/swpriceinfo/ Proposta Comercial n° §7-MSYMOU4 Confidencial BNDES / IBM Pagina 33 de 46').
annex_source_unit('doc_ocs_085_2020',2,'page_72',[72],'Méquinas que se qualificam sdo designadas pelas letras "CF" na coluna de Dispositivo de Acoplamenta. As seguintes condi¢&es especificas se aplicam a estes processadores (maquinas): Para IBM: Uma maquina com um Dispositivo de Acoplamento Interno (CF), ou Um 9672, 2064, 2066, 2084, 2086, 2096, 2094, 2097, 2098, 2817, 2818, 2827, 2828, 2964, 2965, OU equipamentos mais atualizados com um ou mais complexos eletrénicos centrais (CECs} ou partigdes logicas rodando o cddigo de controle do Dispositivo de Acoplamento, ou Um 9021 com o nivel de engenharia 228270 ou posterior instalado, e uma particdo ldgica rodando 0 codigo de controle do Dispositivo de Acoplamento. Grupo C2 Qs seguintes programas, no nivel de release especificado ou superior, s40 requeridos. Descrigao Cédigo de Programa UM DENTRE 2/05.e (z/OS.e propriamente dito nao é elegivel a PSLC) 5655-G52 Ou 2/08 V2 5650-ZOS Ou Z/OS V1 5694-401 ou 05/390 5645-001 ou 0/390 V2 5647-A01 Ou JES2 5655-068, ou JES3 MVS/ESA Versdo 5 Rel 2.2, f fersdo 5 Release 2.2, @ 5655-069 Proposta Comercial n° 57-MSYMOU4 Confidencial BNDES / IBM Pagina 34 de 46 iY').
annex_source_unit('doc_ocs_085_2020',2,'page_73',[73],'com fungao plena ou qualquer das alternativas 1a5,e ACF/VTAM Vers&o 4 Release 3 5695-117 para MVS/ESA ou MVS/ESA Versdo S Release 1, e JES2 5655-068, ou JESS 5655-069 ACF/VTAM Versa 4 Release 2 para MVS/ESA 5695-117 Um Gerenciador de Banco de Dacias Paralelo - um dos seguintes: IMS/ESA Versdo 14 como dispositivo IMS DB 5635-A05 IBM Database 2 para MVS/ESA Versdo 11 5615-DB2 ADAPLEX+ (3) ORACLE? Paraltel Server para MVS (4} CA-IDMS Rel 14.0 (5) CA-Datacom Rel 9.0 (5) Um Gerenciador de Transagdes Paralelo - um dos seguintes: CICS/ESA Versdo-5 5655-Y04 IMS/ESA Versdo 14 com dispositive 1MS/TM 5635-A05 Tivoli Netview for z/OS Versdo 6 5697-NV6 WebSphere MQ for z/OS Versio 8 5655-W97 Enterprise Cobal for z/OS Versdo 5 5655-W32 Enterprise PL/I Versdo 4 5655-W67 Proposta Comercial n° §7-MSYMOU4 Confidencial BNDES / IBM Pagina 35 de 46 YY we').
annex_source_unit('doc_ocs_085_2020',2,'page_74',[74],'fee aia) (2) Qualquer alteraco a esta lista de programas precisa ser acordada por escrito pela IBM. (3) Um produto da Software AG. {4) Um produto da Oracle Corp. {5) Um produto da Computer Associates Corp. Tributos Os encargos/precos dos Servicos e/ou Produtos, objeto deste Conirato, incluem todos os tributas incidentes na data base, os quais sido de responsabilidade da IBM. Fica, entretanto, expressamente acordado entre a IBM e o CLIENTE que, caso ocorra alteracg&o quanto & aliquota e/ou quanto a forma de calculo e/ou quanto a base de calcula e/ou quanto a forma de recolhimento, e/ou quanto a tributagéo dos itens que integram o custo dos Servicos/Produtos, e/ou quanto a qualquer outro aspecto legal relativo aos tributos incidentes na data base, assim como caso ocorra a criagdo e incidéncia de novo tributo sobre a operagdo, os precos contratados serdo alterados de forma a refletir a diminuigdo ou aumento efetivamente ocorrida. Da mesma forma, caso ocorra alteragdo do originalmente prevista quanto aos locais de origem/destino dos Produtos e/ou aos tocais de prestagao dos Servicos, e/ou a alteragdo da forma de comercializagao dos Produtos e/ou Servicos, e/ou, ainda, a alteragdo da classificagao tributaria dos Servigos, os precos contratados sero alterados de forma a refletir o aumento ou a diminuigéo efetiva da aliquota de tributes cabiveis. Nos contratos que tenham como objeto exclusivamente a prestacdo de Servicas, ndo deverd ser deduzido do valor a pagar junto 4 IBM qualquer retencao efetuada em cumprimento de norma municipal que esteja em desacordo com a Lei Complementar Federal 116/03. Prazos — Prazo de Validade da Proposta: 30 dias a partir da data de emissdo. * Prazo para pagamento sem incidéncia de encargos moratérios: 35 (trinta e cinco) dia(s) apés a data de emissdo da NFF ou Fatura, inclusive. instalagao A instalagao e adaptacao dos Programas ao ambiente aperacional do Cliente, salvo se previsto em contrario neste documento. Se solicitado, a IBM possa prestar tais servicos mediante a cobranga de encargos em separado aprovados pelo Cliente e desde que dentro dos limites legais para aumento do valor contratual, Garantia Em relacao aos Programas, a IBM garante que na data de entrega eles estaréo de acordo com suas especificagGes. Apds aceitacao desta Proposta, o Cliente emitir4 um Instrumento Contratual apropriado com os Termos e CondigGes para formalizar a contratagdo. Proposta Comercial n° §7-MSYMOU4 Confidencial BNDES / IBM Pagina 36 de 46').
annex_source_unit('doc_ocs_085_2020',2,'page_75',[75],'Obrigacées da IBM: 1. AIBM obriga-se a manter durante toda a execucao da contrato, a compatibilidade com as suas obrigagdes assumidas e todas as condigées de habilitagdo e qualificagao comprovadas quando da assinatura do contrato. 2. AIBM sera responsdvel pelos danos diretos que causar ao Cliente e/ou a terceiros, nos termos do art, 70 da jai de ficitagdes. Ficam excluidos os danos indiretos, como por exemplo, perda de lucros ou de receita. 3. A IBM obriga-se a aceitar 0 aumento ou diminuicdo do valor total do contrato corrigido anualmente até o limite de 25% (vinte e cinco por cento). Disposigées Gerais 1. Nos termos da lei aplicdvel, o contrato do Cliente refletira as candigGes desta Proposta, incluindo-a como parte integrante, e incluird as clausulas sabre a completa qualificacao das partes, a forma de contrataco (referéncia ao processo administrativa de licitagdo, dispensa ou inexigibilidade)}, aceitag3o dos servicos (compativel com o objeto), crédito pelo qual correrd a despesa {dotaco orcamentaria e emissdo de nota de empenho), direitos e responsabilidades das partes, casos de rescisdo que poderdo apenas citar o artigo proprio da lei de licitagées, a legislag¢do aplicavel e o foro. 2. A IBM estard faturando o licenciamento da cessio de uso de Programas a partir do estabelecimento prestador cesses Servigos, a Filial Hortolandia - Rodovia SP-101 - Trecho Campinas - Monte Mor, Km 9 - Hortolandia - SP, CNPJ: 33.372.251/0062-78. 3. O Adendo de Processamento de Dados da IBM (“DPA”), que pode ser acessado em hitp:/fwww.ibm.com/dpa, @ o Apéndice do DPA, aplicam-se e suplementam o Contrato, se a medida em que a Regulamentagdo Geral de Protec3o de Dados da Unido Europeia {EU/2016/679) se aplica ao Contetido. O Apéndice do DPA aplicdvel ao Servico pode ser encontrado em http://www.ibm.com/mysupport/s/article/support-privacy Proposta Comercial n° 57-MSYMOQU4 Confidencial BNDES /1BM Pagina 37 de 46 VA SB').
annex_source_unit('doc_ocs_085_2020',2,'page_76',[76],'Anexo 2 - Proposta de zSW Maquina Designada Tipo/Mo Série delo 2059-B17| 02005GO 128.18-Y03| 8219C97 As Maquinas de numeros 2059-B17 e 2063-AG1,se descritas acima, sdo apenas para uso interno dos registros IBM. €ncargos Continues de Subscricao e Suporte Prog./ Descricgdo Qtd} Encargos Data Disp. sob Referéncia Licenga/ VU lUnitd] Totals “) Part rios| (R$) Number (RS) 5698551 |iBM Z Workload Scheduler S&S 1 - NC {01/02/2020 | SOLOCSIMIIBM Z Workload Scheduler S&S 18 - /18.133,38) - Total F - - /18.133,38} - SwOo Totais | - | - |28.133,38| - (RS) Produtos sem Encargos Prog./ Descricdo atd. Encargos Data Disp. sob Referéncia Licenga/ MSUS| Unitari| Totals cm) Part ‘as (RS: RS Number (Rs) (RS) 5698551 |IBM Z Workload Scheduler S&S 1 NC NC 01/02/2020] | SOIOCTNIIBM Z Workload Scheduler S&S 145 NC NC - Totais + - - 0,00 - (RS) Proposta Comercial n° 57-MSYMOU4 Confidencial BNDES / IBM Pagina 38 de 46').
annex_source_unit('doc_ocs_085_2020',2,'page_77',[77],'Proposta de Programas 181M (Cliente Publico) Proposta de SW - Encargos Unicos e Subscri¢do e Suporte (S&S) Cliente Governo Apds defini¢do, justificativas e procedimentos de contrataco aplicaveis realizados pelo Cliente, a 18M em resposta a sua solicitacdo, apresenta a proposta de fornecimento de licengas de uso de Software dos Programas listados neste Documenta, os "Programas", segundo os termos a seguir que poderao ser a base para a emissao do contrato pelo Cliente. Os Programas est&a protegidos por direitos autorais e por isso sdo licenclados e nao vendidos. A propriedade no é transferida ao Cliente, com isso os encargos cobrados referem-se ao direito de uso, Os programas podem ser usados na(s) m4quina(s) para a(s} quai{is) 0 Cliente obteve a(s) licenga(s) @, portanto, fica entendido que o Cliente ndo pode sublicenciar, ceder ou tra nsferir a(s) mesma(s), copiar e distribuir a terceiros, reverter a montagem ou a compilacao ou, de qualquer forma, tra- duzir os Programas. Encargos Os encargos dos Programas, informados na "Configuracdo de Programas", jd incluem todas as des- pesas de producio e envio, bem como os impostos que incidem sobre os mesmos. Condicdes de Pagamento Encargos Continuos A IBM faturard mensalmente os encargos continuos (definidas como aqueles devidos durante o prazo do contrato}, cabendo ao Cliente paga-lo até o dia 5 (cinco) do més subseqiente ao més em que o servico for prestada, ou em 30 {trinta) dias corridos da data de emissao da fatura, inclusive, o que ocorrer por ultimo. Encargos Unicos A IBM faturard os encargos tinicos (definidos como aqueles devidos imediatamente apos a assina- tura do contrato, apenas uma vez durante a sua validade) apdés a remessa do Programa. O paga- mento desses encargos deverao ser efetuados até a data de vencimento da fatura respectiva, que ocorrerd sempre 30 (trinta) dias apds a data de emissio, inclusive, conforme especificado no res- pectivo documento, sendo certo, no entanta, que sé havera incidéncia de encargos moratorios caso o referido pagamento no seja efetivado dentro do prazo previsto acima. Pagamenta: Qs valores dos encargos em Reais deverdo ser pagos na data de vencimento da Nota Fiscal Fatura de Servigos (NFFS). Qualquer pagamento efetuado pelo Cliente sem que sejam identificadas as faturas que estdo sendo pagas, serd aplicado pela IBM nas faturas vencidas e nado pagas, bem como os seus respec- tivos encargos moratdrios, sempre da mais antiga para a mais nova. O pagamento de quaisquer outros encargos devera ser feito conforme especificado na NFF ou Fatura respectiva. Proposta Comercial n° 57-MSYMOU4 Confidenctal BNDES / IBM Pagina 39 de 46').
annex_source_unit('doc_ocs_085_2020',2,'page_78',[78],'ENCARGOS MORATORIOS: O no pagamento de quaisquer valores devidos pelo Cliente nas datas acima mencionadas das NFF e Faturas Comerciais implicara a incidéncia dos seguintes encargos moratdrios, até a data do efe- tivo pagamento: * Corregdo Monataria com base na evolucdo do IGP-M (FG), mais juros de mora de 1% {hum por cento) ao més, ambos calculados "pro rata die"; e * Multa moratdria de 2% (dois por centa) sobre o saldo devedor em atraso Os encargos moratérios constaréo do documento de cobranca e deverdo ser pagos através desse documento enquanto a fatura permanecer em cobranga bancaria. Caso 0 IGP-M (FGV) seja extinto, venha a se tornar inaplicdvel em virtude de disposicde legal ou, por qualquer outro motivo, seja impossivel a sua utilizagdo, as Partes concordam na utilizagdo do indice de Precos ao Consumidor da Fundacdo Instituto de Pesquisas Econémicas (IPC-FIPE). RESPONSABILIDADES DA IBM 1. AIBM: 1) especificara, na Tabela a) as Méquinas Elegivels e seus MSUs a Capacidade Plena, b) os Disposi- tivos de Acoplamento aplicdveis, c) Sistemas Operacianais Elegiveis, d) FuncSes de Habilitagao de Sistema, € e) a data e o processe para o Cliente transmitir A IBM os Relatérios de Sub-Capacidade; 2) fornecera a Ferramenta de Relatério de Sub-Capacidade; 3) ajustaré a VWLC/ WLC/ AWLC/ AEWLC/ EWLC em resposta as alteracdes que o Cliente indicar nos Relatérios de Sub-Capacidade que ele submeter; e 4) registrara Maquinas Elegiveis quando o Cliente submeter os Relatorios de Sub-Capacidade ini- clais. RESPONSABILIDADES DO CLIENTE SOB PRECOS POR RELATORIO DE SUB-CAPACIDADE QO Cliente concorda em: 1) instalar e habilitar prontamente o cédigo para Programas IBM ou a Codificagdo Interna sob Li- cenga IBM Sistema 2 ("LIC") do IBM zSeries necessario para estabelecimento de Precos por Sub- Capacidade; 2) coletar e reter por um periodo naa menor que seis meses os registros de dadas SMF referentes a todas as LPARS, por Maquina, que sejam necessdrios para a Ferramenta de Relatérios de Sub- Capacidade para cada Periodo de Relatério; 3) rodar a verso mais atualizada da Ferramenta de Relatdrio de Sub-Capacidade contra os dados SMF coletados a fim de produzir um Relatério de Sub-Capacidade. Atualizar o Relatério de Sub- Capacidade com as MSUs de Capacidade de Utilizagao da LPAR do Produto referentes a qualquer Programa IBM para 0 qual os dados SMF necessdrios ndo possam ser coletados. Caso tenha havido circunstancias especiais durante o Periodo de Relatério, o Cliente pode ainda fornecer valores al- ternativos conforme definido no Guia de Utilizag’o do SCRT, para cada Programa IBM, com uma explicacdo para a discrepancia. Praposta Comercial n° 57-MSYMOU4 Confidencial BNDES /18M. Pagina 40 de 46').
annex_source_unit('doc_ocs_085_2020',2,'page_79',[79],'4) enviar para a IBM dentro do periodo especificado na Tabela de Encargos de Licenca para Capa- cidade Utilizada: a. 0 Relatério de Sub-Capacidade inicial baseado nos cados referentes ao Periodo de Relatério inicial completo, referente a cada Maquina Elegivel que o Cliente queira que a {BM registre na modalidade de Preco por Sub-Capacidade; e b. os Relatérios de Sub-Capacidade subseqtientes que sdo baseados nos dados para cada Periodo de Relatério completo para cada Maquina Eleg(vel registrada. Relatérios de Sub-Capacidade nao podem ser usados para efetuar pedidos ou descontinuar licencas, movimentar licengas entre Ma- quinas, reportar ampliagdes de modelos de Maquinas, ou para habilitar ou desabilitar dispasitives de Programas IBM. Ambas as partes concordam que Relatérios de Sub-Capacidade que reflitam uma alteracio a Capacidade de Utilizacdo da LPAR do Produto serdo considerados como sendo pedidos colocados pelo Cliente sem exigir mais nenhuma a¢do por parte do Cliente, e o Cliente gutoriza a IBM a efetuar qualquer aumento au diminuicao resultante no faturamento. Relatérios de Sub-Capacidade ndo submetides dentro do periodo estabelecido na tabela de Encargos de Li- cenga para Capacidade Utilizada: ir8o resultar em Programas a serem faturados com base nas MSUs a Capacidade Plena; 5} configurar sua Maquina para enviar semanalmente a IBM as Transmissées de Dados de Dispo- nibilidade do Sistema ("TSAD") usando o Dispositivo de Suporte Remoto ("RSF", Remote Support Facility). Isto permite que a IBM verifique que as MSUs da Capacidade de Utilizagao da LPAR do Produto que constam das Relatorios de Sub-Capacidade que o Cliente transmite a IBM sejam con- sistentes com a efetiva configuracdo de maquina do Cliente. Uma forma alternativa de o Cliente coletar e transmitir estes dados 6 fornecida na publicagdo "Planejamento 2/05 para Sub-Capaci- dade". Se o Cliente deixar de submeter os TSAD, isto poderd resultar no faturamento das Progra- mas a base de MSUs a Capacidade Plena; 6) designar uma pessoa da organizagéo do Cliente com autoridade para discutir e resolver pronta- mente quaisquer perguntas relativas a Relatorios de Sub-Ca pacidade ou a inconsisténcias entre o contetido do Relatério de Sub-Capacidade, ou a autorizacdo atual da licenga e os dados de confi- guracSo reportados através do RSF; e 7) notificar a IBM caso o Cliente decida migrar de Prego por Sub-Capacidade para WLC com base em MSUs a Capacidade Plena. Tributes Os encargos/precos dos Servicos e/ou Produtos, objeto deste Contrato, incluem todos os tributos incidentes na data base, os quais sio de responsabilidade da IBM. Fica, entretanto, expressamente acordado entre a IBM e 0 CLIENTE que, caso ocorra alteracéo quanto a aliquota e/ou quanto a forma de caleulo e/ou quanto 4 base de calcula e/ou quanto 4 forma de recolhimento, e/ou quanto a tributacSo dos itens que integram a custo dos Servicos/Pro- dutos, e/ou quanto a qualquer outro aspecto legal ou decorrente de decisao judicial relativos aos tributos incidentes na data base, assim camo caso ocorra a criacdo e incidéncia de novo tributo sobre a operagSo, os pregos contratados serdo alterados de farma a refletir a diminuiggo ou au- mento efetivamente acorrido. Da mesma forma, casa ocorra alteragao do originalmente previsto quanto aos locais de ori- gem/destino dos Produtos e/ou aos locais de presta¢do dos Servicos, e/ou a alteragdo da forma de comercializagao dos Produtos e/ou Servicas, e/ou, ainda, a alteragdo da classificagao tributaria dos Servicos, os precos contratados serdo alterados de forma a refletir o aumento ou a diminuicgaéo efetiva da al(quota de tributos cabiveis. Proposta Comercial n° §7-MSYMOU4 Confidencial BNDES / IBM Pagina 41 de 46').
annex_source_unit('doc_ocs_085_2020',2,'page_80',[80],'rota Nos contratos que tenham como objeto exclusivamente a prestacdo de Servicos, ndo devera ser deduzido do valor a pagar junto 3 IBM, qualquer retencao efetuada em cumprimento de norma municipal que esteja em desacordo com a Lei Complementar Federal 116/03, Subscrigdo e Suporte (S&S) Aquisi¢io de Subscrigdo e Suporte (INTC-6011-02) A Aquisigao de S&S, incluindo os servigos de suporte técnico em garantia (5&5) pelo Cliente, inclui: 1. subscricao, como atualizagdes de Programa, aprimoramentos, servico preventive ou novas ver- sdes/releases; 2. assisténcia técnica, via telefone e, se disponivel, por acesso eletrénico, para consultas envol- vendo perguntas relacionadas a defeitos de cédigo; e 3. resposta a regulamentacdo, como informagao sobre mudancas exigidas por drgdos governa- mentais. SwWM é fornecido apenas para aqueles Programas Elegiveis instalados dentro da Empresa do Cli- ente. 1. Subscri¢4o e Suporte Para Programas operando na plataforma zSeries (S/390}) ou equivalente: Pragramas Elegiveis: Programas sob Licenca para os quais esta disponivel 0 S&S sao listados em www-1.ibm.com/ser- vers/eserver/zseries/library/swopriceinfo/. Clique em Exhibits: Subscription and Support. Periodo de Subscrig3o e Suporte: Um ano. Quando o Cliente efetuar o pedido de S&S junto com um Programa, o Perfodo de S&S inicial comega na data em que a IBM disponibiliza o Programa para o Cliente. Se o Cliente rescindir o S&S, a IBM nao efetuard qualquer crédito relativo a parte nio utilizada de um Periodo de S&S, $&S: Para a parte inalterada de um Programa, e na medida em que os problemas possam ser re- criados no Ambiente Especificado de Operacao, est&o inclusas: 1. Corregiies de cédigo: cédigo para corrigir desvios substanciais das EspecificagGes ent&o aplica- veis do Programa que tenham sido relatados; 2. CorregSes: correcSes de cddigo, restri¢Ses ou resolucdo existentes para problemas relatados; 3, Atualizagdes de Programa: distribulgao periddica de conjuntos de corre¢des de cdédigo, carre- Ges, aprimoramentos funcionails {inclusive modificagdes para cumprir exigéncias governamen- tais) e novas versGes e releases do Programa e da documentagao. 4. Assisténcia Técnica: assisténcia remota por telefone, correio, fac-simile (fax) ou e-mail para abordar suspeitas de defeitos de Programa. O centro de suporte da IBM oferece assisténcia técnica no pais do Cliente. Detathes, incluindo hordrios de operag3o, sao especificados no Manual de Re- feréncia de Suporte de Software, em www.techsupport.services.ibm.com/guides/handbook.html Encargo de Retomada: Igual ao valor total de todos os Encargos de S&S que o Cliente teria pago durante o intervalo da interrupcdo (i) se o Cliente nao tivesse recusado S&5 no momento em que adquiriu a licenga de um Programa para o qual o Cliente agora deseja contratar S&S; ou (ii) se © Proposta Comercial n° 57-MSYMOU4 Confidencial BNDES / |BM Pagina 42 de 46 Woe').
annex_source_unit('doc_ocs_085_2020',2,'page_81',[81],'Minin oe Cliente quiser retomar S&S que ele tenha rescindido anteriormente. Um Perfodo de S&S neste caso tem inicio na data em que a IBM aceitar o pedido do Cliente. 2. Candigées de Transferéncia de Subscri¢éo e Suporte O Cliente pade transferir S&S apenas para um local dentro de sua Empresa & localizado no Brasil. Uma "Empresa" neste Instrumento é qualquer entidade legal (tal como uma corporagao) e as sub- sididrias de que possui mais de 50 por cento. 3. Responsabilidades do Cliente O Cliente concorda que quando ele adquire S&S para um Programa: ® Ele ir adquirir S&5 no mesmo nivel de autorizagéo de uso que tem o Programa para 0 qual ele esté adquirindo S&S, bem como para todas as cdpias do Programa usadas na- quele mesmo local. Isto inclui Programas que o Cliente jé tenha adquirido, e os que ele possa adquirir depois; ¢ OCliente concorda que ele é responsdvel pelos resultados obtidos aa usar S&S; * OCliente é responsdvel por proteger adequadamente seu sistema e todos os dados nele contidos sempre que a IBM efetuar acesso remoto autorizado pelo Cliente para ajuda-lo aisolar a causa de um problema de software; * Ele deve conceder 4 !BM acesso suficiente, livre e seguro as suas instalagdes para que a IBM possa cumprir suas obrigacées; «Ter equipamento ou programas especificadas instalados em sua {ocalidade, se S&S for fornecido através de uma ligacdo de telecomunicacées; * Nao ceder ou transferir de qualquer outra forma este Instrumento ou seus direitos de acordo com este Instrumento, nem delegar sues obrigagdes sem a prévia autorizacao por escrito da IBM. Qualquer tentativa de fazé-lo sera nula. 4. Principios Gerais do Relacionamento entre as Partes Ambas as partes concordam que de acordo com este Instrumento: * Nenhuma das partes concede a outra o direito de utilizar suas marcas registradas, nomes comerciais ou outras formas de designag3o (ou de qualquer uma de suas Empresas) em qualquer promogao ou publicagéo sem o prévio consentimento por escrito da outra Parte. ¢ Toda informacdo trocada 6 ndo-confidencial. Se qualquer das partes precisar trocar infor- magées confidenciais, isto sera feito sob um Instrumento assinado de confidencialidade; Cada uma das partes 6 livre para celebrar Instrumentos similares com terceiros; ¢ Cada uma das partes pode comunicar-se com a outra por meios eletrénicos, e esta comu- nicagdo sera aceita como um documento por escrito e assinado na medida do que a le- gislacdo aplicavel permitir. Um cddigo de identificacao {denominado "ID do usuario") con- tido em umm documento eletrénico é suficiente para certificar a identidade do remetente ea autenticidade do documento. ¢ AIBM poderd fornecer algumas partes do $&5 através de uma conexao de telecomunica- Ges; * Cada uma das partes dar4 4 outra oportunidade razoavel de sanar a problema antes de declarar que ela deixou de cumprir suas obrigagGes; O Cliente concorda que este Instru- mento nao cria qualquer direito ou causa de agao judicial para qualquer terceiro, nema IBM serd responsavel por qualquer demanda de terceiras contra o Cliente exceto con- forme autorizado pela seco abaixo de Limitag3o de Responsabilidade nos casos de lesGes Proposta Comercial n° §7-MSYMOU4 Confidencial BNDES / IBM. Pagina 43 de 46').
annex_source_unit('doc_ocs_085_2020',2,'page_82',[82],'corporais (inclusive morte) ou dano a propriedade real ou propriedade pessoal tangivel pelo qual a IBM seja legalmente responsdvel; © Os prazos prescricionais observardo 0 dispasto nos Artigos 205 e 206 do Cédigo Civil Brasileiro, Lei no. 10.406 de 10 de janeiro de 2002. © Nenhuma das partes é responsavel por falhas na cumprimento de quaisquer obrigagSes devido a causas fora do seu controle; © Se qualquer proviso deste Instrumento for considerada invalida ou inimputavel, as demais provis6es permanecer3o em pleno vigor e efeito; e © OCliente concarda em permitir que a International Business Machines Corpora- tion e suas subsididrias armazenem e usem a informago de contato do Cliente, inclusive nomes, ndmeros de telefones e enderecos comerciais de e-mail, em qualquer lugar onde operem. Estas informag&es serao pracessadas e usadas em conexdo com as relacdes comerciais entre a IBM e o Cliente, e poderao ser for- necidas a empresas contratadas atuando em beneficio da !BM, Parceiros Comer- ciais IBM que promovam, comercializem e déem suparte a determinados produ- tos e servicos da IBM e cessionérios da Internationa! Business Machines Corpo- ration e de suas subsididrias, para usos compativeis com o relacionamento de negocios entre as partes. 5. Garantia de Subscrigdo e Suporte A|BM garante que S&S sera fornecido usando cuidado e capacitagao, e de acordo com sua descri- ¢3o atualizada. AS garantias serao anuladas no caso de mal uso, acidente, modificagdo, ambiente fisico ou opera- cional inadequado, operacdo em ambiente diferente do ambiente especificado de operacdo ou falha causada por um produto pelo qua! a IBM nao seja responsavel. ESTAS GARANTIAS SAO AS GARANTIAS EXCLUSIVAS DO CLIENTE E SUBSTITUEM TODAS AS DE- MAIS GARANTIAS QU CONDICGES, EXPRESSAS OU IMPLICITAS, INCLUINDO, MAS NAO SE LIM TANDO, AS GARANTIAS IMPLICITAS OU CONDICGES DE COMERCIALIZACAO E ADEQUACAO A UM FIM ESPECIFICO. A1BM nao garante fornecimento ininterrupto ou livre de erros de S&S. 6. Limitag3o de Responsabilidade para Subscrigao e Suporte ($&S) Podem advir circunstancias em que, por falha ou outro ato de responsabilidade da IBM, o Cliente tenha direito a recuperar perdas e danos da IBM. Em cada um desses casos, independentemente do fundamento que qualifica o CLIENTE a reclamar danos e perdas da IBM (incluindo Inadimple- mento contratual, negligéncia, declarag3o falsa ou outra reivindicagdo contratual ou de responsa- bilidade civil extracontratual), a responsabilidade da IBM se limita; 1. a perdas e danos por lesdo corporal (inclusive morte) e danas a imdéveis e bens pessoais tangi- veis; @ 2. o valor referente a qualquer outra perda ou dano direta real, até o maior valor entre USS 100.000,00 (ou equivalente em moeda nacional corrente} ou os encargos relativos a "S&S" que constitui o objeto da reivindicagdo. Este limite se aplica também a qualquer Parceiro Comercial, subcontratado ou desenvolvedor de Programa da IBM. E o maximo pelo qual a 1BM e seus Parceiros Comerciais, subcontratados e de- senvolvedores de Programa sdo coletivamente responsaveis. Proposta Comercial n° §7-MSYMOU4 Confidencial BNDES / IBM. Pagina 44 de 46').
annex_source_unit('doc_ocs_085_2020',2,'page_83',[83],'Toumnstes: oe Prout avataatel Taalniarie Itens pelas quais a 18M nao se responsabiliza Sob nenhuma circunstancia a IBM, seus Parceiros Comerciais, subcontratados ou desenvolvedores de Programas serdo responsaveis por qualquer das seguinte situacdes: 1. reivindicagdes de perdas e danos feitas por terceiros contra o Cliente (exceto aquelas especifi- cadas no primeiro item listado acima); 2. perda de, ou danos a, registros ou dados do Cliente; ou 3. perdas ou danos especiais, incidentais ou indiretos, ou por quaisquer danos de conseqiéncia econémica {inclusive lucros cessantes ou economias nao realizadas), mesmo que a IBM seja infor- mada da possibilidade deles ocorrerem. Prazos « Prazo de Validade da Proposta: 30 dia(s) a partir da data de emissdo. = Prazo para pagamento sem incidéncia de encargos moratérios: 35 (trinta e cinco) dia(s) apdés a data de emissdo da NFF ou Fatura, inclusive. Instalagao A instalagdo e adaptag3o dos Programas ao ambiente operacional do Cliente, salvo se previsto em contraria neste documento. Se solicitado, a IBM possa prestar tais servigas mediante a cobran¢a de encargos em separado aprovados pelo Cliente e desde que dentro dos limites legais para au- mento do valor contratual. Garantia Em relagao aos Programas, a IBM garante que na data de entrega eles estarao de acordo com suas especificagdes. Apés aceitacao desta Proposta, o Cliente emitira um Instrumento Contratual apropriado com os Termas e CondicSes para formalizar a contratacdo. Obrigagées da 1BM: 1. AIBM obriga-se a manter durante toda a execugdo do contrato, a compatibilidade com as suas obrigacdes assumidas e todas as condic¢ées de habilitagao e qualificaggo comprovadas quando da assinatura do contrato. 2. A IBM serd responsdvel pelos danos diretos que causar ao Cliente e/ou a terceiros, nos termos. do art. 70 da lei de licitagdes. Ficam excluidos os danos indiretos, como por exemplo, perda de lucras ou de recelta. 3. A IBM obriga-se a aceitar 0 aumento ou diminuigao do valor total do contrato corrigido anual- mente até o limite de 25% (vinte e cinca por cento). Verificagao de Conformidade Para os propdsitos desta segdo, os "Termos do Programa IPLA" significam o IPLA e os Aditivos apli- caveis (incluindo este Aditivo), além de documentos de transagdes. Proposta Comercial n° 57-MSYMOU4 Confidencial BNDES / IBM Pagina 45 de 46 A’ TAY').
annex_source_unit('doc_ocs_085_2020',2,'page_84',[84],'Apés devida notificaciio, a IBM pode verificar se o Cliente esta em conformidade com os Termos do Programa IPLA em todos os sites e em todos os ambientes, nos quais 0 Cliente usa ou instala Programas IPLA (para teste, uso produtiva ou de outra forma). Essa verificagdo sera feita durante ohordério comercial normal do Cliente e de uma maneira que minimize interrupgdes no andamento dos negécios do Cliente. A IBM pode usar um auditor independente para fazer a verificagdo, desde que a BM tenha um acordo de confidencialidade escrito em vigor com esse auditor. Como razoavelmente necessério para verificar o uso ea instalacdo dos Programas IPLA do Cliente eo cumprimento dos Termos do Programa IPLA, 0 Cliente concorda em: 1) criar, mantere fornecer para a IBM e seus auditores registras escritos e outros, safdas das ferramentas do sistema e outras informacoes eletrdnicas ou impressas do sistema, inclusive informacées referentes as configura- Ges do sistema no qual os Programas IPLA operam; € 2} permitir que a IBM e seus auditores este- jam presentes e observer o Cliente acessar as maquinas para fornecer tais registros, saidas e ou- tras informagées do sistema. A {BM notificard 0 Cliente por escrito se qualquer verificacdo indicar que o Cliente néo esta em conformidade com os Termas do Programa IPLA. O Cliente cancorda em pagar prontamente quais- quer despesas adicionais e outras encargos. O Cliente se obriga a pagar com base no uso e imple- mentagao que fizer dos Programas IPLA ou pela nZo conformidade com os Termos do Programa IPLA a qualquer tempo durante 0 periodo que os Programas IPLA estiverem licenciados para o Cliente. Os direitos e obrigagBes nesta se¢do permanecem em vigor durante o periodo em que os Progra~ mas IPLA estiverem licenciados para 0 Cliente e por dois anos apés esse periodo. Esta segda aplica- se a todos 0s Programas IPLA licenciados dentro da Empresa do Cliente, inclusive quaisquer licen- ¢as em Anexos e Documentos de Transagées separados, no obstante quaisquer provisbes de au- ditoria em contrério que possam estar contidas nesses documentos. Disposicées Gerais 1. Nos termos da lei aplicdvel, o contrato do Cliente refletira as condicgdes desta Proposta, inclu- indo-a como parte integrante, e incluird as cldusulas sobre a completa qualificacdo das partes, a forma de contratagdo (refer€ncia ao processo administrativa de licitagao, dispensa ou inexigibili- dade), aceitacdo dos servicos (compativel com o objeto}, crédito pelo qual correra a despesa (do- tag4o orgamentaria e emissdo de nota de empenho), direitos e responsabilidades das partes, casos de rescisdio que poderio apenas citar o artigo préprio da lei de licitagdes, a legislagdo aplicavel eo foro. 2. AIBM estard faturando o licenciamento da cessdo de uso de Programas a partir do estabeleci- mento prestador desses Servicos, 4 Filial Hortolandla - Rodovia SP-101 - Trecho Campinas - Monte Mor, Km 9 - Hortolandia - SP, CNPJ: 33.372.251/0062-78. 3. © Adendo de Processamento de Dados da IBM (“DPA”), que pode ser acessado em http://www. ibm.com/dpa, e o Apéndice do DPA, aplicam-se e supiementam o Contrato, se a me- dida em que a Regulamentagio Geral de Protegdo de Dados da Unido Europeia (EU/2016/679) se aplica ao Conteddo. O Apéndice do DPA aplicdvel ao Servico pode ser encontrado em http://www. ibm.com/mysupport/s/article/support-privac Proposta Comercial n° 57-MSYMOU4 Confidencial BNDES / IBM Pagina 46 de 46 a').
annex_document_status('contrato_ocs_085_2020',3,'contract_annex_document').
annex_source_unit('doc_ocs_085_2020',3,'page_85',[85],'Tlassificagao do documento: ostensive Unicade gestora. AJ1JULIC @)BNDES Anexo Il! , Matriz de Riscos Categoria do Descri¢io Consequéncia Medidas Alocagao do Risco Mitigadoras Risco Atraso na execugao Periodo sem Diligéncia da Contratada do objeto contratual | cobertura dos Contratada na por culpa da servigos de execugao Contratada. suporte @ contratual. orientagao técnica e aplicagao de penalidades. Fatos retardadores ou Periodo sem Planejamento Contratada impeditivos da cobertura dos empresarial. execugao do Contrato servicos de proprios do risco suporte e Risco Atinente ordinario da atividade orientagao Ao Tempo da empresarial ou da tecnica. x execugao. Execugao Atraso na execugao Periodo sem Cumprimento BNDES do objeto contratual cobertura dos pelo BNDES por culpa do BNDES servigos de das atividades suporte € necessarias a orientagao regular técnica. execucao contratual. Fatos retardadores ou Aumento do Revisdo de prego. BNDES impeditivos da custo do execugéo do Contrato | produto e/ou do que nao estejam na servigo. sua alea ordinaria, tais como fatos do principe, caso fortuito ou de forga maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no prego contratado, observada a disciplina contratual.').
annex_source_unit('doc_ocs_085_2020',3,'page_86',[86],'Tlassiicagao do doctimento” ostensive Unidade gestora: AJT/JULIC @!BNDES Risco da Alteragao.de Aumento ou Planejamenta Contraiada Atividade. enquadramento diminuigao do triputario. Empresarial tributario, em raza0 lucro da do resultado ou de Contratada. mudanga da atividade empresarial, bem como por erro da Contratada na avaliacdo da hipotese de incidéncia tributaria. Variag&o da inflagao Aumento ou Previsdo de Atéo diminuigao do teajuste anual. indice de custo do reajuste: produto e/ou BNDES; do servigo. acima do indice de reajuste: Contratada Risco Técnico impossibilidade Problemas na_ | Mapeamento de BNDES e/ou Operacional instalagao de operagao do customizagoes 6 atualizagdo e/ou software planejamento na corregao fornecida implementagao de nos termos dos melhorias do servicos de suporte, software em decorréncia de customizagao realizada pelo BNDES e/ou terceiro a seu servigo Responsabilizagao do Gera¢ao de Ressarcimento, Contratada BNDES por verbas custos pela Contratada, trabaihistas e trabalhistas e/ou ou retengao de previdenciarias dos previdenciarios pagamento e Riscos profissionais da para o BNDES, compensagao Trabalhista e Contratada alocados além de com valores a Previdenciario na execucaéo do eventuais esta devidos, da objeto contratual. honordarios quantia advocaticios, despendida pelo multas e verbas BNDES. sucumbenciais. Risco Tributario | Responsabilizagao do Débito ou Ressarcimento, Contratada e Fiscal (néo tributario}. BNDES por recolhimento indevido em valor menor ou maior que o necessario, ou ainda de auséncia de recolhimento, quando devido, sem que haja culpa do BNDES. crédito tributario ou fiscal (nao tributario). pela Contratada, ou retengao de pagamento e compensagao com valores a esta devidos, da quantia despendida pelo BNDES.').
document_unit_parent('c085_2020_norm_0001','c085_2020_main_00005').
document_unit_parent('c085_2020_norm_0001','c085_2020_main_00012').
contract_provenance('c085_2020_norm_0001','doc_ocs_085_2020',paragraphs([5,12])).
contract_provenance_page('c085_2020_norm_0001','doc_ocs_085_2020',pages([1,2])).
contract_clause('contrato_ocs_085_2020','c085_2020_norm_0001','CLAUSULA PRIMEIRA — OBJETO','O presente Contrato tem por objeto: (i) a aquisigao & instalagao de solugao de processamento Mainframe principal e de contingéncia, com garantia de 36 (trinta e seis) meses, (i) a contratagao de servigo de manutengaéo para os equipamentos por até 60 meses; (ili) a contratagao de cesséo de uso de licenga dos softwares z/OS, COBOL, DITTO e seus componentes para capacidade de 145 MSU por 24 meses, (iv) contratagéo do servigo de suporte técnico para o software Workload Scheduler Server (IWS) por 24 meses @ (vy) contratagao do serviga de telessuporte para os softwares 210$, COBOL, DITTO, Workload Scheduler Server (IWS) @ seus componentes por 24 meses, conforme especificagdes constantes do Projeto Basico e da Proposta apresentada pela CONTRATADA,').
clause_of('c085_2020_norm_0001','contrato_ocs_085_2020').
contract_legal_relation('c085_2020_norm_0001','duty_to_act','c085_2020_provider','perform_contracted_service','none','general').
contract_action_target('c085_2020_norm_0001','perform_contracted_service','mainframe_acquisition_installation_maintenance_software_licensing_and_support').
action_type('perform_contracted_service').
action_label('perform_contracted_service','perform contracted service').
instance_of('c085_2020_lm_0001','duty_to_act').
instance_of('c085_2020_lm_0001','hsp_burden_or_lack').
legal_moment_source('c085_2020_lm_0001','c085_2020_norm_0001').
legal_moment_bearer('c085_2020_lm_0001','c085_2020_provider').
legal_moment_action('c085_2020_lm_0001','perform_contracted_service').
legal_moment_condition('c085_2020_lm_0001','none').
legal_moment_part_of_agreement('c085_2020_lm_0001','contrato_ocs_085_2020').
legal_relation_instance('c085_2020_norm_0001','duty_to_act','c085_2020_provider','perform_contracted_service').
document_unit_parent('c085_2020_norm_0002','c085_2020_main_00185').
contract_provenance('c085_2020_norm_0002','doc_ocs_085_2020',paragraphs([185])).
contract_provenance_page('c085_2020_norm_0002','doc_ocs_085_2020',pages([12])).
contract_clause('contrato_ocs_085_2020','c085_2020_norm_0002','CLAUSULA DECIMA QUARTA - OBRIGAGOES DO BNDES','ll. designar, como Gestor do Contrato, Felipe Curty do Rego Pinto, que atualmente exerce a fungdo de coordenador de servigos da ATI/DESET/GPRO, a quem cabera 0 acompanhamento, a fiscalizagao e a avaliagao da execugao do servigo, bem como a liguidagao da despesa e o atestado de cumprimento das obrigagdes assumidas;').
clause_of('c085_2020_norm_0002','contrato_ocs_085_2020').
contract_legal_relation('c085_2020_norm_0002','right_to_action','c085_2020_customer','audit_contract_execution','none','general').
contract_action_target('c085_2020_norm_0002','audit_contract_execution','contract_execution').
action_type('audit_contract_execution').
action_label('audit_contract_execution','audit contract execution').
instance_of('c085_2020_lm_0002','right_to_action').
instance_of('c085_2020_lm_0002','sc_entitlement').
legal_moment_source('c085_2020_lm_0002','c085_2020_norm_0002').
legal_moment_bearer('c085_2020_lm_0002','c085_2020_customer').
legal_moment_action('c085_2020_lm_0002','audit_contract_execution').
legal_moment_condition('c085_2020_lm_0002','none').
legal_moment_part_of_agreement('c085_2020_lm_0002','contrato_ocs_085_2020').
legal_relation_instance('c085_2020_norm_0002','right_to_action','c085_2020_customer','audit_contract_execution').
document_unit_parent('c085_2020_norm_0003','c085_2020_main_00005').
document_unit_parent('c085_2020_norm_0003','c085_2020_main_00012').
contract_provenance('c085_2020_norm_0003','doc_ocs_085_2020',paragraphs([5,12])).
contract_provenance_page('c085_2020_norm_0003','doc_ocs_085_2020',pages([1,2])).
contract_clause('contrato_ocs_085_2020','c085_2020_norm_0003','CLAUSULA PRIMEIRA — OBJETO','O presente Contrato tem por objeto: (i) a aquisigao & instalagao de solugao de processamento Mainframe principal e de contingéncia, com garantia de 36 (trinta e seis) meses, (i) a contratagao de servigo de manutengaéo para os equipamentos por até 60 meses; (ili) a contratagao de cesséo de uso de licenga dos softwares z/OS, COBOL, DITTO e seus componentes para capacidade de 145 MSU por 24 meses, (iv) contratagéo do servigo de suporte técnico para o software Workload Scheduler Server (IWS) por 24 meses @ (vy) contratagao do serviga de telessuporte para os softwares 210$, COBOL, DITTO, Workload Scheduler Server (IWS) @ seus componentes por 24 meses, conforme especificagdes constantes do Projeto Basico e da Proposta apresentada pela CONTRATADA,').
clause_of('c085_2020_norm_0003','contrato_ocs_085_2020').
contract_legal_relation('c085_2020_norm_0003','duty_to_act','c085_2020_provider','supply_it_equipment','none','general').
contract_action_target('c085_2020_norm_0003','supply_it_equipment','customer_it_equipment').
action_type('supply_it_equipment').
action_label('supply_it_equipment','supply it equipment').
instance_of('c085_2020_lm_0003','duty_to_act').
instance_of('c085_2020_lm_0003','hsp_burden_or_lack').
legal_moment_source('c085_2020_lm_0003','c085_2020_norm_0003').
legal_moment_bearer('c085_2020_lm_0003','c085_2020_provider').
legal_moment_action('c085_2020_lm_0003','supply_it_equipment').
legal_moment_condition('c085_2020_lm_0003','none').
legal_moment_part_of_agreement('c085_2020_lm_0003','contrato_ocs_085_2020').
legal_relation_instance('c085_2020_norm_0003','duty_to_act','c085_2020_provider','supply_it_equipment').
document_unit_parent('c085_2020_norm_0004','c085_2020_main_00005').
document_unit_parent('c085_2020_norm_0004','c085_2020_main_00012').
contract_provenance('c085_2020_norm_0004','doc_ocs_085_2020',paragraphs([5,12])).
contract_provenance_page('c085_2020_norm_0004','doc_ocs_085_2020',pages([1,2])).
contract_clause('contrato_ocs_085_2020','c085_2020_norm_0004','CLAUSULA PRIMEIRA — OBJETO','O presente Contrato tem por objeto: (i) a aquisigao & instalagao de solugao de processamento Mainframe principal e de contingéncia, com garantia de 36 (trinta e seis) meses, (i) a contratagao de servigo de manutengaéo para os equipamentos por até 60 meses; (ili) a contratagao de cesséo de uso de licenga dos softwares z/OS, COBOL, DITTO e seus componentes para capacidade de 145 MSU por 24 meses, (iv) contratagéo do servigo de suporte técnico para o software Workload Scheduler Server (IWS) por 24 meses @ (vy) contratagao do serviga de telessuporte para os softwares 210$, COBOL, DITTO, Workload Scheduler Server (IWS) @ seus componentes por 24 meses, conforme especificagdes constantes do Projeto Basico e da Proposta apresentada pela CONTRATADA,').
clause_of('c085_2020_norm_0004','contrato_ocs_085_2020').
contract_legal_relation('c085_2020_norm_0004','duty_to_act','c085_2020_provider','provide_technical_support','none','general').
contract_action_target('c085_2020_norm_0004','provide_technical_support','customer_it_equipment').
action_type('provide_technical_support').
action_label('provide_technical_support','provide technical support').
instance_of('c085_2020_lm_0004','duty_to_act').
instance_of('c085_2020_lm_0004','hsp_burden_or_lack').
legal_moment_source('c085_2020_lm_0004','c085_2020_norm_0004').
legal_moment_bearer('c085_2020_lm_0004','c085_2020_provider').
legal_moment_action('c085_2020_lm_0004','provide_technical_support').
legal_moment_condition('c085_2020_lm_0004','none').
legal_moment_part_of_agreement('c085_2020_lm_0004','contrato_ocs_085_2020').
legal_relation_instance('c085_2020_norm_0004','duty_to_act','c085_2020_provider','provide_technical_support').
document_unit_parent('c085_2020_norm_0005','c085_2020_et_00074').
document_unit_parent('c085_2020_norm_0005','c085_2020_et_00076').
document_unit_parent('c085_2020_norm_0005','c085_2020_et_00080').
document_unit_parent('c085_2020_norm_0005','c085_2020_et_00081').
et_provenance('c085_2020_norm_0005','et_ocs_085_2020',paragraphs([74,76,80,81])).
et_provenance_page('c085_2020_norm_0005','et_ocs_085_2020',pages([22,23])).
et_clause_scope('c085_2020_norm_0005','general').
contract_clause('contrato_ocs_085_2020','c085_2020_norm_0005','ET 2.2.1 / 2.2.1.1 / 2.2.1.3 / 2.2.1.4','Recebimento Provisdrio do equipamento. INSTALAGAO DA SOLUCAO O servico de instalagda da solugdo de processamento em ambiente de grande porte, composta por Mainframe principal e de contingéncia, € de responsabilidade da CONTRATADA e deve observar os seguintes requisitos rede elétrica, instalacdo, configuracdo e testes dos itens que compoem a solugdo, conforme pracedimentos definides pelo fabricante, 2.2.1.3. deve ser prestado no interior dos datacenters localizados nos enderecos mencionados nos itens 4.1e 4 2; 2.2.1.4. deve ser realizado corn o acompanhamento e supervisdo de uma equipe técnica designada pelo BNDES, observando as noarmas e procedimentos internos relatives a utilizagdo e acesso aos respectivos').
clause_of('c085_2020_norm_0005','contrato_ocs_085_2020').
et_legal_relation('c085_2020_norm_0005','duty_to_act','c085_2020_provider','install_it_equipment_in_customer_datacenters','none','general').
et_action_target('c085_2020_norm_0005','install_it_equipment_in_customer_datacenters','customer_datacenters').
action_type('install_it_equipment_in_customer_datacenters').
action_label('install_it_equipment_in_customer_datacenters','install it equipment in customer datacenters').
instance_of('c085_2020_lm_0005','duty_to_act').
instance_of('c085_2020_lm_0005','hsp_burden_or_lack').
legal_moment_source('c085_2020_lm_0005','c085_2020_norm_0005').
legal_moment_bearer('c085_2020_lm_0005','c085_2020_provider').
legal_moment_action('c085_2020_lm_0005','install_it_equipment_in_customer_datacenters').
legal_moment_condition('c085_2020_lm_0005','none').
legal_moment_part_of_agreement('c085_2020_lm_0005','contrato_ocs_085_2020').
legal_relation_instance('c085_2020_norm_0005','duty_to_act','c085_2020_provider','install_it_equipment_in_customer_datacenters').
document_unit_parent('c085_2020_norm_0006','c085_2020_et_00074').
document_unit_parent('c085_2020_norm_0006','c085_2020_et_00076').
document_unit_parent('c085_2020_norm_0006','c085_2020_et_00080').
document_unit_parent('c085_2020_norm_0006','c085_2020_et_00081').
et_provenance('c085_2020_norm_0006','et_ocs_085_2020',paragraphs([74,76,80,81])).
et_provenance_page('c085_2020_norm_0006','et_ocs_085_2020',pages([22,23])).
et_clause_scope('c085_2020_norm_0006','general').
contract_clause('contrato_ocs_085_2020','c085_2020_norm_0006','ET 2.2.1 / 2.2.1.1 / 2.2.1.3 / 2.2.1.4','Recebimento Provisdrio do equipamento. INSTALAGAO DA SOLUCAO O servico de instalagda da solugdo de processamento em ambiente de grande porte, composta por Mainframe principal e de contingéncia, € de responsabilidade da CONTRATADA e deve observar os seguintes requisitos rede elétrica, instalacdo, configuracdo e testes dos itens que compoem a solugdo, conforme pracedimentos definides pelo fabricante, 2.2.1.3. deve ser prestado no interior dos datacenters localizados nos enderecos mencionados nos itens 4.1e 4 2; 2.2.1.4. deve ser realizado corn o acompanhamento e supervisdo de uma equipe técnica designada pelo BNDES, observando as noarmas e procedimentos internos relatives a utilizagdo e acesso aos respectivos').
clause_of('c085_2020_norm_0006','contrato_ocs_085_2020').
et_legal_relation('c085_2020_norm_0006','duty_to_act','c085_2020_provider','allocate_staff_with_it_asset_access_at_bank','none','general').
et_action_target('c085_2020_norm_0006','allocate_staff_with_it_asset_access_at_bank','customer_it_assets').
action_type('allocate_staff_with_it_asset_access_at_bank').
action_label('allocate_staff_with_it_asset_access_at_bank','allocate staff with it asset access at bank').
instance_of('c085_2020_lm_0006','duty_to_act').
instance_of('c085_2020_lm_0006','hsp_burden_or_lack').
legal_moment_source('c085_2020_lm_0006','c085_2020_norm_0006').
legal_moment_bearer('c085_2020_lm_0006','c085_2020_provider').
legal_moment_action('c085_2020_lm_0006','allocate_staff_with_it_asset_access_at_bank').
legal_moment_condition('c085_2020_lm_0006','none').
legal_moment_part_of_agreement('c085_2020_lm_0006','contrato_ocs_085_2020').
legal_relation_instance('c085_2020_norm_0006','duty_to_act','c085_2020_provider','allocate_staff_with_it_asset_access_at_bank').
document_unit_parent('c085_2020_norm_0007','c085_2020_et_00087').
et_provenance('c085_2020_norm_0007','et_ocs_085_2020',paragraphs([87])).
et_provenance_page('c085_2020_norm_0007','et_ocs_085_2020',pages([23])).
et_clause_scope('c085_2020_norm_0007','general').
contract_clause('contrato_ocs_085_2020','c085_2020_norm_0007','ET 2.2.2','2.2.2. A CONTRATADA deve conectar e garantir a compatibilidade dos itens da solucdo aos demais perifericas que compdem o parque tecnologico do BNDES.').
clause_of('c085_2020_norm_0007','contrato_ocs_085_2020').
et_legal_relation('c085_2020_norm_0007','duty_to_act','c085_2020_provider','connect_mainframes_to_existing_storage_peripherals','none','general').
et_action_target('c085_2020_norm_0007','connect_mainframes_to_existing_storage_peripherals','customer_mainframe_storage_peripherals').
action_type('connect_mainframes_to_existing_storage_peripherals').
action_label('connect_mainframes_to_existing_storage_peripherals','connect mainframes to existing storage peripherals').
instance_of('c085_2020_lm_0007','duty_to_act').
instance_of('c085_2020_lm_0007','hsp_burden_or_lack').
legal_moment_source('c085_2020_lm_0007','c085_2020_norm_0007').
legal_moment_bearer('c085_2020_lm_0007','c085_2020_provider').
legal_moment_action('c085_2020_lm_0007','connect_mainframes_to_existing_storage_peripherals').
legal_moment_condition('c085_2020_lm_0007','none').
legal_moment_part_of_agreement('c085_2020_lm_0007','contrato_ocs_085_2020').
legal_relation_instance('c085_2020_norm_0007','duty_to_act','c085_2020_provider','connect_mainframes_to_existing_storage_peripherals').
document_unit_parent('c085_2020_norm_0008','c085_2020_et_00104').
et_provenance('c085_2020_norm_0008','et_ocs_085_2020',paragraphs([104])).
et_provenance_page('c085_2020_norm_0008','et_ocs_085_2020',pages([24])).
et_clause_scope('c085_2020_norm_0008','general').
contract_clause('contrato_ocs_085_2020','c085_2020_norm_0008','ET 2.3.1','2.3.1. A garantia e o servigo manutengao consistem na realizagdo de reparos e na substituigdo de qualquer pega, componente ou acessério dos Mainframes que').
clause_of('c085_2020_norm_0008','contrato_ocs_085_2020').
et_legal_relation('c085_2020_norm_0008','duty_to_act','c085_2020_provider','repair_and_maintain_mainframe_hardware','none','general').
et_action_target('c085_2020_norm_0008','repair_and_maintain_mainframe_hardware','customer_mainframes').
action_type('repair_and_maintain_mainframe_hardware').
action_label('repair_and_maintain_mainframe_hardware','repair and maintain mainframe hardware').
instance_of('c085_2020_lm_0008','duty_to_act').
instance_of('c085_2020_lm_0008','hsp_burden_or_lack').
legal_moment_source('c085_2020_lm_0008','c085_2020_norm_0008').
legal_moment_bearer('c085_2020_lm_0008','c085_2020_provider').
legal_moment_action('c085_2020_lm_0008','repair_and_maintain_mainframe_hardware').
legal_moment_condition('c085_2020_lm_0008','none').
legal_moment_part_of_agreement('c085_2020_lm_0008','contrato_ocs_085_2020').
legal_relation_instance('c085_2020_norm_0008','duty_to_act','c085_2020_provider','repair_and_maintain_mainframe_hardware').
document_unit_parent('c085_2020_norm_0009','c085_2020_et_00109').
et_provenance('c085_2020_norm_0009','et_ocs_085_2020',paragraphs([109])).
et_provenance_page('c085_2020_norm_0009','et_ocs_085_2020',pages([24])).
et_clause_scope('c085_2020_norm_0009','general').
contract_clause('contrato_ocs_085_2020','c085_2020_norm_0009','ET 2.3.2.2','2.322. Os servicas de atualizagdo e corregdes de componentes de microcddigos e@ firmwares do Mainframe contratado, bem como o eventual acesso aos laboratorios de fabrica da IBM, de modo a manter').
clause_of('c085_2020_norm_0009','contrato_ocs_085_2020').
et_legal_relation('c085_2020_norm_0009','duty_to_act','c085_2020_provider','provide_and_install_firmware_updates','none','general').
et_action_target('c085_2020_norm_0009','provide_and_install_firmware_updates','customer_mainframe_firmware').
action_type('provide_and_install_firmware_updates').
action_label('provide_and_install_firmware_updates','provide and install firmware updates').
instance_of('c085_2020_lm_0009','duty_to_act').
instance_of('c085_2020_lm_0009','hsp_burden_or_lack').
legal_moment_source('c085_2020_lm_0009','c085_2020_norm_0009').
legal_moment_bearer('c085_2020_lm_0009','c085_2020_provider').
legal_moment_action('c085_2020_lm_0009','provide_and_install_firmware_updates').
legal_moment_condition('c085_2020_lm_0009','none').
legal_moment_part_of_agreement('c085_2020_lm_0009','contrato_ocs_085_2020').
legal_relation_instance('c085_2020_norm_0009','duty_to_act','c085_2020_provider','provide_and_install_firmware_updates').
document_unit_parent('c085_2020_norm_0010','c085_2020_et_00128').
et_provenance('c085_2020_norm_0010','et_ocs_085_2020',paragraphs([128])).
et_provenance_page('c085_2020_norm_0010','et_ocs_085_2020',pages([25])).
et_clause_scope('c085_2020_norm_0010','general').
contract_clause('contrato_ocs_085_2020','c085_2020_norm_0010','ET 2.3.6','2.3.6. A CONTRATADA deve realizar manutencgdo preventiva, ou seja, sempre que possivel, agendar com o BNDES e realizar a manutencdo antes que as Mainframes fiquem indisponiveis ou tenham o seu desempenho significativamente reduzido.').
clause_of('c085_2020_norm_0010','contrato_ocs_085_2020').
et_legal_relation('c085_2020_norm_0010','duty_to_act','c085_2020_provider','perform_preventive_mainframe_maintenance','none','general').
et_action_target('c085_2020_norm_0010','perform_preventive_mainframe_maintenance','customer_mainframes').
action_type('perform_preventive_mainframe_maintenance').
action_label('perform_preventive_mainframe_maintenance','perform preventive mainframe maintenance').
instance_of('c085_2020_lm_0010','duty_to_act').
instance_of('c085_2020_lm_0010','hsp_burden_or_lack').
legal_moment_source('c085_2020_lm_0010','c085_2020_norm_0010').
legal_moment_bearer('c085_2020_lm_0010','c085_2020_provider').
legal_moment_action('c085_2020_lm_0010','perform_preventive_mainframe_maintenance').
legal_moment_condition('c085_2020_lm_0010','none').
legal_moment_part_of_agreement('c085_2020_lm_0010','contrato_ocs_085_2020').
legal_relation_instance('c085_2020_norm_0010','duty_to_act','c085_2020_provider','perform_preventive_mainframe_maintenance').
document_unit_parent('c085_2020_norm_0011','c085_2020_et_00136').
et_provenance('c085_2020_norm_0011','et_ocs_085_2020',paragraphs([136])).
et_provenance_page('c085_2020_norm_0011','et_ocs_085_2020',pages([25])).
et_clause_scope('c085_2020_norm_0011','general').
contract_clause('contrato_ocs_085_2020','c085_2020_norm_0011','ET 2.3.8','2.3.8. O servico de manutencdo deve incluir o acionamento autamatico do suporte técnico (coll-home) para os Mainframes, através da internet, por meio de').
clause_of('c085_2020_norm_0011','contrato_ocs_085_2020').
et_legal_relation('c085_2020_norm_0011','duty_to_act','c085_2020_provider','provide_automatic_call_home_support','none','general').
et_action_target('c085_2020_norm_0011','provide_automatic_call_home_support','customer_mainframes').
action_type('provide_automatic_call_home_support').
action_label('provide_automatic_call_home_support','provide automatic call home support').
instance_of('c085_2020_lm_0011','duty_to_act').
instance_of('c085_2020_lm_0011','hsp_burden_or_lack').
legal_moment_source('c085_2020_lm_0011','c085_2020_norm_0011').
legal_moment_bearer('c085_2020_lm_0011','c085_2020_provider').
legal_moment_action('c085_2020_lm_0011','provide_automatic_call_home_support').
legal_moment_condition('c085_2020_lm_0011','none').
legal_moment_part_of_agreement('c085_2020_lm_0011','contrato_ocs_085_2020').
legal_relation_instance('c085_2020_norm_0011','duty_to_act','c085_2020_provider','provide_automatic_call_home_support').
document_unit_parent('c085_2020_norm_0012','c085_2020_et_00149').
document_unit_parent('c085_2020_norm_0012','c085_2020_et_00155').
et_provenance('c085_2020_norm_0012','et_ocs_085_2020',paragraphs([149,155])).
et_provenance_page('c085_2020_norm_0012','et_ocs_085_2020',pages([27])).
et_clause_scope('c085_2020_norm_0012','general').
contract_clause('contrato_ocs_085_2020','c085_2020_norm_0012','ET 2.4.5 / 2.5.1.2','2.4.5. As duas modalidades de cobranca, AEVWLC e TWLC, abarcam tambem o servico de manutencao e suporte tecnico (5&5), possibilitando ao BNDES efetuar chamacos telefanicos e receber suporte técnico remoto, atualizagdes 2.5.12. Receba atualizagées dos softwares, contendo dentre outros, as correcdes de bugs, correcdes de seguranca e novas funcionalidades').
clause_of('c085_2020_norm_0012','contrato_ocs_085_2020').
et_legal_relation('c085_2020_norm_0012','duty_to_act','c085_2020_provider','provide_software_updates_and_support','none','general').
et_action_target('c085_2020_norm_0012','provide_software_updates_and_support','customer_software_platform').
action_type('provide_software_updates_and_support').
action_label('provide_software_updates_and_support','provide software updates and support').
instance_of('c085_2020_lm_0012','duty_to_act').
instance_of('c085_2020_lm_0012','hsp_burden_or_lack').
legal_moment_source('c085_2020_lm_0012','c085_2020_norm_0012').
legal_moment_bearer('c085_2020_lm_0012','c085_2020_provider').
legal_moment_action('c085_2020_lm_0012','provide_software_updates_and_support').
legal_moment_condition('c085_2020_lm_0012','none').
legal_moment_part_of_agreement('c085_2020_lm_0012','contrato_ocs_085_2020').
legal_relation_instance('c085_2020_norm_0012','duty_to_act','c085_2020_provider','provide_software_updates_and_support').
document_unit_parent('c085_2020_norm_0013','c085_2020_et_00163').
et_provenance('c085_2020_norm_0013','et_ocs_085_2020',paragraphs([163])).
et_provenance_page('c085_2020_norm_0013','et_ocs_085_2020',pages([27])).
et_clause_scope('c085_2020_norm_0013','general').
contract_clause('contrato_ocs_085_2020','c085_2020_norm_0013','ET 2.5.2.2','2.5.2.2. Orientagdo a respeito de instalacdo, atualizagdo e configuragao de').
clause_of('c085_2020_norm_0013','contrato_ocs_085_2020').
et_legal_relation('c085_2020_norm_0013','duty_to_act','c085_2020_provider','guide_installation_updates_and_configuration','none','general').
et_action_target('c085_2020_norm_0013','guide_installation_updates_and_configuration','customer_mainframe_software').
action_type('guide_installation_updates_and_configuration').
action_label('guide_installation_updates_and_configuration','guide installation updates and configuration').
instance_of('c085_2020_lm_0013','duty_to_act').
instance_of('c085_2020_lm_0013','hsp_burden_or_lack').
legal_moment_source('c085_2020_lm_0013','c085_2020_norm_0013').
legal_moment_bearer('c085_2020_lm_0013','c085_2020_provider').
legal_moment_action('c085_2020_lm_0013','guide_installation_updates_and_configuration').
legal_moment_condition('c085_2020_lm_0013','none').
legal_moment_part_of_agreement('c085_2020_lm_0013','contrato_ocs_085_2020').
legal_relation_instance('c085_2020_norm_0013','duty_to_act','c085_2020_provider','guide_installation_updates_and_configuration').
document_unit_parent('c085_2020_norm_0014','c085_2020_et_00210').
et_provenance('c085_2020_norm_0014','et_ocs_085_2020',paragraphs([210])).
et_provenance_page('c085_2020_norm_0014','et_ocs_085_2020',pages([29])).
et_clause_scope('c085_2020_norm_0014','general').
contract_clause('contrato_ocs_085_2020','c085_2020_norm_0014','ET 4.3','Os servicos de manutencdo dos Mainframes, cessdo de uso de ficenca de software, suporte técnico e telessuporte dos softwares devem ser prestadas').
clause_of('c085_2020_norm_0014','contrato_ocs_085_2020').
et_legal_relation('c085_2020_norm_0014','duty_to_act','c085_2020_provider','perform_on_site_service','none','general').
et_action_target('c085_2020_norm_0014','perform_on_site_service','customer_facilities').
action_type('perform_on_site_service').
action_label('perform_on_site_service','perform on site service').
instance_of('c085_2020_lm_0014','duty_to_act').
instance_of('c085_2020_lm_0014','hsp_burden_or_lack').
legal_moment_source('c085_2020_lm_0014','c085_2020_norm_0014').
legal_moment_bearer('c085_2020_lm_0014','c085_2020_provider').
legal_moment_action('c085_2020_lm_0014','perform_on_site_service').
legal_moment_condition('c085_2020_lm_0014','none').
legal_moment_part_of_agreement('c085_2020_lm_0014','contrato_ocs_085_2020').
legal_relation_instance('c085_2020_norm_0014','duty_to_act','c085_2020_provider','perform_on_site_service').
document_unit_parent('c085_2020_norm_0015','c085_2020_et_00294').
et_provenance('c085_2020_norm_0015','et_ocs_085_2020',paragraphs([294])).
et_provenance_page('c085_2020_norm_0015','et_ocs_085_2020',pages([33])).
et_clause_scope('c085_2020_norm_0015','general').
contract_clause('contrato_ocs_085_2020','c085_2020_norm_0015','ET 6.6.1','O atendimento dos chamados técnicas cam severidade Critica ou Alta deve ser obrigatoriamente presencial (on-s:te) e o micio do atendimento @ considerado no momento de chegada do técnico da CONTRATADA ao BNDES.').
clause_of('c085_2020_norm_0015','contrato_ocs_085_2020').
et_legal_relation('c085_2020_norm_0015','duty_to_act','c085_2020_provider','make_technician_available_for_on_site_support','if_ticket_high_or_critical_severity','general').
et_action_target('c085_2020_norm_0015','make_technician_available_for_on_site_support','customer_facilities').
action_type('make_technician_available_for_on_site_support').
action_label('make_technician_available_for_on_site_support','make technician available for on site support').
instance_of('c085_2020_lm_0015','duty_to_act').
instance_of('c085_2020_lm_0015','hsp_burden_or_lack').
legal_moment_source('c085_2020_lm_0015','c085_2020_norm_0015').
legal_moment_bearer('c085_2020_lm_0015','c085_2020_provider').
legal_moment_action('c085_2020_lm_0015','make_technician_available_for_on_site_support').
legal_moment_condition('c085_2020_lm_0015','if_ticket_high_or_critical_severity').
legal_moment_part_of_agreement('c085_2020_lm_0015','contrato_ocs_085_2020').
document_unit_parent('c085_2020_norm_0016','c085_2020_main_00180').
contract_provenance('c085_2020_norm_0016','doc_ocs_085_2020',paragraphs([180])).
contract_provenance_page('c085_2020_norm_0016','doc_ocs_085_2020',pages([12])).
contract_clause('contrato_ocs_085_2020','c085_2020_norm_0016','CLAUSULA DECIMA TERCEIRA - SIGILO DAS INFORMACOES','Caso 0 CONTRATADO venha a ter acesso a dados, materiais, documentos é informagdes de natureza sigilosa, direta ou indiretamente, em decorréncia da execugao do objete contratual, devera manter o sigilo dos mesmos, bem como arientar os profissionais envolvidos a cumprir esta obrigacdo, respeitando-se as diretrizes e normas da Politica Corporativa de Seguranga da Informagado do BNDES.').
clause_of('c085_2020_norm_0016','contrato_ocs_085_2020').
contract_legal_relation('c085_2020_norm_0016','duty_to_act','c085_2020_provider','maintain_confidentiality_of_information','if_access_to_confidential_information','general').
contract_action_target('c085_2020_norm_0016','maintain_confidentiality_of_information','customer_information').
action_type('maintain_confidentiality_of_information').
action_label('maintain_confidentiality_of_information','maintain confidentiality of information').
instance_of('c085_2020_lm_0016','duty_to_act').
instance_of('c085_2020_lm_0016','hsp_burden_or_lack').
legal_moment_source('c085_2020_lm_0016','c085_2020_norm_0016').
legal_moment_bearer('c085_2020_lm_0016','c085_2020_provider').
legal_moment_action('c085_2020_lm_0016','maintain_confidentiality_of_information').
legal_moment_condition('c085_2020_lm_0016','if_access_to_confidential_information').
legal_moment_part_of_agreement('c085_2020_lm_0016','contrato_ocs_085_2020').
document_unit_parent('c085_2020_norm_0017','c085_2020_main_00182').
contract_provenance('c085_2020_norm_0017','doc_ocs_085_2020',paragraphs([182])).
contract_provenance_page('c085_2020_norm_0017','doc_ocs_085_2020',pages([12])).
contract_clause('contrato_ocs_085_2020','c085_2020_norm_0017','CLAUSULA DECIMA TERCEIRA - SIGILO DAS INFORMACOES','Assim que solicitado pelo Gestor do Contrato, o CONTRATADO devera providenciar a assinatura, por seu representante legal e pelos profissionais que tiverem acesso a informagées sigilosas, dos Termos de Confidencialidade a serem disponibilizados pelo BNDES.').
clause_of('c085_2020_norm_0017','contrato_ocs_085_2020').
contract_legal_relation('c085_2020_norm_0017','duty_to_act','c085_2020_provider','provide_signed_confidentiality_terms','upon_customer_request','general').
contract_action_target('c085_2020_norm_0017','provide_signed_confidentiality_terms','representative_and_staff_confidentiality_terms').
action_type('provide_signed_confidentiality_terms').
action_label('provide_signed_confidentiality_terms','provide signed confidentiality terms').
instance_of('c085_2020_lm_0017','duty_to_act').
instance_of('c085_2020_lm_0017','hsp_burden_or_lack').
legal_moment_source('c085_2020_lm_0017','c085_2020_norm_0017').
legal_moment_bearer('c085_2020_lm_0017','c085_2020_provider').
legal_moment_action('c085_2020_lm_0017','provide_signed_confidentiality_terms').
legal_moment_condition('c085_2020_lm_0017','upon_customer_request').
legal_moment_part_of_agreement('c085_2020_lm_0017','contrato_ocs_085_2020').
document_unit_parent('c085_2020_norm_0018','c085_2020_main_00203').
contract_provenance('c085_2020_norm_0018','doc_ocs_085_2020',paragraphs([203])).
contract_provenance_page('c085_2020_norm_0018','doc_ocs_085_2020',pages([13])).
contract_clause('contrato_ocs_085_2020','c085_2020_norm_0018','CLAUSULA DECIMA QUINTA - CESSAO DE CONTRATO OU DE CREDITO, SUCESSAO','Paragrato Tercetro E vedada a subcontratacdo para a execugao do objeto deste Contrato.').
clause_of('c085_2020_norm_0018','contrato_ocs_085_2020').
contract_legal_relation('c085_2020_norm_0018','duty_to_omit','c085_2020_provider','subcontract_contracted_services','none','general').
contract_action_target('c085_2020_norm_0018','subcontract_contracted_services','contracted_services').
action_type('subcontract_contracted_services').
action_label('subcontract_contracted_services','subcontract contracted services').
instance_of('c085_2020_lm_0018','duty_to_omit').
instance_of('c085_2020_lm_0018','hsp_burden_or_lack').
legal_moment_source('c085_2020_lm_0018','c085_2020_norm_0018').
legal_moment_bearer('c085_2020_lm_0018','c085_2020_provider').
legal_moment_action('c085_2020_lm_0018','subcontract_contracted_services').
legal_moment_condition('c085_2020_lm_0018','none').
legal_moment_part_of_agreement('c085_2020_lm_0018','contrato_ocs_085_2020').
legal_relation_instance('c085_2020_norm_0018','duty_to_omit','c085_2020_provider','subcontract_contracted_services').
contract_risk_allocation('contrato_ocs_085_2020','risk_085_2020_001','Risco Atinente ao Tempo da Execução','Atraso na execução do objeto contratual por culpa da Contratada.','Período sem cobertura dos serviços de suporte e orientação técnica e aplicação de penalidades.','Diligência da Contratada na execução contratual.','Contratada').
contract_risk_allocation_source('risk_085_2020_001','doc_ocs_085_2020',85,101).
contract_risk_allocation('contrato_ocs_085_2020','risk_085_2020_002','Risco Atinente ao Tempo da Execução','Fatos retardadores ou impeditivos da execução do Contrato próprios do risco ordinário da atividade empresarial ou da execução.','Período sem cobertura dos serviços de suporte e orientação técnica.','Planejamento empresarial.','Contratada').
contract_risk_allocation_source('risk_085_2020_002','doc_ocs_085_2020',85,102).
contract_risk_allocation('contrato_ocs_085_2020','risk_085_2020_003','Risco Atinente ao Tempo da Execução','Atraso na execução do objeto contratual por culpa do BNDES','Período sem cobertura dos serviços de suporte e orientação técnica.','Cumprimento pelo BNDES das atividades necessárias a regular execução contratual.','BNDES').
contract_risk_allocation_source('risk_085_2020_003','doc_ocs_085_2020',85,103).
contract_risk_allocation('contrato_ocs_085_2020','risk_085_2020_004','Risco Atinente ao Tempo da Execução','Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual.','Aumento do custo do produto e/ou do serviço.','Revisão de preço.','BNDES').
contract_risk_allocation_source('risk_085_2020_004','doc_ocs_085_2020',85,104).
contract_risk_allocation('contrato_ocs_085_2020','risk_085_2020_005','Risco da Atividade Empresarial','Alteração de enquadramento tributário, em razão do resultado ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária.','Aumento ou diminuição do lucro da Contratada.','Planejamento tributário.','Contratada').
contract_risk_allocation_source('risk_085_2020_005','doc_ocs_085_2020',86,101).
contract_risk_allocation('contrato_ocs_085_2020','risk_085_2020_006','Risco da Atividade Empresarial','Variação da inflação','Aumento ou diminuição do custo do produto e/ou do serviço.','Previsão de reajuste anual.','Até o índice de reajuste: BNDES; acima do índice de reajuste: Contratada').
contract_risk_allocation_source('risk_085_2020_006','doc_ocs_085_2020',86,102).
contract_risk_allocation('contrato_ocs_085_2020','risk_085_2020_007','Risco Técnico e/ou Operacional','Impossibilidade instalação de atualização e/ou correção fornecida nos termos dos serviços de suporte, em decorrência de customização realizada pelo BNDES e/ou terceiro a seu serviço','Problemas na operação do software','Mapeamento de customizações e planejamento na implementação de melhorias do software','BNDES').
contract_risk_allocation_source('risk_085_2020_007','doc_ocs_085_2020',86,103).
contract_risk_allocation('contrato_ocs_085_2020','risk_085_2020_008','Riscos Trabalhista e Previdenciário','Responsabilização do BNDES por verbas trabalhistas e previdenciárias dos profissionais da Contratada alocados na execução do objeto contratual.','Geração de custos trabalhistas e/ou previdenciários para o BNDES, além de eventuais honorários advocatícios, multas e verbas sucumbenciais.','Ressarcimento, pela Contratada, ou retenção de pagamento e compensação com valores a esta devidos, da quantia despendida pelo BNDES.','Contratada').
contract_risk_allocation_source('risk_085_2020_008','doc_ocs_085_2020',86,104).
contract_risk_allocation('contrato_ocs_085_2020','risk_085_2020_009','Risco Tributário e Fiscal (não tributário)','Responsabilização do BNDES por recolhimento indevido em valor menor ou maior que o necessário, ou ainda de ausência de recolhimento, quando devido, sem que haja culpa do BNDES.','Débito ou crédito tributário ou fiscal (não tributário).','Ressarcimento, pela Contratada, ou retenção de pagamento e compensação com valores a esta devidos, da quantia despendida pelo BNDES.','Contratada').
contract_risk_allocation_source('risk_085_2020_009','doc_ocs_085_2020',86,105).
