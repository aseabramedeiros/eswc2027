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

% === ABox: OCS 134/2023 ===
% Fonte exclusiva: documento contratual e seus anexos; TBox congelada.
% Transcrição normalizada; OCR identificado por página. Posições reificadas selecionadas, não exaustivas.
onboarding_ontology('KOA_Service_Contract_TBox.pl','e2db51bbfa979f503f3566069a1d5c7614b84c4bb88cb116a30b46b8550f9e21').
onboarding_source('doc_ocs_134_2023','Contrato_OCS_134_2023.pdf','c47608f320fab4dbf06ff6c1b561163aa99c015a4f21a7c14774fe84924e6dd3',56).
fkm_document_for_contract('doc_ocs_134_2023','contrato_ocs_134_2023').
source_page('doc_ocs_134_2023',1,'Classificação: Documento Ostensivo (Lei n'' 13.303/2016) á1 BNDES Unidade Gestora : AJI/JULI C/GLIC3 CONTRATO OCS Nº 134/2023 CONTRATO SAP Nº 4400005464 CONTRATO DE FORNECIMENTO DE BENS QUE ENTRtE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENlrO ECONÔMICO E SOCIAL BI\\IDES E DATEN TECNOLOGIA LTDA., NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES, empresa pública federal, com sede em Brasília - DF e serviços Ino Rio de Janeiro - RJ, na Av. República do Chile, nº 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o nº 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e DATEN TECNOLOGIA LTDA., com sede em Rodovia BA 262, KM :3.5, Sentido Uruçuca - Distrito Industrial de Ilhéus, Bairro: lguape, CEP: 45658-335 - ll héus-BA, inscrito(a) no Cadastro Nacional de Pessoas Jurídicas sob o nº 04.602. 789/0001-01, doravante denominada simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 004/2023 - BNDES, autorizado em 24/03/2023, por intermédio da IP ATI/DESET nº 003/2023, de 21 /03/2023, conforme previsão orçamentária sob rubrica nº 1750100071, centro de custo nº BN30005000 - ATI/DESET, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes: CLÁUSULA PRIMEIRA - OBJETO O presente Contrato tem por objeto o fornecimento de computadores portáteis (notebooks), conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 004/2023 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e li deste Contrato. CLÁUSULA SEGUNDA - VIGÊNCIA O presente Contrato terá duração de 6 (seis) meses, a contar da data de sua assinatura. CLÁUSULA TERCEIRA - LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e li deste Contrato. 1').
source_page('doc_ocs_134_2023',2,'~~ • ..illl SNDfS Classificação: Documento Ostensivo (Lei n'' 13.303/2016) Unidade Gestora : AJI/JULI C/GLIC3 CLÁUSULA QUARTA - RECEBIMENTO DO OBJETO O BNDES efetuará o recebimento do objeto, através da Comissão de Recebimento mencionada na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo 1(Termo de Referência) deste Contrato. CLÁUSULA QUINTA - GARANTIA DOS BENS FORNECIDOS A garantia será de 36 (trinta e seis) meses, contados do recebimento definitivo dos bens em questão, salvo se a proposta (Anexo li deste Contrato) previr prazo maior, observado o disposto no Anexo 1(Termo de Referência) deste Contrato. Parágrafo Primeiro A garantia ocorrerá sem nenhum ônus para o BNDES e será prestada sob responsabilidade do CONTRATADO, inclusive quando for necessário o transporte dos bens ou ainda o traslado e a hospedagem de técnicos do CONTRATADO ou qualquer outro tipo de serviço necessário para o cumprimento da garantia. Parágrafo Segundo O CONTRATADO deverá solucionar todos os vícios e defeitos apresentados pelos bens, dentro do período de garantia, no prazo de 5 (cinco) dias a contar da data da abertura do chamado ou da retirada do equipamento, podendo substitui-los por outros bens, novos e perfeitos, que atendam às mesmas especificações estipuladas neste Contrato e em seus Anexos, no mesmo prazo para o conserto. CLÁUSULA SEXTA - PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 1.962.115,02 (um milhão e novecentos e sessenta e dois mil e cento e quinze reais e dois centavos), conforme proposta apresentada (Anexo li deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento: Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato. Parágrafo Segundo Na hipótese de o objeto ser parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis. Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO. Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo, conforme o caso: 2').
source_page('doc_ocs_134_2023',3,'~~ • ..illl SNDfS Classificação: Documento Ostensivo (Lei n'' 13.303/2016) Unidade Gestora : AJI/JULI C/GLIC3 1. complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato; ou li. reverter o excedente como lucro, sendo facultada ao BNDES a promoção de negociação com vistas a eventual prorrogação contratual. CLÁUSULA SÉTIMA - PAGAMENTO O BNDES efetuará o pagamento referente ao objeto deste Contrato, em parcela única, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTIRATADO, observado o disposto no Anexo 1(Termo de Referência) deste Instrumento. Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo - ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir - possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte do fornecimento do bem. Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso. Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento. Parágrafo Quarto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento. Parágrafo Quinto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações: 1. número da Ordem de Compra/Serviço - OCS; 3').
source_page('doc_ocs_134_2023',4,'~~ • ..illl SNDfS Classificação: Documento Osten sivo (Lei n'' 13.303/2016) Unidade Gestora: AJI/JULI C/GLIC3 li. número SAP do Contrato ; Ili. número do pedido SAP, a ser informado pelo Gestor do Cointrato ; IV. descrição detalhada do objeto executado e dos respectivos valores ; V. período de referência da execução do objeto; VI. nome e número do [CNPJ] do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual , conforme o caso ; VII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal; VIII. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao [CNPJ] constante do documento fiscal ou equivalente legal , com respectivos dígitos verificadores ; IX. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social - BNDES; X. CNPJ do tomador do serviço: 33.657.248/0001 -89 ; XI. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caiso ; XII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF; XIII. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e XIV.destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF. Parágrafo Sexto Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos , nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios. Parágrafo Sétimo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Estado diferente daquele onde se localiza o estabelecimento do BNDES adquirente do bem e destinatário da cobrança, deverá considerar a condição de não contribuinte do BNDES na emissão da nota fiscal e no recolhimento do diferencial de alíquota do ICMS, se houver. Parágrafo Oitavo O documento fiscal ou equivalente legal emitido pelo CONTRA''TADO deverá estar em conformidade com a legislação do Estado onde o CONTRATADO esteja estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitaçào, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil , especialmente no que tange à retenção de tributos , sob pena de devolução do documento e interrupção do prazo para pagamento. Parágrafo Nono Ao documento fiscal ou equivalente legal deverão ser anexados: 1. certidões de regularidade fiscal exigidas na fase de habilitação; 4').
source_page('doc_ocs_134_2023',5,'~~ • ..illl SNDfS Classificação: Documento Ostensivo (Lei n'' 13.303/2016) Unidade Gestora : AJI/JULI C/GLIC3 li. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso ; Ili. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado. Parágrafo Décimo Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES. Parágrafo Décimo Primeiro Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO. Parágrafo Décimo Segundo Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro r.ata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação. Parágrafo Décimo Terceiro Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade. CLÁUSULA OITAVA- EQUILÍBRIO ECONÔMICO-FINANCEIIFlO DO CONTRATO Considerando o prazo de vigência do presente Contrato, não se admite reajuste ou repactuação de preços, devendo o CONTRATADO arcar com eventuais elevações dos custos decorrentes de fatores ordinários, tais como alterações de acordo ou convenção coletiva de trabalho. Parágrafo Primeiro O BNDES e o CONTRATADO têm direito à revisão de preços, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, desde que ocorra fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte: 1. a revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO. Neste último caso, o CONTRATADO deverá formular ao 5').
source_page('doc_ocs_134_2023',6,'~~ • ..illl SNDfS Classificação: Documento Ostensivo (Lei n'' 13.303/2016) Unidade Gestora : AJI/JULI C/GLIC3 BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador; li. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta e do momento do pedido da revisão ; e Ili. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ie o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado. Parágrafo Segundo O CONTRATADO deverá solicitar a revisão de preços até o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que: 1. caso o fato gerador da revisão de preços ocorra com antecedência inferior a 60 (sessenta) dias do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador, para solicitar a revisão de preços ; li. o BNDES deverá analisar o pedido de revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e Ili. caso o CONTRATADO não solicite a revisão de preços nos prazos fixados acima, não fará jus à mesma, operando-se a renúncia ao seu eventual direito. CLÁUSULA NONA - MATRIZ DE RISCOS O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior ca1Pacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo 111 deste Contrato. Parágrafo Primeiro É vedada a celebração de aditivos decorrentes de eventos supe1Nenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO. CLÁUSULA DÉCIMA - GARANTIA CONTRATUAL O CONTRATADO prestará, no prazo de até 1O (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 98.105 ,751 (noventa e oito mil e cento e cinco reais e setenta e cinco centavos), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais. 6').
source_page('doc_ocs_134_2023',7,'~~ ..... BNDfS Classificação: Documento Ostensivo (Lei n'' 13.303/2016) Unidade Gestora : AJI/JULIC/GLIC3 1. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocaçào; li. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes. Ili. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes. Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES. Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso li do artigo 91 do Regulamento de Lici tações e Contratos do SISTEMA BNDES. Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, 7').
source_page('doc_ocs_134_2023',8,'~~ ..... BNDfS Classificação: Documento Ostensivo (Lei n'' 13.303/2016) Unidade Gestora : AJI/JULIC/GLIC3 dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES. Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao COI\\ITRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES. CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRtATADO Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO: 1. manter durante a vigência deste Contrato todas as condiçôes de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES; li. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação; Ili. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução; IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato; V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade; VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que venha a emitir em desacordo com a legislação aplicável. VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006; VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato; 8').
source_page('doc_ocs_134_2023',9,'~~ • ..illl SNDfS Classificação: Documento Ostensivo (Lei n'' 13.303/2016) Unidade Gestora : AJI/JULI C/GLIC3 IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato; X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento; XI. responder, em relação aos seus profissionais, por todas as despesas decorrentes da execução dos serviços, tais como: salários, seguros de acidente, taxas, impostos, contribuições, indenizações, vales-refeição, vales-transportes e outras que porventura venham a ser criadas e exigidas pelo Poder Público ou no instrumento coletivo da categoria.; XII. apresentar, em até 1O dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento - DIF não deverão divergir das constantes do documento fiscal ou equivalente legal; XIII. assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a terceiros a responsabilidade por problemas ou falhas, não estando vedada a continuidade do Contrato se sobrevier regular reorganização societária, tal como cisão, incorporação ou fusão; XIV. atender prontamente quaisquer exigências do representante do BNDES, no que diz respeito às suas necessidades. XV. prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES. XVI. notificar prontamente ao BNDES qualquer divulgação ou uso não autorizado de informações que porventura tomar conhecimento, adotando todas as medidas recomendadas pelo BNDES para remediar qualquer divulgação ou uso. XVII. informar ao BNDES toda e qualquer irregularidade observada no curso da execução contratual. Não usar, copiar, duplicar ou de alguma outra forma reproduzir ou reter todas ou quaisquer informações do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço. XVIII. identificar seus funcionários com crachás da empresa e informar os horários em que estes efetuarão os serviços no BNDES; XIX. devolver, impreterivelmente, ao término do Contrato, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES o tenha fornecido. XX. devolver ao final do Contrato recursos fornecidos pelo BNDES sob pena de indenização dos danificados ou perdidos; XXI. adotar, sempre que cabível, na execução do Contrato, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição ; 9').
source_page('doc_ocs_134_2023',10,'Classificação: Documento Ostensivo (Lei n'' 13.303/2016) á1 BNDES Unidade Gestora : AJI/JULI C/GLIC3 XXII. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos seus profissionais alocados na execução do Contrato, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES; XXIII. cumprir, durante a execução do Contrato, as leis federais, estaduais e municipais vigentes ou que entrarem em vigor, sendo a única responsável pelas infrações cometidas, convencionando-se, desde já, que o BNDES poderá. descontar de qualquer crédito da Contratada a importância correspondente a eventuais pagamentos desta natureza que venha efetuar por imposição legal; e CLÁUSULA DÉCIMA SEGUNDA - CONDUTA ÉTICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental. Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o COINTRATADO obriga-se, inclusive, a: 1. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo; li. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato; Ili. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau; IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa Anticorrupção do Sistema BNDES, assegurando-se de que seus representantes, administradores e todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios neles constantes; e V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de reduçáo da poluição. 10').
source_page('doc_ocs_134_2023',11,'~~ • ..illl SNDfS Classificação: Documento Ostensivo (Lei n'' 13.303/2016) Unidade Gestora : AJI/JULI C/GLIC3 Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção. Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos li e Ili do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé. Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa Anticorrupção do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato. Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.qov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro - RJ); e telefone (0800 702 6307). CLÁUSULA DÉCIMA TERCEIRA - SIGILO DAS INFORMAÇÔES Caso o CONTRATADO venha a ter acesso a dados, materiais, documentos e informações de natureza sigilosa, direta ou indiretamente, em decorrência da execução do objeto contratual, deverá manter o sigilo dos mesmos, bem como orientar os profissionais envolvidos a cumprir esta obrigação, respeitando-se as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES. Parágrafo Único Assim que solicitado pelo Gestor do Contrato, o CONTRATADO deverá providenciar a assinatura, por seu representante legal e pelos profissionais que tiverem acesso a informações sigilosas, dos Termos de Confidencialidade a serem disponibilizados pelo BNDES. CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas corretas de segurança :sob o aspecto técnico, jurídico e administrativo, e observar que: !.Eventual tratamento de dados em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei nº 13. 709/2018 - Lei Geral de Proteção de Dados - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular; 11').
source_page('doc_ocs_134_2023',12,'~~ • ..illl SNDfS Classificação: Documento Ostensivo (Lei n'' 13.303/2016) Unidade Gestora : AJI/JULI C/GLIC3 li.O tratamento será limitado às atividades necessárias ao atin~Jimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTA.ATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; Ili.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV.O CONTRATADO se responsabilizará como "Controlador de dados" no caso do tratamento de dados para o cumprimento de suas obrigações legais ou regulatórias, devendo obedecer aos parâmetros previstos na legislação; V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques ciibernéticos e incidentes de segurança da informação. VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados. IX.O BNDES possui direito de regresso em face do CONTRtATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais; X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais. XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este 12').
source_page('doc_ocs_134_2023',13,'~~ • ..illl SNDfS Classificação: Documento Osten sivo (Lei n'' 13.303/2016) Unidade Gestora: AJI/JULI C/GLIC3 Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas. XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponi bilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII , da Lei Geral de Proteção de Dados Pessoais. XIII.Qualquer incidente que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada. XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado , salvo quando tenha que manter a informação para o cumprimento de obrigação legal. Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem , coletarem , tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável , o BNDES será considerado "Controlador de Dados", e o CONTRATADO "Operador" ou "Processador de Dados", salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a "Controlador de Dados", inclusive para fins de sua responsabilização por eventuais danos causados. Parágrafo Segundo Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO , sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste contrato. Parágrafo Terceiro A transferência internacional de dados deve se dar em caráter excepcional e na estrita observância da legislação, especialmente, dos artigos 33 a 36 da Lei nº 13.709/2018 e nos normativos do Banco Central do Brasil relativos ao processamento e armazenamento de dados das instituições financeiras, e dependerá de autorização prévia do BNDES ao CONTRATADO. Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO , 13').
source_page('doc_ocs_134_2023',14,'~~ • ..illl SNDfS Classificação: Documento Ostensivo (Lei n'' 13.303/2016) Unidade Gestora : AJI/JULI C/GLIC3 inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal. Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação). Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei no 13.709/2018 (Lei Geral de Proteção de Dados - LGPD), bem como informar os titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima. CLÁUSULA DÉCIMA QUINTA - OBRIGAÇÕES DO BNDES Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES: 1. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato ; li. designar, como Gestor do Contrato, Flávia Tacques do Rego Monteiro, que atualmente exerce a função de Gerente da ATI/DESET/GEAT, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas; Ili. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, quem estiver substituindo na função de gerente; IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO; V. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato; VI. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa Anticorrupção do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES; VII. colocar à disposição do CONTRATADO todas as informações necessárias ao perfeito fornecimento dos bens objeto deste Contrato; e VIII. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; 14').
source_page('doc_ocs_134_2023',15,'~~ • ..illl SNDfS Classificação: Documento Ostensivo (Lei n'' 13.303/2016) Unidade Gestora : AJI/JULI C/GLIC3 b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e e) a aplicação de eventual penalidade, nos termos deste Contrato. CLÁUSULA DÉCIMA SEXTA - EQUIDADE DE GÊNERO IE VALORIZAÇÃO DA DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTBATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, trabalho infantil ou trabalho escravo, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente. Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso. Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES - Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação. CLÁUSULA DÉCIMA SÉTIMA - CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO , de qualquer títu lo de crédito em razão do mesmo. Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos: 1. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e li. manutenção de todas as condições contratuais e requisitos de habilitação originais. 15').
source_page('doc_ocs_134_2023',16,'~~ • ..illl SNDfS Classificação: Documento Ostensivo (Lei n'' 13.303/2016) Unidade Gestora : AJI/JULI C/GLIC3 Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes. Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato. CLÁUSULA DÉCIMA OITAVA- PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades: 1. advertência; li. multa, de acordo com o Anexo 1 (Termo de Referência); e Ili. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos das Empresas Integrantes do SISTEMA BNDES. Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato. Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades. Parágrafo Quinto A multa aplicada ao CONTRATADO e os preJu1zos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos. 16').
source_page('doc_ocs_134_2023',17,'~~ • ..illl SNDfS Classificação: Documento Ostensivo (Lei n'' 13.303/2016) Unidade Gestora : AJI/JULI C/GLIC3 Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013. Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo 1 (Termo de Referência). Parágrafo Oitavo A sanção prevista no inciso Ili desta Cláusula também poderá ser aplicada às sociedades ou profissionais que: 1. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos; li. tenham praticado atos ilícitos visando frustrar os objetivos da licitação; Ili. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados. CLÁUSULA DÉCIMA NONA - ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que: 1. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e li. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato). Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar. Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente. Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar. 17').
source_page('doc_ocs_134_2023',18,'~~ • ..illl SNDfS Classificação: Documento Ostensivo (Lei n'' 13.303/2016) Unidade Gestora : AJI/JULI C/GLIC3 CLÁUSULA VIGÉSIMA- EXTINÇÃO DO CONTRATO O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda: 1. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão ; li. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos; li. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais; Ili. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo; IV. quando for decretada a falência do CONTRATADO; V. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação; VI. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação; VII. caso o CONTRATADO seja declarada inidônea pela Uniüo, por Estado ou pelo Distrito Federal ; VIII. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES; IX. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual ; X. em razão da dissolução do CONTRATADO; XI. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato. Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias. Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial. 18').
source_page('doc_ocs_134_2023',19,'~~ • ..illl SNDfS Classificação: Documento Ostensivo (Lei n'' 13.303/2016) Unidade Gestora : AJI/JULI C/GLIC3 CLÁUSULA VIGÉSIMA PRIMEIRA - DISPOSIÇÕES FINAIS Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto. Parágrafo Primeiro Integram o presente Contrato: Anexo 1- Termo de Referência do Pregão Eletrônico nº 004/20213 - BNDES Anexo 11 - Proposta Anexo 111 - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Le~1al Anexo V - Termo de Confidencialidade para Profissionais Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou nevação nem impedirá as partes de exercerem os seus direitos a qualquer tempo. CLÁUSULA VIGÉSIMA SEGUNDA - FORO É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento. As folhas deste contrato foram conferidas por Márcio Oliveira ela Rocha, advogado do BNDES, por autorização do representante legal que o assina. BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES DATEN TECNOLOGIA LTDA Testemunhas: 19').
source_page('doc_ocs_134_2023',20,'Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno Unidade gestora: ATI/ DESET ANEXO 1- ESPECIFICAÇÕES TÉCNICi~S 1. OBJETO 1.1 . A presente licitação tem por objeto a aquIsIçao de 663 (seiscentos e sessenta e três) computadores portáteis (notebooks) , conforme as especificaçêíes deste Edital e de seus Anexos, observados os seguintes ITENS: idade para tratação Computadores portáteis Item 1 498 (Notebook) Computadores portáteis Item li 165 (Notebook)- exclusivo ME/EPP 2. DO BENEFÍCIO ÀS MICROEMPRESAS E EMPRESAS DE PEQUENO PORTE: 2.1. Em cumprimento ao art. 48, Ili , da Lei Complementar nº 123/2006, será reservado a participação exclusiva de microempresas, empresas de pequeno porte e equiparados (ME/EPP) , cota de 25% do quantitativo total do objeto desta contratação (Item li). 2.2. Na hipótese de não haver vencedor na cota reservada para o item 11, esta poderá ser adjudicada ao vencedor da cota principal , item 1, ou , diante de sua recusa, às licitantes remanescentes , desde que pratiquem o preço do primeiro colocado da cota principal. 2.3. A empresa que apresentar propostas para ambas as cotas , deverá ofertar o mesmo produto/marca/modelo para o referido item. 3. CONDIÇÕES GERAIS 3.1. Todos os equipamentos e componentes a serem fornecidos deverão ser novos e sem uso, sem reforma ou recondicionados , devendo estar acondicionados em suas embalagens originais de fábrica, acompanhados dos manuais de instalação em português do Brasil ou em inglês, podendo vir impressos, em mídia digital, ou disponibilizados para download no site oficial do fabricante. 3.2. Deverão ser fornecidos , em conjunto com cada equipamento ofertado, todos os acessórios, software, licenças de uso e opcionais necessários para atendimento às características definidas no escopo destas Especificações Técnicas. 3.3. Todas as licenças de software necessárias para o completo atendimento das especificações técnicas dos equipamentos deverão ser de uso perpétuo sempre que o fabricante do software comercializar nesta modalidade, ou seja, as licenças deverão se manter válidas e garantir a operação dos equipamentos mesmo após o período de garantia. 3.4. As características técnicas descritas para todos os equipamentos , dispositivos , materiais e softwares solicitados neste documento são as mínimas que devem ser atendidas pelas Licitantes. Assim sendo, podem ser oferecidos quaisquer outros de desempenho equivalentes ou superiores , desde que compatíveis com os requisitos destas Especificações Técnicas. 20').
source_page('doc_ocs_134_2023',21,'Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno Unidade gestora: ATI/ DESET 3.5. No caso de entrega na forma de lotes ou em momentos temporais distintos, todos os equipamentos entregues deverão ser da mesma paleta de cor adotada do primeiro lote de equipamentos aceitos e homologados pela comissão de recebi mento do BNDES ; 3.6. O equipamento deve pertencer, comprovadamente, à linha destinada ao mercado corporativo, não sendo aceitos equipamentos destinados ao uso doméstico ; 3.7. Todos os cabos de conexão à rede elétrica deverão seguir o padrão NBR 14136:2002. 3.8. O número de série de cada equipamento deve ser único, afixado em local visível , na parte externa do gabinete ; 3.9. Os equipamentos devem ser compatíveis com o sistema operacional Microsoft Windows 1O Professional 64bits. 3.1O. O equipamento, incluindo todas as suas peças componentes, como por exemplo: microprocessador, placa mãe, ventoinhas, fonte de alimentação, placas de vídeo e demais componentes internos necessários, deverão em condições normais de operação atender ao nível de conforto sonoro segundo a NBR 10152 ou norma equivalente internacional , avaliada segundo os parâmetros do subtipo ''Escritórios-Salas de Gerência, Salas de Projetos e de Administração'' não excedendo 35 dB(A)". 4. PROPOSTA DE PREÇOS 4.1. A Licitante deverá cotar, em valores unitários e globais , o fornecimento dos equipamentos que constituem objeto da licitação, considerando a garantia pelo período de 36 (trinta e seis) meses, acrescidos de todos os componentes , acessórios , software, licenças de uso e opcionais necessários à operação plena do conjunto, de acordo com as exigências do edital e seus anexos. 4.2. Os preços deverão ser preenchidos conforme o modelo de planilha apresentado no Anexo li do Edital. 4.3. Caberá à equipe técnica do BNDES responsável pela análise das propostas a validação dos resultados dos cálculos apresentados pela Licitante. 4.4 . As descrições constantes no Anexo li do Edital , "Planilhas de Formação de Preços", estão apresentadas em forma resumida, sendo obrigatória, portanto , a consulta às respectivas especificações neste documento, para a correta definição do material , equipamentos e serviços a serem fornecidos. 4.5. Nos preços cotados deverão estar incluídas todas as despesas com salários , encargos sociais , fiscais e comerciais , impostos, taxas e quaisquer outros tributos , quando aplicáveis. 4.6. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas , devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado , com todos os preços expressos em Reais (R$). 4.7. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos , a partir da data de abertura das propostas. 5. REQUISITOS PARA ACEITAÇÃO DA PROPOSTA 21').
source_page('doc_ocs_134_2023',22,'Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno Unidade gestora: ATI/ DESET 5.1. Serão exigidos, para aceitação da proposta, os seguintes requisitos: 5.1.1. Planilha de preços preenchida, conforme o modelo de planilha apresentado no Anexo 11 do Edital ; 5.1.2.Declaração da própria Licitante de que atende a todos os requisitos constantes nestas Especificações Técnicas , conforme modelo definido no Anexo V do Edital: Modelo de Declaração de Atendimento aos Requisitos; 5.1.3.Declaração da própria Licitante de que contratará, junto ao fabricante dos equipamentos a serem fornecidos , a garantia, nas condições definidas nestas Especificações Técnicas , conforme modelo definido no Anexo V do Edital: Modelo de Declaração de Atendimento à Garantia; 5.1 .4.Documento contendo, obrigatoriamente, a descrição detalhada com códigos do fabricante e quantidade de todos os itens ofertados em atendimento ao objeto da licitação, assim como a documentação original (maniuais, folheto de dados) , e certificações e declarações exigidas dos equipamentos ofertados (item 6.15) , para fins de comprovação dos requisitos técnicos; 5.1.5.Documentação complementar, se requisitada pela equipe técnica de apoio ao Pregoeiro ou pela Comissão , tais como catálogos , declarações do fabricante , página impressa do site do fabricante na Internet, laudos da ABNT ou de outra entidade técnica pertinente ou quaisquer outros documentos que comprovem o atendimento às especificações. 5.1.5.1. Na hipótese de conflito entre a informação sobre atendimento a requisito técnico que consta na documentação complementar e a que consta na declaração referente ao item 5.1.2, prevalecerá, para fins de análise por parte do BNDES, o disposto na documentação complementar apresentada. 5.1.6.Como condição para aceitação da proposta, a equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar consultas ao site do fabricante na Internet, com o objetivo de esclarecer dúvidas sobre as características dos equipamentos, assim como , realizar diligências com vistas a validar a conformidade aos requisitos técnicos mínimos exigidos nestas Especificações Técnicas. 6. ESPECIFICAÇÕES DOS MICROCOMPUTADORES (NOTEBOOKS) 6.1. Processador Os equipamentos deverão ser fornecidos com processador com desempenho (benchmark) igual ou superior a 7.500, sendo adotado para fins desta comparação o site público da empresa PassMark® Software Pty Ltd , www.cpubenchmark.net, na seção High End CPU Chart, tendo como base a referência "CPU Mark Rating" com a classe "CPU Class" na categoria Notebook; 6.1.1.Deverá suportar a execução de instruções em 64bits e 32bits ; 6.1.2.Deverá suportar recursos de virtualização assistida por hardware, incluindo AMO-V ou Intel VTx; 6.1.3.Deverá possuir Thermal Design Power (TOP) de no máximo 28 W; 22').
source_page('doc_ocs_134_2023',23,'Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno Unidade gestora: ATI/ DESET 6.1.4.A construção do processador deverá considerar a Litografia de no máximo 14nm (quatorze nanômetros) ; 6.1.5.A geração do processador deverá ser no mínimo a penúltima geração lançada pelo fabricante do processador. 6.2. B/0S 6.2.1 . Segurança e Atualizações 6.2.1.1. BIOS português ou inglês, em conformidade com a especificação UEFI (http://www.uefi.org). O fabricante do BIOS deverá ser membro da Unified Extensible Firmware Interface (UEFI - http://www.uefi.org/members). 6.2.1 .2. Implementação em "flash memory", em inglês ou portu!~uês, atualizável diretamente pelo microcomputador, sem requerer troca de chip, com senhas separadas para acesso do usuário comum e do administrador do equipamento, e, suportando o registro de número de série do equipamento, podendo estes números , ser lidos , remotamente via comandos DMI 2.0 ou superior. 6.2.1 .3. Proteção contra alterações não autorizadas no BIOS para mitigação do risco de contaminação por vírus de BIOS. 6.2.1.4. O BIOS deverá ser fornecida com todas as atualizações mais recentes já aplicadas. 6.2.1 .5. As atualizações do BIOS, quando necessárias, devem ser disponibilizadas no website do fabricante. 6.2.1 .6. Deve permitir que as atualizações de BIOS possam ser distribuídas e aplicadas remotamente, de maneira não assistida, através de políticas de grupo ( Group Policies Objects) do Windows. Caso contrário , a Contratada deverá fornecer software que permita a atualização de firmware/vers{fo do BIOS de forma remota (via rede) e não assistida para um único ou um conjunto específico de equipamentos. 6.2.2. Configuração 6.2.2.1. O BIOS deverá permitir a configuração da sequência de boot, de modo que seja possível iniciar o desktop a partir da placa de rede e de alguma porta USB. 6.2.3. Capacidade de Gerenciamento do Hardware 6.2.3.1. Dispõe de ferramenta de diagnóstico de saúde do hardware para, no minImo, processo de boot, módulos de memória RAM e dispositivo de armazenamento (SSD) , com execução de testes independente do estado/versão sistema operacional. O acompanhamento da execução dos testes deve ser exibido através de interface gráfica para devido acompanhamento do iusuário. 6.2.3.2. O BIOS deverá ser compatível com os modos de economia de energia do sistema operacional Microsoft Windows 1O, otimizando o consumo de energia de dispositivos como placa principal , disco rígido e monitor de vídeo. Deverá também permitir o desligamento automático do disco rígido e do monitor de vídeo após determinado tempo, e seu religamento pelo usuário através de movimento no dispositivo apontador (mouse) ou no teclado; 23').
source_page('doc_ocs_134_2023',24,'Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno Unidade gestora: ATI/ DESET 6.2.3.3. Deverá possuir recursos de controle de permissão através de senhas , uma para inicializar os notebooks e outra para acesso a alterações das configurações do BIOS. 6.3. Memória 6.3.1. Capacidade 6.3.1.1. A memória RAM física instalada deverá ser de, no mínimo, 16 (dezesseis) GB. 6.3.2. Tecnologia 6.3.3.A memória deverá ser do tipo DDR-4, com frequência de no mínimo 2.400 MHz. 6.4. Armazenamento interno 6.4.1.Unidade M.2 com interface PCle NVMe (Non-Volatile Mernory Express) e capacidade mínima de 256 GB (duzentos e cinquenta e seis gigabytes) em estado sólido (SSD); 6.4.2.Desempenho mínimo: velocidade de leitura sequencial de 1500MB/s e velocidade de gravação sequencial de 800MB/s; 6.4.3.Tempo médio entre falhas (MTBF) mínimo de: 1 (um) milhão de horas; 6.5. Interfaces de rede e conectividade 6.5.1 . Rede cabeada (LAN) 6.5.1.1. A interface de rede cabeada deve ser compatível com redes Gigabit Ethernet (1000 Mb/s) , no padrão 1000BASE-T, com conectores R,J-45 e com capacidade de autonegociação e auto-sense. Será aceito adaptador RJ45 para porta miniRJ45, desde que mantenha as funcionalidades exigidas pam a interface. 6.5.1.2. Deve suportar tráfego multicast à taxa mínima de 10Mb/s 6.5.2. Rede sem fio (WLAN) O notebookdeverá possuir dispositivo wireless integrado dual band (2,4GHz e 5GHz), com suporte aos padrões IEEE 802.11 n/ac/ax. 6.5.3. Bluetooth 6.5.3.1. O notebook deverá possuir interface Bluetooth integrada, na versão 4.0 (BLE) ou superior. 6.5.4. Portas USB 6.5.4.1. O notebook deverá possuir pelo menos 3 (três) portas USB, sendo ao menos: 6.5.4.2. 1 (um) conector USB tipo C capaz de transferir dados, vídeo e carregar o equipamento através da conexão de uma dock station. 6.5.4.3. 1 (uma) porta Tipo A versão 3.1 ou superior. 6.5.4.4. 1 (uma) porta Tipo A versão 2.0 ou superior. 24').
source_page('doc_ocs_134_2023',25,'Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno Unidade gestora: ATI/ DESET 6.5.5. Conectores de vídeo 6.5.5.1. O notebook deverá possuir uma porta HDMI para conexão a monitor externo. 6.6. Monitor 6.6.1 . Tamanho 6.6.1.1. Mínimo de 12,5" (doze polegadas e meia) e máximo de 14,5" (catorze polegadas e meia). 6.6.2. Resolução do monitor 6.6.2.1. Resolução mínima de 1920x1080 (Full HD). 6.6.2.2. Taxa de atualização mínima de 60 Hz. 6.7 . Interface de vídeo 6. 7 .1 . Placa de vídeo 6. 7 .1 .1 . Serão aceitos notebooks com placa de vídeo dedicada, integrada à placa mãe ou cujo processador principal tenha processador gráfico integrado. 6.7.2. Resolução da placa de vídeo 6.7.2.1. A interface de vídeo deverá ser capaz de fornecer para um monitor externo (HDMI) resolução mínima de 1920x1080 com qualidade de cor de 32 bpp (trinta e dois bits por pixel) , e taxa de atualização de, pelo menos , 60 Hz. 6.7.3. Memória da placa de vídeo 6.7.3.1. A interface de vídeo deverá ser capaz de utilizar sob demanda, no mínimo, 1GB (um gigabyte) de memória, podendo ser utilizada a memória principal através de alocação dinâmica. 6.8. Multimídia 6.8.1 . Entrada e saída de Áudio 6.8.1 .1 . O notebook deverá possuir entrada para microfone e saída para fone de ouvido em um conector P2 do tipo "combo". 6.8.2. Alto-falantes e microfone 6.8.2.1. O notebook deverá possuir alto-falantes estéreo e microfone embutido. 6.8.3. Controladora de som 6.8.3.1. O notebook deverá possuir controladora de áudio estéreo de alta definição (High Definition) com taxa mínima de 16 (dezesseis) bits. 6.8.4. Câmera de vídeo 6.8.4.1. O notebook deverá possuir câmera de vídeo integrada ( web cam) com resolução mínima de 720p. 25').
source_page('doc_ocs_134_2023',26,'Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno Unidade gestora: ATI/ DESET 6.9. Componentes de entrada e saída 6.9.1. Teclado 6.9.1 .1. O teclado deverá ser do tipo QWERTY, padrão ABNT--2. 6.9.1 .2. A impressão sobre as teclas deverá ser do tipo permanente, não podendo apresentar desgaste por abrasão ou uso prolongado. 6.9.1 .3. O teclado deverá possuir sistema de proteção contra derramamento de líquidos. 6.9.2. Mouse integrado 6.9.2.1. O notebook deverá possuir um mouse integrado do tipo touchpad, com resolução mínima de 290 dpi (duzentos e noventa dots per inch) na horizontal e 290 (duzentos e noventa dots per inch) dpi na vertical. 6.1 O. Segurança 6.10.1. Chip TPM 6.10.2. Deverá possuir chip de segurança Trusted Platform Module (TPM) soldado à placa mãe configurável no BIOS. O chip TPM fornecido deve ser no mínimo da versão 2.0. Devem ser fornecidos todos os drivers necessários à utilização do chip TPM. Não serão aceitos equipamentos com TPM implementados por firmware (fTPM). 6.10.3. Leitor biométrico 6.10.3.1. O notebook deverá possuir um leitor de impressão digital integrado para autenticação do usuário. 6.10.4. Tranca física 6.10.4.1. O notebook deverá possuir um orifício para conexão com tranca física do tipo Kensington ou similar. 6.11. Alimentação 6.11 .1 . Adaptador de força 6.11.1.1. Adaptador de força AC 100-240V full range , 50/60 Hz universal, com plugue de dois ou três pinos compatível com o padrão de tomadas (NBR 14136). 6.11.2. Bateria 6.11.2.1. Bateria padrão, de íon de lítio (Lithium ion) , ou superior, resistente ao "efeito memória", capaz de fornecer, pelo menos, 38 Wh (trinta e oito watt-hora) , com suporte à tecnologia de carregamento rápido (carregar 80% da bateria em até 1 hora). 6.12. Peso 6.12.1. Equipado com a bateria especificada no item 6.11.2 , o notebook deverá apresentar peso máximo de 2 kg (dois quilogramas). 6.13. Aparência visual 26').
source_page('doc_ocs_134_2023',27,'Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno Unidade gestora: ATI/ DESET 6.13.1. O notebook deve ter apresentação sóbria, destinada ao uso corporativo. Não serão aceitos efeitos de iluminação ou transparências (janelas). A paleta de cores admitida é: tons de cinza, prata ou preto. Detalhes serão admitidos, desde que discretos, sem descaracterizar a paleta predominante. 6.14. Acessórios 6.14.1 . Maleta para transporte 6.14.1.1. Para cada notebook deverá ser entregue uma maletai, pasta ou mochila própria e desenvolvida especificamente para seu transporte, com compartimentos , estofada e de cor preta, cinza ou azul. A maleta, pasta ou mochila deve possuir dimensões compatíveis com o notebook ofertado. 6.14.2. Teclado e mouse externos 6.14.2.1. Cada notebook deverá vir acompanhado de um kit composto por teclado e mouse sem fio (wireless) conectáveis ao notebook através de um único dongle USB. 6.14.2.2. O mouse deve ser do tipo óptico, de três botões e rolete ( wheel button) ou equivalente, com resolução mínima de 800 dpi (oitocentos dots per inch). 6.14.2.3. O teclado deve ser do tipo QWERTY, padrão ABNT-2 com impressão sobre as teclas do tipo permanente, não podendo apresentar desgaste por abrasão ou uso prolongado. 6.14.3. Tranca física 6.14.3.1. Para cada notebook deverá ser entregue uma tranca física, fornecida pelo mesmo fabricante do notebook ou comercializada/homologada por este fabricante, com cabo de aço reforçado de, pelo menos , um metro e meio de comprimento. 6.14.3.2. As trancas podem ser do tipo por segredo ou por chave, sendo que a chave ou segredo de uma tranca não deve ser capaz de abrir as demais trancas. 6.15. Certificações e declarações 6.15.1. Segurança física e elétrica para o usuário e instalações 6.15.1.1. Os equipamentos a serem entregues ao BNDES devem estar conformes com o requisito de "segurança para o usuário e instalações". Os licitantes deverão apresentar, em sua proposta, certificado que ateste 1esta exigência. O certificado deve ser emitido por instituição pública ou privada acreditada pelo Instituto Nacional de Metrologia, Normalização e Qualidade Industrial - INMETRO. Alternativamente, também serão aceitos certificados de atendimento a normas internacionais equivalentes , como a IEC-60950 ou a UL-60950. 6.15.1.2. O equipamento deve estar em conformidade com o padrão MIL-STD-81 OG nas seguintes categorias: 6.15.1.2.1. 501.5 - Alta Temperatura; 6.15.1.2.2. 514.6 - Vibração; 6.15.1.2.3. 516.6 - Impacto. 27').
source_page('doc_ocs_134_2023',28,'Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno Unidade gestora: ATI/ DESET 6.15.2. Responsabilidade ambiental 6.15.2.1. Os equipamentos deverão ser produzidos levando-se em conta critérios ambientais e seus respectivos impactos no seu uso e descarte. Para comprovação desses requisitos , os licitantes deverão apresentar, em sua proposta, uma das seguintes certificações: 6.15.2.1.1. EPEAT Bronze, Silver ou Gold: comprovável através do website da EPEAT - Ferramenta de avaliação ambiental para produtos eletrônicos (www.epeat.net) , registrado no Brasil , ou 6.15.2.1.2. RoHS: declaração por escrito de que os equipamentos estão conformes com a diretiva RoHS (Restriction of Certain Hazardous Substances) de restrição de certas substâncias nocivas ao meio ambiente. 6.15.2.1.3. Rótulo Ecológico para Computadores emitido pela ABNT. 6.15.2.1 .4. A comprovação do disposto no subitem 16.15.2.1 poderá também ser feita mediante apresentação de certificação emitida por instituição pública oficial , instituição acreditada, pela apresentação do relatório de conformidade ou por qualquer outro meio de prova que ateste que o bem fornecido cumpre com as exigências. 6.16. Software Básico, Sistemas e Aplicativos 6.16.1. Os equipamentos deverão estar devidamente licenciados junto à Microsoft para utilização do sistema operacional Microsoft Windows 1O Professional 64bits, no idioma português brasileiro ; 6.16.2. Devem ser fornecidas pela CONTRATADA as mídias de instalação bem como as licenças de uso originais da Microsoft, podendo ser ofertada a opção de download da imagem de instalação do site do fabricante. 6.16.3. As licenças fornecidas deverão permitir a utilização e a distribuição do sistema operacional para todos os equipamentos fornecidos por meio da utilização de uma instalação matriz (imagem) sem requerer no processo qualquer intervenção manual para digitação de seriais ou outros códigos para sua ativai;ão. 6.16.4. Deverão ser disponibilizados drivers compatíveis com o sistema operacional Microsoft Windows 1O Professional 64bits para os componentes do microcomputador; os drivers deverão ser disponibilizados em mídia USB e/ou a partir de sítio na internet; 6.16.5. O BNDES admitirá que o próprio equipamento possua um programa específico que possibilite a obtenção de cópias de segurança dos discos de instalação do software do sistema operacional , bem como dos dispositivos instalados. 7. Etiquetagem e Registro Eletrônico de Ativo 7.1. A CONTRATADA deverá, previamente à entrega dos equipamentos , realizar a etiquetagem física dos equipamentos e a gravação eletrônica na memória não volátil do equipamento (BIOS) do número de patrimônio do equipamento e de seu respectivo número de série, estes em campos distintos. 7.2. O BNDES fornecerá à CONTRATADA as etiquetas físicas com a numeração patrimonial e código de barras para a fixação nos equipamentos. Caso a CONTRATADA já disponha de 28').
source_page('doc_ocs_134_2023',29,'Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno Unidade gestora: ATI/ DESET etiquetas que atendam aos requisitos de identificação do BNDES, será facultada à CONTRATADA a adoção destes, devendo a CONTRATADA apresentar uma amostra da etiqueta para aprovação pela comissão de recebimento do BNDES. 7.3. A CONTRATADA deverá arcar com os custos de coleta das etiquetas físicas que serão fornecidas pelo BNDES. As etiquetas serão disponibilizadas para coleta na localidade do BNDES no Rio de Janeiro descrita no item 9.7.1. 7.4. As etiquetas físicas deverão ser fixadas em local de fácil acesso para o uso de leitores de código de barras. A CONTRATADA deverá apresentar e obter aprovação do BNDES do local indicado para essa fixação. 7.5. A CONTRATADA deverá providenciar e garantir a efetiva colagem das etiquetas aos chassis dos equipamentos , adotando os materiais necessários e efetivos para essa afixação, como colas especiais e/ou adicionais para este fim. 7.6 . O BNDES disponibilizará para a CONTRATADA de forma eletrônica, no formato de planilha Excel ou LibreOffice Cale, a relação de todos os números de patrimônio que deverão ser gravados e etiquetados pela CONTRATADA nos equipamentos . 7.7. A CONTRATADA deverá disponibilizar à comissão de recebimento do BNDES, por meio eletrônico, de forma consolidada, no formato de planilha Excel ou LibreOffice Cale, a relação de todos os números de série com seus respectivos números de patrimônio e notas fiscais e datas de remessa dos equipamentos fornecidos ao BNDES. 7.8. Em todas as notas fiscais de remessa, a CONTRATADA também deverá anexar a relação dos números de série e seus respectivos números de patrimônio para referência da comissão de recebimento do BNDES no momento da entrega dos equipamentos. 7.9. Caso os números de patrimônio e de série registrados nos equipamentos não sejam passíveis de coleta através da instrumentação do Windows (Windows Management lnstrumentation) , a CONTRATADA deverá fornecer software, incluindo as licenças de uso, que permita a coleta desses dados de forma remota via rede. 8. GARANTIA DOS PRODUTOS 8.1. A garantia deverá ser fornecida pelo fabricante do equipamento, pelo período de 36 (trinta e seis) meses , contados a partir da data de emissão do Termo de Recebimento Definitivo dos equipamentos entregues , abrangendo a reposição total de componentes e equipamentos em caso de defeito, incluindo as baterias , drivers e firmware, sem custo adicional para o BNDES. 8.2. O serviço de garantia deve incluir cobertura a danos acidentais como quedas , colisões, derramamento de líquidos e sobrecarga elétrica. Cada equipamento coberto pela garantia poderá acionar essa cobertura, pelo menos, uma vez ao ano. 8.2.1. Na hipótese de o fabricante do equipamento não prestar serviço de garantia com cobertura a danos acidentais, a Contratada poderá ofertar, como alternativa à esta cobertura, uma reserva técnica composta por 6% (seis por cento) do total de notebooks. A entrega dos notebooks que compõem a reserva técnica deverá ser feita em conjunto com a entrega principal e deverá observar as mesmas condições e prazos. 8.3. O serviço de garantia será prestado nas instalações do BNDES ("on site") situadas no Rio de Janeiro, em São Paulo, em Brasília e no Recife, com reposição total das peças e/ou equipamentos em caso de defeitos. Na impossibilidade de reposição de peças e/ou componentes , estes deverão ser substituídos por soluções compatíveis que não prejudiquem 29').
source_page('doc_ocs_134_2023',30,'Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno Unidade gestora: ATI/ DESET o desempenho dos equipamentos , sem custo adicional para o BNDES e mediante sua prévia aprovação. 8.4. O atendimento deverá ser realizado de segunda a sexta-feira, no horário de 9 às 19 horas , nos locais especificados no item 9.7. 8.5. Deverá ser disponibilizado telefone com ligação gratuita (do tipo 0800) ou telefone local do município do Rio de Janeiro, bem como endereço de correio eletrônico (e-mail) para registrar a abertura de chamados. 8.6. O tempo de resolução de problemas , incluindo eventuais reparos e/ou substituição de componentes , não deverá ser superior a 5 (cinco) dias úteis após a abertura do chamado. 8.7 . Havendo necessidade de retirada de equipamento das dependências do BNDES, sua substituição por equipamento com configuração igual ou superior à original deverá ocorrer no prazo máximo de 5 (cinco) dias úteis após a retirada do equipamento. 8.8. As despesas referentes aos equipamentos ou componentes substituídos, como transporte, impostos e seguros, são de responsabilidade da Contratada. 8.9. A cada abertura de chamado técnico, deverá ser apresentado ao setor de manutenção do BNDES um relatório de atendimento técnico (RAT) , com numeração para cada atendimento , constando data e hora de abertura e de conclusão, descrevendo os problemas e defeitos apresentados , bem como os procedimentos efetuados para a efetivação do reparo , em letra legível e com identificação do técnico que efetuou o reparo. 9. PRAZO, LOCAL E CONDIÇÕES DE ENTREGA E RECEBIMENTO DOS EQUIPAMENTOS 9.1. Juntamente com cada conjunto de equipamentos, deverá ser entregue uma lista em arquivo eletrônico (em formato .xls, .csv ou .txt) com o número de série ido equipamento associado. 9.2. Todos os equipamentos entregues no escopo de um mesmo Contrato deverão ser idênticos, não sendo permitida nenhuma diferença de configuração de hardware, de software e de aparência visual entre eles. 9.3. Na ocasião da entrega, deverá ser feita, junto ao BNDES, prova de procedência dos equipamentos, por intermédio da apresentação de nota fiscal , fabricados em território nacional ou para os importados que tenham sido adquiridos diretamente pela representação do fabricante estabelecida em território nacional. Para equipamentos fabricados no exterior, que tenham sido importados diretamente pela Contratada, :será obrigatório apresentar, também , o comprovante de importação emitido pela alfândega brasileira, juntamente com a comprovação da quitação do tributo estadual correspondente ou documento equivalente. Fica a critério do BNDES a comprovação, junto ao fabricante , da procedência do equipamento. 9.4. A Contratada para o item I deverá entregar, em até 45 (quarenta e cinco) dias corridos , a contar da sua convocação pelo BNDES, o quantitativo de 100 (cem) notebooks. Os 398 (trezentos e noventa e oito) notebooks restantes, poderão ser entregues em até 90 (noventa) dias corridos da referida convocação. Após cada entrega, será emitido o Termo de Recebimento Provisório correspondente à parcela entregue. 9.5. A Contratada para o item li deverá entregar todos os equipamentos em até 90 (noventa) dias corridos , a contar da sua convocação pelo BNDES. Após a entrega, será emitido o Termo de Recebimento Provisório. 30').
source_page('doc_ocs_134_2023',31,'Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno Unidade gestora: ATI/ DESET 9.6. A Contratada deverá informar a data de entrega com pelo menos 3 (três) dias úteis de antecedência. 9.7. As entregas deverão ser realizadas em dias úteis, das 1O às 17 horas (horário local) , no seguinte endereço do BNDES: 9.7.1. Edifício de Serviços do Rio de Janeiro - EDSERJ , situado à Avenida República do Chile, nº 100, Subsolo 2, Almoxarifado, Centro, Rio de Janeiro - RJ 9.8. No prazo de até 1 O (dez) dias úteis , a contar da emissão do Termo de Recebimento Provisório, a Comissão de Recebimento do BNDES avaliará urna parcela aleatória de 10% (dez por cento) do quantitativo total dos equipamentos entregues. 9.9. Caso o número de equipamentos com defeitos e não conformidades seja menor ou igual a 10% (dez por cento) da referida parcela, o quantitativo total será considerado conforme, sem prejuízo do acionamento da garantia para os eventuais equipamentos defeituosos , sendo emitido o Termo de Recebimento Definitivo. 9.1 O. Caso o quantitativo de bens a serem entregues seja considerado não conforme, ou seja, o número de equipamentos com defeitos e não conformidades s1eja maior que 10% (dez por cento) da parcela verificada, a Contratada terá o prazo de 10 (dez) dias úteis, a contar da sua convocação pelo BNDES, para substituir a totalidade dos equipamentos fornecidos. 9.10.1. A Comissão de Recebimento do BNDES avaliará, no máximo, até 2 (dois) lotes de equipamentos. Caso ambas sejam consideradas não conformes, a Contratada estará sujeita às penalidades previstas contratualmente. 9.11. Verificado o atendimento das especificações , quantidades , condições e obrigações previstas neste Termo de Referência, no Contrato e seus demais Anexos , os equipamentos serão recebidos definitivamente pela Comissão de Recebimento do BNDES, com a emissão do respectivo Termo de Recebimento Definitivo, em até 30 (trinta) dias úteis a contar do recebimento provisório, sendo observado que o recebimento definitivo do objeto: 1. constitui condição indispensável para o pagamento do valor ajustado; li. não exclui a responsabilidade do Contratado por vícios revelados posteriormente, nem pela garantia dos bens entregues ; 10. FORMA E CONDIÇÕES DE PAGAMENTO 10.1. O pagamento pelos equipamentos adquiridos será efetuado em até 1O (dez) dias úteis, a contar da emissão do respectivo Termo de Recebimento Definitivo. 10.2. Nos casos de atraso na entrega dos equipamentos (itens 9.4 e ~l.1 O) , a Contratada incorrerá em ajuste de pagamento de 0,2% (dois décimos por cento) por dia útil de atraso, sobre o valor de fornecimento dos equipamentos não entregues. 11. PENALIDADES 11.1. Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais ou legais, bem como em caso de mora, sem motivo justificado a CONTRATADA ficará sujeita às seguintes penalidades: 11.1.1. Advertência; 31').
source_page('doc_ocs_134_2023',32,'Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno Unidade gestora: ATI/ DESET 11.1.2. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor Global do respectivo Contrato, para o descumprimento de quaisquer obrigações contratuais; 11 .2. O valor total das multas aplicadas não poderá exceder a 30% (trinta por cento) do valor global do respectivo Contrato; 11.3. Em qualquer hipótese de aplicação de penalidades serão assegurados à Contratada o contraditório e a ampla defesa. 11.4. Em caso de descumprimento de qualquer das obrigações dlecorrentes da garantia dos equipamentos, a Contratada estará sujeita à abertura de Processo Administrativo Punitivo e à aplicação das penalidades cabíveis mesmo após o término da vigência contratual. 12. PRAZO DE VIGÊNCIA DOS CONTRATOS 12.1. Os Contratos a serem celebrados com as vencedoras do certame deverão ter a vigência de 6 (seis) meses, contados da assinatura do Contrato. 13. GARANTIA CONTRATUAL 13.1. A Licitante vencedora deverá prestar garantia contratual de 5% (cinco por cento) sobre o valor global de cada Contrato, em até 1O (dez) dias úteis a contar da convocação do BNDES, após a assinatura do Contrato, prorrogáveis a critério do BNDES, na modalidade que vier a escolher, dentre as previstas no §1º do art. 70 , da Lei nº 13.303/2016. 13.1.1. Por se tratar de uma contratação sem dedicação de mão-de-obra exclusiva, a garantia não necessita abranger débitos trabalhistas e previdenciários. 14. VALOR ESTIMADO 14.1. O valor estimado global é de R$ 4.964.855,61 (quatro milhões , novecentos e sessenta e quatro mil , oitocentos e cinquenta e cinco reais e setenta e um centavos) sendo o valor unitário máximo de R$ 7.488,47 (sete mil , quatrocentos e oitenta e oito reais e quarenta e sete centavos) , conforme detalhado na tabela a seguir: Valo1r Unitário Valor Total Itens Tipo Cota Descrição Quantidade Estimado Estimado Livre Computadores portáteis Item 1 498 R$ 7.488,47 R$ 3.729.258,06 Concorrência (Notebooks) Exclusivo Computadores portáteis Item li 165 R$ 7.488,47 R$ 1.235.597,55 ME/EPP (Notebooks) 32').
source_page('doc_ocs_134_2023',33,'Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno Unidade gestora: ATI/ DESET Valor Global Estimado I R$ 4.964.855,61 15. OBRIGAÇÕES ESPECIAIS DA CONTRATADA 15.1. Caberá à Contratada cumprir as disposições regulamentares pertinentes a essas especificações técnicas , ficando ainda responsável , além de outras obrigações estipuladas no respectivo Contrato , por: 15.1.1. Indicar um profissional para a função de preposto da Contratada, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais , e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES. 15.1.2. Responder, em relação aos seus profissionais , por todas as despesas decorrentes da execução dos serviços, tais como: salários, seguros de acidente, taxas, impostos , contribuições, indenizações, vales-refeição , vales-transportes e outras que porventura venham a ser criadas e exigidas pelo Poder Público ou no instrumento coletivo da categoria. 15.1.3. Ser responsável por quaisquer encargos de natureza civil , tributária, comercial , trabalhista ou previdenciária, decorrentes da execuçáo dos serviços contratados , cumprindo ao BNDES, tão somente, o pagamento do preço na forma ajustada. 15.1.4. Responder pelos danos comprovadamente causados à Administração ou a terceiros , decorrentes de sua culpa ou dolo, quando ida execução do objeto, quer sejam ocasionados por materiais, equipamentos ou mão-de-obra, em toda a área envolvida na execução dos serviços, bem como por erros ou falhas na execução ou administração dos serviços pertinentes ao objeto do contrato. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzi rá essa responsabilidade da Contratada. 15.1.5. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese , transferir a terceiros a responsabilidade por problemas ou falhas , não estando vedada a continuidade do Contrato se sobrevier regular reorganização societária, tal como cisão, incorporação ou fusão ; 15.1.6. Atender prontamente quaisquer exigências do representante do BNDES, no que diz respeito às suas necessidades. 15.1. 7. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES. 15.1.8. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização do Contrato. 15.1.9. Adotar medidas de segurança adequadas , no âmbito das atividades sob seu controle, para a manutenção do sigilo referido nestas Especificações Técnicas. 15.1.1 O. Limitar o acesso às informações aos seus gerentes , diretores e outros profissionais que estejam desempenhando ou supervisionando os trabalhos decorrentes do Contrato. 33').
source_page('doc_ocs_134_2023',34,'Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno Unidade gestora: ATI/ DESET 15.1.11. Manter sigilo relativamente ao objeto contratado, bem como sobre dados , documentos , especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES , de que venha a ter conhecimento em virtude desta contratação , bem como a respeito da execução e resultados obtidos no Contrato, inclusive após o término do seu prazo de vigência, sendo vedada a divulgação dos referidos resultados a terceiros em geral , e em especial a quaisquer meios de comunicação públicos e privados , e não divulgar ou utilizar quaisquer informações do BNDES junto a terceiros, das quais possa tomar conhecimento durante a execução do Contrato. 15.1.12. Notificar prontamente ao BNDES qualquer divulgação ou uso não autorizado de informações que porventura tomar conhecimento, adotando todas as medidas recomendadas pelo BNDES para remediar qualquer divulgação ou uso. 15.1.13. Informar ao BNDES toda e qualquer irregularidade observada no curso da execução contratual. Não usar, copiar, duplicar ou de alguma outra forma reproduzir ou reter todas ou quaisquer informações do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço. 15.1.14. Identificar seus funcionários com crachás da empresa e informar os horários em que estes efetuarão serviços no BNDES. 15.1.15. Garantir que as pessoas com acesso a qualquer parte das informações do BNDES estejam cientes de sua natureza sigilosa e da obrigaçüo relacionada a este fato. 15.1.16. Cumprir e obedecer a Política Corporativa de Segurança da Informação (PCSI) do BNDES, cuja cópia será disponibilizada para a Contratada após a assinatura do Contrato. 15.1.17. Devolver, impreterivelmente, ao término do Contrato, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha lhe fornecido. 15.1.18. Devolver ao final do Contrato recursos fornecidos pelo BNDES sob pena de indenização dos danificados ou perdidos. 15.1.19. Manter durante a vigência do Contrato todas as condições exigidas na ocasião da contratação , comprovando-as sempre que solicitado pelo BNDES. 15.1.20. Cumprir, durante a execução do Contrato, as leis federais , estaduais e municipais vigentes ou que entrarem em vigor, sendo a única responsável pelas infrações cometidas, convencionando-se, desde já, que o BNDES poderá descontar de qualquer crédito da Contratada a importância correspondente a eventuais pagamentos desta natureza que venha efetuar por imposição legal. 15.1.21. Impedir a participação, direta ou indireta, de empregado ou dirigente do BNDES e suas subsidiárias na execução do objeto do Contrato. 15.1.22. Adotar, sempre que cabível , na execução do Contrato , boas práticas de sustentabilidade ambiental , de otimização de recursos, de redução de desperdícios e de redução da poluição. 15.1.23. Responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos seus profissionais alocados na execução do Contrato, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES. 34').
source_page('doc_ocs_134_2023',35,'Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno Unidade gestora: ATI/ DESET 15.1.24. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços. 15.1.25. Manter, durante a vigência do Contrato , todas as condições de habilitação exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES. 15.1.26. Apresentar, em até 1O (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei , da alíquota que entender adequada. a) As informações inseridas na Declaração de Informações para Fornecimento - DIF não deverão divergir das constantes do documento fiscal ou equivalente legal. 35').
source_page('doc_ocs_134_2023',36,'ANEXO II — PROPOSTA TECNICA 36').
source_page('doc_ocs_134_2023',37,'BANCO NACIONAL DE DESENVOLVIMENTO ECONOMICO E SOCIAL - BNDES PREGAO ELETRONICO N° 4/2023 PID (PROCESSO INTERNO DATEN) = 0335-23 Ilhéus-BA, 19 de abril de 2023').
source_page('doc_ocs_134_2023',38,'DATEN Ao BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES PREGÃO ELETRÔNICO Nº 4/2023 INTRODUÇÃO Segue abaixo a Proposta Comercial da Daten Tecnologia Ltda., pessoa jurídica de direito privado, estabelecida na Rodovia BA 262, KM 3,5, Sentido Uruçuca - Distrito Industrial de Ilhéus, Bairro: Iguape, CEP: 45658-335 - Ilhéus-BA, inscrita no CNPJ sob o nº 04.602.789/0001-01, para o Edital do Pregão Eletrônico acima referido cujo objeto é a Aquisição de computadores portáteis (notebooks), na modalidade Pregão Eletrônico, por menor preço global, e modo de disputa aberto e fechado, com garantia 36 meses on-site, conforme os termos e condições constantes no presente Edital e seus anexos. Na certeza de estar oferecendo a melhor solução, estamos à disposição para prestar maiores esclarecimentos. Página 2 de 10 Matriz Filial Salvador Rod. BA 262 - Km 3,5 - Sentido Uruçuca - Ilhéus Rua Frederico Simões, 125 - 62 andar Distrito Industrial de Ilhéus. Edf. Liz Empresarial, Caminho das Árvores llhéus/ BA - Brasil - CEP: 45658-335 Salvador/ BA- Brasil- CEP: 41.820-774 Tel: +55 73 3222.6200 Tel: +55 71 3616.5500').
source_page('doc_ocs_134_2023',39,'DATEN Ao BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES PREGÃO ELETRÔNICO Nº 4/2023 1. PROPOSTA TÉCNICA COMERCIAL A Daten Tecnologia Ltda., CNPJ/MF n. 0 04.602.789/0001-01, apresenta a presente proposta, em conformidade com o Edital mencionado: VALOR LOTE/ MARCA/ VALOR QUANT UND DESCRIÇÃO RESUMIDA UNITÁRIO ITEM MODEU0 TOTAL (R$) (R$) NOTEBOOK, com garantia de DATEN / 01 498 UN 36 MESES ON-SITE, conforme 3.939,99 1.962.115,02 DCM4A-4 descrição em anexo. VALOR TOTAL DA PROPOSTA: R$ 1.962.115,02 (Um milhão e no''1ecentos e sessenta e dois mil e cento e quinze reais e dois centavos). CONDIÇÕES GERAIS: Validade da proposta: 60 (sessenta) dias, conforme Edital. Prazo de entrega: 45 (quarenta e cinco) dias, conforme Edital. Local de Entrega: Conforme Edital Impostos: Inclusos nos preços, conforme legislação em vigor Condições de Pagamento: 10 (dez) dias, conforme Edital Dados Bancários: Agência: - C/C:- 0 Licitante Daten Tecnologia Ltda., declara ter ciência e aceitar todas as exigências do Edital do Pregão em referência, bem como todas as condições de execução do objeto, propondo sua execução pelo valor global de R$ 3.729.024,00 (Três milhões e setecentos e vinte e nove mil e vinte e quatro reais), observado o valor unitário cotado na planilha acima. Declara, outrossim, que o valor proposto inclui todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhistas, contribuições, transporte, viagens, seguro e insumos), necessários ao cumprimento integral do objeto. Por fim, o Licitante Daten Tecnologia Ltda., informa que a validade da presente proposta é de 60 (sessenta) dias. A) Declaramos que examinamos, conhecemos e nos submetemos a todas as condições contidas no Edital deste pregão, bem como verificamos todas as especificações nele contidas, não havendo qualquer discrepância entre quaisquer informações e/ou documentos que dele fazem parte, e estamos cientes de todas as condições que possam de qualquer forma influir nos custos, assim como de qualquer despesa relativa à realização integral de seu objeto, assumindo total responsabilidade pelas informações, erros ou omissões existentes nesta proposta. Página 3 de 10 Matriz Filial Salvador Rod. BA 262 - Km 3,5 - Sentido Uruçuca - Ilhéus Rua Frederico Simões, 125 - 62 andar Distrito Industrial de Ilhéus. Edf. Liz Empresarial, Caminho das Árvores llhéus/ BA - Brasil - CEP: 45658-335 Salvador/ BA- Brasil- CEP: 41.820-774 Tel: +55 73 3222.6200 Tel: +55 71 3616.5500').
source_page('doc_ocs_134_2023',40,'DATEN B) Declaramos, ainda, que estão incluídos nos preços propostos todas as despesas relacionadas com o objeto da licitação, como impostos, fretes, seguros, taxas, encargos trabalhistas, previdenciários, sociais, fiscais e comerciais, gastos com transportes, prêmios de seguros e outras despesas decorrentes de exigência legal. O Licitante Daten Tecnologia Ltda., declara ter ciência e aceitar todas as exigências do Edital do Pregão em referência, bem como todas as condições de execução do objeto, propondo sua execução pelo valor global de R$ 1.962.115,02 (Um milhão e novecentos e sessenta e dois mil e cento e quinze reais e dois centavos), observado o valor unitário cotado na planilha acima. Declara, outrossim, que o valor proposto inclui todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhistas, contribuições, transporte, viagens, seguro e insumos), necessários ao cumprimento integral do objeto. Por fim, o Licitante Daten Tecnologia Ltda., informa que a validade ida presente proposta é de 60 (sessenta) dias. 2. INFORMAÇÕES DA LICITAr''ITE a) DADOS DA PROPONENTE: Razão Social: Daten Tecnologia Ltda. CNPJ: 04.602.789/0001-01 Inscrição Estadual: 055.890.823 NO Inscrição Municipal: 9303/001-7 Endereço: Rodovia Ilhéus-Uruçuca Rodovia BA 262, KM 3,5, Sentido Uruçuca Bairro: Distrito Industrial de Ilhéus - Iguape Cidade: Ilhéus CEP: 45.658-335 Dados Bancários: Agência:- C/C: - CONTATOS ASSUNTOS E-MAIL TELEFONES Proposta Comercial; Documentos de habilitação; Documentação ascom@daten.com.br; (71) 3616-5513 / Técnica; Disputa de Pregões; analise@daten.com.br; 5520 / 5516 Diligências; e demais assuntos analise l@daten.com.br referentes à fase de disputa. Contratos, Atas de Registro de Preços, Notas de Empenho e licitacao@daten.com. br; (71) 3616-5538 pedidos de compra, entrega de creditos@daten.com. br produtos, pagamentos. Suporte técnico, atendimento à garantia técnica, e abertura de atend imento.governo@daten.com. br 0800-605-2010 chamados Página 4 de 10 Matriz Filial Salvador Rod. BA 262 - Km 3,5 - Sentido Uruçuca - Ilhéus Rua Frederico Simões, 125 - 62 andar Distrito Industrial de Ilhéus. Edf. Liz Empresarial, Caminho das Árvores llhéus/ BA - Brasil - CEP: 45658-335 Salvador/ BA- Brasil- CEP: 41.820-774 Tel: +55 73 3222.6200 Tel: +55 71 3616.5500').
source_page('doc_ocs_134_2023',41,'DATEN OBS.: A DATEN TECNOLOGIA LTDA alerta que NÃO DEVEM SER ENVIADAS MENSAGENS PARA OS ENDEREÇOS DE E-MAIL INFORMADOS NO SICAF E NO CARTÃO DE CNPJ, pois não são e-mails de comunicação com clientes da administração pública. Os e-mails enviados para endereços diferentes dos informados acima correm o risco de não serem lidos e receberem o devido tratamento. b) DADOS DO RESPONSÁVEL LEGAL PARA ASSINATURA DO CONTRATO: Nome: José Pacheco de Oliveira Júnior Cargo/Funçãio: Diretor CPF: RG: Nacionalidade: e) ENDEREÇO PARA CORRESPONDÊNCIA: Licitante: Daten Tecnologia LTDA. Endereço: Rua Frederico Simões, n° 125, Edifício Liz Empresarial, Sala 602, Salvador - BA Bairro: Caminho das Árvores CEP: 41.820-774. 3. ESPECIFICAÇÕES TÉCNICAS DO EQUIPAMENTO ITEM 01: NOTEBOOK MARCA: DATEN MODELO: DCM4A-4 FABRICANTE: DATEN TECNOLOGIA PROCEDÊNCIA: NACIONAL (PPB) GARANTIA: 36 meses on-site Processador Os equipamentos deverão ser fornecidos com processador com desempenho (benchmark) igual ou superior a 7.500, sendo adotado para fins desta comparação o site público da empresa PassMark® Software Pty Ltd, www.cpubenchmark.net, na seção High End CPU Chart, tendo como base a referência " CPU Mark Rating" com a classe " CPU Class" na categoria Notebook; 6.1.1. Deverá suportar a execução de instruções em 64bits e 32bits; 6.1.2. Deverá suportar recursos de virtualização assistida por hardware, incluindo AMD-V ou Intel VTx; 6.1.3. Deverá possuir Thermal Design Power (TDP) de no máximo 28 W; 6.1.4. A construção do processador deverá considerar a Litografia de no máximo 14nm (quatorze nanômetros); 6.1.5. A geração do processador deverá ser no mínimo a penúltima geração lançada pelo fabricante do processador. BIOS 6.2.1. Segurança e Atualizações 6.2.1.1. BIOS português ou inglês, em conformidade com a especificação UEFI (http://www.uefi.org). O fabricante do BIOS deverá ser membro da Unified Extensible Firmware Interface (UEFI - http://www.uefi.org/members). 6.2.1.2. Implementação em "flash memory", em inglês ou português, atualizável diretamente pelo microcomputador, sem requerer troca de chip, com senhas separadas para acesso do usuário comum e do administrador do equipamento, e, suportando o registro de número de série do equipamento, podendo estes números, ser lidos, remotamente via comandos DMI 2.0 ou superior. 6.2.1.3. Proteção contra alterações não autorizadas no BIOS para mitigação do risco de contaminação por vírus de BIOS. 6.2.1.4. O BIOS deverá ser fornecida com todas as atualizações mais recentes já aplicadas. 6.2.1.5. As atualizações do BIOS, quando necessárias, devem ser disponibilizadas no website do fabricante. Página 5 de 10 Matriz Filial Salvador Rod. BA 262 - Km 3,5 - Sentido Uruçuca - Ilhéus Rua Frederico Simões, 125 - 62 andar Distrito Industrial de Ilhéus. Edf. Liz Empresarial, Caminho das Árvores llhéus/ BA - Brasil - CEP: 45658-335 Salvador/ BA- Brasil- CEP: 41.820-774 Tel: +55 73 3222.6200 Tel: +55 71 3616.5500').
source_page('doc_ocs_134_2023',42,'DATEN 6.2.1.6. Deve permitir que as atualizações de BIOS possam ser distribuídas e aplicadas remotamente, de maneira não assistida, através de políticas de grupo ( Group Policies Objects) do Windows. Caso contrário, a Contratada deverá fornecer software que permita a atualização de firmware/versão do BIIOS de forma remota (via rede) e não assistida para um único ou um conjunto específico de equipamentos. 6.2.2. Configuração 6.2.2.1. O BIOS deverá permitir a configuração da sequência de boot, de modo que seja possível iniciar o desktop a partir da placa de rede e de alguma porta USB. 6.2.3. Capacidade de Gerenciamento do Hardware 6.2.3.1. Dispõe de ferramenta de diagnóstico de saúde do hardware para, no mínimo, processo de boot, módulos de memória RAM e dispositivo de armazenamento (SSD), com execução de testes independente do estado/versão sistema operacional. O acompanhamento da execução dos testes deve ser el<ibido através de interface gráfica para devido acompanhamento do usuário. 6.2.3.2. O BIOS deverá ser compatível com os modos de economia de energiê1 do sistema operacional Microsoft Windows 10, otimizando o consumo de energia de dispositivos como placa principal, disco rígido e monitor de vídeo. Deverá também permitir o desligamento automático do disco rígido e do monitor de vídeo após determinado tempo, e seu religamento pelo usuário através de movimento no dispositivo apontador (mouse) ou no teclado; 6.2.3.3. Deverá possuir recursos de controle de permissão através de senhas, uma para inicializar os notebooks e outra para acesso a alterações das configurações do BIOS. Memória 6.3.1. Capacidade 6.3.1.1. A memória RAM física instalada deverá ser de, no mínimo, 16 (dezessieis) GB. 6.3.2. Tecnologia 6.3.3. A memória deverá ser do tipo DDR-4, com frequência de no mínimo 2.400 MHz. Armazenamento interno 6.4.1. Unidade M.2 com interface PCie NVMe (Non-Volatile Memory Express) e capacidade mínima de 256 GB (duzentos e cinquenta e seis gigabytes) em estado sólido (SSD); 6.4.2. Desempenho mínimo: velocidade de leitura sequencial de 1500MB/s e velocidade de gravação sequencial de 800MB/s; 6.4.3. Tempo médio entre falhas (MTBF) mínimo de: 1 (um) milhão de horas; Interfaces de rede e conectividade 6.5.1. Rede cabeada (LAN) 6.5.1.1. A interface de rede cabeada deve ser compatível com redes Gigabit Ethernet (1000 Mb/s), no padrão l000BASE-T, com conectores RJ-45 e com capacidade de autonegociação e auto-sense. Será aceito adaptador RJ45 para porta miniRJ45, desde que mantenha as funcionalidades exigidas para a interface. 6.5.1.2. Deve suportar tráfego multicast à taxa mínima de lOMb/s 6.5.2. Rede sem fio (WLAN) O notebook deverá possuir dispositivo wirele5s integrado dual band (2, 4GHz e 5GHz}, com suporte aos padrões IEEE 802.11 n/ac/ax. 6.5.3. Bluetooth 6.5.3.1. O notebookdeverá possuir interface Bluetooth integrada, na versão 4.0 (BLE) ou superior. 6.5.4. Portas USB 6.5.4.1. O notebookdeverá possuir pelo menos 3 (três) portas USB, sendo ao menos: 6.5.4.2. 1 (um) conector USB tipo C capaz de transferir dados, vídeo e carregar o equipamento através da conexão de uma dock station. 6.5.4.3. 1 (uma) porta Tipo A versão 3.1 ou superior. 6.5.4.4. 1 (uma) porta Tipo A versão 2.0 ou superior. 6.5.5. Conectores de vídeo 6.5.5.1. O notebookdeverá possuir uma porta HDMI para conexão a monitor externo. Monitor 6.6.1. Tamanho 6.6.1.1. Mínimo de 12,5" (doze polegadas e meia) e máximo de 14,5" (catorze polegadas e meia). 6.6.2. Resolução do monitor 6.6.2.1. Resolução mínima de 1920x1080 (Full HD). 6.6.2.2. Taxa de atualizaçifo mínima de 60 Hz. Interface de vídeo 6.7.1. Placa de vídeo 6.7.1.1. Serão aceitos notebooks com placa de vídeo dedicada, integrada 21 placa mãe ou cujo processador principal tenha processador gráfico integrado. Página 6 de 10 Matriz Filial Salvador Rod. BA 262 - Km 3,5 - Sentido Uruçuca - Ilhéus Rua Frederico Simões, 125 - 62 andar Distrito Industrial de Ilhéus. Edf. Liz Empresarial, Caminho das Árvores llhéus/ BA - Brasil - CEP: 45658-335 Salvador/ BA- Brasil- CEP: 41.820-774 Tel: +55 73 3222.6200 Tel: +55 71 3616.5500').
source_page('doc_ocs_134_2023',43,'DATEN 6.7.2. Resolução da placa de vídeo 6.7.2.1. A interface de vídeo deverá ser capaz de fornecer para um monitor externo (HDMI) resolução mínima de 1920x1080 com qualidade de cor de 32 bpp (trinta e dois bits por pixel), e taxa de atualização de, pelo menos, 60 Hz. 6.7.3. Memória da placa de vídeo 6.7.3.1. A interface de vídeo deverá ser capaz de utilizar sob demanda, no mínimo, 1GB (um gigabyte) de memória, podendo ser utilizada a memória principal através de alocação dinâmica. Multimídia 6.8.1. Entrada e saída de Áudio 6.8.1.1. O notebookdeverá possuir entrada para microfone e saída para fone de ouvido em um conector P2 do tipo "combd''. 6.8.2. Alto-falantes e microfone 6.8.2.1. O notebookdeverá possuir alto-falantes estéreo e microfone embutido. 6.8.3. Controladora de som 6.8.3.1. O notebook deverá possuir controladora de áudio estéreo de alta definição (High Definition) com taxa mínima de 16 (dezesseis) bits. 6.8.4. Câmera de vídeo 6.8.4.1. O notebook deverá possuir câmera de vídeo integrada ( web cam) com resolução mínima de 720p. Componentes de entrada e saída 6.9.1. Teclado 6.9.1.1. O teclado deverá ser do tipo QWERTY, padrão ABNT-2 . 6.9.1.2. A impressão sobre as teclas deverá ser do tipo permanente, não podendo apresentar desgaste por abrasão ou uso prolongado. 6.9.1.3. O teclado deverá possuir sistema de proteção contra derramamento de líquidos. 6.9.2. Mouse integrado 6.9.2.1. O notebook deverá possuir um mouse integrado do tipo touchpad, com resolução mínima de 290 dpi (duzentos e noventa dots per inch) na horizontal e 290 (duzentos e noventa dbts per inch) dpi na vertical. Segurança 6.10.1. Chip TPM 6.10.2. Deverá possuir chip de segurança Trusted Platform Module (TPM) soldado à placa mãe configurável no BIOS. O chip TPM fornecido deve ser no mínimo da versão 2.0. Devem ser fornecidos todos os drivers necessários à utilização do chip TPM. Não serão aceitos equipamentos com TPM implementados por firmware (fTPM). 6.10.3. Leitor biométrico 6.10.3.1. O notebookdeverá possuir um leitor de impressão digital integrado para autenticação do usuário. 6.10.4. Tranca física 6.10.4.1. O notebookdeverá possuir um orifício para conexão com tranca física do tipo Kensington ou similar. Alimentação 6.11.1. Adaptador de força 6.11.1.1. Adaptador de força AC 100-240V full range, 50/60 Hz universal, com plugue de dois ou três pinos compatível com o padrão de tomadas (NBR 14136). 6.11.2. Bateria 6.11.2.1. Bateria padrão, de íon de lítio (Lithium ion), ou superior, resistente ao "efeito memória", capaz de fornecer, pelo menos, 38 Wh (trinta e oito watt-hora), com suporte à tecnologia de carregamento rápido (carregar 80% da bateria em até 1 hora). Peso 6.12.1. Equipado com a bateria especificada no item 6.11.2, o notebookdeverá apresentar peso máximo de 2 kg (dois quilogramas). 6.13.1. O notebook deve ter apresentação sóbria, destinada ao uso corporativo. Não serão aceitos efeitos de iluminação ou transparências (janelas). A paleta de cores admitida é: tons de cinza, prata ou preto. Detalhes serão admitidos, desde que discretos, sem descaracterizar a paleta predominante. Acessórios 6.14.1. Maleta para transporte 6.14.1.1. Para cada notebook deverá ser entregue uma maleta, pasta ou mochila própria e desenvolvida especificamente para seu transporte, com compartimentos, estofada e de cor preta, cinza ou azul. A maleta, pasta ou mochila deve possuir dimensões compatíveis com o notebook ofertado. 6.14.2. Teclado e mouseexternos Página 7 de 10 Matriz Filial Salvador Rod. BA 262 - Km 3,5 - Sentido Uruçuca - Ilhéus Rua Frederico Simões, 125 - 62 andar Distrito Industrial de Ilhéus. Edf. Liz Empresarial, Caminho das Árvores llhéus/ BA - Brasil - CEP: 45658-335 Salvador/ BA- Brasil- CEP: 41.820-774 Tel: +55 73 3222.6200 Tel: +55 71 3616.5500').
source_page('doc_ocs_134_2023',44,'DATEN 6.14.2.1. Cada notebookdeverá vir acompanhado de um kit composto por teclado e mouse sem fio (wireless) conectáveis ao notebook através de um único dongle USB. 6.14.2.2. O mouse deve ser do tipo óptico, de três botões e rolete ( wheel buttion) ou equivalente, com resolução mínima de 800 dpi (oitocentos dots per inch). 6.14.2.3. O teclado deve ser do tipo QWERTY, padrão ABNT-2 com impressão sobre as teclas do tipo permanente, não podendo apresentar desgaste por abrasão ou uso prolongado. 6.14.3. Tranca física 6.14.3.1. Para cada notebook deverá ser entregue uma tranca física, fornecida pelo mesmo fabricante do notebook ou homologada por este fabricante, com cabo de aço reforçado de, pelo menos, um metro e meio de comprimento. 6.14.3.2. As trancas podem ser do tipo por segredo ou por chave, sendo que a chave ou segredo de uma tranca não deve ser capaz de abrir as demais trancas. Certificações e declarações 6.15.1. Segurança física e elétrica para o usuário e instalações 6.15.1.1. Os equipamentos a serem entregues ao BNDES devem estar conformes com o requisito de " segurança para o usuário e instalações". Os licitantes deverão apresentar, em sua proposta, certificado que ateste esta exigência. O certificado deve ser emitido por instituição pública ou privada acreditada pelo Instituto Nacional de Metrologia, Normalização e Qualidade Industrial - INMETRO. Alternativamente, também serão aceitos certificados de atendimento a normas internacionais equivalentes, como a IEC-60950 ou a UL-60950. 6.15.1.2. O equipamento deve estar em conformidade com o padrão MIL-STD-810G nas seguintes categorias: 501.5 - Alta Temperatura; 514.6 - Vibração; 516.6 - Impacto. 6.15.2. Responsabilidade ambiental 6.15.2.1. Os equipamentos deverão ser produzidos levando-se em conta critélrios ambientais e seus respectivos impactos no seu uso e descarte. Para comprovação desses requisitos, os licitantes deverão apresentar, em sua proposta, uma das seguintes certificações: EPEAT Bronze, Silver ou Gold: comprovável através do website da EPEAT - Ferramenta de avaliação ambiental para produtos eletrônicos (www.epeat.net), registrado no Brasil, ou RoHS: declaração por escrito de que os equipamentos estão conformes com a diiretiva RoHS (Restriction of Certain Hazardous Substances) de restrição de certas substâncias nocivas ao meio ambiente. Rótulo Ecológico para Computadores emitido pela ABNT. A comprovação do disposto no subitem 6.15.2.1 poderá também ser feita mediante apresentação de certificação emitida por instituição pública oficial, instituição acreditada, pela apresentação do relatório de conformidade ou por 1qualquer outro meio de prova que ateste que o bem fornecido cumpre com as exigências. Software Básico, Sistemas e Aplicativos 6.16.1. Os equipamentos deverão estar devidamente licenciados junto à Microsoft para utilização do sistema operacional Microsoft Windows 11 Professional 64bits, no idioma português br,asileiro; 6.16.2. Devem ser fornecidas pela CONTRATADA as mídias de instalação bem como as licenças de uso originais da Microsoft, podendo ser ofertada a opção de download da imagem de instalação do site do fabricante. 6.16.3. As licenças fornecidas deverão permitir a utilização e a distribuição do sistema operacional para todos os equipamentos fornecidos por meio da utilização de uma instalação matriz (imagem) sem requerer no processo qualquer intervenção manual para digitação de seriais ou outros códigos para :sua ativação. 6.16.4. Deverão ser disponibilizados drivers compatíveis com o sistema operacional Microsoft Windows 11 Professional 64bits para os componentes do microcomputador; os drivers deverão ser disponibilizados em mídia USB e/ou a partir de sítio na internet; 6.16.5. O BNDES admitirá que o próprio equipamento possua um programa específico que possibilite a obtenção de cópias de segurança dos discos de instalação do software do sistema operacional, bem como dos dispositivos instalados. TABELA IDENTIFICAÇÃO DOS COMPONENTES COMPONENTE MARCA MODELO PROCESSADOR AMD IRYZEN 3 5300U MEMORIA DATEN 16GB DDR4 2400MHz WIRELESS INTEL AX200 TECLADO E MOUSE SEM FIO DATEN 3100 (DKW0l + DMW0l) SISTEMA OPERACIONAL MICROSOFT WINDOWS 11 PROFESSIONAL Página 8 de 10 Matriz Filial Salvador Rod. BA 262 - Km 3,5 - Sentido Uruçuca - Ilhéus Rua Frederico Simões, 125 - 62 andar Distrito Industrial de Ilhéus. Edf. Liz Empresarial, Caminho das Árvores llhéus/ BA - Brasil - CEP: 45658-335 Salvador/ BA- Brasil- CEP: 41.820-774 Tel: +55 73 3222.6200 Tel: +55 71 3616.5500').
source_page('doc_ocs_134_2023',45,'DATEN 4. DECLARAÇÃO COMPLEMENTAR DO IFABRICANTE A Daten Tecnologia Ltda., inscrita no CNPJ 04.602. 789/0001-01, na qualidade de fabricante dos equipamentos, marca Daten, declara expressamente que: ► A garantia ofertada é de 36 meses on-site, para todos os equipamentos, incluídos os acessórios e componentes, com reposição de peças, mão de obra e atendimento, conforme Edital. ► A Daten disponibiliza atendimento técnico para abertura de chamados durante o período de garantia dos equipamentos ofertados no site http://www.daten.com.br/abertura-chamado.php, e-mail: atendimento.governo@daten.com.br ou DDG 0800 605 2010. ► A relação completa de assistências técnicas autorizadas pode ser conferida no site http://www.daten.com.br/assistencia-autorizada.php. ► Os serviços de atendimento técnico são de responsabilidade da Daten Tecnologia e serão prestados atendendo todos os prazos e condições estabelecidos no edital e seus anexos. ► Atende os Requisitos de Sustentabilidade, adotando práticas de sustentabilidade ambiental na execução do objeto, quando couber, conforme disposto na Instrução Normativa STI n° 01/2010, de 19 de janeiro de 2010, do Ministério do Planejamento e Gestão, conforme a seguir: o Os bens são constituídos, no todo ou em parte, por material reciclado, atóxico, biodegradável, conforme ABNT NBR 15448-1 e 1S448-2; o Observa os requisitos ambientais para a certificação do produto junto ao Instituto Nacional de Metrologia, Normalização e Qualidade Industrial - Inmetro ou instituição congênere, como produtos sustentáveis ou de menor impacto ambiental em relação aos seus similares; o Os bens não possuem substâncias perigosas em concentração acima da recomendada na diretiva RoHS (Restriction of Cert ain Hazardous Substances), tais como mercúrio (Hg), chumbo (Pb), cromo hexavalente (Cr(VI)), cádmio (Cd), bifenilpolibromados (PBBs), éteres difenil-polibromados (PBDEs), sendo seus equipamentos projetados e fabricados de acordo com a diretiva européia 2002/95/EC e do conselho sobre restrição de uso de certos tipos de substância perigosas em equipamento elétrico e eletrônico (diretiva RoHS); Página 9 de 10 Matriz Filial Salvador Rod. BA 262 - Km 3,5 - Sentido Uruçuca - Ilhéus Rua Frederico Simões, 125 - 62 andar Distrito Industrial de Ilhéus. Edf. Liz Empresarial, Caminho das Árvores llhéus/ BA - Brasil - CEP: 45658-335 Salvador/ BA- Brasil- CEP: 41.820-774 Tel: +55 73 3222.6200 Tel: +55 71 3616.5500').
source_page('doc_ocs_134_2023',46,'DATEN o Possui processo que implementa a sistemática de !logística reversa, nos termos da Lei 12.305, de 02 de agosto de 2010, Política Nacional de Resíduos Sólidos; o Adota práticas relacionadas ao uso eficiente de energia elétrica; ► Adota posturas, comportamentos e ações que promovem o bem-estar de seus públicos interno e externo, de forma a atestar sua boa prática empresarial ► Os equipamentos de marca DATEN são compatíveis com os sistemas operacionais Windows 10 e 11 e distribuições Linux, versões Red Hat, Ubuntu, Debian, Daten, entre outras (consulte o setor técnico do fabricante). ► Os equipamentos ofertados, bem como os dispositivos que o compõem, são novos, de primeiro uso e estão em fase normal de fabricação. ► Os equipamentos da marca Daten, foram projetados e fabricados de acordo com a diretiva européia 2002/95/EC e do conselho sobre restrição de uso de certos tipos de substância perigosas em equipamento elétrico e eletrônico (diretiva RoHS) bem como com os valores máximos de concentração estabelecidos pelo Comitê de Adaptação Técnica Européia (TAC), conforme mostrado a seguir: Substância Concentração Máxima Propost,a Concentração Atual Chumbo (Pb) 0,1% < 0,1% Mercúrio (Hg) 0,1% < 0,1% Cádmio (Cd) 0,01% < 0,01% Cromo hexavalente (Crcv1J) 0,1% < 0,1% Bifenilos polibromados (PBBs) 0,1% < 0,1 % Eteres difenil-polibromados (PBDEs) 0,1% < 0,1 % Ilhéus-BA, 19 de abril de 2023 1ro4.so2.1a910001 -017 ALANDY Assinado deforma dig ita l por ALANDY BARRETO BARRETO DATEN TECNOLOGIA LTOA CO NCEICAO- (QN(El(AQ:I ■ Dados: 2023.04.19 16:56:17 -03''00'' Rodovia llhéus-Uruçuca, Km 3,5, s/nº - Galpão Distrito Industrial de Ilhéus - CEP 45 .658-335 Alandy Barreto Conceição RG n° IL ILHÉUS-BAH IA _J CPF n° Supervisor Comercial Governo Página 10 de 10 Matriz Filial Salvador Rod. BA 262 - Km 3,5 - Sentido Uruçuca - Ilhéus Rua Frederico Simões, 125 - 62 andar Distrito Industrial de Ilhéus. Edf. Liz Empresarial, Caminho das Árvores llhéus/ BA - Brasil - CEP: 45658-335 Salvador/ BA- Brasil - CEP: 41.820-774 Tel: +55 73 3222.6200 Tel: +55 71 3616.5500').
source_page('doc_ocs_134_2023',47,'Classificação: Documento Controlado (Lei n'' 13.303/2016) ~ BNDES Prazo da Restrição : Até a data de publicação do edital Restrição de Acesso: Empresas do Sistema BND ES (uso no âmbito interno) e Órgãos de Controle Unidade Gestora : ATI/DESET ANEXO Ili - MATRIZ DE RISCOS Categoria do Descrição Consequência Medidas Alocação do Risco Mitigadoras Risco Atraso na execução Aumento do custo Diligência do Contratado do objeto contratual do produto e/ou do Contratado na por culpa do serviço. execução Contratado. contratual. Fatos retardadores ou Aumento do custo Planejamento Contratado impeditivos da do produto e/ou do empresarial. execução do Contrato serviço. próprios do risco ordinário da atividade empresarial ou da execução. Risco Atinente Ao Tempo da Fatos retardadores ou Aumento do custo Revisão de BNDES Execução impeditivos da do produto e/ou do preço. execução do Contrato serviço. que não estejam na sua álea ordinária, tais como fatos do príncipe , caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço do Contratado. Alteração de Aumento ou Planejamento Contratado enquadramento diminuição do lucro tributário. tributário, em razão do do Contratado. resultado ou de mudança da atividade empresarial , bem como por erro do Contratado na Risco da avaliação da hipótese Atividade de incidência Empresarial tributária. Variação da taxa de Aumento ou !Instrumentos Contratado câmbio. diminuição do fi nanceiros de custo do produto proteção e/ou do serviço. cambial (hedge). 47').
source_page('doc_ocs_134_2023',48,'Classificação: Documento Controlado (Lei n'' 13.303/2016) ~ BNDES Prazo da Restrição : Até a data de publicação do edital Restrição de Acesso: Empresas do Sistema BND ES (uso no âmbito interno) e Órgãos de Controle Unidade Gestora : ATI/DESET Elevação dos custos Aumento do custo Planejamento Contratado operacionais para o do produto e/ou do empresarial. desenvolvimento da serviço. atividade empresarial em geral e para a execução do objeto em particular, tais como aumento de preços de insumos , prestadores de serviço e mão de obra. Responsabilização do Débito ou crédito Ressarcimento, Contratado BNDES por tributário ou fiscal pelo recolhimento indevido (não tributário). Contratado, em valor menor ou ou retenção de Risco maior que o pagamento e Tributário necessário, ou ainda compensação e Fiscal (não de ausência de com valores a tributário) recolhimento , quando este devidos, devido, sem que haja da quantia culpa do BNDES. despendida pelo BNDES. 48').
source_page('doc_ocs_134_2023',49,'Classificação: Documento Control ado (conforme OS PRESI N'' 01 /2015- BNDES) á1 BNDES Prazo da Restrição : até a data da disponibilização do Aviso de Licitação para publicação Restrição de Acesso: Empresas do Sistema BNDES - Uso no Âmbito Interno Unidade Gestora: AJ1 /JULIC/GLIC3 ANEXO VI - MINUTA DE TERMO DE CONFIDENCIALIDADE DA TEN TECNOLOGIA LTDA., por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES - Contrato OCS nº 134/2023, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; 50').
source_page('doc_ocs_134_2023',50,'Classificação: Documento Control ado (conforme OS PRESI N'' 01 /2015- BNDES) á1 BNDES Prazo da Restrição : até a data da disponibilização do Aviso de Licitação para publicação Restrição de Acesso: Empresas do Sistema BNDES - Uso no Âmbito Interno Unidade Gestora: AJ1 /JULIC/GLIC3 II. Documentos relativos a estratégias econômicas, financeiras , de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Dados pessoais, especialmente de pessoa natural, independentemente do objeto do contrato envolver ou não o processamento de tais dados nos termos da Lei Geral de Proteção de Dados ; VI. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 134/2023. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 134/2023, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 134/2023, para imediata devolução às EMPRESAS DO SISTEMA BNDES , todo e qualquer material de propriedade 51').
source_page('doc_ocs_134_2023',51,'Classificação: Documento Controlado (conforme OS PRESI N'' 01 /2015- BNDES) á1 BNDES Prazo da Restrição : até a data da disponibilização do Aviso de Licitação para publicação Restrição de Acesso : Empresas do Sistema BNDES - Uso no Âmbito Interno Unidade Gestora: AJ 1/JULIC/GLIC3 deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 134/2023, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras . 52').
source_page('doc_ocs_134_2023',52,'Classificação: Documento Controlado (conforme OS PRESI N'' 01 /2015- BNDES) á1 BNDES Prazo da Restrição : até a data da disponibilização do Aviso de Licitação para publicação Restrição de Acesso: Empresas do Sistema BNDES - Uso no Âmbito Interno Unidade Gestora: AJ1 /JULIC/GLIC3 CLÁUSULA OITAVA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 134/2023. DE ACORDO, RESPONSÁVEL 53').
source_page('doc_ocs_134_2023',53,'á1 BNDES Classificação: Documento Ostensivo Unidade Gestora: AIC/DEROC ANEXO V - TERMO DE CONFIDENCIALIDADE PAR.A PROFISSIONAIS (identificação -Nome e CPF) doravante designado simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação ele serviços às EMPRESAS DO SISTEMA BNDES - Contrato OCS nº 134/2023, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e elevem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados elas EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário elo Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser ele conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO SISTEMA BNDES; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, ele marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; 53').
source_page('doc_ocs_134_2023',54,'á1 BNDES Classificação: Documento Ostensivo Unidade Gestora : AIC/DEROC III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Dados pessoais, especialmente de pessoa natural identificada ou identificável; VI. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 134/2023. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 134/2023, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 134/2023, para imediata devolução às EMPRESAS DO SISTEMA BNDES , todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. 54').
source_page('doc_ocs_134_2023',55,'á1 BNDES Classificação: Documento Osten sivo Unidade Gestora : AIC/DEROC Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº 134/2023, e abrangem as informações presentes e futuras . DE ACORDO, Rio de Janeiro, __ de _ _ _ _ _ _ _ _ _ _ de 2023 . RESPONSAVEL 55').
source_page('doc_ocs_134_2023',56,'Lista de Assinaturas Assinado por : JOSE PACHECO DE OLIVEIRA JUNIOR, 240.** *.** *-** , assinado em: 16/05/2023 Papel : Representante Legal do Fornecedor g Assinado por : ALANDY BARRETO CONCEICAO, 027. ***.* ** - **, assinado em: 16/05/2023 Papel: Testemunha g Assinado por: EDUARD,O SOARES MARTINS DOS SANTOS , 111.***.***- **, assinado em: 16/05/2023 Função: Secretário de Area Papel: Testemunha BNDES g Assinado por: DIOGO MORENO PEREIRA GOMES, 092. ***.***- **, assinado em: 16/05/2023 Função: Chefe de Departamento Papel: Chefe de Departamento BNDES g Assinado por : FERNANDO PASSERI LAVRADO , 004. ***.** *-**, assinado em: 17/05/2023 Função: Superintendente Papel: Superintendente BNDES g Sistema SMD / Trâmite: 101897').
source_page_extraction_method('doc_ocs_134_2023',36,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_134_2023',37,'ocr_english_language_model_portuguese_document').
instance_of('contrato_ocs_134_2023','legal_service_agreement').
instance_of('c134_2023_provider','agent').
instance_of('c134_2023_customer','agent').
contract('contrato_ocs_134_2023').
plays_role('c134_2023_provider','hired_service_provider_role','contrato_ocs_134_2023').
plays_role('c134_2023_customer','service_customer_role','contrato_ocs_134_2023').
contract_metadata('contrato_ocs_134_2023','numero_ocs','134/2023').
contract_metadata_source('contrato_ocs_134_2023','numero_ocs','doc_ocs_134_2023',1).
contract_metadata('contrato_ocs_134_2023','numero_sap','4400005464').
contract_metadata_source('contrato_ocs_134_2023','numero_sap','doc_ocs_134_2023',1).
contract_metadata('contrato_ocs_134_2023','contratado','DATEN TECNOLOGIA LTDA.').
contract_metadata_source('contrato_ocs_134_2023','contratado','doc_ocs_134_2023',1).
contract_metadata('contrato_ocs_134_2023','contratante','BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES').
contract_metadata_source('contrato_ocs_134_2023','contratante','doc_ocs_134_2023',1).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00001','Preambulo','á1 BNDES Unidade Gestora : AJI/JULI C/GLIC3').
clause_of('c134_2023_main_00001','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',1,'Preambulo','á1 BNDES Unidade Gestora : AJI/JULI C/GLIC3').
contract_source_location('doc_ocs_134_2023',1,pages([1])).
contract_provenance('c134_2023_main_00001','doc_ocs_134_2023',paragraphs([1])).
contract_provenance_page('c134_2023_main_00001','doc_ocs_134_2023',pages([1])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00002','Preambulo','CONTRATO SAP Nº 4400005464').
clause_of('c134_2023_main_00002','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',2,'Preambulo','CONTRATO SAP Nº 4400005464').
contract_source_location('doc_ocs_134_2023',2,pages([1])).
contract_provenance('c134_2023_main_00002','doc_ocs_134_2023',paragraphs([2])).
contract_provenance_page('c134_2023_main_00002','doc_ocs_134_2023',pages([1])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00003','Preambulo','CONTRATO DE FORNECIMENTO DE BENS QUE ENTRtE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENlrO ECONÔMICO E SOCIAL BI\\IDES E DATEN TECNOLOGIA LTDA., NA FORMA ABAIXO:').
clause_of('c134_2023_main_00003','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',3,'Preambulo','CONTRATO DE FORNECIMENTO DE BENS QUE ENTRtE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENlrO ECONÔMICO E SOCIAL BI\\IDES E DATEN TECNOLOGIA LTDA., NA FORMA ABAIXO:').
contract_source_location('doc_ocs_134_2023',3,pages([1])).
contract_provenance('c134_2023_main_00003','doc_ocs_134_2023',paragraphs([3])).
contract_provenance_page('c134_2023_main_00003','doc_ocs_134_2023',pages([1])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00004','Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES, empresa pública federal, com sede em Brasília - DF e serviços Ino Rio de Janeiro - RJ, na Av. República do Chile, nº 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o nº 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e DATEN TECNOLOGIA LTDA., com sede em Rodovia BA 262, KM :3.5, Sentido Uruçuca - Distrito Industrial de Ilhéus, Bairro: lguape, CEP: 45658-335 - ll héus-BA, inscrito(a) no Cadastro Nacional de Pessoas Jurídicas sob o nº 04.602. 789/0001-01, doravante denominada simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 004/2023 - BNDES, autorizado em 24/03/2023, por intermédio da IP ATI/DESET nº 003/2023, de 21 /03/2023, conforme previsão orçamentária sob rubrica nº 1750100071, centro de custo nº BN30005000 - ATI/DESET, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
clause_of('c134_2023_main_00004','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',4,'Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES, empresa pública federal, com sede em Brasília - DF e serviços Ino Rio de Janeiro - RJ, na Av. República do Chile, nº 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o nº 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e DATEN TECNOLOGIA LTDA., com sede em Rodovia BA 262, KM :3.5, Sentido Uruçuca - Distrito Industrial de Ilhéus, Bairro: lguape, CEP: 45658-335 - ll héus-BA, inscrito(a) no Cadastro Nacional de Pessoas Jurídicas sob o nº 04.602. 789/0001-01, doravante denominada simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 004/2023 - BNDES, autorizado em 24/03/2023, por intermédio da IP ATI/DESET nº 003/2023, de 21 /03/2023, conforme previsão orçamentária sob rubrica nº 1750100071, centro de custo nº BN30005000 - ATI/DESET, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
contract_source_location('doc_ocs_134_2023',4,pages([1])).
contract_provenance('c134_2023_main_00004','doc_ocs_134_2023',paragraphs([4])).
contract_provenance_page('c134_2023_main_00004','doc_ocs_134_2023',pages([1])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00005','CLÁUSULA PRIMEIRA - OBJETO','O presente Contrato tem por objeto o fornecimento de computadores portáteis (notebooks), conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 004/2023 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e li deste Contrato.').
clause_of('c134_2023_main_00005','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',5,'CLÁUSULA PRIMEIRA - OBJETO','O presente Contrato tem por objeto o fornecimento de computadores portáteis (notebooks), conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 004/2023 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e li deste Contrato.').
contract_source_location('doc_ocs_134_2023',5,pages([1])).
contract_provenance('c134_2023_main_00005','doc_ocs_134_2023',paragraphs([5])).
contract_provenance_page('c134_2023_main_00005','doc_ocs_134_2023',pages([1])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00006','CLÁUSULA SEGUNDA - VIGÊNCIA','O presente Contrato terá duração de 6 (seis) meses, a contar da data de sua assinatura.').
clause_of('c134_2023_main_00006','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',6,'CLÁUSULA SEGUNDA - VIGÊNCIA','O presente Contrato terá duração de 6 (seis) meses, a contar da data de sua assinatura.').
contract_source_location('doc_ocs_134_2023',6,pages([1])).
contract_provenance('c134_2023_main_00006','doc_ocs_134_2023',paragraphs([6])).
contract_provenance_page('c134_2023_main_00006','doc_ocs_134_2023',pages([1])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00007','CLÁUSULA TERCEIRA - LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e li deste Contrato.').
clause_of('c134_2023_main_00007','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',7,'CLÁUSULA TERCEIRA - LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e li deste Contrato.').
contract_source_location('doc_ocs_134_2023',7,pages([1])).
contract_provenance('c134_2023_main_00007','doc_ocs_134_2023',paragraphs([7])).
contract_provenance_page('c134_2023_main_00007','doc_ocs_134_2023',pages([1])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00008','CLÁUSULA TERCEIRA - LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','~~ • ..illl SNDfS Classificação: Documento Ostensivo (Lei n'' 13.303/2016) Unidade Gestora : AJI/JULI C/GLIC3').
clause_of('c134_2023_main_00008','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',8,'CLÁUSULA TERCEIRA - LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','~~ • ..illl SNDfS Classificação: Documento Ostensivo (Lei n'' 13.303/2016) Unidade Gestora : AJI/JULI C/GLIC3').
contract_source_location('doc_ocs_134_2023',8,pages([2])).
contract_provenance('c134_2023_main_00008','doc_ocs_134_2023',paragraphs([8])).
contract_provenance_page('c134_2023_main_00008','doc_ocs_134_2023',pages([2])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00009','CLÁUSULA QUARTA - RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através da Comissão de Recebimento mencionada na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo 1(Termo de Referência) deste Contrato.').
clause_of('c134_2023_main_00009','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',9,'CLÁUSULA QUARTA - RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através da Comissão de Recebimento mencionada na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo 1(Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_134_2023',9,pages([2])).
contract_provenance('c134_2023_main_00009','doc_ocs_134_2023',paragraphs([9])).
contract_provenance_page('c134_2023_main_00009','doc_ocs_134_2023',pages([2])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00010','CLÁUSULA QUINTA - GARANTIA DOS BENS FORNECIDOS','A garantia será de 36 (trinta e seis) meses, contados do recebimento definitivo dos bens em questão, salvo se a proposta (Anexo li deste Contrato) previr prazo maior, observado o disposto no Anexo 1(Termo de Referência) deste Contrato.').
clause_of('c134_2023_main_00010','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',10,'CLÁUSULA QUINTA - GARANTIA DOS BENS FORNECIDOS','A garantia será de 36 (trinta e seis) meses, contados do recebimento definitivo dos bens em questão, salvo se a proposta (Anexo li deste Contrato) previr prazo maior, observado o disposto no Anexo 1(Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_134_2023',10,pages([2])).
contract_provenance('c134_2023_main_00010','doc_ocs_134_2023',paragraphs([10])).
contract_provenance_page('c134_2023_main_00010','doc_ocs_134_2023',pages([2])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00011','CLÁUSULA QUINTA - GARANTIA DOS BENS FORNECIDOS','Parágrafo Primeiro A garantia ocorrerá sem nenhum ônus para o BNDES e será prestada sob responsabilidade do CONTRATADO, inclusive quando for necessário o transporte dos bens ou ainda o traslado e a hospedagem de técnicos do CONTRATADO ou qualquer outro tipo de serviço necessário para o cumprimento da garantia.').
clause_of('c134_2023_main_00011','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',11,'CLÁUSULA QUINTA - GARANTIA DOS BENS FORNECIDOS','Parágrafo Primeiro A garantia ocorrerá sem nenhum ônus para o BNDES e será prestada sob responsabilidade do CONTRATADO, inclusive quando for necessário o transporte dos bens ou ainda o traslado e a hospedagem de técnicos do CONTRATADO ou qualquer outro tipo de serviço necessário para o cumprimento da garantia.').
contract_source_location('doc_ocs_134_2023',11,pages([2])).
contract_provenance('c134_2023_main_00011','doc_ocs_134_2023',paragraphs([11])).
contract_provenance_page('c134_2023_main_00011','doc_ocs_134_2023',pages([2])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00012','CLÁUSULA QUINTA - GARANTIA DOS BENS FORNECIDOS','Parágrafo Segundo O CONTRATADO deverá solucionar todos os vícios e defeitos apresentados pelos bens, dentro do período de garantia, no prazo de 5 (cinco) dias a contar da data da abertura do chamado ou da retirada do equipamento, podendo substitui-los por outros bens, novos e perfeitos, que atendam às mesmas especificações estipuladas neste Contrato e em seus Anexos, no mesmo prazo para o conserto.').
clause_of('c134_2023_main_00012','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',12,'CLÁUSULA QUINTA - GARANTIA DOS BENS FORNECIDOS','Parágrafo Segundo O CONTRATADO deverá solucionar todos os vícios e defeitos apresentados pelos bens, dentro do período de garantia, no prazo de 5 (cinco) dias a contar da data da abertura do chamado ou da retirada do equipamento, podendo substitui-los por outros bens, novos e perfeitos, que atendam às mesmas especificações estipuladas neste Contrato e em seus Anexos, no mesmo prazo para o conserto.').
contract_source_location('doc_ocs_134_2023',12,pages([2])).
contract_provenance('c134_2023_main_00012','doc_ocs_134_2023',paragraphs([12])).
contract_provenance_page('c134_2023_main_00012','doc_ocs_134_2023',pages([2])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00013','CLÁUSULA SEXTA - PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 1.962.115,02 (um milhão e novecentos e sessenta e dois mil e cento e quinze reais e dois centavos), conforme proposta apresentada (Anexo li deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento:').
clause_of('c134_2023_main_00013','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',13,'CLÁUSULA SEXTA - PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 1.962.115,02 (um milhão e novecentos e sessenta e dois mil e cento e quinze reais e dois centavos), conforme proposta apresentada (Anexo li deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento:').
contract_source_location('doc_ocs_134_2023',13,pages([2])).
contract_provenance('c134_2023_main_00013','doc_ocs_134_2023',paragraphs([13])).
contract_provenance_page('c134_2023_main_00013','doc_ocs_134_2023',pages([2])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00014','CLÁUSULA SEXTA - PREÇO','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
clause_of('c134_2023_main_00014','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',14,'CLÁUSULA SEXTA - PREÇO','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
contract_source_location('doc_ocs_134_2023',14,pages([2])).
contract_provenance('c134_2023_main_00014','doc_ocs_134_2023',paragraphs([14])).
contract_provenance_page('c134_2023_main_00014','doc_ocs_134_2023',pages([2])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00015','CLÁUSULA SEXTA - PREÇO','Parágrafo Segundo Na hipótese de o objeto ser parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
clause_of('c134_2023_main_00015','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',15,'CLÁUSULA SEXTA - PREÇO','Parágrafo Segundo Na hipótese de o objeto ser parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
contract_source_location('doc_ocs_134_2023',15,pages([2])).
contract_provenance('c134_2023_main_00015','doc_ocs_134_2023',paragraphs([15])).
contract_provenance_page('c134_2023_main_00015','doc_ocs_134_2023',pages([2])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00016','CLÁUSULA SEXTA - PREÇO','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
clause_of('c134_2023_main_00016','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',16,'CLÁUSULA SEXTA - PREÇO','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
contract_source_location('doc_ocs_134_2023',16,pages([2])).
contract_provenance('c134_2023_main_00016','doc_ocs_134_2023',paragraphs([16])).
contract_provenance_page('c134_2023_main_00016','doc_ocs_134_2023',pages([2])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00017','CLÁUSULA SEXTA - PREÇO','Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo, conforme o caso:').
clause_of('c134_2023_main_00017','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',17,'CLÁUSULA SEXTA - PREÇO','Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo, conforme o caso:').
contract_source_location('doc_ocs_134_2023',17,pages([2])).
contract_provenance('c134_2023_main_00017','doc_ocs_134_2023',paragraphs([17])).
contract_provenance_page('c134_2023_main_00017','doc_ocs_134_2023',pages([2])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00018','CLÁUSULA SEXTA - PREÇO','~~ • ..illl SNDfS Classificação: Documento Ostensivo (Lei n'' 13.303/2016) Unidade Gestora : AJI/JULI C/GLIC3').
clause_of('c134_2023_main_00018','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',18,'CLÁUSULA SEXTA - PREÇO','~~ • ..illl SNDfS Classificação: Documento Ostensivo (Lei n'' 13.303/2016) Unidade Gestora : AJI/JULI C/GLIC3').
contract_source_location('doc_ocs_134_2023',18,pages([3])).
contract_provenance('c134_2023_main_00018','doc_ocs_134_2023',paragraphs([18])).
contract_provenance_page('c134_2023_main_00018','doc_ocs_134_2023',pages([3])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00019','CLÁUSULA SEXTA - PREÇO','1. complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato; ou li. reverter o excedente como lucro, sendo facultada ao BNDES a promoção de negociação com vistas a eventual prorrogação contratual.').
clause_of('c134_2023_main_00019','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',19,'CLÁUSULA SEXTA - PREÇO','1. complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato; ou li. reverter o excedente como lucro, sendo facultada ao BNDES a promoção de negociação com vistas a eventual prorrogação contratual.').
contract_source_location('doc_ocs_134_2023',19,pages([3])).
contract_provenance('c134_2023_main_00019','doc_ocs_134_2023',paragraphs([19])).
contract_provenance_page('c134_2023_main_00019','doc_ocs_134_2023',pages([3])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00020','CLÁUSULA SÉTIMA - PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, em parcela única, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTIRATADO, observado o disposto no Anexo 1(Termo de Referência) deste Instrumento.').
clause_of('c134_2023_main_00020','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',20,'CLÁUSULA SÉTIMA - PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, em parcela única, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTIRATADO, observado o disposto no Anexo 1(Termo de Referência) deste Instrumento.').
contract_source_location('doc_ocs_134_2023',20,pages([3])).
contract_provenance('c134_2023_main_00020','doc_ocs_134_2023',paragraphs([20])).
contract_provenance_page('c134_2023_main_00020','doc_ocs_134_2023',pages([3])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00021','CLÁUSULA SÉTIMA - PAGAMENTO','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo - ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir - possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte do fornecimento do bem.').
clause_of('c134_2023_main_00021','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',21,'CLÁUSULA SÉTIMA - PAGAMENTO','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo - ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir - possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte do fornecimento do bem.').
contract_source_location('doc_ocs_134_2023',21,pages([3])).
contract_provenance('c134_2023_main_00021','doc_ocs_134_2023',paragraphs([21])).
contract_provenance_page('c134_2023_main_00021','doc_ocs_134_2023',pages([3])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00022','CLÁUSULA SÉTIMA - PAGAMENTO','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
clause_of('c134_2023_main_00022','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',22,'CLÁUSULA SÉTIMA - PAGAMENTO','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
contract_source_location('doc_ocs_134_2023',22,pages([3])).
contract_provenance('c134_2023_main_00022','doc_ocs_134_2023',paragraphs([22])).
contract_provenance_page('c134_2023_main_00022','doc_ocs_134_2023',pages([3])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00023','CLÁUSULA SÉTIMA - PAGAMENTO','Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
clause_of('c134_2023_main_00023','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',23,'CLÁUSULA SÉTIMA - PAGAMENTO','Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
contract_source_location('doc_ocs_134_2023',23,pages([3])).
contract_provenance('c134_2023_main_00023','doc_ocs_134_2023',paragraphs([23])).
contract_provenance_page('c134_2023_main_00023','doc_ocs_134_2023',pages([3])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00024','CLÁUSULA SÉTIMA - PAGAMENTO','Parágrafo Quarto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
clause_of('c134_2023_main_00024','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',24,'CLÁUSULA SÉTIMA - PAGAMENTO','Parágrafo Quarto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
contract_source_location('doc_ocs_134_2023',24,pages([3])).
contract_provenance('c134_2023_main_00024','doc_ocs_134_2023',paragraphs([24])).
contract_provenance_page('c134_2023_main_00024','doc_ocs_134_2023',pages([3])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00025','CLÁUSULA SÉTIMA - PAGAMENTO','Parágrafo Quinto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações: 1. número da Ordem de Compra/Serviço - OCS;').
clause_of('c134_2023_main_00025','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',25,'CLÁUSULA SÉTIMA - PAGAMENTO','Parágrafo Quinto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações: 1. número da Ordem de Compra/Serviço - OCS;').
contract_source_location('doc_ocs_134_2023',25,pages([3])).
contract_provenance('c134_2023_main_00025','doc_ocs_134_2023',paragraphs([25])).
contract_provenance_page('c134_2023_main_00025','doc_ocs_134_2023',pages([3])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00026','CLÁUSULA SÉTIMA - PAGAMENTO','~~ • ..illl SNDfS Classificação: Documento Osten sivo (Lei n'' 13.303/2016)').
clause_of('c134_2023_main_00026','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',26,'CLÁUSULA SÉTIMA - PAGAMENTO','~~ • ..illl SNDfS Classificação: Documento Osten sivo (Lei n'' 13.303/2016)').
contract_source_location('doc_ocs_134_2023',26,pages([4])).
contract_provenance('c134_2023_main_00026','doc_ocs_134_2023',paragraphs([26])).
contract_provenance_page('c134_2023_main_00026','doc_ocs_134_2023',pages([4])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00027','CLÁUSULA SÉTIMA - PAGAMENTO','li. número SAP do Contrato ; Ili. número do pedido SAP, a ser informado pelo Gestor do Cointrato ;').
clause_of('c134_2023_main_00027','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',27,'CLÁUSULA SÉTIMA - PAGAMENTO','li. número SAP do Contrato ; Ili. número do pedido SAP, a ser informado pelo Gestor do Cointrato ;').
contract_source_location('doc_ocs_134_2023',27,pages([4])).
contract_provenance('c134_2023_main_00027','doc_ocs_134_2023',paragraphs([27])).
contract_provenance_page('c134_2023_main_00027','doc_ocs_134_2023',pages([4])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00028','CLÁUSULA SÉTIMA - PAGAMENTO','IV. descrição detalhada do objeto executado e dos respectivos valores ;').
clause_of('c134_2023_main_00028','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',28,'CLÁUSULA SÉTIMA - PAGAMENTO','IV. descrição detalhada do objeto executado e dos respectivos valores ;').
contract_source_location('doc_ocs_134_2023',28,pages([4])).
contract_provenance('c134_2023_main_00028','doc_ocs_134_2023',paragraphs([28])).
contract_provenance_page('c134_2023_main_00028','doc_ocs_134_2023',pages([4])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00029','CLÁUSULA SÉTIMA - PAGAMENTO','V. período de referência da execução do objeto;').
clause_of('c134_2023_main_00029','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',29,'CLÁUSULA SÉTIMA - PAGAMENTO','V. período de referência da execução do objeto;').
contract_source_location('doc_ocs_134_2023',29,pages([4])).
contract_provenance('c134_2023_main_00029','doc_ocs_134_2023',paragraphs([29])).
contract_provenance_page('c134_2023_main_00029','doc_ocs_134_2023',pages([4])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00030','CLÁUSULA SÉTIMA - PAGAMENTO','VI. nome e número do [CNPJ] do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual , conforme o caso ;').
clause_of('c134_2023_main_00030','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',30,'CLÁUSULA SÉTIMA - PAGAMENTO','VI. nome e número do [CNPJ] do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual , conforme o caso ;').
contract_source_location('doc_ocs_134_2023',30,pages([4])).
contract_provenance('c134_2023_main_00030','doc_ocs_134_2023',paragraphs([30])).
contract_provenance_page('c134_2023_main_00030','doc_ocs_134_2023',pages([4])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00031','CLÁUSULA SÉTIMA - PAGAMENTO','VII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
clause_of('c134_2023_main_00031','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',31,'CLÁUSULA SÉTIMA - PAGAMENTO','VII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_134_2023',31,pages([4])).
contract_provenance('c134_2023_main_00031','doc_ocs_134_2023',paragraphs([31])).
contract_provenance_page('c134_2023_main_00031','doc_ocs_134_2023',pages([4])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00032','CLÁUSULA SÉTIMA - PAGAMENTO','VIII. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao [CNPJ] constante do documento fiscal ou equivalente legal , com respectivos dígitos verificadores ;').
clause_of('c134_2023_main_00032','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',32,'CLÁUSULA SÉTIMA - PAGAMENTO','VIII. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao [CNPJ] constante do documento fiscal ou equivalente legal , com respectivos dígitos verificadores ;').
contract_source_location('doc_ocs_134_2023',32,pages([4])).
contract_provenance('c134_2023_main_00032','doc_ocs_134_2023',paragraphs([32])).
contract_provenance_page('c134_2023_main_00032','doc_ocs_134_2023',pages([4])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00033','CLÁUSULA SÉTIMA - PAGAMENTO','IX. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social - BNDES;').
clause_of('c134_2023_main_00033','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',33,'CLÁUSULA SÉTIMA - PAGAMENTO','IX. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social - BNDES;').
contract_source_location('doc_ocs_134_2023',33,pages([4])).
contract_provenance('c134_2023_main_00033','doc_ocs_134_2023',paragraphs([33])).
contract_provenance_page('c134_2023_main_00033','doc_ocs_134_2023',pages([4])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00034','CLÁUSULA SÉTIMA - PAGAMENTO','X. CNPJ do tomador do serviço: 33.657.248/0001 -89 ;').
clause_of('c134_2023_main_00034','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',34,'CLÁUSULA SÉTIMA - PAGAMENTO','X. CNPJ do tomador do serviço: 33.657.248/0001 -89 ;').
contract_source_location('doc_ocs_134_2023',34,pages([4])).
contract_provenance('c134_2023_main_00034','doc_ocs_134_2023',paragraphs([34])).
contract_provenance_page('c134_2023_main_00034','doc_ocs_134_2023',pages([4])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00035','CLÁUSULA SÉTIMA - PAGAMENTO','XI. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caiso ;').
clause_of('c134_2023_main_00035','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',35,'CLÁUSULA SÉTIMA - PAGAMENTO','XI. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caiso ;').
contract_source_location('doc_ocs_134_2023',35,pages([4])).
contract_provenance('c134_2023_main_00035','doc_ocs_134_2023',paragraphs([35])).
contract_provenance_page('c134_2023_main_00035','doc_ocs_134_2023',pages([4])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00036','CLÁUSULA SÉTIMA - PAGAMENTO','XII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
clause_of('c134_2023_main_00036','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',36,'CLÁUSULA SÉTIMA - PAGAMENTO','XII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
contract_source_location('doc_ocs_134_2023',36,pages([4])).
contract_provenance('c134_2023_main_00036','doc_ocs_134_2023',paragraphs([36])).
contract_provenance_page('c134_2023_main_00036','doc_ocs_134_2023',pages([4])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00037','CLÁUSULA SÉTIMA - PAGAMENTO','XIII. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e XIV.destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
clause_of('c134_2023_main_00037','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',37,'CLÁUSULA SÉTIMA - PAGAMENTO','XIII. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e XIV.destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
contract_source_location('doc_ocs_134_2023',37,pages([4])).
contract_provenance('c134_2023_main_00037','doc_ocs_134_2023',paragraphs([37])).
contract_provenance_page('c134_2023_main_00037','doc_ocs_134_2023',pages([4])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00038','CLÁUSULA SÉTIMA - PAGAMENTO','Parágrafo Sexto Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos , nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
clause_of('c134_2023_main_00038','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',38,'CLÁUSULA SÉTIMA - PAGAMENTO','Parágrafo Sexto Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos , nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
contract_source_location('doc_ocs_134_2023',38,pages([4])).
contract_provenance('c134_2023_main_00038','doc_ocs_134_2023',paragraphs([38])).
contract_provenance_page('c134_2023_main_00038','doc_ocs_134_2023',pages([4])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00039','CLÁUSULA SÉTIMA - PAGAMENTO','Parágrafo Sétimo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Estado diferente daquele onde se localiza o estabelecimento do BNDES adquirente do bem e destinatário da cobrança, deverá considerar a condição de não contribuinte do BNDES na emissão da nota fiscal e no recolhimento do diferencial de alíquota do ICMS, se houver.').
clause_of('c134_2023_main_00039','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',39,'CLÁUSULA SÉTIMA - PAGAMENTO','Parágrafo Sétimo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Estado diferente daquele onde se localiza o estabelecimento do BNDES adquirente do bem e destinatário da cobrança, deverá considerar a condição de não contribuinte do BNDES na emissão da nota fiscal e no recolhimento do diferencial de alíquota do ICMS, se houver.').
contract_source_location('doc_ocs_134_2023',39,pages([4])).
contract_provenance('c134_2023_main_00039','doc_ocs_134_2023',paragraphs([39])).
contract_provenance_page('c134_2023_main_00039','doc_ocs_134_2023',pages([4])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00040','CLÁUSULA SÉTIMA - PAGAMENTO','Parágrafo Oitavo O documento fiscal ou equivalente legal emitido pelo CONTRA''TADO deverá estar em conformidade com a legislação do Estado onde o CONTRATADO esteja estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitaçào, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil , especialmente no que tange à retenção de tributos , sob pena de devolução do documento e interrupção do prazo para pagamento.').
clause_of('c134_2023_main_00040','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',40,'CLÁUSULA SÉTIMA - PAGAMENTO','Parágrafo Oitavo O documento fiscal ou equivalente legal emitido pelo CONTRA''TADO deverá estar em conformidade com a legislação do Estado onde o CONTRATADO esteja estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitaçào, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil , especialmente no que tange à retenção de tributos , sob pena de devolução do documento e interrupção do prazo para pagamento.').
contract_source_location('doc_ocs_134_2023',40,pages([4])).
contract_provenance('c134_2023_main_00040','doc_ocs_134_2023',paragraphs([40])).
contract_provenance_page('c134_2023_main_00040','doc_ocs_134_2023',pages([4])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00041','CLÁUSULA SÉTIMA - PAGAMENTO','Parágrafo Nono Ao documento fiscal ou equivalente legal deverão ser anexados: 1. certidões de regularidade fiscal exigidas na fase de habilitação;').
clause_of('c134_2023_main_00041','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',41,'CLÁUSULA SÉTIMA - PAGAMENTO','Parágrafo Nono Ao documento fiscal ou equivalente legal deverão ser anexados: 1. certidões de regularidade fiscal exigidas na fase de habilitação;').
contract_source_location('doc_ocs_134_2023',41,pages([4])).
contract_provenance('c134_2023_main_00041','doc_ocs_134_2023',paragraphs([41])).
contract_provenance_page('c134_2023_main_00041','doc_ocs_134_2023',pages([4])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00042','CLÁUSULA SÉTIMA - PAGAMENTO','~~ • ..illl SNDfS Classificação: Documento Ostensivo (Lei n'' 13.303/2016) Unidade Gestora : AJI/JULI C/GLIC3').
clause_of('c134_2023_main_00042','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',42,'CLÁUSULA SÉTIMA - PAGAMENTO','~~ • ..illl SNDfS Classificação: Documento Ostensivo (Lei n'' 13.303/2016) Unidade Gestora : AJI/JULI C/GLIC3').
contract_source_location('doc_ocs_134_2023',42,pages([5])).
contract_provenance('c134_2023_main_00042','doc_ocs_134_2023',paragraphs([42])).
contract_provenance_page('c134_2023_main_00042','doc_ocs_134_2023',pages([5])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00043','CLÁUSULA SÉTIMA - PAGAMENTO','li. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso ; Ili. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
clause_of('c134_2023_main_00043','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',43,'CLÁUSULA SÉTIMA - PAGAMENTO','li. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso ; Ili. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
contract_source_location('doc_ocs_134_2023',43,pages([5])).
contract_provenance('c134_2023_main_00043','doc_ocs_134_2023',paragraphs([43])).
contract_provenance_page('c134_2023_main_00043','doc_ocs_134_2023',pages([5])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00044','CLÁUSULA SÉTIMA - PAGAMENTO','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado.').
clause_of('c134_2023_main_00044','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',44,'CLÁUSULA SÉTIMA - PAGAMENTO','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado.').
contract_source_location('doc_ocs_134_2023',44,pages([5])).
contract_provenance('c134_2023_main_00044','doc_ocs_134_2023',paragraphs([44])).
contract_provenance_page('c134_2023_main_00044','doc_ocs_134_2023',pages([5])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00045','CLÁUSULA SÉTIMA - PAGAMENTO','Parágrafo Décimo Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
clause_of('c134_2023_main_00045','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',45,'CLÁUSULA SÉTIMA - PAGAMENTO','Parágrafo Décimo Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
contract_source_location('doc_ocs_134_2023',45,pages([5])).
contract_provenance('c134_2023_main_00045','doc_ocs_134_2023',paragraphs([45])).
contract_provenance_page('c134_2023_main_00045','doc_ocs_134_2023',pages([5])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00046','CLÁUSULA SÉTIMA - PAGAMENTO','Parágrafo Décimo Primeiro Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
clause_of('c134_2023_main_00046','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',46,'CLÁUSULA SÉTIMA - PAGAMENTO','Parágrafo Décimo Primeiro Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
contract_source_location('doc_ocs_134_2023',46,pages([5])).
contract_provenance('c134_2023_main_00046','doc_ocs_134_2023',paragraphs([46])).
contract_provenance_page('c134_2023_main_00046','doc_ocs_134_2023',pages([5])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00047','CLÁUSULA SÉTIMA - PAGAMENTO','Parágrafo Décimo Segundo Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro r.ata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
clause_of('c134_2023_main_00047','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',47,'CLÁUSULA SÉTIMA - PAGAMENTO','Parágrafo Décimo Segundo Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro r.ata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
contract_source_location('doc_ocs_134_2023',47,pages([5])).
contract_provenance('c134_2023_main_00047','doc_ocs_134_2023',paragraphs([47])).
contract_provenance_page('c134_2023_main_00047','doc_ocs_134_2023',pages([5])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00048','CLÁUSULA SÉTIMA - PAGAMENTO','Parágrafo Décimo Terceiro Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
clause_of('c134_2023_main_00048','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',48,'CLÁUSULA SÉTIMA - PAGAMENTO','Parágrafo Décimo Terceiro Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
contract_source_location('doc_ocs_134_2023',48,pages([5])).
contract_provenance('c134_2023_main_00048','doc_ocs_134_2023',paragraphs([48])).
contract_provenance_page('c134_2023_main_00048','doc_ocs_134_2023',pages([5])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00049','CLÁUSULA OITAVA- EQUILÍBRIO ECONÔMICO-FINANCEIIFlO DO CONTRATO','Considerando o prazo de vigência do presente Contrato, não se admite reajuste ou repactuação de preços, devendo o CONTRATADO arcar com eventuais elevações dos custos decorrentes de fatores ordinários, tais como alterações de acordo ou convenção coletiva de trabalho.').
clause_of('c134_2023_main_00049','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',49,'CLÁUSULA OITAVA- EQUILÍBRIO ECONÔMICO-FINANCEIIFlO DO CONTRATO','Considerando o prazo de vigência do presente Contrato, não se admite reajuste ou repactuação de preços, devendo o CONTRATADO arcar com eventuais elevações dos custos decorrentes de fatores ordinários, tais como alterações de acordo ou convenção coletiva de trabalho.').
contract_source_location('doc_ocs_134_2023',49,pages([5])).
contract_provenance('c134_2023_main_00049','doc_ocs_134_2023',paragraphs([49])).
contract_provenance_page('c134_2023_main_00049','doc_ocs_134_2023',pages([5])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00050','CLÁUSULA OITAVA- EQUILÍBRIO ECONÔMICO-FINANCEIIFlO DO CONTRATO','Parágrafo Primeiro O BNDES e o CONTRATADO têm direito à revisão de preços, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, desde que ocorra fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte: 1. a revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO. Neste último caso, o CONTRATADO deverá formular ao').
clause_of('c134_2023_main_00050','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',50,'CLÁUSULA OITAVA- EQUILÍBRIO ECONÔMICO-FINANCEIIFlO DO CONTRATO','Parágrafo Primeiro O BNDES e o CONTRATADO têm direito à revisão de preços, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, desde que ocorra fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte: 1. a revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO. Neste último caso, o CONTRATADO deverá formular ao').
contract_source_location('doc_ocs_134_2023',50,pages([5])).
contract_provenance('c134_2023_main_00050','doc_ocs_134_2023',paragraphs([50])).
contract_provenance_page('c134_2023_main_00050','doc_ocs_134_2023',pages([5])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00051','CLÁUSULA OITAVA- EQUILÍBRIO ECONÔMICO-FINANCEIIFlO DO CONTRATO','~~ • ..illl SNDfS Classificação: Documento Ostensivo (Lei n'' 13.303/2016) Unidade Gestora : AJI/JULI C/GLIC3').
clause_of('c134_2023_main_00051','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',51,'CLÁUSULA OITAVA- EQUILÍBRIO ECONÔMICO-FINANCEIIFlO DO CONTRATO','~~ • ..illl SNDfS Classificação: Documento Ostensivo (Lei n'' 13.303/2016) Unidade Gestora : AJI/JULI C/GLIC3').
contract_source_location('doc_ocs_134_2023',51,pages([6])).
contract_provenance('c134_2023_main_00051','doc_ocs_134_2023',paragraphs([51])).
contract_provenance_page('c134_2023_main_00051','doc_ocs_134_2023',pages([6])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00052','CLÁUSULA OITAVA- EQUILÍBRIO ECONÔMICO-FINANCEIIFlO DO CONTRATO','BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador; li. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta e do momento do pedido da revisão ; e').
clause_of('c134_2023_main_00052','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',52,'CLÁUSULA OITAVA- EQUILÍBRIO ECONÔMICO-FINANCEIIFlO DO CONTRATO','BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador; li. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta e do momento do pedido da revisão ; e').
contract_source_location('doc_ocs_134_2023',52,pages([6])).
contract_provenance('c134_2023_main_00052','doc_ocs_134_2023',paragraphs([52])).
contract_provenance_page('c134_2023_main_00052','doc_ocs_134_2023',pages([6])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00053','CLÁUSULA OITAVA- EQUILÍBRIO ECONÔMICO-FINANCEIIFlO DO CONTRATO','Ili. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ie o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
clause_of('c134_2023_main_00053','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',53,'CLÁUSULA OITAVA- EQUILÍBRIO ECONÔMICO-FINANCEIIFlO DO CONTRATO','Ili. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ie o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
contract_source_location('doc_ocs_134_2023',53,pages([6])).
contract_provenance('c134_2023_main_00053','doc_ocs_134_2023',paragraphs([53])).
contract_provenance_page('c134_2023_main_00053','doc_ocs_134_2023',pages([6])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00054','CLÁUSULA OITAVA- EQUILÍBRIO ECONÔMICO-FINANCEIIFlO DO CONTRATO','Parágrafo Segundo O CONTRATADO deverá solicitar a revisão de preços até o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que: 1. caso o fato gerador da revisão de preços ocorra com antecedência inferior a 60 (sessenta) dias do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador, para solicitar a revisão de preços ; li. o BNDES deverá analisar o pedido de revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e Ili. caso o CONTRATADO não solicite a revisão de preços nos prazos fixados acima, não fará jus à mesma, operando-se a renúncia ao seu eventual direito.').
clause_of('c134_2023_main_00054','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',54,'CLÁUSULA OITAVA- EQUILÍBRIO ECONÔMICO-FINANCEIIFlO DO CONTRATO','Parágrafo Segundo O CONTRATADO deverá solicitar a revisão de preços até o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que: 1. caso o fato gerador da revisão de preços ocorra com antecedência inferior a 60 (sessenta) dias do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador, para solicitar a revisão de preços ; li. o BNDES deverá analisar o pedido de revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e Ili. caso o CONTRATADO não solicite a revisão de preços nos prazos fixados acima, não fará jus à mesma, operando-se a renúncia ao seu eventual direito.').
contract_source_location('doc_ocs_134_2023',54,pages([6])).
contract_provenance('c134_2023_main_00054','doc_ocs_134_2023',paragraphs([54])).
contract_provenance_page('c134_2023_main_00054','doc_ocs_134_2023',pages([6])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00055','CLÁUSULA NONA - MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior ca1Pacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo 111 deste Contrato.').
clause_of('c134_2023_main_00055','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',55,'CLÁUSULA NONA - MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior ca1Pacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo 111 deste Contrato.').
contract_source_location('doc_ocs_134_2023',55,pages([6])).
contract_provenance('c134_2023_main_00055','doc_ocs_134_2023',paragraphs([55])).
contract_provenance_page('c134_2023_main_00055','doc_ocs_134_2023',pages([6])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00056','CLÁUSULA NONA - MATRIZ DE RISCOS','Parágrafo Primeiro É vedada a celebração de aditivos decorrentes de eventos supe1Nenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
clause_of('c134_2023_main_00056','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',56,'CLÁUSULA NONA - MATRIZ DE RISCOS','Parágrafo Primeiro É vedada a celebração de aditivos decorrentes de eventos supe1Nenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
contract_source_location('doc_ocs_134_2023',56,pages([6])).
contract_provenance('c134_2023_main_00056','doc_ocs_134_2023',paragraphs([56])).
contract_provenance_page('c134_2023_main_00056','doc_ocs_134_2023',pages([6])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00057','CLÁUSULA DÉCIMA - GARANTIA CONTRATUAL','O CONTRATADO prestará, no prazo de até 1O (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 98.105 ,751 (noventa e oito mil e cento e cinco reais e setenta e cinco centavos), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
clause_of('c134_2023_main_00057','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',57,'CLÁUSULA DÉCIMA - GARANTIA CONTRATUAL','O CONTRATADO prestará, no prazo de até 1O (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 98.105 ,751 (noventa e oito mil e cento e cinco reais e setenta e cinco centavos), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
contract_source_location('doc_ocs_134_2023',57,pages([6])).
contract_provenance('c134_2023_main_00057','doc_ocs_134_2023',paragraphs([57])).
contract_provenance_page('c134_2023_main_00057','doc_ocs_134_2023',pages([6])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00058','CLÁUSULA DÉCIMA - GARANTIA CONTRATUAL','~~ ..... BNDfS Classificação: Documento Ostensivo (Lei n'' 13.303/2016) Unidade Gestora : AJI/JULIC/GLIC3').
clause_of('c134_2023_main_00058','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',58,'CLÁUSULA DÉCIMA - GARANTIA CONTRATUAL','~~ ..... BNDfS Classificação: Documento Ostensivo (Lei n'' 13.303/2016) Unidade Gestora : AJI/JULIC/GLIC3').
contract_source_location('doc_ocs_134_2023',58,pages([7])).
contract_provenance('c134_2023_main_00058','doc_ocs_134_2023',paragraphs([58])).
contract_provenance_page('c134_2023_main_00058','doc_ocs_134_2023',pages([7])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00059','CLÁUSULA DÉCIMA - GARANTIA CONTRATUAL','1. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocaçào; li. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes. Ili. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente:').
clause_of('c134_2023_main_00059','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',59,'CLÁUSULA DÉCIMA - GARANTIA CONTRATUAL','1. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocaçào; li. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes. Ili. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente:').
contract_source_location('doc_ocs_134_2023',59,pages([7])).
contract_provenance('c134_2023_main_00059','doc_ocs_134_2023',paragraphs([59])).
contract_provenance_page('c134_2023_main_00059','doc_ocs_134_2023',pages([7])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00060','CLÁUSULA DÉCIMA - GARANTIA CONTRATUAL','a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
clause_of('c134_2023_main_00060','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',60,'CLÁUSULA DÉCIMA - GARANTIA CONTRATUAL','a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
contract_source_location('doc_ocs_134_2023',60,pages([7])).
contract_provenance('c134_2023_main_00060','doc_ocs_134_2023',paragraphs([60])).
contract_provenance_page('c134_2023_main_00060','doc_ocs_134_2023',pages([7])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00061','CLÁUSULA DÉCIMA - GARANTIA CONTRATUAL','Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
clause_of('c134_2023_main_00061','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',61,'CLÁUSULA DÉCIMA - GARANTIA CONTRATUAL','Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
contract_source_location('doc_ocs_134_2023',61,pages([7])).
contract_provenance('c134_2023_main_00061','doc_ocs_134_2023',paragraphs([61])).
contract_provenance_page('c134_2023_main_00061','doc_ocs_134_2023',pages([7])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00062','CLÁUSULA DÉCIMA - GARANTIA CONTRATUAL','Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso li do artigo 91 do Regulamento de Lici tações e Contratos do SISTEMA BNDES.').
clause_of('c134_2023_main_00062','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',62,'CLÁUSULA DÉCIMA - GARANTIA CONTRATUAL','Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso li do artigo 91 do Regulamento de Lici tações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_134_2023',62,pages([7])).
contract_provenance('c134_2023_main_00062','doc_ocs_134_2023',paragraphs([62])).
contract_provenance_page('c134_2023_main_00062','doc_ocs_134_2023',pages([7])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00063','CLÁUSULA DÉCIMA - GARANTIA CONTRATUAL','Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual,').
clause_of('c134_2023_main_00063','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',63,'CLÁUSULA DÉCIMA - GARANTIA CONTRATUAL','Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual,').
contract_source_location('doc_ocs_134_2023',63,pages([7])).
contract_provenance('c134_2023_main_00063','doc_ocs_134_2023',paragraphs([63])).
contract_provenance_page('c134_2023_main_00063','doc_ocs_134_2023',pages([7])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00064','CLÁUSULA DÉCIMA - GARANTIA CONTRATUAL','~~ ..... BNDfS Classificação: Documento Ostensivo (Lei n'' 13.303/2016) Unidade Gestora : AJI/JULIC/GLIC3').
clause_of('c134_2023_main_00064','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',64,'CLÁUSULA DÉCIMA - GARANTIA CONTRATUAL','~~ ..... BNDfS Classificação: Documento Ostensivo (Lei n'' 13.303/2016) Unidade Gestora : AJI/JULIC/GLIC3').
contract_source_location('doc_ocs_134_2023',64,pages([8])).
contract_provenance('c134_2023_main_00064','doc_ocs_134_2023',paragraphs([64])).
contract_provenance_page('c134_2023_main_00064','doc_ocs_134_2023',pages([8])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00065','CLÁUSULA DÉCIMA - GARANTIA CONTRATUAL','dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES.').
clause_of('c134_2023_main_00065','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',65,'CLÁUSULA DÉCIMA - GARANTIA CONTRATUAL','dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES.').
contract_source_location('doc_ocs_134_2023',65,pages([8])).
contract_provenance('c134_2023_main_00065','doc_ocs_134_2023',paragraphs([65])).
contract_provenance_page('c134_2023_main_00065','doc_ocs_134_2023',pages([8])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00066','CLÁUSULA DÉCIMA - GARANTIA CONTRATUAL','Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao COI\\ITRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.').
clause_of('c134_2023_main_00066','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',66,'CLÁUSULA DÉCIMA - GARANTIA CONTRATUAL','Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao COI\\ITRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.').
contract_source_location('doc_ocs_134_2023',66,pages([8])).
contract_provenance('c134_2023_main_00066','doc_ocs_134_2023',paragraphs([66])).
contract_provenance_page('c134_2023_main_00066','doc_ocs_134_2023',pages([8])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00067','CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRtATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO: 1. manter durante a vigência deste Contrato todas as condiçôes de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES; li. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação; Ili. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução;').
clause_of('c134_2023_main_00067','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',67,'CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRtATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO: 1. manter durante a vigência deste Contrato todas as condiçôes de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES; li. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação; Ili. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução;').
contract_source_location('doc_ocs_134_2023',67,pages([8])).
contract_provenance('c134_2023_main_00067','doc_ocs_134_2023',paragraphs([67])).
contract_provenance_page('c134_2023_main_00067','doc_ocs_134_2023',pages([8])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00068','CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRtATADO','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
clause_of('c134_2023_main_00068','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',68,'CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRtATADO','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
contract_source_location('doc_ocs_134_2023',68,pages([8])).
contract_provenance('c134_2023_main_00068','doc_ocs_134_2023',paragraphs([68])).
contract_provenance_page('c134_2023_main_00068','doc_ocs_134_2023',pages([8])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00069','CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRtATADO','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
clause_of('c134_2023_main_00069','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',69,'CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRtATADO','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
contract_source_location('doc_ocs_134_2023',69,pages([8])).
contract_provenance('c134_2023_main_00069','doc_ocs_134_2023',paragraphs([69])).
contract_provenance_page('c134_2023_main_00069','doc_ocs_134_2023',pages([8])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00070','CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRtATADO','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que venha a emitir em desacordo com a legislação aplicável.').
clause_of('c134_2023_main_00070','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',70,'CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRtATADO','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que venha a emitir em desacordo com a legislação aplicável.').
contract_source_location('doc_ocs_134_2023',70,pages([8])).
contract_provenance('c134_2023_main_00070','doc_ocs_134_2023',paragraphs([70])).
contract_provenance_page('c134_2023_main_00070','doc_ocs_134_2023',pages([8])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00071','CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRtATADO','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
clause_of('c134_2023_main_00071','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',71,'CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRtATADO','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
contract_source_location('doc_ocs_134_2023',71,pages([8])).
contract_provenance('c134_2023_main_00071','doc_ocs_134_2023',paragraphs([71])).
contract_provenance_page('c134_2023_main_00071','doc_ocs_134_2023',pages([8])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00072','CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRtATADO','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
clause_of('c134_2023_main_00072','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',72,'CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRtATADO','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
contract_source_location('doc_ocs_134_2023',72,pages([8])).
contract_provenance('c134_2023_main_00072','doc_ocs_134_2023',paragraphs([72])).
contract_provenance_page('c134_2023_main_00072','doc_ocs_134_2023',pages([8])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00073','CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRtATADO','~~ • ..illl SNDfS Classificação: Documento Ostensivo (Lei n'' 13.303/2016) Unidade Gestora : AJI/JULI C/GLIC3').
clause_of('c134_2023_main_00073','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',73,'CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRtATADO','~~ • ..illl SNDfS Classificação: Documento Ostensivo (Lei n'' 13.303/2016) Unidade Gestora : AJI/JULI C/GLIC3').
contract_source_location('doc_ocs_134_2023',73,pages([9])).
contract_provenance('c134_2023_main_00073','doc_ocs_134_2023',paragraphs([73])).
contract_provenance_page('c134_2023_main_00073','doc_ocs_134_2023',pages([9])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00074','CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRtATADO','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
clause_of('c134_2023_main_00074','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',74,'CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRtATADO','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
contract_source_location('doc_ocs_134_2023',74,pages([9])).
contract_provenance('c134_2023_main_00074','doc_ocs_134_2023',paragraphs([74])).
contract_provenance_page('c134_2023_main_00074','doc_ocs_134_2023',pages([9])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00075','CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRtATADO','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
clause_of('c134_2023_main_00075','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',75,'CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRtATADO','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
contract_source_location('doc_ocs_134_2023',75,pages([9])).
contract_provenance('c134_2023_main_00075','doc_ocs_134_2023',paragraphs([75])).
contract_provenance_page('c134_2023_main_00075','doc_ocs_134_2023',pages([9])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00076','CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRtATADO','XI. responder, em relação aos seus profissionais, por todas as despesas decorrentes da execução dos serviços, tais como: salários, seguros de acidente, taxas, impostos, contribuições, indenizações, vales-refeição, vales-transportes e outras que porventura venham a ser criadas e exigidas pelo Poder Público ou no instrumento coletivo da categoria.;').
clause_of('c134_2023_main_00076','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',76,'CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRtATADO','XI. responder, em relação aos seus profissionais, por todas as despesas decorrentes da execução dos serviços, tais como: salários, seguros de acidente, taxas, impostos, contribuições, indenizações, vales-refeição, vales-transportes e outras que porventura venham a ser criadas e exigidas pelo Poder Público ou no instrumento coletivo da categoria.;').
contract_source_location('doc_ocs_134_2023',76,pages([9])).
contract_provenance('c134_2023_main_00076','doc_ocs_134_2023',paragraphs([76])).
contract_provenance_page('c134_2023_main_00076','doc_ocs_134_2023',pages([9])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00077','CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRtATADO','XII. apresentar, em até 1O dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada;').
clause_of('c134_2023_main_00077','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',77,'CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRtATADO','XII. apresentar, em até 1O dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada;').
contract_source_location('doc_ocs_134_2023',77,pages([9])).
contract_provenance('c134_2023_main_00077','doc_ocs_134_2023',paragraphs([77])).
contract_provenance_page('c134_2023_main_00077','doc_ocs_134_2023',pages([9])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00078','CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRtATADO','a) as informações inseridas na Declaração de Informações para Fornecimento - DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
clause_of('c134_2023_main_00078','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',78,'CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRtATADO','a) as informações inseridas na Declaração de Informações para Fornecimento - DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_134_2023',78,pages([9])).
contract_provenance('c134_2023_main_00078','doc_ocs_134_2023',paragraphs([78])).
contract_provenance_page('c134_2023_main_00078','doc_ocs_134_2023',pages([9])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00079','CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRtATADO','XIII. assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a terceiros a responsabilidade por problemas ou falhas, não estando vedada a continuidade do Contrato se sobrevier regular reorganização societária, tal como cisão, incorporação ou fusão;').
clause_of('c134_2023_main_00079','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',79,'CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRtATADO','XIII. assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a terceiros a responsabilidade por problemas ou falhas, não estando vedada a continuidade do Contrato se sobrevier regular reorganização societária, tal como cisão, incorporação ou fusão;').
contract_source_location('doc_ocs_134_2023',79,pages([9])).
contract_provenance('c134_2023_main_00079','doc_ocs_134_2023',paragraphs([79])).
contract_provenance_page('c134_2023_main_00079','doc_ocs_134_2023',pages([9])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00080','CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRtATADO','XIV. atender prontamente quaisquer exigências do representante do BNDES, no que diz respeito às suas necessidades.').
clause_of('c134_2023_main_00080','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',80,'CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRtATADO','XIV. atender prontamente quaisquer exigências do representante do BNDES, no que diz respeito às suas necessidades.').
contract_source_location('doc_ocs_134_2023',80,pages([9])).
contract_provenance('c134_2023_main_00080','doc_ocs_134_2023',paragraphs([80])).
contract_provenance_page('c134_2023_main_00080','doc_ocs_134_2023',pages([9])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00081','CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRtATADO','XV. prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES.').
clause_of('c134_2023_main_00081','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',81,'CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRtATADO','XV. prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES.').
contract_source_location('doc_ocs_134_2023',81,pages([9])).
contract_provenance('c134_2023_main_00081','doc_ocs_134_2023',paragraphs([81])).
contract_provenance_page('c134_2023_main_00081','doc_ocs_134_2023',pages([9])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00082','CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRtATADO','XVI. notificar prontamente ao BNDES qualquer divulgação ou uso não autorizado de informações que porventura tomar conhecimento, adotando todas as medidas recomendadas pelo BNDES para remediar qualquer divulgação ou uso.').
clause_of('c134_2023_main_00082','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',82,'CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRtATADO','XVI. notificar prontamente ao BNDES qualquer divulgação ou uso não autorizado de informações que porventura tomar conhecimento, adotando todas as medidas recomendadas pelo BNDES para remediar qualquer divulgação ou uso.').
contract_source_location('doc_ocs_134_2023',82,pages([9])).
contract_provenance('c134_2023_main_00082','doc_ocs_134_2023',paragraphs([82])).
contract_provenance_page('c134_2023_main_00082','doc_ocs_134_2023',pages([9])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00083','CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRtATADO','XVII. informar ao BNDES toda e qualquer irregularidade observada no curso da execução contratual. Não usar, copiar, duplicar ou de alguma outra forma reproduzir ou reter todas ou quaisquer informações do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço.').
clause_of('c134_2023_main_00083','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',83,'CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRtATADO','XVII. informar ao BNDES toda e qualquer irregularidade observada no curso da execução contratual. Não usar, copiar, duplicar ou de alguma outra forma reproduzir ou reter todas ou quaisquer informações do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço.').
contract_source_location('doc_ocs_134_2023',83,pages([9])).
contract_provenance('c134_2023_main_00083','doc_ocs_134_2023',paragraphs([83])).
contract_provenance_page('c134_2023_main_00083','doc_ocs_134_2023',pages([9])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00084','CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRtATADO','XVIII. identificar seus funcionários com crachás da empresa e informar os horários em que estes efetuarão os serviços no BNDES;').
clause_of('c134_2023_main_00084','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',84,'CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRtATADO','XVIII. identificar seus funcionários com crachás da empresa e informar os horários em que estes efetuarão os serviços no BNDES;').
contract_source_location('doc_ocs_134_2023',84,pages([9])).
contract_provenance('c134_2023_main_00084','doc_ocs_134_2023',paragraphs([84])).
contract_provenance_page('c134_2023_main_00084','doc_ocs_134_2023',pages([9])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00085','CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRtATADO','XIX. devolver, impreterivelmente, ao término do Contrato, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES o tenha fornecido.').
clause_of('c134_2023_main_00085','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',85,'CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRtATADO','XIX. devolver, impreterivelmente, ao término do Contrato, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES o tenha fornecido.').
contract_source_location('doc_ocs_134_2023',85,pages([9])).
contract_provenance('c134_2023_main_00085','doc_ocs_134_2023',paragraphs([85])).
contract_provenance_page('c134_2023_main_00085','doc_ocs_134_2023',pages([9])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00086','CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRtATADO','XX. devolver ao final do Contrato recursos fornecidos pelo BNDES sob pena de indenização dos danificados ou perdidos;').
clause_of('c134_2023_main_00086','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',86,'CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRtATADO','XX. devolver ao final do Contrato recursos fornecidos pelo BNDES sob pena de indenização dos danificados ou perdidos;').
contract_source_location('doc_ocs_134_2023',86,pages([9])).
contract_provenance('c134_2023_main_00086','doc_ocs_134_2023',paragraphs([86])).
contract_provenance_page('c134_2023_main_00086','doc_ocs_134_2023',pages([9])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00087','CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRtATADO','XXI. adotar, sempre que cabível, na execução do Contrato, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição ;').
clause_of('c134_2023_main_00087','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',87,'CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRtATADO','XXI. adotar, sempre que cabível, na execução do Contrato, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição ;').
contract_source_location('doc_ocs_134_2023',87,pages([9])).
contract_provenance('c134_2023_main_00087','doc_ocs_134_2023',paragraphs([87])).
contract_provenance_page('c134_2023_main_00087','doc_ocs_134_2023',pages([9])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00088','CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRtATADO','á1 BNDES Unidade Gestora : AJI/JULI C/GLIC3').
clause_of('c134_2023_main_00088','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',88,'CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRtATADO','á1 BNDES Unidade Gestora : AJI/JULI C/GLIC3').
contract_source_location('doc_ocs_134_2023',88,pages([10])).
contract_provenance('c134_2023_main_00088','doc_ocs_134_2023',paragraphs([88])).
contract_provenance_page('c134_2023_main_00088','doc_ocs_134_2023',pages([10])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00089','CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRtATADO','XXII. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos seus profissionais alocados na execução do Contrato, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES;').
clause_of('c134_2023_main_00089','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',89,'CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRtATADO','XXII. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos seus profissionais alocados na execução do Contrato, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES;').
contract_source_location('doc_ocs_134_2023',89,pages([10])).
contract_provenance('c134_2023_main_00089','doc_ocs_134_2023',paragraphs([89])).
contract_provenance_page('c134_2023_main_00089','doc_ocs_134_2023',pages([10])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00090','CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRtATADO','XXIII. cumprir, durante a execução do Contrato, as leis federais, estaduais e municipais vigentes ou que entrarem em vigor, sendo a única responsável pelas infrações cometidas, convencionando-se, desde já, que o BNDES poderá. descontar de qualquer crédito da Contratada a importância correspondente a eventuais pagamentos desta natureza que venha efetuar por imposição legal; e').
clause_of('c134_2023_main_00090','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',90,'CLÁUSULA DÉCIMA PRIMEIRA - OBRIGAÇÕES DO CONTRtATADO','XXIII. cumprir, durante a execução do Contrato, as leis federais, estaduais e municipais vigentes ou que entrarem em vigor, sendo a única responsável pelas infrações cometidas, convencionando-se, desde já, que o BNDES poderá. descontar de qualquer crédito da Contratada a importância correspondente a eventuais pagamentos desta natureza que venha efetuar por imposição legal; e').
contract_source_location('doc_ocs_134_2023',90,pages([10])).
contract_provenance('c134_2023_main_00090','doc_ocs_134_2023',paragraphs([90])).
contract_provenance_page('c134_2023_main_00090','doc_ocs_134_2023',pages([10])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00091','CLÁUSULA DÉCIMA SEGUNDA - CONDUTA ÉTICA DO CONTRATADO E DO','BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
clause_of('c134_2023_main_00091','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',91,'CLÁUSULA DÉCIMA SEGUNDA - CONDUTA ÉTICA DO CONTRATADO E DO','BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
contract_source_location('doc_ocs_134_2023',91,pages([10])).
contract_provenance('c134_2023_main_00091','doc_ocs_134_2023',paragraphs([91])).
contract_provenance_page('c134_2023_main_00091','doc_ocs_134_2023',pages([10])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00092','CLÁUSULA DÉCIMA SEGUNDA - CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o COINTRATADO obriga-se, inclusive, a: 1. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo; li. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato; Ili. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
clause_of('c134_2023_main_00092','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',92,'CLÁUSULA DÉCIMA SEGUNDA - CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o COINTRATADO obriga-se, inclusive, a: 1. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo; li. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato; Ili. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
contract_source_location('doc_ocs_134_2023',92,pages([10])).
contract_provenance('c134_2023_main_00092','doc_ocs_134_2023',paragraphs([92])).
contract_provenance_page('c134_2023_main_00092','doc_ocs_134_2023',pages([10])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00093','CLÁUSULA DÉCIMA SEGUNDA - CONDUTA ÉTICA DO CONTRATADO E DO','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa Anticorrupção do Sistema BNDES, assegurando-se de que seus representantes, administradores e todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios neles constantes; e').
clause_of('c134_2023_main_00093','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',93,'CLÁUSULA DÉCIMA SEGUNDA - CONDUTA ÉTICA DO CONTRATADO E DO','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa Anticorrupção do Sistema BNDES, assegurando-se de que seus representantes, administradores e todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios neles constantes; e').
contract_source_location('doc_ocs_134_2023',93,pages([10])).
contract_provenance('c134_2023_main_00093','doc_ocs_134_2023',paragraphs([93])).
contract_provenance_page('c134_2023_main_00093','doc_ocs_134_2023',pages([10])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00094','CLÁUSULA DÉCIMA SEGUNDA - CONDUTA ÉTICA DO CONTRATADO E DO','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de reduçáo da poluição.').
clause_of('c134_2023_main_00094','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',94,'CLÁUSULA DÉCIMA SEGUNDA - CONDUTA ÉTICA DO CONTRATADO E DO','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de reduçáo da poluição.').
contract_source_location('doc_ocs_134_2023',94,pages([10])).
contract_provenance('c134_2023_main_00094','doc_ocs_134_2023',paragraphs([94])).
contract_provenance_page('c134_2023_main_00094','doc_ocs_134_2023',pages([10])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00095','CLÁUSULA DÉCIMA SEGUNDA - CONDUTA ÉTICA DO CONTRATADO E DO','~~ • ..illl SNDfS Classificação: Documento Ostensivo (Lei n'' 13.303/2016) Unidade Gestora : AJI/JULI C/GLIC3').
clause_of('c134_2023_main_00095','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',95,'CLÁUSULA DÉCIMA SEGUNDA - CONDUTA ÉTICA DO CONTRATADO E DO','~~ • ..illl SNDfS Classificação: Documento Ostensivo (Lei n'' 13.303/2016) Unidade Gestora : AJI/JULI C/GLIC3').
contract_source_location('doc_ocs_134_2023',95,pages([11])).
contract_provenance('c134_2023_main_00095','doc_ocs_134_2023',paragraphs([95])).
contract_provenance_page('c134_2023_main_00095','doc_ocs_134_2023',pages([11])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00096','CLÁUSULA DÉCIMA SEGUNDA - CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
clause_of('c134_2023_main_00096','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',96,'CLÁUSULA DÉCIMA SEGUNDA - CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
contract_source_location('doc_ocs_134_2023',96,pages([11])).
contract_provenance('c134_2023_main_00096','doc_ocs_134_2023',paragraphs([96])).
contract_provenance_page('c134_2023_main_00096','doc_ocs_134_2023',pages([11])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00097','CLÁUSULA DÉCIMA SEGUNDA - CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos li e Ili do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
clause_of('c134_2023_main_00097','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',97,'CLÁUSULA DÉCIMA SEGUNDA - CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos li e Ili do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
contract_source_location('doc_ocs_134_2023',97,pages([11])).
contract_provenance('c134_2023_main_00097','doc_ocs_134_2023',paragraphs([97])).
contract_provenance_page('c134_2023_main_00097','doc_ocs_134_2023',pages([11])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00098','CLÁUSULA DÉCIMA SEGUNDA - CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa Anticorrupção do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
clause_of('c134_2023_main_00098','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',98,'CLÁUSULA DÉCIMA SEGUNDA - CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa Anticorrupção do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
contract_source_location('doc_ocs_134_2023',98,pages([11])).
contract_provenance('c134_2023_main_00098','doc_ocs_134_2023',paragraphs([98])).
contract_provenance_page('c134_2023_main_00098','doc_ocs_134_2023',pages([11])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00099','CLÁUSULA DÉCIMA SEGUNDA - CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.qov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro - RJ); e telefone (0800 702 6307).').
clause_of('c134_2023_main_00099','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',99,'CLÁUSULA DÉCIMA SEGUNDA - CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.qov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro - RJ); e telefone (0800 702 6307).').
contract_source_location('doc_ocs_134_2023',99,pages([11])).
contract_provenance('c134_2023_main_00099','doc_ocs_134_2023',paragraphs([99])).
contract_provenance_page('c134_2023_main_00099','doc_ocs_134_2023',pages([11])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00100','CLÁUSULA DÉCIMA TERCEIRA - SIGILO DAS INFORMAÇÔES','Caso o CONTRATADO venha a ter acesso a dados, materiais, documentos e informações de natureza sigilosa, direta ou indiretamente, em decorrência da execução do objeto contratual, deverá manter o sigilo dos mesmos, bem como orientar os profissionais envolvidos a cumprir esta obrigação, respeitando-se as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES.').
clause_of('c134_2023_main_00100','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',100,'CLÁUSULA DÉCIMA TERCEIRA - SIGILO DAS INFORMAÇÔES','Caso o CONTRATADO venha a ter acesso a dados, materiais, documentos e informações de natureza sigilosa, direta ou indiretamente, em decorrência da execução do objeto contratual, deverá manter o sigilo dos mesmos, bem como orientar os profissionais envolvidos a cumprir esta obrigação, respeitando-se as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES.').
contract_source_location('doc_ocs_134_2023',100,pages([11])).
contract_provenance('c134_2023_main_00100','doc_ocs_134_2023',paragraphs([100])).
contract_provenance_page('c134_2023_main_00100','doc_ocs_134_2023',pages([11])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00101','CLÁUSULA DÉCIMA TERCEIRA - SIGILO DAS INFORMAÇÔES','Parágrafo Único Assim que solicitado pelo Gestor do Contrato, o CONTRATADO deverá providenciar a assinatura, por seu representante legal e pelos profissionais que tiverem acesso a informações sigilosas, dos Termos de Confidencialidade a serem disponibilizados pelo BNDES.').
clause_of('c134_2023_main_00101','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',101,'CLÁUSULA DÉCIMA TERCEIRA - SIGILO DAS INFORMAÇÔES','Parágrafo Único Assim que solicitado pelo Gestor do Contrato, o CONTRATADO deverá providenciar a assinatura, por seu representante legal e pelos profissionais que tiverem acesso a informações sigilosas, dos Termos de Confidencialidade a serem disponibilizados pelo BNDES.').
contract_source_location('doc_ocs_134_2023',101,pages([11])).
contract_provenance('c134_2023_main_00101','doc_ocs_134_2023',paragraphs([101])).
contract_provenance_page('c134_2023_main_00101','doc_ocs_134_2023',pages([11])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00102','CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas corretas de segurança :sob o aspecto técnico, jurídico e administrativo, e observar que:').
clause_of('c134_2023_main_00102','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',102,'CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas corretas de segurança :sob o aspecto técnico, jurídico e administrativo, e observar que:').
contract_source_location('doc_ocs_134_2023',102,pages([11])).
contract_provenance('c134_2023_main_00102','doc_ocs_134_2023',paragraphs([102])).
contract_provenance_page('c134_2023_main_00102','doc_ocs_134_2023',pages([11])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00103','CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','!.Eventual tratamento de dados em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei nº 13. 709/2018 - Lei Geral de Proteção de Dados - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
clause_of('c134_2023_main_00103','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',103,'CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','!.Eventual tratamento de dados em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei nº 13. 709/2018 - Lei Geral de Proteção de Dados - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
contract_source_location('doc_ocs_134_2023',103,pages([11])).
contract_provenance('c134_2023_main_00103','doc_ocs_134_2023',paragraphs([103])).
contract_provenance_page('c134_2023_main_00103','doc_ocs_134_2023',pages([11])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00104','CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','~~ • ..illl SNDfS Classificação: Documento Ostensivo (Lei n'' 13.303/2016) Unidade Gestora : AJI/JULI C/GLIC3').
clause_of('c134_2023_main_00104','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',104,'CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','~~ • ..illl SNDfS Classificação: Documento Ostensivo (Lei n'' 13.303/2016) Unidade Gestora : AJI/JULI C/GLIC3').
contract_source_location('doc_ocs_134_2023',104,pages([12])).
contract_provenance('c134_2023_main_00104','doc_ocs_134_2023',paragraphs([104])).
contract_provenance_page('c134_2023_main_00104','doc_ocs_134_2023',pages([12])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00105','CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','li.O tratamento será limitado às atividades necessárias ao atin~Jimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTA.ATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida;').
clause_of('c134_2023_main_00105','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',105,'CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','li.O tratamento será limitado às atividades necessárias ao atin~Jimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTA.ATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida;').
contract_source_location('doc_ocs_134_2023',105,pages([12])).
contract_provenance('c134_2023_main_00105','doc_ocs_134_2023',paragraphs([105])).
contract_provenance_page('c134_2023_main_00105','doc_ocs_134_2023',pages([12])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00106','CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Ili.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais;').
clause_of('c134_2023_main_00106','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',106,'CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Ili.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais;').
contract_source_location('doc_ocs_134_2023',106,pages([12])).
contract_provenance('c134_2023_main_00106','doc_ocs_134_2023',paragraphs([106])).
contract_provenance_page('c134_2023_main_00106','doc_ocs_134_2023',pages([12])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00107','CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IV.O CONTRATADO se responsabilizará como "Controlador de dados" no caso do tratamento de dados para o cumprimento de suas obrigações legais ou regulatórias, devendo obedecer aos parâmetros previstos na legislação;').
clause_of('c134_2023_main_00107','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',107,'CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IV.O CONTRATADO se responsabilizará como "Controlador de dados" no caso do tratamento de dados para o cumprimento de suas obrigações legais ou regulatórias, devendo obedecer aos parâmetros previstos na legislação;').
contract_source_location('doc_ocs_134_2023',107,pages([12])).
contract_provenance('c134_2023_main_00107','doc_ocs_134_2023',paragraphs([107])).
contract_provenance_page('c134_2023_main_00107','doc_ocs_134_2023',pages([12])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00108','CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto;').
clause_of('c134_2023_main_00108','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',108,'CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto;').
contract_source_location('doc_ocs_134_2023',108,pages([12])).
contract_provenance('c134_2023_main_00108','doc_ocs_134_2023',paragraphs([108])).
contract_provenance_page('c134_2023_main_00108','doc_ocs_134_2023',pages([12])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00109','CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos;').
clause_of('c134_2023_main_00109','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',109,'CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos;').
contract_source_location('doc_ocs_134_2023',109,pages([12])).
contract_provenance('c134_2023_main_00109','doc_ocs_134_2023',paragraphs([109])).
contract_provenance_page('c134_2023_main_00109','doc_ocs_134_2023',pages([12])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00110','CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques ciibernéticos e incidentes de segurança da informação.').
clause_of('c134_2023_main_00110','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',110,'CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques ciibernéticos e incidentes de segurança da informação.').
contract_source_location('doc_ocs_134_2023',110,pages([12])).
contract_provenance('c134_2023_main_00110','doc_ocs_134_2023',paragraphs([110])).
contract_provenance_page('c134_2023_main_00110','doc_ocs_134_2023',pages([12])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00111','CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados.').
clause_of('c134_2023_main_00111','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',111,'CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados.').
contract_source_location('doc_ocs_134_2023',111,pages([12])).
contract_provenance('c134_2023_main_00111','doc_ocs_134_2023',paragraphs([111])).
contract_provenance_page('c134_2023_main_00111','doc_ocs_134_2023',pages([12])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00112','CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IX.O BNDES possui direito de regresso em face do CONTRtATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais;').
clause_of('c134_2023_main_00112','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',112,'CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IX.O BNDES possui direito de regresso em face do CONTRtATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais;').
contract_source_location('doc_ocs_134_2023',112,pages([12])).
contract_provenance('c134_2023_main_00112','doc_ocs_134_2023',paragraphs([112])).
contract_provenance_page('c134_2023_main_00112','doc_ocs_134_2023',pages([12])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00113','CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais.').
clause_of('c134_2023_main_00113','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',113,'CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais.').
contract_source_location('doc_ocs_134_2023',113,pages([12])).
contract_provenance('c134_2023_main_00113','doc_ocs_134_2023',paragraphs([113])).
contract_provenance_page('c134_2023_main_00113','doc_ocs_134_2023',pages([12])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00114','CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este').
clause_of('c134_2023_main_00114','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',114,'CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este').
contract_source_location('doc_ocs_134_2023',114,pages([12])).
contract_provenance('c134_2023_main_00114','doc_ocs_134_2023',paragraphs([114])).
contract_provenance_page('c134_2023_main_00114','doc_ocs_134_2023',pages([12])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00115','CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','~~ • ..illl SNDfS Classificação: Documento Osten sivo (Lei n'' 13.303/2016)').
clause_of('c134_2023_main_00115','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',115,'CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','~~ • ..illl SNDfS Classificação: Documento Osten sivo (Lei n'' 13.303/2016)').
contract_source_location('doc_ocs_134_2023',115,pages([13])).
contract_provenance('c134_2023_main_00115','doc_ocs_134_2023',paragraphs([115])).
contract_provenance_page('c134_2023_main_00115','doc_ocs_134_2023',pages([13])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00116','CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas.').
clause_of('c134_2023_main_00116','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',116,'CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas.').
contract_source_location('doc_ocs_134_2023',116,pages([13])).
contract_provenance('c134_2023_main_00116','doc_ocs_134_2023',paragraphs([116])).
contract_provenance_page('c134_2023_main_00116','doc_ocs_134_2023',pages([13])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00117','CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponi bilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII , da Lei Geral de Proteção de Dados Pessoais.').
clause_of('c134_2023_main_00117','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',117,'CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponi bilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII , da Lei Geral de Proteção de Dados Pessoais.').
contract_source_location('doc_ocs_134_2023',117,pages([13])).
contract_provenance('c134_2023_main_00117','doc_ocs_134_2023',paragraphs([117])).
contract_provenance_page('c134_2023_main_00117','doc_ocs_134_2023',pages([13])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00118','CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIII.Qualquer incidente que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada.').
clause_of('c134_2023_main_00118','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',118,'CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIII.Qualquer incidente que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada.').
contract_source_location('doc_ocs_134_2023',118,pages([13])).
contract_provenance('c134_2023_main_00118','doc_ocs_134_2023',paragraphs([118])).
contract_provenance_page('c134_2023_main_00118','doc_ocs_134_2023',pages([13])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00119','CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado , salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
clause_of('c134_2023_main_00119','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',119,'CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado , salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_134_2023',119,pages([13])).
contract_provenance('c134_2023_main_00119','doc_ocs_134_2023',paragraphs([119])).
contract_provenance_page('c134_2023_main_00119','doc_ocs_134_2023',pages([13])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00120','CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem , coletarem , tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável , o BNDES será considerado "Controlador de Dados", e o CONTRATADO "Operador" ou "Processador de Dados", salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a "Controlador de Dados", inclusive para fins de sua responsabilização por eventuais danos causados.').
clause_of('c134_2023_main_00120','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',120,'CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem , coletarem , tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável , o BNDES será considerado "Controlador de Dados", e o CONTRATADO "Operador" ou "Processador de Dados", salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a "Controlador de Dados", inclusive para fins de sua responsabilização por eventuais danos causados.').
contract_source_location('doc_ocs_134_2023',120,pages([13])).
contract_provenance('c134_2023_main_00120','doc_ocs_134_2023',paragraphs([120])).
contract_provenance_page('c134_2023_main_00120','doc_ocs_134_2023',pages([13])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00121','CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Segundo Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO , sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste contrato.').
clause_of('c134_2023_main_00121','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',121,'CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Segundo Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO , sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste contrato.').
contract_source_location('doc_ocs_134_2023',121,pages([13])).
contract_provenance('c134_2023_main_00121','doc_ocs_134_2023',paragraphs([121])).
contract_provenance_page('c134_2023_main_00121','doc_ocs_134_2023',pages([13])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00122','CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Terceiro A transferência internacional de dados deve se dar em caráter excepcional e na estrita observância da legislação, especialmente, dos artigos 33 a 36 da Lei nº 13.709/2018 e nos normativos do Banco Central do Brasil relativos ao processamento e armazenamento de dados das instituições financeiras, e dependerá de autorização prévia do BNDES ao CONTRATADO.').
clause_of('c134_2023_main_00122','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',122,'CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Terceiro A transferência internacional de dados deve se dar em caráter excepcional e na estrita observância da legislação, especialmente, dos artigos 33 a 36 da Lei nº 13.709/2018 e nos normativos do Banco Central do Brasil relativos ao processamento e armazenamento de dados das instituições financeiras, e dependerá de autorização prévia do BNDES ao CONTRATADO.').
contract_source_location('doc_ocs_134_2023',122,pages([13])).
contract_provenance('c134_2023_main_00122','doc_ocs_134_2023',paragraphs([122])).
contract_provenance_page('c134_2023_main_00122','doc_ocs_134_2023',pages([13])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00123','CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO ,').
clause_of('c134_2023_main_00123','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',123,'CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO ,').
contract_source_location('doc_ocs_134_2023',123,pages([13])).
contract_provenance('c134_2023_main_00123','doc_ocs_134_2023',paragraphs([123])).
contract_provenance_page('c134_2023_main_00123','doc_ocs_134_2023',pages([13])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00124','CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','~~ • ..illl SNDfS Classificação: Documento Ostensivo (Lei n'' 13.303/2016) Unidade Gestora : AJI/JULI C/GLIC3').
clause_of('c134_2023_main_00124','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',124,'CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','~~ • ..illl SNDfS Classificação: Documento Ostensivo (Lei n'' 13.303/2016) Unidade Gestora : AJI/JULI C/GLIC3').
contract_source_location('doc_ocs_134_2023',124,pages([14])).
contract_provenance('c134_2023_main_00124','doc_ocs_134_2023',paragraphs([124])).
contract_provenance_page('c134_2023_main_00124','doc_ocs_134_2023',pages([14])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00125','CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
clause_of('c134_2023_main_00125','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',125,'CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_134_2023',125,pages([14])).
contract_provenance('c134_2023_main_00125','doc_ocs_134_2023',paragraphs([125])).
contract_provenance_page('c134_2023_main_00125','doc_ocs_134_2023',pages([14])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00126','CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
clause_of('c134_2023_main_00126','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',126,'CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
contract_source_location('doc_ocs_134_2023',126,pages([14])).
contract_provenance('c134_2023_main_00126','doc_ocs_134_2023',paragraphs([126])).
contract_provenance_page('c134_2023_main_00126','doc_ocs_134_2023',pages([14])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00127','CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei no 13.709/2018 (Lei Geral de Proteção de Dados - LGPD), bem como informar os titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
clause_of('c134_2023_main_00127','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',127,'CLÁUSULA DÉCIMA QUARTA - ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei no 13.709/2018 (Lei Geral de Proteção de Dados - LGPD), bem como informar os titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
contract_source_location('doc_ocs_134_2023',127,pages([14])).
contract_provenance('c134_2023_main_00127','doc_ocs_134_2023',paragraphs([127])).
contract_provenance_page('c134_2023_main_00127','doc_ocs_134_2023',pages([14])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00128','CLÁUSULA DÉCIMA QUINTA - OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES: 1. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato ; li. designar, como Gestor do Contrato, Flávia Tacques do Rego Monteiro, que atualmente exerce a função de Gerente da ATI/DESET/GEAT, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas; Ili. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, quem estiver substituindo na função de gerente;').
clause_of('c134_2023_main_00128','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',128,'CLÁUSULA DÉCIMA QUINTA - OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES: 1. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato ; li. designar, como Gestor do Contrato, Flávia Tacques do Rego Monteiro, que atualmente exerce a função de Gerente da ATI/DESET/GEAT, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas; Ili. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, quem estiver substituindo na função de gerente;').
contract_source_location('doc_ocs_134_2023',128,pages([14])).
contract_provenance('c134_2023_main_00128','doc_ocs_134_2023',paragraphs([128])).
contract_provenance_page('c134_2023_main_00128','doc_ocs_134_2023',pages([14])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00129','CLÁUSULA DÉCIMA QUINTA - OBRIGAÇÕES DO BNDES','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
clause_of('c134_2023_main_00129','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',129,'CLÁUSULA DÉCIMA QUINTA - OBRIGAÇÕES DO BNDES','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
contract_source_location('doc_ocs_134_2023',129,pages([14])).
contract_provenance('c134_2023_main_00129','doc_ocs_134_2023',paragraphs([129])).
contract_provenance_page('c134_2023_main_00129','doc_ocs_134_2023',pages([14])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00130','CLÁUSULA DÉCIMA QUINTA - OBRIGAÇÕES DO BNDES','V. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato;').
clause_of('c134_2023_main_00130','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',130,'CLÁUSULA DÉCIMA QUINTA - OBRIGAÇÕES DO BNDES','V. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato;').
contract_source_location('doc_ocs_134_2023',130,pages([14])).
contract_provenance('c134_2023_main_00130','doc_ocs_134_2023',paragraphs([130])).
contract_provenance_page('c134_2023_main_00130','doc_ocs_134_2023',pages([14])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00131','CLÁUSULA DÉCIMA QUINTA - OBRIGAÇÕES DO BNDES','VI. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa Anticorrupção do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
clause_of('c134_2023_main_00131','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',131,'CLÁUSULA DÉCIMA QUINTA - OBRIGAÇÕES DO BNDES','VI. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa Anticorrupção do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
contract_source_location('doc_ocs_134_2023',131,pages([14])).
contract_provenance('c134_2023_main_00131','doc_ocs_134_2023',paragraphs([131])).
contract_provenance_page('c134_2023_main_00131','doc_ocs_134_2023',pages([14])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00132','CLÁUSULA DÉCIMA QUINTA - OBRIGAÇÕES DO BNDES','VII. colocar à disposição do CONTRATADO todas as informações necessárias ao perfeito fornecimento dos bens objeto deste Contrato; e').
clause_of('c134_2023_main_00132','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',132,'CLÁUSULA DÉCIMA QUINTA - OBRIGAÇÕES DO BNDES','VII. colocar à disposição do CONTRATADO todas as informações necessárias ao perfeito fornecimento dos bens objeto deste Contrato; e').
contract_source_location('doc_ocs_134_2023',132,pages([14])).
contract_provenance('c134_2023_main_00132','doc_ocs_134_2023',paragraphs([132])).
contract_provenance_page('c134_2023_main_00132','doc_ocs_134_2023',pages([14])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00133','CLÁUSULA DÉCIMA QUINTA - OBRIGAÇÕES DO BNDES','VIII. comunicar ao CONTRATADO, por escrito:').
clause_of('c134_2023_main_00133','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',133,'CLÁUSULA DÉCIMA QUINTA - OBRIGAÇÕES DO BNDES','VIII. comunicar ao CONTRATADO, por escrito:').
contract_source_location('doc_ocs_134_2023',133,pages([14])).
contract_provenance('c134_2023_main_00133','doc_ocs_134_2023',paragraphs([133])).
contract_provenance_page('c134_2023_main_00133','doc_ocs_134_2023',pages([14])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00134','CLÁUSULA DÉCIMA QUINTA - OBRIGAÇÕES DO BNDES','a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato;').
clause_of('c134_2023_main_00134','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',134,'CLÁUSULA DÉCIMA QUINTA - OBRIGAÇÕES DO BNDES','a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato;').
contract_source_location('doc_ocs_134_2023',134,pages([14])).
contract_provenance('c134_2023_main_00134','doc_ocs_134_2023',paragraphs([134])).
contract_provenance_page('c134_2023_main_00134','doc_ocs_134_2023',pages([14])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00135','CLÁUSULA DÉCIMA QUINTA - OBRIGAÇÕES DO BNDES','~~ • ..illl SNDfS Classificação: Documento Ostensivo (Lei n'' 13.303/2016) Unidade Gestora : AJI/JULI C/GLIC3').
clause_of('c134_2023_main_00135','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',135,'CLÁUSULA DÉCIMA QUINTA - OBRIGAÇÕES DO BNDES','~~ • ..illl SNDfS Classificação: Documento Ostensivo (Lei n'' 13.303/2016) Unidade Gestora : AJI/JULI C/GLIC3').
contract_source_location('doc_ocs_134_2023',135,pages([15])).
contract_provenance('c134_2023_main_00135','doc_ocs_134_2023',paragraphs([135])).
contract_provenance_page('c134_2023_main_00135','doc_ocs_134_2023',pages([15])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00136','CLÁUSULA DÉCIMA QUINTA - OBRIGAÇÕES DO BNDES','b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e e) a aplicação de eventual penalidade, nos termos deste Contrato.').
clause_of('c134_2023_main_00136','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',136,'CLÁUSULA DÉCIMA QUINTA - OBRIGAÇÕES DO BNDES','b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e e) a aplicação de eventual penalidade, nos termos deste Contrato.').
contract_source_location('doc_ocs_134_2023',136,pages([15])).
contract_provenance('c134_2023_main_00136','doc_ocs_134_2023',paragraphs([136])).
contract_provenance_page('c134_2023_main_00136','doc_ocs_134_2023',pages([15])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00137','CLÁUSULA DÉCIMA SEXTA - EQUIDADE DE GÊNERO IE VALORIZAÇÃO DA','DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTBATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, trabalho infantil ou trabalho escravo, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
clause_of('c134_2023_main_00137','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',137,'CLÁUSULA DÉCIMA SEXTA - EQUIDADE DE GÊNERO IE VALORIZAÇÃO DA','DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTBATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, trabalho infantil ou trabalho escravo, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
contract_source_location('doc_ocs_134_2023',137,pages([15])).
contract_provenance('c134_2023_main_00137','doc_ocs_134_2023',paragraphs([137])).
contract_provenance_page('c134_2023_main_00137','doc_ocs_134_2023',pages([15])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00138','CLÁUSULA DÉCIMA SEXTA - EQUIDADE DE GÊNERO IE VALORIZAÇÃO DA','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
clause_of('c134_2023_main_00138','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',138,'CLÁUSULA DÉCIMA SEXTA - EQUIDADE DE GÊNERO IE VALORIZAÇÃO DA','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
contract_source_location('doc_ocs_134_2023',138,pages([15])).
contract_provenance('c134_2023_main_00138','doc_ocs_134_2023',paragraphs([138])).
contract_provenance_page('c134_2023_main_00138','doc_ocs_134_2023',pages([15])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00139','CLÁUSULA DÉCIMA SEXTA - EQUIDADE DE GÊNERO IE VALORIZAÇÃO DA','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES - Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
clause_of('c134_2023_main_00139','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',139,'CLÁUSULA DÉCIMA SEXTA - EQUIDADE DE GÊNERO IE VALORIZAÇÃO DA','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES - Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
contract_source_location('doc_ocs_134_2023',139,pages([15])).
contract_provenance('c134_2023_main_00139','doc_ocs_134_2023',paragraphs([139])).
contract_provenance_page('c134_2023_main_00139','doc_ocs_134_2023',pages([15])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00140','CLÁUSULA DÉCIMA SÉTIMA - CESSÃO DE CONTRATO OU DE CRÉDITO,','SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO , de qualquer títu lo de crédito em razão do mesmo.').
clause_of('c134_2023_main_00140','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',140,'CLÁUSULA DÉCIMA SÉTIMA - CESSÃO DE CONTRATO OU DE CRÉDITO,','SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO , de qualquer títu lo de crédito em razão do mesmo.').
contract_source_location('doc_ocs_134_2023',140,pages([15])).
contract_provenance('c134_2023_main_00140','doc_ocs_134_2023',paragraphs([140])).
contract_provenance_page('c134_2023_main_00140','doc_ocs_134_2023',pages([15])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00141','CLÁUSULA DÉCIMA SÉTIMA - CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos: 1. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e li. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
clause_of('c134_2023_main_00141','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',141,'CLÁUSULA DÉCIMA SÉTIMA - CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos: 1. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e li. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
contract_source_location('doc_ocs_134_2023',141,pages([15])).
contract_provenance('c134_2023_main_00141','doc_ocs_134_2023',paragraphs([141])).
contract_provenance_page('c134_2023_main_00141','doc_ocs_134_2023',pages([15])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00142','CLÁUSULA DÉCIMA SÉTIMA - CESSÃO DE CONTRATO OU DE CRÉDITO,','~~ • ..illl SNDfS Classificação: Documento Ostensivo (Lei n'' 13.303/2016) Unidade Gestora : AJI/JULI C/GLIC3').
clause_of('c134_2023_main_00142','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',142,'CLÁUSULA DÉCIMA SÉTIMA - CESSÃO DE CONTRATO OU DE CRÉDITO,','~~ • ..illl SNDfS Classificação: Documento Ostensivo (Lei n'' 13.303/2016) Unidade Gestora : AJI/JULI C/GLIC3').
contract_source_location('doc_ocs_134_2023',142,pages([16])).
contract_provenance('c134_2023_main_00142','doc_ocs_134_2023',paragraphs([142])).
contract_provenance_page('c134_2023_main_00142','doc_ocs_134_2023',pages([16])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00143','CLÁUSULA DÉCIMA SÉTIMA - CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
clause_of('c134_2023_main_00143','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',143,'CLÁUSULA DÉCIMA SÉTIMA - CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
contract_source_location('doc_ocs_134_2023',143,pages([16])).
contract_provenance('c134_2023_main_00143','doc_ocs_134_2023',paragraphs([143])).
contract_provenance_page('c134_2023_main_00143','doc_ocs_134_2023',pages([16])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00144','CLÁUSULA DÉCIMA SÉTIMA - CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
clause_of('c134_2023_main_00144','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',144,'CLÁUSULA DÉCIMA SÉTIMA - CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
contract_source_location('doc_ocs_134_2023',144,pages([16])).
contract_provenance('c134_2023_main_00144','doc_ocs_134_2023',paragraphs([144])).
contract_provenance_page('c134_2023_main_00144','doc_ocs_134_2023',pages([16])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00145','CLÁUSULA DÉCIMA OITAVA- PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades: 1. advertência; li. multa, de acordo com o Anexo 1 (Termo de Referência); e Ili. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
clause_of('c134_2023_main_00145','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',145,'CLÁUSULA DÉCIMA OITAVA- PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades: 1. advertência; li. multa, de acordo com o Anexo 1 (Termo de Referência); e Ili. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
contract_source_location('doc_ocs_134_2023',145,pages([16])).
contract_provenance('c134_2023_main_00145','doc_ocs_134_2023',paragraphs([145])).
contract_provenance_page('c134_2023_main_00145','doc_ocs_134_2023',pages([16])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00146','CLÁUSULA DÉCIMA OITAVA- PENALIDADES','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos das Empresas Integrantes do SISTEMA BNDES.').
clause_of('c134_2023_main_00146','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',146,'CLÁUSULA DÉCIMA OITAVA- PENALIDADES','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos das Empresas Integrantes do SISTEMA BNDES.').
contract_source_location('doc_ocs_134_2023',146,pages([16])).
contract_provenance('c134_2023_main_00146','doc_ocs_134_2023',paragraphs([146])).
contract_provenance_page('c134_2023_main_00146','doc_ocs_134_2023',pages([16])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00147','CLÁUSULA DÉCIMA OITAVA- PENALIDADES','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c134_2023_main_00147','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',147,'CLÁUSULA DÉCIMA OITAVA- PENALIDADES','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_134_2023',147,pages([16])).
contract_provenance('c134_2023_main_00147','doc_ocs_134_2023',paragraphs([147])).
contract_provenance_page('c134_2023_main_00147','doc_ocs_134_2023',pages([16])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00148','CLÁUSULA DÉCIMA OITAVA- PENALIDADES','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
clause_of('c134_2023_main_00148','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',148,'CLÁUSULA DÉCIMA OITAVA- PENALIDADES','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
contract_source_location('doc_ocs_134_2023',148,pages([16])).
contract_provenance('c134_2023_main_00148','doc_ocs_134_2023',paragraphs([148])).
contract_provenance_page('c134_2023_main_00148','doc_ocs_134_2023',pages([16])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00149','CLÁUSULA DÉCIMA OITAVA- PENALIDADES','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
clause_of('c134_2023_main_00149','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',149,'CLÁUSULA DÉCIMA OITAVA- PENALIDADES','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
contract_source_location('doc_ocs_134_2023',149,pages([16])).
contract_provenance('c134_2023_main_00149','doc_ocs_134_2023',paragraphs([149])).
contract_provenance_page('c134_2023_main_00149','doc_ocs_134_2023',pages([16])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00150','CLÁUSULA DÉCIMA OITAVA- PENALIDADES','Parágrafo Quinto A multa aplicada ao CONTRATADO e os preJu1zos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
clause_of('c134_2023_main_00150','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',150,'CLÁUSULA DÉCIMA OITAVA- PENALIDADES','Parágrafo Quinto A multa aplicada ao CONTRATADO e os preJu1zos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
contract_source_location('doc_ocs_134_2023',150,pages([16])).
contract_provenance('c134_2023_main_00150','doc_ocs_134_2023',paragraphs([150])).
contract_provenance_page('c134_2023_main_00150','doc_ocs_134_2023',pages([16])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00151','CLÁUSULA DÉCIMA OITAVA- PENALIDADES','~~ • ..illl SNDfS Classificação: Documento Ostensivo (Lei n'' 13.303/2016) Unidade Gestora : AJI/JULI C/GLIC3').
clause_of('c134_2023_main_00151','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',151,'CLÁUSULA DÉCIMA OITAVA- PENALIDADES','~~ • ..illl SNDfS Classificação: Documento Ostensivo (Lei n'' 13.303/2016) Unidade Gestora : AJI/JULI C/GLIC3').
contract_source_location('doc_ocs_134_2023',151,pages([17])).
contract_provenance('c134_2023_main_00151','doc_ocs_134_2023',paragraphs([151])).
contract_provenance_page('c134_2023_main_00151','doc_ocs_134_2023',pages([17])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00152','CLÁUSULA DÉCIMA OITAVA- PENALIDADES','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013.').
clause_of('c134_2023_main_00152','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',152,'CLÁUSULA DÉCIMA OITAVA- PENALIDADES','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013.').
contract_source_location('doc_ocs_134_2023',152,pages([17])).
contract_provenance('c134_2023_main_00152','doc_ocs_134_2023',paragraphs([152])).
contract_provenance_page('c134_2023_main_00152','doc_ocs_134_2023',pages([17])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00153','CLÁUSULA DÉCIMA OITAVA- PENALIDADES','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo 1 (Termo de Referência).').
clause_of('c134_2023_main_00153','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',153,'CLÁUSULA DÉCIMA OITAVA- PENALIDADES','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo 1 (Termo de Referência).').
contract_source_location('doc_ocs_134_2023',153,pages([17])).
contract_provenance('c134_2023_main_00153','doc_ocs_134_2023',paragraphs([153])).
contract_provenance_page('c134_2023_main_00153','doc_ocs_134_2023',pages([17])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00154','CLÁUSULA DÉCIMA OITAVA- PENALIDADES','Parágrafo Oitavo A sanção prevista no inciso Ili desta Cláusula também poderá ser aplicada às sociedades ou profissionais que: 1. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos; li. tenham praticado atos ilícitos visando frustrar os objetivos da licitação; Ili. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
clause_of('c134_2023_main_00154','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',154,'CLÁUSULA DÉCIMA OITAVA- PENALIDADES','Parágrafo Oitavo A sanção prevista no inciso Ili desta Cláusula também poderá ser aplicada às sociedades ou profissionais que: 1. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos; li. tenham praticado atos ilícitos visando frustrar os objetivos da licitação; Ili. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
contract_source_location('doc_ocs_134_2023',154,pages([17])).
contract_provenance('c134_2023_main_00154','doc_ocs_134_2023',paragraphs([154])).
contract_provenance_page('c134_2023_main_00154','doc_ocs_134_2023',pages([17])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00155','CLÁUSULA DÉCIMA NONA - ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que: 1. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e li. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
clause_of('c134_2023_main_00155','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',155,'CLÁUSULA DÉCIMA NONA - ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que: 1. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e li. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
contract_source_location('doc_ocs_134_2023',155,pages([17])).
contract_provenance('c134_2023_main_00155','doc_ocs_134_2023',paragraphs([155])).
contract_provenance_page('c134_2023_main_00155','doc_ocs_134_2023',pages([17])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00156','CLÁUSULA DÉCIMA NONA - ALTERAÇÕES CONTRATUAIS','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
clause_of('c134_2023_main_00156','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',156,'CLÁUSULA DÉCIMA NONA - ALTERAÇÕES CONTRATUAIS','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
contract_source_location('doc_ocs_134_2023',156,pages([17])).
contract_provenance('c134_2023_main_00156','doc_ocs_134_2023',paragraphs([156])).
contract_provenance_page('c134_2023_main_00156','doc_ocs_134_2023',pages([17])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00157','CLÁUSULA DÉCIMA NONA - ALTERAÇÕES CONTRATUAIS','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
clause_of('c134_2023_main_00157','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',157,'CLÁUSULA DÉCIMA NONA - ALTERAÇÕES CONTRATUAIS','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
contract_source_location('doc_ocs_134_2023',157,pages([17])).
contract_provenance('c134_2023_main_00157','doc_ocs_134_2023',paragraphs([157])).
contract_provenance_page('c134_2023_main_00157','doc_ocs_134_2023',pages([17])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00158','CLÁUSULA DÉCIMA NONA - ALTERAÇÕES CONTRATUAIS','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
clause_of('c134_2023_main_00158','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',158,'CLÁUSULA DÉCIMA NONA - ALTERAÇÕES CONTRATUAIS','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
contract_source_location('doc_ocs_134_2023',158,pages([17])).
contract_provenance('c134_2023_main_00158','doc_ocs_134_2023',paragraphs([158])).
contract_provenance_page('c134_2023_main_00158','doc_ocs_134_2023',pages([17])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00159','CLÁUSULA DÉCIMA NONA - ALTERAÇÕES CONTRATUAIS','~~ • ..illl SNDfS Classificação: Documento Ostensivo (Lei n'' 13.303/2016) Unidade Gestora : AJI/JULI C/GLIC3').
clause_of('c134_2023_main_00159','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',159,'CLÁUSULA DÉCIMA NONA - ALTERAÇÕES CONTRATUAIS','~~ • ..illl SNDfS Classificação: Documento Ostensivo (Lei n'' 13.303/2016) Unidade Gestora : AJI/JULI C/GLIC3').
contract_source_location('doc_ocs_134_2023',159,pages([18])).
contract_provenance('c134_2023_main_00159','doc_ocs_134_2023',paragraphs([159])).
contract_provenance_page('c134_2023_main_00159','doc_ocs_134_2023',pages([18])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00160','CLÁUSULA VIGÉSIMA- EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda: 1. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão ; li. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos; li. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais; Ili. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
clause_of('c134_2023_main_00160','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',160,'CLÁUSULA VIGÉSIMA- EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda: 1. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão ; li. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos; li. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais; Ili. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
contract_source_location('doc_ocs_134_2023',160,pages([18])).
contract_provenance('c134_2023_main_00160','doc_ocs_134_2023',paragraphs([160])).
contract_provenance_page('c134_2023_main_00160','doc_ocs_134_2023',pages([18])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00161','CLÁUSULA VIGÉSIMA- EXTINÇÃO DO CONTRATO','IV. quando for decretada a falência do CONTRATADO;').
clause_of('c134_2023_main_00161','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',161,'CLÁUSULA VIGÉSIMA- EXTINÇÃO DO CONTRATO','IV. quando for decretada a falência do CONTRATADO;').
contract_source_location('doc_ocs_134_2023',161,pages([18])).
contract_provenance('c134_2023_main_00161','doc_ocs_134_2023',paragraphs([161])).
contract_provenance_page('c134_2023_main_00161','doc_ocs_134_2023',pages([18])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00162','CLÁUSULA VIGÉSIMA- EXTINÇÃO DO CONTRATO','V. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
clause_of('c134_2023_main_00162','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',162,'CLÁUSULA VIGÉSIMA- EXTINÇÃO DO CONTRATO','V. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
contract_source_location('doc_ocs_134_2023',162,pages([18])).
contract_provenance('c134_2023_main_00162','doc_ocs_134_2023',paragraphs([162])).
contract_provenance_page('c134_2023_main_00162','doc_ocs_134_2023',pages([18])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00163','CLÁUSULA VIGÉSIMA- EXTINÇÃO DO CONTRATO','VI. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
clause_of('c134_2023_main_00163','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',163,'CLÁUSULA VIGÉSIMA- EXTINÇÃO DO CONTRATO','VI. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
contract_source_location('doc_ocs_134_2023',163,pages([18])).
contract_provenance('c134_2023_main_00163','doc_ocs_134_2023',paragraphs([163])).
contract_provenance_page('c134_2023_main_00163','doc_ocs_134_2023',pages([18])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00164','CLÁUSULA VIGÉSIMA- EXTINÇÃO DO CONTRATO','VII. caso o CONTRATADO seja declarada inidônea pela Uniüo, por Estado ou pelo Distrito Federal ;').
clause_of('c134_2023_main_00164','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',164,'CLÁUSULA VIGÉSIMA- EXTINÇÃO DO CONTRATO','VII. caso o CONTRATADO seja declarada inidônea pela Uniüo, por Estado ou pelo Distrito Federal ;').
contract_source_location('doc_ocs_134_2023',164,pages([18])).
contract_provenance('c134_2023_main_00164','doc_ocs_134_2023',paragraphs([164])).
contract_provenance_page('c134_2023_main_00164','doc_ocs_134_2023',pages([18])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00165','CLÁUSULA VIGÉSIMA- EXTINÇÃO DO CONTRATO','VIII. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
clause_of('c134_2023_main_00165','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',165,'CLÁUSULA VIGÉSIMA- EXTINÇÃO DO CONTRATO','VIII. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
contract_source_location('doc_ocs_134_2023',165,pages([18])).
contract_provenance('c134_2023_main_00165','doc_ocs_134_2023',paragraphs([165])).
contract_provenance_page('c134_2023_main_00165','doc_ocs_134_2023',pages([18])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00166','CLÁUSULA VIGÉSIMA- EXTINÇÃO DO CONTRATO','IX. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual ;').
clause_of('c134_2023_main_00166','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',166,'CLÁUSULA VIGÉSIMA- EXTINÇÃO DO CONTRATO','IX. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual ;').
contract_source_location('doc_ocs_134_2023',166,pages([18])).
contract_provenance('c134_2023_main_00166','doc_ocs_134_2023',paragraphs([166])).
contract_provenance_page('c134_2023_main_00166','doc_ocs_134_2023',pages([18])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00167','CLÁUSULA VIGÉSIMA- EXTINÇÃO DO CONTRATO','X. em razão da dissolução do CONTRATADO;').
clause_of('c134_2023_main_00167','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',167,'CLÁUSULA VIGÉSIMA- EXTINÇÃO DO CONTRATO','X. em razão da dissolução do CONTRATADO;').
contract_source_location('doc_ocs_134_2023',167,pages([18])).
contract_provenance('c134_2023_main_00167','doc_ocs_134_2023',paragraphs([167])).
contract_provenance_page('c134_2023_main_00167','doc_ocs_134_2023',pages([18])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00168','CLÁUSULA VIGÉSIMA- EXTINÇÃO DO CONTRATO','XI. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
clause_of('c134_2023_main_00168','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',168,'CLÁUSULA VIGÉSIMA- EXTINÇÃO DO CONTRATO','XI. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
contract_source_location('doc_ocs_134_2023',168,pages([18])).
contract_provenance('c134_2023_main_00168','doc_ocs_134_2023',paragraphs([168])).
contract_provenance_page('c134_2023_main_00168','doc_ocs_134_2023',pages([18])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00169','CLÁUSULA VIGÉSIMA- EXTINÇÃO DO CONTRATO','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
clause_of('c134_2023_main_00169','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',169,'CLÁUSULA VIGÉSIMA- EXTINÇÃO DO CONTRATO','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
contract_source_location('doc_ocs_134_2023',169,pages([18])).
contract_provenance('c134_2023_main_00169','doc_ocs_134_2023',paragraphs([169])).
contract_provenance_page('c134_2023_main_00169','doc_ocs_134_2023',pages([18])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00170','CLÁUSULA VIGÉSIMA- EXTINÇÃO DO CONTRATO','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
clause_of('c134_2023_main_00170','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',170,'CLÁUSULA VIGÉSIMA- EXTINÇÃO DO CONTRATO','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
contract_source_location('doc_ocs_134_2023',170,pages([18])).
contract_provenance('c134_2023_main_00170','doc_ocs_134_2023',paragraphs([170])).
contract_provenance_page('c134_2023_main_00170','doc_ocs_134_2023',pages([18])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00171','CLÁUSULA VIGÉSIMA- EXTINÇÃO DO CONTRATO','~~ • ..illl SNDfS Classificação: Documento Ostensivo (Lei n'' 13.303/2016) Unidade Gestora : AJI/JULI C/GLIC3').
clause_of('c134_2023_main_00171','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',171,'CLÁUSULA VIGÉSIMA- EXTINÇÃO DO CONTRATO','~~ • ..illl SNDfS Classificação: Documento Ostensivo (Lei n'' 13.303/2016) Unidade Gestora : AJI/JULI C/GLIC3').
contract_source_location('doc_ocs_134_2023',171,pages([19])).
contract_provenance('c134_2023_main_00171','doc_ocs_134_2023',paragraphs([171])).
contract_provenance_page('c134_2023_main_00171','doc_ocs_134_2023',pages([19])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00172','CLÁUSULA VIGÉSIMA PRIMEIRA - DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
clause_of('c134_2023_main_00172','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',172,'CLÁUSULA VIGÉSIMA PRIMEIRA - DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
contract_source_location('doc_ocs_134_2023',172,pages([19])).
contract_provenance('c134_2023_main_00172','doc_ocs_134_2023',paragraphs([172])).
contract_provenance_page('c134_2023_main_00172','doc_ocs_134_2023',pages([19])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00173','CLÁUSULA VIGÉSIMA PRIMEIRA - DISPOSIÇÕES FINAIS','Parágrafo Primeiro Integram o presente Contrato: Anexo 1- Termo de Referência do Pregão Eletrônico nº 004/20213 - BNDES Anexo 11 - Proposta Anexo 111 - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Le~1al Anexo V - Termo de Confidencialidade para Profissionais').
clause_of('c134_2023_main_00173','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',173,'CLÁUSULA VIGÉSIMA PRIMEIRA - DISPOSIÇÕES FINAIS','Parágrafo Primeiro Integram o presente Contrato: Anexo 1- Termo de Referência do Pregão Eletrônico nº 004/20213 - BNDES Anexo 11 - Proposta Anexo 111 - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Le~1al Anexo V - Termo de Confidencialidade para Profissionais').
contract_source_location('doc_ocs_134_2023',173,pages([19])).
contract_provenance('c134_2023_main_00173','doc_ocs_134_2023',paragraphs([173])).
contract_provenance_page('c134_2023_main_00173','doc_ocs_134_2023',pages([19])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00174','CLÁUSULA VIGÉSIMA PRIMEIRA - DISPOSIÇÕES FINAIS','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou nevação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
clause_of('c134_2023_main_00174','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',174,'CLÁUSULA VIGÉSIMA PRIMEIRA - DISPOSIÇÕES FINAIS','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou nevação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
contract_source_location('doc_ocs_134_2023',174,pages([19])).
contract_provenance('c134_2023_main_00174','doc_ocs_134_2023',paragraphs([174])).
contract_provenance_page('c134_2023_main_00174','doc_ocs_134_2023',pages([19])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00175','CLÁUSULA VIGÉSIMA SEGUNDA - FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
clause_of('c134_2023_main_00175','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',175,'CLÁUSULA VIGÉSIMA SEGUNDA - FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
contract_source_location('doc_ocs_134_2023',175,pages([19])).
contract_provenance('c134_2023_main_00175','doc_ocs_134_2023',paragraphs([175])).
contract_provenance_page('c134_2023_main_00175','doc_ocs_134_2023',pages([19])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00176','CLÁUSULA VIGÉSIMA SEGUNDA - FORO','As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento.').
clause_of('c134_2023_main_00176','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',176,'CLÁUSULA VIGÉSIMA SEGUNDA - FORO','As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento.').
contract_source_location('doc_ocs_134_2023',176,pages([19])).
contract_provenance('c134_2023_main_00176','doc_ocs_134_2023',paragraphs([176])).
contract_provenance_page('c134_2023_main_00176','doc_ocs_134_2023',pages([19])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00177','CLÁUSULA VIGÉSIMA SEGUNDA - FORO','As folhas deste contrato foram conferidas por Márcio Oliveira ela Rocha, advogado do BNDES, por autorização do representante legal que o assina.').
clause_of('c134_2023_main_00177','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',177,'CLÁUSULA VIGÉSIMA SEGUNDA - FORO','As folhas deste contrato foram conferidas por Márcio Oliveira ela Rocha, advogado do BNDES, por autorização do representante legal que o assina.').
contract_source_location('doc_ocs_134_2023',177,pages([19])).
contract_provenance('c134_2023_main_00177','doc_ocs_134_2023',paragraphs([177])).
contract_provenance_page('c134_2023_main_00177','doc_ocs_134_2023',pages([19])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00178','CLÁUSULA VIGÉSIMA SEGUNDA - FORO','BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES').
clause_of('c134_2023_main_00178','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',178,'CLÁUSULA VIGÉSIMA SEGUNDA - FORO','BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES').
contract_source_location('doc_ocs_134_2023',178,pages([19])).
contract_provenance('c134_2023_main_00178','doc_ocs_134_2023',paragraphs([178])).
contract_provenance_page('c134_2023_main_00178','doc_ocs_134_2023',pages([19])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00179','CLÁUSULA VIGÉSIMA SEGUNDA - FORO','DATEN TECNOLOGIA LTDA').
clause_of('c134_2023_main_00179','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',179,'CLÁUSULA VIGÉSIMA SEGUNDA - FORO','DATEN TECNOLOGIA LTDA').
contract_source_location('doc_ocs_134_2023',179,pages([19])).
contract_provenance('c134_2023_main_00179','doc_ocs_134_2023',paragraphs([179])).
contract_provenance_page('c134_2023_main_00179','doc_ocs_134_2023',pages([19])).
contract_clause('contrato_ocs_134_2023','c134_2023_main_00180','CLÁUSULA VIGÉSIMA SEGUNDA - FORO','Testemunhas:').
clause_of('c134_2023_main_00180','contrato_ocs_134_2023').
contract_source_unit('doc_ocs_134_2023',180,'CLÁUSULA VIGÉSIMA SEGUNDA - FORO','Testemunhas:').
contract_source_location('doc_ocs_134_2023',180,pages([19])).
contract_provenance('c134_2023_main_00180','doc_ocs_134_2023',paragraphs([180])).
contract_provenance_page('c134_2023_main_00180','doc_ocs_134_2023',pages([19])).
contract_clause('contrato_ocs_134_2023','c134_2023_et_00001','Preambulo','Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno').
clause_of('c134_2023_et_00001','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',1,'Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno').
et_source_item('et_ocs_134_2023',1,'pagina_20').
et_source_location('et_ocs_134_2023',1,pages([20])).
et_specification('et_ocs_134_2023',1,'notebook_supply_and_manufacturer_warranty','documented_item','Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno').
et_provenance('c134_2023_et_00001','et_ocs_134_2023',paragraphs([1])).
et_provenance_page('c134_2023_et_00001','et_ocs_134_2023',pages([20])).
et_clause_scope('c134_2023_et_00001','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00002','Preambulo','ANEXO 1- ESPECIFICAÇÕES TÉCNICi~S').
clause_of('c134_2023_et_00002','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',2,'ANEXO 1- ESPECIFICAÇÕES TÉCNICi~S').
et_source_item('et_ocs_134_2023',2,'pagina_20').
et_source_location('et_ocs_134_2023',2,pages([20])).
et_specification('et_ocs_134_2023',2,'notebook_supply_and_manufacturer_warranty','documented_item','ANEXO 1- ESPECIFICAÇÕES TÉCNICi~S').
et_provenance('c134_2023_et_00002','et_ocs_134_2023',paragraphs([2])).
et_provenance_page('c134_2023_et_00002','et_ocs_134_2023',pages([20])).
et_clause_scope('c134_2023_et_00002','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00003','ET 1','1. OBJETO').
clause_of('c134_2023_et_00003','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',3,'1. OBJETO').
et_source_item('et_ocs_134_2023',3,'1').
et_source_location('et_ocs_134_2023',3,pages([20])).
et_specification('et_ocs_134_2023',3,'notebook_supply_and_manufacturer_warranty','documented_item','1. OBJETO').
et_provenance('c134_2023_et_00003','et_ocs_134_2023',paragraphs([3])).
et_provenance_page('c134_2023_et_00003','et_ocs_134_2023',pages([20])).
et_clause_scope('c134_2023_et_00003','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00004','ET 1.1','1.1 . A presente licitação tem por objeto a aquIsIçao de 663 (seiscentos e sessenta e três) computadores portáteis (notebooks) , conforme as especificaçêíes deste Edital e de seus Anexos, observados os seguintes ITENS: idade para tratação Computadores portáteis Item 1 498 (Notebook) Computadores portáteis Item li 165 (Notebook)- exclusivo ME/EPP').
clause_of('c134_2023_et_00004','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',4,'1.1 . A presente licitação tem por objeto a aquIsIçao de 663 (seiscentos e sessenta e três) computadores portáteis (notebooks) , conforme as especificaçêíes deste Edital e de seus Anexos, observados os seguintes ITENS: idade para tratação Computadores portáteis Item 1 498 (Notebook) Computadores portáteis Item li 165 (Notebook)- exclusivo ME/EPP').
et_source_item('et_ocs_134_2023',4,'1.1').
et_source_location('et_ocs_134_2023',4,pages([20])).
et_specification('et_ocs_134_2023',4,'notebook_supply_and_manufacturer_warranty','documented_item','1.1 . A presente licitação tem por objeto a aquIsIçao de 663 (seiscentos e sessenta e três) computadores portáteis (notebooks) , conforme as especificaçêíes deste Edital e de seus Anexos, observados os seguintes ITENS: idade para tratação Computadores portáteis Item 1 498 (Notebook) Computadores portáteis Item li 165 (Notebook)- exclusivo ME/EPP').
et_provenance('c134_2023_et_00004','et_ocs_134_2023',paragraphs([4])).
et_provenance_page('c134_2023_et_00004','et_ocs_134_2023',pages([20])).
et_clause_scope('c134_2023_et_00004','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00005','ET 2','2. DO BENEFÍCIO ÀS MICROEMPRESAS E EMPRESAS DE PEQUENO PORTE:').
clause_of('c134_2023_et_00005','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',5,'2. DO BENEFÍCIO ÀS MICROEMPRESAS E EMPRESAS DE PEQUENO PORTE:').
et_source_item('et_ocs_134_2023',5,'2').
et_source_location('et_ocs_134_2023',5,pages([20])).
et_specification('et_ocs_134_2023',5,'notebook_supply_and_manufacturer_warranty','documented_item','2. DO BENEFÍCIO ÀS MICROEMPRESAS E EMPRESAS DE PEQUENO PORTE:').
et_provenance('c134_2023_et_00005','et_ocs_134_2023',paragraphs([5])).
et_provenance_page('c134_2023_et_00005','et_ocs_134_2023',pages([20])).
et_clause_scope('c134_2023_et_00005','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00006','ET 2.1','2.1. Em cumprimento ao art. 48, Ili , da Lei Complementar nº 123/2006, será reservado a participação exclusiva de microempresas, empresas de pequeno porte e equiparados (ME/EPP) , cota de 25% do quantitativo total do objeto desta contratação (Item li).').
clause_of('c134_2023_et_00006','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',6,'2.1. Em cumprimento ao art. 48, Ili , da Lei Complementar nº 123/2006, será reservado a participação exclusiva de microempresas, empresas de pequeno porte e equiparados (ME/EPP) , cota de 25% do quantitativo total do objeto desta contratação (Item li).').
et_source_item('et_ocs_134_2023',6,'2.1').
et_source_location('et_ocs_134_2023',6,pages([20])).
et_specification('et_ocs_134_2023',6,'notebook_supply_and_manufacturer_warranty','documented_item','2.1. Em cumprimento ao art. 48, Ili , da Lei Complementar nº 123/2006, será reservado a participação exclusiva de microempresas, empresas de pequeno porte e equiparados (ME/EPP) , cota de 25% do quantitativo total do objeto desta contratação (Item li).').
et_provenance('c134_2023_et_00006','et_ocs_134_2023',paragraphs([6])).
et_provenance_page('c134_2023_et_00006','et_ocs_134_2023',pages([20])).
et_clause_scope('c134_2023_et_00006','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00007','ET 2.2','2.2. Na hipótese de não haver vencedor na cota reservada para o item 11, esta poderá ser adjudicada ao vencedor da cota principal , item 1, ou , diante de sua recusa, às licitantes remanescentes , desde que pratiquem o preço do primeiro colocado da cota principal.').
clause_of('c134_2023_et_00007','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',7,'2.2. Na hipótese de não haver vencedor na cota reservada para o item 11, esta poderá ser adjudicada ao vencedor da cota principal , item 1, ou , diante de sua recusa, às licitantes remanescentes , desde que pratiquem o preço do primeiro colocado da cota principal.').
et_source_item('et_ocs_134_2023',7,'2.2').
et_source_location('et_ocs_134_2023',7,pages([20])).
et_specification('et_ocs_134_2023',7,'notebook_supply_and_manufacturer_warranty','documented_item','2.2. Na hipótese de não haver vencedor na cota reservada para o item 11, esta poderá ser adjudicada ao vencedor da cota principal , item 1, ou , diante de sua recusa, às licitantes remanescentes , desde que pratiquem o preço do primeiro colocado da cota principal.').
et_provenance('c134_2023_et_00007','et_ocs_134_2023',paragraphs([7])).
et_provenance_page('c134_2023_et_00007','et_ocs_134_2023',pages([20])).
et_clause_scope('c134_2023_et_00007','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00008','ET 2.3','2.3. A empresa que apresentar propostas para ambas as cotas , deverá ofertar o mesmo produto/marca/modelo para o referido item.').
clause_of('c134_2023_et_00008','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',8,'2.3. A empresa que apresentar propostas para ambas as cotas , deverá ofertar o mesmo produto/marca/modelo para o referido item.').
et_source_item('et_ocs_134_2023',8,'2.3').
et_source_location('et_ocs_134_2023',8,pages([20])).
et_specification('et_ocs_134_2023',8,'notebook_supply_and_manufacturer_warranty','documented_item','2.3. A empresa que apresentar propostas para ambas as cotas , deverá ofertar o mesmo produto/marca/modelo para o referido item.').
et_provenance('c134_2023_et_00008','et_ocs_134_2023',paragraphs([8])).
et_provenance_page('c134_2023_et_00008','et_ocs_134_2023',pages([20])).
et_clause_scope('c134_2023_et_00008','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00009','ET 3','3. CONDIÇÕES GERAIS').
clause_of('c134_2023_et_00009','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',9,'3. CONDIÇÕES GERAIS').
et_source_item('et_ocs_134_2023',9,'3').
et_source_location('et_ocs_134_2023',9,pages([20])).
et_specification('et_ocs_134_2023',9,'notebook_supply_and_manufacturer_warranty','documented_item','3. CONDIÇÕES GERAIS').
et_provenance('c134_2023_et_00009','et_ocs_134_2023',paragraphs([9])).
et_provenance_page('c134_2023_et_00009','et_ocs_134_2023',pages([20])).
et_clause_scope('c134_2023_et_00009','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00010','ET 3.1','3.1. Todos os equipamentos e componentes a serem fornecidos deverão ser novos e sem uso, sem reforma ou recondicionados , devendo estar acondicionados em suas embalagens originais de fábrica, acompanhados dos manuais de instalação em português do Brasil ou em inglês, podendo vir impressos, em mídia digital, ou disponibilizados para download no site oficial do fabricante.').
clause_of('c134_2023_et_00010','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',10,'3.1. Todos os equipamentos e componentes a serem fornecidos deverão ser novos e sem uso, sem reforma ou recondicionados , devendo estar acondicionados em suas embalagens originais de fábrica, acompanhados dos manuais de instalação em português do Brasil ou em inglês, podendo vir impressos, em mídia digital, ou disponibilizados para download no site oficial do fabricante.').
et_source_item('et_ocs_134_2023',10,'3.1').
et_source_location('et_ocs_134_2023',10,pages([20])).
et_specification('et_ocs_134_2023',10,'notebook_supply_and_manufacturer_warranty','documented_item','3.1. Todos os equipamentos e componentes a serem fornecidos deverão ser novos e sem uso, sem reforma ou recondicionados , devendo estar acondicionados em suas embalagens originais de fábrica, acompanhados dos manuais de instalação em português do Brasil ou em inglês, podendo vir impressos, em mídia digital, ou disponibilizados para download no site oficial do fabricante.').
et_provenance('c134_2023_et_00010','et_ocs_134_2023',paragraphs([10])).
et_provenance_page('c134_2023_et_00010','et_ocs_134_2023',pages([20])).
et_clause_scope('c134_2023_et_00010','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00011','ET 3.2','3.2. Deverão ser fornecidos , em conjunto com cada equipamento ofertado, todos os acessórios, software, licenças de uso e opcionais necessários para atendimento às características definidas no escopo destas Especificações Técnicas.').
clause_of('c134_2023_et_00011','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',11,'3.2. Deverão ser fornecidos , em conjunto com cada equipamento ofertado, todos os acessórios, software, licenças de uso e opcionais necessários para atendimento às características definidas no escopo destas Especificações Técnicas.').
et_source_item('et_ocs_134_2023',11,'3.2').
et_source_location('et_ocs_134_2023',11,pages([20])).
et_specification('et_ocs_134_2023',11,'notebook_supply_and_manufacturer_warranty','documented_item','3.2. Deverão ser fornecidos , em conjunto com cada equipamento ofertado, todos os acessórios, software, licenças de uso e opcionais necessários para atendimento às características definidas no escopo destas Especificações Técnicas.').
et_provenance('c134_2023_et_00011','et_ocs_134_2023',paragraphs([11])).
et_provenance_page('c134_2023_et_00011','et_ocs_134_2023',pages([20])).
et_clause_scope('c134_2023_et_00011','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00012','ET 3.3','3.3. Todas as licenças de software necessárias para o completo atendimento das especificações técnicas dos equipamentos deverão ser de uso perpétuo sempre que o fabricante do software comercializar nesta modalidade, ou seja, as licenças deverão se manter válidas e garantir a operação dos equipamentos mesmo após o período de garantia.').
clause_of('c134_2023_et_00012','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',12,'3.3. Todas as licenças de software necessárias para o completo atendimento das especificações técnicas dos equipamentos deverão ser de uso perpétuo sempre que o fabricante do software comercializar nesta modalidade, ou seja, as licenças deverão se manter válidas e garantir a operação dos equipamentos mesmo após o período de garantia.').
et_source_item('et_ocs_134_2023',12,'3.3').
et_source_location('et_ocs_134_2023',12,pages([20])).
et_specification('et_ocs_134_2023',12,'notebook_supply_and_manufacturer_warranty','documented_item','3.3. Todas as licenças de software necessárias para o completo atendimento das especificações técnicas dos equipamentos deverão ser de uso perpétuo sempre que o fabricante do software comercializar nesta modalidade, ou seja, as licenças deverão se manter válidas e garantir a operação dos equipamentos mesmo após o período de garantia.').
et_provenance('c134_2023_et_00012','et_ocs_134_2023',paragraphs([12])).
et_provenance_page('c134_2023_et_00012','et_ocs_134_2023',pages([20])).
et_clause_scope('c134_2023_et_00012','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00013','ET 3.4','3.4. As características técnicas descritas para todos os equipamentos , dispositivos , materiais e softwares solicitados neste documento são as mínimas que devem ser atendidas pelas Licitantes. Assim sendo, podem ser oferecidos quaisquer outros de desempenho equivalentes ou superiores , desde que compatíveis com os requisitos destas Especificações Técnicas.').
clause_of('c134_2023_et_00013','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',13,'3.4. As características técnicas descritas para todos os equipamentos , dispositivos , materiais e softwares solicitados neste documento são as mínimas que devem ser atendidas pelas Licitantes. Assim sendo, podem ser oferecidos quaisquer outros de desempenho equivalentes ou superiores , desde que compatíveis com os requisitos destas Especificações Técnicas.').
et_source_item('et_ocs_134_2023',13,'3.4').
et_source_location('et_ocs_134_2023',13,pages([20])).
et_specification('et_ocs_134_2023',13,'notebook_supply_and_manufacturer_warranty','documented_item','3.4. As características técnicas descritas para todos os equipamentos , dispositivos , materiais e softwares solicitados neste documento são as mínimas que devem ser atendidas pelas Licitantes. Assim sendo, podem ser oferecidos quaisquer outros de desempenho equivalentes ou superiores , desde que compatíveis com os requisitos destas Especificações Técnicas.').
et_provenance('c134_2023_et_00013','et_ocs_134_2023',paragraphs([13])).
et_provenance_page('c134_2023_et_00013','et_ocs_134_2023',pages([20])).
et_clause_scope('c134_2023_et_00013','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00014','ET 3.4','Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno').
clause_of('c134_2023_et_00014','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',14,'Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno').
et_source_item('et_ocs_134_2023',14,'pagina_21').
et_source_location('et_ocs_134_2023',14,pages([21])).
et_specification('et_ocs_134_2023',14,'notebook_supply_and_manufacturer_warranty','documented_item','Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno').
et_provenance('c134_2023_et_00014','et_ocs_134_2023',paragraphs([14])).
et_provenance_page('c134_2023_et_00014','et_ocs_134_2023',pages([21])).
et_clause_scope('c134_2023_et_00014','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00015','ET 3.5','3.5. No caso de entrega na forma de lotes ou em momentos temporais distintos, todos os equipamentos entregues deverão ser da mesma paleta de cor adotada do primeiro lote de equipamentos aceitos e homologados pela comissão de recebi mento do BNDES ;').
clause_of('c134_2023_et_00015','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',15,'3.5. No caso de entrega na forma de lotes ou em momentos temporais distintos, todos os equipamentos entregues deverão ser da mesma paleta de cor adotada do primeiro lote de equipamentos aceitos e homologados pela comissão de recebi mento do BNDES ;').
et_source_item('et_ocs_134_2023',15,'3.5').
et_source_location('et_ocs_134_2023',15,pages([21])).
et_specification('et_ocs_134_2023',15,'notebook_supply_and_manufacturer_warranty','documented_item','3.5. No caso de entrega na forma de lotes ou em momentos temporais distintos, todos os equipamentos entregues deverão ser da mesma paleta de cor adotada do primeiro lote de equipamentos aceitos e homologados pela comissão de recebi mento do BNDES ;').
et_provenance('c134_2023_et_00015','et_ocs_134_2023',paragraphs([15])).
et_provenance_page('c134_2023_et_00015','et_ocs_134_2023',pages([21])).
et_clause_scope('c134_2023_et_00015','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00016','ET 3.6','3.6. O equipamento deve pertencer, comprovadamente, à linha destinada ao mercado corporativo, não sendo aceitos equipamentos destinados ao uso doméstico ;').
clause_of('c134_2023_et_00016','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',16,'3.6. O equipamento deve pertencer, comprovadamente, à linha destinada ao mercado corporativo, não sendo aceitos equipamentos destinados ao uso doméstico ;').
et_source_item('et_ocs_134_2023',16,'3.6').
et_source_location('et_ocs_134_2023',16,pages([21])).
et_specification('et_ocs_134_2023',16,'notebook_supply_and_manufacturer_warranty','documented_item','3.6. O equipamento deve pertencer, comprovadamente, à linha destinada ao mercado corporativo, não sendo aceitos equipamentos destinados ao uso doméstico ;').
et_provenance('c134_2023_et_00016','et_ocs_134_2023',paragraphs([16])).
et_provenance_page('c134_2023_et_00016','et_ocs_134_2023',pages([21])).
et_clause_scope('c134_2023_et_00016','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00017','ET 3.7','3.7. Todos os cabos de conexão à rede elétrica deverão seguir o padrão NBR 14136:2002.').
clause_of('c134_2023_et_00017','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',17,'3.7. Todos os cabos de conexão à rede elétrica deverão seguir o padrão NBR 14136:2002.').
et_source_item('et_ocs_134_2023',17,'3.7').
et_source_location('et_ocs_134_2023',17,pages([21])).
et_specification('et_ocs_134_2023',17,'notebook_supply_and_manufacturer_warranty','documented_item','3.7. Todos os cabos de conexão à rede elétrica deverão seguir o padrão NBR 14136:2002.').
et_provenance('c134_2023_et_00017','et_ocs_134_2023',paragraphs([17])).
et_provenance_page('c134_2023_et_00017','et_ocs_134_2023',pages([21])).
et_clause_scope('c134_2023_et_00017','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00018','ET 3.8','3.8. O número de série de cada equipamento deve ser único, afixado em local visível , na parte externa do gabinete ;').
clause_of('c134_2023_et_00018','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',18,'3.8. O número de série de cada equipamento deve ser único, afixado em local visível , na parte externa do gabinete ;').
et_source_item('et_ocs_134_2023',18,'3.8').
et_source_location('et_ocs_134_2023',18,pages([21])).
et_specification('et_ocs_134_2023',18,'notebook_supply_and_manufacturer_warranty','documented_item','3.8. O número de série de cada equipamento deve ser único, afixado em local visível , na parte externa do gabinete ;').
et_provenance('c134_2023_et_00018','et_ocs_134_2023',paragraphs([18])).
et_provenance_page('c134_2023_et_00018','et_ocs_134_2023',pages([21])).
et_clause_scope('c134_2023_et_00018','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00019','ET 3.9','3.9. Os equipamentos devem ser compatíveis com o sistema operacional Microsoft Windows 1O Professional 64bits. 3.1O. O equipamento, incluindo todas as suas peças componentes, como por exemplo: microprocessador, placa mãe, ventoinhas, fonte de alimentação, placas de vídeo e demais componentes internos necessários, deverão em condições normais de operação atender ao nível de conforto sonoro segundo a NBR 10152 ou norma equivalente internacional , avaliada segundo os parâmetros do subtipo ''Escritórios-Salas de Gerência, Salas de Projetos e de Administração'' não excedendo 35 dB(A)".').
clause_of('c134_2023_et_00019','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',19,'3.9. Os equipamentos devem ser compatíveis com o sistema operacional Microsoft Windows 1O Professional 64bits. 3.1O. O equipamento, incluindo todas as suas peças componentes, como por exemplo: microprocessador, placa mãe, ventoinhas, fonte de alimentação, placas de vídeo e demais componentes internos necessários, deverão em condições normais de operação atender ao nível de conforto sonoro segundo a NBR 10152 ou norma equivalente internacional , avaliada segundo os parâmetros do subtipo ''Escritórios-Salas de Gerência, Salas de Projetos e de Administração'' não excedendo 35 dB(A)".').
et_source_item('et_ocs_134_2023',19,'3.9').
et_source_location('et_ocs_134_2023',19,pages([21])).
et_specification('et_ocs_134_2023',19,'notebook_supply_and_manufacturer_warranty','documented_item','3.9. Os equipamentos devem ser compatíveis com o sistema operacional Microsoft Windows 1O Professional 64bits. 3.1O. O equipamento, incluindo todas as suas peças componentes, como por exemplo: microprocessador, placa mãe, ventoinhas, fonte de alimentação, placas de vídeo e demais componentes internos necessários, deverão em condições normais de operação atender ao nível de conforto sonoro segundo a NBR 10152 ou norma equivalente internacional , avaliada segundo os parâmetros do subtipo ''Escritórios-Salas de Gerência, Salas de Projetos e de Administração'' não excedendo 35 dB(A)".').
et_provenance('c134_2023_et_00019','et_ocs_134_2023',paragraphs([19])).
et_provenance_page('c134_2023_et_00019','et_ocs_134_2023',pages([21])).
et_clause_scope('c134_2023_et_00019','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00020','ET 4','4. PROPOSTA DE PREÇOS').
clause_of('c134_2023_et_00020','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',20,'4. PROPOSTA DE PREÇOS').
et_source_item('et_ocs_134_2023',20,'4').
et_source_location('et_ocs_134_2023',20,pages([21])).
et_specification('et_ocs_134_2023',20,'notebook_supply_and_manufacturer_warranty','documented_item','4. PROPOSTA DE PREÇOS').
et_provenance('c134_2023_et_00020','et_ocs_134_2023',paragraphs([20])).
et_provenance_page('c134_2023_et_00020','et_ocs_134_2023',pages([21])).
et_clause_scope('c134_2023_et_00020','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00021','ET 4.1','4.1. A Licitante deverá cotar, em valores unitários e globais , o fornecimento dos equipamentos que constituem objeto da licitação, considerando a garantia pelo período de 36 (trinta e seis) meses, acrescidos de todos os componentes , acessórios , software, licenças de uso e opcionais necessários à operação plena do conjunto, de acordo com as exigências do edital e seus anexos.').
clause_of('c134_2023_et_00021','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',21,'4.1. A Licitante deverá cotar, em valores unitários e globais , o fornecimento dos equipamentos que constituem objeto da licitação, considerando a garantia pelo período de 36 (trinta e seis) meses, acrescidos de todos os componentes , acessórios , software, licenças de uso e opcionais necessários à operação plena do conjunto, de acordo com as exigências do edital e seus anexos.').
et_source_item('et_ocs_134_2023',21,'4.1').
et_source_location('et_ocs_134_2023',21,pages([21])).
et_specification('et_ocs_134_2023',21,'notebook_supply_and_manufacturer_warranty','documented_item','4.1. A Licitante deverá cotar, em valores unitários e globais , o fornecimento dos equipamentos que constituem objeto da licitação, considerando a garantia pelo período de 36 (trinta e seis) meses, acrescidos de todos os componentes , acessórios , software, licenças de uso e opcionais necessários à operação plena do conjunto, de acordo com as exigências do edital e seus anexos.').
et_provenance('c134_2023_et_00021','et_ocs_134_2023',paragraphs([21])).
et_provenance_page('c134_2023_et_00021','et_ocs_134_2023',pages([21])).
et_clause_scope('c134_2023_et_00021','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00022','ET 4.2','4.2. Os preços deverão ser preenchidos conforme o modelo de planilha apresentado no Anexo li do Edital.').
clause_of('c134_2023_et_00022','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',22,'4.2. Os preços deverão ser preenchidos conforme o modelo de planilha apresentado no Anexo li do Edital.').
et_source_item('et_ocs_134_2023',22,'4.2').
et_source_location('et_ocs_134_2023',22,pages([21])).
et_specification('et_ocs_134_2023',22,'notebook_supply_and_manufacturer_warranty','documented_item','4.2. Os preços deverão ser preenchidos conforme o modelo de planilha apresentado no Anexo li do Edital.').
et_provenance('c134_2023_et_00022','et_ocs_134_2023',paragraphs([22])).
et_provenance_page('c134_2023_et_00022','et_ocs_134_2023',pages([21])).
et_clause_scope('c134_2023_et_00022','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00023','ET 4.3','4.3. Caberá à equipe técnica do BNDES responsável pela análise das propostas a validação dos resultados dos cálculos apresentados pela Licitante.').
clause_of('c134_2023_et_00023','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',23,'4.3. Caberá à equipe técnica do BNDES responsável pela análise das propostas a validação dos resultados dos cálculos apresentados pela Licitante.').
et_source_item('et_ocs_134_2023',23,'4.3').
et_source_location('et_ocs_134_2023',23,pages([21])).
et_specification('et_ocs_134_2023',23,'notebook_supply_and_manufacturer_warranty','documented_item','4.3. Caberá à equipe técnica do BNDES responsável pela análise das propostas a validação dos resultados dos cálculos apresentados pela Licitante.').
et_provenance('c134_2023_et_00023','et_ocs_134_2023',paragraphs([23])).
et_provenance_page('c134_2023_et_00023','et_ocs_134_2023',pages([21])).
et_clause_scope('c134_2023_et_00023','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00024','ET 4.4','4.4 . As descrições constantes no Anexo li do Edital , "Planilhas de Formação de Preços", estão apresentadas em forma resumida, sendo obrigatória, portanto , a consulta às respectivas especificações neste documento, para a correta definição do material , equipamentos e serviços a serem fornecidos.').
clause_of('c134_2023_et_00024','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',24,'4.4 . As descrições constantes no Anexo li do Edital , "Planilhas de Formação de Preços", estão apresentadas em forma resumida, sendo obrigatória, portanto , a consulta às respectivas especificações neste documento, para a correta definição do material , equipamentos e serviços a serem fornecidos.').
et_source_item('et_ocs_134_2023',24,'4.4').
et_source_location('et_ocs_134_2023',24,pages([21])).
et_specification('et_ocs_134_2023',24,'notebook_supply_and_manufacturer_warranty','documented_item','4.4 . As descrições constantes no Anexo li do Edital , "Planilhas de Formação de Preços", estão apresentadas em forma resumida, sendo obrigatória, portanto , a consulta às respectivas especificações neste documento, para a correta definição do material , equipamentos e serviços a serem fornecidos.').
et_provenance('c134_2023_et_00024','et_ocs_134_2023',paragraphs([24])).
et_provenance_page('c134_2023_et_00024','et_ocs_134_2023',pages([21])).
et_clause_scope('c134_2023_et_00024','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00025','ET 4.5','4.5. Nos preços cotados deverão estar incluídas todas as despesas com salários , encargos sociais , fiscais e comerciais , impostos, taxas e quaisquer outros tributos , quando aplicáveis.').
clause_of('c134_2023_et_00025','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',25,'4.5. Nos preços cotados deverão estar incluídas todas as despesas com salários , encargos sociais , fiscais e comerciais , impostos, taxas e quaisquer outros tributos , quando aplicáveis.').
et_source_item('et_ocs_134_2023',25,'4.5').
et_source_location('et_ocs_134_2023',25,pages([21])).
et_specification('et_ocs_134_2023',25,'notebook_supply_and_manufacturer_warranty','documented_item','4.5. Nos preços cotados deverão estar incluídas todas as despesas com salários , encargos sociais , fiscais e comerciais , impostos, taxas e quaisquer outros tributos , quando aplicáveis.').
et_provenance('c134_2023_et_00025','et_ocs_134_2023',paragraphs([25])).
et_provenance_page('c134_2023_et_00025','et_ocs_134_2023',pages([21])).
et_clause_scope('c134_2023_et_00025','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00026','ET 4.6','4.6. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas , devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado , com todos os preços expressos em Reais (R$).').
clause_of('c134_2023_et_00026','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',26,'4.6. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas , devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado , com todos os preços expressos em Reais (R$).').
et_source_item('et_ocs_134_2023',26,'4.6').
et_source_location('et_ocs_134_2023',26,pages([21])).
et_specification('et_ocs_134_2023',26,'notebook_supply_and_manufacturer_warranty','documented_item','4.6. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas , devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado , com todos os preços expressos em Reais (R$).').
et_provenance('c134_2023_et_00026','et_ocs_134_2023',paragraphs([26])).
et_provenance_page('c134_2023_et_00026','et_ocs_134_2023',pages([21])).
et_clause_scope('c134_2023_et_00026','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00027','ET 4.7','4.7. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos , a partir da data de abertura das propostas.').
clause_of('c134_2023_et_00027','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',27,'4.7. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos , a partir da data de abertura das propostas.').
et_source_item('et_ocs_134_2023',27,'4.7').
et_source_location('et_ocs_134_2023',27,pages([21])).
et_specification('et_ocs_134_2023',27,'notebook_supply_and_manufacturer_warranty','documented_item','4.7. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos , a partir da data de abertura das propostas.').
et_provenance('c134_2023_et_00027','et_ocs_134_2023',paragraphs([27])).
et_provenance_page('c134_2023_et_00027','et_ocs_134_2023',pages([21])).
et_clause_scope('c134_2023_et_00027','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00028','ET 5','5. REQUISITOS PARA ACEITAÇÃO DA PROPOSTA').
clause_of('c134_2023_et_00028','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',28,'5. REQUISITOS PARA ACEITAÇÃO DA PROPOSTA').
et_source_item('et_ocs_134_2023',28,'5').
et_source_location('et_ocs_134_2023',28,pages([21])).
et_specification('et_ocs_134_2023',28,'notebook_supply_and_manufacturer_warranty','documented_item','5. REQUISITOS PARA ACEITAÇÃO DA PROPOSTA').
et_provenance('c134_2023_et_00028','et_ocs_134_2023',paragraphs([28])).
et_provenance_page('c134_2023_et_00028','et_ocs_134_2023',pages([21])).
et_clause_scope('c134_2023_et_00028','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00029','ET 5','Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno').
clause_of('c134_2023_et_00029','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',29,'Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno').
et_source_item('et_ocs_134_2023',29,'pagina_22').
et_source_location('et_ocs_134_2023',29,pages([22])).
et_specification('et_ocs_134_2023',29,'notebook_supply_and_manufacturer_warranty','documented_item','Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno').
et_provenance('c134_2023_et_00029','et_ocs_134_2023',paragraphs([29])).
et_provenance_page('c134_2023_et_00029','et_ocs_134_2023',pages([22])).
et_clause_scope('c134_2023_et_00029','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00030','ET 5.1','5.1. Serão exigidos, para aceitação da proposta, os seguintes requisitos:').
clause_of('c134_2023_et_00030','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',30,'5.1. Serão exigidos, para aceitação da proposta, os seguintes requisitos:').
et_source_item('et_ocs_134_2023',30,'5.1').
et_source_location('et_ocs_134_2023',30,pages([22])).
et_specification('et_ocs_134_2023',30,'notebook_supply_and_manufacturer_warranty','documented_item','5.1. Serão exigidos, para aceitação da proposta, os seguintes requisitos:').
et_provenance('c134_2023_et_00030','et_ocs_134_2023',paragraphs([30])).
et_provenance_page('c134_2023_et_00030','et_ocs_134_2023',pages([22])).
et_clause_scope('c134_2023_et_00030','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00031','ET 5.1.1','5.1.1. Planilha de preços preenchida, conforme o modelo de planilha apresentado no Anexo 11 do Edital ; 5.1.2.Declaração da própria Licitante de que atende a todos os requisitos constantes nestas Especificações Técnicas , conforme modelo definido no Anexo V do Edital: Modelo de Declaração de Atendimento aos Requisitos; 5.1.3.Declaração da própria Licitante de que contratará, junto ao fabricante dos equipamentos a serem fornecidos , a garantia, nas condições definidas nestas Especificações Técnicas , conforme modelo definido no Anexo V do Edital: Modelo de Declaração de Atendimento à Garantia;').
clause_of('c134_2023_et_00031','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',31,'5.1.1. Planilha de preços preenchida, conforme o modelo de planilha apresentado no Anexo 11 do Edital ; 5.1.2.Declaração da própria Licitante de que atende a todos os requisitos constantes nestas Especificações Técnicas , conforme modelo definido no Anexo V do Edital: Modelo de Declaração de Atendimento aos Requisitos; 5.1.3.Declaração da própria Licitante de que contratará, junto ao fabricante dos equipamentos a serem fornecidos , a garantia, nas condições definidas nestas Especificações Técnicas , conforme modelo definido no Anexo V do Edital: Modelo de Declaração de Atendimento à Garantia;').
et_source_item('et_ocs_134_2023',31,'5.1.1').
et_source_location('et_ocs_134_2023',31,pages([22])).
et_specification('et_ocs_134_2023',31,'notebook_supply_and_manufacturer_warranty','documented_item','5.1.1. Planilha de preços preenchida, conforme o modelo de planilha apresentado no Anexo 11 do Edital ; 5.1.2.Declaração da própria Licitante de que atende a todos os requisitos constantes nestas Especificações Técnicas , conforme modelo definido no Anexo V do Edital: Modelo de Declaração de Atendimento aos Requisitos; 5.1.3.Declaração da própria Licitante de que contratará, junto ao fabricante dos equipamentos a serem fornecidos , a garantia, nas condições definidas nestas Especificações Técnicas , conforme modelo definido no Anexo V do Edital: Modelo de Declaração de Atendimento à Garantia;').
et_provenance('c134_2023_et_00031','et_ocs_134_2023',paragraphs([31])).
et_provenance_page('c134_2023_et_00031','et_ocs_134_2023',pages([22])).
et_clause_scope('c134_2023_et_00031','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00032','ET 5.1','5.1 .4.Documento contendo, obrigatoriamente, a descrição detalhada com códigos do fabricante e quantidade de todos os itens ofertados em atendimento ao objeto da licitação, assim como a documentação original (maniuais, folheto de dados) , e certificações e declarações exigidas dos equipamentos ofertados (item 6.15) , para fins de comprovação dos requisitos técnicos; 5.1.5.Documentação complementar, se requisitada pela equipe técnica de apoio ao Pregoeiro ou pela Comissão , tais como catálogos , declarações do fabricante , página impressa do site do fabricante na Internet, laudos da ABNT ou de outra entidade técnica pertinente ou quaisquer outros documentos que comprovem o atendimento às especificações.').
clause_of('c134_2023_et_00032','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',32,'5.1 .4.Documento contendo, obrigatoriamente, a descrição detalhada com códigos do fabricante e quantidade de todos os itens ofertados em atendimento ao objeto da licitação, assim como a documentação original (maniuais, folheto de dados) , e certificações e declarações exigidas dos equipamentos ofertados (item 6.15) , para fins de comprovação dos requisitos técnicos; 5.1.5.Documentação complementar, se requisitada pela equipe técnica de apoio ao Pregoeiro ou pela Comissão , tais como catálogos , declarações do fabricante , página impressa do site do fabricante na Internet, laudos da ABNT ou de outra entidade técnica pertinente ou quaisquer outros documentos que comprovem o atendimento às especificações.').
et_source_item('et_ocs_134_2023',32,'5.1').
et_source_location('et_ocs_134_2023',32,pages([22])).
et_specification('et_ocs_134_2023',32,'notebook_supply_and_manufacturer_warranty','documented_item','5.1 .4.Documento contendo, obrigatoriamente, a descrição detalhada com códigos do fabricante e quantidade de todos os itens ofertados em atendimento ao objeto da licitação, assim como a documentação original (maniuais, folheto de dados) , e certificações e declarações exigidas dos equipamentos ofertados (item 6.15) , para fins de comprovação dos requisitos técnicos; 5.1.5.Documentação complementar, se requisitada pela equipe técnica de apoio ao Pregoeiro ou pela Comissão , tais como catálogos , declarações do fabricante , página impressa do site do fabricante na Internet, laudos da ABNT ou de outra entidade técnica pertinente ou quaisquer outros documentos que comprovem o atendimento às especificações.').
et_provenance('c134_2023_et_00032','et_ocs_134_2023',paragraphs([32])).
et_provenance_page('c134_2023_et_00032','et_ocs_134_2023',pages([22])).
et_clause_scope('c134_2023_et_00032','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00033','ET 5.1.5.1','5.1.5.1. Na hipótese de conflito entre a informação sobre atendimento a requisito técnico que consta na documentação complementar e a que consta na declaração referente ao item 5.1.2, prevalecerá, para fins de análise por parte do BNDES, o disposto na documentação complementar apresentada. 5.1.6.Como condição para aceitação da proposta, a equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar consultas ao site do fabricante na Internet, com o objetivo de esclarecer dúvidas sobre as características dos equipamentos, assim como , realizar diligências com vistas a validar a conformidade aos requisitos técnicos mínimos exigidos nestas Especificações Técnicas.').
clause_of('c134_2023_et_00033','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',33,'5.1.5.1. Na hipótese de conflito entre a informação sobre atendimento a requisito técnico que consta na documentação complementar e a que consta na declaração referente ao item 5.1.2, prevalecerá, para fins de análise por parte do BNDES, o disposto na documentação complementar apresentada. 5.1.6.Como condição para aceitação da proposta, a equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar consultas ao site do fabricante na Internet, com o objetivo de esclarecer dúvidas sobre as características dos equipamentos, assim como , realizar diligências com vistas a validar a conformidade aos requisitos técnicos mínimos exigidos nestas Especificações Técnicas.').
et_source_item('et_ocs_134_2023',33,'5.1.5.1').
et_source_location('et_ocs_134_2023',33,pages([22])).
et_specification('et_ocs_134_2023',33,'notebook_supply_and_manufacturer_warranty','documented_item','5.1.5.1. Na hipótese de conflito entre a informação sobre atendimento a requisito técnico que consta na documentação complementar e a que consta na declaração referente ao item 5.1.2, prevalecerá, para fins de análise por parte do BNDES, o disposto na documentação complementar apresentada. 5.1.6.Como condição para aceitação da proposta, a equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar consultas ao site do fabricante na Internet, com o objetivo de esclarecer dúvidas sobre as características dos equipamentos, assim como , realizar diligências com vistas a validar a conformidade aos requisitos técnicos mínimos exigidos nestas Especificações Técnicas.').
et_provenance('c134_2023_et_00033','et_ocs_134_2023',paragraphs([33])).
et_provenance_page('c134_2023_et_00033','et_ocs_134_2023',pages([22])).
et_clause_scope('c134_2023_et_00033','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00034','ET 6','6. ESPECIFICAÇÕES DOS MICROCOMPUTADORES (NOTEBOOKS)').
clause_of('c134_2023_et_00034','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',34,'6. ESPECIFICAÇÕES DOS MICROCOMPUTADORES (NOTEBOOKS)').
et_source_item('et_ocs_134_2023',34,'6').
et_source_location('et_ocs_134_2023',34,pages([22])).
et_specification('et_ocs_134_2023',34,'notebook_supply_and_manufacturer_warranty','documented_item','6. ESPECIFICAÇÕES DOS MICROCOMPUTADORES (NOTEBOOKS)').
et_provenance('c134_2023_et_00034','et_ocs_134_2023',paragraphs([34])).
et_provenance_page('c134_2023_et_00034','et_ocs_134_2023',pages([22])).
et_clause_scope('c134_2023_et_00034','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00035','ET 6.1','6.1. Processador Os equipamentos deverão ser fornecidos com processador com desempenho (benchmark) igual ou superior a 7.500, sendo adotado para fins desta comparação o site público da empresa PassMark® Software Pty Ltd , www.cpubenchmark.net, na seção High End CPU Chart, tendo como base a referência "CPU Mark Rating" com a classe "CPU Class" na categoria Notebook; 6.1.1.Deverá suportar a execução de instruções em 64bits e 32bits ; 6.1.2.Deverá suportar recursos de virtualização assistida por hardware, incluindo AMO-V ou Intel VTx; 6.1.3.Deverá possuir Thermal Design Power (TOP) de no máximo 28 W;').
clause_of('c134_2023_et_00035','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',35,'6.1. Processador Os equipamentos deverão ser fornecidos com processador com desempenho (benchmark) igual ou superior a 7.500, sendo adotado para fins desta comparação o site público da empresa PassMark® Software Pty Ltd , www.cpubenchmark.net, na seção High End CPU Chart, tendo como base a referência "CPU Mark Rating" com a classe "CPU Class" na categoria Notebook; 6.1.1.Deverá suportar a execução de instruções em 64bits e 32bits ; 6.1.2.Deverá suportar recursos de virtualização assistida por hardware, incluindo AMO-V ou Intel VTx; 6.1.3.Deverá possuir Thermal Design Power (TOP) de no máximo 28 W;').
et_source_item('et_ocs_134_2023',35,'6.1').
et_source_location('et_ocs_134_2023',35,pages([22])).
et_specification('et_ocs_134_2023',35,'notebook_supply_and_manufacturer_warranty','documented_item','6.1. Processador Os equipamentos deverão ser fornecidos com processador com desempenho (benchmark) igual ou superior a 7.500, sendo adotado para fins desta comparação o site público da empresa PassMark® Software Pty Ltd , www.cpubenchmark.net, na seção High End CPU Chart, tendo como base a referência "CPU Mark Rating" com a classe "CPU Class" na categoria Notebook; 6.1.1.Deverá suportar a execução de instruções em 64bits e 32bits ; 6.1.2.Deverá suportar recursos de virtualização assistida por hardware, incluindo AMO-V ou Intel VTx; 6.1.3.Deverá possuir Thermal Design Power (TOP) de no máximo 28 W;').
et_provenance('c134_2023_et_00035','et_ocs_134_2023',paragraphs([35])).
et_provenance_page('c134_2023_et_00035','et_ocs_134_2023',pages([22])).
et_clause_scope('c134_2023_et_00035','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00036','ET 6.1','Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno').
clause_of('c134_2023_et_00036','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',36,'Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno').
et_source_item('et_ocs_134_2023',36,'pagina_23').
et_source_location('et_ocs_134_2023',36,pages([23])).
et_specification('et_ocs_134_2023',36,'notebook_supply_and_manufacturer_warranty','documented_item','Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno').
et_provenance('c134_2023_et_00036','et_ocs_134_2023',paragraphs([36])).
et_provenance_page('c134_2023_et_00036','et_ocs_134_2023',pages([23])).
et_clause_scope('c134_2023_et_00036','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00037','ET 6.1','6.1.4.A construção do processador deverá considerar a Litografia de no máximo 14nm (quatorze nanômetros) ;').
clause_of('c134_2023_et_00037','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',37,'6.1.4.A construção do processador deverá considerar a Litografia de no máximo 14nm (quatorze nanômetros) ;').
et_source_item('et_ocs_134_2023',37,'pagina_23').
et_source_location('et_ocs_134_2023',37,pages([23])).
et_specification('et_ocs_134_2023',37,'notebook_supply_and_manufacturer_warranty','documented_item','6.1.4.A construção do processador deverá considerar a Litografia de no máximo 14nm (quatorze nanômetros) ;').
et_provenance('c134_2023_et_00037','et_ocs_134_2023',paragraphs([37])).
et_provenance_page('c134_2023_et_00037','et_ocs_134_2023',pages([23])).
et_clause_scope('c134_2023_et_00037','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00038','ET 6.1','6.1.5.A geração do processador deverá ser no mínimo a penúltima geração lançada pelo fabricante do processador.').
clause_of('c134_2023_et_00038','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',38,'6.1.5.A geração do processador deverá ser no mínimo a penúltima geração lançada pelo fabricante do processador.').
et_source_item('et_ocs_134_2023',38,'pagina_23').
et_source_location('et_ocs_134_2023',38,pages([23])).
et_specification('et_ocs_134_2023',38,'notebook_supply_and_manufacturer_warranty','documented_item','6.1.5.A geração do processador deverá ser no mínimo a penúltima geração lançada pelo fabricante do processador.').
et_provenance('c134_2023_et_00038','et_ocs_134_2023',paragraphs([38])).
et_provenance_page('c134_2023_et_00038','et_ocs_134_2023',pages([23])).
et_clause_scope('c134_2023_et_00038','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00039','ET 6.2','6.2. B/0S').
clause_of('c134_2023_et_00039','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',39,'6.2. B/0S').
et_source_item('et_ocs_134_2023',39,'6.2').
et_source_location('et_ocs_134_2023',39,pages([23])).
et_specification('et_ocs_134_2023',39,'notebook_supply_and_manufacturer_warranty','documented_item','6.2. B/0S').
et_provenance('c134_2023_et_00039','et_ocs_134_2023',paragraphs([39])).
et_provenance_page('c134_2023_et_00039','et_ocs_134_2023',pages([23])).
et_clause_scope('c134_2023_et_00039','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00040','ET 6.2.1','6.2.1 . Segurança e Atualizações').
clause_of('c134_2023_et_00040','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',40,'6.2.1 . Segurança e Atualizações').
et_source_item('et_ocs_134_2023',40,'6.2.1').
et_source_location('et_ocs_134_2023',40,pages([23])).
et_specification('et_ocs_134_2023',40,'notebook_supply_and_manufacturer_warranty','documented_item','6.2.1 . Segurança e Atualizações').
et_provenance('c134_2023_et_00040','et_ocs_134_2023',paragraphs([40])).
et_provenance_page('c134_2023_et_00040','et_ocs_134_2023',pages([23])).
et_clause_scope('c134_2023_et_00040','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00041','ET 6.2.1.1','6.2.1.1. BIOS português ou inglês, em conformidade com a especificação UEFI (http://www.uefi.org). O fabricante do BIOS deverá ser membro da Unified Extensible Firmware Interface (UEFI - http://www.uefi.org/members).').
clause_of('c134_2023_et_00041','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',41,'6.2.1.1. BIOS português ou inglês, em conformidade com a especificação UEFI (http://www.uefi.org). O fabricante do BIOS deverá ser membro da Unified Extensible Firmware Interface (UEFI - http://www.uefi.org/members).').
et_source_item('et_ocs_134_2023',41,'6.2.1.1').
et_source_location('et_ocs_134_2023',41,pages([23])).
et_specification('et_ocs_134_2023',41,'notebook_supply_and_manufacturer_warranty','documented_item','6.2.1.1. BIOS português ou inglês, em conformidade com a especificação UEFI (http://www.uefi.org). O fabricante do BIOS deverá ser membro da Unified Extensible Firmware Interface (UEFI - http://www.uefi.org/members).').
et_provenance('c134_2023_et_00041','et_ocs_134_2023',paragraphs([41])).
et_provenance_page('c134_2023_et_00041','et_ocs_134_2023',pages([23])).
et_clause_scope('c134_2023_et_00041','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00042','ET 6.2.1','6.2.1 .2. Implementação em "flash memory", em inglês ou portu!~uês, atualizável diretamente pelo microcomputador, sem requerer troca de chip, com senhas separadas para acesso do usuário comum e do administrador do equipamento, e, suportando o registro de número de série do equipamento, podendo estes números , ser lidos , remotamente via comandos DMI 2.0 ou superior.').
clause_of('c134_2023_et_00042','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',42,'6.2.1 .2. Implementação em "flash memory", em inglês ou portu!~uês, atualizável diretamente pelo microcomputador, sem requerer troca de chip, com senhas separadas para acesso do usuário comum e do administrador do equipamento, e, suportando o registro de número de série do equipamento, podendo estes números , ser lidos , remotamente via comandos DMI 2.0 ou superior.').
et_source_item('et_ocs_134_2023',42,'6.2.1').
et_source_location('et_ocs_134_2023',42,pages([23])).
et_specification('et_ocs_134_2023',42,'notebook_supply_and_manufacturer_warranty','documented_item','6.2.1 .2. Implementação em "flash memory", em inglês ou portu!~uês, atualizável diretamente pelo microcomputador, sem requerer troca de chip, com senhas separadas para acesso do usuário comum e do administrador do equipamento, e, suportando o registro de número de série do equipamento, podendo estes números , ser lidos , remotamente via comandos DMI 2.0 ou superior.').
et_provenance('c134_2023_et_00042','et_ocs_134_2023',paragraphs([42])).
et_provenance_page('c134_2023_et_00042','et_ocs_134_2023',pages([23])).
et_clause_scope('c134_2023_et_00042','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00043','ET 6.2.1','6.2.1 .3. Proteção contra alterações não autorizadas no BIOS para mitigação do risco de contaminação por vírus de BIOS.').
clause_of('c134_2023_et_00043','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',43,'6.2.1 .3. Proteção contra alterações não autorizadas no BIOS para mitigação do risco de contaminação por vírus de BIOS.').
et_source_item('et_ocs_134_2023',43,'6.2.1').
et_source_location('et_ocs_134_2023',43,pages([23])).
et_specification('et_ocs_134_2023',43,'notebook_supply_and_manufacturer_warranty','documented_item','6.2.1 .3. Proteção contra alterações não autorizadas no BIOS para mitigação do risco de contaminação por vírus de BIOS.').
et_provenance('c134_2023_et_00043','et_ocs_134_2023',paragraphs([43])).
et_provenance_page('c134_2023_et_00043','et_ocs_134_2023',pages([23])).
et_clause_scope('c134_2023_et_00043','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00044','ET 6.2.1.4','6.2.1.4. O BIOS deverá ser fornecida com todas as atualizações mais recentes já aplicadas.').
clause_of('c134_2023_et_00044','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',44,'6.2.1.4. O BIOS deverá ser fornecida com todas as atualizações mais recentes já aplicadas.').
et_source_item('et_ocs_134_2023',44,'6.2.1.4').
et_source_location('et_ocs_134_2023',44,pages([23])).
et_specification('et_ocs_134_2023',44,'notebook_supply_and_manufacturer_warranty','documented_item','6.2.1.4. O BIOS deverá ser fornecida com todas as atualizações mais recentes já aplicadas.').
et_provenance('c134_2023_et_00044','et_ocs_134_2023',paragraphs([44])).
et_provenance_page('c134_2023_et_00044','et_ocs_134_2023',pages([23])).
et_clause_scope('c134_2023_et_00044','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00045','ET 6.2.1','6.2.1 .5. As atualizações do BIOS, quando necessárias, devem ser disponibilizadas no website do fabricante.').
clause_of('c134_2023_et_00045','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',45,'6.2.1 .5. As atualizações do BIOS, quando necessárias, devem ser disponibilizadas no website do fabricante.').
et_source_item('et_ocs_134_2023',45,'6.2.1').
et_source_location('et_ocs_134_2023',45,pages([23])).
et_specification('et_ocs_134_2023',45,'notebook_supply_and_manufacturer_warranty','documented_item','6.2.1 .5. As atualizações do BIOS, quando necessárias, devem ser disponibilizadas no website do fabricante.').
et_provenance('c134_2023_et_00045','et_ocs_134_2023',paragraphs([45])).
et_provenance_page('c134_2023_et_00045','et_ocs_134_2023',pages([23])).
et_clause_scope('c134_2023_et_00045','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00046','ET 6.2.1','6.2.1 .6. Deve permitir que as atualizações de BIOS possam ser distribuídas e aplicadas remotamente, de maneira não assistida, através de políticas de grupo ( Group Policies Objects) do Windows. Caso contrário , a Contratada deverá fornecer software que permita a atualização de firmware/vers{fo do BIOS de forma remota (via rede) e não assistida para um único ou um conjunto específico de equipamentos.').
clause_of('c134_2023_et_00046','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',46,'6.2.1 .6. Deve permitir que as atualizações de BIOS possam ser distribuídas e aplicadas remotamente, de maneira não assistida, através de políticas de grupo ( Group Policies Objects) do Windows. Caso contrário , a Contratada deverá fornecer software que permita a atualização de firmware/vers{fo do BIOS de forma remota (via rede) e não assistida para um único ou um conjunto específico de equipamentos.').
et_source_item('et_ocs_134_2023',46,'6.2.1').
et_source_location('et_ocs_134_2023',46,pages([23])).
et_specification('et_ocs_134_2023',46,'notebook_supply_and_manufacturer_warranty','documented_item','6.2.1 .6. Deve permitir que as atualizações de BIOS possam ser distribuídas e aplicadas remotamente, de maneira não assistida, através de políticas de grupo ( Group Policies Objects) do Windows. Caso contrário , a Contratada deverá fornecer software que permita a atualização de firmware/vers{fo do BIOS de forma remota (via rede) e não assistida para um único ou um conjunto específico de equipamentos.').
et_provenance('c134_2023_et_00046','et_ocs_134_2023',paragraphs([46])).
et_provenance_page('c134_2023_et_00046','et_ocs_134_2023',pages([23])).
et_clause_scope('c134_2023_et_00046','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00047','ET 6.2.2','6.2.2. Configuração').
clause_of('c134_2023_et_00047','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',47,'6.2.2. Configuração').
et_source_item('et_ocs_134_2023',47,'6.2.2').
et_source_location('et_ocs_134_2023',47,pages([23])).
et_specification('et_ocs_134_2023',47,'notebook_supply_and_manufacturer_warranty','documented_item','6.2.2. Configuração').
et_provenance('c134_2023_et_00047','et_ocs_134_2023',paragraphs([47])).
et_provenance_page('c134_2023_et_00047','et_ocs_134_2023',pages([23])).
et_clause_scope('c134_2023_et_00047','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00048','ET 6.2.2.1','6.2.2.1. O BIOS deverá permitir a configuração da sequência de boot, de modo que seja possível iniciar o desktop a partir da placa de rede e de alguma porta USB.').
clause_of('c134_2023_et_00048','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',48,'6.2.2.1. O BIOS deverá permitir a configuração da sequência de boot, de modo que seja possível iniciar o desktop a partir da placa de rede e de alguma porta USB.').
et_source_item('et_ocs_134_2023',48,'6.2.2.1').
et_source_location('et_ocs_134_2023',48,pages([23])).
et_specification('et_ocs_134_2023',48,'notebook_supply_and_manufacturer_warranty','documented_item','6.2.2.1. O BIOS deverá permitir a configuração da sequência de boot, de modo que seja possível iniciar o desktop a partir da placa de rede e de alguma porta USB.').
et_provenance('c134_2023_et_00048','et_ocs_134_2023',paragraphs([48])).
et_provenance_page('c134_2023_et_00048','et_ocs_134_2023',pages([23])).
et_clause_scope('c134_2023_et_00048','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00049','ET 6.2.3','6.2.3. Capacidade de Gerenciamento do Hardware').
clause_of('c134_2023_et_00049','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',49,'6.2.3. Capacidade de Gerenciamento do Hardware').
et_source_item('et_ocs_134_2023',49,'6.2.3').
et_source_location('et_ocs_134_2023',49,pages([23])).
et_specification('et_ocs_134_2023',49,'notebook_supply_and_manufacturer_warranty','documented_item','6.2.3. Capacidade de Gerenciamento do Hardware').
et_provenance('c134_2023_et_00049','et_ocs_134_2023',paragraphs([49])).
et_provenance_page('c134_2023_et_00049','et_ocs_134_2023',pages([23])).
et_clause_scope('c134_2023_et_00049','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00050','ET 6.2.3.1','6.2.3.1. Dispõe de ferramenta de diagnóstico de saúde do hardware para, no minImo, processo de boot, módulos de memória RAM e dispositivo de armazenamento (SSD) , com execução de testes independente do estado/versão sistema operacional. O acompanhamento da execução dos testes deve ser exibido através de interface gráfica para devido acompanhamento do iusuário.').
clause_of('c134_2023_et_00050','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',50,'6.2.3.1. Dispõe de ferramenta de diagnóstico de saúde do hardware para, no minImo, processo de boot, módulos de memória RAM e dispositivo de armazenamento (SSD) , com execução de testes independente do estado/versão sistema operacional. O acompanhamento da execução dos testes deve ser exibido através de interface gráfica para devido acompanhamento do iusuário.').
et_source_item('et_ocs_134_2023',50,'6.2.3.1').
et_source_location('et_ocs_134_2023',50,pages([23])).
et_specification('et_ocs_134_2023',50,'notebook_supply_and_manufacturer_warranty','documented_item','6.2.3.1. Dispõe de ferramenta de diagnóstico de saúde do hardware para, no minImo, processo de boot, módulos de memória RAM e dispositivo de armazenamento (SSD) , com execução de testes independente do estado/versão sistema operacional. O acompanhamento da execução dos testes deve ser exibido através de interface gráfica para devido acompanhamento do iusuário.').
et_provenance('c134_2023_et_00050','et_ocs_134_2023',paragraphs([50])).
et_provenance_page('c134_2023_et_00050','et_ocs_134_2023',pages([23])).
et_clause_scope('c134_2023_et_00050','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00051','ET 6.2.3.2','6.2.3.2. O BIOS deverá ser compatível com os modos de economia de energia do sistema operacional Microsoft Windows 1O, otimizando o consumo de energia de dispositivos como placa principal , disco rígido e monitor de vídeo. Deverá também permitir o desligamento automático do disco rígido e do monitor de vídeo após determinado tempo, e seu religamento pelo usuário através de movimento no dispositivo apontador (mouse) ou no teclado;').
clause_of('c134_2023_et_00051','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',51,'6.2.3.2. O BIOS deverá ser compatível com os modos de economia de energia do sistema operacional Microsoft Windows 1O, otimizando o consumo de energia de dispositivos como placa principal , disco rígido e monitor de vídeo. Deverá também permitir o desligamento automático do disco rígido e do monitor de vídeo após determinado tempo, e seu religamento pelo usuário através de movimento no dispositivo apontador (mouse) ou no teclado;').
et_source_item('et_ocs_134_2023',51,'6.2.3.2').
et_source_location('et_ocs_134_2023',51,pages([23])).
et_specification('et_ocs_134_2023',51,'notebook_supply_and_manufacturer_warranty','documented_item','6.2.3.2. O BIOS deverá ser compatível com os modos de economia de energia do sistema operacional Microsoft Windows 1O, otimizando o consumo de energia de dispositivos como placa principal , disco rígido e monitor de vídeo. Deverá também permitir o desligamento automático do disco rígido e do monitor de vídeo após determinado tempo, e seu religamento pelo usuário através de movimento no dispositivo apontador (mouse) ou no teclado;').
et_provenance('c134_2023_et_00051','et_ocs_134_2023',paragraphs([51])).
et_provenance_page('c134_2023_et_00051','et_ocs_134_2023',pages([23])).
et_clause_scope('c134_2023_et_00051','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00052','ET 6.2.3.2','Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno').
clause_of('c134_2023_et_00052','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',52,'Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno').
et_source_item('et_ocs_134_2023',52,'pagina_24').
et_source_location('et_ocs_134_2023',52,pages([24])).
et_specification('et_ocs_134_2023',52,'notebook_supply_and_manufacturer_warranty','documented_item','Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno').
et_provenance('c134_2023_et_00052','et_ocs_134_2023',paragraphs([52])).
et_provenance_page('c134_2023_et_00052','et_ocs_134_2023',pages([24])).
et_clause_scope('c134_2023_et_00052','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00053','ET 6.2.3.3','6.2.3.3. Deverá possuir recursos de controle de permissão através de senhas , uma para inicializar os notebooks e outra para acesso a alterações das configurações do BIOS.').
clause_of('c134_2023_et_00053','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',53,'6.2.3.3. Deverá possuir recursos de controle de permissão através de senhas , uma para inicializar os notebooks e outra para acesso a alterações das configurações do BIOS.').
et_source_item('et_ocs_134_2023',53,'6.2.3.3').
et_source_location('et_ocs_134_2023',53,pages([24])).
et_specification('et_ocs_134_2023',53,'notebook_supply_and_manufacturer_warranty','documented_item','6.2.3.3. Deverá possuir recursos de controle de permissão através de senhas , uma para inicializar os notebooks e outra para acesso a alterações das configurações do BIOS.').
et_provenance('c134_2023_et_00053','et_ocs_134_2023',paragraphs([53])).
et_provenance_page('c134_2023_et_00053','et_ocs_134_2023',pages([24])).
et_clause_scope('c134_2023_et_00053','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00054','ET 6.3','6.3. Memória').
clause_of('c134_2023_et_00054','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',54,'6.3. Memória').
et_source_item('et_ocs_134_2023',54,'6.3').
et_source_location('et_ocs_134_2023',54,pages([24])).
et_specification('et_ocs_134_2023',54,'notebook_supply_and_manufacturer_warranty','documented_item','6.3. Memória').
et_provenance('c134_2023_et_00054','et_ocs_134_2023',paragraphs([54])).
et_provenance_page('c134_2023_et_00054','et_ocs_134_2023',pages([24])).
et_clause_scope('c134_2023_et_00054','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00055','ET 6.3.1','6.3.1. Capacidade').
clause_of('c134_2023_et_00055','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',55,'6.3.1. Capacidade').
et_source_item('et_ocs_134_2023',55,'6.3.1').
et_source_location('et_ocs_134_2023',55,pages([24])).
et_specification('et_ocs_134_2023',55,'notebook_supply_and_manufacturer_warranty','documented_item','6.3.1. Capacidade').
et_provenance('c134_2023_et_00055','et_ocs_134_2023',paragraphs([55])).
et_provenance_page('c134_2023_et_00055','et_ocs_134_2023',pages([24])).
et_clause_scope('c134_2023_et_00055','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00056','ET 6.3.1.1','6.3.1.1. A memória RAM física instalada deverá ser de, no mínimo, 16 (dezesseis) GB.').
clause_of('c134_2023_et_00056','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',56,'6.3.1.1. A memória RAM física instalada deverá ser de, no mínimo, 16 (dezesseis) GB.').
et_source_item('et_ocs_134_2023',56,'6.3.1.1').
et_source_location('et_ocs_134_2023',56,pages([24])).
et_specification('et_ocs_134_2023',56,'notebook_supply_and_manufacturer_warranty','documented_item','6.3.1.1. A memória RAM física instalada deverá ser de, no mínimo, 16 (dezesseis) GB.').
et_provenance('c134_2023_et_00056','et_ocs_134_2023',paragraphs([56])).
et_provenance_page('c134_2023_et_00056','et_ocs_134_2023',pages([24])).
et_clause_scope('c134_2023_et_00056','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00057','ET 6.3.2','6.3.2. Tecnologia 6.3.3.A memória deverá ser do tipo DDR-4, com frequência de no mínimo 2.400 MHz.').
clause_of('c134_2023_et_00057','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',57,'6.3.2. Tecnologia 6.3.3.A memória deverá ser do tipo DDR-4, com frequência de no mínimo 2.400 MHz.').
et_source_item('et_ocs_134_2023',57,'6.3.2').
et_source_location('et_ocs_134_2023',57,pages([24])).
et_specification('et_ocs_134_2023',57,'notebook_supply_and_manufacturer_warranty','documented_item','6.3.2. Tecnologia 6.3.3.A memória deverá ser do tipo DDR-4, com frequência de no mínimo 2.400 MHz.').
et_provenance('c134_2023_et_00057','et_ocs_134_2023',paragraphs([57])).
et_provenance_page('c134_2023_et_00057','et_ocs_134_2023',pages([24])).
et_clause_scope('c134_2023_et_00057','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00058','ET 6.4','6.4. Armazenamento interno 6.4.1.Unidade M.2 com interface PCle NVMe (Non-Volatile Mernory Express) e capacidade mínima de 256 GB (duzentos e cinquenta e seis gigabytes) em estado sólido (SSD); 6.4.2.Desempenho mínimo: velocidade de leitura sequencial de 1500MB/s e velocidade de gravação sequencial de 800MB/s; 6.4.3.Tempo médio entre falhas (MTBF) mínimo de: 1 (um) milhão de horas;').
clause_of('c134_2023_et_00058','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',58,'6.4. Armazenamento interno 6.4.1.Unidade M.2 com interface PCle NVMe (Non-Volatile Mernory Express) e capacidade mínima de 256 GB (duzentos e cinquenta e seis gigabytes) em estado sólido (SSD); 6.4.2.Desempenho mínimo: velocidade de leitura sequencial de 1500MB/s e velocidade de gravação sequencial de 800MB/s; 6.4.3.Tempo médio entre falhas (MTBF) mínimo de: 1 (um) milhão de horas;').
et_source_item('et_ocs_134_2023',58,'6.4').
et_source_location('et_ocs_134_2023',58,pages([24])).
et_specification('et_ocs_134_2023',58,'notebook_supply_and_manufacturer_warranty','documented_item','6.4. Armazenamento interno 6.4.1.Unidade M.2 com interface PCle NVMe (Non-Volatile Mernory Express) e capacidade mínima de 256 GB (duzentos e cinquenta e seis gigabytes) em estado sólido (SSD); 6.4.2.Desempenho mínimo: velocidade de leitura sequencial de 1500MB/s e velocidade de gravação sequencial de 800MB/s; 6.4.3.Tempo médio entre falhas (MTBF) mínimo de: 1 (um) milhão de horas;').
et_provenance('c134_2023_et_00058','et_ocs_134_2023',paragraphs([58])).
et_provenance_page('c134_2023_et_00058','et_ocs_134_2023',pages([24])).
et_clause_scope('c134_2023_et_00058','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00059','ET 6.5','6.5. Interfaces de rede e conectividade').
clause_of('c134_2023_et_00059','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',59,'6.5. Interfaces de rede e conectividade').
et_source_item('et_ocs_134_2023',59,'6.5').
et_source_location('et_ocs_134_2023',59,pages([24])).
et_specification('et_ocs_134_2023',59,'notebook_supply_and_manufacturer_warranty','documented_item','6.5. Interfaces de rede e conectividade').
et_provenance('c134_2023_et_00059','et_ocs_134_2023',paragraphs([59])).
et_provenance_page('c134_2023_et_00059','et_ocs_134_2023',pages([24])).
et_clause_scope('c134_2023_et_00059','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00060','ET 6.5.1','6.5.1 . Rede cabeada (LAN)').
clause_of('c134_2023_et_00060','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',60,'6.5.1 . Rede cabeada (LAN)').
et_source_item('et_ocs_134_2023',60,'6.5.1').
et_source_location('et_ocs_134_2023',60,pages([24])).
et_specification('et_ocs_134_2023',60,'notebook_supply_and_manufacturer_warranty','documented_item','6.5.1 . Rede cabeada (LAN)').
et_provenance('c134_2023_et_00060','et_ocs_134_2023',paragraphs([60])).
et_provenance_page('c134_2023_et_00060','et_ocs_134_2023',pages([24])).
et_clause_scope('c134_2023_et_00060','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00061','ET 6.5.1.1','6.5.1.1. A interface de rede cabeada deve ser compatível com redes Gigabit Ethernet (1000 Mb/s) , no padrão 1000BASE-T, com conectores R,J-45 e com capacidade de autonegociação e auto-sense. Será aceito adaptador RJ45 para porta miniRJ45, desde que mantenha as funcionalidades exigidas pam a interface.').
clause_of('c134_2023_et_00061','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',61,'6.5.1.1. A interface de rede cabeada deve ser compatível com redes Gigabit Ethernet (1000 Mb/s) , no padrão 1000BASE-T, com conectores R,J-45 e com capacidade de autonegociação e auto-sense. Será aceito adaptador RJ45 para porta miniRJ45, desde que mantenha as funcionalidades exigidas pam a interface.').
et_source_item('et_ocs_134_2023',61,'6.5.1.1').
et_source_location('et_ocs_134_2023',61,pages([24])).
et_specification('et_ocs_134_2023',61,'notebook_supply_and_manufacturer_warranty','documented_item','6.5.1.1. A interface de rede cabeada deve ser compatível com redes Gigabit Ethernet (1000 Mb/s) , no padrão 1000BASE-T, com conectores R,J-45 e com capacidade de autonegociação e auto-sense. Será aceito adaptador RJ45 para porta miniRJ45, desde que mantenha as funcionalidades exigidas pam a interface.').
et_provenance('c134_2023_et_00061','et_ocs_134_2023',paragraphs([61])).
et_provenance_page('c134_2023_et_00061','et_ocs_134_2023',pages([24])).
et_clause_scope('c134_2023_et_00061','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00062','ET 6.5.1.2','6.5.1.2. Deve suportar tráfego multicast à taxa mínima de 10Mb/s').
clause_of('c134_2023_et_00062','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',62,'6.5.1.2. Deve suportar tráfego multicast à taxa mínima de 10Mb/s').
et_source_item('et_ocs_134_2023',62,'6.5.1.2').
et_source_location('et_ocs_134_2023',62,pages([24])).
et_specification('et_ocs_134_2023',62,'notebook_supply_and_manufacturer_warranty','documented_item','6.5.1.2. Deve suportar tráfego multicast à taxa mínima de 10Mb/s').
et_provenance('c134_2023_et_00062','et_ocs_134_2023',paragraphs([62])).
et_provenance_page('c134_2023_et_00062','et_ocs_134_2023',pages([24])).
et_clause_scope('c134_2023_et_00062','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00063','ET 6.5.2','6.5.2. Rede sem fio (WLAN) O notebookdeverá possuir dispositivo wireless integrado dual band (2,4GHz e 5GHz), com suporte aos padrões IEEE 802.11 n/ac/ax.').
clause_of('c134_2023_et_00063','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',63,'6.5.2. Rede sem fio (WLAN) O notebookdeverá possuir dispositivo wireless integrado dual band (2,4GHz e 5GHz), com suporte aos padrões IEEE 802.11 n/ac/ax.').
et_source_item('et_ocs_134_2023',63,'6.5.2').
et_source_location('et_ocs_134_2023',63,pages([24])).
et_specification('et_ocs_134_2023',63,'notebook_supply_and_manufacturer_warranty','documented_item','6.5.2. Rede sem fio (WLAN) O notebookdeverá possuir dispositivo wireless integrado dual band (2,4GHz e 5GHz), com suporte aos padrões IEEE 802.11 n/ac/ax.').
et_provenance('c134_2023_et_00063','et_ocs_134_2023',paragraphs([63])).
et_provenance_page('c134_2023_et_00063','et_ocs_134_2023',pages([24])).
et_clause_scope('c134_2023_et_00063','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00064','ET 6.5.3','6.5.3. Bluetooth').
clause_of('c134_2023_et_00064','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',64,'6.5.3. Bluetooth').
et_source_item('et_ocs_134_2023',64,'6.5.3').
et_source_location('et_ocs_134_2023',64,pages([24])).
et_specification('et_ocs_134_2023',64,'notebook_supply_and_manufacturer_warranty','documented_item','6.5.3. Bluetooth').
et_provenance('c134_2023_et_00064','et_ocs_134_2023',paragraphs([64])).
et_provenance_page('c134_2023_et_00064','et_ocs_134_2023',pages([24])).
et_clause_scope('c134_2023_et_00064','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00065','ET 6.5.3.1','6.5.3.1. O notebook deverá possuir interface Bluetooth integrada, na versão 4.0 (BLE) ou superior.').
clause_of('c134_2023_et_00065','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',65,'6.5.3.1. O notebook deverá possuir interface Bluetooth integrada, na versão 4.0 (BLE) ou superior.').
et_source_item('et_ocs_134_2023',65,'6.5.3.1').
et_source_location('et_ocs_134_2023',65,pages([24])).
et_specification('et_ocs_134_2023',65,'notebook_supply_and_manufacturer_warranty','documented_item','6.5.3.1. O notebook deverá possuir interface Bluetooth integrada, na versão 4.0 (BLE) ou superior.').
et_provenance('c134_2023_et_00065','et_ocs_134_2023',paragraphs([65])).
et_provenance_page('c134_2023_et_00065','et_ocs_134_2023',pages([24])).
et_clause_scope('c134_2023_et_00065','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00066','ET 6.5.4','6.5.4. Portas USB').
clause_of('c134_2023_et_00066','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',66,'6.5.4. Portas USB').
et_source_item('et_ocs_134_2023',66,'6.5.4').
et_source_location('et_ocs_134_2023',66,pages([24])).
et_specification('et_ocs_134_2023',66,'notebook_supply_and_manufacturer_warranty','documented_item','6.5.4. Portas USB').
et_provenance('c134_2023_et_00066','et_ocs_134_2023',paragraphs([66])).
et_provenance_page('c134_2023_et_00066','et_ocs_134_2023',pages([24])).
et_clause_scope('c134_2023_et_00066','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00067','ET 6.5.4.1','6.5.4.1. O notebook deverá possuir pelo menos 3 (três) portas USB, sendo ao menos:').
clause_of('c134_2023_et_00067','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',67,'6.5.4.1. O notebook deverá possuir pelo menos 3 (três) portas USB, sendo ao menos:').
et_source_item('et_ocs_134_2023',67,'6.5.4.1').
et_source_location('et_ocs_134_2023',67,pages([24])).
et_specification('et_ocs_134_2023',67,'notebook_supply_and_manufacturer_warranty','documented_item','6.5.4.1. O notebook deverá possuir pelo menos 3 (três) portas USB, sendo ao menos:').
et_provenance('c134_2023_et_00067','et_ocs_134_2023',paragraphs([67])).
et_provenance_page('c134_2023_et_00067','et_ocs_134_2023',pages([24])).
et_clause_scope('c134_2023_et_00067','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00068','ET 6.5.4.2','6.5.4.2. 1 (um) conector USB tipo C capaz de transferir dados, vídeo e carregar o equipamento através da conexão de uma dock station.').
clause_of('c134_2023_et_00068','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',68,'6.5.4.2. 1 (um) conector USB tipo C capaz de transferir dados, vídeo e carregar o equipamento através da conexão de uma dock station.').
et_source_item('et_ocs_134_2023',68,'6.5.4.2').
et_source_location('et_ocs_134_2023',68,pages([24])).
et_specification('et_ocs_134_2023',68,'notebook_supply_and_manufacturer_warranty','documented_item','6.5.4.2. 1 (um) conector USB tipo C capaz de transferir dados, vídeo e carregar o equipamento através da conexão de uma dock station.').
et_provenance('c134_2023_et_00068','et_ocs_134_2023',paragraphs([68])).
et_provenance_page('c134_2023_et_00068','et_ocs_134_2023',pages([24])).
et_clause_scope('c134_2023_et_00068','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00069','ET 6.5.4.3','6.5.4.3. 1 (uma) porta Tipo A versão 3.1 ou superior.').
clause_of('c134_2023_et_00069','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',69,'6.5.4.3. 1 (uma) porta Tipo A versão 3.1 ou superior.').
et_source_item('et_ocs_134_2023',69,'6.5.4.3').
et_source_location('et_ocs_134_2023',69,pages([24])).
et_specification('et_ocs_134_2023',69,'notebook_supply_and_manufacturer_warranty','documented_item','6.5.4.3. 1 (uma) porta Tipo A versão 3.1 ou superior.').
et_provenance('c134_2023_et_00069','et_ocs_134_2023',paragraphs([69])).
et_provenance_page('c134_2023_et_00069','et_ocs_134_2023',pages([24])).
et_clause_scope('c134_2023_et_00069','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00070','ET 6.5.4.4','6.5.4.4. 1 (uma) porta Tipo A versão 2.0 ou superior.').
clause_of('c134_2023_et_00070','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',70,'6.5.4.4. 1 (uma) porta Tipo A versão 2.0 ou superior.').
et_source_item('et_ocs_134_2023',70,'6.5.4.4').
et_source_location('et_ocs_134_2023',70,pages([24])).
et_specification('et_ocs_134_2023',70,'notebook_supply_and_manufacturer_warranty','documented_item','6.5.4.4. 1 (uma) porta Tipo A versão 2.0 ou superior.').
et_provenance('c134_2023_et_00070','et_ocs_134_2023',paragraphs([70])).
et_provenance_page('c134_2023_et_00070','et_ocs_134_2023',pages([24])).
et_clause_scope('c134_2023_et_00070','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00071','ET 6.5.4.4','Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno').
clause_of('c134_2023_et_00071','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',71,'Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno').
et_source_item('et_ocs_134_2023',71,'pagina_25').
et_source_location('et_ocs_134_2023',71,pages([25])).
et_specification('et_ocs_134_2023',71,'notebook_supply_and_manufacturer_warranty','documented_item','Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno').
et_provenance('c134_2023_et_00071','et_ocs_134_2023',paragraphs([71])).
et_provenance_page('c134_2023_et_00071','et_ocs_134_2023',pages([25])).
et_clause_scope('c134_2023_et_00071','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00072','ET 6.5.5','6.5.5. Conectores de vídeo').
clause_of('c134_2023_et_00072','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',72,'6.5.5. Conectores de vídeo').
et_source_item('et_ocs_134_2023',72,'6.5.5').
et_source_location('et_ocs_134_2023',72,pages([25])).
et_specification('et_ocs_134_2023',72,'notebook_supply_and_manufacturer_warranty','documented_item','6.5.5. Conectores de vídeo').
et_provenance('c134_2023_et_00072','et_ocs_134_2023',paragraphs([72])).
et_provenance_page('c134_2023_et_00072','et_ocs_134_2023',pages([25])).
et_clause_scope('c134_2023_et_00072','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00073','ET 6.5.5.1','6.5.5.1. O notebook deverá possuir uma porta HDMI para conexão a monitor externo.').
clause_of('c134_2023_et_00073','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',73,'6.5.5.1. O notebook deverá possuir uma porta HDMI para conexão a monitor externo.').
et_source_item('et_ocs_134_2023',73,'6.5.5.1').
et_source_location('et_ocs_134_2023',73,pages([25])).
et_specification('et_ocs_134_2023',73,'notebook_supply_and_manufacturer_warranty','documented_item','6.5.5.1. O notebook deverá possuir uma porta HDMI para conexão a monitor externo.').
et_provenance('c134_2023_et_00073','et_ocs_134_2023',paragraphs([73])).
et_provenance_page('c134_2023_et_00073','et_ocs_134_2023',pages([25])).
et_clause_scope('c134_2023_et_00073','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00074','ET 6.6','6.6. Monitor').
clause_of('c134_2023_et_00074','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',74,'6.6. Monitor').
et_source_item('et_ocs_134_2023',74,'6.6').
et_source_location('et_ocs_134_2023',74,pages([25])).
et_specification('et_ocs_134_2023',74,'notebook_supply_and_manufacturer_warranty','documented_item','6.6. Monitor').
et_provenance('c134_2023_et_00074','et_ocs_134_2023',paragraphs([74])).
et_provenance_page('c134_2023_et_00074','et_ocs_134_2023',pages([25])).
et_clause_scope('c134_2023_et_00074','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00075','ET 6.6.1','6.6.1 . Tamanho').
clause_of('c134_2023_et_00075','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',75,'6.6.1 . Tamanho').
et_source_item('et_ocs_134_2023',75,'6.6.1').
et_source_location('et_ocs_134_2023',75,pages([25])).
et_specification('et_ocs_134_2023',75,'notebook_supply_and_manufacturer_warranty','documented_item','6.6.1 . Tamanho').
et_provenance('c134_2023_et_00075','et_ocs_134_2023',paragraphs([75])).
et_provenance_page('c134_2023_et_00075','et_ocs_134_2023',pages([25])).
et_clause_scope('c134_2023_et_00075','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00076','ET 6.6.1.1','6.6.1.1. Mínimo de 12,5" (doze polegadas e meia) e máximo de 14,5" (catorze polegadas e meia).').
clause_of('c134_2023_et_00076','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',76,'6.6.1.1. Mínimo de 12,5" (doze polegadas e meia) e máximo de 14,5" (catorze polegadas e meia).').
et_source_item('et_ocs_134_2023',76,'6.6.1.1').
et_source_location('et_ocs_134_2023',76,pages([25])).
et_specification('et_ocs_134_2023',76,'notebook_supply_and_manufacturer_warranty','documented_item','6.6.1.1. Mínimo de 12,5" (doze polegadas e meia) e máximo de 14,5" (catorze polegadas e meia).').
et_provenance('c134_2023_et_00076','et_ocs_134_2023',paragraphs([76])).
et_provenance_page('c134_2023_et_00076','et_ocs_134_2023',pages([25])).
et_clause_scope('c134_2023_et_00076','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00077','ET 6.6.2','6.6.2. Resolução do monitor').
clause_of('c134_2023_et_00077','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',77,'6.6.2. Resolução do monitor').
et_source_item('et_ocs_134_2023',77,'6.6.2').
et_source_location('et_ocs_134_2023',77,pages([25])).
et_specification('et_ocs_134_2023',77,'notebook_supply_and_manufacturer_warranty','documented_item','6.6.2. Resolução do monitor').
et_provenance('c134_2023_et_00077','et_ocs_134_2023',paragraphs([77])).
et_provenance_page('c134_2023_et_00077','et_ocs_134_2023',pages([25])).
et_clause_scope('c134_2023_et_00077','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00078','ET 6.6.2.1','6.6.2.1. Resolução mínima de 1920x1080 (Full HD).').
clause_of('c134_2023_et_00078','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',78,'6.6.2.1. Resolução mínima de 1920x1080 (Full HD).').
et_source_item('et_ocs_134_2023',78,'6.6.2.1').
et_source_location('et_ocs_134_2023',78,pages([25])).
et_specification('et_ocs_134_2023',78,'notebook_supply_and_manufacturer_warranty','documented_item','6.6.2.1. Resolução mínima de 1920x1080 (Full HD).').
et_provenance('c134_2023_et_00078','et_ocs_134_2023',paragraphs([78])).
et_provenance_page('c134_2023_et_00078','et_ocs_134_2023',pages([25])).
et_clause_scope('c134_2023_et_00078','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00079','ET 6.6.2.2','6.6.2.2. Taxa de atualização mínima de 60 Hz.').
clause_of('c134_2023_et_00079','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',79,'6.6.2.2. Taxa de atualização mínima de 60 Hz.').
et_source_item('et_ocs_134_2023',79,'6.6.2.2').
et_source_location('et_ocs_134_2023',79,pages([25])).
et_specification('et_ocs_134_2023',79,'notebook_supply_and_manufacturer_warranty','documented_item','6.6.2.2. Taxa de atualização mínima de 60 Hz.').
et_provenance('c134_2023_et_00079','et_ocs_134_2023',paragraphs([79])).
et_provenance_page('c134_2023_et_00079','et_ocs_134_2023',pages([25])).
et_clause_scope('c134_2023_et_00079','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00080','ET 6.7','6.7 . Interface de vídeo').
clause_of('c134_2023_et_00080','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',80,'6.7 . Interface de vídeo').
et_source_item('et_ocs_134_2023',80,'6.7').
et_source_location('et_ocs_134_2023',80,pages([25])).
et_specification('et_ocs_134_2023',80,'notebook_supply_and_manufacturer_warranty','documented_item','6.7 . Interface de vídeo').
et_provenance('c134_2023_et_00080','et_ocs_134_2023',paragraphs([80])).
et_provenance_page('c134_2023_et_00080','et_ocs_134_2023',pages([25])).
et_clause_scope('c134_2023_et_00080','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00081','ET 6','6. 7 .1 . Placa de vídeo').
clause_of('c134_2023_et_00081','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',81,'6. 7 .1 . Placa de vídeo').
et_source_item('et_ocs_134_2023',81,'6').
et_source_location('et_ocs_134_2023',81,pages([25])).
et_specification('et_ocs_134_2023',81,'notebook_supply_and_manufacturer_warranty','documented_item','6. 7 .1 . Placa de vídeo').
et_provenance('c134_2023_et_00081','et_ocs_134_2023',paragraphs([81])).
et_provenance_page('c134_2023_et_00081','et_ocs_134_2023',pages([25])).
et_clause_scope('c134_2023_et_00081','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00082','ET 6','6. 7 .1 .1 . Serão aceitos notebooks com placa de vídeo dedicada, integrada à placa mãe ou cujo processador principal tenha processador gráfico integrado.').
clause_of('c134_2023_et_00082','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',82,'6. 7 .1 .1 . Serão aceitos notebooks com placa de vídeo dedicada, integrada à placa mãe ou cujo processador principal tenha processador gráfico integrado.').
et_source_item('et_ocs_134_2023',82,'6').
et_source_location('et_ocs_134_2023',82,pages([25])).
et_specification('et_ocs_134_2023',82,'notebook_supply_and_manufacturer_warranty','documented_item','6. 7 .1 .1 . Serão aceitos notebooks com placa de vídeo dedicada, integrada à placa mãe ou cujo processador principal tenha processador gráfico integrado.').
et_provenance('c134_2023_et_00082','et_ocs_134_2023',paragraphs([82])).
et_provenance_page('c134_2023_et_00082','et_ocs_134_2023',pages([25])).
et_clause_scope('c134_2023_et_00082','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00083','ET 6.7.2','6.7.2. Resolução da placa de vídeo').
clause_of('c134_2023_et_00083','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',83,'6.7.2. Resolução da placa de vídeo').
et_source_item('et_ocs_134_2023',83,'6.7.2').
et_source_location('et_ocs_134_2023',83,pages([25])).
et_specification('et_ocs_134_2023',83,'notebook_supply_and_manufacturer_warranty','documented_item','6.7.2. Resolução da placa de vídeo').
et_provenance('c134_2023_et_00083','et_ocs_134_2023',paragraphs([83])).
et_provenance_page('c134_2023_et_00083','et_ocs_134_2023',pages([25])).
et_clause_scope('c134_2023_et_00083','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00084','ET 6.7.2.1','6.7.2.1. A interface de vídeo deverá ser capaz de fornecer para um monitor externo (HDMI) resolução mínima de 1920x1080 com qualidade de cor de 32 bpp (trinta e dois bits por pixel) , e taxa de atualização de, pelo menos , 60 Hz.').
clause_of('c134_2023_et_00084','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',84,'6.7.2.1. A interface de vídeo deverá ser capaz de fornecer para um monitor externo (HDMI) resolução mínima de 1920x1080 com qualidade de cor de 32 bpp (trinta e dois bits por pixel) , e taxa de atualização de, pelo menos , 60 Hz.').
et_source_item('et_ocs_134_2023',84,'6.7.2.1').
et_source_location('et_ocs_134_2023',84,pages([25])).
et_specification('et_ocs_134_2023',84,'notebook_supply_and_manufacturer_warranty','documented_item','6.7.2.1. A interface de vídeo deverá ser capaz de fornecer para um monitor externo (HDMI) resolução mínima de 1920x1080 com qualidade de cor de 32 bpp (trinta e dois bits por pixel) , e taxa de atualização de, pelo menos , 60 Hz.').
et_provenance('c134_2023_et_00084','et_ocs_134_2023',paragraphs([84])).
et_provenance_page('c134_2023_et_00084','et_ocs_134_2023',pages([25])).
et_clause_scope('c134_2023_et_00084','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00085','ET 6.7.3','6.7.3. Memória da placa de vídeo').
clause_of('c134_2023_et_00085','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',85,'6.7.3. Memória da placa de vídeo').
et_source_item('et_ocs_134_2023',85,'6.7.3').
et_source_location('et_ocs_134_2023',85,pages([25])).
et_specification('et_ocs_134_2023',85,'notebook_supply_and_manufacturer_warranty','documented_item','6.7.3. Memória da placa de vídeo').
et_provenance('c134_2023_et_00085','et_ocs_134_2023',paragraphs([85])).
et_provenance_page('c134_2023_et_00085','et_ocs_134_2023',pages([25])).
et_clause_scope('c134_2023_et_00085','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00086','ET 6.7.3.1','6.7.3.1. A interface de vídeo deverá ser capaz de utilizar sob demanda, no mínimo, 1GB (um gigabyte) de memória, podendo ser utilizada a memória principal através de alocação dinâmica.').
clause_of('c134_2023_et_00086','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',86,'6.7.3.1. A interface de vídeo deverá ser capaz de utilizar sob demanda, no mínimo, 1GB (um gigabyte) de memória, podendo ser utilizada a memória principal através de alocação dinâmica.').
et_source_item('et_ocs_134_2023',86,'6.7.3.1').
et_source_location('et_ocs_134_2023',86,pages([25])).
et_specification('et_ocs_134_2023',86,'notebook_supply_and_manufacturer_warranty','documented_item','6.7.3.1. A interface de vídeo deverá ser capaz de utilizar sob demanda, no mínimo, 1GB (um gigabyte) de memória, podendo ser utilizada a memória principal através de alocação dinâmica.').
et_provenance('c134_2023_et_00086','et_ocs_134_2023',paragraphs([86])).
et_provenance_page('c134_2023_et_00086','et_ocs_134_2023',pages([25])).
et_clause_scope('c134_2023_et_00086','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00087','ET 6.8','6.8. Multimídia').
clause_of('c134_2023_et_00087','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',87,'6.8. Multimídia').
et_source_item('et_ocs_134_2023',87,'6.8').
et_source_location('et_ocs_134_2023',87,pages([25])).
et_specification('et_ocs_134_2023',87,'notebook_supply_and_manufacturer_warranty','documented_item','6.8. Multimídia').
et_provenance('c134_2023_et_00087','et_ocs_134_2023',paragraphs([87])).
et_provenance_page('c134_2023_et_00087','et_ocs_134_2023',pages([25])).
et_clause_scope('c134_2023_et_00087','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00088','ET 6.8.1','6.8.1 . Entrada e saída de Áudio').
clause_of('c134_2023_et_00088','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',88,'6.8.1 . Entrada e saída de Áudio').
et_source_item('et_ocs_134_2023',88,'6.8.1').
et_source_location('et_ocs_134_2023',88,pages([25])).
et_specification('et_ocs_134_2023',88,'notebook_supply_and_manufacturer_warranty','documented_item','6.8.1 . Entrada e saída de Áudio').
et_provenance('c134_2023_et_00088','et_ocs_134_2023',paragraphs([88])).
et_provenance_page('c134_2023_et_00088','et_ocs_134_2023',pages([25])).
et_clause_scope('c134_2023_et_00088','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00089','ET 6.8.1','6.8.1 .1 . O notebook deverá possuir entrada para microfone e saída para fone de ouvido em um conector P2 do tipo "combo".').
clause_of('c134_2023_et_00089','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',89,'6.8.1 .1 . O notebook deverá possuir entrada para microfone e saída para fone de ouvido em um conector P2 do tipo "combo".').
et_source_item('et_ocs_134_2023',89,'6.8.1').
et_source_location('et_ocs_134_2023',89,pages([25])).
et_specification('et_ocs_134_2023',89,'notebook_supply_and_manufacturer_warranty','documented_item','6.8.1 .1 . O notebook deverá possuir entrada para microfone e saída para fone de ouvido em um conector P2 do tipo "combo".').
et_provenance('c134_2023_et_00089','et_ocs_134_2023',paragraphs([89])).
et_provenance_page('c134_2023_et_00089','et_ocs_134_2023',pages([25])).
et_clause_scope('c134_2023_et_00089','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00090','ET 6.8.2','6.8.2. Alto-falantes e microfone').
clause_of('c134_2023_et_00090','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',90,'6.8.2. Alto-falantes e microfone').
et_source_item('et_ocs_134_2023',90,'6.8.2').
et_source_location('et_ocs_134_2023',90,pages([25])).
et_specification('et_ocs_134_2023',90,'notebook_supply_and_manufacturer_warranty','documented_item','6.8.2. Alto-falantes e microfone').
et_provenance('c134_2023_et_00090','et_ocs_134_2023',paragraphs([90])).
et_provenance_page('c134_2023_et_00090','et_ocs_134_2023',pages([25])).
et_clause_scope('c134_2023_et_00090','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00091','ET 6.8.2.1','6.8.2.1. O notebook deverá possuir alto-falantes estéreo e microfone embutido.').
clause_of('c134_2023_et_00091','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',91,'6.8.2.1. O notebook deverá possuir alto-falantes estéreo e microfone embutido.').
et_source_item('et_ocs_134_2023',91,'6.8.2.1').
et_source_location('et_ocs_134_2023',91,pages([25])).
et_specification('et_ocs_134_2023',91,'notebook_supply_and_manufacturer_warranty','documented_item','6.8.2.1. O notebook deverá possuir alto-falantes estéreo e microfone embutido.').
et_provenance('c134_2023_et_00091','et_ocs_134_2023',paragraphs([91])).
et_provenance_page('c134_2023_et_00091','et_ocs_134_2023',pages([25])).
et_clause_scope('c134_2023_et_00091','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00092','ET 6.8.3','6.8.3. Controladora de som').
clause_of('c134_2023_et_00092','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',92,'6.8.3. Controladora de som').
et_source_item('et_ocs_134_2023',92,'6.8.3').
et_source_location('et_ocs_134_2023',92,pages([25])).
et_specification('et_ocs_134_2023',92,'notebook_supply_and_manufacturer_warranty','documented_item','6.8.3. Controladora de som').
et_provenance('c134_2023_et_00092','et_ocs_134_2023',paragraphs([92])).
et_provenance_page('c134_2023_et_00092','et_ocs_134_2023',pages([25])).
et_clause_scope('c134_2023_et_00092','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00093','ET 6.8.3.1','6.8.3.1. O notebook deverá possuir controladora de áudio estéreo de alta definição (High Definition) com taxa mínima de 16 (dezesseis) bits.').
clause_of('c134_2023_et_00093','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',93,'6.8.3.1. O notebook deverá possuir controladora de áudio estéreo de alta definição (High Definition) com taxa mínima de 16 (dezesseis) bits.').
et_source_item('et_ocs_134_2023',93,'6.8.3.1').
et_source_location('et_ocs_134_2023',93,pages([25])).
et_specification('et_ocs_134_2023',93,'notebook_supply_and_manufacturer_warranty','documented_item','6.8.3.1. O notebook deverá possuir controladora de áudio estéreo de alta definição (High Definition) com taxa mínima de 16 (dezesseis) bits.').
et_provenance('c134_2023_et_00093','et_ocs_134_2023',paragraphs([93])).
et_provenance_page('c134_2023_et_00093','et_ocs_134_2023',pages([25])).
et_clause_scope('c134_2023_et_00093','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00094','ET 6.8.4','6.8.4. Câmera de vídeo').
clause_of('c134_2023_et_00094','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',94,'6.8.4. Câmera de vídeo').
et_source_item('et_ocs_134_2023',94,'6.8.4').
et_source_location('et_ocs_134_2023',94,pages([25])).
et_specification('et_ocs_134_2023',94,'notebook_supply_and_manufacturer_warranty','documented_item','6.8.4. Câmera de vídeo').
et_provenance('c134_2023_et_00094','et_ocs_134_2023',paragraphs([94])).
et_provenance_page('c134_2023_et_00094','et_ocs_134_2023',pages([25])).
et_clause_scope('c134_2023_et_00094','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00095','ET 6.8.4.1','6.8.4.1. O notebook deverá possuir câmera de vídeo integrada ( web cam) com resolução mínima de 720p.').
clause_of('c134_2023_et_00095','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',95,'6.8.4.1. O notebook deverá possuir câmera de vídeo integrada ( web cam) com resolução mínima de 720p.').
et_source_item('et_ocs_134_2023',95,'6.8.4.1').
et_source_location('et_ocs_134_2023',95,pages([25])).
et_specification('et_ocs_134_2023',95,'notebook_supply_and_manufacturer_warranty','documented_item','6.8.4.1. O notebook deverá possuir câmera de vídeo integrada ( web cam) com resolução mínima de 720p.').
et_provenance('c134_2023_et_00095','et_ocs_134_2023',paragraphs([95])).
et_provenance_page('c134_2023_et_00095','et_ocs_134_2023',pages([25])).
et_clause_scope('c134_2023_et_00095','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00096','ET 6.8.4.1','Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno').
clause_of('c134_2023_et_00096','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',96,'Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno').
et_source_item('et_ocs_134_2023',96,'pagina_26').
et_source_location('et_ocs_134_2023',96,pages([26])).
et_specification('et_ocs_134_2023',96,'notebook_supply_and_manufacturer_warranty','documented_item','Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno').
et_provenance('c134_2023_et_00096','et_ocs_134_2023',paragraphs([96])).
et_provenance_page('c134_2023_et_00096','et_ocs_134_2023',pages([26])).
et_clause_scope('c134_2023_et_00096','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00097','ET 6.9','6.9. Componentes de entrada e saída').
clause_of('c134_2023_et_00097','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',97,'6.9. Componentes de entrada e saída').
et_source_item('et_ocs_134_2023',97,'6.9').
et_source_location('et_ocs_134_2023',97,pages([26])).
et_specification('et_ocs_134_2023',97,'notebook_supply_and_manufacturer_warranty','documented_item','6.9. Componentes de entrada e saída').
et_provenance('c134_2023_et_00097','et_ocs_134_2023',paragraphs([97])).
et_provenance_page('c134_2023_et_00097','et_ocs_134_2023',pages([26])).
et_clause_scope('c134_2023_et_00097','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00098','ET 6.9.1','6.9.1. Teclado').
clause_of('c134_2023_et_00098','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',98,'6.9.1. Teclado').
et_source_item('et_ocs_134_2023',98,'6.9.1').
et_source_location('et_ocs_134_2023',98,pages([26])).
et_specification('et_ocs_134_2023',98,'notebook_supply_and_manufacturer_warranty','documented_item','6.9.1. Teclado').
et_provenance('c134_2023_et_00098','et_ocs_134_2023',paragraphs([98])).
et_provenance_page('c134_2023_et_00098','et_ocs_134_2023',pages([26])).
et_clause_scope('c134_2023_et_00098','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00099','ET 6.9.1','6.9.1 .1. O teclado deverá ser do tipo QWERTY, padrão ABNT--2.').
clause_of('c134_2023_et_00099','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',99,'6.9.1 .1. O teclado deverá ser do tipo QWERTY, padrão ABNT--2.').
et_source_item('et_ocs_134_2023',99,'6.9.1').
et_source_location('et_ocs_134_2023',99,pages([26])).
et_specification('et_ocs_134_2023',99,'notebook_supply_and_manufacturer_warranty','documented_item','6.9.1 .1. O teclado deverá ser do tipo QWERTY, padrão ABNT--2.').
et_provenance('c134_2023_et_00099','et_ocs_134_2023',paragraphs([99])).
et_provenance_page('c134_2023_et_00099','et_ocs_134_2023',pages([26])).
et_clause_scope('c134_2023_et_00099','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00100','ET 6.9.1','6.9.1 .2. A impressão sobre as teclas deverá ser do tipo permanente, não podendo apresentar desgaste por abrasão ou uso prolongado.').
clause_of('c134_2023_et_00100','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',100,'6.9.1 .2. A impressão sobre as teclas deverá ser do tipo permanente, não podendo apresentar desgaste por abrasão ou uso prolongado.').
et_source_item('et_ocs_134_2023',100,'6.9.1').
et_source_location('et_ocs_134_2023',100,pages([26])).
et_specification('et_ocs_134_2023',100,'notebook_supply_and_manufacturer_warranty','documented_item','6.9.1 .2. A impressão sobre as teclas deverá ser do tipo permanente, não podendo apresentar desgaste por abrasão ou uso prolongado.').
et_provenance('c134_2023_et_00100','et_ocs_134_2023',paragraphs([100])).
et_provenance_page('c134_2023_et_00100','et_ocs_134_2023',pages([26])).
et_clause_scope('c134_2023_et_00100','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00101','ET 6.9.1','6.9.1 .3. O teclado deverá possuir sistema de proteção contra derramamento de líquidos.').
clause_of('c134_2023_et_00101','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',101,'6.9.1 .3. O teclado deverá possuir sistema de proteção contra derramamento de líquidos.').
et_source_item('et_ocs_134_2023',101,'6.9.1').
et_source_location('et_ocs_134_2023',101,pages([26])).
et_specification('et_ocs_134_2023',101,'notebook_supply_and_manufacturer_warranty','documented_item','6.9.1 .3. O teclado deverá possuir sistema de proteção contra derramamento de líquidos.').
et_provenance('c134_2023_et_00101','et_ocs_134_2023',paragraphs([101])).
et_provenance_page('c134_2023_et_00101','et_ocs_134_2023',pages([26])).
et_clause_scope('c134_2023_et_00101','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00102','ET 6.9.2','6.9.2. Mouse integrado').
clause_of('c134_2023_et_00102','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',102,'6.9.2. Mouse integrado').
et_source_item('et_ocs_134_2023',102,'6.9.2').
et_source_location('et_ocs_134_2023',102,pages([26])).
et_specification('et_ocs_134_2023',102,'notebook_supply_and_manufacturer_warranty','documented_item','6.9.2. Mouse integrado').
et_provenance('c134_2023_et_00102','et_ocs_134_2023',paragraphs([102])).
et_provenance_page('c134_2023_et_00102','et_ocs_134_2023',pages([26])).
et_clause_scope('c134_2023_et_00102','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00103','ET 6.9.2.1','6.9.2.1. O notebook deverá possuir um mouse integrado do tipo touchpad, com resolução mínima de 290 dpi (duzentos e noventa dots per inch) na horizontal e 290 (duzentos e noventa dots per inch) dpi na vertical.').
clause_of('c134_2023_et_00103','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',103,'6.9.2.1. O notebook deverá possuir um mouse integrado do tipo touchpad, com resolução mínima de 290 dpi (duzentos e noventa dots per inch) na horizontal e 290 (duzentos e noventa dots per inch) dpi na vertical.').
et_source_item('et_ocs_134_2023',103,'6.9.2.1').
et_source_location('et_ocs_134_2023',103,pages([26])).
et_specification('et_ocs_134_2023',103,'notebook_supply_and_manufacturer_warranty','documented_item','6.9.2.1. O notebook deverá possuir um mouse integrado do tipo touchpad, com resolução mínima de 290 dpi (duzentos e noventa dots per inch) na horizontal e 290 (duzentos e noventa dots per inch) dpi na vertical.').
et_provenance('c134_2023_et_00103','et_ocs_134_2023',paragraphs([103])).
et_provenance_page('c134_2023_et_00103','et_ocs_134_2023',pages([26])).
et_clause_scope('c134_2023_et_00103','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00104','ET 6.1','6.1 O. Segurança').
clause_of('c134_2023_et_00104','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',104,'6.1 O. Segurança').
et_source_item('et_ocs_134_2023',104,'6.1').
et_source_location('et_ocs_134_2023',104,pages([26])).
et_specification('et_ocs_134_2023',104,'notebook_supply_and_manufacturer_warranty','documented_item','6.1 O. Segurança').
et_provenance('c134_2023_et_00104','et_ocs_134_2023',paragraphs([104])).
et_provenance_page('c134_2023_et_00104','et_ocs_134_2023',pages([26])).
et_clause_scope('c134_2023_et_00104','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00105','ET 6.10.1','6.10.1. Chip TPM').
clause_of('c134_2023_et_00105','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',105,'6.10.1. Chip TPM').
et_source_item('et_ocs_134_2023',105,'6.10.1').
et_source_location('et_ocs_134_2023',105,pages([26])).
et_specification('et_ocs_134_2023',105,'notebook_supply_and_manufacturer_warranty','documented_item','6.10.1. Chip TPM').
et_provenance('c134_2023_et_00105','et_ocs_134_2023',paragraphs([105])).
et_provenance_page('c134_2023_et_00105','et_ocs_134_2023',pages([26])).
et_clause_scope('c134_2023_et_00105','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00106','ET 6.10.2','6.10.2. Deverá possuir chip de segurança Trusted Platform Module (TPM) soldado à placa mãe configurável no BIOS. O chip TPM fornecido deve ser no mínimo da versão 2.0. Devem ser fornecidos todos os drivers necessários à utilização do chip TPM. Não serão aceitos equipamentos com TPM implementados por firmware (fTPM).').
clause_of('c134_2023_et_00106','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',106,'6.10.2. Deverá possuir chip de segurança Trusted Platform Module (TPM) soldado à placa mãe configurável no BIOS. O chip TPM fornecido deve ser no mínimo da versão 2.0. Devem ser fornecidos todos os drivers necessários à utilização do chip TPM. Não serão aceitos equipamentos com TPM implementados por firmware (fTPM).').
et_source_item('et_ocs_134_2023',106,'6.10.2').
et_source_location('et_ocs_134_2023',106,pages([26])).
et_specification('et_ocs_134_2023',106,'notebook_supply_and_manufacturer_warranty','documented_item','6.10.2. Deverá possuir chip de segurança Trusted Platform Module (TPM) soldado à placa mãe configurável no BIOS. O chip TPM fornecido deve ser no mínimo da versão 2.0. Devem ser fornecidos todos os drivers necessários à utilização do chip TPM. Não serão aceitos equipamentos com TPM implementados por firmware (fTPM).').
et_provenance('c134_2023_et_00106','et_ocs_134_2023',paragraphs([106])).
et_provenance_page('c134_2023_et_00106','et_ocs_134_2023',pages([26])).
et_clause_scope('c134_2023_et_00106','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00107','ET 6.10.3','6.10.3. Leitor biométrico').
clause_of('c134_2023_et_00107','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',107,'6.10.3. Leitor biométrico').
et_source_item('et_ocs_134_2023',107,'6.10.3').
et_source_location('et_ocs_134_2023',107,pages([26])).
et_specification('et_ocs_134_2023',107,'notebook_supply_and_manufacturer_warranty','documented_item','6.10.3. Leitor biométrico').
et_provenance('c134_2023_et_00107','et_ocs_134_2023',paragraphs([107])).
et_provenance_page('c134_2023_et_00107','et_ocs_134_2023',pages([26])).
et_clause_scope('c134_2023_et_00107','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00108','ET 6.10.3.1','6.10.3.1. O notebook deverá possuir um leitor de impressão digital integrado para autenticação do usuário.').
clause_of('c134_2023_et_00108','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',108,'6.10.3.1. O notebook deverá possuir um leitor de impressão digital integrado para autenticação do usuário.').
et_source_item('et_ocs_134_2023',108,'6.10.3.1').
et_source_location('et_ocs_134_2023',108,pages([26])).
et_specification('et_ocs_134_2023',108,'notebook_supply_and_manufacturer_warranty','documented_item','6.10.3.1. O notebook deverá possuir um leitor de impressão digital integrado para autenticação do usuário.').
et_provenance('c134_2023_et_00108','et_ocs_134_2023',paragraphs([108])).
et_provenance_page('c134_2023_et_00108','et_ocs_134_2023',pages([26])).
et_clause_scope('c134_2023_et_00108','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00109','ET 6.10.4','6.10.4. Tranca física').
clause_of('c134_2023_et_00109','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',109,'6.10.4. Tranca física').
et_source_item('et_ocs_134_2023',109,'6.10.4').
et_source_location('et_ocs_134_2023',109,pages([26])).
et_specification('et_ocs_134_2023',109,'notebook_supply_and_manufacturer_warranty','documented_item','6.10.4. Tranca física').
et_provenance('c134_2023_et_00109','et_ocs_134_2023',paragraphs([109])).
et_provenance_page('c134_2023_et_00109','et_ocs_134_2023',pages([26])).
et_clause_scope('c134_2023_et_00109','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00110','ET 6.10.4.1','6.10.4.1. O notebook deverá possuir um orifício para conexão com tranca física do tipo Kensington ou similar.').
clause_of('c134_2023_et_00110','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',110,'6.10.4.1. O notebook deverá possuir um orifício para conexão com tranca física do tipo Kensington ou similar.').
et_source_item('et_ocs_134_2023',110,'6.10.4.1').
et_source_location('et_ocs_134_2023',110,pages([26])).
et_specification('et_ocs_134_2023',110,'notebook_supply_and_manufacturer_warranty','documented_item','6.10.4.1. O notebook deverá possuir um orifício para conexão com tranca física do tipo Kensington ou similar.').
et_provenance('c134_2023_et_00110','et_ocs_134_2023',paragraphs([110])).
et_provenance_page('c134_2023_et_00110','et_ocs_134_2023',pages([26])).
et_clause_scope('c134_2023_et_00110','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00111','ET 6.11','6.11. Alimentação').
clause_of('c134_2023_et_00111','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',111,'6.11. Alimentação').
et_source_item('et_ocs_134_2023',111,'6.11').
et_source_location('et_ocs_134_2023',111,pages([26])).
et_specification('et_ocs_134_2023',111,'notebook_supply_and_manufacturer_warranty','documented_item','6.11. Alimentação').
et_provenance('c134_2023_et_00111','et_ocs_134_2023',paragraphs([111])).
et_provenance_page('c134_2023_et_00111','et_ocs_134_2023',pages([26])).
et_clause_scope('c134_2023_et_00111','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00112','ET 6.11','6.11 .1 . Adaptador de força').
clause_of('c134_2023_et_00112','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',112,'6.11 .1 . Adaptador de força').
et_source_item('et_ocs_134_2023',112,'6.11').
et_source_location('et_ocs_134_2023',112,pages([26])).
et_specification('et_ocs_134_2023',112,'notebook_supply_and_manufacturer_warranty','documented_item','6.11 .1 . Adaptador de força').
et_provenance('c134_2023_et_00112','et_ocs_134_2023',paragraphs([112])).
et_provenance_page('c134_2023_et_00112','et_ocs_134_2023',pages([26])).
et_clause_scope('c134_2023_et_00112','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00113','ET 6.11.1.1','6.11.1.1. Adaptador de força AC 100-240V full range , 50/60 Hz universal, com plugue de dois ou três pinos compatível com o padrão de tomadas (NBR 14136).').
clause_of('c134_2023_et_00113','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',113,'6.11.1.1. Adaptador de força AC 100-240V full range , 50/60 Hz universal, com plugue de dois ou três pinos compatível com o padrão de tomadas (NBR 14136).').
et_source_item('et_ocs_134_2023',113,'6.11.1.1').
et_source_location('et_ocs_134_2023',113,pages([26])).
et_specification('et_ocs_134_2023',113,'notebook_supply_and_manufacturer_warranty','documented_item','6.11.1.1. Adaptador de força AC 100-240V full range , 50/60 Hz universal, com plugue de dois ou três pinos compatível com o padrão de tomadas (NBR 14136).').
et_provenance('c134_2023_et_00113','et_ocs_134_2023',paragraphs([113])).
et_provenance_page('c134_2023_et_00113','et_ocs_134_2023',pages([26])).
et_clause_scope('c134_2023_et_00113','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00114','ET 6.11.2','6.11.2. Bateria').
clause_of('c134_2023_et_00114','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',114,'6.11.2. Bateria').
et_source_item('et_ocs_134_2023',114,'6.11.2').
et_source_location('et_ocs_134_2023',114,pages([26])).
et_specification('et_ocs_134_2023',114,'notebook_supply_and_manufacturer_warranty','documented_item','6.11.2. Bateria').
et_provenance('c134_2023_et_00114','et_ocs_134_2023',paragraphs([114])).
et_provenance_page('c134_2023_et_00114','et_ocs_134_2023',pages([26])).
et_clause_scope('c134_2023_et_00114','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00115','ET 6.11.2.1','6.11.2.1. Bateria padrão, de íon de lítio (Lithium ion) , ou superior, resistente ao "efeito memória", capaz de fornecer, pelo menos, 38 Wh (trinta e oito watt-hora) , com suporte à tecnologia de carregamento rápido (carregar 80% da bateria em até 1 hora).').
clause_of('c134_2023_et_00115','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',115,'6.11.2.1. Bateria padrão, de íon de lítio (Lithium ion) , ou superior, resistente ao "efeito memória", capaz de fornecer, pelo menos, 38 Wh (trinta e oito watt-hora) , com suporte à tecnologia de carregamento rápido (carregar 80% da bateria em até 1 hora).').
et_source_item('et_ocs_134_2023',115,'6.11.2.1').
et_source_location('et_ocs_134_2023',115,pages([26])).
et_specification('et_ocs_134_2023',115,'notebook_supply_and_manufacturer_warranty','documented_item','6.11.2.1. Bateria padrão, de íon de lítio (Lithium ion) , ou superior, resistente ao "efeito memória", capaz de fornecer, pelo menos, 38 Wh (trinta e oito watt-hora) , com suporte à tecnologia de carregamento rápido (carregar 80% da bateria em até 1 hora).').
et_provenance('c134_2023_et_00115','et_ocs_134_2023',paragraphs([115])).
et_provenance_page('c134_2023_et_00115','et_ocs_134_2023',pages([26])).
et_clause_scope('c134_2023_et_00115','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00116','ET 6.12','6.12. Peso').
clause_of('c134_2023_et_00116','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',116,'6.12. Peso').
et_source_item('et_ocs_134_2023',116,'6.12').
et_source_location('et_ocs_134_2023',116,pages([26])).
et_specification('et_ocs_134_2023',116,'notebook_supply_and_manufacturer_warranty','documented_item','6.12. Peso').
et_provenance('c134_2023_et_00116','et_ocs_134_2023',paragraphs([116])).
et_provenance_page('c134_2023_et_00116','et_ocs_134_2023',pages([26])).
et_clause_scope('c134_2023_et_00116','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00117','ET 6.12.1','6.12.1. Equipado com a bateria especificada no item 6.11.2 , o notebook deverá apresentar peso máximo de 2 kg (dois quilogramas).').
clause_of('c134_2023_et_00117','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',117,'6.12.1. Equipado com a bateria especificada no item 6.11.2 , o notebook deverá apresentar peso máximo de 2 kg (dois quilogramas).').
et_source_item('et_ocs_134_2023',117,'6.12.1').
et_source_location('et_ocs_134_2023',117,pages([26])).
et_specification('et_ocs_134_2023',117,'notebook_supply_and_manufacturer_warranty','documented_item','6.12.1. Equipado com a bateria especificada no item 6.11.2 , o notebook deverá apresentar peso máximo de 2 kg (dois quilogramas).').
et_provenance('c134_2023_et_00117','et_ocs_134_2023',paragraphs([117])).
et_provenance_page('c134_2023_et_00117','et_ocs_134_2023',pages([26])).
et_clause_scope('c134_2023_et_00117','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00118','ET 6.13','6.13. Aparência visual').
clause_of('c134_2023_et_00118','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',118,'6.13. Aparência visual').
et_source_item('et_ocs_134_2023',118,'6.13').
et_source_location('et_ocs_134_2023',118,pages([26])).
et_specification('et_ocs_134_2023',118,'notebook_supply_and_manufacturer_warranty','documented_item','6.13. Aparência visual').
et_provenance('c134_2023_et_00118','et_ocs_134_2023',paragraphs([118])).
et_provenance_page('c134_2023_et_00118','et_ocs_134_2023',pages([26])).
et_clause_scope('c134_2023_et_00118','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00119','ET 6.13','Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno').
clause_of('c134_2023_et_00119','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',119,'Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno').
et_source_item('et_ocs_134_2023',119,'pagina_27').
et_source_location('et_ocs_134_2023',119,pages([27])).
et_specification('et_ocs_134_2023',119,'notebook_supply_and_manufacturer_warranty','documented_item','Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno').
et_provenance('c134_2023_et_00119','et_ocs_134_2023',paragraphs([119])).
et_provenance_page('c134_2023_et_00119','et_ocs_134_2023',pages([27])).
et_clause_scope('c134_2023_et_00119','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00120','ET 6.13.1','6.13.1. O notebook deve ter apresentação sóbria, destinada ao uso corporativo. Não serão aceitos efeitos de iluminação ou transparências (janelas). A paleta de cores admitida é: tons de cinza, prata ou preto. Detalhes serão admitidos, desde que discretos, sem descaracterizar a paleta predominante.').
clause_of('c134_2023_et_00120','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',120,'6.13.1. O notebook deve ter apresentação sóbria, destinada ao uso corporativo. Não serão aceitos efeitos de iluminação ou transparências (janelas). A paleta de cores admitida é: tons de cinza, prata ou preto. Detalhes serão admitidos, desde que discretos, sem descaracterizar a paleta predominante.').
et_source_item('et_ocs_134_2023',120,'6.13.1').
et_source_location('et_ocs_134_2023',120,pages([27])).
et_specification('et_ocs_134_2023',120,'notebook_supply_and_manufacturer_warranty','documented_item','6.13.1. O notebook deve ter apresentação sóbria, destinada ao uso corporativo. Não serão aceitos efeitos de iluminação ou transparências (janelas). A paleta de cores admitida é: tons de cinza, prata ou preto. Detalhes serão admitidos, desde que discretos, sem descaracterizar a paleta predominante.').
et_provenance('c134_2023_et_00120','et_ocs_134_2023',paragraphs([120])).
et_provenance_page('c134_2023_et_00120','et_ocs_134_2023',pages([27])).
et_clause_scope('c134_2023_et_00120','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00121','ET 6.14','6.14. Acessórios').
clause_of('c134_2023_et_00121','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',121,'6.14. Acessórios').
et_source_item('et_ocs_134_2023',121,'6.14').
et_source_location('et_ocs_134_2023',121,pages([27])).
et_specification('et_ocs_134_2023',121,'notebook_supply_and_manufacturer_warranty','documented_item','6.14. Acessórios').
et_provenance('c134_2023_et_00121','et_ocs_134_2023',paragraphs([121])).
et_provenance_page('c134_2023_et_00121','et_ocs_134_2023',pages([27])).
et_clause_scope('c134_2023_et_00121','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00122','ET 6.14.1','6.14.1 . Maleta para transporte').
clause_of('c134_2023_et_00122','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',122,'6.14.1 . Maleta para transporte').
et_source_item('et_ocs_134_2023',122,'6.14.1').
et_source_location('et_ocs_134_2023',122,pages([27])).
et_specification('et_ocs_134_2023',122,'notebook_supply_and_manufacturer_warranty','documented_item','6.14.1 . Maleta para transporte').
et_provenance('c134_2023_et_00122','et_ocs_134_2023',paragraphs([122])).
et_provenance_page('c134_2023_et_00122','et_ocs_134_2023',pages([27])).
et_clause_scope('c134_2023_et_00122','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00123','ET 6.14.1.1','6.14.1.1. Para cada notebook deverá ser entregue uma maletai, pasta ou mochila própria e desenvolvida especificamente para seu transporte, com compartimentos , estofada e de cor preta, cinza ou azul. A maleta, pasta ou mochila deve possuir dimensões compatíveis com o notebook ofertado.').
clause_of('c134_2023_et_00123','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',123,'6.14.1.1. Para cada notebook deverá ser entregue uma maletai, pasta ou mochila própria e desenvolvida especificamente para seu transporte, com compartimentos , estofada e de cor preta, cinza ou azul. A maleta, pasta ou mochila deve possuir dimensões compatíveis com o notebook ofertado.').
et_source_item('et_ocs_134_2023',123,'6.14.1.1').
et_source_location('et_ocs_134_2023',123,pages([27])).
et_specification('et_ocs_134_2023',123,'notebook_supply_and_manufacturer_warranty','documented_item','6.14.1.1. Para cada notebook deverá ser entregue uma maletai, pasta ou mochila própria e desenvolvida especificamente para seu transporte, com compartimentos , estofada e de cor preta, cinza ou azul. A maleta, pasta ou mochila deve possuir dimensões compatíveis com o notebook ofertado.').
et_provenance('c134_2023_et_00123','et_ocs_134_2023',paragraphs([123])).
et_provenance_page('c134_2023_et_00123','et_ocs_134_2023',pages([27])).
et_clause_scope('c134_2023_et_00123','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00124','ET 6.14.2','6.14.2. Teclado e mouse externos').
clause_of('c134_2023_et_00124','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',124,'6.14.2. Teclado e mouse externos').
et_source_item('et_ocs_134_2023',124,'6.14.2').
et_source_location('et_ocs_134_2023',124,pages([27])).
et_specification('et_ocs_134_2023',124,'notebook_supply_and_manufacturer_warranty','documented_item','6.14.2. Teclado e mouse externos').
et_provenance('c134_2023_et_00124','et_ocs_134_2023',paragraphs([124])).
et_provenance_page('c134_2023_et_00124','et_ocs_134_2023',pages([27])).
et_clause_scope('c134_2023_et_00124','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00125','ET 6.14.2.1','6.14.2.1. Cada notebook deverá vir acompanhado de um kit composto por teclado e mouse sem fio (wireless) conectáveis ao notebook através de um único dongle USB.').
clause_of('c134_2023_et_00125','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',125,'6.14.2.1. Cada notebook deverá vir acompanhado de um kit composto por teclado e mouse sem fio (wireless) conectáveis ao notebook através de um único dongle USB.').
et_source_item('et_ocs_134_2023',125,'6.14.2.1').
et_source_location('et_ocs_134_2023',125,pages([27])).
et_specification('et_ocs_134_2023',125,'notebook_supply_and_manufacturer_warranty','documented_item','6.14.2.1. Cada notebook deverá vir acompanhado de um kit composto por teclado e mouse sem fio (wireless) conectáveis ao notebook através de um único dongle USB.').
et_provenance('c134_2023_et_00125','et_ocs_134_2023',paragraphs([125])).
et_provenance_page('c134_2023_et_00125','et_ocs_134_2023',pages([27])).
et_clause_scope('c134_2023_et_00125','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00126','ET 6.14.2.2','6.14.2.2. O mouse deve ser do tipo óptico, de três botões e rolete ( wheel button) ou equivalente, com resolução mínima de 800 dpi (oitocentos dots per inch).').
clause_of('c134_2023_et_00126','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',126,'6.14.2.2. O mouse deve ser do tipo óptico, de três botões e rolete ( wheel button) ou equivalente, com resolução mínima de 800 dpi (oitocentos dots per inch).').
et_source_item('et_ocs_134_2023',126,'6.14.2.2').
et_source_location('et_ocs_134_2023',126,pages([27])).
et_specification('et_ocs_134_2023',126,'notebook_supply_and_manufacturer_warranty','documented_item','6.14.2.2. O mouse deve ser do tipo óptico, de três botões e rolete ( wheel button) ou equivalente, com resolução mínima de 800 dpi (oitocentos dots per inch).').
et_provenance('c134_2023_et_00126','et_ocs_134_2023',paragraphs([126])).
et_provenance_page('c134_2023_et_00126','et_ocs_134_2023',pages([27])).
et_clause_scope('c134_2023_et_00126','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00127','ET 6.14.2.3','6.14.2.3. O teclado deve ser do tipo QWERTY, padrão ABNT-2 com impressão sobre as teclas do tipo permanente, não podendo apresentar desgaste por abrasão ou uso prolongado.').
clause_of('c134_2023_et_00127','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',127,'6.14.2.3. O teclado deve ser do tipo QWERTY, padrão ABNT-2 com impressão sobre as teclas do tipo permanente, não podendo apresentar desgaste por abrasão ou uso prolongado.').
et_source_item('et_ocs_134_2023',127,'6.14.2.3').
et_source_location('et_ocs_134_2023',127,pages([27])).
et_specification('et_ocs_134_2023',127,'notebook_supply_and_manufacturer_warranty','documented_item','6.14.2.3. O teclado deve ser do tipo QWERTY, padrão ABNT-2 com impressão sobre as teclas do tipo permanente, não podendo apresentar desgaste por abrasão ou uso prolongado.').
et_provenance('c134_2023_et_00127','et_ocs_134_2023',paragraphs([127])).
et_provenance_page('c134_2023_et_00127','et_ocs_134_2023',pages([27])).
et_clause_scope('c134_2023_et_00127','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00128','ET 6.14.3','6.14.3. Tranca física').
clause_of('c134_2023_et_00128','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',128,'6.14.3. Tranca física').
et_source_item('et_ocs_134_2023',128,'6.14.3').
et_source_location('et_ocs_134_2023',128,pages([27])).
et_specification('et_ocs_134_2023',128,'notebook_supply_and_manufacturer_warranty','documented_item','6.14.3. Tranca física').
et_provenance('c134_2023_et_00128','et_ocs_134_2023',paragraphs([128])).
et_provenance_page('c134_2023_et_00128','et_ocs_134_2023',pages([27])).
et_clause_scope('c134_2023_et_00128','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00129','ET 6.14.3.1','6.14.3.1. Para cada notebook deverá ser entregue uma tranca física, fornecida pelo mesmo fabricante do notebook ou comercializada/homologada por este fabricante, com cabo de aço reforçado de, pelo menos , um metro e meio de comprimento.').
clause_of('c134_2023_et_00129','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',129,'6.14.3.1. Para cada notebook deverá ser entregue uma tranca física, fornecida pelo mesmo fabricante do notebook ou comercializada/homologada por este fabricante, com cabo de aço reforçado de, pelo menos , um metro e meio de comprimento.').
et_source_item('et_ocs_134_2023',129,'6.14.3.1').
et_source_location('et_ocs_134_2023',129,pages([27])).
et_specification('et_ocs_134_2023',129,'notebook_supply_and_manufacturer_warranty','documented_item','6.14.3.1. Para cada notebook deverá ser entregue uma tranca física, fornecida pelo mesmo fabricante do notebook ou comercializada/homologada por este fabricante, com cabo de aço reforçado de, pelo menos , um metro e meio de comprimento.').
et_provenance('c134_2023_et_00129','et_ocs_134_2023',paragraphs([129])).
et_provenance_page('c134_2023_et_00129','et_ocs_134_2023',pages([27])).
et_clause_scope('c134_2023_et_00129','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00130','ET 6.14.3.2','6.14.3.2. As trancas podem ser do tipo por segredo ou por chave, sendo que a chave ou segredo de uma tranca não deve ser capaz de abrir as demais trancas.').
clause_of('c134_2023_et_00130','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',130,'6.14.3.2. As trancas podem ser do tipo por segredo ou por chave, sendo que a chave ou segredo de uma tranca não deve ser capaz de abrir as demais trancas.').
et_source_item('et_ocs_134_2023',130,'6.14.3.2').
et_source_location('et_ocs_134_2023',130,pages([27])).
et_specification('et_ocs_134_2023',130,'notebook_supply_and_manufacturer_warranty','documented_item','6.14.3.2. As trancas podem ser do tipo por segredo ou por chave, sendo que a chave ou segredo de uma tranca não deve ser capaz de abrir as demais trancas.').
et_provenance('c134_2023_et_00130','et_ocs_134_2023',paragraphs([130])).
et_provenance_page('c134_2023_et_00130','et_ocs_134_2023',pages([27])).
et_clause_scope('c134_2023_et_00130','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00131','ET 6.15','6.15. Certificações e declarações').
clause_of('c134_2023_et_00131','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',131,'6.15. Certificações e declarações').
et_source_item('et_ocs_134_2023',131,'6.15').
et_source_location('et_ocs_134_2023',131,pages([27])).
et_specification('et_ocs_134_2023',131,'notebook_supply_and_manufacturer_warranty','documented_item','6.15. Certificações e declarações').
et_provenance('c134_2023_et_00131','et_ocs_134_2023',paragraphs([131])).
et_provenance_page('c134_2023_et_00131','et_ocs_134_2023',pages([27])).
et_clause_scope('c134_2023_et_00131','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00132','ET 6.15.1','6.15.1. Segurança física e elétrica para o usuário e instalações').
clause_of('c134_2023_et_00132','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',132,'6.15.1. Segurança física e elétrica para o usuário e instalações').
et_source_item('et_ocs_134_2023',132,'6.15.1').
et_source_location('et_ocs_134_2023',132,pages([27])).
et_specification('et_ocs_134_2023',132,'notebook_supply_and_manufacturer_warranty','documented_item','6.15.1. Segurança física e elétrica para o usuário e instalações').
et_provenance('c134_2023_et_00132','et_ocs_134_2023',paragraphs([132])).
et_provenance_page('c134_2023_et_00132','et_ocs_134_2023',pages([27])).
et_clause_scope('c134_2023_et_00132','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00133','ET 6.15.1.1','6.15.1.1. Os equipamentos a serem entregues ao BNDES devem estar conformes com o requisito de "segurança para o usuário e instalações". Os licitantes deverão apresentar, em sua proposta, certificado que ateste 1esta exigência. O certificado deve ser emitido por instituição pública ou privada acreditada pelo Instituto Nacional de Metrologia, Normalização e Qualidade Industrial - INMETRO. Alternativamente, também serão aceitos certificados de atendimento a normas internacionais equivalentes , como a IEC-60950 ou a UL-60950.').
clause_of('c134_2023_et_00133','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',133,'6.15.1.1. Os equipamentos a serem entregues ao BNDES devem estar conformes com o requisito de "segurança para o usuário e instalações". Os licitantes deverão apresentar, em sua proposta, certificado que ateste 1esta exigência. O certificado deve ser emitido por instituição pública ou privada acreditada pelo Instituto Nacional de Metrologia, Normalização e Qualidade Industrial - INMETRO. Alternativamente, também serão aceitos certificados de atendimento a normas internacionais equivalentes , como a IEC-60950 ou a UL-60950.').
et_source_item('et_ocs_134_2023',133,'6.15.1.1').
et_source_location('et_ocs_134_2023',133,pages([27])).
et_specification('et_ocs_134_2023',133,'notebook_supply_and_manufacturer_warranty','documented_item','6.15.1.1. Os equipamentos a serem entregues ao BNDES devem estar conformes com o requisito de "segurança para o usuário e instalações". Os licitantes deverão apresentar, em sua proposta, certificado que ateste 1esta exigência. O certificado deve ser emitido por instituição pública ou privada acreditada pelo Instituto Nacional de Metrologia, Normalização e Qualidade Industrial - INMETRO. Alternativamente, também serão aceitos certificados de atendimento a normas internacionais equivalentes , como a IEC-60950 ou a UL-60950.').
et_provenance('c134_2023_et_00133','et_ocs_134_2023',paragraphs([133])).
et_provenance_page('c134_2023_et_00133','et_ocs_134_2023',pages([27])).
et_clause_scope('c134_2023_et_00133','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00134','ET 6.15.1.2','6.15.1.2. O equipamento deve estar em conformidade com o padrão MIL-STD-81 OG nas seguintes categorias:').
clause_of('c134_2023_et_00134','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',134,'6.15.1.2. O equipamento deve estar em conformidade com o padrão MIL-STD-81 OG nas seguintes categorias:').
et_source_item('et_ocs_134_2023',134,'6.15.1.2').
et_source_location('et_ocs_134_2023',134,pages([27])).
et_specification('et_ocs_134_2023',134,'notebook_supply_and_manufacturer_warranty','documented_item','6.15.1.2. O equipamento deve estar em conformidade com o padrão MIL-STD-81 OG nas seguintes categorias:').
et_provenance('c134_2023_et_00134','et_ocs_134_2023',paragraphs([134])).
et_provenance_page('c134_2023_et_00134','et_ocs_134_2023',pages([27])).
et_clause_scope('c134_2023_et_00134','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00135','ET 6.15.1.2.1','6.15.1.2.1. 501.5 - Alta Temperatura;').
clause_of('c134_2023_et_00135','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',135,'6.15.1.2.1. 501.5 - Alta Temperatura;').
et_source_item('et_ocs_134_2023',135,'6.15.1.2.1').
et_source_location('et_ocs_134_2023',135,pages([27])).
et_specification('et_ocs_134_2023',135,'notebook_supply_and_manufacturer_warranty','documented_item','6.15.1.2.1. 501.5 - Alta Temperatura;').
et_provenance('c134_2023_et_00135','et_ocs_134_2023',paragraphs([135])).
et_provenance_page('c134_2023_et_00135','et_ocs_134_2023',pages([27])).
et_clause_scope('c134_2023_et_00135','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00136','ET 6.15.1.2.2','6.15.1.2.2. 514.6 - Vibração;').
clause_of('c134_2023_et_00136','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',136,'6.15.1.2.2. 514.6 - Vibração;').
et_source_item('et_ocs_134_2023',136,'6.15.1.2.2').
et_source_location('et_ocs_134_2023',136,pages([27])).
et_specification('et_ocs_134_2023',136,'notebook_supply_and_manufacturer_warranty','documented_item','6.15.1.2.2. 514.6 - Vibração;').
et_provenance('c134_2023_et_00136','et_ocs_134_2023',paragraphs([136])).
et_provenance_page('c134_2023_et_00136','et_ocs_134_2023',pages([27])).
et_clause_scope('c134_2023_et_00136','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00137','ET 6.15.1.2.3','6.15.1.2.3. 516.6 - Impacto.').
clause_of('c134_2023_et_00137','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',137,'6.15.1.2.3. 516.6 - Impacto.').
et_source_item('et_ocs_134_2023',137,'6.15.1.2.3').
et_source_location('et_ocs_134_2023',137,pages([27])).
et_specification('et_ocs_134_2023',137,'notebook_supply_and_manufacturer_warranty','documented_item','6.15.1.2.3. 516.6 - Impacto.').
et_provenance('c134_2023_et_00137','et_ocs_134_2023',paragraphs([137])).
et_provenance_page('c134_2023_et_00137','et_ocs_134_2023',pages([27])).
et_clause_scope('c134_2023_et_00137','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00138','ET 6.15.1.2.3','Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno').
clause_of('c134_2023_et_00138','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',138,'Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno').
et_source_item('et_ocs_134_2023',138,'pagina_28').
et_source_location('et_ocs_134_2023',138,pages([28])).
et_specification('et_ocs_134_2023',138,'notebook_supply_and_manufacturer_warranty','documented_item','Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno').
et_provenance('c134_2023_et_00138','et_ocs_134_2023',paragraphs([138])).
et_provenance_page('c134_2023_et_00138','et_ocs_134_2023',pages([28])).
et_clause_scope('c134_2023_et_00138','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00139','ET 6.15.2','6.15.2. Responsabilidade ambiental').
clause_of('c134_2023_et_00139','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',139,'6.15.2. Responsabilidade ambiental').
et_source_item('et_ocs_134_2023',139,'6.15.2').
et_source_location('et_ocs_134_2023',139,pages([28])).
et_specification('et_ocs_134_2023',139,'notebook_supply_and_manufacturer_warranty','documented_item','6.15.2. Responsabilidade ambiental').
et_provenance('c134_2023_et_00139','et_ocs_134_2023',paragraphs([139])).
et_provenance_page('c134_2023_et_00139','et_ocs_134_2023',pages([28])).
et_clause_scope('c134_2023_et_00139','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00140','ET 6.15.2.1','6.15.2.1. Os equipamentos deverão ser produzidos levando-se em conta critérios ambientais e seus respectivos impactos no seu uso e descarte. Para comprovação desses requisitos , os licitantes deverão apresentar, em sua proposta, uma das seguintes certificações:').
clause_of('c134_2023_et_00140','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',140,'6.15.2.1. Os equipamentos deverão ser produzidos levando-se em conta critérios ambientais e seus respectivos impactos no seu uso e descarte. Para comprovação desses requisitos , os licitantes deverão apresentar, em sua proposta, uma das seguintes certificações:').
et_source_item('et_ocs_134_2023',140,'6.15.2.1').
et_source_location('et_ocs_134_2023',140,pages([28])).
et_specification('et_ocs_134_2023',140,'notebook_supply_and_manufacturer_warranty','documented_item','6.15.2.1. Os equipamentos deverão ser produzidos levando-se em conta critérios ambientais e seus respectivos impactos no seu uso e descarte. Para comprovação desses requisitos , os licitantes deverão apresentar, em sua proposta, uma das seguintes certificações:').
et_provenance('c134_2023_et_00140','et_ocs_134_2023',paragraphs([140])).
et_provenance_page('c134_2023_et_00140','et_ocs_134_2023',pages([28])).
et_clause_scope('c134_2023_et_00140','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00141','ET 6.15.2.1.1','6.15.2.1.1. EPEAT Bronze, Silver ou Gold: comprovável através do website da EPEAT - Ferramenta de avaliação ambiental para produtos eletrônicos (www.epeat.net) , registrado no Brasil , ou').
clause_of('c134_2023_et_00141','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',141,'6.15.2.1.1. EPEAT Bronze, Silver ou Gold: comprovável através do website da EPEAT - Ferramenta de avaliação ambiental para produtos eletrônicos (www.epeat.net) , registrado no Brasil , ou').
et_source_item('et_ocs_134_2023',141,'6.15.2.1.1').
et_source_location('et_ocs_134_2023',141,pages([28])).
et_specification('et_ocs_134_2023',141,'notebook_supply_and_manufacturer_warranty','documented_item','6.15.2.1.1. EPEAT Bronze, Silver ou Gold: comprovável através do website da EPEAT - Ferramenta de avaliação ambiental para produtos eletrônicos (www.epeat.net) , registrado no Brasil , ou').
et_provenance('c134_2023_et_00141','et_ocs_134_2023',paragraphs([141])).
et_provenance_page('c134_2023_et_00141','et_ocs_134_2023',pages([28])).
et_clause_scope('c134_2023_et_00141','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00142','ET 6.15.2.1.2','6.15.2.1.2. RoHS: declaração por escrito de que os equipamentos estão conformes com a diretiva RoHS (Restriction of Certain Hazardous Substances) de restrição de certas substâncias nocivas ao meio ambiente.').
clause_of('c134_2023_et_00142','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',142,'6.15.2.1.2. RoHS: declaração por escrito de que os equipamentos estão conformes com a diretiva RoHS (Restriction of Certain Hazardous Substances) de restrição de certas substâncias nocivas ao meio ambiente.').
et_source_item('et_ocs_134_2023',142,'6.15.2.1.2').
et_source_location('et_ocs_134_2023',142,pages([28])).
et_specification('et_ocs_134_2023',142,'notebook_supply_and_manufacturer_warranty','documented_item','6.15.2.1.2. RoHS: declaração por escrito de que os equipamentos estão conformes com a diretiva RoHS (Restriction of Certain Hazardous Substances) de restrição de certas substâncias nocivas ao meio ambiente.').
et_provenance('c134_2023_et_00142','et_ocs_134_2023',paragraphs([142])).
et_provenance_page('c134_2023_et_00142','et_ocs_134_2023',pages([28])).
et_clause_scope('c134_2023_et_00142','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00143','ET 6.15.2.1.3','6.15.2.1.3. Rótulo Ecológico para Computadores emitido pela ABNT.').
clause_of('c134_2023_et_00143','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',143,'6.15.2.1.3. Rótulo Ecológico para Computadores emitido pela ABNT.').
et_source_item('et_ocs_134_2023',143,'6.15.2.1.3').
et_source_location('et_ocs_134_2023',143,pages([28])).
et_specification('et_ocs_134_2023',143,'notebook_supply_and_manufacturer_warranty','documented_item','6.15.2.1.3. Rótulo Ecológico para Computadores emitido pela ABNT.').
et_provenance('c134_2023_et_00143','et_ocs_134_2023',paragraphs([143])).
et_provenance_page('c134_2023_et_00143','et_ocs_134_2023',pages([28])).
et_clause_scope('c134_2023_et_00143','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00144','ET 6.15.2.1','6.15.2.1 .4. A comprovação do disposto no subitem 16.15.2.1 poderá também ser feita mediante apresentação de certificação emitida por instituição pública oficial , instituição acreditada, pela apresentação do relatório de conformidade ou por qualquer outro meio de prova que ateste que o bem fornecido cumpre com as exigências.').
clause_of('c134_2023_et_00144','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',144,'6.15.2.1 .4. A comprovação do disposto no subitem 16.15.2.1 poderá também ser feita mediante apresentação de certificação emitida por instituição pública oficial , instituição acreditada, pela apresentação do relatório de conformidade ou por qualquer outro meio de prova que ateste que o bem fornecido cumpre com as exigências.').
et_source_item('et_ocs_134_2023',144,'6.15.2.1').
et_source_location('et_ocs_134_2023',144,pages([28])).
et_specification('et_ocs_134_2023',144,'notebook_supply_and_manufacturer_warranty','documented_item','6.15.2.1 .4. A comprovação do disposto no subitem 16.15.2.1 poderá também ser feita mediante apresentação de certificação emitida por instituição pública oficial , instituição acreditada, pela apresentação do relatório de conformidade ou por qualquer outro meio de prova que ateste que o bem fornecido cumpre com as exigências.').
et_provenance('c134_2023_et_00144','et_ocs_134_2023',paragraphs([144])).
et_provenance_page('c134_2023_et_00144','et_ocs_134_2023',pages([28])).
et_clause_scope('c134_2023_et_00144','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00145','ET 6.16','6.16. Software Básico, Sistemas e Aplicativos').
clause_of('c134_2023_et_00145','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',145,'6.16. Software Básico, Sistemas e Aplicativos').
et_source_item('et_ocs_134_2023',145,'6.16').
et_source_location('et_ocs_134_2023',145,pages([28])).
et_specification('et_ocs_134_2023',145,'notebook_supply_and_manufacturer_warranty','documented_item','6.16. Software Básico, Sistemas e Aplicativos').
et_provenance('c134_2023_et_00145','et_ocs_134_2023',paragraphs([145])).
et_provenance_page('c134_2023_et_00145','et_ocs_134_2023',pages([28])).
et_clause_scope('c134_2023_et_00145','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00146','ET 6.16.1','6.16.1. Os equipamentos deverão estar devidamente licenciados junto à Microsoft para utilização do sistema operacional Microsoft Windows 1O Professional 64bits, no idioma português brasileiro ;').
clause_of('c134_2023_et_00146','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',146,'6.16.1. Os equipamentos deverão estar devidamente licenciados junto à Microsoft para utilização do sistema operacional Microsoft Windows 1O Professional 64bits, no idioma português brasileiro ;').
et_source_item('et_ocs_134_2023',146,'6.16.1').
et_source_location('et_ocs_134_2023',146,pages([28])).
et_specification('et_ocs_134_2023',146,'notebook_supply_and_manufacturer_warranty','documented_item','6.16.1. Os equipamentos deverão estar devidamente licenciados junto à Microsoft para utilização do sistema operacional Microsoft Windows 1O Professional 64bits, no idioma português brasileiro ;').
et_provenance('c134_2023_et_00146','et_ocs_134_2023',paragraphs([146])).
et_provenance_page('c134_2023_et_00146','et_ocs_134_2023',pages([28])).
et_clause_scope('c134_2023_et_00146','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00147','ET 6.16.2','6.16.2. Devem ser fornecidas pela CONTRATADA as mídias de instalação bem como as licenças de uso originais da Microsoft, podendo ser ofertada a opção de download da imagem de instalação do site do fabricante.').
clause_of('c134_2023_et_00147','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',147,'6.16.2. Devem ser fornecidas pela CONTRATADA as mídias de instalação bem como as licenças de uso originais da Microsoft, podendo ser ofertada a opção de download da imagem de instalação do site do fabricante.').
et_source_item('et_ocs_134_2023',147,'6.16.2').
et_source_location('et_ocs_134_2023',147,pages([28])).
et_specification('et_ocs_134_2023',147,'notebook_supply_and_manufacturer_warranty','documented_item','6.16.2. Devem ser fornecidas pela CONTRATADA as mídias de instalação bem como as licenças de uso originais da Microsoft, podendo ser ofertada a opção de download da imagem de instalação do site do fabricante.').
et_provenance('c134_2023_et_00147','et_ocs_134_2023',paragraphs([147])).
et_provenance_page('c134_2023_et_00147','et_ocs_134_2023',pages([28])).
et_clause_scope('c134_2023_et_00147','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00148','ET 6.16.3','6.16.3. As licenças fornecidas deverão permitir a utilização e a distribuição do sistema operacional para todos os equipamentos fornecidos por meio da utilização de uma instalação matriz (imagem) sem requerer no processo qualquer intervenção manual para digitação de seriais ou outros códigos para sua ativai;ão.').
clause_of('c134_2023_et_00148','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',148,'6.16.3. As licenças fornecidas deverão permitir a utilização e a distribuição do sistema operacional para todos os equipamentos fornecidos por meio da utilização de uma instalação matriz (imagem) sem requerer no processo qualquer intervenção manual para digitação de seriais ou outros códigos para sua ativai;ão.').
et_source_item('et_ocs_134_2023',148,'6.16.3').
et_source_location('et_ocs_134_2023',148,pages([28])).
et_specification('et_ocs_134_2023',148,'notebook_supply_and_manufacturer_warranty','documented_item','6.16.3. As licenças fornecidas deverão permitir a utilização e a distribuição do sistema operacional para todos os equipamentos fornecidos por meio da utilização de uma instalação matriz (imagem) sem requerer no processo qualquer intervenção manual para digitação de seriais ou outros códigos para sua ativai;ão.').
et_provenance('c134_2023_et_00148','et_ocs_134_2023',paragraphs([148])).
et_provenance_page('c134_2023_et_00148','et_ocs_134_2023',pages([28])).
et_clause_scope('c134_2023_et_00148','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00149','ET 6.16.4','6.16.4. Deverão ser disponibilizados drivers compatíveis com o sistema operacional Microsoft Windows 1O Professional 64bits para os componentes do microcomputador; os drivers deverão ser disponibilizados em mídia USB e/ou a partir de sítio na internet;').
clause_of('c134_2023_et_00149','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',149,'6.16.4. Deverão ser disponibilizados drivers compatíveis com o sistema operacional Microsoft Windows 1O Professional 64bits para os componentes do microcomputador; os drivers deverão ser disponibilizados em mídia USB e/ou a partir de sítio na internet;').
et_source_item('et_ocs_134_2023',149,'6.16.4').
et_source_location('et_ocs_134_2023',149,pages([28])).
et_specification('et_ocs_134_2023',149,'notebook_supply_and_manufacturer_warranty','documented_item','6.16.4. Deverão ser disponibilizados drivers compatíveis com o sistema operacional Microsoft Windows 1O Professional 64bits para os componentes do microcomputador; os drivers deverão ser disponibilizados em mídia USB e/ou a partir de sítio na internet;').
et_provenance('c134_2023_et_00149','et_ocs_134_2023',paragraphs([149])).
et_provenance_page('c134_2023_et_00149','et_ocs_134_2023',pages([28])).
et_clause_scope('c134_2023_et_00149','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00150','ET 6.16.5','6.16.5. O BNDES admitirá que o próprio equipamento possua um programa específico que possibilite a obtenção de cópias de segurança dos discos de instalação do software do sistema operacional , bem como dos dispositivos instalados.').
clause_of('c134_2023_et_00150','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',150,'6.16.5. O BNDES admitirá que o próprio equipamento possua um programa específico que possibilite a obtenção de cópias de segurança dos discos de instalação do software do sistema operacional , bem como dos dispositivos instalados.').
et_source_item('et_ocs_134_2023',150,'6.16.5').
et_source_location('et_ocs_134_2023',150,pages([28])).
et_specification('et_ocs_134_2023',150,'notebook_supply_and_manufacturer_warranty','documented_item','6.16.5. O BNDES admitirá que o próprio equipamento possua um programa específico que possibilite a obtenção de cópias de segurança dos discos de instalação do software do sistema operacional , bem como dos dispositivos instalados.').
et_provenance('c134_2023_et_00150','et_ocs_134_2023',paragraphs([150])).
et_provenance_page('c134_2023_et_00150','et_ocs_134_2023',pages([28])).
et_clause_scope('c134_2023_et_00150','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00151','ET 7','7. Etiquetagem e Registro Eletrônico de Ativo').
clause_of('c134_2023_et_00151','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',151,'7. Etiquetagem e Registro Eletrônico de Ativo').
et_source_item('et_ocs_134_2023',151,'7').
et_source_location('et_ocs_134_2023',151,pages([28])).
et_specification('et_ocs_134_2023',151,'notebook_supply_and_manufacturer_warranty','documented_item','7. Etiquetagem e Registro Eletrônico de Ativo').
et_provenance('c134_2023_et_00151','et_ocs_134_2023',paragraphs([151])).
et_provenance_page('c134_2023_et_00151','et_ocs_134_2023',pages([28])).
et_clause_scope('c134_2023_et_00151','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00152','ET 7.1','7.1. A CONTRATADA deverá, previamente à entrega dos equipamentos , realizar a etiquetagem física dos equipamentos e a gravação eletrônica na memória não volátil do equipamento (BIOS) do número de patrimônio do equipamento e de seu respectivo número de série, estes em campos distintos.').
clause_of('c134_2023_et_00152','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',152,'7.1. A CONTRATADA deverá, previamente à entrega dos equipamentos , realizar a etiquetagem física dos equipamentos e a gravação eletrônica na memória não volátil do equipamento (BIOS) do número de patrimônio do equipamento e de seu respectivo número de série, estes em campos distintos.').
et_source_item('et_ocs_134_2023',152,'7.1').
et_source_location('et_ocs_134_2023',152,pages([28])).
et_specification('et_ocs_134_2023',152,'notebook_supply_and_manufacturer_warranty','documented_item','7.1. A CONTRATADA deverá, previamente à entrega dos equipamentos , realizar a etiquetagem física dos equipamentos e a gravação eletrônica na memória não volátil do equipamento (BIOS) do número de patrimônio do equipamento e de seu respectivo número de série, estes em campos distintos.').
et_provenance('c134_2023_et_00152','et_ocs_134_2023',paragraphs([152])).
et_provenance_page('c134_2023_et_00152','et_ocs_134_2023',pages([28])).
et_clause_scope('c134_2023_et_00152','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00153','ET 7.2','7.2. O BNDES fornecerá à CONTRATADA as etiquetas físicas com a numeração patrimonial e código de barras para a fixação nos equipamentos. Caso a CONTRATADA já disponha de').
clause_of('c134_2023_et_00153','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',153,'7.2. O BNDES fornecerá à CONTRATADA as etiquetas físicas com a numeração patrimonial e código de barras para a fixação nos equipamentos. Caso a CONTRATADA já disponha de').
et_source_item('et_ocs_134_2023',153,'7.2').
et_source_location('et_ocs_134_2023',153,pages([28])).
et_specification('et_ocs_134_2023',153,'notebook_supply_and_manufacturer_warranty','documented_item','7.2. O BNDES fornecerá à CONTRATADA as etiquetas físicas com a numeração patrimonial e código de barras para a fixação nos equipamentos. Caso a CONTRATADA já disponha de').
et_provenance('c134_2023_et_00153','et_ocs_134_2023',paragraphs([153])).
et_provenance_page('c134_2023_et_00153','et_ocs_134_2023',pages([28])).
et_clause_scope('c134_2023_et_00153','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00154','ET 7.2','Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno').
clause_of('c134_2023_et_00154','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',154,'Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno').
et_source_item('et_ocs_134_2023',154,'pagina_29').
et_source_location('et_ocs_134_2023',154,pages([29])).
et_specification('et_ocs_134_2023',154,'notebook_supply_and_manufacturer_warranty','documented_item','Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno').
et_provenance('c134_2023_et_00154','et_ocs_134_2023',paragraphs([154])).
et_provenance_page('c134_2023_et_00154','et_ocs_134_2023',pages([29])).
et_clause_scope('c134_2023_et_00154','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00155','ET 7.2','etiquetas que atendam aos requisitos de identificação do BNDES, será facultada à CONTRATADA a adoção destes, devendo a CONTRATADA apresentar uma amostra da etiqueta para aprovação pela comissão de recebimento do BNDES.').
clause_of('c134_2023_et_00155','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',155,'etiquetas que atendam aos requisitos de identificação do BNDES, será facultada à CONTRATADA a adoção destes, devendo a CONTRATADA apresentar uma amostra da etiqueta para aprovação pela comissão de recebimento do BNDES.').
et_source_item('et_ocs_134_2023',155,'pagina_29').
et_source_location('et_ocs_134_2023',155,pages([29])).
et_specification('et_ocs_134_2023',155,'notebook_supply_and_manufacturer_warranty','documented_item','etiquetas que atendam aos requisitos de identificação do BNDES, será facultada à CONTRATADA a adoção destes, devendo a CONTRATADA apresentar uma amostra da etiqueta para aprovação pela comissão de recebimento do BNDES.').
et_provenance('c134_2023_et_00155','et_ocs_134_2023',paragraphs([155])).
et_provenance_page('c134_2023_et_00155','et_ocs_134_2023',pages([29])).
et_clause_scope('c134_2023_et_00155','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00156','ET 7.3','7.3. A CONTRATADA deverá arcar com os custos de coleta das etiquetas físicas que serão fornecidas pelo BNDES. As etiquetas serão disponibilizadas para coleta na localidade do BNDES no Rio de Janeiro descrita no item 9.7.1.').
clause_of('c134_2023_et_00156','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',156,'7.3. A CONTRATADA deverá arcar com os custos de coleta das etiquetas físicas que serão fornecidas pelo BNDES. As etiquetas serão disponibilizadas para coleta na localidade do BNDES no Rio de Janeiro descrita no item 9.7.1.').
et_source_item('et_ocs_134_2023',156,'7.3').
et_source_location('et_ocs_134_2023',156,pages([29])).
et_specification('et_ocs_134_2023',156,'notebook_supply_and_manufacturer_warranty','documented_item','7.3. A CONTRATADA deverá arcar com os custos de coleta das etiquetas físicas que serão fornecidas pelo BNDES. As etiquetas serão disponibilizadas para coleta na localidade do BNDES no Rio de Janeiro descrita no item 9.7.1.').
et_provenance('c134_2023_et_00156','et_ocs_134_2023',paragraphs([156])).
et_provenance_page('c134_2023_et_00156','et_ocs_134_2023',pages([29])).
et_clause_scope('c134_2023_et_00156','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00157','ET 7.4','7.4. As etiquetas físicas deverão ser fixadas em local de fácil acesso para o uso de leitores de código de barras. A CONTRATADA deverá apresentar e obter aprovação do BNDES do local indicado para essa fixação.').
clause_of('c134_2023_et_00157','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',157,'7.4. As etiquetas físicas deverão ser fixadas em local de fácil acesso para o uso de leitores de código de barras. A CONTRATADA deverá apresentar e obter aprovação do BNDES do local indicado para essa fixação.').
et_source_item('et_ocs_134_2023',157,'7.4').
et_source_location('et_ocs_134_2023',157,pages([29])).
et_specification('et_ocs_134_2023',157,'notebook_supply_and_manufacturer_warranty','documented_item','7.4. As etiquetas físicas deverão ser fixadas em local de fácil acesso para o uso de leitores de código de barras. A CONTRATADA deverá apresentar e obter aprovação do BNDES do local indicado para essa fixação.').
et_provenance('c134_2023_et_00157','et_ocs_134_2023',paragraphs([157])).
et_provenance_page('c134_2023_et_00157','et_ocs_134_2023',pages([29])).
et_clause_scope('c134_2023_et_00157','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00158','ET 7.5','7.5. A CONTRATADA deverá providenciar e garantir a efetiva colagem das etiquetas aos chassis dos equipamentos , adotando os materiais necessários e efetivos para essa afixação, como colas especiais e/ou adicionais para este fim.').
clause_of('c134_2023_et_00158','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',158,'7.5. A CONTRATADA deverá providenciar e garantir a efetiva colagem das etiquetas aos chassis dos equipamentos , adotando os materiais necessários e efetivos para essa afixação, como colas especiais e/ou adicionais para este fim.').
et_source_item('et_ocs_134_2023',158,'7.5').
et_source_location('et_ocs_134_2023',158,pages([29])).
et_specification('et_ocs_134_2023',158,'notebook_supply_and_manufacturer_warranty','documented_item','7.5. A CONTRATADA deverá providenciar e garantir a efetiva colagem das etiquetas aos chassis dos equipamentos , adotando os materiais necessários e efetivos para essa afixação, como colas especiais e/ou adicionais para este fim.').
et_provenance('c134_2023_et_00158','et_ocs_134_2023',paragraphs([158])).
et_provenance_page('c134_2023_et_00158','et_ocs_134_2023',pages([29])).
et_clause_scope('c134_2023_et_00158','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00159','ET 7.6','7.6 . O BNDES disponibilizará para a CONTRATADA de forma eletrônica, no formato de planilha Excel ou LibreOffice Cale, a relação de todos os números de patrimônio que deverão ser gravados e etiquetados pela CONTRATADA nos equipamentos .').
clause_of('c134_2023_et_00159','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',159,'7.6 . O BNDES disponibilizará para a CONTRATADA de forma eletrônica, no formato de planilha Excel ou LibreOffice Cale, a relação de todos os números de patrimônio que deverão ser gravados e etiquetados pela CONTRATADA nos equipamentos .').
et_source_item('et_ocs_134_2023',159,'7.6').
et_source_location('et_ocs_134_2023',159,pages([29])).
et_specification('et_ocs_134_2023',159,'notebook_supply_and_manufacturer_warranty','documented_item','7.6 . O BNDES disponibilizará para a CONTRATADA de forma eletrônica, no formato de planilha Excel ou LibreOffice Cale, a relação de todos os números de patrimônio que deverão ser gravados e etiquetados pela CONTRATADA nos equipamentos .').
et_provenance('c134_2023_et_00159','et_ocs_134_2023',paragraphs([159])).
et_provenance_page('c134_2023_et_00159','et_ocs_134_2023',pages([29])).
et_clause_scope('c134_2023_et_00159','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00160','ET 7.7','7.7. A CONTRATADA deverá disponibilizar à comissão de recebimento do BNDES, por meio eletrônico, de forma consolidada, no formato de planilha Excel ou LibreOffice Cale, a relação de todos os números de série com seus respectivos números de patrimônio e notas fiscais e datas de remessa dos equipamentos fornecidos ao BNDES.').
clause_of('c134_2023_et_00160','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',160,'7.7. A CONTRATADA deverá disponibilizar à comissão de recebimento do BNDES, por meio eletrônico, de forma consolidada, no formato de planilha Excel ou LibreOffice Cale, a relação de todos os números de série com seus respectivos números de patrimônio e notas fiscais e datas de remessa dos equipamentos fornecidos ao BNDES.').
et_source_item('et_ocs_134_2023',160,'7.7').
et_source_location('et_ocs_134_2023',160,pages([29])).
et_specification('et_ocs_134_2023',160,'notebook_supply_and_manufacturer_warranty','documented_item','7.7. A CONTRATADA deverá disponibilizar à comissão de recebimento do BNDES, por meio eletrônico, de forma consolidada, no formato de planilha Excel ou LibreOffice Cale, a relação de todos os números de série com seus respectivos números de patrimônio e notas fiscais e datas de remessa dos equipamentos fornecidos ao BNDES.').
et_provenance('c134_2023_et_00160','et_ocs_134_2023',paragraphs([160])).
et_provenance_page('c134_2023_et_00160','et_ocs_134_2023',pages([29])).
et_clause_scope('c134_2023_et_00160','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00161','ET 7.8','7.8. Em todas as notas fiscais de remessa, a CONTRATADA também deverá anexar a relação dos números de série e seus respectivos números de patrimônio para referência da comissão de recebimento do BNDES no momento da entrega dos equipamentos.').
clause_of('c134_2023_et_00161','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',161,'7.8. Em todas as notas fiscais de remessa, a CONTRATADA também deverá anexar a relação dos números de série e seus respectivos números de patrimônio para referência da comissão de recebimento do BNDES no momento da entrega dos equipamentos.').
et_source_item('et_ocs_134_2023',161,'7.8').
et_source_location('et_ocs_134_2023',161,pages([29])).
et_specification('et_ocs_134_2023',161,'notebook_supply_and_manufacturer_warranty','documented_item','7.8. Em todas as notas fiscais de remessa, a CONTRATADA também deverá anexar a relação dos números de série e seus respectivos números de patrimônio para referência da comissão de recebimento do BNDES no momento da entrega dos equipamentos.').
et_provenance('c134_2023_et_00161','et_ocs_134_2023',paragraphs([161])).
et_provenance_page('c134_2023_et_00161','et_ocs_134_2023',pages([29])).
et_clause_scope('c134_2023_et_00161','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00162','ET 7.9','7.9. Caso os números de patrimônio e de série registrados nos equipamentos não sejam passíveis de coleta através da instrumentação do Windows (Windows Management lnstrumentation) , a CONTRATADA deverá fornecer software, incluindo as licenças de uso, que permita a coleta desses dados de forma remota via rede.').
clause_of('c134_2023_et_00162','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',162,'7.9. Caso os números de patrimônio e de série registrados nos equipamentos não sejam passíveis de coleta através da instrumentação do Windows (Windows Management lnstrumentation) , a CONTRATADA deverá fornecer software, incluindo as licenças de uso, que permita a coleta desses dados de forma remota via rede.').
et_source_item('et_ocs_134_2023',162,'7.9').
et_source_location('et_ocs_134_2023',162,pages([29])).
et_specification('et_ocs_134_2023',162,'notebook_supply_and_manufacturer_warranty','documented_item','7.9. Caso os números de patrimônio e de série registrados nos equipamentos não sejam passíveis de coleta através da instrumentação do Windows (Windows Management lnstrumentation) , a CONTRATADA deverá fornecer software, incluindo as licenças de uso, que permita a coleta desses dados de forma remota via rede.').
et_provenance('c134_2023_et_00162','et_ocs_134_2023',paragraphs([162])).
et_provenance_page('c134_2023_et_00162','et_ocs_134_2023',pages([29])).
et_clause_scope('c134_2023_et_00162','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00163','ET 8','8. GARANTIA DOS PRODUTOS').
clause_of('c134_2023_et_00163','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',163,'8. GARANTIA DOS PRODUTOS').
et_source_item('et_ocs_134_2023',163,'8').
et_source_location('et_ocs_134_2023',163,pages([29])).
et_specification('et_ocs_134_2023',163,'notebook_supply_and_manufacturer_warranty','documented_item','8. GARANTIA DOS PRODUTOS').
et_provenance('c134_2023_et_00163','et_ocs_134_2023',paragraphs([163])).
et_provenance_page('c134_2023_et_00163','et_ocs_134_2023',pages([29])).
et_clause_scope('c134_2023_et_00163','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00164','ET 8.1','8.1. A garantia deverá ser fornecida pelo fabricante do equipamento, pelo período de 36 (trinta e seis) meses , contados a partir da data de emissão do Termo de Recebimento Definitivo dos equipamentos entregues , abrangendo a reposição total de componentes e equipamentos em caso de defeito, incluindo as baterias , drivers e firmware, sem custo adicional para o BNDES.').
clause_of('c134_2023_et_00164','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',164,'8.1. A garantia deverá ser fornecida pelo fabricante do equipamento, pelo período de 36 (trinta e seis) meses , contados a partir da data de emissão do Termo de Recebimento Definitivo dos equipamentos entregues , abrangendo a reposição total de componentes e equipamentos em caso de defeito, incluindo as baterias , drivers e firmware, sem custo adicional para o BNDES.').
et_source_item('et_ocs_134_2023',164,'8.1').
et_source_location('et_ocs_134_2023',164,pages([29])).
et_specification('et_ocs_134_2023',164,'notebook_supply_and_manufacturer_warranty','documented_item','8.1. A garantia deverá ser fornecida pelo fabricante do equipamento, pelo período de 36 (trinta e seis) meses , contados a partir da data de emissão do Termo de Recebimento Definitivo dos equipamentos entregues , abrangendo a reposição total de componentes e equipamentos em caso de defeito, incluindo as baterias , drivers e firmware, sem custo adicional para o BNDES.').
et_provenance('c134_2023_et_00164','et_ocs_134_2023',paragraphs([164])).
et_provenance_page('c134_2023_et_00164','et_ocs_134_2023',pages([29])).
et_clause_scope('c134_2023_et_00164','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00165','ET 8.2','8.2. O serviço de garantia deve incluir cobertura a danos acidentais como quedas , colisões, derramamento de líquidos e sobrecarga elétrica. Cada equipamento coberto pela garantia poderá acionar essa cobertura, pelo menos, uma vez ao ano.').
clause_of('c134_2023_et_00165','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',165,'8.2. O serviço de garantia deve incluir cobertura a danos acidentais como quedas , colisões, derramamento de líquidos e sobrecarga elétrica. Cada equipamento coberto pela garantia poderá acionar essa cobertura, pelo menos, uma vez ao ano.').
et_source_item('et_ocs_134_2023',165,'8.2').
et_source_location('et_ocs_134_2023',165,pages([29])).
et_specification('et_ocs_134_2023',165,'notebook_supply_and_manufacturer_warranty','documented_item','8.2. O serviço de garantia deve incluir cobertura a danos acidentais como quedas , colisões, derramamento de líquidos e sobrecarga elétrica. Cada equipamento coberto pela garantia poderá acionar essa cobertura, pelo menos, uma vez ao ano.').
et_provenance('c134_2023_et_00165','et_ocs_134_2023',paragraphs([165])).
et_provenance_page('c134_2023_et_00165','et_ocs_134_2023',pages([29])).
et_clause_scope('c134_2023_et_00165','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00166','ET 8.2.1','8.2.1. Na hipótese de o fabricante do equipamento não prestar serviço de garantia com cobertura a danos acidentais, a Contratada poderá ofertar, como alternativa à esta cobertura, uma reserva técnica composta por 6% (seis por cento) do total de notebooks. A entrega dos notebooks que compõem a reserva técnica deverá ser feita em conjunto com a entrega principal e deverá observar as mesmas condições e prazos.').
clause_of('c134_2023_et_00166','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',166,'8.2.1. Na hipótese de o fabricante do equipamento não prestar serviço de garantia com cobertura a danos acidentais, a Contratada poderá ofertar, como alternativa à esta cobertura, uma reserva técnica composta por 6% (seis por cento) do total de notebooks. A entrega dos notebooks que compõem a reserva técnica deverá ser feita em conjunto com a entrega principal e deverá observar as mesmas condições e prazos.').
et_source_item('et_ocs_134_2023',166,'8.2.1').
et_source_location('et_ocs_134_2023',166,pages([29])).
et_specification('et_ocs_134_2023',166,'notebook_supply_and_manufacturer_warranty','documented_item','8.2.1. Na hipótese de o fabricante do equipamento não prestar serviço de garantia com cobertura a danos acidentais, a Contratada poderá ofertar, como alternativa à esta cobertura, uma reserva técnica composta por 6% (seis por cento) do total de notebooks. A entrega dos notebooks que compõem a reserva técnica deverá ser feita em conjunto com a entrega principal e deverá observar as mesmas condições e prazos.').
et_provenance('c134_2023_et_00166','et_ocs_134_2023',paragraphs([166])).
et_provenance_page('c134_2023_et_00166','et_ocs_134_2023',pages([29])).
et_clause_scope('c134_2023_et_00166','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00167','ET 8.3','8.3. O serviço de garantia será prestado nas instalações do BNDES ("on site") situadas no Rio de Janeiro, em São Paulo, em Brasília e no Recife, com reposição total das peças e/ou equipamentos em caso de defeitos. Na impossibilidade de reposição de peças e/ou componentes , estes deverão ser substituídos por soluções compatíveis que não prejudiquem').
clause_of('c134_2023_et_00167','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',167,'8.3. O serviço de garantia será prestado nas instalações do BNDES ("on site") situadas no Rio de Janeiro, em São Paulo, em Brasília e no Recife, com reposição total das peças e/ou equipamentos em caso de defeitos. Na impossibilidade de reposição de peças e/ou componentes , estes deverão ser substituídos por soluções compatíveis que não prejudiquem').
et_source_item('et_ocs_134_2023',167,'8.3').
et_source_location('et_ocs_134_2023',167,pages([29])).
et_specification('et_ocs_134_2023',167,'notebook_supply_and_manufacturer_warranty','documented_item','8.3. O serviço de garantia será prestado nas instalações do BNDES ("on site") situadas no Rio de Janeiro, em São Paulo, em Brasília e no Recife, com reposição total das peças e/ou equipamentos em caso de defeitos. Na impossibilidade de reposição de peças e/ou componentes , estes deverão ser substituídos por soluções compatíveis que não prejudiquem').
et_provenance('c134_2023_et_00167','et_ocs_134_2023',paragraphs([167])).
et_provenance_page('c134_2023_et_00167','et_ocs_134_2023',pages([29])).
et_clause_scope('c134_2023_et_00167','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00168','ET 8.3','Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno').
clause_of('c134_2023_et_00168','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',168,'Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno').
et_source_item('et_ocs_134_2023',168,'pagina_30').
et_source_location('et_ocs_134_2023',168,pages([30])).
et_specification('et_ocs_134_2023',168,'notebook_supply_and_manufacturer_warranty','documented_item','Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno').
et_provenance('c134_2023_et_00168','et_ocs_134_2023',paragraphs([168])).
et_provenance_page('c134_2023_et_00168','et_ocs_134_2023',pages([30])).
et_clause_scope('c134_2023_et_00168','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00169','ET 8.3','o desempenho dos equipamentos , sem custo adicional para o BNDES e mediante sua prévia aprovação.').
clause_of('c134_2023_et_00169','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',169,'o desempenho dos equipamentos , sem custo adicional para o BNDES e mediante sua prévia aprovação.').
et_source_item('et_ocs_134_2023',169,'pagina_30').
et_source_location('et_ocs_134_2023',169,pages([30])).
et_specification('et_ocs_134_2023',169,'notebook_supply_and_manufacturer_warranty','documented_item','o desempenho dos equipamentos , sem custo adicional para o BNDES e mediante sua prévia aprovação.').
et_provenance('c134_2023_et_00169','et_ocs_134_2023',paragraphs([169])).
et_provenance_page('c134_2023_et_00169','et_ocs_134_2023',pages([30])).
et_clause_scope('c134_2023_et_00169','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00170','ET 8.4','8.4. O atendimento deverá ser realizado de segunda a sexta-feira, no horário de 9 às 19 horas , nos locais especificados no item 9.7.').
clause_of('c134_2023_et_00170','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',170,'8.4. O atendimento deverá ser realizado de segunda a sexta-feira, no horário de 9 às 19 horas , nos locais especificados no item 9.7.').
et_source_item('et_ocs_134_2023',170,'8.4').
et_source_location('et_ocs_134_2023',170,pages([30])).
et_specification('et_ocs_134_2023',170,'notebook_supply_and_manufacturer_warranty','documented_item','8.4. O atendimento deverá ser realizado de segunda a sexta-feira, no horário de 9 às 19 horas , nos locais especificados no item 9.7.').
et_provenance('c134_2023_et_00170','et_ocs_134_2023',paragraphs([170])).
et_provenance_page('c134_2023_et_00170','et_ocs_134_2023',pages([30])).
et_clause_scope('c134_2023_et_00170','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00171','ET 8.5','8.5. Deverá ser disponibilizado telefone com ligação gratuita (do tipo 0800) ou telefone local do município do Rio de Janeiro, bem como endereço de correio eletrônico (e-mail) para registrar a abertura de chamados.').
clause_of('c134_2023_et_00171','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',171,'8.5. Deverá ser disponibilizado telefone com ligação gratuita (do tipo 0800) ou telefone local do município do Rio de Janeiro, bem como endereço de correio eletrônico (e-mail) para registrar a abertura de chamados.').
et_source_item('et_ocs_134_2023',171,'8.5').
et_source_location('et_ocs_134_2023',171,pages([30])).
et_specification('et_ocs_134_2023',171,'notebook_supply_and_manufacturer_warranty','documented_item','8.5. Deverá ser disponibilizado telefone com ligação gratuita (do tipo 0800) ou telefone local do município do Rio de Janeiro, bem como endereço de correio eletrônico (e-mail) para registrar a abertura de chamados.').
et_provenance('c134_2023_et_00171','et_ocs_134_2023',paragraphs([171])).
et_provenance_page('c134_2023_et_00171','et_ocs_134_2023',pages([30])).
et_clause_scope('c134_2023_et_00171','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00172','ET 8.6','8.6. O tempo de resolução de problemas , incluindo eventuais reparos e/ou substituição de componentes , não deverá ser superior a 5 (cinco) dias úteis após a abertura do chamado.').
clause_of('c134_2023_et_00172','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',172,'8.6. O tempo de resolução de problemas , incluindo eventuais reparos e/ou substituição de componentes , não deverá ser superior a 5 (cinco) dias úteis após a abertura do chamado.').
et_source_item('et_ocs_134_2023',172,'8.6').
et_source_location('et_ocs_134_2023',172,pages([30])).
et_specification('et_ocs_134_2023',172,'notebook_supply_and_manufacturer_warranty','documented_item','8.6. O tempo de resolução de problemas , incluindo eventuais reparos e/ou substituição de componentes , não deverá ser superior a 5 (cinco) dias úteis após a abertura do chamado.').
et_provenance('c134_2023_et_00172','et_ocs_134_2023',paragraphs([172])).
et_provenance_page('c134_2023_et_00172','et_ocs_134_2023',pages([30])).
et_clause_scope('c134_2023_et_00172','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00173','ET 8.7','8.7 . Havendo necessidade de retirada de equipamento das dependências do BNDES, sua substituição por equipamento com configuração igual ou superior à original deverá ocorrer no prazo máximo de 5 (cinco) dias úteis após a retirada do equipamento.').
clause_of('c134_2023_et_00173','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',173,'8.7 . Havendo necessidade de retirada de equipamento das dependências do BNDES, sua substituição por equipamento com configuração igual ou superior à original deverá ocorrer no prazo máximo de 5 (cinco) dias úteis após a retirada do equipamento.').
et_source_item('et_ocs_134_2023',173,'8.7').
et_source_location('et_ocs_134_2023',173,pages([30])).
et_specification('et_ocs_134_2023',173,'notebook_supply_and_manufacturer_warranty','documented_item','8.7 . Havendo necessidade de retirada de equipamento das dependências do BNDES, sua substituição por equipamento com configuração igual ou superior à original deverá ocorrer no prazo máximo de 5 (cinco) dias úteis após a retirada do equipamento.').
et_provenance('c134_2023_et_00173','et_ocs_134_2023',paragraphs([173])).
et_provenance_page('c134_2023_et_00173','et_ocs_134_2023',pages([30])).
et_clause_scope('c134_2023_et_00173','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00174','ET 8.8','8.8. As despesas referentes aos equipamentos ou componentes substituídos, como transporte, impostos e seguros, são de responsabilidade da Contratada.').
clause_of('c134_2023_et_00174','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',174,'8.8. As despesas referentes aos equipamentos ou componentes substituídos, como transporte, impostos e seguros, são de responsabilidade da Contratada.').
et_source_item('et_ocs_134_2023',174,'8.8').
et_source_location('et_ocs_134_2023',174,pages([30])).
et_specification('et_ocs_134_2023',174,'notebook_supply_and_manufacturer_warranty','documented_item','8.8. As despesas referentes aos equipamentos ou componentes substituídos, como transporte, impostos e seguros, são de responsabilidade da Contratada.').
et_provenance('c134_2023_et_00174','et_ocs_134_2023',paragraphs([174])).
et_provenance_page('c134_2023_et_00174','et_ocs_134_2023',pages([30])).
et_clause_scope('c134_2023_et_00174','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00175','ET 8.9','8.9. A cada abertura de chamado técnico, deverá ser apresentado ao setor de manutenção do BNDES um relatório de atendimento técnico (RAT) , com numeração para cada atendimento , constando data e hora de abertura e de conclusão, descrevendo os problemas e defeitos apresentados , bem como os procedimentos efetuados para a efetivação do reparo , em letra legível e com identificação do técnico que efetuou o reparo.').
clause_of('c134_2023_et_00175','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',175,'8.9. A cada abertura de chamado técnico, deverá ser apresentado ao setor de manutenção do BNDES um relatório de atendimento técnico (RAT) , com numeração para cada atendimento , constando data e hora de abertura e de conclusão, descrevendo os problemas e defeitos apresentados , bem como os procedimentos efetuados para a efetivação do reparo , em letra legível e com identificação do técnico que efetuou o reparo.').
et_source_item('et_ocs_134_2023',175,'8.9').
et_source_location('et_ocs_134_2023',175,pages([30])).
et_specification('et_ocs_134_2023',175,'notebook_supply_and_manufacturer_warranty','documented_item','8.9. A cada abertura de chamado técnico, deverá ser apresentado ao setor de manutenção do BNDES um relatório de atendimento técnico (RAT) , com numeração para cada atendimento , constando data e hora de abertura e de conclusão, descrevendo os problemas e defeitos apresentados , bem como os procedimentos efetuados para a efetivação do reparo , em letra legível e com identificação do técnico que efetuou o reparo.').
et_provenance('c134_2023_et_00175','et_ocs_134_2023',paragraphs([175])).
et_provenance_page('c134_2023_et_00175','et_ocs_134_2023',pages([30])).
et_clause_scope('c134_2023_et_00175','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00176','ET 9','9. PRAZO, LOCAL E CONDIÇÕES DE ENTREGA E RECEBIMENTO DOS EQUIPAMENTOS').
clause_of('c134_2023_et_00176','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',176,'9. PRAZO, LOCAL E CONDIÇÕES DE ENTREGA E RECEBIMENTO DOS EQUIPAMENTOS').
et_source_item('et_ocs_134_2023',176,'9').
et_source_location('et_ocs_134_2023',176,pages([30])).
et_specification('et_ocs_134_2023',176,'notebook_supply_and_manufacturer_warranty','documented_item','9. PRAZO, LOCAL E CONDIÇÕES DE ENTREGA E RECEBIMENTO DOS EQUIPAMENTOS').
et_provenance('c134_2023_et_00176','et_ocs_134_2023',paragraphs([176])).
et_provenance_page('c134_2023_et_00176','et_ocs_134_2023',pages([30])).
et_clause_scope('c134_2023_et_00176','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00177','ET 9.1','9.1. Juntamente com cada conjunto de equipamentos, deverá ser entregue uma lista em arquivo eletrônico (em formato .xls, .csv ou .txt) com o número de série ido equipamento associado.').
clause_of('c134_2023_et_00177','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',177,'9.1. Juntamente com cada conjunto de equipamentos, deverá ser entregue uma lista em arquivo eletrônico (em formato .xls, .csv ou .txt) com o número de série ido equipamento associado.').
et_source_item('et_ocs_134_2023',177,'9.1').
et_source_location('et_ocs_134_2023',177,pages([30])).
et_specification('et_ocs_134_2023',177,'notebook_supply_and_manufacturer_warranty','documented_item','9.1. Juntamente com cada conjunto de equipamentos, deverá ser entregue uma lista em arquivo eletrônico (em formato .xls, .csv ou .txt) com o número de série ido equipamento associado.').
et_provenance('c134_2023_et_00177','et_ocs_134_2023',paragraphs([177])).
et_provenance_page('c134_2023_et_00177','et_ocs_134_2023',pages([30])).
et_clause_scope('c134_2023_et_00177','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00178','ET 9.2','9.2. Todos os equipamentos entregues no escopo de um mesmo Contrato deverão ser idênticos, não sendo permitida nenhuma diferença de configuração de hardware, de software e de aparência visual entre eles.').
clause_of('c134_2023_et_00178','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',178,'9.2. Todos os equipamentos entregues no escopo de um mesmo Contrato deverão ser idênticos, não sendo permitida nenhuma diferença de configuração de hardware, de software e de aparência visual entre eles.').
et_source_item('et_ocs_134_2023',178,'9.2').
et_source_location('et_ocs_134_2023',178,pages([30])).
et_specification('et_ocs_134_2023',178,'notebook_supply_and_manufacturer_warranty','documented_item','9.2. Todos os equipamentos entregues no escopo de um mesmo Contrato deverão ser idênticos, não sendo permitida nenhuma diferença de configuração de hardware, de software e de aparência visual entre eles.').
et_provenance('c134_2023_et_00178','et_ocs_134_2023',paragraphs([178])).
et_provenance_page('c134_2023_et_00178','et_ocs_134_2023',pages([30])).
et_clause_scope('c134_2023_et_00178','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00179','ET 9.3','9.3. Na ocasião da entrega, deverá ser feita, junto ao BNDES, prova de procedência dos equipamentos, por intermédio da apresentação de nota fiscal , fabricados em território nacional ou para os importados que tenham sido adquiridos diretamente pela representação do fabricante estabelecida em território nacional. Para equipamentos fabricados no exterior, que tenham sido importados diretamente pela Contratada, :será obrigatório apresentar, também , o comprovante de importação emitido pela alfândega brasileira, juntamente com a comprovação da quitação do tributo estadual correspondente ou documento equivalente. Fica a critério do BNDES a comprovação, junto ao fabricante , da procedência do equipamento.').
clause_of('c134_2023_et_00179','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',179,'9.3. Na ocasião da entrega, deverá ser feita, junto ao BNDES, prova de procedência dos equipamentos, por intermédio da apresentação de nota fiscal , fabricados em território nacional ou para os importados que tenham sido adquiridos diretamente pela representação do fabricante estabelecida em território nacional. Para equipamentos fabricados no exterior, que tenham sido importados diretamente pela Contratada, :será obrigatório apresentar, também , o comprovante de importação emitido pela alfândega brasileira, juntamente com a comprovação da quitação do tributo estadual correspondente ou documento equivalente. Fica a critério do BNDES a comprovação, junto ao fabricante , da procedência do equipamento.').
et_source_item('et_ocs_134_2023',179,'9.3').
et_source_location('et_ocs_134_2023',179,pages([30])).
et_specification('et_ocs_134_2023',179,'notebook_supply_and_manufacturer_warranty','documented_item','9.3. Na ocasião da entrega, deverá ser feita, junto ao BNDES, prova de procedência dos equipamentos, por intermédio da apresentação de nota fiscal , fabricados em território nacional ou para os importados que tenham sido adquiridos diretamente pela representação do fabricante estabelecida em território nacional. Para equipamentos fabricados no exterior, que tenham sido importados diretamente pela Contratada, :será obrigatório apresentar, também , o comprovante de importação emitido pela alfândega brasileira, juntamente com a comprovação da quitação do tributo estadual correspondente ou documento equivalente. Fica a critério do BNDES a comprovação, junto ao fabricante , da procedência do equipamento.').
et_provenance('c134_2023_et_00179','et_ocs_134_2023',paragraphs([179])).
et_provenance_page('c134_2023_et_00179','et_ocs_134_2023',pages([30])).
et_clause_scope('c134_2023_et_00179','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00180','ET 9.4','9.4. A Contratada para o item I deverá entregar, em até 45 (quarenta e cinco) dias corridos , a contar da sua convocação pelo BNDES, o quantitativo de 100 (cem) notebooks. Os 398 (trezentos e noventa e oito) notebooks restantes, poderão ser entregues em até 90 (noventa) dias corridos da referida convocação. Após cada entrega, será emitido o Termo de Recebimento Provisório correspondente à parcela entregue.').
clause_of('c134_2023_et_00180','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',180,'9.4. A Contratada para o item I deverá entregar, em até 45 (quarenta e cinco) dias corridos , a contar da sua convocação pelo BNDES, o quantitativo de 100 (cem) notebooks. Os 398 (trezentos e noventa e oito) notebooks restantes, poderão ser entregues em até 90 (noventa) dias corridos da referida convocação. Após cada entrega, será emitido o Termo de Recebimento Provisório correspondente à parcela entregue.').
et_source_item('et_ocs_134_2023',180,'9.4').
et_source_location('et_ocs_134_2023',180,pages([30])).
et_specification('et_ocs_134_2023',180,'notebook_supply_and_manufacturer_warranty','documented_item','9.4. A Contratada para o item I deverá entregar, em até 45 (quarenta e cinco) dias corridos , a contar da sua convocação pelo BNDES, o quantitativo de 100 (cem) notebooks. Os 398 (trezentos e noventa e oito) notebooks restantes, poderão ser entregues em até 90 (noventa) dias corridos da referida convocação. Após cada entrega, será emitido o Termo de Recebimento Provisório correspondente à parcela entregue.').
et_provenance('c134_2023_et_00180','et_ocs_134_2023',paragraphs([180])).
et_provenance_page('c134_2023_et_00180','et_ocs_134_2023',pages([30])).
et_clause_scope('c134_2023_et_00180','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00181','ET 9.5','9.5. A Contratada para o item li deverá entregar todos os equipamentos em até 90 (noventa) dias corridos , a contar da sua convocação pelo BNDES. Após a entrega, será emitido o Termo de Recebimento Provisório.').
clause_of('c134_2023_et_00181','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',181,'9.5. A Contratada para o item li deverá entregar todos os equipamentos em até 90 (noventa) dias corridos , a contar da sua convocação pelo BNDES. Após a entrega, será emitido o Termo de Recebimento Provisório.').
et_source_item('et_ocs_134_2023',181,'9.5').
et_source_location('et_ocs_134_2023',181,pages([30])).
et_specification('et_ocs_134_2023',181,'notebook_supply_and_manufacturer_warranty','documented_item','9.5. A Contratada para o item li deverá entregar todos os equipamentos em até 90 (noventa) dias corridos , a contar da sua convocação pelo BNDES. Após a entrega, será emitido o Termo de Recebimento Provisório.').
et_provenance('c134_2023_et_00181','et_ocs_134_2023',paragraphs([181])).
et_provenance_page('c134_2023_et_00181','et_ocs_134_2023',pages([30])).
et_clause_scope('c134_2023_et_00181','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00182','ET 9.5','Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno').
clause_of('c134_2023_et_00182','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',182,'Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno').
et_source_item('et_ocs_134_2023',182,'pagina_31').
et_source_location('et_ocs_134_2023',182,pages([31])).
et_specification('et_ocs_134_2023',182,'notebook_supply_and_manufacturer_warranty','documented_item','Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno').
et_provenance('c134_2023_et_00182','et_ocs_134_2023',paragraphs([182])).
et_provenance_page('c134_2023_et_00182','et_ocs_134_2023',pages([31])).
et_clause_scope('c134_2023_et_00182','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00183','ET 9.6','9.6. A Contratada deverá informar a data de entrega com pelo menos 3 (três) dias úteis de antecedência.').
clause_of('c134_2023_et_00183','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',183,'9.6. A Contratada deverá informar a data de entrega com pelo menos 3 (três) dias úteis de antecedência.').
et_source_item('et_ocs_134_2023',183,'9.6').
et_source_location('et_ocs_134_2023',183,pages([31])).
et_specification('et_ocs_134_2023',183,'notebook_supply_and_manufacturer_warranty','documented_item','9.6. A Contratada deverá informar a data de entrega com pelo menos 3 (três) dias úteis de antecedência.').
et_provenance('c134_2023_et_00183','et_ocs_134_2023',paragraphs([183])).
et_provenance_page('c134_2023_et_00183','et_ocs_134_2023',pages([31])).
et_clause_scope('c134_2023_et_00183','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00184','ET 9.7','9.7. As entregas deverão ser realizadas em dias úteis, das 1O às 17 horas (horário local) , no seguinte endereço do BNDES:').
clause_of('c134_2023_et_00184','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',184,'9.7. As entregas deverão ser realizadas em dias úteis, das 1O às 17 horas (horário local) , no seguinte endereço do BNDES:').
et_source_item('et_ocs_134_2023',184,'9.7').
et_source_location('et_ocs_134_2023',184,pages([31])).
et_specification('et_ocs_134_2023',184,'notebook_supply_and_manufacturer_warranty','documented_item','9.7. As entregas deverão ser realizadas em dias úteis, das 1O às 17 horas (horário local) , no seguinte endereço do BNDES:').
et_provenance('c134_2023_et_00184','et_ocs_134_2023',paragraphs([184])).
et_provenance_page('c134_2023_et_00184','et_ocs_134_2023',pages([31])).
et_clause_scope('c134_2023_et_00184','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00185','ET 9.7.1','9.7.1. Edifício de Serviços do Rio de Janeiro - EDSERJ , situado à Avenida República do Chile, nº 100, Subsolo 2, Almoxarifado, Centro, Rio de Janeiro - RJ').
clause_of('c134_2023_et_00185','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',185,'9.7.1. Edifício de Serviços do Rio de Janeiro - EDSERJ , situado à Avenida República do Chile, nº 100, Subsolo 2, Almoxarifado, Centro, Rio de Janeiro - RJ').
et_source_item('et_ocs_134_2023',185,'9.7.1').
et_source_location('et_ocs_134_2023',185,pages([31])).
et_specification('et_ocs_134_2023',185,'notebook_supply_and_manufacturer_warranty','documented_item','9.7.1. Edifício de Serviços do Rio de Janeiro - EDSERJ , situado à Avenida República do Chile, nº 100, Subsolo 2, Almoxarifado, Centro, Rio de Janeiro - RJ').
et_provenance('c134_2023_et_00185','et_ocs_134_2023',paragraphs([185])).
et_provenance_page('c134_2023_et_00185','et_ocs_134_2023',pages([31])).
et_clause_scope('c134_2023_et_00185','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00186','ET 9.8','9.8. No prazo de até 1 O (dez) dias úteis , a contar da emissão do Termo de Recebimento Provisório, a Comissão de Recebimento do BNDES avaliará urna parcela aleatória de 10% (dez por cento) do quantitativo total dos equipamentos entregues.').
clause_of('c134_2023_et_00186','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',186,'9.8. No prazo de até 1 O (dez) dias úteis , a contar da emissão do Termo de Recebimento Provisório, a Comissão de Recebimento do BNDES avaliará urna parcela aleatória de 10% (dez por cento) do quantitativo total dos equipamentos entregues.').
et_source_item('et_ocs_134_2023',186,'9.8').
et_source_location('et_ocs_134_2023',186,pages([31])).
et_specification('et_ocs_134_2023',186,'notebook_supply_and_manufacturer_warranty','documented_item','9.8. No prazo de até 1 O (dez) dias úteis , a contar da emissão do Termo de Recebimento Provisório, a Comissão de Recebimento do BNDES avaliará urna parcela aleatória de 10% (dez por cento) do quantitativo total dos equipamentos entregues.').
et_provenance('c134_2023_et_00186','et_ocs_134_2023',paragraphs([186])).
et_provenance_page('c134_2023_et_00186','et_ocs_134_2023',pages([31])).
et_clause_scope('c134_2023_et_00186','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00187','ET 9.9','9.9. Caso o número de equipamentos com defeitos e não conformidades seja menor ou igual a 10% (dez por cento) da referida parcela, o quantitativo total será considerado conforme, sem prejuízo do acionamento da garantia para os eventuais equipamentos defeituosos , sendo emitido o Termo de Recebimento Definitivo.').
clause_of('c134_2023_et_00187','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',187,'9.9. Caso o número de equipamentos com defeitos e não conformidades seja menor ou igual a 10% (dez por cento) da referida parcela, o quantitativo total será considerado conforme, sem prejuízo do acionamento da garantia para os eventuais equipamentos defeituosos , sendo emitido o Termo de Recebimento Definitivo.').
et_source_item('et_ocs_134_2023',187,'9.9').
et_source_location('et_ocs_134_2023',187,pages([31])).
et_specification('et_ocs_134_2023',187,'notebook_supply_and_manufacturer_warranty','documented_item','9.9. Caso o número de equipamentos com defeitos e não conformidades seja menor ou igual a 10% (dez por cento) da referida parcela, o quantitativo total será considerado conforme, sem prejuízo do acionamento da garantia para os eventuais equipamentos defeituosos , sendo emitido o Termo de Recebimento Definitivo.').
et_provenance('c134_2023_et_00187','et_ocs_134_2023',paragraphs([187])).
et_provenance_page('c134_2023_et_00187','et_ocs_134_2023',pages([31])).
et_clause_scope('c134_2023_et_00187','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00188','ET 9.1','9.1 O. Caso o quantitativo de bens a serem entregues seja considerado não conforme, ou seja, o número de equipamentos com defeitos e não conformidades s1eja maior que 10% (dez por cento) da parcela verificada, a Contratada terá o prazo de 10 (dez) dias úteis, a contar da sua convocação pelo BNDES, para substituir a totalidade dos equipamentos fornecidos.').
clause_of('c134_2023_et_00188','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',188,'9.1 O. Caso o quantitativo de bens a serem entregues seja considerado não conforme, ou seja, o número de equipamentos com defeitos e não conformidades s1eja maior que 10% (dez por cento) da parcela verificada, a Contratada terá o prazo de 10 (dez) dias úteis, a contar da sua convocação pelo BNDES, para substituir a totalidade dos equipamentos fornecidos.').
et_source_item('et_ocs_134_2023',188,'9.1').
et_source_location('et_ocs_134_2023',188,pages([31])).
et_specification('et_ocs_134_2023',188,'notebook_supply_and_manufacturer_warranty','documented_item','9.1 O. Caso o quantitativo de bens a serem entregues seja considerado não conforme, ou seja, o número de equipamentos com defeitos e não conformidades s1eja maior que 10% (dez por cento) da parcela verificada, a Contratada terá o prazo de 10 (dez) dias úteis, a contar da sua convocação pelo BNDES, para substituir a totalidade dos equipamentos fornecidos.').
et_provenance('c134_2023_et_00188','et_ocs_134_2023',paragraphs([188])).
et_provenance_page('c134_2023_et_00188','et_ocs_134_2023',pages([31])).
et_clause_scope('c134_2023_et_00188','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00189','ET 9.10.1','9.10.1. A Comissão de Recebimento do BNDES avaliará, no máximo, até 2 (dois) lotes de equipamentos. Caso ambas sejam consideradas não conformes, a Contratada estará sujeita às penalidades previstas contratualmente.').
clause_of('c134_2023_et_00189','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',189,'9.10.1. A Comissão de Recebimento do BNDES avaliará, no máximo, até 2 (dois) lotes de equipamentos. Caso ambas sejam consideradas não conformes, a Contratada estará sujeita às penalidades previstas contratualmente.').
et_source_item('et_ocs_134_2023',189,'9.10.1').
et_source_location('et_ocs_134_2023',189,pages([31])).
et_specification('et_ocs_134_2023',189,'notebook_supply_and_manufacturer_warranty','documented_item','9.10.1. A Comissão de Recebimento do BNDES avaliará, no máximo, até 2 (dois) lotes de equipamentos. Caso ambas sejam consideradas não conformes, a Contratada estará sujeita às penalidades previstas contratualmente.').
et_provenance('c134_2023_et_00189','et_ocs_134_2023',paragraphs([189])).
et_provenance_page('c134_2023_et_00189','et_ocs_134_2023',pages([31])).
et_clause_scope('c134_2023_et_00189','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00190','ET 9.11','9.11. Verificado o atendimento das especificações , quantidades , condições e obrigações previstas neste Termo de Referência, no Contrato e seus demais Anexos , os equipamentos serão recebidos definitivamente pela Comissão de Recebimento do BNDES, com a emissão do respectivo Termo de Recebimento Definitivo, em até 30 (trinta) dias úteis a contar do recebimento provisório, sendo observado que o recebimento definitivo do objeto:').
clause_of('c134_2023_et_00190','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',190,'9.11. Verificado o atendimento das especificações , quantidades , condições e obrigações previstas neste Termo de Referência, no Contrato e seus demais Anexos , os equipamentos serão recebidos definitivamente pela Comissão de Recebimento do BNDES, com a emissão do respectivo Termo de Recebimento Definitivo, em até 30 (trinta) dias úteis a contar do recebimento provisório, sendo observado que o recebimento definitivo do objeto:').
et_source_item('et_ocs_134_2023',190,'9.11').
et_source_location('et_ocs_134_2023',190,pages([31])).
et_specification('et_ocs_134_2023',190,'notebook_supply_and_manufacturer_warranty','documented_item','9.11. Verificado o atendimento das especificações , quantidades , condições e obrigações previstas neste Termo de Referência, no Contrato e seus demais Anexos , os equipamentos serão recebidos definitivamente pela Comissão de Recebimento do BNDES, com a emissão do respectivo Termo de Recebimento Definitivo, em até 30 (trinta) dias úteis a contar do recebimento provisório, sendo observado que o recebimento definitivo do objeto:').
et_provenance('c134_2023_et_00190','et_ocs_134_2023',paragraphs([190])).
et_provenance_page('c134_2023_et_00190','et_ocs_134_2023',pages([31])).
et_clause_scope('c134_2023_et_00190','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00191','ET 1','1. constitui condição indispensável para o pagamento do valor ajustado; li. não exclui a responsabilidade do Contratado por vícios revelados posteriormente, nem pela garantia dos bens entregues ;').
clause_of('c134_2023_et_00191','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',191,'1. constitui condição indispensável para o pagamento do valor ajustado; li. não exclui a responsabilidade do Contratado por vícios revelados posteriormente, nem pela garantia dos bens entregues ;').
et_source_item('et_ocs_134_2023',191,'1').
et_source_location('et_ocs_134_2023',191,pages([31])).
et_specification('et_ocs_134_2023',191,'notebook_supply_and_manufacturer_warranty','documented_item','1. constitui condição indispensável para o pagamento do valor ajustado; li. não exclui a responsabilidade do Contratado por vícios revelados posteriormente, nem pela garantia dos bens entregues ;').
et_provenance('c134_2023_et_00191','et_ocs_134_2023',paragraphs([191])).
et_provenance_page('c134_2023_et_00191','et_ocs_134_2023',pages([31])).
et_clause_scope('c134_2023_et_00191','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00192','ET 10','10. FORMA E CONDIÇÕES DE PAGAMENTO').
clause_of('c134_2023_et_00192','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',192,'10. FORMA E CONDIÇÕES DE PAGAMENTO').
et_source_item('et_ocs_134_2023',192,'10').
et_source_location('et_ocs_134_2023',192,pages([31])).
et_specification('et_ocs_134_2023',192,'notebook_supply_and_manufacturer_warranty','documented_item','10. FORMA E CONDIÇÕES DE PAGAMENTO').
et_provenance('c134_2023_et_00192','et_ocs_134_2023',paragraphs([192])).
et_provenance_page('c134_2023_et_00192','et_ocs_134_2023',pages([31])).
et_clause_scope('c134_2023_et_00192','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00193','ET 10.1','10.1. O pagamento pelos equipamentos adquiridos será efetuado em até 1O (dez) dias úteis, a contar da emissão do respectivo Termo de Recebimento Definitivo.').
clause_of('c134_2023_et_00193','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',193,'10.1. O pagamento pelos equipamentos adquiridos será efetuado em até 1O (dez) dias úteis, a contar da emissão do respectivo Termo de Recebimento Definitivo.').
et_source_item('et_ocs_134_2023',193,'10.1').
et_source_location('et_ocs_134_2023',193,pages([31])).
et_specification('et_ocs_134_2023',193,'notebook_supply_and_manufacturer_warranty','documented_item','10.1. O pagamento pelos equipamentos adquiridos será efetuado em até 1O (dez) dias úteis, a contar da emissão do respectivo Termo de Recebimento Definitivo.').
et_provenance('c134_2023_et_00193','et_ocs_134_2023',paragraphs([193])).
et_provenance_page('c134_2023_et_00193','et_ocs_134_2023',pages([31])).
et_clause_scope('c134_2023_et_00193','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00194','ET 10.2','10.2. Nos casos de atraso na entrega dos equipamentos (itens 9.4 e ~l.1 O) , a Contratada incorrerá em ajuste de pagamento de 0,2% (dois décimos por cento) por dia útil de atraso, sobre o valor de fornecimento dos equipamentos não entregues.').
clause_of('c134_2023_et_00194','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',194,'10.2. Nos casos de atraso na entrega dos equipamentos (itens 9.4 e ~l.1 O) , a Contratada incorrerá em ajuste de pagamento de 0,2% (dois décimos por cento) por dia útil de atraso, sobre o valor de fornecimento dos equipamentos não entregues.').
et_source_item('et_ocs_134_2023',194,'10.2').
et_source_location('et_ocs_134_2023',194,pages([31])).
et_specification('et_ocs_134_2023',194,'notebook_supply_and_manufacturer_warranty','documented_item','10.2. Nos casos de atraso na entrega dos equipamentos (itens 9.4 e ~l.1 O) , a Contratada incorrerá em ajuste de pagamento de 0,2% (dois décimos por cento) por dia útil de atraso, sobre o valor de fornecimento dos equipamentos não entregues.').
et_provenance('c134_2023_et_00194','et_ocs_134_2023',paragraphs([194])).
et_provenance_page('c134_2023_et_00194','et_ocs_134_2023',pages([31])).
et_clause_scope('c134_2023_et_00194','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00195','ET 11','11. PENALIDADES').
clause_of('c134_2023_et_00195','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',195,'11. PENALIDADES').
et_source_item('et_ocs_134_2023',195,'11').
et_source_location('et_ocs_134_2023',195,pages([31])).
et_specification('et_ocs_134_2023',195,'notebook_supply_and_manufacturer_warranty','documented_item','11. PENALIDADES').
et_provenance('c134_2023_et_00195','et_ocs_134_2023',paragraphs([195])).
et_provenance_page('c134_2023_et_00195','et_ocs_134_2023',pages([31])).
et_clause_scope('c134_2023_et_00195','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00196','ET 11.1','11.1. Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais ou legais, bem como em caso de mora, sem motivo justificado a CONTRATADA ficará sujeita às seguintes penalidades:').
clause_of('c134_2023_et_00196','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',196,'11.1. Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais ou legais, bem como em caso de mora, sem motivo justificado a CONTRATADA ficará sujeita às seguintes penalidades:').
et_source_item('et_ocs_134_2023',196,'11.1').
et_source_location('et_ocs_134_2023',196,pages([31])).
et_specification('et_ocs_134_2023',196,'notebook_supply_and_manufacturer_warranty','documented_item','11.1. Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais ou legais, bem como em caso de mora, sem motivo justificado a CONTRATADA ficará sujeita às seguintes penalidades:').
et_provenance('c134_2023_et_00196','et_ocs_134_2023',paragraphs([196])).
et_provenance_page('c134_2023_et_00196','et_ocs_134_2023',pages([31])).
et_clause_scope('c134_2023_et_00196','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00197','ET 11.1.1','11.1.1. Advertência;').
clause_of('c134_2023_et_00197','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',197,'11.1.1. Advertência;').
et_source_item('et_ocs_134_2023',197,'11.1.1').
et_source_location('et_ocs_134_2023',197,pages([31])).
et_specification('et_ocs_134_2023',197,'notebook_supply_and_manufacturer_warranty','documented_item','11.1.1. Advertência;').
et_provenance('c134_2023_et_00197','et_ocs_134_2023',paragraphs([197])).
et_provenance_page('c134_2023_et_00197','et_ocs_134_2023',pages([31])).
et_clause_scope('c134_2023_et_00197','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00198','ET 11.1.1','Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno').
clause_of('c134_2023_et_00198','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',198,'Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno').
et_source_item('et_ocs_134_2023',198,'pagina_32').
et_source_location('et_ocs_134_2023',198,pages([32])).
et_specification('et_ocs_134_2023',198,'notebook_supply_and_manufacturer_warranty','documented_item','Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno').
et_provenance('c134_2023_et_00198','et_ocs_134_2023',paragraphs([198])).
et_provenance_page('c134_2023_et_00198','et_ocs_134_2023',pages([32])).
et_clause_scope('c134_2023_et_00198','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00199','ET 11.1.2','11.1.2. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor Global do respectivo Contrato, para o descumprimento de quaisquer obrigações contratuais; 11 .2. O valor total das multas aplicadas não poderá exceder a 30% (trinta por cento) do valor global do respectivo Contrato;').
clause_of('c134_2023_et_00199','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',199,'11.1.2. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor Global do respectivo Contrato, para o descumprimento de quaisquer obrigações contratuais; 11 .2. O valor total das multas aplicadas não poderá exceder a 30% (trinta por cento) do valor global do respectivo Contrato;').
et_source_item('et_ocs_134_2023',199,'11.1.2').
et_source_location('et_ocs_134_2023',199,pages([32])).
et_specification('et_ocs_134_2023',199,'notebook_supply_and_manufacturer_warranty','documented_item','11.1.2. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor Global do respectivo Contrato, para o descumprimento de quaisquer obrigações contratuais; 11 .2. O valor total das multas aplicadas não poderá exceder a 30% (trinta por cento) do valor global do respectivo Contrato;').
et_provenance('c134_2023_et_00199','et_ocs_134_2023',paragraphs([199])).
et_provenance_page('c134_2023_et_00199','et_ocs_134_2023',pages([32])).
et_clause_scope('c134_2023_et_00199','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00200','ET 11.3','11.3. Em qualquer hipótese de aplicação de penalidades serão assegurados à Contratada o contraditório e a ampla defesa.').
clause_of('c134_2023_et_00200','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',200,'11.3. Em qualquer hipótese de aplicação de penalidades serão assegurados à Contratada o contraditório e a ampla defesa.').
et_source_item('et_ocs_134_2023',200,'11.3').
et_source_location('et_ocs_134_2023',200,pages([32])).
et_specification('et_ocs_134_2023',200,'notebook_supply_and_manufacturer_warranty','documented_item','11.3. Em qualquer hipótese de aplicação de penalidades serão assegurados à Contratada o contraditório e a ampla defesa.').
et_provenance('c134_2023_et_00200','et_ocs_134_2023',paragraphs([200])).
et_provenance_page('c134_2023_et_00200','et_ocs_134_2023',pages([32])).
et_clause_scope('c134_2023_et_00200','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00201','ET 11.4','11.4. Em caso de descumprimento de qualquer das obrigações dlecorrentes da garantia dos equipamentos, a Contratada estará sujeita à abertura de Processo Administrativo Punitivo e à aplicação das penalidades cabíveis mesmo após o término da vigência contratual.').
clause_of('c134_2023_et_00201','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',201,'11.4. Em caso de descumprimento de qualquer das obrigações dlecorrentes da garantia dos equipamentos, a Contratada estará sujeita à abertura de Processo Administrativo Punitivo e à aplicação das penalidades cabíveis mesmo após o término da vigência contratual.').
et_source_item('et_ocs_134_2023',201,'11.4').
et_source_location('et_ocs_134_2023',201,pages([32])).
et_specification('et_ocs_134_2023',201,'notebook_supply_and_manufacturer_warranty','documented_item','11.4. Em caso de descumprimento de qualquer das obrigações dlecorrentes da garantia dos equipamentos, a Contratada estará sujeita à abertura de Processo Administrativo Punitivo e à aplicação das penalidades cabíveis mesmo após o término da vigência contratual.').
et_provenance('c134_2023_et_00201','et_ocs_134_2023',paragraphs([201])).
et_provenance_page('c134_2023_et_00201','et_ocs_134_2023',pages([32])).
et_clause_scope('c134_2023_et_00201','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00202','ET 12','12. PRAZO DE VIGÊNCIA DOS CONTRATOS').
clause_of('c134_2023_et_00202','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',202,'12. PRAZO DE VIGÊNCIA DOS CONTRATOS').
et_source_item('et_ocs_134_2023',202,'12').
et_source_location('et_ocs_134_2023',202,pages([32])).
et_specification('et_ocs_134_2023',202,'notebook_supply_and_manufacturer_warranty','documented_item','12. PRAZO DE VIGÊNCIA DOS CONTRATOS').
et_provenance('c134_2023_et_00202','et_ocs_134_2023',paragraphs([202])).
et_provenance_page('c134_2023_et_00202','et_ocs_134_2023',pages([32])).
et_clause_scope('c134_2023_et_00202','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00203','ET 12.1','12.1. Os Contratos a serem celebrados com as vencedoras do certame deverão ter a vigência de 6 (seis) meses, contados da assinatura do Contrato.').
clause_of('c134_2023_et_00203','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',203,'12.1. Os Contratos a serem celebrados com as vencedoras do certame deverão ter a vigência de 6 (seis) meses, contados da assinatura do Contrato.').
et_source_item('et_ocs_134_2023',203,'12.1').
et_source_location('et_ocs_134_2023',203,pages([32])).
et_specification('et_ocs_134_2023',203,'notebook_supply_and_manufacturer_warranty','documented_item','12.1. Os Contratos a serem celebrados com as vencedoras do certame deverão ter a vigência de 6 (seis) meses, contados da assinatura do Contrato.').
et_provenance('c134_2023_et_00203','et_ocs_134_2023',paragraphs([203])).
et_provenance_page('c134_2023_et_00203','et_ocs_134_2023',pages([32])).
et_clause_scope('c134_2023_et_00203','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00204','ET 13','13. GARANTIA CONTRATUAL').
clause_of('c134_2023_et_00204','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',204,'13. GARANTIA CONTRATUAL').
et_source_item('et_ocs_134_2023',204,'13').
et_source_location('et_ocs_134_2023',204,pages([32])).
et_specification('et_ocs_134_2023',204,'notebook_supply_and_manufacturer_warranty','documented_item','13. GARANTIA CONTRATUAL').
et_provenance('c134_2023_et_00204','et_ocs_134_2023',paragraphs([204])).
et_provenance_page('c134_2023_et_00204','et_ocs_134_2023',pages([32])).
et_clause_scope('c134_2023_et_00204','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00205','ET 13.1','13.1. A Licitante vencedora deverá prestar garantia contratual de 5% (cinco por cento) sobre o valor global de cada Contrato, em até 1O (dez) dias úteis a contar da convocação do BNDES, após a assinatura do Contrato, prorrogáveis a critério do BNDES, na modalidade que vier a escolher, dentre as previstas no §1º do art. 70 , da Lei nº 13.303/2016.').
clause_of('c134_2023_et_00205','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',205,'13.1. A Licitante vencedora deverá prestar garantia contratual de 5% (cinco por cento) sobre o valor global de cada Contrato, em até 1O (dez) dias úteis a contar da convocação do BNDES, após a assinatura do Contrato, prorrogáveis a critério do BNDES, na modalidade que vier a escolher, dentre as previstas no §1º do art. 70 , da Lei nº 13.303/2016.').
et_source_item('et_ocs_134_2023',205,'13.1').
et_source_location('et_ocs_134_2023',205,pages([32])).
et_specification('et_ocs_134_2023',205,'notebook_supply_and_manufacturer_warranty','documented_item','13.1. A Licitante vencedora deverá prestar garantia contratual de 5% (cinco por cento) sobre o valor global de cada Contrato, em até 1O (dez) dias úteis a contar da convocação do BNDES, após a assinatura do Contrato, prorrogáveis a critério do BNDES, na modalidade que vier a escolher, dentre as previstas no §1º do art. 70 , da Lei nº 13.303/2016.').
et_provenance('c134_2023_et_00205','et_ocs_134_2023',paragraphs([205])).
et_provenance_page('c134_2023_et_00205','et_ocs_134_2023',pages([32])).
et_clause_scope('c134_2023_et_00205','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00206','ET 13.1.1','13.1.1. Por se tratar de uma contratação sem dedicação de mão-de-obra exclusiva, a garantia não necessita abranger débitos trabalhistas e previdenciários.').
clause_of('c134_2023_et_00206','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',206,'13.1.1. Por se tratar de uma contratação sem dedicação de mão-de-obra exclusiva, a garantia não necessita abranger débitos trabalhistas e previdenciários.').
et_source_item('et_ocs_134_2023',206,'13.1.1').
et_source_location('et_ocs_134_2023',206,pages([32])).
et_specification('et_ocs_134_2023',206,'notebook_supply_and_manufacturer_warranty','documented_item','13.1.1. Por se tratar de uma contratação sem dedicação de mão-de-obra exclusiva, a garantia não necessita abranger débitos trabalhistas e previdenciários.').
et_provenance('c134_2023_et_00206','et_ocs_134_2023',paragraphs([206])).
et_provenance_page('c134_2023_et_00206','et_ocs_134_2023',pages([32])).
et_clause_scope('c134_2023_et_00206','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00207','ET 14','14. VALOR ESTIMADO').
clause_of('c134_2023_et_00207','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',207,'14. VALOR ESTIMADO').
et_source_item('et_ocs_134_2023',207,'14').
et_source_location('et_ocs_134_2023',207,pages([32])).
et_specification('et_ocs_134_2023',207,'notebook_supply_and_manufacturer_warranty','documented_item','14. VALOR ESTIMADO').
et_provenance('c134_2023_et_00207','et_ocs_134_2023',paragraphs([207])).
et_provenance_page('c134_2023_et_00207','et_ocs_134_2023',pages([32])).
et_clause_scope('c134_2023_et_00207','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00208','ET 14.1','14.1. O valor estimado global é de R$ 4.964.855,61 (quatro milhões , novecentos e sessenta e quatro mil , oitocentos e cinquenta e cinco reais e setenta e um centavos) sendo o valor unitário máximo de R$ 7.488,47 (sete mil , quatrocentos e oitenta e oito reais e quarenta e sete centavos) , conforme detalhado na tabela a seguir: Valo1r Unitário Valor Total Itens Tipo Cota Descrição Quantidade Estimado Estimado Livre Computadores portáteis Item 1 498 R$ 7.488,47 R$ 3.729.258,06 Concorrência (Notebooks) Exclusivo Computadores portáteis Item li 165 R$ 7.488,47 R$ 1.235.597,55 ME/EPP (Notebooks)').
clause_of('c134_2023_et_00208','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',208,'14.1. O valor estimado global é de R$ 4.964.855,61 (quatro milhões , novecentos e sessenta e quatro mil , oitocentos e cinquenta e cinco reais e setenta e um centavos) sendo o valor unitário máximo de R$ 7.488,47 (sete mil , quatrocentos e oitenta e oito reais e quarenta e sete centavos) , conforme detalhado na tabela a seguir: Valo1r Unitário Valor Total Itens Tipo Cota Descrição Quantidade Estimado Estimado Livre Computadores portáteis Item 1 498 R$ 7.488,47 R$ 3.729.258,06 Concorrência (Notebooks) Exclusivo Computadores portáteis Item li 165 R$ 7.488,47 R$ 1.235.597,55 ME/EPP (Notebooks)').
et_source_item('et_ocs_134_2023',208,'14.1').
et_source_location('et_ocs_134_2023',208,pages([32])).
et_specification('et_ocs_134_2023',208,'notebook_supply_and_manufacturer_warranty','documented_item','14.1. O valor estimado global é de R$ 4.964.855,61 (quatro milhões , novecentos e sessenta e quatro mil , oitocentos e cinquenta e cinco reais e setenta e um centavos) sendo o valor unitário máximo de R$ 7.488,47 (sete mil , quatrocentos e oitenta e oito reais e quarenta e sete centavos) , conforme detalhado na tabela a seguir: Valo1r Unitário Valor Total Itens Tipo Cota Descrição Quantidade Estimado Estimado Livre Computadores portáteis Item 1 498 R$ 7.488,47 R$ 3.729.258,06 Concorrência (Notebooks) Exclusivo Computadores portáteis Item li 165 R$ 7.488,47 R$ 1.235.597,55 ME/EPP (Notebooks)').
et_provenance('c134_2023_et_00208','et_ocs_134_2023',paragraphs([208])).
et_provenance_page('c134_2023_et_00208','et_ocs_134_2023',pages([32])).
et_clause_scope('c134_2023_et_00208','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00209','ET 14.1','Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno').
clause_of('c134_2023_et_00209','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',209,'Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno').
et_source_item('et_ocs_134_2023',209,'pagina_33').
et_source_location('et_ocs_134_2023',209,pages([33])).
et_specification('et_ocs_134_2023',209,'notebook_supply_and_manufacturer_warranty','documented_item','Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno').
et_provenance('c134_2023_et_00209','et_ocs_134_2023',paragraphs([209])).
et_provenance_page('c134_2023_et_00209','et_ocs_134_2023',pages([33])).
et_clause_scope('c134_2023_et_00209','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00210','ET 14.1','Valor Global Estimado I R$ 4.964.855,61').
clause_of('c134_2023_et_00210','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',210,'Valor Global Estimado I R$ 4.964.855,61').
et_source_item('et_ocs_134_2023',210,'pagina_33').
et_source_location('et_ocs_134_2023',210,pages([33])).
et_specification('et_ocs_134_2023',210,'notebook_supply_and_manufacturer_warranty','documented_item','Valor Global Estimado I R$ 4.964.855,61').
et_provenance('c134_2023_et_00210','et_ocs_134_2023',paragraphs([210])).
et_provenance_page('c134_2023_et_00210','et_ocs_134_2023',pages([33])).
et_clause_scope('c134_2023_et_00210','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00211','ET 15','15. OBRIGAÇÕES ESPECIAIS DA CONTRATADA').
clause_of('c134_2023_et_00211','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',211,'15. OBRIGAÇÕES ESPECIAIS DA CONTRATADA').
et_source_item('et_ocs_134_2023',211,'15').
et_source_location('et_ocs_134_2023',211,pages([33])).
et_specification('et_ocs_134_2023',211,'notebook_supply_and_manufacturer_warranty','documented_item','15. OBRIGAÇÕES ESPECIAIS DA CONTRATADA').
et_provenance('c134_2023_et_00211','et_ocs_134_2023',paragraphs([211])).
et_provenance_page('c134_2023_et_00211','et_ocs_134_2023',pages([33])).
et_clause_scope('c134_2023_et_00211','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00212','ET 15.1','15.1. Caberá à Contratada cumprir as disposições regulamentares pertinentes a essas especificações técnicas , ficando ainda responsável , além de outras obrigações estipuladas no respectivo Contrato , por:').
clause_of('c134_2023_et_00212','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',212,'15.1. Caberá à Contratada cumprir as disposições regulamentares pertinentes a essas especificações técnicas , ficando ainda responsável , além de outras obrigações estipuladas no respectivo Contrato , por:').
et_source_item('et_ocs_134_2023',212,'15.1').
et_source_location('et_ocs_134_2023',212,pages([33])).
et_specification('et_ocs_134_2023',212,'notebook_supply_and_manufacturer_warranty','documented_item','15.1. Caberá à Contratada cumprir as disposições regulamentares pertinentes a essas especificações técnicas , ficando ainda responsável , além de outras obrigações estipuladas no respectivo Contrato , por:').
et_provenance('c134_2023_et_00212','et_ocs_134_2023',paragraphs([212])).
et_provenance_page('c134_2023_et_00212','et_ocs_134_2023',pages([33])).
et_clause_scope('c134_2023_et_00212','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00213','ET 15.1.1','15.1.1. Indicar um profissional para a função de preposto da Contratada, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais , e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES.').
clause_of('c134_2023_et_00213','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',213,'15.1.1. Indicar um profissional para a função de preposto da Contratada, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais , e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES.').
et_source_item('et_ocs_134_2023',213,'15.1.1').
et_source_location('et_ocs_134_2023',213,pages([33])).
et_specification('et_ocs_134_2023',213,'notebook_supply_and_manufacturer_warranty','documented_item','15.1.1. Indicar um profissional para a função de preposto da Contratada, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais , e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES.').
et_provenance('c134_2023_et_00213','et_ocs_134_2023',paragraphs([213])).
et_provenance_page('c134_2023_et_00213','et_ocs_134_2023',pages([33])).
et_clause_scope('c134_2023_et_00213','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00214','ET 15.1.2','15.1.2. Responder, em relação aos seus profissionais , por todas as despesas decorrentes da execução dos serviços, tais como: salários, seguros de acidente, taxas, impostos , contribuições, indenizações, vales-refeição , vales-transportes e outras que porventura venham a ser criadas e exigidas pelo Poder Público ou no instrumento coletivo da categoria.').
clause_of('c134_2023_et_00214','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',214,'15.1.2. Responder, em relação aos seus profissionais , por todas as despesas decorrentes da execução dos serviços, tais como: salários, seguros de acidente, taxas, impostos , contribuições, indenizações, vales-refeição , vales-transportes e outras que porventura venham a ser criadas e exigidas pelo Poder Público ou no instrumento coletivo da categoria.').
et_source_item('et_ocs_134_2023',214,'15.1.2').
et_source_location('et_ocs_134_2023',214,pages([33])).
et_specification('et_ocs_134_2023',214,'notebook_supply_and_manufacturer_warranty','documented_item','15.1.2. Responder, em relação aos seus profissionais , por todas as despesas decorrentes da execução dos serviços, tais como: salários, seguros de acidente, taxas, impostos , contribuições, indenizações, vales-refeição , vales-transportes e outras que porventura venham a ser criadas e exigidas pelo Poder Público ou no instrumento coletivo da categoria.').
et_provenance('c134_2023_et_00214','et_ocs_134_2023',paragraphs([214])).
et_provenance_page('c134_2023_et_00214','et_ocs_134_2023',pages([33])).
et_clause_scope('c134_2023_et_00214','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00215','ET 15.1.3','15.1.3. Ser responsável por quaisquer encargos de natureza civil , tributária, comercial , trabalhista ou previdenciária, decorrentes da execuçáo dos serviços contratados , cumprindo ao BNDES, tão somente, o pagamento do preço na forma ajustada.').
clause_of('c134_2023_et_00215','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',215,'15.1.3. Ser responsável por quaisquer encargos de natureza civil , tributária, comercial , trabalhista ou previdenciária, decorrentes da execuçáo dos serviços contratados , cumprindo ao BNDES, tão somente, o pagamento do preço na forma ajustada.').
et_source_item('et_ocs_134_2023',215,'15.1.3').
et_source_location('et_ocs_134_2023',215,pages([33])).
et_specification('et_ocs_134_2023',215,'notebook_supply_and_manufacturer_warranty','documented_item','15.1.3. Ser responsável por quaisquer encargos de natureza civil , tributária, comercial , trabalhista ou previdenciária, decorrentes da execuçáo dos serviços contratados , cumprindo ao BNDES, tão somente, o pagamento do preço na forma ajustada.').
et_provenance('c134_2023_et_00215','et_ocs_134_2023',paragraphs([215])).
et_provenance_page('c134_2023_et_00215','et_ocs_134_2023',pages([33])).
et_clause_scope('c134_2023_et_00215','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00216','ET 15.1.4','15.1.4. Responder pelos danos comprovadamente causados à Administração ou a terceiros , decorrentes de sua culpa ou dolo, quando ida execução do objeto, quer sejam ocasionados por materiais, equipamentos ou mão-de-obra, em toda a área envolvida na execução dos serviços, bem como por erros ou falhas na execução ou administração dos serviços pertinentes ao objeto do contrato. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzi rá essa responsabilidade da Contratada.').
clause_of('c134_2023_et_00216','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',216,'15.1.4. Responder pelos danos comprovadamente causados à Administração ou a terceiros , decorrentes de sua culpa ou dolo, quando ida execução do objeto, quer sejam ocasionados por materiais, equipamentos ou mão-de-obra, em toda a área envolvida na execução dos serviços, bem como por erros ou falhas na execução ou administração dos serviços pertinentes ao objeto do contrato. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzi rá essa responsabilidade da Contratada.').
et_source_item('et_ocs_134_2023',216,'15.1.4').
et_source_location('et_ocs_134_2023',216,pages([33])).
et_specification('et_ocs_134_2023',216,'notebook_supply_and_manufacturer_warranty','documented_item','15.1.4. Responder pelos danos comprovadamente causados à Administração ou a terceiros , decorrentes de sua culpa ou dolo, quando ida execução do objeto, quer sejam ocasionados por materiais, equipamentos ou mão-de-obra, em toda a área envolvida na execução dos serviços, bem como por erros ou falhas na execução ou administração dos serviços pertinentes ao objeto do contrato. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzi rá essa responsabilidade da Contratada.').
et_provenance('c134_2023_et_00216','et_ocs_134_2023',paragraphs([216])).
et_provenance_page('c134_2023_et_00216','et_ocs_134_2023',pages([33])).
et_clause_scope('c134_2023_et_00216','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00217','ET 15.1.5','15.1.5. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese , transferir a terceiros a responsabilidade por problemas ou falhas , não estando vedada a continuidade do Contrato se sobrevier regular reorganização societária, tal como cisão, incorporação ou fusão ;').
clause_of('c134_2023_et_00217','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',217,'15.1.5. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese , transferir a terceiros a responsabilidade por problemas ou falhas , não estando vedada a continuidade do Contrato se sobrevier regular reorganização societária, tal como cisão, incorporação ou fusão ;').
et_source_item('et_ocs_134_2023',217,'15.1.5').
et_source_location('et_ocs_134_2023',217,pages([33])).
et_specification('et_ocs_134_2023',217,'notebook_supply_and_manufacturer_warranty','documented_item','15.1.5. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese , transferir a terceiros a responsabilidade por problemas ou falhas , não estando vedada a continuidade do Contrato se sobrevier regular reorganização societária, tal como cisão, incorporação ou fusão ;').
et_provenance('c134_2023_et_00217','et_ocs_134_2023',paragraphs([217])).
et_provenance_page('c134_2023_et_00217','et_ocs_134_2023',pages([33])).
et_clause_scope('c134_2023_et_00217','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00218','ET 15.1.6','15.1.6. Atender prontamente quaisquer exigências do representante do BNDES, no que diz respeito às suas necessidades.').
clause_of('c134_2023_et_00218','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',218,'15.1.6. Atender prontamente quaisquer exigências do representante do BNDES, no que diz respeito às suas necessidades.').
et_source_item('et_ocs_134_2023',218,'15.1.6').
et_source_location('et_ocs_134_2023',218,pages([33])).
et_specification('et_ocs_134_2023',218,'notebook_supply_and_manufacturer_warranty','documented_item','15.1.6. Atender prontamente quaisquer exigências do representante do BNDES, no que diz respeito às suas necessidades.').
et_provenance('c134_2023_et_00218','et_ocs_134_2023',paragraphs([218])).
et_provenance_page('c134_2023_et_00218','et_ocs_134_2023',pages([33])).
et_clause_scope('c134_2023_et_00218','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00219','ET 15.1','15.1. 7. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES.').
clause_of('c134_2023_et_00219','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',219,'15.1. 7. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES.').
et_source_item('et_ocs_134_2023',219,'15.1').
et_source_location('et_ocs_134_2023',219,pages([33])).
et_specification('et_ocs_134_2023',219,'notebook_supply_and_manufacturer_warranty','documented_item','15.1. 7. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES.').
et_provenance('c134_2023_et_00219','et_ocs_134_2023',paragraphs([219])).
et_provenance_page('c134_2023_et_00219','et_ocs_134_2023',pages([33])).
et_clause_scope('c134_2023_et_00219','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00220','ET 15.1.8','15.1.8. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização do Contrato.').
clause_of('c134_2023_et_00220','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',220,'15.1.8. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização do Contrato.').
et_source_item('et_ocs_134_2023',220,'15.1.8').
et_source_location('et_ocs_134_2023',220,pages([33])).
et_specification('et_ocs_134_2023',220,'notebook_supply_and_manufacturer_warranty','documented_item','15.1.8. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização do Contrato.').
et_provenance('c134_2023_et_00220','et_ocs_134_2023',paragraphs([220])).
et_provenance_page('c134_2023_et_00220','et_ocs_134_2023',pages([33])).
et_clause_scope('c134_2023_et_00220','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00221','ET 15.1.9','15.1.9. Adotar medidas de segurança adequadas , no âmbito das atividades sob seu controle, para a manutenção do sigilo referido nestas Especificações Técnicas.').
clause_of('c134_2023_et_00221','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',221,'15.1.9. Adotar medidas de segurança adequadas , no âmbito das atividades sob seu controle, para a manutenção do sigilo referido nestas Especificações Técnicas.').
et_source_item('et_ocs_134_2023',221,'15.1.9').
et_source_location('et_ocs_134_2023',221,pages([33])).
et_specification('et_ocs_134_2023',221,'notebook_supply_and_manufacturer_warranty','documented_item','15.1.9. Adotar medidas de segurança adequadas , no âmbito das atividades sob seu controle, para a manutenção do sigilo referido nestas Especificações Técnicas.').
et_provenance('c134_2023_et_00221','et_ocs_134_2023',paragraphs([221])).
et_provenance_page('c134_2023_et_00221','et_ocs_134_2023',pages([33])).
et_clause_scope('c134_2023_et_00221','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00222','ET 15.1.1','15.1.1 O. Limitar o acesso às informações aos seus gerentes , diretores e outros profissionais que estejam desempenhando ou supervisionando os trabalhos decorrentes do Contrato.').
clause_of('c134_2023_et_00222','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',222,'15.1.1 O. Limitar o acesso às informações aos seus gerentes , diretores e outros profissionais que estejam desempenhando ou supervisionando os trabalhos decorrentes do Contrato.').
et_source_item('et_ocs_134_2023',222,'15.1.1').
et_source_location('et_ocs_134_2023',222,pages([33])).
et_specification('et_ocs_134_2023',222,'notebook_supply_and_manufacturer_warranty','documented_item','15.1.1 O. Limitar o acesso às informações aos seus gerentes , diretores e outros profissionais que estejam desempenhando ou supervisionando os trabalhos decorrentes do Contrato.').
et_provenance('c134_2023_et_00222','et_ocs_134_2023',paragraphs([222])).
et_provenance_page('c134_2023_et_00222','et_ocs_134_2023',pages([33])).
et_clause_scope('c134_2023_et_00222','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00223','ET 15.1.1','Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno').
clause_of('c134_2023_et_00223','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',223,'Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno').
et_source_item('et_ocs_134_2023',223,'pagina_34').
et_source_location('et_ocs_134_2023',223,pages([34])).
et_specification('et_ocs_134_2023',223,'notebook_supply_and_manufacturer_warranty','documented_item','Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno').
et_provenance('c134_2023_et_00223','et_ocs_134_2023',paragraphs([223])).
et_provenance_page('c134_2023_et_00223','et_ocs_134_2023',pages([34])).
et_clause_scope('c134_2023_et_00223','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00224','ET 15.1.11','15.1.11. Manter sigilo relativamente ao objeto contratado, bem como sobre dados , documentos , especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES , de que venha a ter conhecimento em virtude desta contratação , bem como a respeito da execução e resultados obtidos no Contrato, inclusive após o término do seu prazo de vigência, sendo vedada a divulgação dos referidos resultados a terceiros em geral , e em especial a quaisquer meios de comunicação públicos e privados , e não divulgar ou utilizar quaisquer informações do BNDES junto a terceiros, das quais possa tomar conhecimento durante a execução do Contrato.').
clause_of('c134_2023_et_00224','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',224,'15.1.11. Manter sigilo relativamente ao objeto contratado, bem como sobre dados , documentos , especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES , de que venha a ter conhecimento em virtude desta contratação , bem como a respeito da execução e resultados obtidos no Contrato, inclusive após o término do seu prazo de vigência, sendo vedada a divulgação dos referidos resultados a terceiros em geral , e em especial a quaisquer meios de comunicação públicos e privados , e não divulgar ou utilizar quaisquer informações do BNDES junto a terceiros, das quais possa tomar conhecimento durante a execução do Contrato.').
et_source_item('et_ocs_134_2023',224,'15.1.11').
et_source_location('et_ocs_134_2023',224,pages([34])).
et_specification('et_ocs_134_2023',224,'notebook_supply_and_manufacturer_warranty','documented_item','15.1.11. Manter sigilo relativamente ao objeto contratado, bem como sobre dados , documentos , especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES , de que venha a ter conhecimento em virtude desta contratação , bem como a respeito da execução e resultados obtidos no Contrato, inclusive após o término do seu prazo de vigência, sendo vedada a divulgação dos referidos resultados a terceiros em geral , e em especial a quaisquer meios de comunicação públicos e privados , e não divulgar ou utilizar quaisquer informações do BNDES junto a terceiros, das quais possa tomar conhecimento durante a execução do Contrato.').
et_provenance('c134_2023_et_00224','et_ocs_134_2023',paragraphs([224])).
et_provenance_page('c134_2023_et_00224','et_ocs_134_2023',pages([34])).
et_clause_scope('c134_2023_et_00224','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00225','ET 15.1.12','15.1.12. Notificar prontamente ao BNDES qualquer divulgação ou uso não autorizado de informações que porventura tomar conhecimento, adotando todas as medidas recomendadas pelo BNDES para remediar qualquer divulgação ou uso.').
clause_of('c134_2023_et_00225','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',225,'15.1.12. Notificar prontamente ao BNDES qualquer divulgação ou uso não autorizado de informações que porventura tomar conhecimento, adotando todas as medidas recomendadas pelo BNDES para remediar qualquer divulgação ou uso.').
et_source_item('et_ocs_134_2023',225,'15.1.12').
et_source_location('et_ocs_134_2023',225,pages([34])).
et_specification('et_ocs_134_2023',225,'notebook_supply_and_manufacturer_warranty','documented_item','15.1.12. Notificar prontamente ao BNDES qualquer divulgação ou uso não autorizado de informações que porventura tomar conhecimento, adotando todas as medidas recomendadas pelo BNDES para remediar qualquer divulgação ou uso.').
et_provenance('c134_2023_et_00225','et_ocs_134_2023',paragraphs([225])).
et_provenance_page('c134_2023_et_00225','et_ocs_134_2023',pages([34])).
et_clause_scope('c134_2023_et_00225','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00226','ET 15.1.13','15.1.13. Informar ao BNDES toda e qualquer irregularidade observada no curso da execução contratual. Não usar, copiar, duplicar ou de alguma outra forma reproduzir ou reter todas ou quaisquer informações do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço.').
clause_of('c134_2023_et_00226','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',226,'15.1.13. Informar ao BNDES toda e qualquer irregularidade observada no curso da execução contratual. Não usar, copiar, duplicar ou de alguma outra forma reproduzir ou reter todas ou quaisquer informações do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço.').
et_source_item('et_ocs_134_2023',226,'15.1.13').
et_source_location('et_ocs_134_2023',226,pages([34])).
et_specification('et_ocs_134_2023',226,'notebook_supply_and_manufacturer_warranty','documented_item','15.1.13. Informar ao BNDES toda e qualquer irregularidade observada no curso da execução contratual. Não usar, copiar, duplicar ou de alguma outra forma reproduzir ou reter todas ou quaisquer informações do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço.').
et_provenance('c134_2023_et_00226','et_ocs_134_2023',paragraphs([226])).
et_provenance_page('c134_2023_et_00226','et_ocs_134_2023',pages([34])).
et_clause_scope('c134_2023_et_00226','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00227','ET 15.1.14','15.1.14. Identificar seus funcionários com crachás da empresa e informar os horários em que estes efetuarão serviços no BNDES.').
clause_of('c134_2023_et_00227','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',227,'15.1.14. Identificar seus funcionários com crachás da empresa e informar os horários em que estes efetuarão serviços no BNDES.').
et_source_item('et_ocs_134_2023',227,'15.1.14').
et_source_location('et_ocs_134_2023',227,pages([34])).
et_specification('et_ocs_134_2023',227,'notebook_supply_and_manufacturer_warranty','documented_item','15.1.14. Identificar seus funcionários com crachás da empresa e informar os horários em que estes efetuarão serviços no BNDES.').
et_provenance('c134_2023_et_00227','et_ocs_134_2023',paragraphs([227])).
et_provenance_page('c134_2023_et_00227','et_ocs_134_2023',pages([34])).
et_clause_scope('c134_2023_et_00227','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00228','ET 15.1.15','15.1.15. Garantir que as pessoas com acesso a qualquer parte das informações do BNDES estejam cientes de sua natureza sigilosa e da obrigaçüo relacionada a este fato.').
clause_of('c134_2023_et_00228','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',228,'15.1.15. Garantir que as pessoas com acesso a qualquer parte das informações do BNDES estejam cientes de sua natureza sigilosa e da obrigaçüo relacionada a este fato.').
et_source_item('et_ocs_134_2023',228,'15.1.15').
et_source_location('et_ocs_134_2023',228,pages([34])).
et_specification('et_ocs_134_2023',228,'notebook_supply_and_manufacturer_warranty','documented_item','15.1.15. Garantir que as pessoas com acesso a qualquer parte das informações do BNDES estejam cientes de sua natureza sigilosa e da obrigaçüo relacionada a este fato.').
et_provenance('c134_2023_et_00228','et_ocs_134_2023',paragraphs([228])).
et_provenance_page('c134_2023_et_00228','et_ocs_134_2023',pages([34])).
et_clause_scope('c134_2023_et_00228','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00229','ET 15.1.16','15.1.16. Cumprir e obedecer a Política Corporativa de Segurança da Informação (PCSI) do BNDES, cuja cópia será disponibilizada para a Contratada após a assinatura do Contrato.').
clause_of('c134_2023_et_00229','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',229,'15.1.16. Cumprir e obedecer a Política Corporativa de Segurança da Informação (PCSI) do BNDES, cuja cópia será disponibilizada para a Contratada após a assinatura do Contrato.').
et_source_item('et_ocs_134_2023',229,'15.1.16').
et_source_location('et_ocs_134_2023',229,pages([34])).
et_specification('et_ocs_134_2023',229,'notebook_supply_and_manufacturer_warranty','documented_item','15.1.16. Cumprir e obedecer a Política Corporativa de Segurança da Informação (PCSI) do BNDES, cuja cópia será disponibilizada para a Contratada após a assinatura do Contrato.').
et_provenance('c134_2023_et_00229','et_ocs_134_2023',paragraphs([229])).
et_provenance_page('c134_2023_et_00229','et_ocs_134_2023',pages([34])).
et_clause_scope('c134_2023_et_00229','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00230','ET 15.1.17','15.1.17. Devolver, impreterivelmente, ao término do Contrato, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha lhe fornecido.').
clause_of('c134_2023_et_00230','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',230,'15.1.17. Devolver, impreterivelmente, ao término do Contrato, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha lhe fornecido.').
et_source_item('et_ocs_134_2023',230,'15.1.17').
et_source_location('et_ocs_134_2023',230,pages([34])).
et_specification('et_ocs_134_2023',230,'notebook_supply_and_manufacturer_warranty','documented_item','15.1.17. Devolver, impreterivelmente, ao término do Contrato, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha lhe fornecido.').
et_provenance('c134_2023_et_00230','et_ocs_134_2023',paragraphs([230])).
et_provenance_page('c134_2023_et_00230','et_ocs_134_2023',pages([34])).
et_clause_scope('c134_2023_et_00230','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00231','ET 15.1.18','15.1.18. Devolver ao final do Contrato recursos fornecidos pelo BNDES sob pena de indenização dos danificados ou perdidos.').
clause_of('c134_2023_et_00231','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',231,'15.1.18. Devolver ao final do Contrato recursos fornecidos pelo BNDES sob pena de indenização dos danificados ou perdidos.').
et_source_item('et_ocs_134_2023',231,'15.1.18').
et_source_location('et_ocs_134_2023',231,pages([34])).
et_specification('et_ocs_134_2023',231,'notebook_supply_and_manufacturer_warranty','documented_item','15.1.18. Devolver ao final do Contrato recursos fornecidos pelo BNDES sob pena de indenização dos danificados ou perdidos.').
et_provenance('c134_2023_et_00231','et_ocs_134_2023',paragraphs([231])).
et_provenance_page('c134_2023_et_00231','et_ocs_134_2023',pages([34])).
et_clause_scope('c134_2023_et_00231','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00232','ET 15.1.19','15.1.19. Manter durante a vigência do Contrato todas as condições exigidas na ocasião da contratação , comprovando-as sempre que solicitado pelo BNDES.').
clause_of('c134_2023_et_00232','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',232,'15.1.19. Manter durante a vigência do Contrato todas as condições exigidas na ocasião da contratação , comprovando-as sempre que solicitado pelo BNDES.').
et_source_item('et_ocs_134_2023',232,'15.1.19').
et_source_location('et_ocs_134_2023',232,pages([34])).
et_specification('et_ocs_134_2023',232,'notebook_supply_and_manufacturer_warranty','documented_item','15.1.19. Manter durante a vigência do Contrato todas as condições exigidas na ocasião da contratação , comprovando-as sempre que solicitado pelo BNDES.').
et_provenance('c134_2023_et_00232','et_ocs_134_2023',paragraphs([232])).
et_provenance_page('c134_2023_et_00232','et_ocs_134_2023',pages([34])).
et_clause_scope('c134_2023_et_00232','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00233','ET 15.1.20','15.1.20. Cumprir, durante a execução do Contrato, as leis federais , estaduais e municipais vigentes ou que entrarem em vigor, sendo a única responsável pelas infrações cometidas, convencionando-se, desde já, que o BNDES poderá descontar de qualquer crédito da Contratada a importância correspondente a eventuais pagamentos desta natureza que venha efetuar por imposição legal.').
clause_of('c134_2023_et_00233','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',233,'15.1.20. Cumprir, durante a execução do Contrato, as leis federais , estaduais e municipais vigentes ou que entrarem em vigor, sendo a única responsável pelas infrações cometidas, convencionando-se, desde já, que o BNDES poderá descontar de qualquer crédito da Contratada a importância correspondente a eventuais pagamentos desta natureza que venha efetuar por imposição legal.').
et_source_item('et_ocs_134_2023',233,'15.1.20').
et_source_location('et_ocs_134_2023',233,pages([34])).
et_specification('et_ocs_134_2023',233,'notebook_supply_and_manufacturer_warranty','documented_item','15.1.20. Cumprir, durante a execução do Contrato, as leis federais , estaduais e municipais vigentes ou que entrarem em vigor, sendo a única responsável pelas infrações cometidas, convencionando-se, desde já, que o BNDES poderá descontar de qualquer crédito da Contratada a importância correspondente a eventuais pagamentos desta natureza que venha efetuar por imposição legal.').
et_provenance('c134_2023_et_00233','et_ocs_134_2023',paragraphs([233])).
et_provenance_page('c134_2023_et_00233','et_ocs_134_2023',pages([34])).
et_clause_scope('c134_2023_et_00233','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00234','ET 15.1.21','15.1.21. Impedir a participação, direta ou indireta, de empregado ou dirigente do BNDES e suas subsidiárias na execução do objeto do Contrato.').
clause_of('c134_2023_et_00234','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',234,'15.1.21. Impedir a participação, direta ou indireta, de empregado ou dirigente do BNDES e suas subsidiárias na execução do objeto do Contrato.').
et_source_item('et_ocs_134_2023',234,'15.1.21').
et_source_location('et_ocs_134_2023',234,pages([34])).
et_specification('et_ocs_134_2023',234,'notebook_supply_and_manufacturer_warranty','documented_item','15.1.21. Impedir a participação, direta ou indireta, de empregado ou dirigente do BNDES e suas subsidiárias na execução do objeto do Contrato.').
et_provenance('c134_2023_et_00234','et_ocs_134_2023',paragraphs([234])).
et_provenance_page('c134_2023_et_00234','et_ocs_134_2023',pages([34])).
et_clause_scope('c134_2023_et_00234','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00235','ET 15.1.22','15.1.22. Adotar, sempre que cabível , na execução do Contrato , boas práticas de sustentabilidade ambiental , de otimização de recursos, de redução de desperdícios e de redução da poluição.').
clause_of('c134_2023_et_00235','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',235,'15.1.22. Adotar, sempre que cabível , na execução do Contrato , boas práticas de sustentabilidade ambiental , de otimização de recursos, de redução de desperdícios e de redução da poluição.').
et_source_item('et_ocs_134_2023',235,'15.1.22').
et_source_location('et_ocs_134_2023',235,pages([34])).
et_specification('et_ocs_134_2023',235,'notebook_supply_and_manufacturer_warranty','documented_item','15.1.22. Adotar, sempre que cabível , na execução do Contrato , boas práticas de sustentabilidade ambiental , de otimização de recursos, de redução de desperdícios e de redução da poluição.').
et_provenance('c134_2023_et_00235','et_ocs_134_2023',paragraphs([235])).
et_provenance_page('c134_2023_et_00235','et_ocs_134_2023',pages([34])).
et_clause_scope('c134_2023_et_00235','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00236','ET 15.1.23','15.1.23. Responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos seus profissionais alocados na execução do Contrato, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES.').
clause_of('c134_2023_et_00236','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',236,'15.1.23. Responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos seus profissionais alocados na execução do Contrato, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES.').
et_source_item('et_ocs_134_2023',236,'15.1.23').
et_source_location('et_ocs_134_2023',236,pages([34])).
et_specification('et_ocs_134_2023',236,'notebook_supply_and_manufacturer_warranty','documented_item','15.1.23. Responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos seus profissionais alocados na execução do Contrato, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES.').
et_provenance('c134_2023_et_00236','et_ocs_134_2023',paragraphs([236])).
et_provenance_page('c134_2023_et_00236','et_ocs_134_2023',pages([34])).
et_clause_scope('c134_2023_et_00236','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00237','ET 15.1.23','Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno').
clause_of('c134_2023_et_00237','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',237,'Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno').
et_source_item('et_ocs_134_2023',237,'pagina_35').
et_source_location('et_ocs_134_2023',237,pages([35])).
et_specification('et_ocs_134_2023',237,'notebook_supply_and_manufacturer_warranty','documented_item','Classificação : Documento Controlado - Lei nº 13.303/06 Prazo da restrição : até a data de publicação do Edital •~ BNDES Restrição de acesso : Empregados das empresas do sistema BNDES - uso no ãmbito interno').
et_provenance('c134_2023_et_00237','et_ocs_134_2023',paragraphs([237])).
et_provenance_page('c134_2023_et_00237','et_ocs_134_2023',pages([35])).
et_clause_scope('c134_2023_et_00237','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00238','ET 15.1.24','15.1.24. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços.').
clause_of('c134_2023_et_00238','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',238,'15.1.24. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços.').
et_source_item('et_ocs_134_2023',238,'15.1.24').
et_source_location('et_ocs_134_2023',238,pages([35])).
et_specification('et_ocs_134_2023',238,'notebook_supply_and_manufacturer_warranty','documented_item','15.1.24. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços.').
et_provenance('c134_2023_et_00238','et_ocs_134_2023',paragraphs([238])).
et_provenance_page('c134_2023_et_00238','et_ocs_134_2023',pages([35])).
et_clause_scope('c134_2023_et_00238','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00239','ET 15.1.25','15.1.25. Manter, durante a vigência do Contrato , todas as condições de habilitação exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES.').
clause_of('c134_2023_et_00239','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',239,'15.1.25. Manter, durante a vigência do Contrato , todas as condições de habilitação exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES.').
et_source_item('et_ocs_134_2023',239,'15.1.25').
et_source_location('et_ocs_134_2023',239,pages([35])).
et_specification('et_ocs_134_2023',239,'notebook_supply_and_manufacturer_warranty','documented_item','15.1.25. Manter, durante a vigência do Contrato , todas as condições de habilitação exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES.').
et_provenance('c134_2023_et_00239','et_ocs_134_2023',paragraphs([239])).
et_provenance_page('c134_2023_et_00239','et_ocs_134_2023',pages([35])).
et_clause_scope('c134_2023_et_00239','general').
contract_clause('contrato_ocs_134_2023','c134_2023_et_00240','ET 15.1.26','15.1.26. Apresentar, em até 1O (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei , da alíquota que entender adequada. a) As informações inseridas na Declaração de Informações para Fornecimento - DIF não deverão divergir das constantes do documento fiscal ou equivalente legal.').
clause_of('c134_2023_et_00240','contrato_ocs_134_2023').
et_source_paragraph('et_ocs_134_2023',240,'15.1.26. Apresentar, em até 1O (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei , da alíquota que entender adequada. a) As informações inseridas na Declaração de Informações para Fornecimento - DIF não deverão divergir das constantes do documento fiscal ou equivalente legal.').
et_source_item('et_ocs_134_2023',240,'15.1.26').
et_source_location('et_ocs_134_2023',240,pages([35])).
et_specification('et_ocs_134_2023',240,'notebook_supply_and_manufacturer_warranty','documented_item','15.1.26. Apresentar, em até 1O (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei , da alíquota que entender adequada. a) As informações inseridas na Declaração de Informações para Fornecimento - DIF não deverão divergir das constantes do documento fiscal ou equivalente legal.').
et_provenance('c134_2023_et_00240','et_ocs_134_2023',paragraphs([240])).
et_provenance_page('c134_2023_et_00240','et_ocs_134_2023',pages([35])).
et_clause_scope('c134_2023_et_00240','general').
et_document('et_ocs_134_2023','Contrato_OCS_134_2023.pdf','c47608f320fab4dbf06ff6c1b561163aa99c015a4f21a7c14774fe84924e6dd3').
et_document_for_contract('et_ocs_134_2023','contrato_ocs_134_2023').
et_document_pdf_pages('et_ocs_134_2023',[20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35]).
et_document_link('et_ocs_134_2023','contrato_ocs_134_2023','c134_2023_main_00005').
annex_document_status('contrato_ocs_134_2023',2,'contract_annex_document').
annex_source_unit('doc_ocs_134_2023',2,'page_36',[36],'ANEXO II — PROPOSTA TECNICA 36').
annex_source_unit('doc_ocs_134_2023',2,'page_37',[37],'BANCO NACIONAL DE DESENVOLVIMENTO ECONOMICO E SOCIAL - BNDES PREGAO ELETRONICO N° 4/2023 PID (PROCESSO INTERNO DATEN) = 0335-23 Ilhéus-BA, 19 de abril de 2023').
annex_source_unit('doc_ocs_134_2023',2,'page_38',[38],'DATEN Ao BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES PREGÃO ELETRÔNICO Nº 4/2023 INTRODUÇÃO Segue abaixo a Proposta Comercial da Daten Tecnologia Ltda., pessoa jurídica de direito privado, estabelecida na Rodovia BA 262, KM 3,5, Sentido Uruçuca - Distrito Industrial de Ilhéus, Bairro: Iguape, CEP: 45658-335 - Ilhéus-BA, inscrita no CNPJ sob o nº 04.602.789/0001-01, para o Edital do Pregão Eletrônico acima referido cujo objeto é a Aquisição de computadores portáteis (notebooks), na modalidade Pregão Eletrônico, por menor preço global, e modo de disputa aberto e fechado, com garantia 36 meses on-site, conforme os termos e condições constantes no presente Edital e seus anexos. Na certeza de estar oferecendo a melhor solução, estamos à disposição para prestar maiores esclarecimentos. Página 2 de 10 Matriz Filial Salvador Rod. BA 262 - Km 3,5 - Sentido Uruçuca - Ilhéus Rua Frederico Simões, 125 - 62 andar Distrito Industrial de Ilhéus. Edf. Liz Empresarial, Caminho das Árvores llhéus/ BA - Brasil - CEP: 45658-335 Salvador/ BA- Brasil- CEP: 41.820-774 Tel: +55 73 3222.6200 Tel: +55 71 3616.5500').
annex_source_unit('doc_ocs_134_2023',2,'page_39',[39],'DATEN Ao BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES PREGÃO ELETRÔNICO Nº 4/2023 1. PROPOSTA TÉCNICA COMERCIAL A Daten Tecnologia Ltda., CNPJ/MF n. 0 04.602.789/0001-01, apresenta a presente proposta, em conformidade com o Edital mencionado: VALOR LOTE/ MARCA/ VALOR QUANT UND DESCRIÇÃO RESUMIDA UNITÁRIO ITEM MODEU0 TOTAL (R$) (R$) NOTEBOOK, com garantia de DATEN / 01 498 UN 36 MESES ON-SITE, conforme 3.939,99 1.962.115,02 DCM4A-4 descrição em anexo. VALOR TOTAL DA PROPOSTA: R$ 1.962.115,02 (Um milhão e no''1ecentos e sessenta e dois mil e cento e quinze reais e dois centavos). CONDIÇÕES GERAIS: Validade da proposta: 60 (sessenta) dias, conforme Edital. Prazo de entrega: 45 (quarenta e cinco) dias, conforme Edital. Local de Entrega: Conforme Edital Impostos: Inclusos nos preços, conforme legislação em vigor Condições de Pagamento: 10 (dez) dias, conforme Edital Dados Bancários: Agência: - C/C:- 0 Licitante Daten Tecnologia Ltda., declara ter ciência e aceitar todas as exigências do Edital do Pregão em referência, bem como todas as condições de execução do objeto, propondo sua execução pelo valor global de R$ 3.729.024,00 (Três milhões e setecentos e vinte e nove mil e vinte e quatro reais), observado o valor unitário cotado na planilha acima. Declara, outrossim, que o valor proposto inclui todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhistas, contribuições, transporte, viagens, seguro e insumos), necessários ao cumprimento integral do objeto. Por fim, o Licitante Daten Tecnologia Ltda., informa que a validade da presente proposta é de 60 (sessenta) dias. A) Declaramos que examinamos, conhecemos e nos submetemos a todas as condições contidas no Edital deste pregão, bem como verificamos todas as especificações nele contidas, não havendo qualquer discrepância entre quaisquer informações e/ou documentos que dele fazem parte, e estamos cientes de todas as condições que possam de qualquer forma influir nos custos, assim como de qualquer despesa relativa à realização integral de seu objeto, assumindo total responsabilidade pelas informações, erros ou omissões existentes nesta proposta. Página 3 de 10 Matriz Filial Salvador Rod. BA 262 - Km 3,5 - Sentido Uruçuca - Ilhéus Rua Frederico Simões, 125 - 62 andar Distrito Industrial de Ilhéus. Edf. Liz Empresarial, Caminho das Árvores llhéus/ BA - Brasil - CEP: 45658-335 Salvador/ BA- Brasil- CEP: 41.820-774 Tel: +55 73 3222.6200 Tel: +55 71 3616.5500').
annex_source_unit('doc_ocs_134_2023',2,'page_40',[40],'DATEN B) Declaramos, ainda, que estão incluídos nos preços propostos todas as despesas relacionadas com o objeto da licitação, como impostos, fretes, seguros, taxas, encargos trabalhistas, previdenciários, sociais, fiscais e comerciais, gastos com transportes, prêmios de seguros e outras despesas decorrentes de exigência legal. O Licitante Daten Tecnologia Ltda., declara ter ciência e aceitar todas as exigências do Edital do Pregão em referência, bem como todas as condições de execução do objeto, propondo sua execução pelo valor global de R$ 1.962.115,02 (Um milhão e novecentos e sessenta e dois mil e cento e quinze reais e dois centavos), observado o valor unitário cotado na planilha acima. Declara, outrossim, que o valor proposto inclui todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhistas, contribuições, transporte, viagens, seguro e insumos), necessários ao cumprimento integral do objeto. Por fim, o Licitante Daten Tecnologia Ltda., informa que a validade ida presente proposta é de 60 (sessenta) dias. 2. INFORMAÇÕES DA LICITAr''ITE a) DADOS DA PROPONENTE: Razão Social: Daten Tecnologia Ltda. CNPJ: 04.602.789/0001-01 Inscrição Estadual: 055.890.823 NO Inscrição Municipal: 9303/001-7 Endereço: Rodovia Ilhéus-Uruçuca Rodovia BA 262, KM 3,5, Sentido Uruçuca Bairro: Distrito Industrial de Ilhéus - Iguape Cidade: Ilhéus CEP: 45.658-335 Dados Bancários: Agência:- C/C: - CONTATOS ASSUNTOS E-MAIL TELEFONES Proposta Comercial; Documentos de habilitação; Documentação ascom@daten.com.br; (71) 3616-5513 / Técnica; Disputa de Pregões; analise@daten.com.br; 5520 / 5516 Diligências; e demais assuntos analise l@daten.com.br referentes à fase de disputa. Contratos, Atas de Registro de Preços, Notas de Empenho e licitacao@daten.com. br; (71) 3616-5538 pedidos de compra, entrega de creditos@daten.com. br produtos, pagamentos. Suporte técnico, atendimento à garantia técnica, e abertura de atend imento.governo@daten.com. br 0800-605-2010 chamados Página 4 de 10 Matriz Filial Salvador Rod. BA 262 - Km 3,5 - Sentido Uruçuca - Ilhéus Rua Frederico Simões, 125 - 62 andar Distrito Industrial de Ilhéus. Edf. Liz Empresarial, Caminho das Árvores llhéus/ BA - Brasil - CEP: 45658-335 Salvador/ BA- Brasil- CEP: 41.820-774 Tel: +55 73 3222.6200 Tel: +55 71 3616.5500').
annex_source_unit('doc_ocs_134_2023',2,'page_41',[41],'DATEN OBS.: A DATEN TECNOLOGIA LTDA alerta que NÃO DEVEM SER ENVIADAS MENSAGENS PARA OS ENDEREÇOS DE E-MAIL INFORMADOS NO SICAF E NO CARTÃO DE CNPJ, pois não são e-mails de comunicação com clientes da administração pública. Os e-mails enviados para endereços diferentes dos informados acima correm o risco de não serem lidos e receberem o devido tratamento. b) DADOS DO RESPONSÁVEL LEGAL PARA ASSINATURA DO CONTRATO: Nome: José Pacheco de Oliveira Júnior Cargo/Funçãio: Diretor CPF: RG: Nacionalidade: e) ENDEREÇO PARA CORRESPONDÊNCIA: Licitante: Daten Tecnologia LTDA. Endereço: Rua Frederico Simões, n° 125, Edifício Liz Empresarial, Sala 602, Salvador - BA Bairro: Caminho das Árvores CEP: 41.820-774. 3. ESPECIFICAÇÕES TÉCNICAS DO EQUIPAMENTO ITEM 01: NOTEBOOK MARCA: DATEN MODELO: DCM4A-4 FABRICANTE: DATEN TECNOLOGIA PROCEDÊNCIA: NACIONAL (PPB) GARANTIA: 36 meses on-site Processador Os equipamentos deverão ser fornecidos com processador com desempenho (benchmark) igual ou superior a 7.500, sendo adotado para fins desta comparação o site público da empresa PassMark® Software Pty Ltd, www.cpubenchmark.net, na seção High End CPU Chart, tendo como base a referência " CPU Mark Rating" com a classe " CPU Class" na categoria Notebook; 6.1.1. Deverá suportar a execução de instruções em 64bits e 32bits; 6.1.2. Deverá suportar recursos de virtualização assistida por hardware, incluindo AMD-V ou Intel VTx; 6.1.3. Deverá possuir Thermal Design Power (TDP) de no máximo 28 W; 6.1.4. A construção do processador deverá considerar a Litografia de no máximo 14nm (quatorze nanômetros); 6.1.5. A geração do processador deverá ser no mínimo a penúltima geração lançada pelo fabricante do processador. BIOS 6.2.1. Segurança e Atualizações 6.2.1.1. BIOS português ou inglês, em conformidade com a especificação UEFI (http://www.uefi.org). O fabricante do BIOS deverá ser membro da Unified Extensible Firmware Interface (UEFI - http://www.uefi.org/members). 6.2.1.2. Implementação em "flash memory", em inglês ou português, atualizável diretamente pelo microcomputador, sem requerer troca de chip, com senhas separadas para acesso do usuário comum e do administrador do equipamento, e, suportando o registro de número de série do equipamento, podendo estes números, ser lidos, remotamente via comandos DMI 2.0 ou superior. 6.2.1.3. Proteção contra alterações não autorizadas no BIOS para mitigação do risco de contaminação por vírus de BIOS. 6.2.1.4. O BIOS deverá ser fornecida com todas as atualizações mais recentes já aplicadas. 6.2.1.5. As atualizações do BIOS, quando necessárias, devem ser disponibilizadas no website do fabricante. Página 5 de 10 Matriz Filial Salvador Rod. BA 262 - Km 3,5 - Sentido Uruçuca - Ilhéus Rua Frederico Simões, 125 - 62 andar Distrito Industrial de Ilhéus. Edf. Liz Empresarial, Caminho das Árvores llhéus/ BA - Brasil - CEP: 45658-335 Salvador/ BA- Brasil- CEP: 41.820-774 Tel: +55 73 3222.6200 Tel: +55 71 3616.5500').
annex_source_unit('doc_ocs_134_2023',2,'page_42',[42],'DATEN 6.2.1.6. Deve permitir que as atualizações de BIOS possam ser distribuídas e aplicadas remotamente, de maneira não assistida, através de políticas de grupo ( Group Policies Objects) do Windows. Caso contrário, a Contratada deverá fornecer software que permita a atualização de firmware/versão do BIIOS de forma remota (via rede) e não assistida para um único ou um conjunto específico de equipamentos. 6.2.2. Configuração 6.2.2.1. O BIOS deverá permitir a configuração da sequência de boot, de modo que seja possível iniciar o desktop a partir da placa de rede e de alguma porta USB. 6.2.3. Capacidade de Gerenciamento do Hardware 6.2.3.1. Dispõe de ferramenta de diagnóstico de saúde do hardware para, no mínimo, processo de boot, módulos de memória RAM e dispositivo de armazenamento (SSD), com execução de testes independente do estado/versão sistema operacional. O acompanhamento da execução dos testes deve ser el<ibido através de interface gráfica para devido acompanhamento do usuário. 6.2.3.2. O BIOS deverá ser compatível com os modos de economia de energiê1 do sistema operacional Microsoft Windows 10, otimizando o consumo de energia de dispositivos como placa principal, disco rígido e monitor de vídeo. Deverá também permitir o desligamento automático do disco rígido e do monitor de vídeo após determinado tempo, e seu religamento pelo usuário através de movimento no dispositivo apontador (mouse) ou no teclado; 6.2.3.3. Deverá possuir recursos de controle de permissão através de senhas, uma para inicializar os notebooks e outra para acesso a alterações das configurações do BIOS. Memória 6.3.1. Capacidade 6.3.1.1. A memória RAM física instalada deverá ser de, no mínimo, 16 (dezessieis) GB. 6.3.2. Tecnologia 6.3.3. A memória deverá ser do tipo DDR-4, com frequência de no mínimo 2.400 MHz. Armazenamento interno 6.4.1. Unidade M.2 com interface PCie NVMe (Non-Volatile Memory Express) e capacidade mínima de 256 GB (duzentos e cinquenta e seis gigabytes) em estado sólido (SSD); 6.4.2. Desempenho mínimo: velocidade de leitura sequencial de 1500MB/s e velocidade de gravação sequencial de 800MB/s; 6.4.3. Tempo médio entre falhas (MTBF) mínimo de: 1 (um) milhão de horas; Interfaces de rede e conectividade 6.5.1. Rede cabeada (LAN) 6.5.1.1. A interface de rede cabeada deve ser compatível com redes Gigabit Ethernet (1000 Mb/s), no padrão l000BASE-T, com conectores RJ-45 e com capacidade de autonegociação e auto-sense. Será aceito adaptador RJ45 para porta miniRJ45, desde que mantenha as funcionalidades exigidas para a interface. 6.5.1.2. Deve suportar tráfego multicast à taxa mínima de lOMb/s 6.5.2. Rede sem fio (WLAN) O notebook deverá possuir dispositivo wirele5s integrado dual band (2, 4GHz e 5GHz}, com suporte aos padrões IEEE 802.11 n/ac/ax. 6.5.3. Bluetooth 6.5.3.1. O notebookdeverá possuir interface Bluetooth integrada, na versão 4.0 (BLE) ou superior. 6.5.4. Portas USB 6.5.4.1. O notebookdeverá possuir pelo menos 3 (três) portas USB, sendo ao menos: 6.5.4.2. 1 (um) conector USB tipo C capaz de transferir dados, vídeo e carregar o equipamento através da conexão de uma dock station. 6.5.4.3. 1 (uma) porta Tipo A versão 3.1 ou superior. 6.5.4.4. 1 (uma) porta Tipo A versão 2.0 ou superior. 6.5.5. Conectores de vídeo 6.5.5.1. O notebookdeverá possuir uma porta HDMI para conexão a monitor externo. Monitor 6.6.1. Tamanho 6.6.1.1. Mínimo de 12,5" (doze polegadas e meia) e máximo de 14,5" (catorze polegadas e meia). 6.6.2. Resolução do monitor 6.6.2.1. Resolução mínima de 1920x1080 (Full HD). 6.6.2.2. Taxa de atualizaçifo mínima de 60 Hz. Interface de vídeo 6.7.1. Placa de vídeo 6.7.1.1. Serão aceitos notebooks com placa de vídeo dedicada, integrada 21 placa mãe ou cujo processador principal tenha processador gráfico integrado. Página 6 de 10 Matriz Filial Salvador Rod. BA 262 - Km 3,5 - Sentido Uruçuca - Ilhéus Rua Frederico Simões, 125 - 62 andar Distrito Industrial de Ilhéus. Edf. Liz Empresarial, Caminho das Árvores llhéus/ BA - Brasil - CEP: 45658-335 Salvador/ BA- Brasil- CEP: 41.820-774 Tel: +55 73 3222.6200 Tel: +55 71 3616.5500').
annex_source_unit('doc_ocs_134_2023',2,'page_43',[43],'DATEN 6.7.2. Resolução da placa de vídeo 6.7.2.1. A interface de vídeo deverá ser capaz de fornecer para um monitor externo (HDMI) resolução mínima de 1920x1080 com qualidade de cor de 32 bpp (trinta e dois bits por pixel), e taxa de atualização de, pelo menos, 60 Hz. 6.7.3. Memória da placa de vídeo 6.7.3.1. A interface de vídeo deverá ser capaz de utilizar sob demanda, no mínimo, 1GB (um gigabyte) de memória, podendo ser utilizada a memória principal através de alocação dinâmica. Multimídia 6.8.1. Entrada e saída de Áudio 6.8.1.1. O notebookdeverá possuir entrada para microfone e saída para fone de ouvido em um conector P2 do tipo "combd''. 6.8.2. Alto-falantes e microfone 6.8.2.1. O notebookdeverá possuir alto-falantes estéreo e microfone embutido. 6.8.3. Controladora de som 6.8.3.1. O notebook deverá possuir controladora de áudio estéreo de alta definição (High Definition) com taxa mínima de 16 (dezesseis) bits. 6.8.4. Câmera de vídeo 6.8.4.1. O notebook deverá possuir câmera de vídeo integrada ( web cam) com resolução mínima de 720p. Componentes de entrada e saída 6.9.1. Teclado 6.9.1.1. O teclado deverá ser do tipo QWERTY, padrão ABNT-2 . 6.9.1.2. A impressão sobre as teclas deverá ser do tipo permanente, não podendo apresentar desgaste por abrasão ou uso prolongado. 6.9.1.3. O teclado deverá possuir sistema de proteção contra derramamento de líquidos. 6.9.2. Mouse integrado 6.9.2.1. O notebook deverá possuir um mouse integrado do tipo touchpad, com resolução mínima de 290 dpi (duzentos e noventa dots per inch) na horizontal e 290 (duzentos e noventa dbts per inch) dpi na vertical. Segurança 6.10.1. Chip TPM 6.10.2. Deverá possuir chip de segurança Trusted Platform Module (TPM) soldado à placa mãe configurável no BIOS. O chip TPM fornecido deve ser no mínimo da versão 2.0. Devem ser fornecidos todos os drivers necessários à utilização do chip TPM. Não serão aceitos equipamentos com TPM implementados por firmware (fTPM). 6.10.3. Leitor biométrico 6.10.3.1. O notebookdeverá possuir um leitor de impressão digital integrado para autenticação do usuário. 6.10.4. Tranca física 6.10.4.1. O notebookdeverá possuir um orifício para conexão com tranca física do tipo Kensington ou similar. Alimentação 6.11.1. Adaptador de força 6.11.1.1. Adaptador de força AC 100-240V full range, 50/60 Hz universal, com plugue de dois ou três pinos compatível com o padrão de tomadas (NBR 14136). 6.11.2. Bateria 6.11.2.1. Bateria padrão, de íon de lítio (Lithium ion), ou superior, resistente ao "efeito memória", capaz de fornecer, pelo menos, 38 Wh (trinta e oito watt-hora), com suporte à tecnologia de carregamento rápido (carregar 80% da bateria em até 1 hora). Peso 6.12.1. Equipado com a bateria especificada no item 6.11.2, o notebookdeverá apresentar peso máximo de 2 kg (dois quilogramas). 6.13.1. O notebook deve ter apresentação sóbria, destinada ao uso corporativo. Não serão aceitos efeitos de iluminação ou transparências (janelas). A paleta de cores admitida é: tons de cinza, prata ou preto. Detalhes serão admitidos, desde que discretos, sem descaracterizar a paleta predominante. Acessórios 6.14.1. Maleta para transporte 6.14.1.1. Para cada notebook deverá ser entregue uma maleta, pasta ou mochila própria e desenvolvida especificamente para seu transporte, com compartimentos, estofada e de cor preta, cinza ou azul. A maleta, pasta ou mochila deve possuir dimensões compatíveis com o notebook ofertado. 6.14.2. Teclado e mouseexternos Página 7 de 10 Matriz Filial Salvador Rod. BA 262 - Km 3,5 - Sentido Uruçuca - Ilhéus Rua Frederico Simões, 125 - 62 andar Distrito Industrial de Ilhéus. Edf. Liz Empresarial, Caminho das Árvores llhéus/ BA - Brasil - CEP: 45658-335 Salvador/ BA- Brasil- CEP: 41.820-774 Tel: +55 73 3222.6200 Tel: +55 71 3616.5500').
annex_source_unit('doc_ocs_134_2023',2,'page_44',[44],'DATEN 6.14.2.1. Cada notebookdeverá vir acompanhado de um kit composto por teclado e mouse sem fio (wireless) conectáveis ao notebook através de um único dongle USB. 6.14.2.2. O mouse deve ser do tipo óptico, de três botões e rolete ( wheel buttion) ou equivalente, com resolução mínima de 800 dpi (oitocentos dots per inch). 6.14.2.3. O teclado deve ser do tipo QWERTY, padrão ABNT-2 com impressão sobre as teclas do tipo permanente, não podendo apresentar desgaste por abrasão ou uso prolongado. 6.14.3. Tranca física 6.14.3.1. Para cada notebook deverá ser entregue uma tranca física, fornecida pelo mesmo fabricante do notebook ou homologada por este fabricante, com cabo de aço reforçado de, pelo menos, um metro e meio de comprimento. 6.14.3.2. As trancas podem ser do tipo por segredo ou por chave, sendo que a chave ou segredo de uma tranca não deve ser capaz de abrir as demais trancas. Certificações e declarações 6.15.1. Segurança física e elétrica para o usuário e instalações 6.15.1.1. Os equipamentos a serem entregues ao BNDES devem estar conformes com o requisito de " segurança para o usuário e instalações". Os licitantes deverão apresentar, em sua proposta, certificado que ateste esta exigência. O certificado deve ser emitido por instituição pública ou privada acreditada pelo Instituto Nacional de Metrologia, Normalização e Qualidade Industrial - INMETRO. Alternativamente, também serão aceitos certificados de atendimento a normas internacionais equivalentes, como a IEC-60950 ou a UL-60950. 6.15.1.2. O equipamento deve estar em conformidade com o padrão MIL-STD-810G nas seguintes categorias: 501.5 - Alta Temperatura; 514.6 - Vibração; 516.6 - Impacto. 6.15.2. Responsabilidade ambiental 6.15.2.1. Os equipamentos deverão ser produzidos levando-se em conta critélrios ambientais e seus respectivos impactos no seu uso e descarte. Para comprovação desses requisitos, os licitantes deverão apresentar, em sua proposta, uma das seguintes certificações: EPEAT Bronze, Silver ou Gold: comprovável através do website da EPEAT - Ferramenta de avaliação ambiental para produtos eletrônicos (www.epeat.net), registrado no Brasil, ou RoHS: declaração por escrito de que os equipamentos estão conformes com a diiretiva RoHS (Restriction of Certain Hazardous Substances) de restrição de certas substâncias nocivas ao meio ambiente. Rótulo Ecológico para Computadores emitido pela ABNT. A comprovação do disposto no subitem 6.15.2.1 poderá também ser feita mediante apresentação de certificação emitida por instituição pública oficial, instituição acreditada, pela apresentação do relatório de conformidade ou por 1qualquer outro meio de prova que ateste que o bem fornecido cumpre com as exigências. Software Básico, Sistemas e Aplicativos 6.16.1. Os equipamentos deverão estar devidamente licenciados junto à Microsoft para utilização do sistema operacional Microsoft Windows 11 Professional 64bits, no idioma português br,asileiro; 6.16.2. Devem ser fornecidas pela CONTRATADA as mídias de instalação bem como as licenças de uso originais da Microsoft, podendo ser ofertada a opção de download da imagem de instalação do site do fabricante. 6.16.3. As licenças fornecidas deverão permitir a utilização e a distribuição do sistema operacional para todos os equipamentos fornecidos por meio da utilização de uma instalação matriz (imagem) sem requerer no processo qualquer intervenção manual para digitação de seriais ou outros códigos para :sua ativação. 6.16.4. Deverão ser disponibilizados drivers compatíveis com o sistema operacional Microsoft Windows 11 Professional 64bits para os componentes do microcomputador; os drivers deverão ser disponibilizados em mídia USB e/ou a partir de sítio na internet; 6.16.5. O BNDES admitirá que o próprio equipamento possua um programa específico que possibilite a obtenção de cópias de segurança dos discos de instalação do software do sistema operacional, bem como dos dispositivos instalados. TABELA IDENTIFICAÇÃO DOS COMPONENTES COMPONENTE MARCA MODELO PROCESSADOR AMD IRYZEN 3 5300U MEMORIA DATEN 16GB DDR4 2400MHz WIRELESS INTEL AX200 TECLADO E MOUSE SEM FIO DATEN 3100 (DKW0l + DMW0l) SISTEMA OPERACIONAL MICROSOFT WINDOWS 11 PROFESSIONAL Página 8 de 10 Matriz Filial Salvador Rod. BA 262 - Km 3,5 - Sentido Uruçuca - Ilhéus Rua Frederico Simões, 125 - 62 andar Distrito Industrial de Ilhéus. Edf. Liz Empresarial, Caminho das Árvores llhéus/ BA - Brasil - CEP: 45658-335 Salvador/ BA- Brasil- CEP: 41.820-774 Tel: +55 73 3222.6200 Tel: +55 71 3616.5500').
annex_source_unit('doc_ocs_134_2023',2,'page_45',[45],'DATEN 4. DECLARAÇÃO COMPLEMENTAR DO IFABRICANTE A Daten Tecnologia Ltda., inscrita no CNPJ 04.602. 789/0001-01, na qualidade de fabricante dos equipamentos, marca Daten, declara expressamente que: ► A garantia ofertada é de 36 meses on-site, para todos os equipamentos, incluídos os acessórios e componentes, com reposição de peças, mão de obra e atendimento, conforme Edital. ► A Daten disponibiliza atendimento técnico para abertura de chamados durante o período de garantia dos equipamentos ofertados no site http://www.daten.com.br/abertura-chamado.php, e-mail: atendimento.governo@daten.com.br ou DDG 0800 605 2010. ► A relação completa de assistências técnicas autorizadas pode ser conferida no site http://www.daten.com.br/assistencia-autorizada.php. ► Os serviços de atendimento técnico são de responsabilidade da Daten Tecnologia e serão prestados atendendo todos os prazos e condições estabelecidos no edital e seus anexos. ► Atende os Requisitos de Sustentabilidade, adotando práticas de sustentabilidade ambiental na execução do objeto, quando couber, conforme disposto na Instrução Normativa STI n° 01/2010, de 19 de janeiro de 2010, do Ministério do Planejamento e Gestão, conforme a seguir: o Os bens são constituídos, no todo ou em parte, por material reciclado, atóxico, biodegradável, conforme ABNT NBR 15448-1 e 1S448-2; o Observa os requisitos ambientais para a certificação do produto junto ao Instituto Nacional de Metrologia, Normalização e Qualidade Industrial - Inmetro ou instituição congênere, como produtos sustentáveis ou de menor impacto ambiental em relação aos seus similares; o Os bens não possuem substâncias perigosas em concentração acima da recomendada na diretiva RoHS (Restriction of Cert ain Hazardous Substances), tais como mercúrio (Hg), chumbo (Pb), cromo hexavalente (Cr(VI)), cádmio (Cd), bifenilpolibromados (PBBs), éteres difenil-polibromados (PBDEs), sendo seus equipamentos projetados e fabricados de acordo com a diretiva européia 2002/95/EC e do conselho sobre restrição de uso de certos tipos de substância perigosas em equipamento elétrico e eletrônico (diretiva RoHS); Página 9 de 10 Matriz Filial Salvador Rod. BA 262 - Km 3,5 - Sentido Uruçuca - Ilhéus Rua Frederico Simões, 125 - 62 andar Distrito Industrial de Ilhéus. Edf. Liz Empresarial, Caminho das Árvores llhéus/ BA - Brasil - CEP: 45658-335 Salvador/ BA- Brasil- CEP: 41.820-774 Tel: +55 73 3222.6200 Tel: +55 71 3616.5500').
annex_source_unit('doc_ocs_134_2023',2,'page_46',[46],'DATEN o Possui processo que implementa a sistemática de !logística reversa, nos termos da Lei 12.305, de 02 de agosto de 2010, Política Nacional de Resíduos Sólidos; o Adota práticas relacionadas ao uso eficiente de energia elétrica; ► Adota posturas, comportamentos e ações que promovem o bem-estar de seus públicos interno e externo, de forma a atestar sua boa prática empresarial ► Os equipamentos de marca DATEN são compatíveis com os sistemas operacionais Windows 10 e 11 e distribuições Linux, versões Red Hat, Ubuntu, Debian, Daten, entre outras (consulte o setor técnico do fabricante). ► Os equipamentos ofertados, bem como os dispositivos que o compõem, são novos, de primeiro uso e estão em fase normal de fabricação. ► Os equipamentos da marca Daten, foram projetados e fabricados de acordo com a diretiva européia 2002/95/EC e do conselho sobre restrição de uso de certos tipos de substância perigosas em equipamento elétrico e eletrônico (diretiva RoHS) bem como com os valores máximos de concentração estabelecidos pelo Comitê de Adaptação Técnica Européia (TAC), conforme mostrado a seguir: Substância Concentração Máxima Propost,a Concentração Atual Chumbo (Pb) 0,1% < 0,1% Mercúrio (Hg) 0,1% < 0,1% Cádmio (Cd) 0,01% < 0,01% Cromo hexavalente (Crcv1J) 0,1% < 0,1% Bifenilos polibromados (PBBs) 0,1% < 0,1 % Eteres difenil-polibromados (PBDEs) 0,1% < 0,1 % Ilhéus-BA, 19 de abril de 2023 1ro4.so2.1a910001 -017 ALANDY Assinado deforma dig ita l por ALANDY BARRETO BARRETO DATEN TECNOLOGIA LTOA CO NCEICAO- (QN(El(AQ:I ■ Dados: 2023.04.19 16:56:17 -03''00'' Rodovia llhéus-Uruçuca, Km 3,5, s/nº - Galpão Distrito Industrial de Ilhéus - CEP 45 .658-335 Alandy Barreto Conceição RG n° IL ILHÉUS-BAH IA _J CPF n° Supervisor Comercial Governo Página 10 de 10 Matriz Filial Salvador Rod. BA 262 - Km 3,5 - Sentido Uruçuca - Ilhéus Rua Frederico Simões, 125 - 62 andar Distrito Industrial de Ilhéus. Edf. Liz Empresarial, Caminho das Árvores llhéus/ BA - Brasil - CEP: 45658-335 Salvador/ BA- Brasil - CEP: 41.820-774 Tel: +55 73 3222.6200 Tel: +55 71 3616.5500').
annex_document_status('contrato_ocs_134_2023',3,'contract_annex_document').
annex_source_unit('doc_ocs_134_2023',3,'page_47',[47],'Classificação: Documento Controlado (Lei n'' 13.303/2016) ~ BNDES Prazo da Restrição : Até a data de publicação do edital Restrição de Acesso: Empresas do Sistema BND ES (uso no âmbito interno) e Órgãos de Controle Unidade Gestora : ATI/DESET ANEXO Ili - MATRIZ DE RISCOS Categoria do Descrição Consequência Medidas Alocação do Risco Mitigadoras Risco Atraso na execução Aumento do custo Diligência do Contratado do objeto contratual do produto e/ou do Contratado na por culpa do serviço. execução Contratado. contratual. Fatos retardadores ou Aumento do custo Planejamento Contratado impeditivos da do produto e/ou do empresarial. execução do Contrato serviço. próprios do risco ordinário da atividade empresarial ou da execução. Risco Atinente Ao Tempo da Fatos retardadores ou Aumento do custo Revisão de BNDES Execução impeditivos da do produto e/ou do preço. execução do Contrato serviço. que não estejam na sua álea ordinária, tais como fatos do príncipe , caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço do Contratado. Alteração de Aumento ou Planejamento Contratado enquadramento diminuição do lucro tributário. tributário, em razão do do Contratado. resultado ou de mudança da atividade empresarial , bem como por erro do Contratado na Risco da avaliação da hipótese Atividade de incidência Empresarial tributária. Variação da taxa de Aumento ou !Instrumentos Contratado câmbio. diminuição do fi nanceiros de custo do produto proteção e/ou do serviço. cambial (hedge). 47').
annex_source_unit('doc_ocs_134_2023',3,'page_48',[48],'Classificação: Documento Controlado (Lei n'' 13.303/2016) ~ BNDES Prazo da Restrição : Até a data de publicação do edital Restrição de Acesso: Empresas do Sistema BND ES (uso no âmbito interno) e Órgãos de Controle Unidade Gestora : ATI/DESET Elevação dos custos Aumento do custo Planejamento Contratado operacionais para o do produto e/ou do empresarial. desenvolvimento da serviço. atividade empresarial em geral e para a execução do objeto em particular, tais como aumento de preços de insumos , prestadores de serviço e mão de obra. Responsabilização do Débito ou crédito Ressarcimento, Contratado BNDES por tributário ou fiscal pelo recolhimento indevido (não tributário). Contratado, em valor menor ou ou retenção de Risco maior que o pagamento e Tributário necessário, ou ainda compensação e Fiscal (não de ausência de com valores a tributário) recolhimento , quando este devidos, devido, sem que haja da quantia culpa do BNDES. despendida pelo BNDES. 48').
annex_document_status('contrato_ocs_134_2023',6,'named_term_signature_not_confirmed').
annex_source_unit('doc_ocs_134_2023',6,'page_49',[49],'Classificação: Documento Control ado (conforme OS PRESI N'' 01 /2015- BNDES) á1 BNDES Prazo da Restrição : até a data da disponibilização do Aviso de Licitação para publicação Restrição de Acesso: Empresas do Sistema BNDES - Uso no Âmbito Interno Unidade Gestora: AJ1 /JULIC/GLIC3 ANEXO VI - MINUTA DE TERMO DE CONFIDENCIALIDADE DA TEN TECNOLOGIA LTDA., por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES - Contrato OCS nº 134/2023, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; 50').
annex_source_unit('doc_ocs_134_2023',6,'page_50',[50],'Classificação: Documento Control ado (conforme OS PRESI N'' 01 /2015- BNDES) á1 BNDES Prazo da Restrição : até a data da disponibilização do Aviso de Licitação para publicação Restrição de Acesso: Empresas do Sistema BNDES - Uso no Âmbito Interno Unidade Gestora: AJ1 /JULIC/GLIC3 II. Documentos relativos a estratégias econômicas, financeiras , de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Dados pessoais, especialmente de pessoa natural, independentemente do objeto do contrato envolver ou não o processamento de tais dados nos termos da Lei Geral de Proteção de Dados ; VI. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 134/2023. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 134/2023, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 134/2023, para imediata devolução às EMPRESAS DO SISTEMA BNDES , todo e qualquer material de propriedade 51').
annex_source_unit('doc_ocs_134_2023',6,'page_51',[51],'Classificação: Documento Controlado (conforme OS PRESI N'' 01 /2015- BNDES) á1 BNDES Prazo da Restrição : até a data da disponibilização do Aviso de Licitação para publicação Restrição de Acesso : Empresas do Sistema BNDES - Uso no Âmbito Interno Unidade Gestora: AJ 1/JULIC/GLIC3 deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 134/2023, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras . 52').
annex_source_unit('doc_ocs_134_2023',6,'page_52',[52],'Classificação: Documento Controlado (conforme OS PRESI N'' 01 /2015- BNDES) á1 BNDES Prazo da Restrição : até a data da disponibilização do Aviso de Licitação para publicação Restrição de Acesso: Empresas do Sistema BNDES - Uso no Âmbito Interno Unidade Gestora: AJ1 /JULIC/GLIC3 CLÁUSULA OITAVA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 134/2023. DE ACORDO, RESPONSÁVEL 53').
annex_document_status('contrato_ocs_134_2023',5,'template_only').
annex_source_unit('doc_ocs_134_2023',5,'page_53',[53],'á1 BNDES Classificação: Documento Ostensivo Unidade Gestora: AIC/DEROC ANEXO V - TERMO DE CONFIDENCIALIDADE PAR.A PROFISSIONAIS (identificação -Nome e CPF) doravante designado simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação ele serviços às EMPRESAS DO SISTEMA BNDES - Contrato OCS nº 134/2023, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e elevem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados elas EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário elo Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser ele conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO SISTEMA BNDES; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, ele marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; 53').
annex_source_unit('doc_ocs_134_2023',5,'page_54',[54],'á1 BNDES Classificação: Documento Ostensivo Unidade Gestora : AIC/DEROC III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Dados pessoais, especialmente de pessoa natural identificada ou identificável; VI. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 134/2023. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 134/2023, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 134/2023, para imediata devolução às EMPRESAS DO SISTEMA BNDES , todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. 54').
annex_source_unit('doc_ocs_134_2023',5,'page_55',[55],'á1 BNDES Classificação: Documento Osten sivo Unidade Gestora : AIC/DEROC Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº 134/2023, e abrangem as informações presentes e futuras . DE ACORDO, Rio de Janeiro, __ de _ _ _ _ _ _ _ _ _ _ de 2023 . RESPONSAVEL 55').
document_unit_parent('c134_2023_norm_0001','c134_2023_main_00005').
contract_provenance('c134_2023_norm_0001','doc_ocs_134_2023',paragraphs([5])).
contract_provenance_page('c134_2023_norm_0001','doc_ocs_134_2023',pages([1])).
contract_clause('contrato_ocs_134_2023','c134_2023_norm_0001','CLÁUSULA PRIMEIRA - OBJETO','O presente Contrato tem por objeto o fornecimento de computadores portáteis (notebooks), conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 004/2023 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e li deste Contrato.').
clause_of('c134_2023_norm_0001','contrato_ocs_134_2023').
contract_legal_relation('c134_2023_norm_0001','duty_to_act','c134_2023_provider','perform_contracted_service','none','general').
contract_action_target('c134_2023_norm_0001','perform_contracted_service','notebook_supply_and_manufacturer_warranty').
action_type('perform_contracted_service').
action_label('perform_contracted_service','perform contracted service').
instance_of('c134_2023_lm_0001','duty_to_act').
instance_of('c134_2023_lm_0001','hsp_burden_or_lack').
legal_moment_source('c134_2023_lm_0001','c134_2023_norm_0001').
legal_moment_bearer('c134_2023_lm_0001','c134_2023_provider').
legal_moment_action('c134_2023_lm_0001','perform_contracted_service').
legal_moment_condition('c134_2023_lm_0001','none').
legal_moment_part_of_agreement('c134_2023_lm_0001','contrato_ocs_134_2023').
legal_relation_instance('c134_2023_norm_0001','duty_to_act','c134_2023_provider','perform_contracted_service').
document_unit_parent('c134_2023_norm_0002','c134_2023_main_00128').
contract_provenance('c134_2023_norm_0002','doc_ocs_134_2023',paragraphs([128])).
contract_provenance_page('c134_2023_norm_0002','doc_ocs_134_2023',pages([14])).
contract_clause('contrato_ocs_134_2023','c134_2023_norm_0002','CLÁUSULA DÉCIMA QUINTA - OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES: 1. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato ; li. designar, como Gestor do Contrato, Flávia Tacques do Rego Monteiro, que atualmente exerce a função de Gerente da ATI/DESET/GEAT, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas; Ili. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, quem estiver substituindo na função de gerente;').
clause_of('c134_2023_norm_0002','contrato_ocs_134_2023').
contract_legal_relation('c134_2023_norm_0002','right_to_action','c134_2023_customer','audit_contract_execution','none','general').
contract_action_target('c134_2023_norm_0002','audit_contract_execution','contract_execution').
action_type('audit_contract_execution').
action_label('audit_contract_execution','audit contract execution').
instance_of('c134_2023_lm_0002','right_to_action').
instance_of('c134_2023_lm_0002','sc_entitlement').
legal_moment_source('c134_2023_lm_0002','c134_2023_norm_0002').
legal_moment_bearer('c134_2023_lm_0002','c134_2023_customer').
legal_moment_action('c134_2023_lm_0002','audit_contract_execution').
legal_moment_condition('c134_2023_lm_0002','none').
legal_moment_part_of_agreement('c134_2023_lm_0002','contrato_ocs_134_2023').
legal_relation_instance('c134_2023_norm_0002','right_to_action','c134_2023_customer','audit_contract_execution').
document_unit_parent('c134_2023_norm_0003','c134_2023_main_00100').
contract_provenance('c134_2023_norm_0003','doc_ocs_134_2023',paragraphs([100])).
contract_provenance_page('c134_2023_norm_0003','doc_ocs_134_2023',pages([11])).
contract_clause('contrato_ocs_134_2023','c134_2023_norm_0003','CLÁUSULA DÉCIMA TERCEIRA - SIGILO DAS INFORMAÇÔES','Caso o CONTRATADO venha a ter acesso a dados, materiais, documentos e informações de natureza sigilosa, direta ou indiretamente, em decorrência da execução do objeto contratual, deverá manter o sigilo dos mesmos, bem como orientar os profissionais envolvidos a cumprir esta obrigação, respeitando-se as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES.').
clause_of('c134_2023_norm_0003','contrato_ocs_134_2023').
contract_legal_relation('c134_2023_norm_0003','duty_to_act','c134_2023_provider','maintain_confidentiality_of_customer_information','if_access_to_confidential_information','general').
contract_action_target('c134_2023_norm_0003','maintain_confidentiality_of_customer_information','customer_confidential_information').
action_type('maintain_confidentiality_of_customer_information').
action_label('maintain_confidentiality_of_customer_information','maintain confidentiality of customer information').
instance_of('c134_2023_lm_0003','duty_to_act').
instance_of('c134_2023_lm_0003','hsp_burden_or_lack').
legal_moment_source('c134_2023_lm_0003','c134_2023_norm_0003').
legal_moment_bearer('c134_2023_lm_0003','c134_2023_provider').
legal_moment_action('c134_2023_lm_0003','maintain_confidentiality_of_customer_information').
legal_moment_condition('c134_2023_lm_0003','if_access_to_confidential_information').
legal_moment_part_of_agreement('c134_2023_lm_0003','contrato_ocs_134_2023').
document_unit_parent('c134_2023_norm_0004','c134_2023_main_00005').
contract_provenance('c134_2023_norm_0004','doc_ocs_134_2023',paragraphs([5])).
contract_provenance_page('c134_2023_norm_0004','doc_ocs_134_2023',pages([1])).
contract_clause('contrato_ocs_134_2023','c134_2023_norm_0004','CLÁUSULA PRIMEIRA - OBJETO','O presente Contrato tem por objeto o fornecimento de computadores portáteis (notebooks), conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 004/2023 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e li deste Contrato.').
clause_of('c134_2023_norm_0004','contrato_ocs_134_2023').
contract_legal_relation('c134_2023_norm_0004','duty_to_act','c134_2023_provider','supply_it_equipment','none','general').
contract_action_target('c134_2023_norm_0004','supply_it_equipment','customer_it_equipment').
action_type('supply_it_equipment').
action_label('supply_it_equipment','supply it equipment').
instance_of('c134_2023_lm_0004','duty_to_act').
instance_of('c134_2023_lm_0004','hsp_burden_or_lack').
legal_moment_source('c134_2023_lm_0004','c134_2023_norm_0004').
legal_moment_bearer('c134_2023_lm_0004','c134_2023_provider').
legal_moment_action('c134_2023_lm_0004','supply_it_equipment').
legal_moment_condition('c134_2023_lm_0004','none').
legal_moment_part_of_agreement('c134_2023_lm_0004','contrato_ocs_134_2023').
legal_relation_instance('c134_2023_norm_0004','duty_to_act','c134_2023_provider','supply_it_equipment').
document_unit_parent('c134_2023_norm_0005','c134_2023_et_00152').
et_provenance('c134_2023_norm_0005','et_ocs_134_2023',paragraphs([152])).
et_provenance_page('c134_2023_norm_0005','et_ocs_134_2023',pages([28])).
et_clause_scope('c134_2023_norm_0005','general').
contract_clause('contrato_ocs_134_2023','c134_2023_norm_0005','ET 7.1','7.1. A CONTRATADA deverá, previamente à entrega dos equipamentos , realizar a etiquetagem física dos equipamentos e a gravação eletrônica na memória não volátil do equipamento (BIOS) do número de patrimônio do equipamento e de seu respectivo número de série, estes em campos distintos.').
clause_of('c134_2023_norm_0005','contrato_ocs_134_2023').
et_legal_relation('c134_2023_norm_0005','duty_to_act','c134_2023_provider','tag_and_register_notebook_assets_before_delivery','none','general').
et_action_target('c134_2023_norm_0005','tag_and_register_notebook_assets_before_delivery','customer_notebooks').
action_type('tag_and_register_notebook_assets_before_delivery').
action_label('tag_and_register_notebook_assets_before_delivery','tag and register notebook assets before delivery').
instance_of('c134_2023_lm_0005','duty_to_act').
instance_of('c134_2023_lm_0005','hsp_burden_or_lack').
legal_moment_source('c134_2023_lm_0005','c134_2023_norm_0005').
legal_moment_bearer('c134_2023_lm_0005','c134_2023_provider').
legal_moment_action('c134_2023_lm_0005','tag_and_register_notebook_assets_before_delivery').
legal_moment_condition('c134_2023_lm_0005','none').
legal_moment_part_of_agreement('c134_2023_lm_0005','contrato_ocs_134_2023').
legal_relation_instance('c134_2023_norm_0005','duty_to_act','c134_2023_provider','tag_and_register_notebook_assets_before_delivery').
document_unit_parent('c134_2023_norm_0006','c134_2023_et_00153').
et_provenance('c134_2023_norm_0006','et_ocs_134_2023',paragraphs([153])).
et_provenance_page('c134_2023_norm_0006','et_ocs_134_2023',pages([28])).
et_clause_scope('c134_2023_norm_0006','general').
contract_clause('contrato_ocs_134_2023','c134_2023_norm_0006','ET 7.2','7.2. O BNDES fornecerá à CONTRATADA as etiquetas físicas com a numeração patrimonial e código de barras para a fixação nos equipamentos. Caso a CONTRATADA já disponha de').
clause_of('c134_2023_norm_0006','contrato_ocs_134_2023').
et_legal_relation('c134_2023_norm_0006','duty_to_act','c134_2023_customer','provide_asset_labels','none','general').
et_action_target('c134_2023_norm_0006','provide_asset_labels','customer_notebooks').
action_type('provide_asset_labels').
action_label('provide_asset_labels','provide asset labels').
instance_of('c134_2023_lm_0006','duty_to_act').
instance_of('c134_2023_lm_0006','sc_burden_or_lack').
legal_moment_source('c134_2023_lm_0006','c134_2023_norm_0006').
legal_moment_bearer('c134_2023_lm_0006','c134_2023_customer').
legal_moment_action('c134_2023_lm_0006','provide_asset_labels').
legal_moment_condition('c134_2023_lm_0006','none').
legal_moment_part_of_agreement('c134_2023_lm_0006','contrato_ocs_134_2023').
legal_relation_instance('c134_2023_norm_0006','duty_to_act','c134_2023_customer','provide_asset_labels').
document_unit_parent('c134_2023_norm_0007','c134_2023_et_00160').
et_provenance('c134_2023_norm_0007','et_ocs_134_2023',paragraphs([160])).
et_provenance_page('c134_2023_norm_0007','et_ocs_134_2023',pages([29])).
et_clause_scope('c134_2023_norm_0007','general').
contract_clause('contrato_ocs_134_2023','c134_2023_norm_0007','ET 7.7','7.7. A CONTRATADA deverá disponibilizar à comissão de recebimento do BNDES, por meio eletrônico, de forma consolidada, no formato de planilha Excel ou LibreOffice Cale, a relação de todos os números de série com seus respectivos números de patrimônio e notas fiscais e datas de remessa dos equipamentos fornecidos ao BNDES.').
clause_of('c134_2023_norm_0007','contrato_ocs_134_2023').
et_legal_relation('c134_2023_norm_0007','duty_to_act','c134_2023_provider','provide_equipment_serial_and_asset_number_records','none','general').
et_action_target('c134_2023_norm_0007','provide_equipment_serial_and_asset_number_records','customer_notebooks').
action_type('provide_equipment_serial_and_asset_number_records').
action_label('provide_equipment_serial_and_asset_number_records','provide equipment serial and asset number records').
instance_of('c134_2023_lm_0007','duty_to_act').
instance_of('c134_2023_lm_0007','hsp_burden_or_lack').
legal_moment_source('c134_2023_lm_0007','c134_2023_norm_0007').
legal_moment_bearer('c134_2023_lm_0007','c134_2023_provider').
legal_moment_action('c134_2023_lm_0007','provide_equipment_serial_and_asset_number_records').
legal_moment_condition('c134_2023_lm_0007','none').
legal_moment_part_of_agreement('c134_2023_lm_0007','contrato_ocs_134_2023').
legal_relation_instance('c134_2023_norm_0007','duty_to_act','c134_2023_provider','provide_equipment_serial_and_asset_number_records').
document_unit_parent('c134_2023_norm_0008','c134_2023_et_00147').
et_provenance('c134_2023_norm_0008','et_ocs_134_2023',paragraphs([147])).
et_provenance_page('c134_2023_norm_0008','et_ocs_134_2023',pages([28])).
et_clause_scope('c134_2023_norm_0008','general').
contract_clause('contrato_ocs_134_2023','c134_2023_norm_0008','ET 6.16.2','6.16.2. Devem ser fornecidas pela CONTRATADA as mídias de instalação bem como as licenças de uso originais da Microsoft, podendo ser ofertada a opção de download da imagem de instalação do site do fabricante.').
clause_of('c134_2023_norm_0008','contrato_ocs_134_2023').
et_legal_relation('c134_2023_norm_0008','duty_to_act','c134_2023_provider','provide_operating_system_installation_media_and_licenses','none','general').
et_action_target('c134_2023_norm_0008','provide_operating_system_installation_media_and_licenses','customer_notebooks').
action_type('provide_operating_system_installation_media_and_licenses').
action_label('provide_operating_system_installation_media_and_licenses','provide operating system installation media and licenses').
instance_of('c134_2023_lm_0008','duty_to_act').
instance_of('c134_2023_lm_0008','hsp_burden_or_lack').
legal_moment_source('c134_2023_lm_0008','c134_2023_norm_0008').
legal_moment_bearer('c134_2023_lm_0008','c134_2023_provider').
legal_moment_action('c134_2023_lm_0008','provide_operating_system_installation_media_and_licenses').
legal_moment_condition('c134_2023_lm_0008','none').
legal_moment_part_of_agreement('c134_2023_lm_0008','contrato_ocs_134_2023').
legal_relation_instance('c134_2023_norm_0008','duty_to_act','c134_2023_provider','provide_operating_system_installation_media_and_licenses').
document_unit_parent('c134_2023_norm_0009','c134_2023_et_00164').
document_unit_parent('c134_2023_norm_0009','c134_2023_et_00167').
et_provenance('c134_2023_norm_0009','et_ocs_134_2023',paragraphs([164,167])).
et_provenance_page('c134_2023_norm_0009','et_ocs_134_2023',pages([29])).
et_clause_scope('c134_2023_norm_0009','general').
contract_clause('contrato_ocs_134_2023','c134_2023_norm_0009','ET 8.1 / ET 8.3','8.1. A garantia deverá ser fornecida pelo fabricante do equipamento, pelo período de 36 (trinta e seis) meses , contados a partir da data de emissão do Termo de Recebimento Definitivo dos equipamentos entregues , abrangendo a reposição total de componentes e equipamentos em caso de defeito, incluindo as baterias , drivers e firmware, sem custo adicional para o BNDES. 8.3. O serviço de garantia será prestado nas instalações do BNDES ("on site") situadas no Rio de Janeiro, em São Paulo, em Brasília e no Recife, com reposição total das peças e/ou equipamentos em caso de defeitos. Na impossibilidade de reposição de peças e/ou componentes , estes deverão ser substituídos por soluções compatíveis que não prejudiquem').
clause_of('c134_2023_norm_0009','contrato_ocs_134_2023').
et_legal_relation('c134_2023_norm_0009','duty_to_act','c134_2023_provider','provide_technical_support','none','general').
et_action_target('c134_2023_norm_0009','provide_technical_support','customer_it_equipment').
action_type('provide_technical_support').
action_label('provide_technical_support','provide technical support').
instance_of('c134_2023_lm_0009','duty_to_act').
instance_of('c134_2023_lm_0009','hsp_burden_or_lack').
legal_moment_source('c134_2023_lm_0009','c134_2023_norm_0009').
legal_moment_bearer('c134_2023_lm_0009','c134_2023_provider').
legal_moment_action('c134_2023_lm_0009','provide_technical_support').
legal_moment_condition('c134_2023_lm_0009','none').
legal_moment_part_of_agreement('c134_2023_lm_0009','contrato_ocs_134_2023').
legal_relation_instance('c134_2023_norm_0009','duty_to_act','c134_2023_provider','provide_technical_support').
annex_provenance('c134_2023_norm_0009','doc_ocs_134_2023',2,'page_45',[45]).
document_unit_parent('c134_2023_norm_0010','c134_2023_et_00164').
document_unit_parent('c134_2023_norm_0010','c134_2023_et_00167').
et_provenance('c134_2023_norm_0010','et_ocs_134_2023',paragraphs([164,167])).
et_provenance_page('c134_2023_norm_0010','et_ocs_134_2023',pages([29])).
et_clause_scope('c134_2023_norm_0010','general').
contract_clause('contrato_ocs_134_2023','c134_2023_norm_0010','ET 8.1 / ET 8.3','8.1. A garantia deverá ser fornecida pelo fabricante do equipamento, pelo período de 36 (trinta e seis) meses , contados a partir da data de emissão do Termo de Recebimento Definitivo dos equipamentos entregues , abrangendo a reposição total de componentes e equipamentos em caso de defeito, incluindo as baterias , drivers e firmware, sem custo adicional para o BNDES. 8.3. O serviço de garantia será prestado nas instalações do BNDES ("on site") situadas no Rio de Janeiro, em São Paulo, em Brasília e no Recife, com reposição total das peças e/ou equipamentos em caso de defeitos. Na impossibilidade de reposição de peças e/ou componentes , estes deverão ser substituídos por soluções compatíveis que não prejudiquem').
clause_of('c134_2023_norm_0010','contrato_ocs_134_2023').
et_legal_relation('c134_2023_norm_0010','duty_to_act','c134_2023_provider','make_technician_available_for_on_site_support','none','general').
et_action_target('c134_2023_norm_0010','make_technician_available_for_on_site_support','customer_facilities').
action_type('make_technician_available_for_on_site_support').
action_label('make_technician_available_for_on_site_support','make technician available for on site support').
instance_of('c134_2023_lm_0010','duty_to_act').
instance_of('c134_2023_lm_0010','hsp_burden_or_lack').
legal_moment_source('c134_2023_lm_0010','c134_2023_norm_0010').
legal_moment_bearer('c134_2023_lm_0010','c134_2023_provider').
legal_moment_action('c134_2023_lm_0010','make_technician_available_for_on_site_support').
legal_moment_condition('c134_2023_lm_0010','none').
legal_moment_part_of_agreement('c134_2023_lm_0010','contrato_ocs_134_2023').
legal_relation_instance('c134_2023_norm_0010','duty_to_act','c134_2023_provider','make_technician_available_for_on_site_support').
annex_provenance('c134_2023_norm_0010','doc_ocs_134_2023',2,'page_45',[45]).
contract_risk_allocation('contrato_ocs_134_2023','risk_134_2023_001','Risco Atinente ao Tempo da Execução','Atraso na execução do objeto contratual por culpa do Contratado.','Aumento do custo do produto e/ou do serviço.','Diligência do Contratado na execução contratual.','Contratado').
contract_risk_allocation_source('risk_134_2023_001','doc_ocs_134_2023',47,102).
contract_risk_allocation('contrato_ocs_134_2023','risk_134_2023_002','Risco Atinente ao Tempo da Execução','Fatos retardadores ou impeditivos da execução do Contrato próprios do risco ordinário da atividade empresarial ou da execução.','Aumento do custo do produto e/ou do serviço.','Planejamento empresarial.','Contratado').
contract_risk_allocation_source('risk_134_2023_002','doc_ocs_134_2023',47,103).
contract_risk_allocation('contrato_ocs_134_2023','risk_134_2023_003','Risco Atinente ao Tempo da Execução','Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço do Contratado.','Aumento do custo do produto e/ou do serviço.','Revisão de preço.','BNDES').
contract_risk_allocation_source('risk_134_2023_003','doc_ocs_134_2023',47,104).
contract_risk_allocation('contrato_ocs_134_2023','risk_134_2023_004','Risco da Atividade Empresarial','Alteração de enquadramento tributário, em razão do resultado ou de mudança da atividade empresarial, bem como por erro do Contratado na avaliação da hipótese de incidência tributária.','Aumento ou diminuição do lucro do Contratado.','Planejamento tributário.','Contratado').
contract_risk_allocation_source('risk_134_2023_004','doc_ocs_134_2023',47,105).
contract_risk_allocation('contrato_ocs_134_2023','risk_134_2023_005','Risco da Atividade Empresarial','Variação da taxa de câmbio.','Aumento ou diminuição do custo do produto e/ou do serviço.','!Instrumentos financeiros de proteção cambial (hedge).','Contratado').
contract_risk_allocation_source('risk_134_2023_005','doc_ocs_134_2023',47,106).
contract_risk_allocation('contrato_ocs_134_2023','risk_134_2023_006','Risco da Atividade Empresarial','Elevação dos custos operacionais para o desenvolvimento da atividade empresarial em geral e para a execução do objeto em particular, tais como aumento de preços de insumos, prestadores de serviço e mão de obra.','Aumento do custo do produto e/ou do serviço.','Planejamento empresarial.','Contratado').
contract_risk_allocation_source('risk_134_2023_006','doc_ocs_134_2023',48,101).
contract_risk_allocation('contrato_ocs_134_2023','risk_134_2023_007','Risco Tributário e Fiscal (não tributário)','Responsabilização do BNDES por recolhimento indevido em valor menor ou maior que o necessário, ou ainda de ausência de recolhimento, quando devido, sem que haja culpa do BNDES.','Débito ou crédito tributário ou fiscal (não tributário).','Ressarcimento, pelo Contratado, ou retenção de pagamento e compensação com valores a este devidos, da quantia despendida pelo BNDES.','Contratado').
contract_risk_allocation_source('risk_134_2023_007','doc_ocs_134_2023',48,102).
