% FKM – Contrato OCS 343/2022 – Semantic Onboarding + Ontological Unpacking
% Fonte contratual única: Contrato_OCS_343_2022.pdf; SHA-256 ea7369822dfd43400da5512499b77435f175c5d8c21ea6fe904eab3f01bc2cf5
% TBox congelada: KOA_Service_Contract_TBox.pl; SHA-256 e2db51bbfa979f503f3566069a1d5c7614b84c4bb88cb116a30b46b8550f9e21
% ABox independente; fontes, unidades e posições jurídicas do próprio documento.
% Escopo: videoconference_items_i_and_ii. Texto nativo e, quando indicado, OCR.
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
onboarding_source('doc_ocs_343_2022','Contrato_OCS_343_2022.pdf','ea7369822dfd43400da5512499b77435f175c5d8c21ea6fe904eab3f01bc2cf5',45).
fkm_document_for_contract('doc_ocs_343_2022','contrato_ocs_343_2022').
source_page('doc_ocs_343_2022',1,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CONTRATO OCS Nº 343/2022 CONTRATO SAP Nº 4400005310 CONTRATO DE FORNECIMENTO DE BENS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E HD SOLUÇÕES TECNOLÓGICAS LTDA, NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; HD SOLUÇÕES TECNOLÓGICAS LTDA, com sede em Av. Antonio Gil Veloso nº 1818 Box 01, Praia da Costa, Vila Velha/ES, CEP nº 29.101-018, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 39.378.032/0001-60, doravante denominada simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 39/2022 - BNDES, autorizado em 04/11/2022, por intermédio da IP ATI/DESET nº 31/2022, de 25/10/2022, conforme previsão orçamentária sob as rubricas n° 1750100021 e nº 31016000111, centro de custo nº BN30005000 - ATI/DESET, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes: CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto o fornecimento de sistemas de videoconferência e microfones de extensão conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 39/2022 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. 1').
source_page('doc_ocs_343_2022',2,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CLÁUSULA SEGUNDA – VIGÊNCIA O presente Contrato terá duração de 6 (seis) meses, a contar da data de sua assinatura. CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA QUARTA – AJUSTES DE PAGAMENTOS O atraso na entrega dos equipamentos acarretará a aplicação dos índices de redução do preço, previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis. CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO O BNDES efetuará o recebimento do objeto, através da Comissão de Recebimento, mencionada na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato. CLÁUSULA SEXTA – GARANTIA DOS BENS FORNECIDOS A garantia será de 36 (trinta e seis) meses (itens I e II), contados do recebimento definitivo dos bens em questão, salvo se a proposta (Anexo II deste Contrato) previr prazo maior, observado o disposto no Anexo I (Termo de Referência) deste Contrato. Parágrafo Primeiro A garantia ocorrerá sem nenhum ônus para o BNDES e será prestada sob responsabilidade do CONTRATADO, inclusive quando for necessário o transporte dos bens ou ainda o traslado e a hospedagem de técnicos do CONTRATADO ou qualquer outro tipo de serviço necessário para o cumprimento da garantia. Parágrafo Segundo O CONTRATADO deverá solucionar todos os vícios e defeitos apresentados pelos bens, dentro do período de garantia, no prazo de 15 dias úteis (itens I e II) após a 2').
source_page('doc_ocs_343_2022',3,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 abertura do chamado, podendo substitui-los por outros bens, novos e perfeitos, que atendam às mesmas especificações estipuladas neste Contrato e em seus Anexos, no mesmo prazo para o conserto. CLÁUSULA SÉTIMA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 1.008.402,00 (um milhão, oito mil, quatrocentos e dois reais), conforme propostas apresentadas para os Grupos 1 e 2 (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento: Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato. Parágrafo Segundo Na hipótese de o objeto ser parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis. Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO. Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo, conforme o caso: I. complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato; ou II. reverter o excedente como lucro, sendo facultada ao BNDES a promoção de negociação com vistas a eventual prorrogação contratual. CLÁUSULA OITAVA – PAGAMENTO O BNDES efetuará o pagamento referente ao objeto deste Contrato, em parcela única, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de 3').
source_page('doc_ocs_343_2022',4,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento. Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte do fornecimento do bem. Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso. Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento. Parágrafo Quarto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento. Parágrafo Quinto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações: 4').
source_page('doc_ocs_343_2022',5,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 I. número da Ordem de Compra/Serviço – OCS; II. número SAP do Contrato; III. número do pedido SAP, a ser informado pelo Gestor do Contrato; IV. descrição detalhada do objeto executado e dos respectivos valores; V. período de referência da execução do objeto; VI. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso; VII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal; VIII. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores; IX. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES; X. CNPJ do tomador do serviço: 33.657.248/0001-89; XI. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso; XII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF; XIII. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e XIV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF. Parágrafo Sexto Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios. Parágrafo Sétimo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Estado diferente daquele onde se localiza o estabelecimento do BNDES adquirente do bem e destinatário da cobrança, deverá considerar a condição de não contribuinte do BNDES na emissão da nota fiscal e no recolhimento do diferencial de alíquota do ICMS, se houver. 5').
source_page('doc_ocs_343_2022',6,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Oitavo O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Estado onde o CONTRATADO esteja estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento. Parágrafo Nono Ao documento fiscal ou equivalente legal deverão ser anexados: I. certidões de regularidade fiscal exigidas na fase de habilitação; II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso; III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado. Parágrafo Décimo Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES. Parágrafo Décimo Primeiro Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO. Parágrafo Décimo Segundo Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação. 6').
source_page('doc_ocs_343_2022',7,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Décimo Terceiro Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade. CLÁUSULA NONA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO Considerando o prazo de vigência do presente Contrato, não se admite reajuste ou repactuação de preços, devendo o CONTRATADO arcar com eventuais elevações dos custos decorrentes de fatores ordinários, tais como alterações de acordo ou convenção coletiva de trabalho. Parágrafo Primeiro O BNDES e o CONTRATADO têm direito à revisão de preços, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, desde que ocorra fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte: I. a revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO. Neste último caso, o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador; II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta e do momento do pedido da revisão; e III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado. 7').
source_page('doc_ocs_343_2022',8,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Segundo O CONTRATADO deverá solicitar a revisão de preços até o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que: I. caso o fato gerador da revisão de preços ocorra com antecedência inferior a 60 (sessenta) dias do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador, para solicitar a revisão de preços; II. o BNDES deverá analisar o pedido de revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e III. caso o CONTRATADO não solicite a revisão de preços nos prazos fixados acima, não fará jus à mesma, operando-se a renúncia ao seu eventual direito. CLÁUSULA DÉCIMA – MATRIZ DE RISCOS O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato. Parágrafo Primeiro É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO. CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 50.402,10 (cinquenta mil, quatrocentos e dois reais e dez centavos), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais. I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação; 8').
source_page('doc_ocs_343_2022',9,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes. III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes. Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES. Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES. 9').
source_page('doc_ocs_343_2022',10,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES. Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES. CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO: I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES; II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação; III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados; IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato; V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade; VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que venha a emitir em desacordo com a legislação aplicável. 10').
source_page('doc_ocs_343_2022',11,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006; VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato; IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato; X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento; XI. permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes bens fornecidos, bem como às suas dependências, nos termos do § 1° do artigo 33 da Resolução CMN n° 4.557/2017; XII. apresentar, em até 10 dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal; XIII. garantir que o objeto do Contrato não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo o CONTRATADO ser instado a intervir no processo; XIV. fornecer bens novos, sem uso prévio, e entregá-los em suas embalagens originais de fábrica, devidamente lacradas, acompanhados de seus manuais de uso e instalação, estando acondicionados em meio adequado, de forma a permitir completa segurança durante o transporte e a impedir seu uso ou deterioração até a entrega; 11').
source_page('doc_ocs_343_2022',12,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CLÁUSULA DÉCIMA TERCEIRA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental. Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a: I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo; II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato; III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau; IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa Anticorrupção do Sistema BNDES, assegurando-se de que seus representantes, administradores e todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios neles constantes; e V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição. Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção. 12').
source_page('doc_ocs_343_2022',13,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé. Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa Anticorrupção do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato. Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307). CLÁUSULA DÉCIMA QUARTA – SIGILO DAS INFORMAÇÕES Caso o CONTRATADO venha a ter acesso a dados, materiais, documentos e informações de natureza sigilosa, direta ou indiretamente, em decorrência da execução do objeto contratual, deverá manter o sigilo dos mesmos, bem como orientar os profissionais envolvidos a cumprir esta obrigação, respeitando-se as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES. Parágrafo Único Assim que solicitado pelo Gestor do Contrato, o CONTRATADO deverá providenciar a assinatura, por seu representante legal e pelos profissionais que tiverem acesso a informações sigilosas, dos Termos de Confidencialidade a serem disponibilizados pelo BNDES. CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, 13').
source_page('doc_ocs_343_2022',14,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 devendo, para tanto, adotar medidas corretas de segurança sob o aspecto técnico, jurídico e administrativo, e observar que: I. Eventual tratamento de dados em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular; II. O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; III. O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV. O CONTRATADO se responsabilizará como “Controlador de dados” no caso do tratamento de dados para o cumprimento de suas obrigações legais ou regulatórias, devendo obedecer aos parâmetros previstos na legislação; V. Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; VI. O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VII. Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação; VIII. O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados; 14').
source_page('doc_ocs_343_2022',15,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 IX. O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais; X. O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais; XI. O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas; XII. O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais; XIII. Qualquer incidente que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada; XIV. Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal. Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados. 15').
source_page('doc_ocs_343_2022',16,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Segundo Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste contrato. Parágrafo Terceiro A transferência internacional de dados deve se dar em caráter excepcional e na estrita observância da legislação, especialmente, dos artigos 33 a 36 da Lei n° 13.709/2018 e nos normativos do Banco Central do Brasil relativos ao processamento e armazenamento de dados das instituições financeiras, e dependerá de autorização prévia do BNDES ao CONTRATADO. Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal. Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação). Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei no 13.709/2018 (Lei Geral de Proteção de Dados-LGPD), bem como informar os titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima. 16').
source_page('doc_ocs_343_2022',17,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CLÁUSULA DÉCIMA SEXTA – OBRIGAÇÕES DO BNDES Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES: I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato; II. designar, como Gestor do Contrato, Fernanda Pereira Goulart, que atualmente exerce a função de Coordenador de Serviços da ATI/DESET/GEAT, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas; III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, quem a estiver substituindo na função; IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO; V. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato; VI. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa Anticorrupção do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES; VII. colocar à disposição do CONTRATADO todas as informações necessárias ao perfeito fornecimento dos bens objeto deste Contrato; e VIII. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato. CLÁUSULA DÉCIMA SÉTIMA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, trabalho infantil ou trabalho escravo, e de sentença condenatória transitada em 17').
source_page('doc_ocs_343_2022',18,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente. Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso. Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação. CLÁUSULA DÉCIMA OITAVA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo. Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos: I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e II. manutenção de todas as condições contratuais e requisitos de habilitação originais. Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes. 18').
source_page('doc_ocs_343_2022',19,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato. CLÁUSULA DÉCIMA NONA – PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades: I. advertência; II. multa, de acordo com o Anexo I (Termo de Referência); e III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato. Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades. Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos. 19').
source_page('doc_ocs_343_2022',20,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013. Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência). Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que: I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos; II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação; III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados. CLÁUSULA VIGÉSIMA – ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que: I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato). Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar. Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem 20').
source_page('doc_ocs_343_2022',21,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 prejuízo das demais consequências previstas neste Instrumento e na legislação vigente. Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar. CLÁUSULA VIGÉSIMA PRIMEIRA – EXTINÇÃO DO CONTRATO O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda: I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão; II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos; III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais; IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo; V. quando for decretada a falência do CONTRATADO; VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação; VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação; VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal; IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES; X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por 21').
source_page('doc_ocs_343_2022',22,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ocasião da execução contratual; XI. em razão da dissolução do CONTRATADO; XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato. Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias. Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial. CLÁUSULA VIGÉSIMA SEGUNDA – DISPOSIÇÕES FINAIS Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto. Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência Anexo II - Propostas Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo. CLÁUSULA VIGÉSIMA TERCEIRA – FORO É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. 22').
source_page('doc_ocs_343_2022',23,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento. As folhas deste contrato foram conferidas por Marcio Oliveira da Rocha, advogado do BNDES, por autorização do representante legal que o assina. _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES _____________________________________________________________________ HD SOLUÇÕES TECNOLÓGICAS LTDA Testemunhas: __________________________________ __________________________________ 23').
source_page('doc_ocs_343_2022',24,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO I – TERMO DE REFERÊNCIA OBJETO A contratação tem por objeto a aquisição de sistemas de videoconferência e fones de ouvido com microfones (headsets), conforme estas Especificações Técnicas, observados os seguintes ITENS: Itens Tipo de cota Descrição Quantidade Sistema de videoconferência 126 Item I Livre Concorrência Par de microfones de expansão 34 Sistema de videoconferência 41 Item II Exclusivo ME/EPP Par de microfones de expansão 11 Fones de ouvido com microfones Item III Exclusivo ME/EPP 1.000 (headsets) DO BENEFÍCIO ÀS MICROEMPRESAS E EMPRESAS DE PEQUENO PORTE: Em cumprimento ao art. 48, I, da Lei Complementar nº 123/2006, a aquisição de headsets, item III deste processo licitatório, será destinada exclusivamente à participação de microempresas, empresas de pequeno porte e equiparados (ME/EPP). Em cumprimento ao art. 48, III, da Lei Complementar nº 123/2006, para o fornecimento dos sistemas de videoconferência, será reservada participação exclusiva de microempresas, empresas de pequeno porte e equiparados (ME/EPP) para aquisição de parcela equivalente ao valor máximo da cota de até 25% prevista no referido dispositivo legal (item II deste processo licitatório). Na hipótese de não haver vencedor na cota reservada para o item II, esta poderá ser adjudicada ao vencedor da cota principal (item I), ou, diante de sua recusa, às licitantes remanescentes, desde que pratiquem o preço do primeiro colocado da cota principal. A empresa que apresentar propostas para ambos os itens I e II, deverá ofertar o mesmo produto/marca/modelo para o referido item. 24').
source_page('doc_ocs_343_2022',25,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CONDIÇÕES GERAIS (TODOS OS ITENS) Todos os equipamentos a serem fornecidos deverão ser novos e sem uso, sem reforma ou recondicionados, devendo estar acondicionados em suas embalagens originais de fábrica. As características técnicas descritas para todos os equipamentos, dispositivos, materiais e softwares solicitados neste documento são as mínimas que devem ser atendidas pelas Licitantes. Assim sendo, podem ser oferecidos quaisquer outros de desempenho equivalentes ou superiores, desde que compatíveis com os requisitos destas Especificações Técnicas. Os requisitos apresentados nesta seção de CONDIÇÕES GERAIS serão aferidos pela Comissão de Recebimento do BNDES na oportunidade da entrega dos equipamentos no BNDES, como condição para emissão do Termo de Recebimento Definitivo. CONDIÇÕES ESPECÍFICAS PARA OS SISTEMAS DE VIDEOCONFERÊNCIA (ITENS I E II) Todos os componentes do sistema devem ser do mesmo fabricante e devem ter sido projetados para operar em conjunto, não devendo apresentar qualquer tipo de incompatibilidade. Deverão ser fornecidos, em conjunto com cada equipamento ofertado, todos os cabos, acessórios, software, e licenças de uso necessários ao funcionamento do equipamento e atendimento às características definidas no escopo destas Especificações Técnicas. Todas as licenças de software necessárias para o completo atendimento das especificações técnicas dos equipamentos deverão ser de uso perpétuo sempre que o fabricante do software comercializar nesta modalidade, ou seja, as licenças deverão se manter válidas e garantir a operação dos equipamentos mesmo após o período de garantia. O equipamento deve pertencer, comprovadamente, à linha destinada ao mercado corporativo, não sendo aceitos equipamentos destinados ao uso doméstico. Todos os cabos de conexão à rede elétrica deverão seguir o padrão NBR 14136:2002. O equipamento e seus periféricos devem ser compatíveis com o sistema operacional Microsoft Windows 10 Professional 64bits. 25').
source_page('doc_ocs_343_2022',26,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 O equipamento e seus periféricos devem ser compatíveis com os softwares de videoconferência: Microsoft Teams, Google Meet, Zoom, Skype e Cisco Webex. PROPOSTA DE PREÇOS As Licitantes deverão cotar, em valores unitários e globais, o fornecimento dos equipamentos que constituem o objeto da licitação, considerando as respectivas garantias definidas nos itens 10 e 11, acrescidos de todos os acessórios, software, licenças de uso e opcionais necessários, de acordo com as exigências destas Especificações Técnicas. Os preços deverão ser preenchidos conforme o modelo de planilha apresentado no Anexo I destas Especificações Técnicas. Caberá à equipe técnica do BNDES responsável pela análise das propostas a validação dos resultados dos cálculos apresentados pela Licitante. As descrições constantes nos anexos estão apresentadas em forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste documento, para a correta definição do material, equipamentos e serviços a serem fornecidos. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis. A Proposta de Preços deverá ser devidamente datada e redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$). A Proposta deverá ter prazo de validade não inferior a 60 (sessenta) dias corridos, a partir da data de abertura das propostas. REQUISITOS PARA ACEITAÇÃO DA PROPOSTA (TODOS OS ITENS) Planilha de preços preenchida, conforme o modelo de planilha apresentado no Anexo I: Modelo de Planilha de Preços. Documentação complementar, se requisitada pela equipe técnica de apoio ao Pregoeiro ou pela Comissão, tais como catálogos, declarações do fabricante, página impressa do site do fabricante na Internet, laudos da ABNT ou de outra entidade técnica pertinente ou quaisquer outros documentos que comprovem o atendimento às especificações. 26').
source_page('doc_ocs_343_2022',27,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Como condição para aceitação da proposta, a equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar consultas ao site do fabricante na Internet, com o objetivo de esclarecer dúvidas sobre as características dos equipamentos, assim como realizar diligências com vistas a validar a conformidade aos requisitos técnicos mínimos exigidos nestas Especificações Técnicas. REQUISITOS ESPECÍFICOS PARA ACEITAÇÃO DA PROPOSTA DOS SISTEMAS DE VIDEOCONFERÊNCIA (ITENS I E II) Declaração da própria Licitante de que atende a todos os requisitos constantes nestas Especificações Técnicas, conforme Modelo de Declaração de Atendimento aos Requisitos. Na hipótese de conflito entre a informação sobre atendimento a requisito técnico que consta na documentação complementar e a que consta na declaração referente ao item 7.1, prevalecerá, para fins de análise por parte do BNDES, o disposto na documentação complementar apresentada. Declaração da própria Licitante de que contratará, junto ao fabricante dos equipamentos a serem fornecidos, a garantia, nas condições definidas nestas Especificações Técnicas, conforme Modelo de Declaração de Atendimento à Garantia. Documento contendo a descrição detalhada com códigos do fabricante e quantidade de todos os itens ofertados em atendimento ao objeto da licitação, assim como a documentação original (manuais, folheto de dados), para fins de comprovação dos requisitos técnicos. ESPECIFICAÇÕES DO SISTEMA DE VIDEOCONFERÊNCIA (ITENS I E II) Câmera PTZ (“Pan, Tilt e Zoom”) Resolução Full HD (1080p) a 30 quadros por segundo. Suporte a UVC, H.264 e SVC. Zoom de 10x, sendo o zoom ótico de, no mínimo, 5x. Foco automático (autofoco). Campo de visão de 90º. Rotação panorâmica (Pan) de 260º e inclinação (Tilt) de 80º. Possibilidade de controle de zoom, rotação, e inclinação da câmera e ajuste alto-falante/microfone pelo controle remoto. 27').
source_page('doc_ocs_343_2022',28,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Hub central Comunicação com o computador através de um único cabo USB. Deve acompanhar o cabo de comunicação com o computador de, pelo menos, três metros de comprimento. Deve acompanhar o cabo de comunicação com a câmera PTZ de, pelo menos, cinco metros de comprimento. Deve acompanhar o cabo de comunicação com o dispositivo alto- falante/microfone de, pelo menos, cinco metros de comprimento. Reconhecimento automático de câmera, microfone e alto-falante. Fonte de alimentação 110V/220V. Dispositivo alto-falante/microfone (speakerphone) Áudio full-duplex, ou seja, capacidade de capturar o áudio do ambiente e reproduzir o áudio transmitido pelo interlocutor remoto simultaneamente. Captação de áudio omnidirecional em seis metros de diâmetro. Cancelamento de eco AEC (Acoustic Echo Cancelation). Entrada para dois microfones de expansão externos (para captação em espaços com mais de seis metros de diâmetro). Bluetooth para conexão à dispositivos móveis. Botões de controle de chamadas, câmera, mudo (mute), volume e conexão Bluetooth. Pelo menos três botões programáveis para posições predefinidas (presets) da câmera. Controle remoto Controle da câmera, microfone e chamadas. Pelo menos 5 botões programáveis para posições predefinidas da câmera. Alcance de oito metros. Par de microfones de expansão Deve ser do mesmo fabricante e possuir compatibilidade total com o dispositivo alto-falante/microfone descrito no item 8.3. Capacidade de ampliar o diâmetro de captura de áudio do sistema para, pelo menos oito metros e meio. 28').
source_page('doc_ocs_343_2022',29,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ESPECIFICAÇÕES DO FONES DE OUVIDO COM MICROFONES (HEADSETS) (ITEM III) Tipo intra-auricular. Com microfone embutido. Alcance de frequência: 20 Hz a 20 KHz. Sensibilidade: 90 dB. Tamanho do driver: 8 mm. Comprimento do cabo 1,2 m. Conector P2 combo (3,5mm). GARANTIA DOS SISTEMAS DE VIDEOCONFERÊNCIA (ITENS I E II) A Contratada, após a entrega de todos os equipamentos demandados, deverá entregar documentação comprobatória da vigência da garantia junto ao fabricante pelo prazo de 36 (trinta e seis) meses, a contar da data de entrega dos equipamentos no BNDES, sem prejuízo de qualquer política de garantia adicional oferecida pelo fabricante. Tal comprovação também poderá ser realizada por meio de consulta do número de série do equipamento diretamente no site do fabricante. Para fins de atendimento da garantia, deverá ser disponibilizado pelo menos um dos seguintes canais: telefone local do município do Rio de Janeiro ou telefone com ligação gratuita (do tipo 0800); endereço de correio eletrônico (e-mail); ou sistema via web para registrar a abertura de chamados. A garantia deverá oferecer cobertura e atendimento aos equipamentos fornecidos, assim como atendimento técnico presencial gratuito nas dependências do BNDES nas localidades do Rio de Janeiro, São Paulo, Recife e Brasília, cujos endereços estão dispostos no subitem 12.5. O atendimento presencial deverá ser realizado de segunda a sexta-feira, em dias úteis, no horário de 9 às 18 horas. A garantia deverá contemplar um tempo de resolução (reparo ou troca) não superior a 15 (quinze) dias úteis após a abertura do chamado. O atendimento inicial poderá ocorrer através de contato telefônico, no qual, com a colaboração da equipe da Contratante, serão realizados testes e verificações para identificação do problema do equipamento. Caso seja identificada a necessidade de troca de peças nesta fase de diagnóstico, será acionado 29').
source_page('doc_ocs_343_2022',30,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 imediatamente o atendimento on-site, respeitando-se os prazos e níveis de serviço estabelecidos no Edital. As despesas referentes às peças substituídas, transporte, impostos e seguros, deverão ser cobertas pela garantia. A garantia deverá contemplar a reposição total de componentes e equipamentos em caso de defeito, sem custo adicional para o BNDES. Caso não se consiga substituir peças ou componentes defeituosos, por indisponibilidade ou descontinuidade, os equipamentos deverão ser substituídos por novos com especificação igual ou superior, sem custo adicional para o BNDES e mediante sua prévia aprovação. Caso sejam identificados quaisquer vícios ou defeitos técnicos recorrentes nos equipamentos como falhas de montagem, desgaste acelerado de cabos ou conexões, superaquecimento, falhas em placas de memória, ruídos, dentre outros aplicáveis, que ensejam a substituição por componentes de versão superior ou distintos dos originais para sua resolução, tais insumos e procedimentos deverão ser providenciados sem ônus ao BNDES. Para cada atendimento técnico presencial realizado, deverá ser apresentado ao setor de manutenção do BNDES um relatório de atendimento técnico com numeração para cada atendimento, constando data e hora de abertura e de conclusão, descrevendo os problemas e defeitos apresentados, bem como os procedimentos efetuados para a efetivação do reparo e com identificação do técnico que efetuou o reparo. Na prestação da garantia, deverão ser respeitadas e obedecidas às diretrizes da Lei nº 12.305 de 2/8/2010, que institui a Política Nacional de Resíduos Sólidos, em especial ao que tange o mecanismo de logística reversa. A garantia deverá seguir e observar os procedimentos e orientações do fabricante e da legislação ambiental vigente quanto ao correto tratamento dos componentes eletrônicos que sejam substituídos ou descartados durante a vigência da garantia dos equipamentos e no tratamento de todo e qualquer lixo eletrônico produzido no processo. GARANTIA DOS HEADSETS (ITEM III) A Contratada deverá prestar garantia pelo período de 90 (noventa) dias, a contar da data de entrega dos equipamentos no BNDES, sem prejuízo de qualquer política de garantia adicional oferecida pelo fabricante. 30').
source_page('doc_ocs_343_2022',31,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Os equipamentos que apresentarem defeito durante o período de garantia, deverão ser trocados por um novo, de mesmo modelo e especificações, sem ônus adicionais para o BNDES. Para acionamento da garantia, deverá ser disponibilizado número de telefone no Brasil; bem como endereço de correio eletrônico (e-mail) ou sistema via web para registrar a solicitação de troca do produto. O novo equipamento, substituto do defeituoso, deverá ser entregue em até 20 dias, contados a partir do acionamento da garantia pelo BNDES, conforme item anterior. As despesas referentes à troca do produto, transporte, impostos e seguros, deverão ser cobertas pela garantia. A Contratada poderá usar o serviço de logística reversa dos Correios para coleta do produto com defeito, enviando ao BNDES o Código de Autorização de Postagem (E-ticket). PRAZO, LOCAL E CONDIÇÕES DE ENTREGA E RECEBIMENTO Na ocasião da entrega, deverá ser feita junto ao BNDES a prova de procedência, por intermédio da apresentação de nota fiscal, dos equipamentos fabricados em território nacional ou para os importados que tenham sido adquiridos diretamente pela representação do fabricante estabelecida em território nacional. Para equipamentos ou componentes fabricados no exterior, que tenham sido importados diretamente pela Contratada, será obrigatório apresentar, também, o comprovante de importação emitido pela alfândega brasileira, juntamente com a comprovação da quitação do tributo estadual correspondente ou documento equivalente. Fica a critério do BNDES a comprovação, junto ao fabricante, da procedência do equipamento. Para todos os equipamentos entregues, a Contratada responsável pelo fornecimento deverá disponibilizar ao BNDES documentação contendo os canais de atendimento e procedimentos para o acionamento da garantia, nos termos destas especificações. Dentro do prazo de até 45 (quarenta e cinco) dias corridos, a contar da sua convocação pelo BNDES, a Contratada deverá entregar os equipamentos, conforme o pedido submetido, nas instalações do BNDES, quando, então, será emitido o Termo de Recebimento Provisório. A Contratada deverá informar a data de entrega com pelo menos 3 (três) dias úteis de antecedência. As entregas deverão ser realizadas em dias úteis, das 10 às 17 horas (horário local). 31').
source_page('doc_ocs_343_2022',32,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Para o item I, as entregas deverão ser realizadas nas quantidades e endereços apresentados na tabela abaixo: Qtdade Item Endereço 115 Sistema de videoconferência Avenida República do Chile, nº 100, Par de microfones de Subsolo 2, Almoxarifado, Centro, Rio de 31 expansão Janeiro – RJ 3 Sistema de videoconferência Av. Presidente Juscelino Kubitschek, 510, Par de microfones de 5º andar, Vila Nova Conceição, São Paulo 1 expansão – SP 6 Sistema de videoconferência Centro Empresarial Parque Cidade, Setor Par de microfones de Comercial Sul – SCS, Quadra 09, Torre C, 2 expansão 12° andar – Brasília, DF 2 Sistema de videoconferência Rua Padre Carapuceiro, 858, 18º e 19º andares, Centro Empresarial Queiroz Par de microfones de 0 Galvão, Torre Cícero Dias, Boa Viagem, expansão Recife – PE Para os itens II e III, as entregas deverão ser realizadas no endereço do Rio de Janeiro: Avenida República do Chile, nº 100, Subsolo 2, Almoxarifado, Centro, Rio de Janeiro – RJ. No prazo de até 10 (dez) dias úteis, a contar da emissão do seu Termo de Recebimento Provisório, a Comissão de Recebimento do BNDES avaliará uma parcela aleatória de 10% (dez por cento) do quantitativo total dos equipamentos entregues. Caso o número de equipamentos com defeitos e em não conformidades seja menor ou igual a 10% (dez por cento) da referida parcela, o quantitativo total será considerado em conformidade, sem prejuízo do acionamento da garantia para a substituição dos eventuais equipamentos defeituosos, sendo assim emitido o Termo de Recebimento Definitivo. Caso o quantitativo de bens a serem entregues seja considerado não conforme, ou seja, o número de equipamentos com defeitos e não conformidades seja maior que 10% (dez por cento) da parcela verificada, a Contratada terá o prazo de 10 (dez) dias úteis, a contar da sua convocação pelo BNDES, para substituir a totalidade dos equipamentos fornecidos. 32').
source_page('doc_ocs_343_2022',33,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 A Comissão de Recebimento do BNDES avaliará, no máximo, até 2 (dois) lotes de equipamentos. Caso ambas sejam consideradas não conformes, a Contratada estará sujeita às penalidades previstas contratualmente. Verificado o atendimento das especificações, quantidades, condições e obrigações previstas neste Termo de Referência, no Contrato e seus demais Anexos, os equipamentos serão recebidos definitivamente pela Comissão de Recebimento do BNDES, com a emissão do respectivo Termo de Recebimento Definitivo, em até 20 (vinte) dias úteis, a contar do recebimento provisório, sendo observado que o recebimento definitivo do objeto: I. constitui condição indispensável para o pagamento do valor ajustado; II. não exclui a responsabilidade do Contratado por vícios revelados posteriormente, nem pela garantia dos bens entregues. FORMA E CONDIÇÕES DE PAGAMENTO O pagamento pelos equipamentos entregues será efetuado em até 10 (dez) dias úteis, a contar do recebimento do documento de cobrança emitido pela Contratada, após a emissão do respectivo Termo de Recebimento Definitivo. Nos casos de atraso na entrega dos equipamentos (itens 12.3 e 12.10), a Contratada incorrerá em ajuste de pagamento de 0,2% (dois décimos por cento) por dia útil de atraso, sobre o valor de fornecimento dos equipamentos não entregues. PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais ou legais, bem como em caso de mora sem motivo justificado, a Contratada ficará sujeita às seguintes penalidades: Advertência; Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor Global do respectivo Contrato, para o descumprimento de quaisquer obrigações contratuais; Suspensão do direito de licitar e contratar com as Empresas Integrantes do Sistema BNDES, pelo período de até 02 (dois) anos. O valor total das multas aplicadas não poderá exceder a 30% (trinta por cento) do valor global do respectivo Contrato. Em qualquer hipótese de aplicação de penalidades serão assegurados à Contratada o contraditório e a ampla defesa. 33').
source_page('doc_ocs_343_2022',34,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Em caso de descumprimento de qualquer das obrigações decorrentes da garantia estabelecida nestas especificações, a Contratada estará sujeita à abertura de Processo Administrativo Punitivo e à aplicação das penalidades cabíveis mesmo após o término da vigência contratual. PRAZO DE VIGÊNCIA DOS CONTRATOS Os Contratos a serem celebrados com as vencedoras do certame deverão ter a vigência de até 6 (seis) meses, contados da assinatura do Contrato, considerando-se o somatório dos prazos referentes à entrega, e uma margem adicional de prazo como segurança, encerrando-se com a emissão do Termo de Recebimento Definitivo. GARANTIA CONTRATUAL Para os itens I e II, o(s) Contratado(s) deverão prestar garantia contratual de 5% (cinco por cento) sobre o valor global do Contrato, na modalidade que vier a escolher, dentre as previstas no §1º do art. 70, da Lei nº 13.303/2016, no prazo de até 10 (dez) dias úteis a contar da convocação, sob pena de aplicação de penalidades nos termos do Contrato. A exigência da garantia no percentual indicado visa a assegurar ao BNDES o ressarcimento de eventuais prejuízos e inadimplementos, haja vista a criticidade dos serviços para a consecução do objeto sem onerar excessivamente a proposta de preços para o objeto. Para o item III, não será exigida garantia contratual, face ao valor máximo deste contrato, conforme previsto no inciso I, artigo 103 do Regulamento de Licitações e Contratos das Empresas Integrantes do Sistema BNDES. VALOR ESTIMADO O valor global máximo estimado é de R$ 1.347.922,80 (um milhão e trezentos e quarenta e sete mil novecentos e vinte e dois reais e oitenta centavos), conforme detalhado na tabela a seguir: Equipamento Quantidade Valor unitário Total por Item Sistema de videoconferência 126 R$ 7.334,60 Item I Par de microfones de 34 R$ 2.091,88 R$ 995.283,52 expansão Item II Sistema de videoconferência 41 R$ 7.334,60 R$ 323.729,28 34').
source_page('doc_ocs_343_2022',35,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Par de microfones de 11 R$ 2.091,88 expansão Item III Headset 1.000 R$ 28,91 R$ 28.910,00 Valor global máximo estimado: R$ 1.347.922,80 35').
source_page('doc_ocs_343_2022',36,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO II – PROPOSTAS 36').
source_page('doc_ocs_343_2022',37,'HD SOLUÇÕES TECNOLÓGICAS LTDA CNPJ 39.378.032/0001-60 END: AV. ANTÔNIO GIL VELOSO 1818 LOJA 01, Box 01 - PRAIA DA COSTA – VILA VELHA/ES REPRESENTANTE LEGAL: Márcia da Silva Cruz Rocha CPF 039.777.446.07 CONTATO: nilson@videobrax.com FONE: (11) 4280-1800 PROPOSTA COMERCIAL Ao PREGÃO ELETRÔNICO Nº 39/2022 – BNDES Sistemas de Videoconferência – Itens I e II: ITEM QTD ESPECIFICAÇÃO MARCA/MODELO VALOR UNIT VALOR TOTAL 126 Sistemas De Videoconferência GoPresence Teams 2a R$5.556,00 R$700.056,00 01 Par De Microfone De Expansão Para 34 Pares De Microfones De Extensão R$1.790,00 R$60.860,00 GoPresence Teams 2a TOTAL GLOBAL R$760.916,00 Declaro ter ciência e aceitar todas as exigências do Edital do Pregão em referência, bem como todas as condições de execução do objeto, propondo sua execução pelo valor global de R$760.916,00 (setecentos e sessenta mil novecentos e dezesseis reais), observado(s) o(s) valor(es) unitário(s) cotado(s) na(s) planilha(s) acima. Declara, outrossim, que o valor proposto inclui todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhistas, contribuições, transporte, viagens, seguro e insumos), necessários ao cumprimento integral do objeto. Vila Velha, 21 de novembro de 2022. MARCIA DA SILVA Assinado de forma digital por MARCIA DA SILVA CRUZ CRUZ ROCHA:03977744607 ROCHA:03977744607 Dados: 2022.11.21 16:40:11 -03''00'' _________________________________________ Márcia da Silva Cruz Rocha Representante Legal').
source_page('doc_ocs_343_2022',38,'HD SOLUÇÕES TECNOLÓGICAS LTDA CNPJ 39.378.032/0001-60 END: AV. ANTÔNIO GIL VELOSO 1818 LOJA 01, Box 01 - PRAIA DA COSTA – VILA VELHA/ES REPRESENTANTE LEGAL: Márcia da Silva Cruz Rocha CPF 039.777.446.07 CONTATO: nilson@videobrax.com FONE: (11) 4280-1800 PROPOSTA COMERCIAL Ao PREGÃO ELETRÔNICO Nº 39/2022 – BNDES Sistemas de Videoconferência – Itens I e II: ITEM QTD ESPECIFICAÇÃO MARCA/MODELO VALOR UNIT VALOR TOTAL GoPresence Teams 2ª 41 Sistemas De Videoconferência R$5.556,00 Garantia de 36 meses 02 Par De Microfone De Expansão Para R$ 247.486,00 11 Pares De Microfones De Extensão GoPresence Teams 2ª R$1.790,00 Garantia de 36 meses TOTAL GLOBAL R$ 247.486,00 Declaro ter ciência e aceitar todas as exigências do Edital do Pregão em referência, bem como todas as condições de execução do objeto, propondo sua execução pelo valor global de R$ 247.486,00 (duzentos e quarenta e sete mil quatrocentos e oitenta e seis reais), observado(s) o(s) valor(es) unitário(s) cotado(s) na(s) planilha(s) acima. Declara, outrossim, que o valor proposto inclui todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhistas, contribuições, transporte, viagens, seguro e insumos), necessários ao cumprimento integral do objeto. Vila Velha, 29 de novembro de 2022. Assinado de forma digital por MARCIA DA SILVA CRUZ MARCIA DA SILVA CRUZ ROCHA:03977744607 ROCHA:03977744607 Dados: 2022.11.29 12:17:51 -03''00'' _________________________________________ Márcia da Silva Cruz Rocha Representante Legal').
source_page('doc_ocs_343_2022',39,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO III – MATRIZ DE RISCO Categoria Descrição Consequência Medidas Alocação do Mitigadoras do Risco Risco Atraso na execução Aumento do Diligência do Contratad do objeto contratual custo do produto Contratado na o por culpa do e/ou do serviço. execução Contratado. contratual. Fatos retardadores Aumento do Planejamento Contratad ou impeditivos da custo do produto empresarial. o execução do e/ou do serviço. Contrato próprios do risco ordinário da atividade empresarial ou da Risco execução. Atinente Ao Fatos retardadores Aumento do Revisão de BNDES Tempo da ou impeditivos da custo do produto preço. Execução execução do e/ou do serviço. Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço do Contratado. 39').
source_page('doc_ocs_343_2022',40,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Alteração de Aumento ou Planejamento Contratad enquadramento diminuição do tributário. o tributário, em razão lucro do do resultado ou de Contratado. mudança da atividade empresarial, bem Risco da como por erro do Atividade Contratado na Empresarial avaliação da hipótese de incidência tributária. Variação da taxa de Aumento ou Instrumentos Contratad câmbio. diminuição do financeiros de o custo do produto proteção e/ou do serviço. cambial (hedge). Elevação dos custos Aumento do Planejamento Contratad operacionais para o custo do produto empresarial. o desenvolvimento da e/ou do serviço. atividade empresarial em geral e para a execução do objeto em particular, tais como aumento de preços de insumos, prestadores de serviço e mão de obra. 40').
source_page('doc_ocs_343_2022',41,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Responsabilização Débito ou crédito Ressarciment Contratado do BNDES por tributário ou fiscal o, pelo recolhimento (não tributário). Contratado, indevido em valor ou retenção menor ou maior que de pagamento Risco o necessário, ou e Tributário ainda de ausência compensação e Fiscal (não de recolhimento, com valores a tributário) quando devido, sem este devidos, que haja culpa do da quantia BNDES. despendida pelo BNDES. 41').
source_page('doc_ocs_343_2022',42,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO IV – TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL HD SOLUÇÕES TECNOLÓGICAS LTDA, com sede em Av. Antonio Gil Veloso nº 1818 Box 01, Praia da Costa, Vila Velha/ES, CEP nº 29.101-018, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 39.378.032/0001-60, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 343/2022, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; 42').
source_page('doc_ocs_343_2022',43,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Dados pessoais, especialmente de pessoa natural, independentemente do objeto do contrato envolver ou não o processamento de tais dados nos termos da Lei Geral de Proteção de Dados; VI. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 343/2022. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 343/2022, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 343/2022, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 343/2022, a observância do presente Termo, adotando todas 43').
source_page('doc_ocs_343_2022',44,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA OITAVA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 343/2022. DE ACORDO, _______________________________________ RESPONSÁVEL 44').
source_page('doc_ocs_343_2022',45,'Lista de Assinaturas Sistema SMD / Trâmite: 90659').
instance_of('contrato_ocs_343_2022','legal_service_agreement').
contract('contrato_ocs_343_2022').
instance_of('c343_2022_provider','agent').
plays_role('c343_2022_provider','hired_service_provider_role','contrato_ocs_343_2022').
instance_of('c343_2022_customer','agent').
plays_role('c343_2022_customer','service_customer_role','contrato_ocs_343_2022').
contract_metadata('contrato_ocs_343_2022','numero_ocs','343/2022').
contract_metadata_source('contrato_ocs_343_2022','numero_ocs','doc_ocs_343_2022',1).
contract_metadata('contrato_ocs_343_2022','numero_sap','4400005310').
contract_metadata_source('contrato_ocs_343_2022','numero_sap','doc_ocs_343_2022',1).
contract_metadata('contrato_ocs_343_2022','contratante','BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
contract_metadata_source('contrato_ocs_343_2022','contratante','doc_ocs_343_2022',1).
contract_metadata('contrato_ocs_343_2022','contratado','HD SOLUÇÕES TECNOLÓGICAS LTDA').
contract_metadata_source('contrato_ocs_343_2022','contratado','doc_ocs_343_2022',1).
contract_metadata('contrato_ocs_343_2022','tipo_contrato','CONTRATO DE FORNECIMENTO DE BENS').
contract_metadata_source('contrato_ocs_343_2022','tipo_contrato','doc_ocs_343_2022',1).
contract_metadata('contrato_ocs_343_2022','escopo','videoconference_items_i_and_ii').
contract_metadata_source('contrato_ocs_343_2022','escopo','doc_ocs_343_2022',1).
contract_metadata('contrato_ocs_343_2022','valor_maximo_centavos_brl',100840200).
contract_metadata_source('contrato_ocs_343_2022','valor_maximo_centavos_brl','doc_ocs_343_2022',3).
onboarding_scope('doc_ocs_343_2022',pages(1,23),'contract_body').
onboarding_scope('doc_ocs_343_2022',pages(24,35),'technical_specification').
et_document('et_ocs_343_2022','Contrato_OCS_343_2022.pdf','ea7369822dfd43400da5512499b77435f175c5d8c21ea6fe904eab3f01bc2cf5').
et_document_title('et_ocs_343_2022','Anexo I – Termo de Referência / Especificações Técnicas').
et_document_origin('et_ocs_343_2022','user_supplied_contract_pdf_annex').
et_document_for_contract('et_ocs_343_2022','contrato_ocs_343_2022').
et_document_pdf_pages('et_ocs_343_2022',[24,25,26,27,28,29,30,31,32,33,34,35]).
contract_source_unit('doc_ocs_343_2022',1,'preamble','CONTRATO OCS Nº 343/2022 CONTRATO SAP Nº 4400005310 CONTRATO DE FORNECIMENTO DE BENS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E HD SOLUÇÕES TECNOLÓGICAS LTDA, NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; HD SOLUÇÕES TECNOLÓGICAS LTDA, com sede em Av. Antonio Gil Veloso nº 1818 Box 01, Praia da Costa, Vila Velha/ES, CEP nº 29.101-018, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 39.378.032/0001-60, doravante denominada simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 39/2022 - BNDES, autorizado em 04/11/2022, por intermédio da IP ATI/DESET nº 31/2022, de 25/10/2022, conforme previsão orçamentária sob as rubricas n° 1750100021 e nº 31016000111, centro de custo nº BN30005000 - ATI/DESET, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
contract_source_location('doc_ocs_343_2022',1,[1]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0001','Preâmbulo','CONTRATO OCS Nº 343/2022 CONTRATO SAP Nº 4400005310 CONTRATO DE FORNECIMENTO DE BENS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E HD SOLUÇÕES TECNOLÓGICAS LTDA, NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; HD SOLUÇÕES TECNOLÓGICAS LTDA, com sede em Av. Antonio Gil Veloso nº 1818 Box 01, Praia da Costa, Vila Velha/ES, CEP nº 29.101-018, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 39.378.032/0001-60, doravante denominada simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 39/2022 - BNDES, autorizado em 04/11/2022, por intermédio da IP ATI/DESET nº 31/2022, de 25/10/2022, conforme previsão orçamentária sob as rubricas n° 1750100021 e nº 31016000111, centro de custo nº BN30005000 - ATI/DESET, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
clause_of('c343_2022_body_0001','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0001','doc_ocs_343_2022',paragraphs([1])).
contract_provenance_page('c343_2022_body_0001','doc_ocs_343_2022',pages([1])).
contract_source_unit('doc_ocs_343_2022',2,'1.cap','CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto o fornecimento de sistemas de videoconferência e microfones de extensão conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 39/2022 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_343_2022',2,[1]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0002','CLÁUSULA PRIMEIRA – OBJETO','CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto o fornecimento de sistemas de videoconferência e microfones de extensão conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 39/2022 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c343_2022_body_0002','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0002','doc_ocs_343_2022',paragraphs([2])).
contract_provenance_page('c343_2022_body_0002','doc_ocs_343_2022',pages([1])).
contract_clause('contrato_ocs_343_2022','c343_2022_norm_0001','CLÁUSULA PRIMEIRA – OBJETO','CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto o fornecimento de sistemas de videoconferência e microfones de extensão conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 39/2022 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c343_2022_norm_0001','contrato_ocs_343_2022').
contract_provenance('c343_2022_norm_0001','doc_ocs_343_2022',paragraphs([2])).
contract_provenance_page('c343_2022_norm_0001','doc_ocs_343_2022',pages([1])).
document_unit_parent('c343_2022_norm_0001','c343_2022_body_0002').
action_type('supply_it_equipment').
action_label('supply_it_equipment','supply it equipment').
contract_legal_relation('c343_2022_norm_0001','duty_to_act','c343_2022_provider','supply_it_equipment','none','general').
contract_action_target('c343_2022_norm_0001','supply_it_equipment','customer_it_equipment').
instance_of('c343_2022_lm_0001','duty_to_act').
instance_of('c343_2022_lm_0001','hsp_burden_or_lack').
legal_moment_source('c343_2022_lm_0001','c343_2022_norm_0001').
legal_moment_bearer('c343_2022_lm_0001','c343_2022_provider').
legal_moment_action('c343_2022_lm_0001','supply_it_equipment').
legal_moment_condition('c343_2022_lm_0001','none').
legal_moment_part_of_agreement('c343_2022_lm_0001','contrato_ocs_343_2022').
legal_relation_instance('c343_2022_norm_0001','duty_to_act','c343_2022_provider','supply_it_equipment').
contract_clause('contrato_ocs_343_2022','c343_2022_norm_0002','CLÁUSULA PRIMEIRA – OBJETO','CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto o fornecimento de sistemas de videoconferência e microfones de extensão conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 39/2022 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c343_2022_norm_0002','contrato_ocs_343_2022').
contract_provenance('c343_2022_norm_0002','doc_ocs_343_2022',paragraphs([2])).
contract_provenance_page('c343_2022_norm_0002','doc_ocs_343_2022',pages([1])).
document_unit_parent('c343_2022_norm_0002','c343_2022_body_0002').
action_type('supply_videoconference_equipment_and_expansion_microphones').
action_label('supply_videoconference_equipment_and_expansion_microphones','supply videoconference equipment and expansion microphones').
contract_legal_relation('c343_2022_norm_0002','duty_to_act','c343_2022_provider','supply_videoconference_equipment_and_expansion_microphones','none','general').
contract_action_target('c343_2022_norm_0002','supply_videoconference_equipment_and_expansion_microphones','customer_videoconference_equipment').
instance_of('c343_2022_lm_0002','duty_to_act').
instance_of('c343_2022_lm_0002','hsp_burden_or_lack').
legal_moment_source('c343_2022_lm_0002','c343_2022_norm_0002').
legal_moment_bearer('c343_2022_lm_0002','c343_2022_provider').
legal_moment_action('c343_2022_lm_0002','supply_videoconference_equipment_and_expansion_microphones').
legal_moment_condition('c343_2022_lm_0002','none').
legal_moment_part_of_agreement('c343_2022_lm_0002','contrato_ocs_343_2022').
legal_relation_instance('c343_2022_norm_0002','duty_to_act','c343_2022_provider','supply_videoconference_equipment_and_expansion_microphones').
contract_source_unit('doc_ocs_343_2022',3,'2.cap','CLÁUSULA SEGUNDA – VIGÊNCIA O presente Contrato terá duração de 6 (seis) meses, a contar da data de sua assinatura.').
contract_source_location('doc_ocs_343_2022',3,[2]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0003','CLÁUSULA SEGUNDA – VIGÊNCIA','CLÁUSULA SEGUNDA – VIGÊNCIA O presente Contrato terá duração de 6 (seis) meses, a contar da data de sua assinatura.').
clause_of('c343_2022_body_0003','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0003','doc_ocs_343_2022',paragraphs([3])).
contract_provenance_page('c343_2022_body_0003','doc_ocs_343_2022',pages([2])).
contract_source_unit('doc_ocs_343_2022',4,'3.cap','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_343_2022',4,[2]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0004','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c343_2022_body_0004','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0004','doc_ocs_343_2022',paragraphs([4])).
contract_provenance_page('c343_2022_body_0004','doc_ocs_343_2022',pages([2])).
contract_source_unit('doc_ocs_343_2022',5,'4.cap','CLÁUSULA QUARTA – AJUSTES DE PAGAMENTOS O atraso na entrega dos equipamentos acarretará a aplicação dos índices de redução do preço, previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
contract_source_location('doc_ocs_343_2022',5,[2]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0005','CLÁUSULA QUARTA – AJUSTES DE PAGAMENTOS','CLÁUSULA QUARTA – AJUSTES DE PAGAMENTOS O atraso na entrega dos equipamentos acarretará a aplicação dos índices de redução do preço, previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
clause_of('c343_2022_body_0005','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0005','doc_ocs_343_2022',paragraphs([5])).
contract_provenance_page('c343_2022_body_0005','doc_ocs_343_2022',pages([2])).
contract_source_unit('doc_ocs_343_2022',6,'5.cap','CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO O BNDES efetuará o recebimento do objeto, através da Comissão de Recebimento, mencionada na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_343_2022',6,[2]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0006','CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO O BNDES efetuará o recebimento do objeto, através da Comissão de Recebimento, mencionada na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c343_2022_body_0006','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0006','doc_ocs_343_2022',paragraphs([6])).
contract_provenance_page('c343_2022_body_0006','doc_ocs_343_2022',pages([2])).
contract_source_unit('doc_ocs_343_2022',7,'6.cap','CLÁUSULA SEXTA – GARANTIA DOS BENS FORNECIDOS A garantia será de 36 (trinta e seis) meses (itens I e II), contados do recebimento definitivo dos bens em questão, salvo se a proposta (Anexo II deste Contrato) previr prazo maior, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_343_2022',7,[2]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0007','CLÁUSULA SEXTA – GARANTIA DOS BENS FORNECIDOS','CLÁUSULA SEXTA – GARANTIA DOS BENS FORNECIDOS A garantia será de 36 (trinta e seis) meses (itens I e II), contados do recebimento definitivo dos bens em questão, salvo se a proposta (Anexo II deste Contrato) previr prazo maior, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c343_2022_body_0007','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0007','doc_ocs_343_2022',paragraphs([7])).
contract_provenance_page('c343_2022_body_0007','doc_ocs_343_2022',pages([2])).
contract_source_unit('doc_ocs_343_2022',8,'6.Parágrafo Primeiro','Parágrafo Primeiro A garantia ocorrerá sem nenhum ônus para o BNDES e será prestada sob responsabilidade do CONTRATADO, inclusive quando for necessário o transporte dos bens ou ainda o traslado e a hospedagem de técnicos do CONTRATADO ou qualquer outro tipo de serviço necessário para o cumprimento da garantia.').
contract_source_location('doc_ocs_343_2022',8,[2]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0008','CLÁUSULA SEXTA – GARANTIA DOS BENS FORNECIDOS – Parágrafo Primeiro','Parágrafo Primeiro A garantia ocorrerá sem nenhum ônus para o BNDES e será prestada sob responsabilidade do CONTRATADO, inclusive quando for necessário o transporte dos bens ou ainda o traslado e a hospedagem de técnicos do CONTRATADO ou qualquer outro tipo de serviço necessário para o cumprimento da garantia.').
clause_of('c343_2022_body_0008','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0008','doc_ocs_343_2022',paragraphs([8])).
contract_provenance_page('c343_2022_body_0008','doc_ocs_343_2022',pages([2])).
contract_clause('contrato_ocs_343_2022','c343_2022_norm_0003','CLÁUSULA SEXTA – GARANTIA DOS BENS FORNECIDOS – Parágrafo Primeiro','Parágrafo Primeiro A garantia ocorrerá sem nenhum ônus para o BNDES e será prestada sob responsabilidade do CONTRATADO, inclusive quando for necessário o transporte dos bens ou ainda o traslado e a hospedagem de técnicos do CONTRATADO ou qualquer outro tipo de serviço necessário para o cumprimento da garantia.').
clause_of('c343_2022_norm_0003','contrato_ocs_343_2022').
contract_provenance('c343_2022_norm_0003','doc_ocs_343_2022',paragraphs([8])).
contract_provenance_page('c343_2022_norm_0003','doc_ocs_343_2022',pages([2])).
document_unit_parent('c343_2022_norm_0003','c343_2022_body_0008').
action_type('provide_warranty_without_additional_customer_cost').
action_label('provide_warranty_without_additional_customer_cost','provide warranty without additional customer cost').
contract_legal_relation('c343_2022_norm_0003','duty_to_act','c343_2022_provider','provide_warranty_without_additional_customer_cost','none','general').
contract_action_target('c343_2022_norm_0003','provide_warranty_without_additional_customer_cost','customer_it_equipment').
instance_of('c343_2022_lm_0003','duty_to_act').
instance_of('c343_2022_lm_0003','hsp_burden_or_lack').
legal_moment_source('c343_2022_lm_0003','c343_2022_norm_0003').
legal_moment_bearer('c343_2022_lm_0003','c343_2022_provider').
legal_moment_action('c343_2022_lm_0003','provide_warranty_without_additional_customer_cost').
legal_moment_condition('c343_2022_lm_0003','none').
legal_moment_part_of_agreement('c343_2022_lm_0003','contrato_ocs_343_2022').
legal_relation_instance('c343_2022_norm_0003','duty_to_act','c343_2022_provider','provide_warranty_without_additional_customer_cost').
contract_source_unit('doc_ocs_343_2022',9,'6.Parágrafo Segundo','Parágrafo Segundo O CONTRATADO deverá solucionar todos os vícios e defeitos apresentados pelos bens, dentro do período de garantia, no prazo de 15 dias úteis (itens I e II) após a abertura do chamado, podendo substitui-los por outros bens, novos e perfeitos, que atendam às mesmas especificações estipuladas neste Contrato e em seus Anexos, no mesmo prazo para o conserto.').
contract_source_location('doc_ocs_343_2022',9,[2,3]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0009','CLÁUSULA SEXTA – GARANTIA DOS BENS FORNECIDOS – Parágrafo Segundo','Parágrafo Segundo O CONTRATADO deverá solucionar todos os vícios e defeitos apresentados pelos bens, dentro do período de garantia, no prazo de 15 dias úteis (itens I e II) após a abertura do chamado, podendo substitui-los por outros bens, novos e perfeitos, que atendam às mesmas especificações estipuladas neste Contrato e em seus Anexos, no mesmo prazo para o conserto.').
clause_of('c343_2022_body_0009','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0009','doc_ocs_343_2022',paragraphs([9])).
contract_provenance_page('c343_2022_body_0009','doc_ocs_343_2022',pages([2,3])).
contract_clause('contrato_ocs_343_2022','c343_2022_norm_0004','CLÁUSULA SEXTA – GARANTIA DOS BENS FORNECIDOS – Parágrafo Segundo','Parágrafo Segundo O CONTRATADO deverá solucionar todos os vícios e defeitos apresentados pelos bens, dentro do período de garantia, no prazo de 15 dias úteis (itens I e II) após a abertura do chamado, podendo substitui-los por outros bens, novos e perfeitos, que atendam às mesmas especificações estipuladas neste Contrato e em seus Anexos, no mesmo prazo para o conserto.').
clause_of('c343_2022_norm_0004','contrato_ocs_343_2022').
contract_provenance('c343_2022_norm_0004','doc_ocs_343_2022',paragraphs([9])).
contract_provenance_page('c343_2022_norm_0004','doc_ocs_343_2022',pages([2,3])).
document_unit_parent('c343_2022_norm_0004','c343_2022_body_0009').
action_type('remedy_defective_supplied_goods').
action_label('remedy_defective_supplied_goods','remedy defective supplied goods').
contract_legal_relation('c343_2022_norm_0004','duty_to_act','c343_2022_provider','remedy_defective_supplied_goods','if_defect_during_warranty','general').
contract_action_target('c343_2022_norm_0004','remedy_defective_supplied_goods','customer_it_equipment').
instance_of('c343_2022_lm_0004','duty_to_act').
instance_of('c343_2022_lm_0004','hsp_burden_or_lack').
legal_moment_source('c343_2022_lm_0004','c343_2022_norm_0004').
legal_moment_bearer('c343_2022_lm_0004','c343_2022_provider').
legal_moment_action('c343_2022_lm_0004','remedy_defective_supplied_goods').
legal_moment_condition('c343_2022_lm_0004','if_defect_during_warranty').
legal_moment_part_of_agreement('c343_2022_lm_0004','contrato_ocs_343_2022').
contract_source_unit('doc_ocs_343_2022',10,'7.cap','CLÁUSULA SÉTIMA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 1.008.402,00 (um milhão, oito mil, quatrocentos e dois reais), conforme propostas apresentadas para os Grupos 1 e 2 (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento:').
contract_source_location('doc_ocs_343_2022',10,[3]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0010','CLÁUSULA SÉTIMA – PREÇO','CLÁUSULA SÉTIMA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 1.008.402,00 (um milhão, oito mil, quatrocentos e dois reais), conforme propostas apresentadas para os Grupos 1 e 2 (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento:').
clause_of('c343_2022_body_0010','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0010','doc_ocs_343_2022',paragraphs([10])).
contract_provenance_page('c343_2022_body_0010','doc_ocs_343_2022',pages([3])).
contract_clause('contrato_ocs_343_2022','c343_2022_norm_0005','CLÁUSULA SÉTIMA – PREÇO','CLÁUSULA SÉTIMA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 1.008.402,00 (um milhão, oito mil, quatrocentos e dois reais), conforme propostas apresentadas para os Grupos 1 e 2 (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento:').
clause_of('c343_2022_norm_0005','contrato_ocs_343_2022').
contract_provenance('c343_2022_norm_0005','doc_ocs_343_2022',paragraphs([10])).
contract_provenance_page('c343_2022_norm_0005','doc_ocs_343_2022',pages([3])).
document_unit_parent('c343_2022_norm_0005','c343_2022_body_0010').
action_type('pay_contract_price').
action_label('pay_contract_price','pay contract price').
contract_legal_relation('c343_2022_norm_0005','duty_to_act','c343_2022_customer','pay_contract_price','after_contract_performance','general').
contract_action_target('c343_2022_norm_0005','pay_contract_price','contract_price').
instance_of('c343_2022_lm_0005','duty_to_act').
instance_of('c343_2022_lm_0005','sc_burden_or_lack').
legal_moment_source('c343_2022_lm_0005','c343_2022_norm_0005').
legal_moment_bearer('c343_2022_lm_0005','c343_2022_customer').
legal_moment_action('c343_2022_lm_0005','pay_contract_price').
legal_moment_condition('c343_2022_lm_0005','after_contract_performance').
legal_moment_part_of_agreement('c343_2022_lm_0005','contrato_ocs_343_2022').
contract_source_unit('doc_ocs_343_2022',11,'7.Parágrafo Primeiro','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
contract_source_location('doc_ocs_343_2022',11,[3]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0011','CLÁUSULA SÉTIMA – PREÇO – Parágrafo Primeiro','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
clause_of('c343_2022_body_0011','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0011','doc_ocs_343_2022',paragraphs([11])).
contract_provenance_page('c343_2022_body_0011','doc_ocs_343_2022',pages([3])).
contract_source_unit('doc_ocs_343_2022',12,'7.Parágrafo Segundo','Parágrafo Segundo Na hipótese de o objeto ser parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
contract_source_location('doc_ocs_343_2022',12,[3]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0012','CLÁUSULA SÉTIMA – PREÇO – Parágrafo Segundo','Parágrafo Segundo Na hipótese de o objeto ser parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
clause_of('c343_2022_body_0012','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0012','doc_ocs_343_2022',paragraphs([12])).
contract_provenance_page('c343_2022_body_0012','doc_ocs_343_2022',pages([3])).
contract_source_unit('doc_ocs_343_2022',13,'7.Parágrafo Terceiro','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
contract_source_location('doc_ocs_343_2022',13,[3]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0013','CLÁUSULA SÉTIMA – PREÇO – Parágrafo Terceiro','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
clause_of('c343_2022_body_0013','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0013','doc_ocs_343_2022',paragraphs([13])).
contract_provenance_page('c343_2022_body_0013','doc_ocs_343_2022',pages([3])).
contract_source_unit('doc_ocs_343_2022',14,'7.Parágrafo Quarto','Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo, conforme o caso:').
contract_source_location('doc_ocs_343_2022',14,[3]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0014','CLÁUSULA SÉTIMA – PREÇO – Parágrafo Quarto','Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo, conforme o caso:').
clause_of('c343_2022_body_0014','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0014','doc_ocs_343_2022',paragraphs([14])).
contract_provenance_page('c343_2022_body_0014','doc_ocs_343_2022',pages([3])).
contract_source_unit('doc_ocs_343_2022',15,'7.Parágrafo Quarto.I','I. complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato; ou').
contract_source_location('doc_ocs_343_2022',15,[3]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0015','CLÁUSULA SÉTIMA – PREÇO – Parágrafo Quarto – I','I. complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato; ou').
clause_of('c343_2022_body_0015','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0015','doc_ocs_343_2022',paragraphs([15])).
contract_provenance_page('c343_2022_body_0015','doc_ocs_343_2022',pages([3])).
contract_source_unit('doc_ocs_343_2022',16,'7.Parágrafo Quarto.II','II. reverter o excedente como lucro, sendo facultada ao BNDES a promoção de negociação com vistas a eventual prorrogação contratual.').
contract_source_location('doc_ocs_343_2022',16,[3]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0016','CLÁUSULA SÉTIMA – PREÇO – Parágrafo Quarto – II','II. reverter o excedente como lucro, sendo facultada ao BNDES a promoção de negociação com vistas a eventual prorrogação contratual.').
clause_of('c343_2022_body_0016','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0016','doc_ocs_343_2022',paragraphs([16])).
contract_provenance_page('c343_2022_body_0016','doc_ocs_343_2022',pages([3])).
contract_source_unit('doc_ocs_343_2022',17,'8.cap','CLÁUSULA OITAVA – PAGAMENTO O BNDES efetuará o pagamento referente ao objeto deste Contrato, em parcela única, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
contract_source_location('doc_ocs_343_2022',17,[3,4]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0017','CLÁUSULA OITAVA – PAGAMENTO','CLÁUSULA OITAVA – PAGAMENTO O BNDES efetuará o pagamento referente ao objeto deste Contrato, em parcela única, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
clause_of('c343_2022_body_0017','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0017','doc_ocs_343_2022',paragraphs([17])).
contract_provenance_page('c343_2022_body_0017','doc_ocs_343_2022',pages([3,4])).
contract_source_unit('doc_ocs_343_2022',18,'8.Parágrafo Primeiro','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte do fornecimento do bem.').
contract_source_location('doc_ocs_343_2022',18,[4]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0018','CLÁUSULA OITAVA – PAGAMENTO – Parágrafo Primeiro','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte do fornecimento do bem.').
clause_of('c343_2022_body_0018','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0018','doc_ocs_343_2022',paragraphs([18])).
contract_provenance_page('c343_2022_body_0018','doc_ocs_343_2022',pages([4])).
contract_source_unit('doc_ocs_343_2022',19,'8.Parágrafo Segundo','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
contract_source_location('doc_ocs_343_2022',19,[4]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0019','CLÁUSULA OITAVA – PAGAMENTO – Parágrafo Segundo','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
clause_of('c343_2022_body_0019','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0019','doc_ocs_343_2022',paragraphs([19])).
contract_provenance_page('c343_2022_body_0019','doc_ocs_343_2022',pages([4])).
contract_source_unit('doc_ocs_343_2022',20,'8.Parágrafo Terceiro','Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
contract_source_location('doc_ocs_343_2022',20,[4]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0020','CLÁUSULA OITAVA – PAGAMENTO – Parágrafo Terceiro','Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
clause_of('c343_2022_body_0020','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0020','doc_ocs_343_2022',paragraphs([20])).
contract_provenance_page('c343_2022_body_0020','doc_ocs_343_2022',pages([4])).
contract_source_unit('doc_ocs_343_2022',21,'8.Parágrafo Quarto','Parágrafo Quarto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
contract_source_location('doc_ocs_343_2022',21,[4]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0021','CLÁUSULA OITAVA – PAGAMENTO – Parágrafo Quarto','Parágrafo Quarto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
clause_of('c343_2022_body_0021','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0021','doc_ocs_343_2022',paragraphs([21])).
contract_provenance_page('c343_2022_body_0021','doc_ocs_343_2022',pages([4])).
contract_source_unit('doc_ocs_343_2022',22,'8.Parágrafo Quinto','Parágrafo Quinto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
contract_source_location('doc_ocs_343_2022',22,[4]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0022','CLÁUSULA OITAVA – PAGAMENTO – Parágrafo Quinto','Parágrafo Quinto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
clause_of('c343_2022_body_0022','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0022','doc_ocs_343_2022',paragraphs([22])).
contract_provenance_page('c343_2022_body_0022','doc_ocs_343_2022',pages([4])).
contract_source_unit('doc_ocs_343_2022',23,'8.Parágrafo Quinto.I','I. número da Ordem de Compra/Serviço – OCS;').
contract_source_location('doc_ocs_343_2022',23,[5]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0023','CLÁUSULA OITAVA – PAGAMENTO – Parágrafo Quinto – I','I. número da Ordem de Compra/Serviço – OCS;').
clause_of('c343_2022_body_0023','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0023','doc_ocs_343_2022',paragraphs([23])).
contract_provenance_page('c343_2022_body_0023','doc_ocs_343_2022',pages([5])).
contract_source_unit('doc_ocs_343_2022',24,'8.Parágrafo Quinto.II','II. número SAP do Contrato;').
contract_source_location('doc_ocs_343_2022',24,[5]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0024','CLÁUSULA OITAVA – PAGAMENTO – Parágrafo Quinto – II','II. número SAP do Contrato;').
clause_of('c343_2022_body_0024','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0024','doc_ocs_343_2022',paragraphs([24])).
contract_provenance_page('c343_2022_body_0024','doc_ocs_343_2022',pages([5])).
contract_source_unit('doc_ocs_343_2022',25,'8.Parágrafo Quinto.III','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_343_2022',25,[5]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0025','CLÁUSULA OITAVA – PAGAMENTO – Parágrafo Quinto – III','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
clause_of('c343_2022_body_0025','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0025','doc_ocs_343_2022',paragraphs([25])).
contract_provenance_page('c343_2022_body_0025','doc_ocs_343_2022',pages([5])).
contract_source_unit('doc_ocs_343_2022',26,'8.Parágrafo Quinto.IV','IV. descrição detalhada do objeto executado e dos respectivos valores;').
contract_source_location('doc_ocs_343_2022',26,[5]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0026','CLÁUSULA OITAVA – PAGAMENTO – Parágrafo Quinto – IV','IV. descrição detalhada do objeto executado e dos respectivos valores;').
clause_of('c343_2022_body_0026','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0026','doc_ocs_343_2022',paragraphs([26])).
contract_provenance_page('c343_2022_body_0026','doc_ocs_343_2022',pages([5])).
contract_source_unit('doc_ocs_343_2022',27,'8.Parágrafo Quinto.V','V. período de referência da execução do objeto;').
contract_source_location('doc_ocs_343_2022',27,[5]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0027','CLÁUSULA OITAVA – PAGAMENTO – Parágrafo Quinto – V','V. período de referência da execução do objeto;').
clause_of('c343_2022_body_0027','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0027','doc_ocs_343_2022',paragraphs([27])).
contract_provenance_page('c343_2022_body_0027','doc_ocs_343_2022',pages([5])).
contract_source_unit('doc_ocs_343_2022',28,'8.Parágrafo Quinto.VI','VI. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
contract_source_location('doc_ocs_343_2022',28,[5]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0028','CLÁUSULA OITAVA – PAGAMENTO – Parágrafo Quinto – VI','VI. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
clause_of('c343_2022_body_0028','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0028','doc_ocs_343_2022',paragraphs([28])).
contract_provenance_page('c343_2022_body_0028','doc_ocs_343_2022',pages([5])).
contract_source_unit('doc_ocs_343_2022',29,'8.Parágrafo Quinto.VII','VII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_343_2022',29,[5]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0029','CLÁUSULA OITAVA – PAGAMENTO – Parágrafo Quinto – VII','VII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
clause_of('c343_2022_body_0029','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0029','doc_ocs_343_2022',paragraphs([29])).
contract_provenance_page('c343_2022_body_0029','doc_ocs_343_2022',pages([5])).
contract_source_unit('doc_ocs_343_2022',30,'8.Parágrafo Quinto.VIII','VIII. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
contract_source_location('doc_ocs_343_2022',30,[5]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0030','CLÁUSULA OITAVA – PAGAMENTO – Parágrafo Quinto – VIII','VIII. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
clause_of('c343_2022_body_0030','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0030','doc_ocs_343_2022',paragraphs([30])).
contract_provenance_page('c343_2022_body_0030','doc_ocs_343_2022',pages([5])).
contract_source_unit('doc_ocs_343_2022',31,'8.Parágrafo Quinto.IX','IX. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
contract_source_location('doc_ocs_343_2022',31,[5]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0031','CLÁUSULA OITAVA – PAGAMENTO – Parágrafo Quinto – IX','IX. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
clause_of('c343_2022_body_0031','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0031','doc_ocs_343_2022',paragraphs([31])).
contract_provenance_page('c343_2022_body_0031','doc_ocs_343_2022',pages([5])).
contract_source_unit('doc_ocs_343_2022',32,'8.Parágrafo Quinto.X','X. CNPJ do tomador do serviço: 33.657.248/0001-89;').
contract_source_location('doc_ocs_343_2022',32,[5]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0032','CLÁUSULA OITAVA – PAGAMENTO – Parágrafo Quinto – X','X. CNPJ do tomador do serviço: 33.657.248/0001-89;').
clause_of('c343_2022_body_0032','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0032','doc_ocs_343_2022',paragraphs([32])).
contract_provenance_page('c343_2022_body_0032','doc_ocs_343_2022',pages([5])).
contract_source_unit('doc_ocs_343_2022',33,'8.Parágrafo Quinto.XI','XI. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
contract_source_location('doc_ocs_343_2022',33,[5]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0033','CLÁUSULA OITAVA – PAGAMENTO – Parágrafo Quinto – XI','XI. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
clause_of('c343_2022_body_0033','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0033','doc_ocs_343_2022',paragraphs([33])).
contract_provenance_page('c343_2022_body_0033','doc_ocs_343_2022',pages([5])).
contract_source_unit('doc_ocs_343_2022',34,'8.Parágrafo Quinto.XII','XII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
contract_source_location('doc_ocs_343_2022',34,[5]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0034','CLÁUSULA OITAVA – PAGAMENTO – Parágrafo Quinto – XII','XII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
clause_of('c343_2022_body_0034','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0034','doc_ocs_343_2022',paragraphs([34])).
contract_provenance_page('c343_2022_body_0034','doc_ocs_343_2022',pages([5])).
contract_source_unit('doc_ocs_343_2022',35,'8.Parágrafo Quinto.XIII','XIII. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
contract_source_location('doc_ocs_343_2022',35,[5]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0035','CLÁUSULA OITAVA – PAGAMENTO – Parágrafo Quinto – XIII','XIII. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
clause_of('c343_2022_body_0035','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0035','doc_ocs_343_2022',paragraphs([35])).
contract_provenance_page('c343_2022_body_0035','doc_ocs_343_2022',pages([5])).
contract_source_unit('doc_ocs_343_2022',36,'8.Parágrafo Quinto.XIV','XIV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
contract_source_location('doc_ocs_343_2022',36,[5]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0036','CLÁUSULA OITAVA – PAGAMENTO – Parágrafo Quinto – XIV','XIV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
clause_of('c343_2022_body_0036','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0036','doc_ocs_343_2022',paragraphs([36])).
contract_provenance_page('c343_2022_body_0036','doc_ocs_343_2022',pages([5])).
contract_source_unit('doc_ocs_343_2022',37,'8.Parágrafo Sexto','Parágrafo Sexto Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
contract_source_location('doc_ocs_343_2022',37,[5]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0037','CLÁUSULA OITAVA – PAGAMENTO – Parágrafo Sexto','Parágrafo Sexto Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
clause_of('c343_2022_body_0037','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0037','doc_ocs_343_2022',paragraphs([37])).
contract_provenance_page('c343_2022_body_0037','doc_ocs_343_2022',pages([5])).
contract_source_unit('doc_ocs_343_2022',38,'8.Parágrafo Sétimo','Parágrafo Sétimo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Estado diferente daquele onde se localiza o estabelecimento do BNDES adquirente do bem e destinatário da cobrança, deverá considerar a condição de não contribuinte do BNDES na emissão da nota fiscal e no recolhimento do diferencial de alíquota do ICMS, se houver.').
contract_source_location('doc_ocs_343_2022',38,[5]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0038','CLÁUSULA OITAVA – PAGAMENTO – Parágrafo Sétimo','Parágrafo Sétimo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Estado diferente daquele onde se localiza o estabelecimento do BNDES adquirente do bem e destinatário da cobrança, deverá considerar a condição de não contribuinte do BNDES na emissão da nota fiscal e no recolhimento do diferencial de alíquota do ICMS, se houver.').
clause_of('c343_2022_body_0038','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0038','doc_ocs_343_2022',paragraphs([38])).
contract_provenance_page('c343_2022_body_0038','doc_ocs_343_2022',pages([5])).
contract_source_unit('doc_ocs_343_2022',39,'8.Parágrafo Oitavo','Parágrafo Oitavo O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Estado onde o CONTRATADO esteja estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
contract_source_location('doc_ocs_343_2022',39,[6]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0039','CLÁUSULA OITAVA – PAGAMENTO – Parágrafo Oitavo','Parágrafo Oitavo O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Estado onde o CONTRATADO esteja estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
clause_of('c343_2022_body_0039','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0039','doc_ocs_343_2022',paragraphs([39])).
contract_provenance_page('c343_2022_body_0039','doc_ocs_343_2022',pages([6])).
contract_source_unit('doc_ocs_343_2022',40,'8.Parágrafo Nono','Parágrafo Nono Ao documento fiscal ou equivalente legal deverão ser anexados:').
contract_source_location('doc_ocs_343_2022',40,[6]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0040','CLÁUSULA OITAVA – PAGAMENTO – Parágrafo Nono','Parágrafo Nono Ao documento fiscal ou equivalente legal deverão ser anexados:').
clause_of('c343_2022_body_0040','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0040','doc_ocs_343_2022',paragraphs([40])).
contract_provenance_page('c343_2022_body_0040','doc_ocs_343_2022',pages([6])).
contract_source_unit('doc_ocs_343_2022',41,'8.Parágrafo Nono.I','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
contract_source_location('doc_ocs_343_2022',41,[6]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0041','CLÁUSULA OITAVA – PAGAMENTO – Parágrafo Nono – I','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
clause_of('c343_2022_body_0041','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0041','doc_ocs_343_2022',paragraphs([41])).
contract_provenance_page('c343_2022_body_0041','doc_ocs_343_2022',pages([6])).
contract_source_unit('doc_ocs_343_2022',42,'8.Parágrafo Nono.II','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
contract_source_location('doc_ocs_343_2022',42,[6]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0042','CLÁUSULA OITAVA – PAGAMENTO – Parágrafo Nono – II','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
clause_of('c343_2022_body_0042','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0042','doc_ocs_343_2022',paragraphs([42])).
contract_provenance_page('c343_2022_body_0042','doc_ocs_343_2022',pages([6])).
contract_source_unit('doc_ocs_343_2022',43,'8.Parágrafo Nono.III','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
contract_source_location('doc_ocs_343_2022',43,[6]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0043','CLÁUSULA OITAVA – PAGAMENTO – Parágrafo Nono – III','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
clause_of('c343_2022_body_0043','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0043','doc_ocs_343_2022',paragraphs([43])).
contract_provenance_page('c343_2022_body_0043','doc_ocs_343_2022',pages([6])).
contract_source_unit('doc_ocs_343_2022',44,'8.Parágrafo Nono.IV','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado.').
contract_source_location('doc_ocs_343_2022',44,[6]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0044','CLÁUSULA OITAVA – PAGAMENTO – Parágrafo Nono – IV','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado.').
clause_of('c343_2022_body_0044','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0044','doc_ocs_343_2022',paragraphs([44])).
contract_provenance_page('c343_2022_body_0044','doc_ocs_343_2022',pages([6])).
contract_source_unit('doc_ocs_343_2022',45,'8.Parágrafo Décimo','Parágrafo Décimo Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
contract_source_location('doc_ocs_343_2022',45,[6]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0045','CLÁUSULA OITAVA – PAGAMENTO – Parágrafo Décimo','Parágrafo Décimo Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
clause_of('c343_2022_body_0045','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0045','doc_ocs_343_2022',paragraphs([45])).
contract_provenance_page('c343_2022_body_0045','doc_ocs_343_2022',pages([6])).
contract_source_unit('doc_ocs_343_2022',46,'8.Parágrafo Décimo Primeiro','Parágrafo Décimo Primeiro Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
contract_source_location('doc_ocs_343_2022',46,[6]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0046','CLÁUSULA OITAVA – PAGAMENTO – Parágrafo Décimo Primeiro','Parágrafo Décimo Primeiro Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
clause_of('c343_2022_body_0046','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0046','doc_ocs_343_2022',paragraphs([46])).
contract_provenance_page('c343_2022_body_0046','doc_ocs_343_2022',pages([6])).
contract_source_unit('doc_ocs_343_2022',47,'8.Parágrafo Décimo Segundo','Parágrafo Décimo Segundo Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
contract_source_location('doc_ocs_343_2022',47,[6]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0047','CLÁUSULA OITAVA – PAGAMENTO – Parágrafo Décimo Segundo','Parágrafo Décimo Segundo Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
clause_of('c343_2022_body_0047','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0047','doc_ocs_343_2022',paragraphs([47])).
contract_provenance_page('c343_2022_body_0047','doc_ocs_343_2022',pages([6])).
contract_source_unit('doc_ocs_343_2022',48,'8.Parágrafo Décimo Terceiro','Parágrafo Décimo Terceiro Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
contract_source_location('doc_ocs_343_2022',48,[7]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0048','CLÁUSULA OITAVA – PAGAMENTO – Parágrafo Décimo Terceiro','Parágrafo Décimo Terceiro Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
clause_of('c343_2022_body_0048','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0048','doc_ocs_343_2022',paragraphs([48])).
contract_provenance_page('c343_2022_body_0048','doc_ocs_343_2022',pages([7])).
contract_source_unit('doc_ocs_343_2022',49,'9.cap','CLÁUSULA NONA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO Considerando o prazo de vigência do presente Contrato, não se admite reajuste ou repactuação de preços, devendo o CONTRATADO arcar com eventuais elevações dos custos decorrentes de fatores ordinários, tais como alterações de acordo ou convenção coletiva de trabalho.').
contract_source_location('doc_ocs_343_2022',49,[7]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0049','CLÁUSULA NONA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','CLÁUSULA NONA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO Considerando o prazo de vigência do presente Contrato, não se admite reajuste ou repactuação de preços, devendo o CONTRATADO arcar com eventuais elevações dos custos decorrentes de fatores ordinários, tais como alterações de acordo ou convenção coletiva de trabalho.').
clause_of('c343_2022_body_0049','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0049','doc_ocs_343_2022',paragraphs([49])).
contract_provenance_page('c343_2022_body_0049','doc_ocs_343_2022',pages([7])).
contract_source_unit('doc_ocs_343_2022',50,'9.Parágrafo Primeiro','Parágrafo Primeiro O BNDES e o CONTRATADO têm direito à revisão de preços, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, desde que ocorra fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
contract_source_location('doc_ocs_343_2022',50,[7]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0050','CLÁUSULA NONA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Primeiro','Parágrafo Primeiro O BNDES e o CONTRATADO têm direito à revisão de preços, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, desde que ocorra fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
clause_of('c343_2022_body_0050','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0050','doc_ocs_343_2022',paragraphs([50])).
contract_provenance_page('c343_2022_body_0050','doc_ocs_343_2022',pages([7])).
contract_source_unit('doc_ocs_343_2022',51,'9.Parágrafo Primeiro.I','I. a revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO. Neste último caso, o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
contract_source_location('doc_ocs_343_2022',51,[7]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0051','CLÁUSULA NONA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Primeiro – I','I. a revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO. Neste último caso, o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
clause_of('c343_2022_body_0051','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0051','doc_ocs_343_2022',paragraphs([51])).
contract_provenance_page('c343_2022_body_0051','doc_ocs_343_2022',pages([7])).
contract_source_unit('doc_ocs_343_2022',52,'9.Parágrafo Primeiro.II','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta e do momento do pedido da revisão; e').
contract_source_location('doc_ocs_343_2022',52,[7]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0052','CLÁUSULA NONA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Primeiro – II','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta e do momento do pedido da revisão; e').
clause_of('c343_2022_body_0052','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0052','doc_ocs_343_2022',paragraphs([52])).
contract_provenance_page('c343_2022_body_0052','doc_ocs_343_2022',pages([7])).
contract_source_unit('doc_ocs_343_2022',53,'9.Parágrafo Primeiro.III','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
contract_source_location('doc_ocs_343_2022',53,[7]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0053','CLÁUSULA NONA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Primeiro – III','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
clause_of('c343_2022_body_0053','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0053','doc_ocs_343_2022',paragraphs([53])).
contract_provenance_page('c343_2022_body_0053','doc_ocs_343_2022',pages([7])).
contract_source_unit('doc_ocs_343_2022',54,'9.Parágrafo Segundo','Parágrafo Segundo O CONTRATADO deverá solicitar a revisão de preços até o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
contract_source_location('doc_ocs_343_2022',54,[8]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0054','CLÁUSULA NONA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Segundo','Parágrafo Segundo O CONTRATADO deverá solicitar a revisão de preços até o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
clause_of('c343_2022_body_0054','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0054','doc_ocs_343_2022',paragraphs([54])).
contract_provenance_page('c343_2022_body_0054','doc_ocs_343_2022',pages([8])).
contract_source_unit('doc_ocs_343_2022',55,'9.Parágrafo Segundo.I','I. caso o fato gerador da revisão de preços ocorra com antecedência inferior a 60 (sessenta) dias do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador, para solicitar a revisão de preços;').
contract_source_location('doc_ocs_343_2022',55,[8]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0055','CLÁUSULA NONA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Segundo – I','I. caso o fato gerador da revisão de preços ocorra com antecedência inferior a 60 (sessenta) dias do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador, para solicitar a revisão de preços;').
clause_of('c343_2022_body_0055','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0055','doc_ocs_343_2022',paragraphs([55])).
contract_provenance_page('c343_2022_body_0055','doc_ocs_343_2022',pages([8])).
contract_source_unit('doc_ocs_343_2022',56,'9.Parágrafo Segundo.II','II. o BNDES deverá analisar o pedido de revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
contract_source_location('doc_ocs_343_2022',56,[8]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0056','CLÁUSULA NONA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Segundo – II','II. o BNDES deverá analisar o pedido de revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
clause_of('c343_2022_body_0056','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0056','doc_ocs_343_2022',paragraphs([56])).
contract_provenance_page('c343_2022_body_0056','doc_ocs_343_2022',pages([8])).
contract_source_unit('doc_ocs_343_2022',57,'9.Parágrafo Segundo.III','III. caso o CONTRATADO não solicite a revisão de preços nos prazos fixados acima, não fará jus à mesma, operando-se a renúncia ao seu eventual direito.').
contract_source_location('doc_ocs_343_2022',57,[8]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0057','CLÁUSULA NONA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Segundo – III','III. caso o CONTRATADO não solicite a revisão de preços nos prazos fixados acima, não fará jus à mesma, operando-se a renúncia ao seu eventual direito.').
clause_of('c343_2022_body_0057','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0057','doc_ocs_343_2022',paragraphs([57])).
contract_provenance_page('c343_2022_body_0057','doc_ocs_343_2022',pages([8])).
contract_source_unit('doc_ocs_343_2022',58,'10.cap','CLÁUSULA DÉCIMA – MATRIZ DE RISCOS O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
contract_source_location('doc_ocs_343_2022',58,[8]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0058','CLÁUSULA DÉCIMA – MATRIZ DE RISCOS','CLÁUSULA DÉCIMA – MATRIZ DE RISCOS O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
clause_of('c343_2022_body_0058','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0058','doc_ocs_343_2022',paragraphs([58])).
contract_provenance_page('c343_2022_body_0058','doc_ocs_343_2022',pages([8])).
contract_source_unit('doc_ocs_343_2022',59,'10.Parágrafo Primeiro','Parágrafo Primeiro É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
contract_source_location('doc_ocs_343_2022',59,[8]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0059','CLÁUSULA DÉCIMA – MATRIZ DE RISCOS – Parágrafo Primeiro','Parágrafo Primeiro É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
clause_of('c343_2022_body_0059','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0059','doc_ocs_343_2022',paragraphs([59])).
contract_provenance_page('c343_2022_body_0059','doc_ocs_343_2022',pages([8])).
contract_source_unit('doc_ocs_343_2022',60,'11.cap','CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 50.402,10 (cinquenta mil, quatrocentos e dois reais e dez centavos), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
contract_source_location('doc_ocs_343_2022',60,[8]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0060','CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL','CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 50.402,10 (cinquenta mil, quatrocentos e dois reais e dez centavos), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
clause_of('c343_2022_body_0060','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0060','doc_ocs_343_2022',paragraphs([60])).
contract_provenance_page('c343_2022_body_0060','doc_ocs_343_2022',pages([8])).
contract_source_unit('doc_ocs_343_2022',61,'11.cap.I','I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação;').
contract_source_location('doc_ocs_343_2022',61,[8]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0061','CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL – cap – I','I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação;').
clause_of('c343_2022_body_0061','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0061','doc_ocs_343_2022',paragraphs([61])).
contract_provenance_page('c343_2022_body_0061','doc_ocs_343_2022',pages([8])).
contract_source_unit('doc_ocs_343_2022',62,'11.cap.II','II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP;').
contract_source_location('doc_ocs_343_2022',62,[9]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0062','CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL – cap – II','II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP;').
clause_of('c343_2022_body_0062','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0062','doc_ocs_343_2022',paragraphs([62])).
contract_provenance_page('c343_2022_body_0062','doc_ocs_343_2022',pages([9])).
contract_source_unit('doc_ocs_343_2022',63,'11.cap.a)','a) O Instrumento de Apólice de Seguro deve prever expressamente:').
contract_source_location('doc_ocs_343_2022',63,[9]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0063','CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL – cap – a)','a) O Instrumento de Apólice de Seguro deve prever expressamente:').
clause_of('c343_2022_body_0063','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0063','doc_ocs_343_2022',paragraphs([63])).
contract_provenance_page('c343_2022_body_0063','doc_ocs_343_2022',pages([9])).
contract_source_unit('doc_ocs_343_2022',64,'11.cap.a.1)','a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO;').
contract_source_location('doc_ocs_343_2022',64,[9]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0064','CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL – cap – a.1)','a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO;').
clause_of('c343_2022_body_0064','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0064','doc_ocs_343_2022',paragraphs([64])).
contract_provenance_page('c343_2022_body_0064','doc_ocs_343_2022',pages([9])).
contract_source_unit('doc_ocs_343_2022',65,'11.cap.a.2)','a.2) vigência pelo prazo contratual;').
contract_source_location('doc_ocs_343_2022',65,[9]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0065','CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL – cap – a.2)','a.2) vigência pelo prazo contratual;').
clause_of('c343_2022_body_0065','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0065','doc_ocs_343_2022',paragraphs([65])).
contract_provenance_page('c343_2022_body_0065','doc_ocs_343_2022',pages([9])).
contract_source_unit('doc_ocs_343_2022',66,'11.cap.a.3)','a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes.').
contract_source_location('doc_ocs_343_2022',66,[9]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0066','CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL – cap – a.3)','a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes.').
clause_of('c343_2022_body_0066','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0066','doc_ocs_343_2022',paragraphs([66])).
contract_provenance_page('c343_2022_body_0066','doc_ocs_343_2022',pages([9])).
contract_source_unit('doc_ocs_343_2022',67,'11.cap.III','III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN.').
contract_source_location('doc_ocs_343_2022',67,[9]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0067','CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL – cap – III','III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN.').
clause_of('c343_2022_body_0067','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0067','doc_ocs_343_2022',paragraphs([67])).
contract_provenance_page('c343_2022_body_0067','doc_ocs_343_2022',pages([9])).
contract_source_unit('doc_ocs_343_2022',68,'11.cap.a)','a) O Instrumento de Fiança deve prever expressamente:').
contract_source_location('doc_ocs_343_2022',68,[9]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0068','CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL – cap – a)','a) O Instrumento de Fiança deve prever expressamente:').
clause_of('c343_2022_body_0068','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0068','doc_ocs_343_2022',paragraphs([68])).
contract_provenance_page('c343_2022_body_0068','doc_ocs_343_2022',pages([9])).
contract_source_unit('doc_ocs_343_2022',69,'11.cap.a.1)','a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil;').
contract_source_location('doc_ocs_343_2022',69,[9]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0069','CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL – cap – a.1)','a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil;').
clause_of('c343_2022_body_0069','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0069','doc_ocs_343_2022',paragraphs([69])).
contract_provenance_page('c343_2022_body_0069','doc_ocs_343_2022',pages([9])).
contract_source_unit('doc_ocs_343_2022',70,'11.cap.a.2)','a.2) vigência pelo prazo contratual;').
contract_source_location('doc_ocs_343_2022',70,[9]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0070','CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL – cap – a.2)','a.2) vigência pelo prazo contratual;').
clause_of('c343_2022_body_0070','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0070','doc_ocs_343_2022',paragraphs([70])).
contract_provenance_page('c343_2022_body_0070','doc_ocs_343_2022',pages([9])).
contract_source_unit('doc_ocs_343_2022',71,'11.cap.a.3)','a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
contract_source_location('doc_ocs_343_2022',71,[9]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0071','CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL – cap – a.3)','a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
clause_of('c343_2022_body_0071','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0071','doc_ocs_343_2022',paragraphs([71])).
contract_provenance_page('c343_2022_body_0071','doc_ocs_343_2022',pages([9])).
contract_source_unit('doc_ocs_343_2022',72,'11.Parágrafo Primeiro','Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
contract_source_location('doc_ocs_343_2022',72,[9]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0072','CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL – Parágrafo Primeiro','Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
clause_of('c343_2022_body_0072','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0072','doc_ocs_343_2022',paragraphs([72])).
contract_provenance_page('c343_2022_body_0072','doc_ocs_343_2022',pages([9])).
contract_source_unit('doc_ocs_343_2022',73,'11.Parágrafo Segundo','Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_343_2022',73,[9]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0073','CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL – Parágrafo Segundo','Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c343_2022_body_0073','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0073','doc_ocs_343_2022',paragraphs([73])).
contract_provenance_page('c343_2022_body_0073','doc_ocs_343_2022',pages([9])).
contract_source_unit('doc_ocs_343_2022',74,'11.Parágrafo Terceiro','Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES.').
contract_source_location('doc_ocs_343_2022',74,[10]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0074','CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL – Parágrafo Terceiro','Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES.').
clause_of('c343_2022_body_0074','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0074','doc_ocs_343_2022',paragraphs([74])).
contract_provenance_page('c343_2022_body_0074','doc_ocs_343_2022',pages([10])).
contract_source_unit('doc_ocs_343_2022',75,'11.Parágrafo Quarto','Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.').
contract_source_location('doc_ocs_343_2022',75,[10]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0075','CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL – Parágrafo Quarto','Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.').
clause_of('c343_2022_body_0075','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0075','doc_ocs_343_2022',paragraphs([75])).
contract_provenance_page('c343_2022_body_0075','doc_ocs_343_2022',pages([10])).
contract_source_unit('doc_ocs_343_2022',76,'12.cap','CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
contract_source_location('doc_ocs_343_2022',76,[10]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0076','CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO','CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
clause_of('c343_2022_body_0076','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0076','doc_ocs_343_2022',paragraphs([76])).
contract_provenance_page('c343_2022_body_0076','doc_ocs_343_2022',pages([10])).
contract_source_unit('doc_ocs_343_2022',77,'12.cap.I','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
contract_source_location('doc_ocs_343_2022',77,[10]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0077','CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO – cap – I','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of('c343_2022_body_0077','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0077','doc_ocs_343_2022',paragraphs([77])).
contract_provenance_page('c343_2022_body_0077','doc_ocs_343_2022',pages([10])).
contract_clause('contrato_ocs_343_2022','c343_2022_norm_0006','CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO – cap – I','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of('c343_2022_norm_0006','contrato_ocs_343_2022').
contract_provenance('c343_2022_norm_0006','doc_ocs_343_2022',paragraphs([77])).
contract_provenance_page('c343_2022_norm_0006','doc_ocs_343_2022',pages([10])).
document_unit_parent('c343_2022_norm_0006','c343_2022_body_0077').
action_type('maintain_qualification_requirements').
action_label('maintain_qualification_requirements','maintain qualification requirements').
contract_legal_relation('c343_2022_norm_0006','duty_to_act','c343_2022_provider','maintain_qualification_requirements','none','general').
contract_action_target('c343_2022_norm_0006','maintain_qualification_requirements','contract_qualification').
instance_of('c343_2022_lm_0006','duty_to_act').
instance_of('c343_2022_lm_0006','hsp_burden_or_lack').
legal_moment_source('c343_2022_lm_0006','c343_2022_norm_0006').
legal_moment_bearer('c343_2022_lm_0006','c343_2022_provider').
legal_moment_action('c343_2022_lm_0006','maintain_qualification_requirements').
legal_moment_condition('c343_2022_lm_0006','none').
legal_moment_part_of_agreement('c343_2022_lm_0006','contrato_ocs_343_2022').
legal_relation_instance('c343_2022_norm_0006','duty_to_act','c343_2022_provider','maintain_qualification_requirements').
contract_source_unit('doc_ocs_343_2022',78,'12.cap.II','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
contract_source_location('doc_ocs_343_2022',78,[10]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0078','CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO – cap – II','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
clause_of('c343_2022_body_0078','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0078','doc_ocs_343_2022',paragraphs([78])).
contract_provenance_page('c343_2022_body_0078','doc_ocs_343_2022',pages([10])).
contract_source_unit('doc_ocs_343_2022',79,'12.cap.III','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
contract_source_location('doc_ocs_343_2022',79,[10]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0079','CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO – cap – III','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
clause_of('c343_2022_body_0079','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0079','doc_ocs_343_2022',paragraphs([79])).
contract_provenance_page('c343_2022_body_0079','doc_ocs_343_2022',pages([10])).
contract_clause('contrato_ocs_343_2022','c343_2022_norm_0007','CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO – cap – III','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
clause_of('c343_2022_norm_0007','contrato_ocs_343_2022').
contract_provenance('c343_2022_norm_0007','doc_ocs_343_2022',paragraphs([79])).
contract_provenance_page('c343_2022_norm_0007','doc_ocs_343_2022',pages([10])).
document_unit_parent('c343_2022_norm_0007','c343_2022_body_0079').
action_type('remedy_defective_contract_object').
action_label('remedy_defective_contract_object','remedy defective contract object').
contract_legal_relation('c343_2022_norm_0007','duty_to_act','c343_2022_provider','remedy_defective_contract_object','if_defect_found','general').
contract_action_target('c343_2022_norm_0007','remedy_defective_contract_object','contracted_scope').
instance_of('c343_2022_lm_0007','duty_to_act').
instance_of('c343_2022_lm_0007','hsp_burden_or_lack').
legal_moment_source('c343_2022_lm_0007','c343_2022_norm_0007').
legal_moment_bearer('c343_2022_lm_0007','c343_2022_provider').
legal_moment_action('c343_2022_lm_0007','remedy_defective_contract_object').
legal_moment_condition('c343_2022_lm_0007','if_defect_found').
legal_moment_part_of_agreement('c343_2022_lm_0007','contrato_ocs_343_2022').
contract_source_unit('doc_ocs_343_2022',80,'12.cap.IV','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
contract_source_location('doc_ocs_343_2022',80,[10]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0080','CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO – cap – IV','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
clause_of('c343_2022_body_0080','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0080','doc_ocs_343_2022',paragraphs([80])).
contract_provenance_page('c343_2022_body_0080','doc_ocs_343_2022',pages([10])).
contract_clause('contrato_ocs_343_2022','c343_2022_norm_0008','CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO – cap – IV','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
clause_of('c343_2022_norm_0008','contrato_ocs_343_2022').
contract_provenance('c343_2022_norm_0008','doc_ocs_343_2022',paragraphs([80])).
contract_provenance_page('c343_2022_norm_0008','doc_ocs_343_2022',pages([10])).
document_unit_parent('c343_2022_norm_0008','c343_2022_body_0080').
action_type('repair_damage_to_customer_or_third_parties').
action_label('repair_damage_to_customer_or_third_parties','repair damage to customer or third parties').
contract_legal_relation('c343_2022_norm_0008','duty_to_act','c343_2022_provider','repair_damage_to_customer_or_third_parties','if_damage_caused','general').
contract_action_target('c343_2022_norm_0008','repair_damage_to_customer_or_third_parties','customer_or_third_party_assets').
instance_of('c343_2022_lm_0008','duty_to_act').
instance_of('c343_2022_lm_0008','hsp_burden_or_lack').
legal_moment_source('c343_2022_lm_0008','c343_2022_norm_0008').
legal_moment_bearer('c343_2022_lm_0008','c343_2022_provider').
legal_moment_action('c343_2022_lm_0008','repair_damage_to_customer_or_third_parties').
legal_moment_condition('c343_2022_lm_0008','if_damage_caused').
legal_moment_part_of_agreement('c343_2022_lm_0008','contrato_ocs_343_2022').
contract_source_unit('doc_ocs_343_2022',81,'12.cap.V','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
contract_source_location('doc_ocs_343_2022',81,[10]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0081','CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO – cap – V','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
clause_of('c343_2022_body_0081','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0081','doc_ocs_343_2022',paragraphs([81])).
contract_provenance_page('c343_2022_body_0081','doc_ocs_343_2022',pages([10])).
contract_clause('contrato_ocs_343_2022','c343_2022_norm_0009','CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO – cap – V','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
clause_of('c343_2022_norm_0009','contrato_ocs_343_2022').
contract_provenance('c343_2022_norm_0009','doc_ocs_343_2022',paragraphs([81])).
contract_provenance_page('c343_2022_norm_0009','doc_ocs_343_2022',pages([10])).
document_unit_parent('c343_2022_norm_0009','c343_2022_body_0081').
action_type('pay_applicable_taxes_and_charges').
action_label('pay_applicable_taxes_and_charges','pay applicable taxes and charges').
contract_legal_relation('c343_2022_norm_0009','duty_to_act','c343_2022_provider','pay_applicable_taxes_and_charges','none','general').
contract_action_target('c343_2022_norm_0009','pay_applicable_taxes_and_charges','contracted_scope').
instance_of('c343_2022_lm_0009','duty_to_act').
instance_of('c343_2022_lm_0009','hsp_burden_or_lack').
legal_moment_source('c343_2022_lm_0009','c343_2022_norm_0009').
legal_moment_bearer('c343_2022_lm_0009','c343_2022_provider').
legal_moment_action('c343_2022_lm_0009','pay_applicable_taxes_and_charges').
legal_moment_condition('c343_2022_lm_0009','none').
legal_moment_part_of_agreement('c343_2022_lm_0009','contrato_ocs_343_2022').
legal_relation_instance('c343_2022_norm_0009','duty_to_act','c343_2022_provider','pay_applicable_taxes_and_charges').
contract_source_unit('doc_ocs_343_2022',82,'12.cap.VI','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que venha a emitir em desacordo com a legislação aplicável.').
contract_source_location('doc_ocs_343_2022',82,[10]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0082','CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO – cap – VI','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que venha a emitir em desacordo com a legislação aplicável.').
clause_of('c343_2022_body_0082','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0082','doc_ocs_343_2022',paragraphs([82])).
contract_provenance_page('c343_2022_body_0082','doc_ocs_343_2022',pages([10])).
contract_source_unit('doc_ocs_343_2022',83,'12.cap.VII','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante:').
contract_source_location('doc_ocs_343_2022',83,[11]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0083','CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO – cap – VII','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante:').
clause_of('c343_2022_body_0083','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0083','doc_ocs_343_2022',paragraphs([83])).
contract_provenance_page('c343_2022_body_0083','doc_ocs_343_2022',pages([11])).
contract_source_unit('doc_ocs_343_2022',84,'12.cap.a)','a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou').
contract_source_location('doc_ocs_343_2022',84,[11]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0084','CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO – cap – a)','a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou').
clause_of('c343_2022_body_0084','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0084','doc_ocs_343_2022',paragraphs([84])).
contract_provenance_page('c343_2022_body_0084','doc_ocs_343_2022',pages([11])).
contract_source_unit('doc_ocs_343_2022',85,'12.cap.b)','b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
contract_source_location('doc_ocs_343_2022',85,[11]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0085','CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO – cap – b)','b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
clause_of('c343_2022_body_0085','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0085','doc_ocs_343_2022',paragraphs([85])).
contract_provenance_page('c343_2022_body_0085','doc_ocs_343_2022',pages([11])).
contract_source_unit('doc_ocs_343_2022',86,'12.cap.VIII','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
contract_source_location('doc_ocs_343_2022',86,[11]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0086','CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO – cap – VIII','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
clause_of('c343_2022_body_0086','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0086','doc_ocs_343_2022',paragraphs([86])).
contract_provenance_page('c343_2022_body_0086','doc_ocs_343_2022',pages([11])).
contract_clause('contrato_ocs_343_2022','c343_2022_norm_0010','CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO – cap – VIII','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
clause_of('c343_2022_norm_0010','contrato_ocs_343_2022').
contract_provenance('c343_2022_norm_0010','doc_ocs_343_2022',paragraphs([86])).
contract_provenance_page('c343_2022_norm_0010','doc_ocs_343_2022',pages([11])).
document_unit_parent('c343_2022_norm_0010','c343_2022_body_0086').
action_type('allow_customer_inspection').
action_label('allow_customer_inspection','allow customer inspection').
contract_legal_relation('c343_2022_norm_0010','duty_to_act','c343_2022_provider','allow_customer_inspection','none','general').
contract_action_target('c343_2022_norm_0010','allow_customer_inspection','contract_execution').
instance_of('c343_2022_lm_0010','duty_to_act').
instance_of('c343_2022_lm_0010','hsp_burden_or_lack').
legal_moment_source('c343_2022_lm_0010','c343_2022_norm_0010').
legal_moment_bearer('c343_2022_lm_0010','c343_2022_provider').
legal_moment_action('c343_2022_lm_0010','allow_customer_inspection').
legal_moment_condition('c343_2022_lm_0010','none').
legal_moment_part_of_agreement('c343_2022_lm_0010','contrato_ocs_343_2022').
legal_relation_instance('c343_2022_norm_0010','duty_to_act','c343_2022_provider','allow_customer_inspection').
contract_clause('contrato_ocs_343_2022','c343_2022_norm_0011','CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO – cap – VIII','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
clause_of('c343_2022_norm_0011','contrato_ocs_343_2022').
contract_provenance('c343_2022_norm_0011','doc_ocs_343_2022',paragraphs([86])).
contract_provenance_page('c343_2022_norm_0011','doc_ocs_343_2022',pages([11])).
document_unit_parent('c343_2022_norm_0011','c343_2022_body_0086').
action_type('audit_contract_execution').
action_label('audit_contract_execution','audit contract execution').
contract_legal_relation('c343_2022_norm_0011','right_to_action','c343_2022_customer','audit_contract_execution','none','general').
contract_action_target('c343_2022_norm_0011','audit_contract_execution','contract_execution').
instance_of('c343_2022_lm_0011','right_to_action').
instance_of('c343_2022_lm_0011','sc_entitlement').
legal_moment_source('c343_2022_lm_0011','c343_2022_norm_0011').
legal_moment_bearer('c343_2022_lm_0011','c343_2022_customer').
legal_moment_action('c343_2022_lm_0011','audit_contract_execution').
legal_moment_condition('c343_2022_lm_0011','none').
legal_moment_part_of_agreement('c343_2022_lm_0011','contrato_ocs_343_2022').
legal_relation_instance('c343_2022_norm_0011','right_to_action','c343_2022_customer','audit_contract_execution').
contract_source_unit('doc_ocs_343_2022',87,'12.cap.IX','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
contract_source_location('doc_ocs_343_2022',87,[11]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0087','CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO – cap – IX','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
clause_of('c343_2022_body_0087','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0087','doc_ocs_343_2022',paragraphs([87])).
contract_provenance_page('c343_2022_body_0087','doc_ocs_343_2022',pages([11])).
contract_source_unit('doc_ocs_343_2022',88,'12.cap.X','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
contract_source_location('doc_ocs_343_2022',88,[11]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0088','CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO – cap – X','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
clause_of('c343_2022_body_0088','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0088','doc_ocs_343_2022',paragraphs([88])).
contract_provenance_page('c343_2022_body_0088','doc_ocs_343_2022',pages([11])).
contract_clause('contrato_ocs_343_2022','c343_2022_norm_0012','CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO – cap – X','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
clause_of('c343_2022_norm_0012','contrato_ocs_343_2022').
contract_provenance('c343_2022_norm_0012','doc_ocs_343_2022',paragraphs([88])).
contract_provenance_page('c343_2022_norm_0012','doc_ocs_343_2022',pages([11])).
document_unit_parent('c343_2022_norm_0012','c343_2022_body_0088').
action_type('appoint_contract_representative').
action_label('appoint_contract_representative','appoint contract representative').
contract_legal_relation('c343_2022_norm_0012','duty_to_act','c343_2022_provider','appoint_contract_representative','none','general').
contract_action_target('c343_2022_norm_0012','appoint_contract_representative','contract_management').
instance_of('c343_2022_lm_0012','duty_to_act').
instance_of('c343_2022_lm_0012','hsp_burden_or_lack').
legal_moment_source('c343_2022_lm_0012','c343_2022_norm_0012').
legal_moment_bearer('c343_2022_lm_0012','c343_2022_provider').
legal_moment_action('c343_2022_lm_0012','appoint_contract_representative').
legal_moment_condition('c343_2022_lm_0012','none').
legal_moment_part_of_agreement('c343_2022_lm_0012','contrato_ocs_343_2022').
legal_relation_instance('c343_2022_norm_0012','duty_to_act','c343_2022_provider','appoint_contract_representative').
contract_source_unit('doc_ocs_343_2022',89,'12.cap.XI','XI. permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes bens fornecidos, bem como às suas dependências, nos termos do § 1° do artigo 33 da Resolução CMN n° 4.557/2017;').
contract_source_location('doc_ocs_343_2022',89,[11]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0089','CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO – cap – XI','XI. permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes bens fornecidos, bem como às suas dependências, nos termos do § 1° do artigo 33 da Resolução CMN n° 4.557/2017;').
clause_of('c343_2022_body_0089','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0089','doc_ocs_343_2022',paragraphs([89])).
contract_provenance_page('c343_2022_body_0089','doc_ocs_343_2022',pages([11])).
contract_source_unit('doc_ocs_343_2022',90,'12.cap.XII','XII. apresentar, em até 10 dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada;').
contract_source_location('doc_ocs_343_2022',90,[11]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0090','CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO – cap – XII','XII. apresentar, em até 10 dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada;').
clause_of('c343_2022_body_0090','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0090','doc_ocs_343_2022',paragraphs([90])).
contract_provenance_page('c343_2022_body_0090','doc_ocs_343_2022',pages([11])).
contract_source_unit('doc_ocs_343_2022',91,'12.cap.a)','a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_343_2022',91,[11]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0091','CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO – cap – a)','a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
clause_of('c343_2022_body_0091','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0091','doc_ocs_343_2022',paragraphs([91])).
contract_provenance_page('c343_2022_body_0091','doc_ocs_343_2022',pages([11])).
contract_source_unit('doc_ocs_343_2022',92,'12.cap.XIII','XIII. garantir que o objeto do Contrato não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo o CONTRATADO ser instado a intervir no processo;').
contract_source_location('doc_ocs_343_2022',92,[11]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0092','CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO – cap – XIII','XIII. garantir que o objeto do Contrato não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo o CONTRATADO ser instado a intervir no processo;').
clause_of('c343_2022_body_0092','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0092','doc_ocs_343_2022',paragraphs([92])).
contract_provenance_page('c343_2022_body_0092','doc_ocs_343_2022',pages([11])).
contract_source_unit('doc_ocs_343_2022',93,'12.cap.XIV','XIV. fornecer bens novos, sem uso prévio, e entregá-los em suas embalagens originais de fábrica, devidamente lacradas, acompanhados de seus manuais de uso e instalação, estando acondicionados em meio adequado, de forma a permitir completa segurança durante o transporte e a impedir seu uso ou deterioração até a entrega;').
contract_source_location('doc_ocs_343_2022',93,[11]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0093','CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO – cap – XIV','XIV. fornecer bens novos, sem uso prévio, e entregá-los em suas embalagens originais de fábrica, devidamente lacradas, acompanhados de seus manuais de uso e instalação, estando acondicionados em meio adequado, de forma a permitir completa segurança durante o transporte e a impedir seu uso ou deterioração até a entrega;').
clause_of('c343_2022_body_0093','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0093','doc_ocs_343_2022',paragraphs([93])).
contract_provenance_page('c343_2022_body_0093','doc_ocs_343_2022',pages([11])).
contract_source_unit('doc_ocs_343_2022',94,'13.cap','CLÁUSULA DÉCIMA TERCEIRA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
contract_source_location('doc_ocs_343_2022',94,[12]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0094','CLÁUSULA DÉCIMA TERCEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','CLÁUSULA DÉCIMA TERCEIRA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
clause_of('c343_2022_body_0094','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0094','doc_ocs_343_2022',paragraphs([94])).
contract_provenance_page('c343_2022_body_0094','doc_ocs_343_2022',pages([12])).
contract_source_unit('doc_ocs_343_2022',95,'13.Parágrafo Primeiro','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
contract_source_location('doc_ocs_343_2022',95,[12]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0095','CLÁUSULA DÉCIMA TERCEIRA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
clause_of('c343_2022_body_0095','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0095','doc_ocs_343_2022',paragraphs([95])).
contract_provenance_page('c343_2022_body_0095','doc_ocs_343_2022',pages([12])).
contract_source_unit('doc_ocs_343_2022',96,'13.Parágrafo Primeiro.I','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
contract_source_location('doc_ocs_343_2022',96,[12]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0096','CLÁUSULA DÉCIMA TERCEIRA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro – I','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
clause_of('c343_2022_body_0096','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0096','doc_ocs_343_2022',paragraphs([96])).
contract_provenance_page('c343_2022_body_0096','doc_ocs_343_2022',pages([12])).
contract_source_unit('doc_ocs_343_2022',97,'13.Parágrafo Primeiro.II','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
contract_source_location('doc_ocs_343_2022',97,[12]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0097','CLÁUSULA DÉCIMA TERCEIRA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro – II','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
clause_of('c343_2022_body_0097','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0097','doc_ocs_343_2022',paragraphs([97])).
contract_provenance_page('c343_2022_body_0097','doc_ocs_343_2022',pages([12])).
contract_source_unit('doc_ocs_343_2022',98,'13.Parágrafo Primeiro.III','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
contract_source_location('doc_ocs_343_2022',98,[12]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0098','CLÁUSULA DÉCIMA TERCEIRA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro – III','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
clause_of('c343_2022_body_0098','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0098','doc_ocs_343_2022',paragraphs([98])).
contract_provenance_page('c343_2022_body_0098','doc_ocs_343_2022',pages([12])).
contract_source_unit('doc_ocs_343_2022',99,'13.Parágrafo Primeiro.IV','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa Anticorrupção do Sistema BNDES, assegurando-se de que seus representantes, administradores e todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios neles constantes; e').
contract_source_location('doc_ocs_343_2022',99,[12]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0099','CLÁUSULA DÉCIMA TERCEIRA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro – IV','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa Anticorrupção do Sistema BNDES, assegurando-se de que seus representantes, administradores e todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios neles constantes; e').
clause_of('c343_2022_body_0099','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0099','doc_ocs_343_2022',paragraphs([99])).
contract_provenance_page('c343_2022_body_0099','doc_ocs_343_2022',pages([12])).
contract_source_unit('doc_ocs_343_2022',100,'13.Parágrafo Primeiro.V','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição.').
contract_source_location('doc_ocs_343_2022',100,[12]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0100','CLÁUSULA DÉCIMA TERCEIRA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro – V','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição.').
clause_of('c343_2022_body_0100','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0100','doc_ocs_343_2022',paragraphs([100])).
contract_provenance_page('c343_2022_body_0100','doc_ocs_343_2022',pages([12])).
contract_source_unit('doc_ocs_343_2022',101,'13.Parágrafo Segundo','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
contract_source_location('doc_ocs_343_2022',101,[12]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0101','CLÁUSULA DÉCIMA TERCEIRA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Segundo','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
clause_of('c343_2022_body_0101','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0101','doc_ocs_343_2022',paragraphs([101])).
contract_provenance_page('c343_2022_body_0101','doc_ocs_343_2022',pages([12])).
contract_source_unit('doc_ocs_343_2022',102,'13.Parágrafo Terceiro','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
contract_source_location('doc_ocs_343_2022',102,[13]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0102','CLÁUSULA DÉCIMA TERCEIRA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Terceiro','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
clause_of('c343_2022_body_0102','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0102','doc_ocs_343_2022',paragraphs([102])).
contract_provenance_page('c343_2022_body_0102','doc_ocs_343_2022',pages([13])).
contract_source_unit('doc_ocs_343_2022',103,'13.Parágrafo Quarto','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa Anticorrupção do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
contract_source_location('doc_ocs_343_2022',103,[13]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0103','CLÁUSULA DÉCIMA TERCEIRA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Quarto','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa Anticorrupção do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
clause_of('c343_2022_body_0103','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0103','doc_ocs_343_2022',paragraphs([103])).
contract_provenance_page('c343_2022_body_0103','doc_ocs_343_2022',pages([13])).
contract_source_unit('doc_ocs_343_2022',104,'13.Parágrafo Quinto','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
contract_source_location('doc_ocs_343_2022',104,[13]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0104','CLÁUSULA DÉCIMA TERCEIRA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Quinto','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
clause_of('c343_2022_body_0104','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0104','doc_ocs_343_2022',paragraphs([104])).
contract_provenance_page('c343_2022_body_0104','doc_ocs_343_2022',pages([13])).
contract_source_unit('doc_ocs_343_2022',105,'14.cap','CLÁUSULA DÉCIMA QUARTA – SIGILO DAS INFORMAÇÕES Caso o CONTRATADO venha a ter acesso a dados, materiais, documentos e informações de natureza sigilosa, direta ou indiretamente, em decorrência da execução do objeto contratual, deverá manter o sigilo dos mesmos, bem como orientar os profissionais envolvidos a cumprir esta obrigação, respeitando-se as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES.').
contract_source_location('doc_ocs_343_2022',105,[13]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0105','CLÁUSULA DÉCIMA QUARTA – SIGILO DAS INFORMAÇÕES','CLÁUSULA DÉCIMA QUARTA – SIGILO DAS INFORMAÇÕES Caso o CONTRATADO venha a ter acesso a dados, materiais, documentos e informações de natureza sigilosa, direta ou indiretamente, em decorrência da execução do objeto contratual, deverá manter o sigilo dos mesmos, bem como orientar os profissionais envolvidos a cumprir esta obrigação, respeitando-se as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES.').
clause_of('c343_2022_body_0105','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0105','doc_ocs_343_2022',paragraphs([105])).
contract_provenance_page('c343_2022_body_0105','doc_ocs_343_2022',pages([13])).
contract_clause('contrato_ocs_343_2022','c343_2022_norm_0013','CLÁUSULA DÉCIMA QUARTA – SIGILO DAS INFORMAÇÕES','CLÁUSULA DÉCIMA QUARTA – SIGILO DAS INFORMAÇÕES Caso o CONTRATADO venha a ter acesso a dados, materiais, documentos e informações de natureza sigilosa, direta ou indiretamente, em decorrência da execução do objeto contratual, deverá manter o sigilo dos mesmos, bem como orientar os profissionais envolvidos a cumprir esta obrigação, respeitando-se as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES.').
clause_of('c343_2022_norm_0013','contrato_ocs_343_2022').
contract_provenance('c343_2022_norm_0013','doc_ocs_343_2022',paragraphs([105])).
contract_provenance_page('c343_2022_norm_0013','doc_ocs_343_2022',pages([13])).
document_unit_parent('c343_2022_norm_0013','c343_2022_body_0105').
action_type('maintain_confidentiality').
action_label('maintain_confidentiality','maintain confidentiality').
contract_legal_relation('c343_2022_norm_0013','duty_to_act','c343_2022_provider','maintain_confidentiality','if_accessed','general').
contract_action_target('c343_2022_norm_0013','maintain_confidentiality','customer_confidential_data').
instance_of('c343_2022_lm_0013','duty_to_act').
instance_of('c343_2022_lm_0013','hsp_burden_or_lack').
legal_moment_source('c343_2022_lm_0013','c343_2022_norm_0013').
legal_moment_bearer('c343_2022_lm_0013','c343_2022_provider').
legal_moment_action('c343_2022_lm_0013','maintain_confidentiality').
legal_moment_condition('c343_2022_lm_0013','if_accessed').
legal_moment_part_of_agreement('c343_2022_lm_0013','contrato_ocs_343_2022').
contract_source_unit('doc_ocs_343_2022',106,'14.Parágrafo Único','Parágrafo Único Assim que solicitado pelo Gestor do Contrato, o CONTRATADO deverá providenciar a assinatura, por seu representante legal e pelos profissionais que tiverem acesso a informações sigilosas, dos Termos de Confidencialidade a serem disponibilizados pelo BNDES.').
contract_source_location('doc_ocs_343_2022',106,[13]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0106','CLÁUSULA DÉCIMA QUARTA – SIGILO DAS INFORMAÇÕES – Parágrafo Único','Parágrafo Único Assim que solicitado pelo Gestor do Contrato, o CONTRATADO deverá providenciar a assinatura, por seu representante legal e pelos profissionais que tiverem acesso a informações sigilosas, dos Termos de Confidencialidade a serem disponibilizados pelo BNDES.').
clause_of('c343_2022_body_0106','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0106','doc_ocs_343_2022',paragraphs([106])).
contract_provenance_page('c343_2022_body_0106','doc_ocs_343_2022',pages([13])).
contract_source_unit('doc_ocs_343_2022',107,'15.cap','CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas corretas de segurança sob o aspecto técnico, jurídico e administrativo, e observar que:').
contract_source_location('doc_ocs_343_2022',107,[13,14]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0107','CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas corretas de segurança sob o aspecto técnico, jurídico e administrativo, e observar que:').
clause_of('c343_2022_body_0107','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0107','doc_ocs_343_2022',paragraphs([107])).
contract_provenance_page('c343_2022_body_0107','doc_ocs_343_2022',pages([13,14])).
contract_source_unit('doc_ocs_343_2022',108,'15.cap.I','I. Eventual tratamento de dados em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
contract_source_location('doc_ocs_343_2022',108,[14]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0108','CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – cap – I','I. Eventual tratamento de dados em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
clause_of('c343_2022_body_0108','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0108','doc_ocs_343_2022',paragraphs([108])).
contract_provenance_page('c343_2022_body_0108','doc_ocs_343_2022',pages([14])).
contract_source_unit('doc_ocs_343_2022',109,'15.cap.II','II. O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida;').
contract_source_location('doc_ocs_343_2022',109,[14]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0109','CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – cap – II','II. O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida;').
clause_of('c343_2022_body_0109','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0109','doc_ocs_343_2022',paragraphs([109])).
contract_provenance_page('c343_2022_body_0109','doc_ocs_343_2022',pages([14])).
contract_source_unit('doc_ocs_343_2022',110,'15.cap.III','III. O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais;').
contract_source_location('doc_ocs_343_2022',110,[14]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0110','CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – cap – III','III. O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais;').
clause_of('c343_2022_body_0110','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0110','doc_ocs_343_2022',paragraphs([110])).
contract_provenance_page('c343_2022_body_0110','doc_ocs_343_2022',pages([14])).
contract_source_unit('doc_ocs_343_2022',111,'15.cap.IV','IV. O CONTRATADO se responsabilizará como “Controlador de dados” no caso do tratamento de dados para o cumprimento de suas obrigações legais ou regulatórias, devendo obedecer aos parâmetros previstos na legislação;').
contract_source_location('doc_ocs_343_2022',111,[14]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0111','CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – cap – IV','IV. O CONTRATADO se responsabilizará como “Controlador de dados” no caso do tratamento de dados para o cumprimento de suas obrigações legais ou regulatórias, devendo obedecer aos parâmetros previstos na legislação;').
clause_of('c343_2022_body_0111','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0111','doc_ocs_343_2022',paragraphs([111])).
contract_provenance_page('c343_2022_body_0111','doc_ocs_343_2022',pages([14])).
contract_source_unit('doc_ocs_343_2022',112,'15.cap.V','V. Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto;').
contract_source_location('doc_ocs_343_2022',112,[14]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0112','CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – cap – V','V. Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto;').
clause_of('c343_2022_body_0112','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0112','doc_ocs_343_2022',paragraphs([112])).
contract_provenance_page('c343_2022_body_0112','doc_ocs_343_2022',pages([14])).
contract_source_unit('doc_ocs_343_2022',113,'15.cap.VI','VI. O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos;').
contract_source_location('doc_ocs_343_2022',113,[14]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0113','CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – cap – VI','VI. O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos;').
clause_of('c343_2022_body_0113','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0113','doc_ocs_343_2022',paragraphs([113])).
contract_provenance_page('c343_2022_body_0113','doc_ocs_343_2022',pages([14])).
contract_source_unit('doc_ocs_343_2022',114,'15.cap.VII','VII. Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação;').
contract_source_location('doc_ocs_343_2022',114,[14]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0114','CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – cap – VII','VII. Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação;').
clause_of('c343_2022_body_0114','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0114','doc_ocs_343_2022',paragraphs([114])).
contract_provenance_page('c343_2022_body_0114','doc_ocs_343_2022',pages([14])).
contract_source_unit('doc_ocs_343_2022',115,'15.cap.VIII','VIII. O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados;').
contract_source_location('doc_ocs_343_2022',115,[14]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0115','CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – cap – VIII','VIII. O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados;').
clause_of('c343_2022_body_0115','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0115','doc_ocs_343_2022',paragraphs([115])).
contract_provenance_page('c343_2022_body_0115','doc_ocs_343_2022',pages([14])).
contract_source_unit('doc_ocs_343_2022',116,'15.cap.IX','IX. O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais;').
contract_source_location('doc_ocs_343_2022',116,[15]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0116','CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – cap – IX','IX. O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais;').
clause_of('c343_2022_body_0116','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0116','doc_ocs_343_2022',paragraphs([116])).
contract_provenance_page('c343_2022_body_0116','doc_ocs_343_2022',pages([15])).
contract_source_unit('doc_ocs_343_2022',117,'15.cap.X','X. O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais;').
contract_source_location('doc_ocs_343_2022',117,[15]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0117','CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – cap – X','X. O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais;').
clause_of('c343_2022_body_0117','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0117','doc_ocs_343_2022',paragraphs([117])).
contract_provenance_page('c343_2022_body_0117','doc_ocs_343_2022',pages([15])).
contract_source_unit('doc_ocs_343_2022',118,'15.cap.XI','XI. O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas;').
contract_source_location('doc_ocs_343_2022',118,[15]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0118','CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – cap – XI','XI. O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas;').
clause_of('c343_2022_body_0118','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0118','doc_ocs_343_2022',paragraphs([118])).
contract_provenance_page('c343_2022_body_0118','doc_ocs_343_2022',pages([15])).
contract_source_unit('doc_ocs_343_2022',119,'15.cap.XII','XII. O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais;').
contract_source_location('doc_ocs_343_2022',119,[15]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0119','CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – cap – XII','XII. O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais;').
clause_of('c343_2022_body_0119','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0119','doc_ocs_343_2022',paragraphs([119])).
contract_provenance_page('c343_2022_body_0119','doc_ocs_343_2022',pages([15])).
contract_source_unit('doc_ocs_343_2022',120,'15.cap.XIII','XIII. Qualquer incidente que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada;').
contract_source_location('doc_ocs_343_2022',120,[15]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0120','CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – cap – XIII','XIII. Qualquer incidente que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada;').
clause_of('c343_2022_body_0120','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0120','doc_ocs_343_2022',paragraphs([120])).
contract_provenance_page('c343_2022_body_0120','doc_ocs_343_2022',pages([15])).
contract_source_unit('doc_ocs_343_2022',121,'15.cap.XIV','XIV. Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_343_2022',121,[15]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0121','CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – cap – XIV','XIV. Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
clause_of('c343_2022_body_0121','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0121','doc_ocs_343_2022',paragraphs([121])).
contract_provenance_page('c343_2022_body_0121','doc_ocs_343_2022',pages([15])).
contract_source_unit('doc_ocs_343_2022',122,'15.Parágrafo Primeiro','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
contract_source_location('doc_ocs_343_2022',122,[15]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0122','CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Primeiro','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
clause_of('c343_2022_body_0122','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0122','doc_ocs_343_2022',paragraphs([122])).
contract_provenance_page('c343_2022_body_0122','doc_ocs_343_2022',pages([15])).
contract_clause('contrato_ocs_343_2022','c343_2022_norm_0014','CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Primeiro','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
clause_of('c343_2022_norm_0014','contrato_ocs_343_2022').
contract_provenance('c343_2022_norm_0014','doc_ocs_343_2022',paragraphs([122])).
contract_provenance_page('c343_2022_norm_0014','doc_ocs_343_2022',pages([15])).
document_unit_parent('c343_2022_norm_0014','c343_2022_body_0122').
action_type('comply_with_processor_obligations').
action_label('comply_with_processor_obligations','comply with processor obligations').
contract_legal_relation('c343_2022_norm_0014','duty_to_act','c343_2022_provider','comply_with_processor_obligations','if_processing_occurs','general').
contract_action_target('c343_2022_norm_0014','comply_with_processor_obligations','personal_data').
instance_of('c343_2022_lm_0014','duty_to_act').
instance_of('c343_2022_lm_0014','hsp_burden_or_lack').
legal_moment_source('c343_2022_lm_0014','c343_2022_norm_0014').
legal_moment_bearer('c343_2022_lm_0014','c343_2022_provider').
legal_moment_action('c343_2022_lm_0014','comply_with_processor_obligations').
legal_moment_condition('c343_2022_lm_0014','if_processing_occurs').
legal_moment_part_of_agreement('c343_2022_lm_0014','contrato_ocs_343_2022').
contract_source_unit('doc_ocs_343_2022',123,'15.Parágrafo Segundo','Parágrafo Segundo Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste contrato.').
contract_source_location('doc_ocs_343_2022',123,[16]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0123','CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Segundo','Parágrafo Segundo Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste contrato.').
clause_of('c343_2022_body_0123','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0123','doc_ocs_343_2022',paragraphs([123])).
contract_provenance_page('c343_2022_body_0123','doc_ocs_343_2022',pages([16])).
contract_source_unit('doc_ocs_343_2022',124,'15.Parágrafo Terceiro','Parágrafo Terceiro A transferência internacional de dados deve se dar em caráter excepcional e na estrita observância da legislação, especialmente, dos artigos 33 a 36 da Lei n° 13.709/2018 e nos normativos do Banco Central do Brasil relativos ao processamento e armazenamento de dados das instituições financeiras, e dependerá de autorização prévia do BNDES ao CONTRATADO.').
contract_source_location('doc_ocs_343_2022',124,[16]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0124','CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Terceiro','Parágrafo Terceiro A transferência internacional de dados deve se dar em caráter excepcional e na estrita observância da legislação, especialmente, dos artigos 33 a 36 da Lei n° 13.709/2018 e nos normativos do Banco Central do Brasil relativos ao processamento e armazenamento de dados das instituições financeiras, e dependerá de autorização prévia do BNDES ao CONTRATADO.').
clause_of('c343_2022_body_0124','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0124','doc_ocs_343_2022',paragraphs([124])).
contract_provenance_page('c343_2022_body_0124','doc_ocs_343_2022',pages([16])).
contract_source_unit('doc_ocs_343_2022',125,'15.Parágrafo Quarto','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_343_2022',125,[16]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0125','CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Quarto','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
clause_of('c343_2022_body_0125','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0125','doc_ocs_343_2022',paragraphs([125])).
contract_provenance_page('c343_2022_body_0125','doc_ocs_343_2022',pages([16])).
contract_source_unit('doc_ocs_343_2022',126,'15.Parágrafo Quinto','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
contract_source_location('doc_ocs_343_2022',126,[16]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0126','CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Quinto','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
clause_of('c343_2022_body_0126','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0126','doc_ocs_343_2022',paragraphs([126])).
contract_provenance_page('c343_2022_body_0126','doc_ocs_343_2022',pages([16])).
contract_source_unit('doc_ocs_343_2022',127,'15.Parágrafo Sexto','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei no 13.709/2018 (Lei Geral de Proteção de Dados-LGPD), bem como informar os titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
contract_source_location('doc_ocs_343_2022',127,[16]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0127','CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Sexto','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei no 13.709/2018 (Lei Geral de Proteção de Dados-LGPD), bem como informar os titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
clause_of('c343_2022_body_0127','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0127','doc_ocs_343_2022',paragraphs([127])).
contract_provenance_page('c343_2022_body_0127','doc_ocs_343_2022',pages([16])).
contract_source_unit('doc_ocs_343_2022',128,'16.cap','CLÁUSULA DÉCIMA SEXTA – OBRIGAÇÕES DO BNDES Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
contract_source_location('doc_ocs_343_2022',128,[17]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0128','CLÁUSULA DÉCIMA SEXTA – OBRIGAÇÕES DO BNDES','CLÁUSULA DÉCIMA SEXTA – OBRIGAÇÕES DO BNDES Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
clause_of('c343_2022_body_0128','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0128','doc_ocs_343_2022',paragraphs([128])).
contract_provenance_page('c343_2022_body_0128','doc_ocs_343_2022',pages([17])).
contract_source_unit('doc_ocs_343_2022',129,'16.cap.I','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
contract_source_location('doc_ocs_343_2022',129,[17]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0129','CLÁUSULA DÉCIMA SEXTA – OBRIGAÇÕES DO BNDES – cap – I','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
clause_of('c343_2022_body_0129','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0129','doc_ocs_343_2022',paragraphs([129])).
contract_provenance_page('c343_2022_body_0129','doc_ocs_343_2022',pages([17])).
contract_source_unit('doc_ocs_343_2022',130,'16.cap.II','II. designar, como Gestor do Contrato, Fernanda Pereira Goulart, que atualmente exerce a função de Coordenador de Serviços da ATI/DESET/GEAT, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
contract_source_location('doc_ocs_343_2022',130,[17]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0130','CLÁUSULA DÉCIMA SEXTA – OBRIGAÇÕES DO BNDES – cap – II','II. designar, como Gestor do Contrato, Fernanda Pereira Goulart, que atualmente exerce a função de Coordenador de Serviços da ATI/DESET/GEAT, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c343_2022_body_0130','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0130','doc_ocs_343_2022',paragraphs([130])).
contract_provenance_page('c343_2022_body_0130','doc_ocs_343_2022',pages([17])).
contract_source_unit('doc_ocs_343_2022',131,'16.cap.III','III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, quem a estiver substituindo na função;').
contract_source_location('doc_ocs_343_2022',131,[17]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0131','CLÁUSULA DÉCIMA SEXTA – OBRIGAÇÕES DO BNDES – cap – III','III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, quem a estiver substituindo na função;').
clause_of('c343_2022_body_0131','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0131','doc_ocs_343_2022',paragraphs([131])).
contract_provenance_page('c343_2022_body_0131','doc_ocs_343_2022',pages([17])).
contract_source_unit('doc_ocs_343_2022',132,'16.cap.IV','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
contract_source_location('doc_ocs_343_2022',132,[17]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0132','CLÁUSULA DÉCIMA SEXTA – OBRIGAÇÕES DO BNDES – cap – IV','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
clause_of('c343_2022_body_0132','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0132','doc_ocs_343_2022',paragraphs([132])).
contract_provenance_page('c343_2022_body_0132','doc_ocs_343_2022',pages([17])).
contract_source_unit('doc_ocs_343_2022',133,'16.cap.V','V. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato;').
contract_source_location('doc_ocs_343_2022',133,[17]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0133','CLÁUSULA DÉCIMA SEXTA – OBRIGAÇÕES DO BNDES – cap – V','V. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato;').
clause_of('c343_2022_body_0133','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0133','doc_ocs_343_2022',paragraphs([133])).
contract_provenance_page('c343_2022_body_0133','doc_ocs_343_2022',pages([17])).
contract_source_unit('doc_ocs_343_2022',134,'16.cap.VI','VI. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa Anticorrupção do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
contract_source_location('doc_ocs_343_2022',134,[17]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0134','CLÁUSULA DÉCIMA SEXTA – OBRIGAÇÕES DO BNDES – cap – VI','VI. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa Anticorrupção do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
clause_of('c343_2022_body_0134','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0134','doc_ocs_343_2022',paragraphs([134])).
contract_provenance_page('c343_2022_body_0134','doc_ocs_343_2022',pages([17])).
contract_source_unit('doc_ocs_343_2022',135,'16.cap.VII','VII. colocar à disposição do CONTRATADO todas as informações necessárias ao perfeito fornecimento dos bens objeto deste Contrato; e').
contract_source_location('doc_ocs_343_2022',135,[17]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0135','CLÁUSULA DÉCIMA SEXTA – OBRIGAÇÕES DO BNDES – cap – VII','VII. colocar à disposição do CONTRATADO todas as informações necessárias ao perfeito fornecimento dos bens objeto deste Contrato; e').
clause_of('c343_2022_body_0135','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0135','doc_ocs_343_2022',paragraphs([135])).
contract_provenance_page('c343_2022_body_0135','doc_ocs_343_2022',pages([17])).
contract_source_unit('doc_ocs_343_2022',136,'16.cap.VIII','VIII. comunicar ao CONTRATADO, por escrito:').
contract_source_location('doc_ocs_343_2022',136,[17]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0136','CLÁUSULA DÉCIMA SEXTA – OBRIGAÇÕES DO BNDES – cap – VIII','VIII. comunicar ao CONTRATADO, por escrito:').
clause_of('c343_2022_body_0136','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0136','doc_ocs_343_2022',paragraphs([136])).
contract_provenance_page('c343_2022_body_0136','doc_ocs_343_2022',pages([17])).
contract_source_unit('doc_ocs_343_2022',137,'16.cap.a)','a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato;').
contract_source_location('doc_ocs_343_2022',137,[17]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0137','CLÁUSULA DÉCIMA SEXTA – OBRIGAÇÕES DO BNDES – cap – a)','a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato;').
clause_of('c343_2022_body_0137','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0137','doc_ocs_343_2022',paragraphs([137])).
contract_provenance_page('c343_2022_body_0137','doc_ocs_343_2022',pages([17])).
contract_source_unit('doc_ocs_343_2022',138,'16.cap.b)','b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e').
contract_source_location('doc_ocs_343_2022',138,[17]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0138','CLÁUSULA DÉCIMA SEXTA – OBRIGAÇÕES DO BNDES – cap – b)','b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e').
clause_of('c343_2022_body_0138','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0138','doc_ocs_343_2022',paragraphs([138])).
contract_provenance_page('c343_2022_body_0138','doc_ocs_343_2022',pages([17])).
contract_source_unit('doc_ocs_343_2022',139,'16.cap.c)','c) a aplicação de eventual penalidade, nos termos deste Contrato.').
contract_source_location('doc_ocs_343_2022',139,[17]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0139','CLÁUSULA DÉCIMA SEXTA – OBRIGAÇÕES DO BNDES – cap – c)','c) a aplicação de eventual penalidade, nos termos deste Contrato.').
clause_of('c343_2022_body_0139','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0139','doc_ocs_343_2022',paragraphs([139])).
contract_provenance_page('c343_2022_body_0139','doc_ocs_343_2022',pages([17])).
contract_source_unit('doc_ocs_343_2022',140,'17.cap','CLÁUSULA DÉCIMA SÉTIMA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, trabalho infantil ou trabalho escravo, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
contract_source_location('doc_ocs_343_2022',140,[17,18]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0140','CLÁUSULA DÉCIMA SÉTIMA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','CLÁUSULA DÉCIMA SÉTIMA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, trabalho infantil ou trabalho escravo, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
clause_of('c343_2022_body_0140','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0140','doc_ocs_343_2022',paragraphs([140])).
contract_provenance_page('c343_2022_body_0140','doc_ocs_343_2022',pages([17,18])).
contract_source_unit('doc_ocs_343_2022',141,'17.Parágrafo Primeiro','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
contract_source_location('doc_ocs_343_2022',141,[18]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0141','CLÁUSULA DÉCIMA SÉTIMA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA – Parágrafo Primeiro','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
clause_of('c343_2022_body_0141','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0141','doc_ocs_343_2022',paragraphs([141])).
contract_provenance_page('c343_2022_body_0141','doc_ocs_343_2022',pages([18])).
contract_source_unit('doc_ocs_343_2022',142,'17.Parágrafo Segundo','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
contract_source_location('doc_ocs_343_2022',142,[18]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0142','CLÁUSULA DÉCIMA SÉTIMA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA – Parágrafo Segundo','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
clause_of('c343_2022_body_0142','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0142','doc_ocs_343_2022',paragraphs([142])).
contract_provenance_page('c343_2022_body_0142','doc_ocs_343_2022',pages([18])).
contract_source_unit('doc_ocs_343_2022',143,'18.cap','CLÁUSULA DÉCIMA OITAVA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
contract_source_location('doc_ocs_343_2022',143,[18]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0143','CLÁUSULA DÉCIMA OITAVA – CESSÃO DE CONTRATO OU DE CRÉDITO,','CLÁUSULA DÉCIMA OITAVA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
clause_of('c343_2022_body_0143','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0143','doc_ocs_343_2022',paragraphs([143])).
contract_provenance_page('c343_2022_body_0143','doc_ocs_343_2022',pages([18])).
contract_source_unit('doc_ocs_343_2022',144,'18.Parágrafo Primeiro','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
contract_source_location('doc_ocs_343_2022',144,[18]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0144','CLÁUSULA DÉCIMA OITAVA – CESSÃO DE CONTRATO OU DE CRÉDITO, – Parágrafo Primeiro','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
clause_of('c343_2022_body_0144','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0144','doc_ocs_343_2022',paragraphs([144])).
contract_provenance_page('c343_2022_body_0144','doc_ocs_343_2022',pages([18])).
contract_source_unit('doc_ocs_343_2022',145,'18.Parágrafo Primeiro.I','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
contract_source_location('doc_ocs_343_2022',145,[18]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0145','CLÁUSULA DÉCIMA OITAVA – CESSÃO DE CONTRATO OU DE CRÉDITO, – Parágrafo Primeiro – I','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
clause_of('c343_2022_body_0145','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0145','doc_ocs_343_2022',paragraphs([145])).
contract_provenance_page('c343_2022_body_0145','doc_ocs_343_2022',pages([18])).
contract_source_unit('doc_ocs_343_2022',146,'18.Parágrafo Primeiro.II','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
contract_source_location('doc_ocs_343_2022',146,[18]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0146','CLÁUSULA DÉCIMA OITAVA – CESSÃO DE CONTRATO OU DE CRÉDITO, – Parágrafo Primeiro – II','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
clause_of('c343_2022_body_0146','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0146','doc_ocs_343_2022',paragraphs([146])).
contract_provenance_page('c343_2022_body_0146','doc_ocs_343_2022',pages([18])).
contract_source_unit('doc_ocs_343_2022',147,'18.Parágrafo Segundo','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
contract_source_location('doc_ocs_343_2022',147,[18]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0147','CLÁUSULA DÉCIMA OITAVA – CESSÃO DE CONTRATO OU DE CRÉDITO, – Parágrafo Segundo','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
clause_of('c343_2022_body_0147','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0147','doc_ocs_343_2022',paragraphs([147])).
contract_provenance_page('c343_2022_body_0147','doc_ocs_343_2022',pages([18])).
contract_source_unit('doc_ocs_343_2022',148,'18.Parágrafo Terceiro','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
contract_source_location('doc_ocs_343_2022',148,[19]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0148','CLÁUSULA DÉCIMA OITAVA – CESSÃO DE CONTRATO OU DE CRÉDITO, – Parágrafo Terceiro','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
clause_of('c343_2022_body_0148','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0148','doc_ocs_343_2022',paragraphs([148])).
contract_provenance_page('c343_2022_body_0148','doc_ocs_343_2022',pages([19])).
contract_clause('contrato_ocs_343_2022','c343_2022_norm_0015','CLÁUSULA DÉCIMA OITAVA – CESSÃO DE CONTRATO OU DE CRÉDITO, – Parágrafo Terceiro','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
clause_of('c343_2022_norm_0015','contrato_ocs_343_2022').
contract_provenance('c343_2022_norm_0015','doc_ocs_343_2022',paragraphs([148])).
contract_provenance_page('c343_2022_norm_0015','doc_ocs_343_2022',pages([19])).
document_unit_parent('c343_2022_norm_0015','c343_2022_body_0148').
action_type('subcontract_contract_execution').
action_label('subcontract_contract_execution','subcontract contract execution').
contract_legal_relation('c343_2022_norm_0015','duty_to_omit','c343_2022_provider','subcontract_contract_execution','none','general').
contract_action_target('c343_2022_norm_0015','subcontract_contract_execution','contracted_scope').
instance_of('c343_2022_lm_0015','duty_to_omit').
instance_of('c343_2022_lm_0015','hsp_burden_or_lack').
legal_moment_source('c343_2022_lm_0015','c343_2022_norm_0015').
legal_moment_bearer('c343_2022_lm_0015','c343_2022_provider').
legal_moment_action('c343_2022_lm_0015','subcontract_contract_execution').
legal_moment_condition('c343_2022_lm_0015','none').
legal_moment_part_of_agreement('c343_2022_lm_0015','contrato_ocs_343_2022').
legal_relation_instance('c343_2022_norm_0015','duty_to_omit','c343_2022_provider','subcontract_contract_execution').
contract_source_unit('doc_ocs_343_2022',149,'19.cap','CLÁUSULA DÉCIMA NONA – PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
contract_source_location('doc_ocs_343_2022',149,[19]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0149','CLÁUSULA DÉCIMA NONA – PENALIDADES','CLÁUSULA DÉCIMA NONA – PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
clause_of('c343_2022_body_0149','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0149','doc_ocs_343_2022',paragraphs([149])).
contract_provenance_page('c343_2022_body_0149','doc_ocs_343_2022',pages([19])).
contract_source_unit('doc_ocs_343_2022',150,'19.cap.I','I. advertência;').
contract_source_location('doc_ocs_343_2022',150,[19]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0150','CLÁUSULA DÉCIMA NONA – PENALIDADES – cap – I','I. advertência;').
clause_of('c343_2022_body_0150','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0150','doc_ocs_343_2022',paragraphs([150])).
contract_provenance_page('c343_2022_body_0150','doc_ocs_343_2022',pages([19])).
contract_source_unit('doc_ocs_343_2022',151,'19.cap.II','II. multa, de acordo com o Anexo I (Termo de Referência); e').
contract_source_location('doc_ocs_343_2022',151,[19]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0151','CLÁUSULA DÉCIMA NONA – PENALIDADES – cap – II','II. multa, de acordo com o Anexo I (Termo de Referência); e').
clause_of('c343_2022_body_0151','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0151','doc_ocs_343_2022',paragraphs([151])).
contract_provenance_page('c343_2022_body_0151','doc_ocs_343_2022',pages([19])).
contract_source_unit('doc_ocs_343_2022',152,'19.cap.III','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
contract_source_location('doc_ocs_343_2022',152,[19]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0152','CLÁUSULA DÉCIMA NONA – PENALIDADES – cap – III','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
clause_of('c343_2022_body_0152','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0152','doc_ocs_343_2022',paragraphs([152])).
contract_provenance_page('c343_2022_body_0152','doc_ocs_343_2022',pages([19])).
contract_source_unit('doc_ocs_343_2022',153,'19.Parágrafo Primeiro','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_343_2022',153,[19]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0153','CLÁUSULA DÉCIMA NONA – PENALIDADES – Parágrafo Primeiro','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c343_2022_body_0153','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0153','doc_ocs_343_2022',paragraphs([153])).
contract_provenance_page('c343_2022_body_0153','doc_ocs_343_2022',pages([19])).
contract_source_unit('doc_ocs_343_2022',154,'19.Parágrafo Segundo','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_343_2022',154,[19]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0154','CLÁUSULA DÉCIMA NONA – PENALIDADES – Parágrafo Segundo','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c343_2022_body_0154','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0154','doc_ocs_343_2022',paragraphs([154])).
contract_provenance_page('c343_2022_body_0154','doc_ocs_343_2022',pages([19])).
contract_source_unit('doc_ocs_343_2022',155,'19.Parágrafo Terceiro','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
contract_source_location('doc_ocs_343_2022',155,[19]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0155','CLÁUSULA DÉCIMA NONA – PENALIDADES – Parágrafo Terceiro','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
clause_of('c343_2022_body_0155','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0155','doc_ocs_343_2022',paragraphs([155])).
contract_provenance_page('c343_2022_body_0155','doc_ocs_343_2022',pages([19])).
contract_source_unit('doc_ocs_343_2022',156,'19.Parágrafo Quarto','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
contract_source_location('doc_ocs_343_2022',156,[19]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0156','CLÁUSULA DÉCIMA NONA – PENALIDADES – Parágrafo Quarto','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
clause_of('c343_2022_body_0156','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0156','doc_ocs_343_2022',paragraphs([156])).
contract_provenance_page('c343_2022_body_0156','doc_ocs_343_2022',pages([19])).
contract_source_unit('doc_ocs_343_2022',157,'19.Parágrafo Quinto','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
contract_source_location('doc_ocs_343_2022',157,[19]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0157','CLÁUSULA DÉCIMA NONA – PENALIDADES – Parágrafo Quinto','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
clause_of('c343_2022_body_0157','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0157','doc_ocs_343_2022',paragraphs([157])).
contract_provenance_page('c343_2022_body_0157','doc_ocs_343_2022',pages([19])).
contract_source_unit('doc_ocs_343_2022',158,'19.Parágrafo Sexto','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013.').
contract_source_location('doc_ocs_343_2022',158,[20]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0158','CLÁUSULA DÉCIMA NONA – PENALIDADES – Parágrafo Sexto','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013.').
clause_of('c343_2022_body_0158','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0158','doc_ocs_343_2022',paragraphs([158])).
contract_provenance_page('c343_2022_body_0158','doc_ocs_343_2022',pages([20])).
contract_source_unit('doc_ocs_343_2022',159,'19.Parágrafo Sétimo','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
contract_source_location('doc_ocs_343_2022',159,[20]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0159','CLÁUSULA DÉCIMA NONA – PENALIDADES – Parágrafo Sétimo','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
clause_of('c343_2022_body_0159','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0159','doc_ocs_343_2022',paragraphs([159])).
contract_provenance_page('c343_2022_body_0159','doc_ocs_343_2022',pages([20])).
contract_source_unit('doc_ocs_343_2022',160,'19.Parágrafo Oitavo','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
contract_source_location('doc_ocs_343_2022',160,[20]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0160','CLÁUSULA DÉCIMA NONA – PENALIDADES – Parágrafo Oitavo','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
clause_of('c343_2022_body_0160','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0160','doc_ocs_343_2022',paragraphs([160])).
contract_provenance_page('c343_2022_body_0160','doc_ocs_343_2022',pages([20])).
contract_source_unit('doc_ocs_343_2022',161,'19.Parágrafo Oitavo.I','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
contract_source_location('doc_ocs_343_2022',161,[20]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0161','CLÁUSULA DÉCIMA NONA – PENALIDADES – Parágrafo Oitavo – I','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
clause_of('c343_2022_body_0161','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0161','doc_ocs_343_2022',paragraphs([161])).
contract_provenance_page('c343_2022_body_0161','doc_ocs_343_2022',pages([20])).
contract_source_unit('doc_ocs_343_2022',162,'19.Parágrafo Oitavo.II','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
contract_source_location('doc_ocs_343_2022',162,[20]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0162','CLÁUSULA DÉCIMA NONA – PENALIDADES – Parágrafo Oitavo – II','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
clause_of('c343_2022_body_0162','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0162','doc_ocs_343_2022',paragraphs([162])).
contract_provenance_page('c343_2022_body_0162','doc_ocs_343_2022',pages([20])).
contract_source_unit('doc_ocs_343_2022',163,'19.Parágrafo Oitavo.III','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
contract_source_location('doc_ocs_343_2022',163,[20]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0163','CLÁUSULA DÉCIMA NONA – PENALIDADES – Parágrafo Oitavo – III','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
clause_of('c343_2022_body_0163','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0163','doc_ocs_343_2022',paragraphs([163])).
contract_provenance_page('c343_2022_body_0163','doc_ocs_343_2022',pages([20])).
contract_source_unit('doc_ocs_343_2022',164,'20.cap','CLÁUSULA VIGÉSIMA – ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
contract_source_location('doc_ocs_343_2022',164,[20]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0164','CLÁUSULA VIGÉSIMA – ALTERAÇÕES CONTRATUAIS','CLÁUSULA VIGÉSIMA – ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
clause_of('c343_2022_body_0164','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0164','doc_ocs_343_2022',paragraphs([164])).
contract_provenance_page('c343_2022_body_0164','doc_ocs_343_2022',pages([20])).
contract_source_unit('doc_ocs_343_2022',165,'20.cap.I','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
contract_source_location('doc_ocs_343_2022',165,[20]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0165','CLÁUSULA VIGÉSIMA – ALTERAÇÕES CONTRATUAIS – cap – I','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
clause_of('c343_2022_body_0165','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0165','doc_ocs_343_2022',paragraphs([165])).
contract_provenance_page('c343_2022_body_0165','doc_ocs_343_2022',pages([20])).
contract_source_unit('doc_ocs_343_2022',166,'20.cap.II','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
contract_source_location('doc_ocs_343_2022',166,[20]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0166','CLÁUSULA VIGÉSIMA – ALTERAÇÕES CONTRATUAIS – cap – II','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
clause_of('c343_2022_body_0166','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0166','doc_ocs_343_2022',paragraphs([166])).
contract_provenance_page('c343_2022_body_0166','doc_ocs_343_2022',pages([20])).
contract_source_unit('doc_ocs_343_2022',167,'20.Parágrafo Primeiro','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
contract_source_location('doc_ocs_343_2022',167,[20]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0167','CLÁUSULA VIGÉSIMA – ALTERAÇÕES CONTRATUAIS – Parágrafo Primeiro','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
clause_of('c343_2022_body_0167','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0167','doc_ocs_343_2022',paragraphs([167])).
contract_provenance_page('c343_2022_body_0167','doc_ocs_343_2022',pages([20])).
contract_source_unit('doc_ocs_343_2022',168,'20.Parágrafo Segundo','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
contract_source_location('doc_ocs_343_2022',168,[20,21]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0168','CLÁUSULA VIGÉSIMA – ALTERAÇÕES CONTRATUAIS – Parágrafo Segundo','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
clause_of('c343_2022_body_0168','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0168','doc_ocs_343_2022',paragraphs([168])).
contract_provenance_page('c343_2022_body_0168','doc_ocs_343_2022',pages([20,21])).
contract_source_unit('doc_ocs_343_2022',169,'20.Parágrafo Terceiro','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
contract_source_location('doc_ocs_343_2022',169,[21]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0169','CLÁUSULA VIGÉSIMA – ALTERAÇÕES CONTRATUAIS – Parágrafo Terceiro','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
clause_of('c343_2022_body_0169','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0169','doc_ocs_343_2022',paragraphs([169])).
contract_provenance_page('c343_2022_body_0169','doc_ocs_343_2022',pages([21])).
contract_source_unit('doc_ocs_343_2022',170,'21.cap','CLÁUSULA VIGÉSIMA PRIMEIRA – EXTINÇÃO DO CONTRATO O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
contract_source_location('doc_ocs_343_2022',170,[21]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0170','CLÁUSULA VIGÉSIMA PRIMEIRA – EXTINÇÃO DO CONTRATO','CLÁUSULA VIGÉSIMA PRIMEIRA – EXTINÇÃO DO CONTRATO O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
clause_of('c343_2022_body_0170','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0170','doc_ocs_343_2022',paragraphs([170])).
contract_provenance_page('c343_2022_body_0170','doc_ocs_343_2022',pages([21])).
contract_source_unit('doc_ocs_343_2022',171,'21.cap.I','I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
contract_source_location('doc_ocs_343_2022',171,[21]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0171','CLÁUSULA VIGÉSIMA PRIMEIRA – EXTINÇÃO DO CONTRATO – cap – I','I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
clause_of('c343_2022_body_0171','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0171','doc_ocs_343_2022',paragraphs([171])).
contract_provenance_page('c343_2022_body_0171','doc_ocs_343_2022',pages([21])).
contract_source_unit('doc_ocs_343_2022',172,'21.cap.II','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
contract_source_location('doc_ocs_343_2022',172,[21]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0172','CLÁUSULA VIGÉSIMA PRIMEIRA – EXTINÇÃO DO CONTRATO – cap – II','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
clause_of('c343_2022_body_0172','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0172','doc_ocs_343_2022',paragraphs([172])).
contract_provenance_page('c343_2022_body_0172','doc_ocs_343_2022',pages([21])).
contract_source_unit('doc_ocs_343_2022',173,'21.cap.III','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
contract_source_location('doc_ocs_343_2022',173,[21]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0173','CLÁUSULA VIGÉSIMA PRIMEIRA – EXTINÇÃO DO CONTRATO – cap – III','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
clause_of('c343_2022_body_0173','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0173','doc_ocs_343_2022',paragraphs([173])).
contract_provenance_page('c343_2022_body_0173','doc_ocs_343_2022',pages([21])).
contract_source_unit('doc_ocs_343_2022',174,'21.cap.IV','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
contract_source_location('doc_ocs_343_2022',174,[21]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0174','CLÁUSULA VIGÉSIMA PRIMEIRA – EXTINÇÃO DO CONTRATO – cap – IV','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
clause_of('c343_2022_body_0174','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0174','doc_ocs_343_2022',paragraphs([174])).
contract_provenance_page('c343_2022_body_0174','doc_ocs_343_2022',pages([21])).
contract_source_unit('doc_ocs_343_2022',175,'21.cap.V','V. quando for decretada a falência do CONTRATADO;').
contract_source_location('doc_ocs_343_2022',175,[21]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0175','CLÁUSULA VIGÉSIMA PRIMEIRA – EXTINÇÃO DO CONTRATO – cap – V','V. quando for decretada a falência do CONTRATADO;').
clause_of('c343_2022_body_0175','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0175','doc_ocs_343_2022',paragraphs([175])).
contract_provenance_page('c343_2022_body_0175','doc_ocs_343_2022',pages([21])).
contract_source_unit('doc_ocs_343_2022',176,'21.cap.VI','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
contract_source_location('doc_ocs_343_2022',176,[21]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0176','CLÁUSULA VIGÉSIMA PRIMEIRA – EXTINÇÃO DO CONTRATO – cap – VI','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
clause_of('c343_2022_body_0176','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0176','doc_ocs_343_2022',paragraphs([176])).
contract_provenance_page('c343_2022_body_0176','doc_ocs_343_2022',pages([21])).
contract_source_unit('doc_ocs_343_2022',177,'21.cap.VII','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
contract_source_location('doc_ocs_343_2022',177,[21]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0177','CLÁUSULA VIGÉSIMA PRIMEIRA – EXTINÇÃO DO CONTRATO – cap – VII','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
clause_of('c343_2022_body_0177','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0177','doc_ocs_343_2022',paragraphs([177])).
contract_provenance_page('c343_2022_body_0177','doc_ocs_343_2022',pages([21])).
contract_source_unit('doc_ocs_343_2022',178,'21.cap.VIII','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
contract_source_location('doc_ocs_343_2022',178,[21]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0178','CLÁUSULA VIGÉSIMA PRIMEIRA – EXTINÇÃO DO CONTRATO – cap – VIII','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
clause_of('c343_2022_body_0178','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0178','doc_ocs_343_2022',paragraphs([178])).
contract_provenance_page('c343_2022_body_0178','doc_ocs_343_2022',pages([21])).
contract_source_unit('doc_ocs_343_2022',179,'21.cap.IX','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
contract_source_location('doc_ocs_343_2022',179,[21]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0179','CLÁUSULA VIGÉSIMA PRIMEIRA – EXTINÇÃO DO CONTRATO – cap – IX','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
clause_of('c343_2022_body_0179','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0179','doc_ocs_343_2022',paragraphs([179])).
contract_provenance_page('c343_2022_body_0179','doc_ocs_343_2022',pages([21])).
contract_source_unit('doc_ocs_343_2022',180,'21.cap.X','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
contract_source_location('doc_ocs_343_2022',180,[21,22]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0180','CLÁUSULA VIGÉSIMA PRIMEIRA – EXTINÇÃO DO CONTRATO – cap – X','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
clause_of('c343_2022_body_0180','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0180','doc_ocs_343_2022',paragraphs([180])).
contract_provenance_page('c343_2022_body_0180','doc_ocs_343_2022',pages([21,22])).
contract_source_unit('doc_ocs_343_2022',181,'21.cap.XI','XI. em razão da dissolução do CONTRATADO;').
contract_source_location('doc_ocs_343_2022',181,[22]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0181','CLÁUSULA VIGÉSIMA PRIMEIRA – EXTINÇÃO DO CONTRATO – cap – XI','XI. em razão da dissolução do CONTRATADO;').
clause_of('c343_2022_body_0181','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0181','doc_ocs_343_2022',paragraphs([181])).
contract_provenance_page('c343_2022_body_0181','doc_ocs_343_2022',pages([22])).
contract_source_unit('doc_ocs_343_2022',182,'21.cap.XII','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
contract_source_location('doc_ocs_343_2022',182,[22]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0182','CLÁUSULA VIGÉSIMA PRIMEIRA – EXTINÇÃO DO CONTRATO – cap – XII','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
clause_of('c343_2022_body_0182','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0182','doc_ocs_343_2022',paragraphs([182])).
contract_provenance_page('c343_2022_body_0182','doc_ocs_343_2022',pages([22])).
contract_source_unit('doc_ocs_343_2022',183,'21.Parágrafo Primeiro','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
contract_source_location('doc_ocs_343_2022',183,[22]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0183','CLÁUSULA VIGÉSIMA PRIMEIRA – EXTINÇÃO DO CONTRATO – Parágrafo Primeiro','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
clause_of('c343_2022_body_0183','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0183','doc_ocs_343_2022',paragraphs([183])).
contract_provenance_page('c343_2022_body_0183','doc_ocs_343_2022',pages([22])).
contract_source_unit('doc_ocs_343_2022',184,'21.Parágrafo Segundo','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
contract_source_location('doc_ocs_343_2022',184,[22]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0184','CLÁUSULA VIGÉSIMA PRIMEIRA – EXTINÇÃO DO CONTRATO – Parágrafo Segundo','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
clause_of('c343_2022_body_0184','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0184','doc_ocs_343_2022',paragraphs([184])).
contract_provenance_page('c343_2022_body_0184','doc_ocs_343_2022',pages([22])).
contract_source_unit('doc_ocs_343_2022',185,'22.cap','CLÁUSULA VIGÉSIMA SEGUNDA – DISPOSIÇÕES FINAIS Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
contract_source_location('doc_ocs_343_2022',185,[22]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0185','CLÁUSULA VIGÉSIMA SEGUNDA – DISPOSIÇÕES FINAIS','CLÁUSULA VIGÉSIMA SEGUNDA – DISPOSIÇÕES FINAIS Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
clause_of('c343_2022_body_0185','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0185','doc_ocs_343_2022',paragraphs([185])).
contract_provenance_page('c343_2022_body_0185','doc_ocs_343_2022',pages([22])).
contract_source_unit('doc_ocs_343_2022',186,'22.Parágrafo Primeiro','Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência Anexo II - Propostas Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal').
contract_source_location('doc_ocs_343_2022',186,[22]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0186','CLÁUSULA VIGÉSIMA SEGUNDA – DISPOSIÇÕES FINAIS – Parágrafo Primeiro','Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência Anexo II - Propostas Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal').
clause_of('c343_2022_body_0186','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0186','doc_ocs_343_2022',paragraphs([186])).
contract_provenance_page('c343_2022_body_0186','doc_ocs_343_2022',pages([22])).
contract_source_unit('doc_ocs_343_2022',187,'22.Parágrafo Segundo','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
contract_source_location('doc_ocs_343_2022',187,[22]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0187','CLÁUSULA VIGÉSIMA SEGUNDA – DISPOSIÇÕES FINAIS – Parágrafo Segundo','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
clause_of('c343_2022_body_0187','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0187','doc_ocs_343_2022',paragraphs([187])).
contract_provenance_page('c343_2022_body_0187','doc_ocs_343_2022',pages([22])).
contract_source_unit('doc_ocs_343_2022',188,'23.cap','CLÁUSULA VIGÉSIMA TERCEIRA – FORO É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento. As folhas deste contrato foram conferidas por Marcio Oliveira da Rocha, advogado do BNDES, por autorização do representante legal que o assina. _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES _____________________________________________________________________ HD SOLUÇÕES TECNOLÓGICAS LTDA Testemunhas: __________________________________ __________________________________').
contract_source_location('doc_ocs_343_2022',188,[22,23]).
contract_clause('contrato_ocs_343_2022','c343_2022_body_0188','CLÁUSULA VIGÉSIMA TERCEIRA – FORO','CLÁUSULA VIGÉSIMA TERCEIRA – FORO É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento. As folhas deste contrato foram conferidas por Marcio Oliveira da Rocha, advogado do BNDES, por autorização do representante legal que o assina. _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES _____________________________________________________________________ HD SOLUÇÕES TECNOLÓGICAS LTDA Testemunhas: __________________________________ __________________________________').
clause_of('c343_2022_body_0188','contrato_ocs_343_2022').
contract_provenance('c343_2022_body_0188','doc_ocs_343_2022',paragraphs([188])).
contract_provenance_page('c343_2022_body_0188','doc_ocs_343_2022',pages([22,23])).
et_document_link('et_ocs_343_2022','contrato_ocs_343_2022','c343_2022_body_0002').
et_source_paragraph('et_ocs_343_2022',1,'ANEXO I – TERMO DE REFERÊNCIA OBJETO A contratação tem por objeto a aquisição de sistemas de videoconferência e fones de ouvido com microfones (headsets), conforme estas Especificações Técnicas, observados os seguintes ITENS: Itens Tipo de cota Descrição Quantidade Sistema de videoconferência 126 Item I Livre Concorrência Par de microfones de expansão 34 Sistema de videoconferência 41 Item II Exclusivo ME/EPP Par de microfones de expansão 11 Fones de ouvido com microfones Item III Exclusivo ME/EPP 1.000 (headsets) DO BENEFÍCIO ÀS MICROEMPRESAS E EMPRESAS DE PEQUENO PORTE: Em cumprimento ao art. 48, I, da Lei Complementar nº 123/2006, a aquisição de headsets, item III deste processo licitatório, será destinada exclusivamente à participação de microempresas, empresas de pequeno porte e equiparados (ME/EPP). Em cumprimento ao art. 48, III, da Lei Complementar nº 123/2006, para o fornecimento dos sistemas de videoconferência, será reservada participação exclusiva de microempresas, empresas de pequeno porte e equiparados (ME/EPP) para aquisição de parcela equivalente ao valor máximo da cota de até 25% prevista no referido dispositivo legal (item II deste processo licitatório). Na hipótese de não haver vencedor na cota reservada para o item II, esta poderá ser adjudicada ao vencedor da cota principal (item I), ou, diante de sua recusa, às licitantes remanescentes, desde que pratiquem o preço do primeiro colocado da cota principal. A empresa que apresentar propostas para ambos os itens I e II, deverá ofertar o mesmo produto/marca/modelo para o referido item.').
et_source_item('et_ocs_343_2022',1,'pagina_24_documental').
et_source_location('et_ocs_343_2022',1,pages([24])).
et_tender_requirement('et_ocs_343_2022',1,'ANEXO I – TERMO DE REFERÊNCIA OBJETO A contratação tem por objeto a aquisição de sistemas de videoconferência e fones de ouvido com microfones (headsets), conforme estas Especificações Técnicas, observados os seguintes ITENS: Itens Tipo de cota Descrição Quantidade Sistema de videoconferência 126 Item I Livre Concorrência Par de microfones de expansão 34 Sistema de videoconferência 41 Item II Exclusivo ME/EPP Par de microfones de expansão 11 Fones de ouvido com microfones Item III Exclusivo ME/EPP 1.000 (headsets) DO BENEFÍCIO ÀS MICROEMPRESAS E EMPRESAS DE PEQUENO PORTE: Em cumprimento ao art. 48, I, da Lei Complementar nº 123/2006, a aquisição de headsets, item III deste processo licitatório, será destinada exclusivamente à participação de microempresas, empresas de pequeno porte e equiparados (ME/EPP). Em cumprimento ao art. 48, III, da Lei Complementar nº 123/2006, para o fornecimento dos sistemas de videoconferência, será reservada participação exclusiva de microempresas, empresas de pequeno porte e equiparados (ME/EPP) para aquisição de parcela equivalente ao valor máximo da cota de até 25% prevista no referido dispositivo legal (item II deste processo licitatório). Na hipótese de não haver vencedor na cota reservada para o item II, esta poderá ser adjudicada ao vencedor da cota principal (item I), ou, diante de sua recusa, às licitantes remanescentes, desde que pratiquem o preço do primeiro colocado da cota principal. A empresa que apresentar propostas para ambos os itens I e II, deverá ofertar o mesmo produto/marca/modelo para o referido item.').
et_source_paragraph('et_ocs_343_2022',2,'CONDIÇÕES GERAIS (TODOS OS ITENS) Todos os equipamentos a serem fornecidos deverão ser novos e sem uso, sem reforma ou recondicionados, devendo estar acondicionados em suas embalagens originais de fábrica. As características técnicas descritas para todos os equipamentos, dispositivos, materiais e softwares solicitados neste documento são as mínimas que devem ser atendidas pelas Licitantes. Assim sendo, podem ser oferecidos quaisquer outros de desempenho equivalentes ou superiores, desde que compatíveis com os requisitos destas Especificações Técnicas. Os requisitos apresentados nesta seção de CONDIÇÕES GERAIS serão aferidos pela Comissão de Recebimento do BNDES na oportunidade da entrega dos equipamentos no BNDES, como condição para emissão do Termo de Recebimento Definitivo. CONDIÇÕES ESPECÍFICAS PARA OS SISTEMAS DE VIDEOCONFERÊNCIA (ITENS I E II) Todos os componentes do sistema devem ser do mesmo fabricante e devem ter sido projetados para operar em conjunto, não devendo apresentar qualquer tipo de incompatibilidade. Deverão ser fornecidos, em conjunto com cada equipamento ofertado, todos os cabos, acessórios, software, e licenças de uso necessários ao funcionamento do equipamento e atendimento às características definidas no escopo destas Especificações Técnicas. Todas as licenças de software necessárias para o completo atendimento das especificações técnicas dos equipamentos deverão ser de uso perpétuo sempre que o fabricante do software comercializar nesta modalidade, ou seja, as licenças deverão se manter válidas e garantir a operação dos equipamentos mesmo após o período de garantia. O equipamento deve pertencer, comprovadamente, à linha destinada ao mercado corporativo, não sendo aceitos equipamentos destinados ao uso doméstico. Todos os cabos de conexão à rede elétrica deverão seguir o padrão NBR 14136:2002. O equipamento e seus periféricos devem ser compatíveis com o sistema operacional Microsoft Windows 10 Professional 64bits.').
et_source_item('et_ocs_343_2022',2,'pagina_25_documental').
et_source_location('et_ocs_343_2022',2,pages([25])).
et_tender_requirement('et_ocs_343_2022',2,'CONDIÇÕES GERAIS (TODOS OS ITENS) Todos os equipamentos a serem fornecidos deverão ser novos e sem uso, sem reforma ou recondicionados, devendo estar acondicionados em suas embalagens originais de fábrica. As características técnicas descritas para todos os equipamentos, dispositivos, materiais e softwares solicitados neste documento são as mínimas que devem ser atendidas pelas Licitantes. Assim sendo, podem ser oferecidos quaisquer outros de desempenho equivalentes ou superiores, desde que compatíveis com os requisitos destas Especificações Técnicas. Os requisitos apresentados nesta seção de CONDIÇÕES GERAIS serão aferidos pela Comissão de Recebimento do BNDES na oportunidade da entrega dos equipamentos no BNDES, como condição para emissão do Termo de Recebimento Definitivo. CONDIÇÕES ESPECÍFICAS PARA OS SISTEMAS DE VIDEOCONFERÊNCIA (ITENS I E II) Todos os componentes do sistema devem ser do mesmo fabricante e devem ter sido projetados para operar em conjunto, não devendo apresentar qualquer tipo de incompatibilidade. Deverão ser fornecidos, em conjunto com cada equipamento ofertado, todos os cabos, acessórios, software, e licenças de uso necessários ao funcionamento do equipamento e atendimento às características definidas no escopo destas Especificações Técnicas. Todas as licenças de software necessárias para o completo atendimento das especificações técnicas dos equipamentos deverão ser de uso perpétuo sempre que o fabricante do software comercializar nesta modalidade, ou seja, as licenças deverão se manter válidas e garantir a operação dos equipamentos mesmo após o período de garantia. O equipamento deve pertencer, comprovadamente, à linha destinada ao mercado corporativo, não sendo aceitos equipamentos destinados ao uso doméstico. Todos os cabos de conexão à rede elétrica deverão seguir o padrão NBR 14136:2002. O equipamento e seus periféricos devem ser compatíveis com o sistema operacional Microsoft Windows 10 Professional 64bits.').
et_source_paragraph('et_ocs_343_2022',3,'O equipamento e seus periféricos devem ser compatíveis com os softwares de videoconferência: Microsoft Teams, Google Meet, Zoom, Skype e Cisco Webex. PROPOSTA DE PREÇOS As Licitantes deverão cotar, em valores unitários e globais, o fornecimento dos equipamentos que constituem o objeto da licitação, considerando as respectivas garantias definidas nos itens 10 e 11, acrescidos de todos os acessórios, software, licenças de uso e opcionais necessários, de acordo com as exigências destas Especificações Técnicas. Os preços deverão ser preenchidos conforme o modelo de planilha apresentado no Anexo I destas Especificações Técnicas. Caberá à equipe técnica do BNDES responsável pela análise das propostas a validação dos resultados dos cálculos apresentados pela Licitante. As descrições constantes nos anexos estão apresentadas em forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste documento, para a correta definição do material, equipamentos e serviços a serem fornecidos. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis. A Proposta de Preços deverá ser devidamente datada e redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$). A Proposta deverá ter prazo de validade não inferior a 60 (sessenta) dias corridos, a partir da data de abertura das propostas. REQUISITOS PARA ACEITAÇÃO DA PROPOSTA (TODOS OS ITENS) Planilha de preços preenchida, conforme o modelo de planilha apresentado no Anexo I: Modelo de Planilha de Preços. Documentação complementar, se requisitada pela equipe técnica de apoio ao Pregoeiro ou pela Comissão, tais como catálogos, declarações do fabricante, página impressa do site do fabricante na Internet, laudos da ABNT ou de outra entidade técnica pertinente ou quaisquer outros documentos que comprovem o atendimento às especificações.').
et_source_item('et_ocs_343_2022',3,'pagina_26_documental').
et_source_location('et_ocs_343_2022',3,pages([26])).
et_tender_requirement('et_ocs_343_2022',3,'O equipamento e seus periféricos devem ser compatíveis com os softwares de videoconferência: Microsoft Teams, Google Meet, Zoom, Skype e Cisco Webex. PROPOSTA DE PREÇOS As Licitantes deverão cotar, em valores unitários e globais, o fornecimento dos equipamentos que constituem o objeto da licitação, considerando as respectivas garantias definidas nos itens 10 e 11, acrescidos de todos os acessórios, software, licenças de uso e opcionais necessários, de acordo com as exigências destas Especificações Técnicas. Os preços deverão ser preenchidos conforme o modelo de planilha apresentado no Anexo I destas Especificações Técnicas. Caberá à equipe técnica do BNDES responsável pela análise das propostas a validação dos resultados dos cálculos apresentados pela Licitante. As descrições constantes nos anexos estão apresentadas em forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste documento, para a correta definição do material, equipamentos e serviços a serem fornecidos. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis. A Proposta de Preços deverá ser devidamente datada e redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$). A Proposta deverá ter prazo de validade não inferior a 60 (sessenta) dias corridos, a partir da data de abertura das propostas. REQUISITOS PARA ACEITAÇÃO DA PROPOSTA (TODOS OS ITENS) Planilha de preços preenchida, conforme o modelo de planilha apresentado no Anexo I: Modelo de Planilha de Preços. Documentação complementar, se requisitada pela equipe técnica de apoio ao Pregoeiro ou pela Comissão, tais como catálogos, declarações do fabricante, página impressa do site do fabricante na Internet, laudos da ABNT ou de outra entidade técnica pertinente ou quaisquer outros documentos que comprovem o atendimento às especificações.').
et_source_paragraph('et_ocs_343_2022',4,'Como condição para aceitação da proposta, a equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar consultas ao site do fabricante na Internet, com o objetivo de esclarecer dúvidas sobre as características dos equipamentos, assim como realizar diligências com vistas a validar a conformidade aos requisitos técnicos mínimos exigidos nestas Especificações Técnicas. REQUISITOS ESPECÍFICOS PARA ACEITAÇÃO DA PROPOSTA DOS SISTEMAS DE VIDEOCONFERÊNCIA (ITENS I E II) Declaração da própria Licitante de que atende a todos os requisitos constantes nestas Especificações Técnicas, conforme Modelo de Declaração de Atendimento aos Requisitos. Na hipótese de conflito entre a informação sobre atendimento a requisito técnico que consta na documentação complementar e a que consta na declaração referente ao item 7.1, prevalecerá, para fins de análise por parte do BNDES, o disposto na documentação complementar apresentada. Declaração da própria Licitante de que contratará, junto ao fabricante dos equipamentos a serem fornecidos, a garantia, nas condições definidas nestas Especificações Técnicas, conforme Modelo de Declaração de Atendimento à Garantia. Documento contendo a descrição detalhada com códigos do fabricante e quantidade de todos os itens ofertados em atendimento ao objeto da licitação, assim como a documentação original (manuais, folheto de dados), para fins de comprovação dos requisitos técnicos. ESPECIFICAÇÕES DO SISTEMA DE VIDEOCONFERÊNCIA (ITENS I E II) Câmera PTZ (“Pan, Tilt e Zoom”) Resolução Full HD (1080p) a 30 quadros por segundo. Suporte a UVC, H.264 e SVC. Zoom de 10x, sendo o zoom ótico de, no mínimo, 5x. Foco automático (autofoco). Campo de visão de 90º. Rotação panorâmica (Pan) de 260º e inclinação (Tilt) de 80º. Possibilidade de controle de zoom, rotação, e inclinação da câmera e ajuste alto-falante/microfone pelo controle remoto.').
et_source_item('et_ocs_343_2022',4,'pagina_27_documental').
et_source_location('et_ocs_343_2022',4,pages([27])).
et_tender_requirement('et_ocs_343_2022',4,'Como condição para aceitação da proposta, a equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar consultas ao site do fabricante na Internet, com o objetivo de esclarecer dúvidas sobre as características dos equipamentos, assim como realizar diligências com vistas a validar a conformidade aos requisitos técnicos mínimos exigidos nestas Especificações Técnicas. REQUISITOS ESPECÍFICOS PARA ACEITAÇÃO DA PROPOSTA DOS SISTEMAS DE VIDEOCONFERÊNCIA (ITENS I E II) Declaração da própria Licitante de que atende a todos os requisitos constantes nestas Especificações Técnicas, conforme Modelo de Declaração de Atendimento aos Requisitos. Na hipótese de conflito entre a informação sobre atendimento a requisito técnico que consta na documentação complementar e a que consta na declaração referente ao item 7.1, prevalecerá, para fins de análise por parte do BNDES, o disposto na documentação complementar apresentada. Declaração da própria Licitante de que contratará, junto ao fabricante dos equipamentos a serem fornecidos, a garantia, nas condições definidas nestas Especificações Técnicas, conforme Modelo de Declaração de Atendimento à Garantia. Documento contendo a descrição detalhada com códigos do fabricante e quantidade de todos os itens ofertados em atendimento ao objeto da licitação, assim como a documentação original (manuais, folheto de dados), para fins de comprovação dos requisitos técnicos. ESPECIFICAÇÕES DO SISTEMA DE VIDEOCONFERÊNCIA (ITENS I E II) Câmera PTZ (“Pan, Tilt e Zoom”) Resolução Full HD (1080p) a 30 quadros por segundo. Suporte a UVC, H.264 e SVC. Zoom de 10x, sendo o zoom ótico de, no mínimo, 5x. Foco automático (autofoco). Campo de visão de 90º. Rotação panorâmica (Pan) de 260º e inclinação (Tilt) de 80º. Possibilidade de controle de zoom, rotação, e inclinação da câmera e ajuste alto-falante/microfone pelo controle remoto.').
et_source_paragraph('et_ocs_343_2022',5,'Hub central Comunicação com o computador através de um único cabo USB. Deve acompanhar o cabo de comunicação com o computador de, pelo menos, três metros de comprimento. Deve acompanhar o cabo de comunicação com a câmera PTZ de, pelo menos, cinco metros de comprimento. Deve acompanhar o cabo de comunicação com o dispositivo alto- falante/microfone de, pelo menos, cinco metros de comprimento. Reconhecimento automático de câmera, microfone e alto-falante. Fonte de alimentação 110V/220V. Dispositivo alto-falante/microfone (speakerphone) Áudio full-duplex, ou seja, capacidade de capturar o áudio do ambiente e reproduzir o áudio transmitido pelo interlocutor remoto simultaneamente. Captação de áudio omnidirecional em seis metros de diâmetro. Cancelamento de eco AEC (Acoustic Echo Cancelation). Entrada para dois microfones de expansão externos (para captação em espaços com mais de seis metros de diâmetro). Bluetooth para conexão à dispositivos móveis. Botões de controle de chamadas, câmera, mudo (mute), volume e conexão Bluetooth. Pelo menos três botões programáveis para posições predefinidas (presets) da câmera. Controle remoto Controle da câmera, microfone e chamadas. Pelo menos 5 botões programáveis para posições predefinidas da câmera. Alcance de oito metros. Par de microfones de expansão Deve ser do mesmo fabricante e possuir compatibilidade total com o dispositivo alto-falante/microfone descrito no item 8.3. Capacidade de ampliar o diâmetro de captura de áudio do sistema para, pelo menos oito metros e meio.').
et_source_item('et_ocs_343_2022',5,'pagina_28_documental').
et_source_location('et_ocs_343_2022',5,pages([28])).
et_tender_requirement('et_ocs_343_2022',5,'Hub central Comunicação com o computador através de um único cabo USB. Deve acompanhar o cabo de comunicação com o computador de, pelo menos, três metros de comprimento. Deve acompanhar o cabo de comunicação com a câmera PTZ de, pelo menos, cinco metros de comprimento. Deve acompanhar o cabo de comunicação com o dispositivo alto- falante/microfone de, pelo menos, cinco metros de comprimento. Reconhecimento automático de câmera, microfone e alto-falante. Fonte de alimentação 110V/220V. Dispositivo alto-falante/microfone (speakerphone) Áudio full-duplex, ou seja, capacidade de capturar o áudio do ambiente e reproduzir o áudio transmitido pelo interlocutor remoto simultaneamente. Captação de áudio omnidirecional em seis metros de diâmetro. Cancelamento de eco AEC (Acoustic Echo Cancelation). Entrada para dois microfones de expansão externos (para captação em espaços com mais de seis metros de diâmetro). Bluetooth para conexão à dispositivos móveis. Botões de controle de chamadas, câmera, mudo (mute), volume e conexão Bluetooth. Pelo menos três botões programáveis para posições predefinidas (presets) da câmera. Controle remoto Controle da câmera, microfone e chamadas. Pelo menos 5 botões programáveis para posições predefinidas da câmera. Alcance de oito metros. Par de microfones de expansão Deve ser do mesmo fabricante e possuir compatibilidade total com o dispositivo alto-falante/microfone descrito no item 8.3. Capacidade de ampliar o diâmetro de captura de áudio do sistema para, pelo menos oito metros e meio.').
et_source_paragraph('et_ocs_343_2022',6,'ESPECIFICAÇÕES DO FONES DE OUVIDO COM MICROFONES (HEADSETS) (ITEM III) Tipo intra-auricular. Com microfone embutido. Alcance de frequência: 20 Hz a 20 KHz. Sensibilidade: 90 dB. Tamanho do driver: 8 mm. Comprimento do cabo 1,2 m. Conector P2 combo (3,5mm). GARANTIA DOS SISTEMAS DE VIDEOCONFERÊNCIA (ITENS I E II) A Contratada, após a entrega de todos os equipamentos demandados, deverá entregar documentação comprobatória da vigência da garantia junto ao fabricante pelo prazo de 36 (trinta e seis) meses, a contar da data de entrega dos equipamentos no BNDES, sem prejuízo de qualquer política de garantia adicional oferecida pelo fabricante. Tal comprovação também poderá ser realizada por meio de consulta do número de série do equipamento diretamente no site do fabricante. Para fins de atendimento da garantia, deverá ser disponibilizado pelo menos um dos seguintes canais: telefone local do município do Rio de Janeiro ou telefone com ligação gratuita (do tipo 0800); endereço de correio eletrônico (e-mail); ou sistema via web para registrar a abertura de chamados. A garantia deverá oferecer cobertura e atendimento aos equipamentos fornecidos, assim como atendimento técnico presencial gratuito nas dependências do BNDES nas localidades do Rio de Janeiro, São Paulo, Recife e Brasília, cujos endereços estão dispostos no subitem 12.5. O atendimento presencial deverá ser realizado de segunda a sexta-feira, em dias úteis, no horário de 9 às 18 horas. A garantia deverá contemplar um tempo de resolução (reparo ou troca) não superior a 15 (quinze) dias úteis após a abertura do chamado. O atendimento inicial poderá ocorrer através de contato telefônico, no qual, com a colaboração da equipe da Contratante, serão realizados testes e verificações para identificação do problema do equipamento. Caso seja identificada a necessidade de troca de peças nesta fase de diagnóstico, será acionado').
et_source_item('et_ocs_343_2022',6,'pagina_29_documental').
et_source_location('et_ocs_343_2022',6,pages([29])).
et_tender_requirement('et_ocs_343_2022',6,'ESPECIFICAÇÕES DO FONES DE OUVIDO COM MICROFONES (HEADSETS) (ITEM III) Tipo intra-auricular. Com microfone embutido. Alcance de frequência: 20 Hz a 20 KHz. Sensibilidade: 90 dB. Tamanho do driver: 8 mm. Comprimento do cabo 1,2 m. Conector P2 combo (3,5mm). GARANTIA DOS SISTEMAS DE VIDEOCONFERÊNCIA (ITENS I E II) A Contratada, após a entrega de todos os equipamentos demandados, deverá entregar documentação comprobatória da vigência da garantia junto ao fabricante pelo prazo de 36 (trinta e seis) meses, a contar da data de entrega dos equipamentos no BNDES, sem prejuízo de qualquer política de garantia adicional oferecida pelo fabricante. Tal comprovação também poderá ser realizada por meio de consulta do número de série do equipamento diretamente no site do fabricante. Para fins de atendimento da garantia, deverá ser disponibilizado pelo menos um dos seguintes canais: telefone local do município do Rio de Janeiro ou telefone com ligação gratuita (do tipo 0800); endereço de correio eletrônico (e-mail); ou sistema via web para registrar a abertura de chamados. A garantia deverá oferecer cobertura e atendimento aos equipamentos fornecidos, assim como atendimento técnico presencial gratuito nas dependências do BNDES nas localidades do Rio de Janeiro, São Paulo, Recife e Brasília, cujos endereços estão dispostos no subitem 12.5. O atendimento presencial deverá ser realizado de segunda a sexta-feira, em dias úteis, no horário de 9 às 18 horas. A garantia deverá contemplar um tempo de resolução (reparo ou troca) não superior a 15 (quinze) dias úteis após a abertura do chamado. O atendimento inicial poderá ocorrer através de contato telefônico, no qual, com a colaboração da equipe da Contratante, serão realizados testes e verificações para identificação do problema do equipamento. Caso seja identificada a necessidade de troca de peças nesta fase de diagnóstico, será acionado').
et_source_paragraph('et_ocs_343_2022',7,'imediatamente o atendimento on-site, respeitando-se os prazos e níveis de serviço estabelecidos no Edital. As despesas referentes às peças substituídas, transporte, impostos e seguros, deverão ser cobertas pela garantia. A garantia deverá contemplar a reposição total de componentes e equipamentos em caso de defeito, sem custo adicional para o BNDES. Caso não se consiga substituir peças ou componentes defeituosos, por indisponibilidade ou descontinuidade, os equipamentos deverão ser substituídos por novos com especificação igual ou superior, sem custo adicional para o BNDES e mediante sua prévia aprovação. Caso sejam identificados quaisquer vícios ou defeitos técnicos recorrentes nos equipamentos como falhas de montagem, desgaste acelerado de cabos ou conexões, superaquecimento, falhas em placas de memória, ruídos, dentre outros aplicáveis, que ensejam a substituição por componentes de versão superior ou distintos dos originais para sua resolução, tais insumos e procedimentos deverão ser providenciados sem ônus ao BNDES. Para cada atendimento técnico presencial realizado, deverá ser apresentado ao setor de manutenção do BNDES um relatório de atendimento técnico com numeração para cada atendimento, constando data e hora de abertura e de conclusão, descrevendo os problemas e defeitos apresentados, bem como os procedimentos efetuados para a efetivação do reparo e com identificação do técnico que efetuou o reparo. Na prestação da garantia, deverão ser respeitadas e obedecidas às diretrizes da Lei nº 12.305 de 2/8/2010, que institui a Política Nacional de Resíduos Sólidos, em especial ao que tange o mecanismo de logística reversa. A garantia deverá seguir e observar os procedimentos e orientações do fabricante e da legislação ambiental vigente quanto ao correto tratamento dos componentes eletrônicos que sejam substituídos ou descartados durante a vigência da garantia dos equipamentos e no tratamento de todo e qualquer lixo eletrônico produzido no processo. GARANTIA DOS HEADSETS (ITEM III) A Contratada deverá prestar garantia pelo período de 90 (noventa) dias, a contar da data de entrega dos equipamentos no BNDES, sem prejuízo de qualquer política de garantia adicional oferecida pelo fabricante.').
et_source_item('et_ocs_343_2022',7,'pagina_30_documental').
et_source_location('et_ocs_343_2022',7,pages([30])).
et_tender_requirement('et_ocs_343_2022',7,'imediatamente o atendimento on-site, respeitando-se os prazos e níveis de serviço estabelecidos no Edital. As despesas referentes às peças substituídas, transporte, impostos e seguros, deverão ser cobertas pela garantia. A garantia deverá contemplar a reposição total de componentes e equipamentos em caso de defeito, sem custo adicional para o BNDES. Caso não se consiga substituir peças ou componentes defeituosos, por indisponibilidade ou descontinuidade, os equipamentos deverão ser substituídos por novos com especificação igual ou superior, sem custo adicional para o BNDES e mediante sua prévia aprovação. Caso sejam identificados quaisquer vícios ou defeitos técnicos recorrentes nos equipamentos como falhas de montagem, desgaste acelerado de cabos ou conexões, superaquecimento, falhas em placas de memória, ruídos, dentre outros aplicáveis, que ensejam a substituição por componentes de versão superior ou distintos dos originais para sua resolução, tais insumos e procedimentos deverão ser providenciados sem ônus ao BNDES. Para cada atendimento técnico presencial realizado, deverá ser apresentado ao setor de manutenção do BNDES um relatório de atendimento técnico com numeração para cada atendimento, constando data e hora de abertura e de conclusão, descrevendo os problemas e defeitos apresentados, bem como os procedimentos efetuados para a efetivação do reparo e com identificação do técnico que efetuou o reparo. Na prestação da garantia, deverão ser respeitadas e obedecidas às diretrizes da Lei nº 12.305 de 2/8/2010, que institui a Política Nacional de Resíduos Sólidos, em especial ao que tange o mecanismo de logística reversa. A garantia deverá seguir e observar os procedimentos e orientações do fabricante e da legislação ambiental vigente quanto ao correto tratamento dos componentes eletrônicos que sejam substituídos ou descartados durante a vigência da garantia dos equipamentos e no tratamento de todo e qualquer lixo eletrônico produzido no processo. GARANTIA DOS HEADSETS (ITEM III) A Contratada deverá prestar garantia pelo período de 90 (noventa) dias, a contar da data de entrega dos equipamentos no BNDES, sem prejuízo de qualquer política de garantia adicional oferecida pelo fabricante.').
et_source_paragraph('et_ocs_343_2022',8,'Os equipamentos que apresentarem defeito durante o período de garantia, deverão ser trocados por um novo, de mesmo modelo e especificações, sem ônus adicionais para o BNDES. Para acionamento da garantia, deverá ser disponibilizado número de telefone no Brasil; bem como endereço de correio eletrônico (e-mail) ou sistema via web para registrar a solicitação de troca do produto. O novo equipamento, substituto do defeituoso, deverá ser entregue em até 20 dias, contados a partir do acionamento da garantia pelo BNDES, conforme item anterior. As despesas referentes à troca do produto, transporte, impostos e seguros, deverão ser cobertas pela garantia. A Contratada poderá usar o serviço de logística reversa dos Correios para coleta do produto com defeito, enviando ao BNDES o Código de Autorização de Postagem (E-ticket). PRAZO, LOCAL E CONDIÇÕES DE ENTREGA E RECEBIMENTO Na ocasião da entrega, deverá ser feita junto ao BNDES a prova de procedência, por intermédio da apresentação de nota fiscal, dos equipamentos fabricados em território nacional ou para os importados que tenham sido adquiridos diretamente pela representação do fabricante estabelecida em território nacional. Para equipamentos ou componentes fabricados no exterior, que tenham sido importados diretamente pela Contratada, será obrigatório apresentar, também, o comprovante de importação emitido pela alfândega brasileira, juntamente com a comprovação da quitação do tributo estadual correspondente ou documento equivalente. Fica a critério do BNDES a comprovação, junto ao fabricante, da procedência do equipamento. Para todos os equipamentos entregues, a Contratada responsável pelo fornecimento deverá disponibilizar ao BNDES documentação contendo os canais de atendimento e procedimentos para o acionamento da garantia, nos termos destas especificações. Dentro do prazo de até 45 (quarenta e cinco) dias corridos, a contar da sua convocação pelo BNDES, a Contratada deverá entregar os equipamentos, conforme o pedido submetido, nas instalações do BNDES, quando, então, será emitido o Termo de Recebimento Provisório. A Contratada deverá informar a data de entrega com pelo menos 3 (três) dias úteis de antecedência. As entregas deverão ser realizadas em dias úteis, das 10 às 17 horas (horário local).').
et_source_item('et_ocs_343_2022',8,'pagina_31_documental').
et_source_location('et_ocs_343_2022',8,pages([31])).
et_tender_requirement('et_ocs_343_2022',8,'Os equipamentos que apresentarem defeito durante o período de garantia, deverão ser trocados por um novo, de mesmo modelo e especificações, sem ônus adicionais para o BNDES. Para acionamento da garantia, deverá ser disponibilizado número de telefone no Brasil; bem como endereço de correio eletrônico (e-mail) ou sistema via web para registrar a solicitação de troca do produto. O novo equipamento, substituto do defeituoso, deverá ser entregue em até 20 dias, contados a partir do acionamento da garantia pelo BNDES, conforme item anterior. As despesas referentes à troca do produto, transporte, impostos e seguros, deverão ser cobertas pela garantia. A Contratada poderá usar o serviço de logística reversa dos Correios para coleta do produto com defeito, enviando ao BNDES o Código de Autorização de Postagem (E-ticket). PRAZO, LOCAL E CONDIÇÕES DE ENTREGA E RECEBIMENTO Na ocasião da entrega, deverá ser feita junto ao BNDES a prova de procedência, por intermédio da apresentação de nota fiscal, dos equipamentos fabricados em território nacional ou para os importados que tenham sido adquiridos diretamente pela representação do fabricante estabelecida em território nacional. Para equipamentos ou componentes fabricados no exterior, que tenham sido importados diretamente pela Contratada, será obrigatório apresentar, também, o comprovante de importação emitido pela alfândega brasileira, juntamente com a comprovação da quitação do tributo estadual correspondente ou documento equivalente. Fica a critério do BNDES a comprovação, junto ao fabricante, da procedência do equipamento. Para todos os equipamentos entregues, a Contratada responsável pelo fornecimento deverá disponibilizar ao BNDES documentação contendo os canais de atendimento e procedimentos para o acionamento da garantia, nos termos destas especificações. Dentro do prazo de até 45 (quarenta e cinco) dias corridos, a contar da sua convocação pelo BNDES, a Contratada deverá entregar os equipamentos, conforme o pedido submetido, nas instalações do BNDES, quando, então, será emitido o Termo de Recebimento Provisório. A Contratada deverá informar a data de entrega com pelo menos 3 (três) dias úteis de antecedência. As entregas deverão ser realizadas em dias úteis, das 10 às 17 horas (horário local).').
et_source_paragraph('et_ocs_343_2022',9,'Para o item I, as entregas deverão ser realizadas nas quantidades e endereços apresentados na tabela abaixo: Qtdade Item Endereço 115 Sistema de videoconferência Avenida República do Chile, nº 100, Par de microfones de Subsolo 2, Almoxarifado, Centro, Rio de expansão Janeiro – RJ 3 Sistema de videoconferência Av. Presidente Juscelino Kubitschek, 510, Par de microfones de 5º andar, Vila Nova Conceição, São Paulo expansão – SP 6 Sistema de videoconferência Centro Empresarial Parque Cidade, Setor Par de microfones de Comercial Sul – SCS, Quadra 09, Torre C, expansão 12° andar – Brasília, DF 2 Sistema de videoconferência Rua Padre Carapuceiro, 858, 18º e 19º andares, Centro Empresarial Queiroz Par de microfones de 0 Galvão, Torre Cícero Dias, Boa Viagem, expansão Recife – PE Para os itens II e III, as entregas deverão ser realizadas no endereço do Rio de Janeiro: Avenida República do Chile, nº 100, Subsolo 2, Almoxarifado, Centro, Rio de Janeiro – RJ. No prazo de até 10 (dez) dias úteis, a contar da emissão do seu Termo de Recebimento Provisório, a Comissão de Recebimento do BNDES avaliará uma parcela aleatória de 10% (dez por cento) do quantitativo total dos equipamentos entregues. Caso o número de equipamentos com defeitos e em não conformidades seja menor ou igual a 10% (dez por cento) da referida parcela, o quantitativo total será considerado em conformidade, sem prejuízo do acionamento da garantia para a substituição dos eventuais equipamentos defeituosos, sendo assim emitido o Termo de Recebimento Definitivo. Caso o quantitativo de bens a serem entregues seja considerado não conforme, ou seja, o número de equipamentos com defeitos e não conformidades seja maior que 10% (dez por cento) da parcela verificada, a Contratada terá o prazo de 10 (dez) dias úteis, a contar da sua convocação pelo BNDES, para substituir a totalidade dos equipamentos fornecidos.').
et_source_item('et_ocs_343_2022',9,'pagina_32_documental').
et_source_location('et_ocs_343_2022',9,pages([32])).
et_tender_requirement('et_ocs_343_2022',9,'Para o item I, as entregas deverão ser realizadas nas quantidades e endereços apresentados na tabela abaixo: Qtdade Item Endereço 115 Sistema de videoconferência Avenida República do Chile, nº 100, Par de microfones de Subsolo 2, Almoxarifado, Centro, Rio de expansão Janeiro – RJ 3 Sistema de videoconferência Av. Presidente Juscelino Kubitschek, 510, Par de microfones de 5º andar, Vila Nova Conceição, São Paulo expansão – SP 6 Sistema de videoconferência Centro Empresarial Parque Cidade, Setor Par de microfones de Comercial Sul – SCS, Quadra 09, Torre C, expansão 12° andar – Brasília, DF 2 Sistema de videoconferência Rua Padre Carapuceiro, 858, 18º e 19º andares, Centro Empresarial Queiroz Par de microfones de 0 Galvão, Torre Cícero Dias, Boa Viagem, expansão Recife – PE Para os itens II e III, as entregas deverão ser realizadas no endereço do Rio de Janeiro: Avenida República do Chile, nº 100, Subsolo 2, Almoxarifado, Centro, Rio de Janeiro – RJ. No prazo de até 10 (dez) dias úteis, a contar da emissão do seu Termo de Recebimento Provisório, a Comissão de Recebimento do BNDES avaliará uma parcela aleatória de 10% (dez por cento) do quantitativo total dos equipamentos entregues. Caso o número de equipamentos com defeitos e em não conformidades seja menor ou igual a 10% (dez por cento) da referida parcela, o quantitativo total será considerado em conformidade, sem prejuízo do acionamento da garantia para a substituição dos eventuais equipamentos defeituosos, sendo assim emitido o Termo de Recebimento Definitivo. Caso o quantitativo de bens a serem entregues seja considerado não conforme, ou seja, o número de equipamentos com defeitos e não conformidades seja maior que 10% (dez por cento) da parcela verificada, a Contratada terá o prazo de 10 (dez) dias úteis, a contar da sua convocação pelo BNDES, para substituir a totalidade dos equipamentos fornecidos.').
et_source_paragraph('et_ocs_343_2022',10,'A Comissão de Recebimento do BNDES avaliará, no máximo, até 2 (dois) lotes de equipamentos. Caso ambas sejam consideradas não conformes, a Contratada estará sujeita às penalidades previstas contratualmente. Verificado o atendimento das especificações, quantidades, condições e obrigações previstas neste Termo de Referência, no Contrato e seus demais Anexos, os equipamentos serão recebidos definitivamente pela Comissão de Recebimento do BNDES, com a emissão do respectivo Termo de Recebimento Definitivo, em até 20 (vinte) dias úteis, a contar do recebimento provisório, sendo observado que o recebimento definitivo do objeto: I. constitui condição indispensável para o pagamento do valor ajustado; II. não exclui a responsabilidade do Contratado por vícios revelados posteriormente, nem pela garantia dos bens entregues. FORMA E CONDIÇÕES DE PAGAMENTO O pagamento pelos equipamentos entregues será efetuado em até 10 (dez) dias úteis, a contar do recebimento do documento de cobrança emitido pela Contratada, após a emissão do respectivo Termo de Recebimento Definitivo. Nos casos de atraso na entrega dos equipamentos (itens 12.3 e 12.10), a Contratada incorrerá em ajuste de pagamento de 0,2% (dois décimos por cento) por dia útil de atraso, sobre o valor de fornecimento dos equipamentos não entregues. PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais ou legais, bem como em caso de mora sem motivo justificado, a Contratada ficará sujeita às seguintes penalidades: Advertência; Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor Global do respectivo Contrato, para o descumprimento de quaisquer obrigações contratuais; Suspensão do direito de licitar e contratar com as Empresas Integrantes do Sistema BNDES, pelo período de até 02 (dois) anos. O valor total das multas aplicadas não poderá exceder a 30% (trinta por cento) do valor global do respectivo Contrato. Em qualquer hipótese de aplicação de penalidades serão assegurados à Contratada o contraditório e a ampla defesa.').
et_source_item('et_ocs_343_2022',10,'pagina_33_documental').
et_source_location('et_ocs_343_2022',10,pages([33])).
et_tender_requirement('et_ocs_343_2022',10,'A Comissão de Recebimento do BNDES avaliará, no máximo, até 2 (dois) lotes de equipamentos. Caso ambas sejam consideradas não conformes, a Contratada estará sujeita às penalidades previstas contratualmente. Verificado o atendimento das especificações, quantidades, condições e obrigações previstas neste Termo de Referência, no Contrato e seus demais Anexos, os equipamentos serão recebidos definitivamente pela Comissão de Recebimento do BNDES, com a emissão do respectivo Termo de Recebimento Definitivo, em até 20 (vinte) dias úteis, a contar do recebimento provisório, sendo observado que o recebimento definitivo do objeto: I. constitui condição indispensável para o pagamento do valor ajustado; II. não exclui a responsabilidade do Contratado por vícios revelados posteriormente, nem pela garantia dos bens entregues. FORMA E CONDIÇÕES DE PAGAMENTO O pagamento pelos equipamentos entregues será efetuado em até 10 (dez) dias úteis, a contar do recebimento do documento de cobrança emitido pela Contratada, após a emissão do respectivo Termo de Recebimento Definitivo. Nos casos de atraso na entrega dos equipamentos (itens 12.3 e 12.10), a Contratada incorrerá em ajuste de pagamento de 0,2% (dois décimos por cento) por dia útil de atraso, sobre o valor de fornecimento dos equipamentos não entregues. PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais ou legais, bem como em caso de mora sem motivo justificado, a Contratada ficará sujeita às seguintes penalidades: Advertência; Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor Global do respectivo Contrato, para o descumprimento de quaisquer obrigações contratuais; Suspensão do direito de licitar e contratar com as Empresas Integrantes do Sistema BNDES, pelo período de até 02 (dois) anos. O valor total das multas aplicadas não poderá exceder a 30% (trinta por cento) do valor global do respectivo Contrato. Em qualquer hipótese de aplicação de penalidades serão assegurados à Contratada o contraditório e a ampla defesa.').
et_source_paragraph('et_ocs_343_2022',11,'Em caso de descumprimento de qualquer das obrigações decorrentes da garantia estabelecida nestas especificações, a Contratada estará sujeita à abertura de Processo Administrativo Punitivo e à aplicação das penalidades cabíveis mesmo após o término da vigência contratual. PRAZO DE VIGÊNCIA DOS CONTRATOS Os Contratos a serem celebrados com as vencedoras do certame deverão ter a vigência de até 6 (seis) meses, contados da assinatura do Contrato, considerando-se o somatório dos prazos referentes à entrega, e uma margem adicional de prazo como segurança, encerrando-se com a emissão do Termo de Recebimento Definitivo. GARANTIA CONTRATUAL Para os itens I e II, o(s) Contratado(s) deverão prestar garantia contratual de 5% (cinco por cento) sobre o valor global do Contrato, na modalidade que vier a escolher, dentre as previstas no §1º do art. 70, da Lei nº 13.303/2016, no prazo de até 10 (dez) dias úteis a contar da convocação, sob pena de aplicação de penalidades nos termos do Contrato. A exigência da garantia no percentual indicado visa a assegurar ao BNDES o ressarcimento de eventuais prejuízos e inadimplementos, haja vista a criticidade dos serviços para a consecução do objeto sem onerar excessivamente a proposta de preços para o objeto. Para o item III, não será exigida garantia contratual, face ao valor máximo deste contrato, conforme previsto no inciso I, artigo 103 do Regulamento de Licitações e Contratos das Empresas Integrantes do Sistema BNDES. VALOR ESTIMADO O valor global máximo estimado é de R$ 1.347.922,80 (um milhão e trezentos e quarenta e sete mil novecentos e vinte e dois reais e oitenta centavos), conforme detalhado na tabela a seguir: Equipamento Quantidade Valor unitário Total por Item Sistema de videoconferência 126 R$ 7.334,60 Item I Par de microfones de 34 R$ 2.091,88 R$ 995.283,52 expansão Item II Sistema de videoconferência 41 R$ 7.334,60 R$ 323.729,28').
et_source_item('et_ocs_343_2022',11,'pagina_34_documental').
et_source_location('et_ocs_343_2022',11,pages([34])).
et_tender_requirement('et_ocs_343_2022',11,'Em caso de descumprimento de qualquer das obrigações decorrentes da garantia estabelecida nestas especificações, a Contratada estará sujeita à abertura de Processo Administrativo Punitivo e à aplicação das penalidades cabíveis mesmo após o término da vigência contratual. PRAZO DE VIGÊNCIA DOS CONTRATOS Os Contratos a serem celebrados com as vencedoras do certame deverão ter a vigência de até 6 (seis) meses, contados da assinatura do Contrato, considerando-se o somatório dos prazos referentes à entrega, e uma margem adicional de prazo como segurança, encerrando-se com a emissão do Termo de Recebimento Definitivo. GARANTIA CONTRATUAL Para os itens I e II, o(s) Contratado(s) deverão prestar garantia contratual de 5% (cinco por cento) sobre o valor global do Contrato, na modalidade que vier a escolher, dentre as previstas no §1º do art. 70, da Lei nº 13.303/2016, no prazo de até 10 (dez) dias úteis a contar da convocação, sob pena de aplicação de penalidades nos termos do Contrato. A exigência da garantia no percentual indicado visa a assegurar ao BNDES o ressarcimento de eventuais prejuízos e inadimplementos, haja vista a criticidade dos serviços para a consecução do objeto sem onerar excessivamente a proposta de preços para o objeto. Para o item III, não será exigida garantia contratual, face ao valor máximo deste contrato, conforme previsto no inciso I, artigo 103 do Regulamento de Licitações e Contratos das Empresas Integrantes do Sistema BNDES. VALOR ESTIMADO O valor global máximo estimado é de R$ 1.347.922,80 (um milhão e trezentos e quarenta e sete mil novecentos e vinte e dois reais e oitenta centavos), conforme detalhado na tabela a seguir: Equipamento Quantidade Valor unitário Total por Item Sistema de videoconferência 126 R$ 7.334,60 Item I Par de microfones de 34 R$ 2.091,88 R$ 995.283,52 expansão Item II Sistema de videoconferência 41 R$ 7.334,60 R$ 323.729,28').
et_source_paragraph('et_ocs_343_2022',12,'Par de microfones de 11 R$ 2.091,88 expansão Item III Headset 1.000 R$ 28,91 R$ 28.910,00 Valor global máximo estimado: R$ 1.347.922,80').
et_source_item('et_ocs_343_2022',12,'pagina_35_documental').
et_source_location('et_ocs_343_2022',12,pages([35])).
et_tender_requirement('et_ocs_343_2022',12,'Par de microfones de 11 R$ 2.091,88 expansão Item III Headset 1.000 R$ 28,91 R$ 28.910,00 Valor global máximo estimado: R$ 1.347.922,80').
et_source_paragraph('et_ocs_343_2022',13,'Todos os equipamentos a serem fornecidos deverão ser novos e sem uso, sem reforma ou recondicionados, devendo estar acondicionados em suas embalagens originais de fábrica.').
et_source_item('et_ocs_343_2022',13,'Condições gerais – p. 25').
et_source_location('et_ocs_343_2022',13,pages([25])).
contract_clause('contrato_ocs_343_2022','c343_2022_et_0013','Anexo I – Condições gerais','Todos os equipamentos a serem fornecidos deverão ser novos e sem uso, sem reforma ou recondicionados, devendo estar acondicionados em suas embalagens originais de fábrica.').
clause_of('c343_2022_et_0013','contrato_ocs_343_2022').
et_provenance('c343_2022_et_0013','et_ocs_343_2022',paragraphs([13])).
et_provenance_page('c343_2022_et_0013','et_ocs_343_2022',pages([25])).
et_specification('et_ocs_343_2022',13,'videoconference_items_i_and_ii','documented_item','Todos os equipamentos a serem fornecidos deverão ser novos e sem uso, sem reforma ou recondicionados, devendo estar acondicionados em suas embalagens originais de fábrica.').
contract_clause('contrato_ocs_343_2022','c343_2022_norm_0016','Anexo I – Condições gerais','Todos os equipamentos a serem fornecidos deverão ser novos e sem uso, sem reforma ou recondicionados, devendo estar acondicionados em suas embalagens originais de fábrica.').
clause_of('c343_2022_norm_0016','contrato_ocs_343_2022').
et_provenance('c343_2022_norm_0016','et_ocs_343_2022',paragraphs([13])).
et_provenance_page('c343_2022_norm_0016','et_ocs_343_2022',pages([25])).
document_unit_parent('c343_2022_norm_0016','c343_2022_et_0013').
action_type('supply_new_unused_equipment_in_original_packaging').
action_label('supply_new_unused_equipment_in_original_packaging','supply new unused equipment in original packaging').
et_legal_relation('c343_2022_norm_0016','duty_to_act','c343_2022_provider','supply_new_unused_equipment_in_original_packaging','none','general').
et_action_target('c343_2022_norm_0016','supply_new_unused_equipment_in_original_packaging','customer_it_equipment').
et_clause_scope('c343_2022_norm_0016','general').
instance_of('c343_2022_lm_0016','duty_to_act').
instance_of('c343_2022_lm_0016','hsp_burden_or_lack').
legal_moment_source('c343_2022_lm_0016','c343_2022_norm_0016').
legal_moment_bearer('c343_2022_lm_0016','c343_2022_provider').
legal_moment_action('c343_2022_lm_0016','supply_new_unused_equipment_in_original_packaging').
legal_moment_condition('c343_2022_lm_0016','none').
legal_moment_part_of_agreement('c343_2022_lm_0016','contrato_ocs_343_2022').
legal_relation_instance('c343_2022_norm_0016','duty_to_act','c343_2022_provider','supply_new_unused_equipment_in_original_packaging').
et_source_paragraph('et_ocs_343_2022',14,'Deverão ser fornecidos, em conjunto com cada equipamento ofertado, todos os cabos, acessórios, software, e licenças de uso necessários ao funcionamento do equipamento e atendimento às características definidas no escopo destas Especificações Técnicas.').
et_source_item('et_ocs_343_2022',14,'Condições específicas – itens I e II – p. 25').
et_source_location('et_ocs_343_2022',14,pages([25])).
contract_clause('contrato_ocs_343_2022','c343_2022_et_0014','Anexo I – Condições específicas – itens I e II','Deverão ser fornecidos, em conjunto com cada equipamento ofertado, todos os cabos, acessórios, software, e licenças de uso necessários ao funcionamento do equipamento e atendimento às características definidas no escopo destas Especificações Técnicas.').
clause_of('c343_2022_et_0014','contrato_ocs_343_2022').
et_provenance('c343_2022_et_0014','et_ocs_343_2022',paragraphs([14])).
et_provenance_page('c343_2022_et_0014','et_ocs_343_2022',pages([25])).
et_specification('et_ocs_343_2022',14,'videoconference_items_i_and_ii','documented_item','Deverão ser fornecidos, em conjunto com cada equipamento ofertado, todos os cabos, acessórios, software, e licenças de uso necessários ao funcionamento do equipamento e atendimento às características definidas no escopo destas Especificações Técnicas.').
contract_clause('contrato_ocs_343_2022','c343_2022_norm_0017','Anexo I – Condições específicas – itens I e II','Deverão ser fornecidos, em conjunto com cada equipamento ofertado, todos os cabos, acessórios, software, e licenças de uso necessários ao funcionamento do equipamento e atendimento às características definidas no escopo destas Especificações Técnicas.').
clause_of('c343_2022_norm_0017','contrato_ocs_343_2022').
et_provenance('c343_2022_norm_0017','et_ocs_343_2022',paragraphs([14])).
et_provenance_page('c343_2022_norm_0017','et_ocs_343_2022',pages([25])).
document_unit_parent('c343_2022_norm_0017','c343_2022_et_0014').
action_type('supply_cables_accessories_software_and_licenses').
action_label('supply_cables_accessories_software_and_licenses','supply cables accessories software and licenses').
et_legal_relation('c343_2022_norm_0017','duty_to_act','c343_2022_provider','supply_cables_accessories_software_and_licenses','none','general').
et_action_target('c343_2022_norm_0017','supply_cables_accessories_software_and_licenses','customer_videoconference_equipment').
et_clause_scope('c343_2022_norm_0017','general').
instance_of('c343_2022_lm_0017','duty_to_act').
instance_of('c343_2022_lm_0017','hsp_burden_or_lack').
legal_moment_source('c343_2022_lm_0017','c343_2022_norm_0017').
legal_moment_bearer('c343_2022_lm_0017','c343_2022_provider').
legal_moment_action('c343_2022_lm_0017','supply_cables_accessories_software_and_licenses').
legal_moment_condition('c343_2022_lm_0017','none').
legal_moment_part_of_agreement('c343_2022_lm_0017','contrato_ocs_343_2022').
legal_relation_instance('c343_2022_norm_0017','duty_to_act','c343_2022_provider','supply_cables_accessories_software_and_licenses').
et_source_paragraph('et_ocs_343_2022',15,'Todas as licenças de software necessárias para o completo atendimento das especificações técnicas dos equipamentos deverão ser de uso perpétuo sempre que o fabricante do software comercializar nesta modalidade, ou seja, as licenças deverão se manter válidas e garantir a operação dos equipamentos mesmo após o período de garantia.').
et_source_item('et_ocs_343_2022',15,'Condições específicas – itens I e II – p. 25').
et_source_location('et_ocs_343_2022',15,pages([25])).
contract_clause('contrato_ocs_343_2022','c343_2022_et_0015','Anexo I – Condições específicas – itens I e II','Todas as licenças de software necessárias para o completo atendimento das especificações técnicas dos equipamentos deverão ser de uso perpétuo sempre que o fabricante do software comercializar nesta modalidade, ou seja, as licenças deverão se manter válidas e garantir a operação dos equipamentos mesmo após o período de garantia.').
clause_of('c343_2022_et_0015','contrato_ocs_343_2022').
et_provenance('c343_2022_et_0015','et_ocs_343_2022',paragraphs([15])).
et_provenance_page('c343_2022_et_0015','et_ocs_343_2022',pages([25])).
et_specification('et_ocs_343_2022',15,'videoconference_items_i_and_ii','documented_item','Todas as licenças de software necessárias para o completo atendimento das especificações técnicas dos equipamentos deverão ser de uso perpétuo sempre que o fabricante do software comercializar nesta modalidade, ou seja, as licenças deverão se manter válidas e garantir a operação dos equipamentos mesmo após o período de garantia.').
contract_clause('contrato_ocs_343_2022','c343_2022_norm_0018','Anexo I – Condições específicas – itens I e II','Todas as licenças de software necessárias para o completo atendimento das especificações técnicas dos equipamentos deverão ser de uso perpétuo sempre que o fabricante do software comercializar nesta modalidade, ou seja, as licenças deverão se manter válidas e garantir a operação dos equipamentos mesmo após o período de garantia.').
clause_of('c343_2022_norm_0018','contrato_ocs_343_2022').
et_provenance('c343_2022_norm_0018','et_ocs_343_2022',paragraphs([15])).
et_provenance_page('c343_2022_norm_0018','et_ocs_343_2022',pages([25])).
document_unit_parent('c343_2022_norm_0018','c343_2022_et_0015').
action_type('provide_perpetual_software_licenses').
action_label('provide_perpetual_software_licenses','provide perpetual software licenses').
et_legal_relation('c343_2022_norm_0018','duty_to_act','c343_2022_provider','provide_perpetual_software_licenses','if_manufacturer_offers_perpetual_license','general').
et_action_target('c343_2022_norm_0018','provide_perpetual_software_licenses','customer_videoconference_software').
et_clause_scope('c343_2022_norm_0018','general').
instance_of('c343_2022_lm_0018','duty_to_act').
instance_of('c343_2022_lm_0018','hsp_burden_or_lack').
legal_moment_source('c343_2022_lm_0018','c343_2022_norm_0018').
legal_moment_bearer('c343_2022_lm_0018','c343_2022_provider').
legal_moment_action('c343_2022_lm_0018','provide_perpetual_software_licenses').
legal_moment_condition('c343_2022_lm_0018','if_manufacturer_offers_perpetual_license').
legal_moment_part_of_agreement('c343_2022_lm_0018','contrato_ocs_343_2022').
et_source_paragraph('et_ocs_343_2022',16,'A Contratada, após a entrega de todos os equipamentos demandados, deverá entregar documentação comprobatória da vigência da garantia junto ao fabricante pelo prazo de 36 (trinta e seis) meses, a contar da data de entrega dos equipamentos no BNDES, sem prejuízo de qualquer política de garantia adicional oferecida pelo fabricante. Tal comprovação também poderá ser realizada por meio de consulta do número de série do equipamento diretamente no site do fabricante.').
et_source_item('et_ocs_343_2022',16,'Garantia – itens I e II – p. 29').
et_source_location('et_ocs_343_2022',16,pages([29])).
contract_clause('contrato_ocs_343_2022','c343_2022_et_0016','Anexo I – Garantia – itens I e II','A Contratada, após a entrega de todos os equipamentos demandados, deverá entregar documentação comprobatória da vigência da garantia junto ao fabricante pelo prazo de 36 (trinta e seis) meses, a contar da data de entrega dos equipamentos no BNDES, sem prejuízo de qualquer política de garantia adicional oferecida pelo fabricante. Tal comprovação também poderá ser realizada por meio de consulta do número de série do equipamento diretamente no site do fabricante.').
clause_of('c343_2022_et_0016','contrato_ocs_343_2022').
et_provenance('c343_2022_et_0016','et_ocs_343_2022',paragraphs([16])).
et_provenance_page('c343_2022_et_0016','et_ocs_343_2022',pages([29])).
et_specification('et_ocs_343_2022',16,'videoconference_items_i_and_ii','documented_item','A Contratada, após a entrega de todos os equipamentos demandados, deverá entregar documentação comprobatória da vigência da garantia junto ao fabricante pelo prazo de 36 (trinta e seis) meses, a contar da data de entrega dos equipamentos no BNDES, sem prejuízo de qualquer política de garantia adicional oferecida pelo fabricante. Tal comprovação também poderá ser realizada por meio de consulta do número de série do equipamento diretamente no site do fabricante.').
contract_clause('contrato_ocs_343_2022','c343_2022_norm_0019','Anexo I – Garantia – itens I e II','A Contratada, após a entrega de todos os equipamentos demandados, deverá entregar documentação comprobatória da vigência da garantia junto ao fabricante pelo prazo de 36 (trinta e seis) meses, a contar da data de entrega dos equipamentos no BNDES, sem prejuízo de qualquer política de garantia adicional oferecida pelo fabricante. Tal comprovação também poderá ser realizada por meio de consulta do número de série do equipamento diretamente no site do fabricante.').
clause_of('c343_2022_norm_0019','contrato_ocs_343_2022').
et_provenance('c343_2022_norm_0019','et_ocs_343_2022',paragraphs([16])).
et_provenance_page('c343_2022_norm_0019','et_ocs_343_2022',pages([29])).
document_unit_parent('c343_2022_norm_0019','c343_2022_et_0016').
action_type('provide_manufacturer_warranty_proof').
action_label('provide_manufacturer_warranty_proof','provide manufacturer warranty proof').
et_legal_relation('c343_2022_norm_0019','duty_to_act','c343_2022_provider','provide_manufacturer_warranty_proof','after_delivery','general').
et_action_target('c343_2022_norm_0019','provide_manufacturer_warranty_proof','customer_videoconference_equipment').
et_clause_scope('c343_2022_norm_0019','general').
instance_of('c343_2022_lm_0019','duty_to_act').
instance_of('c343_2022_lm_0019','hsp_burden_or_lack').
legal_moment_source('c343_2022_lm_0019','c343_2022_norm_0019').
legal_moment_bearer('c343_2022_lm_0019','c343_2022_provider').
legal_moment_action('c343_2022_lm_0019','provide_manufacturer_warranty_proof').
legal_moment_condition('c343_2022_lm_0019','after_delivery').
legal_moment_part_of_agreement('c343_2022_lm_0019','contrato_ocs_343_2022').
et_source_paragraph('et_ocs_343_2022',17,'Para fins de atendimento da garantia, deverá ser disponibilizado pelo menos um dos seguintes canais: telefone local do município do Rio de Janeiro ou telefone com ligação gratuita (do tipo 0800); endereço de correio eletrônico (e-mail); ou sistema via web para registrar a abertura de chamados.').
et_source_item('et_ocs_343_2022',17,'Garantia – itens I e II – p. 29').
et_source_location('et_ocs_343_2022',17,pages([29])).
contract_clause('contrato_ocs_343_2022','c343_2022_et_0017','Anexo I – Garantia – itens I e II','Para fins de atendimento da garantia, deverá ser disponibilizado pelo menos um dos seguintes canais: telefone local do município do Rio de Janeiro ou telefone com ligação gratuita (do tipo 0800); endereço de correio eletrônico (e-mail); ou sistema via web para registrar a abertura de chamados.').
clause_of('c343_2022_et_0017','contrato_ocs_343_2022').
et_provenance('c343_2022_et_0017','et_ocs_343_2022',paragraphs([17])).
et_provenance_page('c343_2022_et_0017','et_ocs_343_2022',pages([29])).
et_specification('et_ocs_343_2022',17,'videoconference_items_i_and_ii','documented_item','Para fins de atendimento da garantia, deverá ser disponibilizado pelo menos um dos seguintes canais: telefone local do município do Rio de Janeiro ou telefone com ligação gratuita (do tipo 0800); endereço de correio eletrônico (e-mail); ou sistema via web para registrar a abertura de chamados.').
contract_clause('contrato_ocs_343_2022','c343_2022_norm_0020','Anexo I – Garantia – itens I e II','Para fins de atendimento da garantia, deverá ser disponibilizado pelo menos um dos seguintes canais: telefone local do município do Rio de Janeiro ou telefone com ligação gratuita (do tipo 0800); endereço de correio eletrônico (e-mail); ou sistema via web para registrar a abertura de chamados.').
clause_of('c343_2022_norm_0020','contrato_ocs_343_2022').
et_provenance('c343_2022_norm_0020','et_ocs_343_2022',paragraphs([17])).
et_provenance_page('c343_2022_norm_0020','et_ocs_343_2022',pages([29])).
document_unit_parent('c343_2022_norm_0020','c343_2022_et_0017').
action_type('provide_warranty_support_channel').
action_label('provide_warranty_support_channel','provide warranty support channel').
et_legal_relation('c343_2022_norm_0020','duty_to_act','c343_2022_provider','provide_warranty_support_channel','none','general').
et_action_target('c343_2022_norm_0020','provide_warranty_support_channel','contracted_technical_support').
et_clause_scope('c343_2022_norm_0020','general').
instance_of('c343_2022_lm_0020','duty_to_act').
instance_of('c343_2022_lm_0020','hsp_burden_or_lack').
legal_moment_source('c343_2022_lm_0020','c343_2022_norm_0020').
legal_moment_bearer('c343_2022_lm_0020','c343_2022_provider').
legal_moment_action('c343_2022_lm_0020','provide_warranty_support_channel').
legal_moment_condition('c343_2022_lm_0020','none').
legal_moment_part_of_agreement('c343_2022_lm_0020','contrato_ocs_343_2022').
legal_relation_instance('c343_2022_norm_0020','duty_to_act','c343_2022_provider','provide_warranty_support_channel').
et_source_paragraph('et_ocs_343_2022',18,'A garantia deverá oferecer cobertura e atendimento aos equipamentos fornecidos, assim como atendimento técnico presencial gratuito nas dependências do BNDES nas localidades do Rio de Janeiro, São Paulo, Recife e Brasília, cujos endereços estão dispostos no subitem 12.5.').
et_source_item('et_ocs_343_2022',18,'Garantia – itens I e II – p. 29').
et_source_location('et_ocs_343_2022',18,pages([29])).
contract_clause('contrato_ocs_343_2022','c343_2022_et_0018','Anexo I – Garantia – itens I e II','A garantia deverá oferecer cobertura e atendimento aos equipamentos fornecidos, assim como atendimento técnico presencial gratuito nas dependências do BNDES nas localidades do Rio de Janeiro, São Paulo, Recife e Brasília, cujos endereços estão dispostos no subitem 12.5.').
clause_of('c343_2022_et_0018','contrato_ocs_343_2022').
et_provenance('c343_2022_et_0018','et_ocs_343_2022',paragraphs([18])).
et_provenance_page('c343_2022_et_0018','et_ocs_343_2022',pages([29])).
et_specification('et_ocs_343_2022',18,'videoconference_items_i_and_ii','documented_item','A garantia deverá oferecer cobertura e atendimento aos equipamentos fornecidos, assim como atendimento técnico presencial gratuito nas dependências do BNDES nas localidades do Rio de Janeiro, São Paulo, Recife e Brasília, cujos endereços estão dispostos no subitem 12.5.').
contract_clause('contrato_ocs_343_2022','c343_2022_norm_0021','Anexo I – Garantia – itens I e II','A garantia deverá oferecer cobertura e atendimento aos equipamentos fornecidos, assim como atendimento técnico presencial gratuito nas dependências do BNDES nas localidades do Rio de Janeiro, São Paulo, Recife e Brasília, cujos endereços estão dispostos no subitem 12.5.').
clause_of('c343_2022_norm_0021','contrato_ocs_343_2022').
et_provenance('c343_2022_norm_0021','et_ocs_343_2022',paragraphs([18])).
et_provenance_page('c343_2022_norm_0021','et_ocs_343_2022',pages([29])).
document_unit_parent('c343_2022_norm_0021','c343_2022_et_0018').
action_type('provide_on_site_technical_support').
action_label('provide_on_site_technical_support','provide on site technical support').
et_legal_relation('c343_2022_norm_0021','duty_to_act','c343_2022_provider','provide_on_site_technical_support','none','general').
et_action_target('c343_2022_norm_0021','provide_on_site_technical_support','customer_it_equipment').
et_clause_scope('c343_2022_norm_0021','general').
instance_of('c343_2022_lm_0021','duty_to_act').
instance_of('c343_2022_lm_0021','hsp_burden_or_lack').
legal_moment_source('c343_2022_lm_0021','c343_2022_norm_0021').
legal_moment_bearer('c343_2022_lm_0021','c343_2022_provider').
legal_moment_action('c343_2022_lm_0021','provide_on_site_technical_support').
legal_moment_condition('c343_2022_lm_0021','none').
legal_moment_part_of_agreement('c343_2022_lm_0021','contrato_ocs_343_2022').
legal_relation_instance('c343_2022_norm_0021','duty_to_act','c343_2022_provider','provide_on_site_technical_support').
contract_clause('contrato_ocs_343_2022','c343_2022_norm_0022','Anexo I – Garantia – itens I e II','A garantia deverá oferecer cobertura e atendimento aos equipamentos fornecidos, assim como atendimento técnico presencial gratuito nas dependências do BNDES nas localidades do Rio de Janeiro, São Paulo, Recife e Brasília, cujos endereços estão dispostos no subitem 12.5.').
clause_of('c343_2022_norm_0022','contrato_ocs_343_2022').
et_provenance('c343_2022_norm_0022','et_ocs_343_2022',paragraphs([18])).
et_provenance_page('c343_2022_norm_0022','et_ocs_343_2022',pages([29])).
document_unit_parent('c343_2022_norm_0022','c343_2022_et_0018').
action_type('make_technician_available_for_on_site_support').
action_label('make_technician_available_for_on_site_support','make technician available for on site support').
et_legal_relation('c343_2022_norm_0022','duty_to_act','c343_2022_provider','make_technician_available_for_on_site_support','none','general').
et_action_target('c343_2022_norm_0022','make_technician_available_for_on_site_support','bndes_facilities').
et_clause_scope('c343_2022_norm_0022','general').
instance_of('c343_2022_lm_0022','duty_to_act').
instance_of('c343_2022_lm_0022','hsp_burden_or_lack').
legal_moment_source('c343_2022_lm_0022','c343_2022_norm_0022').
legal_moment_bearer('c343_2022_lm_0022','c343_2022_provider').
legal_moment_action('c343_2022_lm_0022','make_technician_available_for_on_site_support').
legal_moment_condition('c343_2022_lm_0022','none').
legal_moment_part_of_agreement('c343_2022_lm_0022','contrato_ocs_343_2022').
legal_relation_instance('c343_2022_norm_0022','duty_to_act','c343_2022_provider','make_technician_available_for_on_site_support').
et_source_paragraph('et_ocs_343_2022',19,'O atendimento presencial deverá ser realizado de segunda a sexta-feira, em dias úteis, no horário de 9 às 18 horas.').
et_source_item('et_ocs_343_2022',19,'Garantia – itens I e II – p. 29').
et_source_location('et_ocs_343_2022',19,pages([29])).
contract_clause('contrato_ocs_343_2022','c343_2022_et_0019','Anexo I – Garantia – itens I e II','O atendimento presencial deverá ser realizado de segunda a sexta-feira, em dias úteis, no horário de 9 às 18 horas.').
clause_of('c343_2022_et_0019','contrato_ocs_343_2022').
et_provenance('c343_2022_et_0019','et_ocs_343_2022',paragraphs([19])).
et_provenance_page('c343_2022_et_0019','et_ocs_343_2022',pages([29])).
et_specification('et_ocs_343_2022',19,'videoconference_items_i_and_ii','documented_item','O atendimento presencial deverá ser realizado de segunda a sexta-feira, em dias úteis, no horário de 9 às 18 horas.').
contract_clause('contrato_ocs_343_2022','c343_2022_norm_0023','Anexo I – Garantia – itens I e II','O atendimento presencial deverá ser realizado de segunda a sexta-feira, em dias úteis, no horário de 9 às 18 horas.').
clause_of('c343_2022_norm_0023','contrato_ocs_343_2022').
et_provenance('c343_2022_norm_0023','et_ocs_343_2022',paragraphs([19])).
et_provenance_page('c343_2022_norm_0023','et_ocs_343_2022',pages([29])).
document_unit_parent('c343_2022_norm_0023','c343_2022_et_0019').
action_type('provide_on_site_warranty_support_during_business_hours').
action_label('provide_on_site_warranty_support_during_business_hours','provide on site warranty support during business hours').
et_legal_relation('c343_2022_norm_0023','duty_to_act','c343_2022_provider','provide_on_site_warranty_support_during_business_hours','none','general').
et_action_target('c343_2022_norm_0023','provide_on_site_warranty_support_during_business_hours','customer_videoconference_equipment').
et_clause_scope('c343_2022_norm_0023','general').
instance_of('c343_2022_lm_0023','duty_to_act').
instance_of('c343_2022_lm_0023','hsp_burden_or_lack').
legal_moment_source('c343_2022_lm_0023','c343_2022_norm_0023').
legal_moment_bearer('c343_2022_lm_0023','c343_2022_provider').
legal_moment_action('c343_2022_lm_0023','provide_on_site_warranty_support_during_business_hours').
legal_moment_condition('c343_2022_lm_0023','none').
legal_moment_part_of_agreement('c343_2022_lm_0023','contrato_ocs_343_2022').
legal_relation_instance('c343_2022_norm_0023','duty_to_act','c343_2022_provider','provide_on_site_warranty_support_during_business_hours').
et_source_paragraph('et_ocs_343_2022',20,'A garantia deverá contemplar um tempo de resolução (reparo ou troca) não superior a 15 (quinze) dias úteis após a abertura do chamado.').
et_source_item('et_ocs_343_2022',20,'Garantia – itens I e II – p. 29').
et_source_location('et_ocs_343_2022',20,pages([29])).
contract_clause('contrato_ocs_343_2022','c343_2022_et_0020','Anexo I – Garantia – itens I e II','A garantia deverá contemplar um tempo de resolução (reparo ou troca) não superior a 15 (quinze) dias úteis após a abertura do chamado.').
clause_of('c343_2022_et_0020','contrato_ocs_343_2022').
et_provenance('c343_2022_et_0020','et_ocs_343_2022',paragraphs([20])).
et_provenance_page('c343_2022_et_0020','et_ocs_343_2022',pages([29])).
et_specification('et_ocs_343_2022',20,'videoconference_items_i_and_ii','documented_item','A garantia deverá contemplar um tempo de resolução (reparo ou troca) não superior a 15 (quinze) dias úteis após a abertura do chamado.').
contract_clause('contrato_ocs_343_2022','c343_2022_norm_0024','Anexo I – Garantia – itens I e II','A garantia deverá contemplar um tempo de resolução (reparo ou troca) não superior a 15 (quinze) dias úteis após a abertura do chamado.').
clause_of('c343_2022_norm_0024','contrato_ocs_343_2022').
et_provenance('c343_2022_norm_0024','et_ocs_343_2022',paragraphs([20])).
et_provenance_page('c343_2022_norm_0024','et_ocs_343_2022',pages([29])).
document_unit_parent('c343_2022_norm_0024','c343_2022_et_0020').
action_type('resolve_warranty_call_within_fifteen_working_days').
action_label('resolve_warranty_call_within_fifteen_working_days','resolve warranty call within fifteen working days').
et_legal_relation('c343_2022_norm_0024','duty_to_act','c343_2022_provider','resolve_warranty_call_within_fifteen_working_days','after_warranty_call','general').
et_action_target('c343_2022_norm_0024','resolve_warranty_call_within_fifteen_working_days','customer_videoconference_equipment').
et_clause_scope('c343_2022_norm_0024','general').
instance_of('c343_2022_lm_0024','duty_to_act').
instance_of('c343_2022_lm_0024','hsp_burden_or_lack').
legal_moment_source('c343_2022_lm_0024','c343_2022_norm_0024').
legal_moment_bearer('c343_2022_lm_0024','c343_2022_provider').
legal_moment_action('c343_2022_lm_0024','resolve_warranty_call_within_fifteen_working_days').
legal_moment_condition('c343_2022_lm_0024','after_warranty_call').
legal_moment_part_of_agreement('c343_2022_lm_0024','contrato_ocs_343_2022').
et_source_paragraph('et_ocs_343_2022',21,'O atendimento inicial poderá ocorrer através de contato telefônico, no qual, com a colaboração da equipe da Contratante, serão realizados testes e verificações para identificação do problema do equipamento. Caso seja identificada a necessidade de troca de peças nesta fase de diagnóstico, será acionado imediatamente o atendimento on-site, respeitando-se os prazos e níveis de serviço estabelecidos no Edital.').
et_source_item('et_ocs_343_2022',21,'Garantia – itens I e II – p. 29–30').
et_source_location('et_ocs_343_2022',21,pages([29,30])).
contract_clause('contrato_ocs_343_2022','c343_2022_et_0021','Anexo I – Garantia – itens I e II','O atendimento inicial poderá ocorrer através de contato telefônico, no qual, com a colaboração da equipe da Contratante, serão realizados testes e verificações para identificação do problema do equipamento. Caso seja identificada a necessidade de troca de peças nesta fase de diagnóstico, será acionado imediatamente o atendimento on-site, respeitando-se os prazos e níveis de serviço estabelecidos no Edital.').
clause_of('c343_2022_et_0021','contrato_ocs_343_2022').
et_provenance('c343_2022_et_0021','et_ocs_343_2022',paragraphs([21])).
et_provenance_page('c343_2022_et_0021','et_ocs_343_2022',pages([29,30])).
et_specification('et_ocs_343_2022',21,'videoconference_items_i_and_ii','documented_item','O atendimento inicial poderá ocorrer através de contato telefônico, no qual, com a colaboração da equipe da Contratante, serão realizados testes e verificações para identificação do problema do equipamento. Caso seja identificada a necessidade de troca de peças nesta fase de diagnóstico, será acionado imediatamente o atendimento on-site, respeitando-se os prazos e níveis de serviço estabelecidos no Edital.').
contract_clause('contrato_ocs_343_2022','c343_2022_norm_0025','Anexo I – Garantia – itens I e II','O atendimento inicial poderá ocorrer através de contato telefônico, no qual, com a colaboração da equipe da Contratante, serão realizados testes e verificações para identificação do problema do equipamento. Caso seja identificada a necessidade de troca de peças nesta fase de diagnóstico, será acionado imediatamente o atendimento on-site, respeitando-se os prazos e níveis de serviço estabelecidos no Edital.').
clause_of('c343_2022_norm_0025','contrato_ocs_343_2022').
et_provenance('c343_2022_norm_0025','et_ocs_343_2022',paragraphs([21])).
et_provenance_page('c343_2022_norm_0025','et_ocs_343_2022',pages([29,30])).
document_unit_parent('c343_2022_norm_0025','c343_2022_et_0021').
action_type('perform_initial_phone_diagnostics').
action_label('perform_initial_phone_diagnostics','perform initial phone diagnostics').
et_legal_relation('c343_2022_norm_0025','permission_to_act','c343_2022_provider','perform_initial_phone_diagnostics','none','general').
et_action_target('c343_2022_norm_0025','perform_initial_phone_diagnostics','customer_videoconference_equipment').
et_clause_scope('c343_2022_norm_0025','general').
instance_of('c343_2022_lm_0025','permission_to_act').
instance_of('c343_2022_lm_0025','hsp_entitlement').
legal_moment_source('c343_2022_lm_0025','c343_2022_norm_0025').
legal_moment_bearer('c343_2022_lm_0025','c343_2022_provider').
legal_moment_action('c343_2022_lm_0025','perform_initial_phone_diagnostics').
legal_moment_condition('c343_2022_lm_0025','none').
legal_moment_part_of_agreement('c343_2022_lm_0025','contrato_ocs_343_2022').
legal_relation_instance('c343_2022_norm_0025','permission_to_act','c343_2022_provider','perform_initial_phone_diagnostics').
contract_clause('contrato_ocs_343_2022','c343_2022_norm_0026','Anexo I – Garantia – itens I e II','O atendimento inicial poderá ocorrer através de contato telefônico, no qual, com a colaboração da equipe da Contratante, serão realizados testes e verificações para identificação do problema do equipamento. Caso seja identificada a necessidade de troca de peças nesta fase de diagnóstico, será acionado imediatamente o atendimento on-site, respeitando-se os prazos e níveis de serviço estabelecidos no Edital.').
clause_of('c343_2022_norm_0026','contrato_ocs_343_2022').
et_provenance('c343_2022_norm_0026','et_ocs_343_2022',paragraphs([21])).
et_provenance_page('c343_2022_norm_0026','et_ocs_343_2022',pages([29,30])).
document_unit_parent('c343_2022_norm_0026','c343_2022_et_0021').
et_legal_relation('c343_2022_norm_0026','duty_to_act','c343_2022_provider','provide_on_site_technical_support','if_replacement_parts_needed','general').
et_action_target('c343_2022_norm_0026','provide_on_site_technical_support','customer_it_equipment').
et_clause_scope('c343_2022_norm_0026','general').
instance_of('c343_2022_lm_0026','duty_to_act').
instance_of('c343_2022_lm_0026','hsp_burden_or_lack').
legal_moment_source('c343_2022_lm_0026','c343_2022_norm_0026').
legal_moment_bearer('c343_2022_lm_0026','c343_2022_provider').
legal_moment_action('c343_2022_lm_0026','provide_on_site_technical_support').
legal_moment_condition('c343_2022_lm_0026','if_replacement_parts_needed').
legal_moment_part_of_agreement('c343_2022_lm_0026','contrato_ocs_343_2022').
et_source_paragraph('et_ocs_343_2022',22,'A garantia deverá contemplar a reposição total de componentes e equipamentos em caso de defeito, sem custo adicional para o BNDES.').
et_source_item('et_ocs_343_2022',22,'Garantia – itens I e II – p. 30').
et_source_location('et_ocs_343_2022',22,pages([30])).
contract_clause('contrato_ocs_343_2022','c343_2022_et_0022','Anexo I – Garantia – itens I e II','A garantia deverá contemplar a reposição total de componentes e equipamentos em caso de defeito, sem custo adicional para o BNDES.').
clause_of('c343_2022_et_0022','contrato_ocs_343_2022').
et_provenance('c343_2022_et_0022','et_ocs_343_2022',paragraphs([22])).
et_provenance_page('c343_2022_et_0022','et_ocs_343_2022',pages([30])).
et_specification('et_ocs_343_2022',22,'videoconference_items_i_and_ii','documented_item','A garantia deverá contemplar a reposição total de componentes e equipamentos em caso de defeito, sem custo adicional para o BNDES.').
contract_clause('contrato_ocs_343_2022','c343_2022_norm_0027','Anexo I – Garantia – itens I e II','A garantia deverá contemplar a reposição total de componentes e equipamentos em caso de defeito, sem custo adicional para o BNDES.').
clause_of('c343_2022_norm_0027','contrato_ocs_343_2022').
et_provenance('c343_2022_norm_0027','et_ocs_343_2022',paragraphs([22])).
et_provenance_page('c343_2022_norm_0027','et_ocs_343_2022',pages([30])).
document_unit_parent('c343_2022_norm_0027','c343_2022_et_0022').
action_type('replace_defective_components_and_equipment').
action_label('replace_defective_components_and_equipment','replace defective components and equipment').
et_legal_relation('c343_2022_norm_0027','duty_to_act','c343_2022_provider','replace_defective_components_and_equipment','if_defect_occurs','general').
et_action_target('c343_2022_norm_0027','replace_defective_components_and_equipment','customer_videoconference_equipment').
et_clause_scope('c343_2022_norm_0027','general').
instance_of('c343_2022_lm_0027','duty_to_act').
instance_of('c343_2022_lm_0027','hsp_burden_or_lack').
legal_moment_source('c343_2022_lm_0027','c343_2022_norm_0027').
legal_moment_bearer('c343_2022_lm_0027','c343_2022_provider').
legal_moment_action('c343_2022_lm_0027','replace_defective_components_and_equipment').
legal_moment_condition('c343_2022_lm_0027','if_defect_occurs').
legal_moment_part_of_agreement('c343_2022_lm_0027','contrato_ocs_343_2022').
et_source_paragraph('et_ocs_343_2022',23,'Para cada atendimento técnico presencial realizado, deverá ser apresentado ao setor de manutenção do BNDES um relatório de atendimento técnico com numeração para cada atendimento, constando data e hora de abertura e de conclusão, descrevendo os problemas e defeitos apresentados, bem como os procedimentos efetuados para a efetivação do reparo e com identificação do técnico que efetuou o reparo.').
et_source_item('et_ocs_343_2022',23,'Garantia – itens I e II – p. 30').
et_source_location('et_ocs_343_2022',23,pages([30])).
contract_clause('contrato_ocs_343_2022','c343_2022_et_0023','Anexo I – Garantia – itens I e II','Para cada atendimento técnico presencial realizado, deverá ser apresentado ao setor de manutenção do BNDES um relatório de atendimento técnico com numeração para cada atendimento, constando data e hora de abertura e de conclusão, descrevendo os problemas e defeitos apresentados, bem como os procedimentos efetuados para a efetivação do reparo e com identificação do técnico que efetuou o reparo.').
clause_of('c343_2022_et_0023','contrato_ocs_343_2022').
et_provenance('c343_2022_et_0023','et_ocs_343_2022',paragraphs([23])).
et_provenance_page('c343_2022_et_0023','et_ocs_343_2022',pages([30])).
et_specification('et_ocs_343_2022',23,'videoconference_items_i_and_ii','documented_item','Para cada atendimento técnico presencial realizado, deverá ser apresentado ao setor de manutenção do BNDES um relatório de atendimento técnico com numeração para cada atendimento, constando data e hora de abertura e de conclusão, descrevendo os problemas e defeitos apresentados, bem como os procedimentos efetuados para a efetivação do reparo e com identificação do técnico que efetuou o reparo.').
contract_clause('contrato_ocs_343_2022','c343_2022_norm_0028','Anexo I – Garantia – itens I e II','Para cada atendimento técnico presencial realizado, deverá ser apresentado ao setor de manutenção do BNDES um relatório de atendimento técnico com numeração para cada atendimento, constando data e hora de abertura e de conclusão, descrevendo os problemas e defeitos apresentados, bem como os procedimentos efetuados para a efetivação do reparo e com identificação do técnico que efetuou o reparo.').
clause_of('c343_2022_norm_0028','contrato_ocs_343_2022').
et_provenance('c343_2022_norm_0028','et_ocs_343_2022',paragraphs([23])).
et_provenance_page('c343_2022_norm_0028','et_ocs_343_2022',pages([30])).
document_unit_parent('c343_2022_norm_0028','c343_2022_et_0023').
action_type('provide_on_site_service_report').
action_label('provide_on_site_service_report','provide on site service report').
et_legal_relation('c343_2022_norm_0028','duty_to_act','c343_2022_provider','provide_on_site_service_report','after_on_site_service','general').
et_action_target('c343_2022_norm_0028','provide_on_site_service_report','contracted_technical_support').
et_clause_scope('c343_2022_norm_0028','general').
instance_of('c343_2022_lm_0028','duty_to_act').
instance_of('c343_2022_lm_0028','hsp_burden_or_lack').
legal_moment_source('c343_2022_lm_0028','c343_2022_norm_0028').
legal_moment_bearer('c343_2022_lm_0028','c343_2022_provider').
legal_moment_action('c343_2022_lm_0028','provide_on_site_service_report').
legal_moment_condition('c343_2022_lm_0028','after_on_site_service').
legal_moment_part_of_agreement('c343_2022_lm_0028','contrato_ocs_343_2022').
et_source_paragraph('et_ocs_343_2022',24,'Na prestação da garantia, deverão ser respeitadas e obedecidas às diretrizes da Lei nº 12.305 de 2/8/2010, que institui a Política Nacional de Resíduos Sólidos, em especial ao que tange o mecanismo de logística reversa. A garantia deverá seguir e observar os procedimentos e orientações do fabricante e da legislação ambiental vigente quanto ao correto tratamento dos componentes eletrônicos que sejam substituídos ou descartados durante a vigência da garantia dos equipamentos e no tratamento de todo e qualquer lixo eletrônico produzido no processo.').
et_source_item('et_ocs_343_2022',24,'Garantia – itens I e II – p. 30').
et_source_location('et_ocs_343_2022',24,pages([30])).
contract_clause('contrato_ocs_343_2022','c343_2022_et_0024','Anexo I – Garantia – itens I e II','Na prestação da garantia, deverão ser respeitadas e obedecidas às diretrizes da Lei nº 12.305 de 2/8/2010, que institui a Política Nacional de Resíduos Sólidos, em especial ao que tange o mecanismo de logística reversa. A garantia deverá seguir e observar os procedimentos e orientações do fabricante e da legislação ambiental vigente quanto ao correto tratamento dos componentes eletrônicos que sejam substituídos ou descartados durante a vigência da garantia dos equipamentos e no tratamento de todo e qualquer lixo eletrônico produzido no processo.').
clause_of('c343_2022_et_0024','contrato_ocs_343_2022').
et_provenance('c343_2022_et_0024','et_ocs_343_2022',paragraphs([24])).
et_provenance_page('c343_2022_et_0024','et_ocs_343_2022',pages([30])).
et_specification('et_ocs_343_2022',24,'videoconference_items_i_and_ii','documented_item','Na prestação da garantia, deverão ser respeitadas e obedecidas às diretrizes da Lei nº 12.305 de 2/8/2010, que institui a Política Nacional de Resíduos Sólidos, em especial ao que tange o mecanismo de logística reversa. A garantia deverá seguir e observar os procedimentos e orientações do fabricante e da legislação ambiental vigente quanto ao correto tratamento dos componentes eletrônicos que sejam substituídos ou descartados durante a vigência da garantia dos equipamentos e no tratamento de todo e qualquer lixo eletrônico produzido no processo.').
contract_clause('contrato_ocs_343_2022','c343_2022_norm_0029','Anexo I – Garantia – itens I e II','Na prestação da garantia, deverão ser respeitadas e obedecidas às diretrizes da Lei nº 12.305 de 2/8/2010, que institui a Política Nacional de Resíduos Sólidos, em especial ao que tange o mecanismo de logística reversa. A garantia deverá seguir e observar os procedimentos e orientações do fabricante e da legislação ambiental vigente quanto ao correto tratamento dos componentes eletrônicos que sejam substituídos ou descartados durante a vigência da garantia dos equipamentos e no tratamento de todo e qualquer lixo eletrônico produzido no processo.').
clause_of('c343_2022_norm_0029','contrato_ocs_343_2022').
et_provenance('c343_2022_norm_0029','et_ocs_343_2022',paragraphs([24])).
et_provenance_page('c343_2022_norm_0029','et_ocs_343_2022',pages([30])).
document_unit_parent('c343_2022_norm_0029','c343_2022_et_0024').
action_type('comply_with_reverse_logistics_and_e_waste_requirements').
action_label('comply_with_reverse_logistics_and_e_waste_requirements','comply with reverse logistics and e waste requirements').
et_legal_relation('c343_2022_norm_0029','duty_to_act','c343_2022_provider','comply_with_reverse_logistics_and_e_waste_requirements','none','general').
et_action_target('c343_2022_norm_0029','comply_with_reverse_logistics_and_e_waste_requirements','customer_videoconference_equipment').
et_clause_scope('c343_2022_norm_0029','general').
instance_of('c343_2022_lm_0029','duty_to_act').
instance_of('c343_2022_lm_0029','hsp_burden_or_lack').
legal_moment_source('c343_2022_lm_0029','c343_2022_norm_0029').
legal_moment_bearer('c343_2022_lm_0029','c343_2022_provider').
legal_moment_action('c343_2022_lm_0029','comply_with_reverse_logistics_and_e_waste_requirements').
legal_moment_condition('c343_2022_lm_0029','none').
legal_moment_part_of_agreement('c343_2022_lm_0029','contrato_ocs_343_2022').
legal_relation_instance('c343_2022_norm_0029','duty_to_act','c343_2022_provider','comply_with_reverse_logistics_and_e_waste_requirements').
et_source_paragraph('et_ocs_343_2022',25,'Na ocasião da entrega, deverá ser feita junto ao BNDES a prova de procedência, por intermédio da apresentação de nota fiscal, dos equipamentos fabricados em território nacional ou para os importados que tenham sido adquiridos diretamente pela representação do fabricante estabelecida em território nacional. Para equipamentos ou componentes fabricados no exterior, que tenham sido importados diretamente pela Contratada, será obrigatório apresentar, também, o comprovante de importação emitido pela alfândega brasileira, juntamente com a comprovação da quitação do tributo estadual correspondente ou documento equivalente. Fica a critério do BNDES a comprovação, junto ao fabricante, da procedência do equipamento.').
et_source_item('et_ocs_343_2022',25,'Prazo, local e condições de entrega – p. 31').
et_source_location('et_ocs_343_2022',25,pages([31])).
contract_clause('contrato_ocs_343_2022','c343_2022_et_0025','Anexo I – Prazo, local e condições de entrega','Na ocasião da entrega, deverá ser feita junto ao BNDES a prova de procedência, por intermédio da apresentação de nota fiscal, dos equipamentos fabricados em território nacional ou para os importados que tenham sido adquiridos diretamente pela representação do fabricante estabelecida em território nacional. Para equipamentos ou componentes fabricados no exterior, que tenham sido importados diretamente pela Contratada, será obrigatório apresentar, também, o comprovante de importação emitido pela alfândega brasileira, juntamente com a comprovação da quitação do tributo estadual correspondente ou documento equivalente. Fica a critério do BNDES a comprovação, junto ao fabricante, da procedência do equipamento.').
clause_of('c343_2022_et_0025','contrato_ocs_343_2022').
et_provenance('c343_2022_et_0025','et_ocs_343_2022',paragraphs([25])).
et_provenance_page('c343_2022_et_0025','et_ocs_343_2022',pages([31])).
et_specification('et_ocs_343_2022',25,'videoconference_items_i_and_ii','documented_item','Na ocasião da entrega, deverá ser feita junto ao BNDES a prova de procedência, por intermédio da apresentação de nota fiscal, dos equipamentos fabricados em território nacional ou para os importados que tenham sido adquiridos diretamente pela representação do fabricante estabelecida em território nacional. Para equipamentos ou componentes fabricados no exterior, que tenham sido importados diretamente pela Contratada, será obrigatório apresentar, também, o comprovante de importação emitido pela alfândega brasileira, juntamente com a comprovação da quitação do tributo estadual correspondente ou documento equivalente. Fica a critério do BNDES a comprovação, junto ao fabricante, da procedência do equipamento.').
contract_clause('contrato_ocs_343_2022','c343_2022_norm_0030','Anexo I – Prazo, local e condições de entrega','Na ocasião da entrega, deverá ser feita junto ao BNDES a prova de procedência, por intermédio da apresentação de nota fiscal, dos equipamentos fabricados em território nacional ou para os importados que tenham sido adquiridos diretamente pela representação do fabricante estabelecida em território nacional. Para equipamentos ou componentes fabricados no exterior, que tenham sido importados diretamente pela Contratada, será obrigatório apresentar, também, o comprovante de importação emitido pela alfândega brasileira, juntamente com a comprovação da quitação do tributo estadual correspondente ou documento equivalente. Fica a critério do BNDES a comprovação, junto ao fabricante, da procedência do equipamento.').
clause_of('c343_2022_norm_0030','contrato_ocs_343_2022').
et_provenance('c343_2022_norm_0030','et_ocs_343_2022',paragraphs([25])).
et_provenance_page('c343_2022_norm_0030','et_ocs_343_2022',pages([31])).
document_unit_parent('c343_2022_norm_0030','c343_2022_et_0025').
action_type('provide_equipment_origin_and_import_documentation').
action_label('provide_equipment_origin_and_import_documentation','provide equipment origin and import documentation').
et_legal_relation('c343_2022_norm_0030','duty_to_act','c343_2022_provider','provide_equipment_origin_and_import_documentation','upon_delivery','general').
et_action_target('c343_2022_norm_0030','provide_equipment_origin_and_import_documentation','customer_it_equipment').
et_clause_scope('c343_2022_norm_0030','general').
instance_of('c343_2022_lm_0030','duty_to_act').
instance_of('c343_2022_lm_0030','hsp_burden_or_lack').
legal_moment_source('c343_2022_lm_0030','c343_2022_norm_0030').
legal_moment_bearer('c343_2022_lm_0030','c343_2022_provider').
legal_moment_action('c343_2022_lm_0030','provide_equipment_origin_and_import_documentation').
legal_moment_condition('c343_2022_lm_0030','upon_delivery').
legal_moment_part_of_agreement('c343_2022_lm_0030','contrato_ocs_343_2022').
et_source_paragraph('et_ocs_343_2022',26,'Para todos os equipamentos entregues, a Contratada responsável pelo fornecimento deverá disponibilizar ao BNDES documentação contendo os canais de atendimento e procedimentos para o acionamento da garantia, nos termos destas especificações.').
et_source_item('et_ocs_343_2022',26,'Prazo, local e condições de entrega – p. 31').
et_source_location('et_ocs_343_2022',26,pages([31])).
contract_clause('contrato_ocs_343_2022','c343_2022_et_0026','Anexo I – Prazo, local e condições de entrega','Para todos os equipamentos entregues, a Contratada responsável pelo fornecimento deverá disponibilizar ao BNDES documentação contendo os canais de atendimento e procedimentos para o acionamento da garantia, nos termos destas especificações.').
clause_of('c343_2022_et_0026','contrato_ocs_343_2022').
et_provenance('c343_2022_et_0026','et_ocs_343_2022',paragraphs([26])).
et_provenance_page('c343_2022_et_0026','et_ocs_343_2022',pages([31])).
et_specification('et_ocs_343_2022',26,'videoconference_items_i_and_ii','documented_item','Para todos os equipamentos entregues, a Contratada responsável pelo fornecimento deverá disponibilizar ao BNDES documentação contendo os canais de atendimento e procedimentos para o acionamento da garantia, nos termos destas especificações.').
contract_clause('contrato_ocs_343_2022','c343_2022_norm_0031','Anexo I – Prazo, local e condições de entrega','Para todos os equipamentos entregues, a Contratada responsável pelo fornecimento deverá disponibilizar ao BNDES documentação contendo os canais de atendimento e procedimentos para o acionamento da garantia, nos termos destas especificações.').
clause_of('c343_2022_norm_0031','contrato_ocs_343_2022').
et_provenance('c343_2022_norm_0031','et_ocs_343_2022',paragraphs([26])).
et_provenance_page('c343_2022_norm_0031','et_ocs_343_2022',pages([31])).
document_unit_parent('c343_2022_norm_0031','c343_2022_et_0026').
action_type('provide_warranty_contact_and_procedures_documentation').
action_label('provide_warranty_contact_and_procedures_documentation','provide warranty contact and procedures documentation').
et_legal_relation('c343_2022_norm_0031','duty_to_act','c343_2022_provider','provide_warranty_contact_and_procedures_documentation','upon_delivery','general').
et_action_target('c343_2022_norm_0031','provide_warranty_contact_and_procedures_documentation','customer_it_equipment').
et_clause_scope('c343_2022_norm_0031','general').
instance_of('c343_2022_lm_0031','duty_to_act').
instance_of('c343_2022_lm_0031','hsp_burden_or_lack').
legal_moment_source('c343_2022_lm_0031','c343_2022_norm_0031').
legal_moment_bearer('c343_2022_lm_0031','c343_2022_provider').
legal_moment_action('c343_2022_lm_0031','provide_warranty_contact_and_procedures_documentation').
legal_moment_condition('c343_2022_lm_0031','upon_delivery').
legal_moment_part_of_agreement('c343_2022_lm_0031','contrato_ocs_343_2022').
et_source_paragraph('et_ocs_343_2022',27,'Dentro do prazo de até 45 (quarenta e cinco) dias corridos, a contar da sua convocação pelo BNDES, a Contratada deverá entregar os equipamentos, conforme o pedido submetido, nas instalações do BNDES, quando, então, será emitido o Termo de Recebimento Provisório.').
et_source_item('et_ocs_343_2022',27,'Prazo, local e condições de entrega – p. 31').
et_source_location('et_ocs_343_2022',27,pages([31])).
contract_clause('contrato_ocs_343_2022','c343_2022_et_0027','Anexo I – Prazo, local e condições de entrega','Dentro do prazo de até 45 (quarenta e cinco) dias corridos, a contar da sua convocação pelo BNDES, a Contratada deverá entregar os equipamentos, conforme o pedido submetido, nas instalações do BNDES, quando, então, será emitido o Termo de Recebimento Provisório.').
clause_of('c343_2022_et_0027','contrato_ocs_343_2022').
et_provenance('c343_2022_et_0027','et_ocs_343_2022',paragraphs([27])).
et_provenance_page('c343_2022_et_0027','et_ocs_343_2022',pages([31])).
et_specification('et_ocs_343_2022',27,'videoconference_items_i_and_ii','documented_item','Dentro do prazo de até 45 (quarenta e cinco) dias corridos, a contar da sua convocação pelo BNDES, a Contratada deverá entregar os equipamentos, conforme o pedido submetido, nas instalações do BNDES, quando, então, será emitido o Termo de Recebimento Provisório.').
contract_clause('contrato_ocs_343_2022','c343_2022_norm_0032','Anexo I – Prazo, local e condições de entrega','Dentro do prazo de até 45 (quarenta e cinco) dias corridos, a contar da sua convocação pelo BNDES, a Contratada deverá entregar os equipamentos, conforme o pedido submetido, nas instalações do BNDES, quando, então, será emitido o Termo de Recebimento Provisório.').
clause_of('c343_2022_norm_0032','contrato_ocs_343_2022').
et_provenance('c343_2022_norm_0032','et_ocs_343_2022',paragraphs([27])).
et_provenance_page('c343_2022_norm_0032','et_ocs_343_2022',pages([31])).
document_unit_parent('c343_2022_norm_0032','c343_2022_et_0027').
action_type('deliver_equipment_to_customer_facilities').
action_label('deliver_equipment_to_customer_facilities','deliver equipment to customer facilities').
et_legal_relation('c343_2022_norm_0032','duty_to_act','c343_2022_provider','deliver_equipment_to_customer_facilities','upon_customer_convocation','general').
et_action_target('c343_2022_norm_0032','deliver_equipment_to_customer_facilities','customer_it_equipment').
et_clause_scope('c343_2022_norm_0032','general').
instance_of('c343_2022_lm_0032','duty_to_act').
instance_of('c343_2022_lm_0032','hsp_burden_or_lack').
legal_moment_source('c343_2022_lm_0032','c343_2022_norm_0032').
legal_moment_bearer('c343_2022_lm_0032','c343_2022_provider').
legal_moment_action('c343_2022_lm_0032','deliver_equipment_to_customer_facilities').
legal_moment_condition('c343_2022_lm_0032','upon_customer_convocation').
legal_moment_part_of_agreement('c343_2022_lm_0032','contrato_ocs_343_2022').
et_source_paragraph('et_ocs_343_2022',28,'A Contratada deverá informar a data de entrega com pelo menos 3 (três) dias úteis de antecedência. As entregas deverão ser realizadas em dias úteis, das 10 às 17 horas (horário local).').
et_source_item('et_ocs_343_2022',28,'Prazo, local e condições de entrega – p. 31–32').
et_source_location('et_ocs_343_2022',28,pages([31,32])).
contract_clause('contrato_ocs_343_2022','c343_2022_et_0028','Anexo I – Prazo, local e condições de entrega','A Contratada deverá informar a data de entrega com pelo menos 3 (três) dias úteis de antecedência. As entregas deverão ser realizadas em dias úteis, das 10 às 17 horas (horário local).').
clause_of('c343_2022_et_0028','contrato_ocs_343_2022').
et_provenance('c343_2022_et_0028','et_ocs_343_2022',paragraphs([28])).
et_provenance_page('c343_2022_et_0028','et_ocs_343_2022',pages([31,32])).
et_specification('et_ocs_343_2022',28,'videoconference_items_i_and_ii','documented_item','A Contratada deverá informar a data de entrega com pelo menos 3 (três) dias úteis de antecedência. As entregas deverão ser realizadas em dias úteis, das 10 às 17 horas (horário local).').
contract_clause('contrato_ocs_343_2022','c343_2022_norm_0033','Anexo I – Prazo, local e condições de entrega','A Contratada deverá informar a data de entrega com pelo menos 3 (três) dias úteis de antecedência. As entregas deverão ser realizadas em dias úteis, das 10 às 17 horas (horário local).').
clause_of('c343_2022_norm_0033','contrato_ocs_343_2022').
et_provenance('c343_2022_norm_0033','et_ocs_343_2022',paragraphs([28])).
et_provenance_page('c343_2022_norm_0033','et_ocs_343_2022',pages([31,32])).
document_unit_parent('c343_2022_norm_0033','c343_2022_et_0028').
action_type('notify_delivery_three_working_days_in_advance').
action_label('notify_delivery_three_working_days_in_advance','notify delivery three working days in advance').
et_legal_relation('c343_2022_norm_0033','duty_to_act','c343_2022_provider','notify_delivery_three_working_days_in_advance','before_delivery','general').
et_action_target('c343_2022_norm_0033','notify_delivery_three_working_days_in_advance','customer_it_equipment').
et_clause_scope('c343_2022_norm_0033','general').
instance_of('c343_2022_lm_0033','duty_to_act').
instance_of('c343_2022_lm_0033','hsp_burden_or_lack').
legal_moment_source('c343_2022_lm_0033','c343_2022_norm_0033').
legal_moment_bearer('c343_2022_lm_0033','c343_2022_provider').
legal_moment_action('c343_2022_lm_0033','notify_delivery_three_working_days_in_advance').
legal_moment_condition('c343_2022_lm_0033','before_delivery').
legal_moment_part_of_agreement('c343_2022_lm_0033','contrato_ocs_343_2022').
et_source_paragraph('et_ocs_343_2022',29,'Para o item I, as entregas deverão ser realizadas nas quantidades e endereços apresentados na tabela abaixo: Qtdade Item Endereço 115 Sistema de videoconferência Avenida República do Chile, nº 100, Par de microfones de Subsolo 2, Almoxarifado, Centro, Rio de expansão Janeiro – RJ 3 Sistema de videoconferência Av. Presidente Juscelino Kubitschek, 510, Par de microfones de 5º andar, Vila Nova Conceição, São Paulo expansão – SP 6 Sistema de videoconferência Centro Empresarial Parque Cidade, Setor Par de microfones de Comercial Sul – SCS, Quadra 09, Torre C, expansão 12° andar – Brasília, DF 2 Sistema de videoconferência Rua Padre Carapuceiro, 858, 18º e 19º andares, Centro Empresarial Queiroz Par de microfones de 0 Galvão, Torre Cícero Dias, Boa Viagem, expansão Recife – PE').
et_source_item('et_ocs_343_2022',29,'Prazo, local e condições de entrega – item I – p. 32').
et_source_location('et_ocs_343_2022',29,pages([32])).
contract_clause('contrato_ocs_343_2022','c343_2022_et_0029','Anexo I – Prazo, local e condições de entrega – item I','Para o item I, as entregas deverão ser realizadas nas quantidades e endereços apresentados na tabela abaixo: Qtdade Item Endereço 115 Sistema de videoconferência Avenida República do Chile, nº 100, Par de microfones de Subsolo 2, Almoxarifado, Centro, Rio de expansão Janeiro – RJ 3 Sistema de videoconferência Av. Presidente Juscelino Kubitschek, 510, Par de microfones de 5º andar, Vila Nova Conceição, São Paulo expansão – SP 6 Sistema de videoconferência Centro Empresarial Parque Cidade, Setor Par de microfones de Comercial Sul – SCS, Quadra 09, Torre C, expansão 12° andar – Brasília, DF 2 Sistema de videoconferência Rua Padre Carapuceiro, 858, 18º e 19º andares, Centro Empresarial Queiroz Par de microfones de 0 Galvão, Torre Cícero Dias, Boa Viagem, expansão Recife – PE').
clause_of('c343_2022_et_0029','contrato_ocs_343_2022').
et_provenance('c343_2022_et_0029','et_ocs_343_2022',paragraphs([29])).
et_provenance_page('c343_2022_et_0029','et_ocs_343_2022',pages([32])).
et_specification('et_ocs_343_2022',29,'videoconference_items_i_and_ii','documented_item','Para o item I, as entregas deverão ser realizadas nas quantidades e endereços apresentados na tabela abaixo: Qtdade Item Endereço 115 Sistema de videoconferência Avenida República do Chile, nº 100, Par de microfones de Subsolo 2, Almoxarifado, Centro, Rio de expansão Janeiro – RJ 3 Sistema de videoconferência Av. Presidente Juscelino Kubitschek, 510, Par de microfones de 5º andar, Vila Nova Conceição, São Paulo expansão – SP 6 Sistema de videoconferência Centro Empresarial Parque Cidade, Setor Par de microfones de Comercial Sul – SCS, Quadra 09, Torre C, expansão 12° andar – Brasília, DF 2 Sistema de videoconferência Rua Padre Carapuceiro, 858, 18º e 19º andares, Centro Empresarial Queiroz Par de microfones de 0 Galvão, Torre Cícero Dias, Boa Viagem, expansão Recife – PE').
contract_clause('contrato_ocs_343_2022','c343_2022_norm_0034','Anexo I – Prazo, local e condições de entrega – item I','Para o item I, as entregas deverão ser realizadas nas quantidades e endereços apresentados na tabela abaixo: Qtdade Item Endereço 115 Sistema de videoconferência Avenida República do Chile, nº 100, Par de microfones de Subsolo 2, Almoxarifado, Centro, Rio de expansão Janeiro – RJ 3 Sistema de videoconferência Av. Presidente Juscelino Kubitschek, 510, Par de microfones de 5º andar, Vila Nova Conceição, São Paulo expansão – SP 6 Sistema de videoconferência Centro Empresarial Parque Cidade, Setor Par de microfones de Comercial Sul – SCS, Quadra 09, Torre C, expansão 12° andar – Brasília, DF 2 Sistema de videoconferência Rua Padre Carapuceiro, 858, 18º e 19º andares, Centro Empresarial Queiroz Par de microfones de 0 Galvão, Torre Cícero Dias, Boa Viagem, expansão Recife – PE').
clause_of('c343_2022_norm_0034','contrato_ocs_343_2022').
et_provenance('c343_2022_norm_0034','et_ocs_343_2022',paragraphs([29])).
et_provenance_page('c343_2022_norm_0034','et_ocs_343_2022',pages([32])).
document_unit_parent('c343_2022_norm_0034','c343_2022_et_0029').
action_type('deliver_item_i_to_designated_locations').
action_label('deliver_item_i_to_designated_locations','deliver item i to designated locations').
et_legal_relation('c343_2022_norm_0034','duty_to_act','c343_2022_provider','deliver_item_i_to_designated_locations','none','general').
et_action_target('c343_2022_norm_0034','deliver_item_i_to_designated_locations','customer_videoconference_equipment').
et_clause_scope('c343_2022_norm_0034','general').
instance_of('c343_2022_lm_0034','duty_to_act').
instance_of('c343_2022_lm_0034','hsp_burden_or_lack').
legal_moment_source('c343_2022_lm_0034','c343_2022_norm_0034').
legal_moment_bearer('c343_2022_lm_0034','c343_2022_provider').
legal_moment_action('c343_2022_lm_0034','deliver_item_i_to_designated_locations').
legal_moment_condition('c343_2022_lm_0034','none').
legal_moment_part_of_agreement('c343_2022_lm_0034','contrato_ocs_343_2022').
legal_relation_instance('c343_2022_norm_0034','duty_to_act','c343_2022_provider','deliver_item_i_to_designated_locations').
et_source_paragraph('et_ocs_343_2022',30,'Para os itens II e III, as entregas deverão ser realizadas no endereço do Rio de Janeiro: Avenida República do Chile, nº 100, Subsolo 2, Almoxarifado, Centro, Rio de Janeiro – RJ.').
et_source_item('et_ocs_343_2022',30,'Prazo, local e condições de entrega – item II – p. 32').
et_source_location('et_ocs_343_2022',30,pages([32])).
contract_clause('contrato_ocs_343_2022','c343_2022_et_0030','Anexo I – Prazo, local e condições de entrega – item II','Para os itens II e III, as entregas deverão ser realizadas no endereço do Rio de Janeiro: Avenida República do Chile, nº 100, Subsolo 2, Almoxarifado, Centro, Rio de Janeiro – RJ.').
clause_of('c343_2022_et_0030','contrato_ocs_343_2022').
et_provenance('c343_2022_et_0030','et_ocs_343_2022',paragraphs([30])).
et_provenance_page('c343_2022_et_0030','et_ocs_343_2022',pages([32])).
et_specification('et_ocs_343_2022',30,'videoconference_items_i_and_ii','documented_item','Para os itens II e III, as entregas deverão ser realizadas no endereço do Rio de Janeiro: Avenida República do Chile, nº 100, Subsolo 2, Almoxarifado, Centro, Rio de Janeiro – RJ.').
contract_clause('contrato_ocs_343_2022','c343_2022_norm_0035','Anexo I – Prazo, local e condições de entrega – item II','Para os itens II e III, as entregas deverão ser realizadas no endereço do Rio de Janeiro: Avenida República do Chile, nº 100, Subsolo 2, Almoxarifado, Centro, Rio de Janeiro – RJ.').
clause_of('c343_2022_norm_0035','contrato_ocs_343_2022').
et_provenance('c343_2022_norm_0035','et_ocs_343_2022',paragraphs([30])).
et_provenance_page('c343_2022_norm_0035','et_ocs_343_2022',pages([32])).
document_unit_parent('c343_2022_norm_0035','c343_2022_et_0030').
action_type('deliver_to_rio_de_janeiro_warehouse').
action_label('deliver_to_rio_de_janeiro_warehouse','deliver to rio de janeiro warehouse').
et_legal_relation('c343_2022_norm_0035','duty_to_act','c343_2022_provider','deliver_to_rio_de_janeiro_warehouse','none','general').
et_action_target('c343_2022_norm_0035','deliver_to_rio_de_janeiro_warehouse','customer_videoconference_equipment').
et_clause_scope('c343_2022_norm_0035','general').
instance_of('c343_2022_lm_0035','duty_to_act').
instance_of('c343_2022_lm_0035','hsp_burden_or_lack').
legal_moment_source('c343_2022_lm_0035','c343_2022_norm_0035').
legal_moment_bearer('c343_2022_lm_0035','c343_2022_provider').
legal_moment_action('c343_2022_lm_0035','deliver_to_rio_de_janeiro_warehouse').
legal_moment_condition('c343_2022_lm_0035','none').
legal_moment_part_of_agreement('c343_2022_lm_0035','contrato_ocs_343_2022').
legal_relation_instance('c343_2022_norm_0035','duty_to_act','c343_2022_provider','deliver_to_rio_de_janeiro_warehouse').
et_source_paragraph('et_ocs_343_2022',31,'No prazo de até 10 (dez) dias úteis, a contar da emissão do seu Termo de Recebimento Provisório, a Comissão de Recebimento do BNDES avaliará uma parcela aleatória de 10% (dez por cento) do quantitativo total dos equipamentos entregues.').
et_source_item('et_ocs_343_2022',31,'Recebimento – p. 32').
et_source_location('et_ocs_343_2022',31,pages([32])).
contract_clause('contrato_ocs_343_2022','c343_2022_et_0031','Anexo I – Recebimento','No prazo de até 10 (dez) dias úteis, a contar da emissão do seu Termo de Recebimento Provisório, a Comissão de Recebimento do BNDES avaliará uma parcela aleatória de 10% (dez por cento) do quantitativo total dos equipamentos entregues.').
clause_of('c343_2022_et_0031','contrato_ocs_343_2022').
et_provenance('c343_2022_et_0031','et_ocs_343_2022',paragraphs([31])).
et_provenance_page('c343_2022_et_0031','et_ocs_343_2022',pages([32])).
et_specification('et_ocs_343_2022',31,'videoconference_items_i_and_ii','documented_item','No prazo de até 10 (dez) dias úteis, a contar da emissão do seu Termo de Recebimento Provisório, a Comissão de Recebimento do BNDES avaliará uma parcela aleatória de 10% (dez por cento) do quantitativo total dos equipamentos entregues.').
contract_clause('contrato_ocs_343_2022','c343_2022_norm_0036','Anexo I – Recebimento','No prazo de até 10 (dez) dias úteis, a contar da emissão do seu Termo de Recebimento Provisório, a Comissão de Recebimento do BNDES avaliará uma parcela aleatória de 10% (dez por cento) do quantitativo total dos equipamentos entregues.').
clause_of('c343_2022_norm_0036','contrato_ocs_343_2022').
et_provenance('c343_2022_norm_0036','et_ocs_343_2022',paragraphs([31])).
et_provenance_page('c343_2022_norm_0036','et_ocs_343_2022',pages([32])).
document_unit_parent('c343_2022_norm_0036','c343_2022_et_0031').
action_type('inspect_ten_percent_sample').
action_label('inspect_ten_percent_sample','inspect ten percent sample').
et_legal_relation('c343_2022_norm_0036','duty_to_act','c343_2022_customer','inspect_ten_percent_sample','after_provisional_receipt','general').
et_action_target('c343_2022_norm_0036','inspect_ten_percent_sample','customer_it_equipment').
et_clause_scope('c343_2022_norm_0036','general').
instance_of('c343_2022_lm_0036','duty_to_act').
instance_of('c343_2022_lm_0036','sc_burden_or_lack').
legal_moment_source('c343_2022_lm_0036','c343_2022_norm_0036').
legal_moment_bearer('c343_2022_lm_0036','c343_2022_customer').
legal_moment_action('c343_2022_lm_0036','inspect_ten_percent_sample').
legal_moment_condition('c343_2022_lm_0036','after_provisional_receipt').
legal_moment_part_of_agreement('c343_2022_lm_0036','contrato_ocs_343_2022').
et_source_paragraph('et_ocs_343_2022',32,'Caso o quantitativo de bens a serem entregues seja considerado não conforme, ou seja, o número de equipamentos com defeitos e não conformidades seja maior que 10% (dez por cento) da parcela verificada, a Contratada terá o prazo de 10 (dez) dias úteis, a contar da sua convocação pelo BNDES, para substituir a totalidade dos equipamentos fornecidos.').
et_source_item('et_ocs_343_2022',32,'Recebimento – p. 32–33').
et_source_location('et_ocs_343_2022',32,pages([32,33])).
contract_clause('contrato_ocs_343_2022','c343_2022_et_0032','Anexo I – Recebimento','Caso o quantitativo de bens a serem entregues seja considerado não conforme, ou seja, o número de equipamentos com defeitos e não conformidades seja maior que 10% (dez por cento) da parcela verificada, a Contratada terá o prazo de 10 (dez) dias úteis, a contar da sua convocação pelo BNDES, para substituir a totalidade dos equipamentos fornecidos.').
clause_of('c343_2022_et_0032','contrato_ocs_343_2022').
et_provenance('c343_2022_et_0032','et_ocs_343_2022',paragraphs([32])).
et_provenance_page('c343_2022_et_0032','et_ocs_343_2022',pages([32,33])).
et_specification('et_ocs_343_2022',32,'videoconference_items_i_and_ii','documented_item','Caso o quantitativo de bens a serem entregues seja considerado não conforme, ou seja, o número de equipamentos com defeitos e não conformidades seja maior que 10% (dez por cento) da parcela verificada, a Contratada terá o prazo de 10 (dez) dias úteis, a contar da sua convocação pelo BNDES, para substituir a totalidade dos equipamentos fornecidos.').
contract_clause('contrato_ocs_343_2022','c343_2022_norm_0037','Anexo I – Recebimento','Caso o quantitativo de bens a serem entregues seja considerado não conforme, ou seja, o número de equipamentos com defeitos e não conformidades seja maior que 10% (dez por cento) da parcela verificada, a Contratada terá o prazo de 10 (dez) dias úteis, a contar da sua convocação pelo BNDES, para substituir a totalidade dos equipamentos fornecidos.').
clause_of('c343_2022_norm_0037','contrato_ocs_343_2022').
et_provenance('c343_2022_norm_0037','et_ocs_343_2022',paragraphs([32])).
et_provenance_page('c343_2022_norm_0037','et_ocs_343_2022',pages([32,33])).
document_unit_parent('c343_2022_norm_0037','c343_2022_et_0032').
action_type('replace_all_nonconforming_equipment').
action_label('replace_all_nonconforming_equipment','replace all nonconforming equipment').
et_legal_relation('c343_2022_norm_0037','duty_to_act','c343_2022_provider','replace_all_nonconforming_equipment','if_sample_nonconformity_exceeds_threshold','general').
et_action_target('c343_2022_norm_0037','replace_all_nonconforming_equipment','customer_it_equipment').
et_clause_scope('c343_2022_norm_0037','general').
instance_of('c343_2022_lm_0037','duty_to_act').
instance_of('c343_2022_lm_0037','hsp_burden_or_lack').
legal_moment_source('c343_2022_lm_0037','c343_2022_norm_0037').
legal_moment_bearer('c343_2022_lm_0037','c343_2022_provider').
legal_moment_action('c343_2022_lm_0037','replace_all_nonconforming_equipment').
legal_moment_condition('c343_2022_lm_0037','if_sample_nonconformity_exceeds_threshold').
legal_moment_part_of_agreement('c343_2022_lm_0037','contrato_ocs_343_2022').
et_source_paragraph('et_ocs_343_2022',33,'Para os itens I e II, o(s) Contratado(s) deverão prestar garantia contratual de 5% (cinco por cento) sobre o valor global do Contrato, na modalidade que vier a escolher, dentre as previstas no §1º do art. 70, da Lei nº 13.303/2016, no prazo de até 10 (dez) dias úteis a contar da convocação, sob pena de aplicação de penalidades nos termos do Contrato. A exigência da garantia no percentual indicado visa a assegurar ao BNDES o ressarcimento de eventuais prejuízos e inadimplementos, haja vista a criticidade dos serviços para a consecução do objeto sem onerar excessivamente a proposta de preços para o objeto.').
et_source_item('et_ocs_343_2022',33,'Garantia contratual – itens I e II – p. 34').
et_source_location('et_ocs_343_2022',33,pages([34])).
contract_clause('contrato_ocs_343_2022','c343_2022_et_0033','Anexo I – Garantia contratual – itens I e II','Para os itens I e II, o(s) Contratado(s) deverão prestar garantia contratual de 5% (cinco por cento) sobre o valor global do Contrato, na modalidade que vier a escolher, dentre as previstas no §1º do art. 70, da Lei nº 13.303/2016, no prazo de até 10 (dez) dias úteis a contar da convocação, sob pena de aplicação de penalidades nos termos do Contrato. A exigência da garantia no percentual indicado visa a assegurar ao BNDES o ressarcimento de eventuais prejuízos e inadimplementos, haja vista a criticidade dos serviços para a consecução do objeto sem onerar excessivamente a proposta de preços para o objeto.').
clause_of('c343_2022_et_0033','contrato_ocs_343_2022').
et_provenance('c343_2022_et_0033','et_ocs_343_2022',paragraphs([33])).
et_provenance_page('c343_2022_et_0033','et_ocs_343_2022',pages([34])).
et_specification('et_ocs_343_2022',33,'videoconference_items_i_and_ii','documented_item','Para os itens I e II, o(s) Contratado(s) deverão prestar garantia contratual de 5% (cinco por cento) sobre o valor global do Contrato, na modalidade que vier a escolher, dentre as previstas no §1º do art. 70, da Lei nº 13.303/2016, no prazo de até 10 (dez) dias úteis a contar da convocação, sob pena de aplicação de penalidades nos termos do Contrato. A exigência da garantia no percentual indicado visa a assegurar ao BNDES o ressarcimento de eventuais prejuízos e inadimplementos, haja vista a criticidade dos serviços para a consecução do objeto sem onerar excessivamente a proposta de preços para o objeto.').
contract_clause('contrato_ocs_343_2022','c343_2022_norm_0038','Anexo I – Garantia contratual – itens I e II','Para os itens I e II, o(s) Contratado(s) deverão prestar garantia contratual de 5% (cinco por cento) sobre o valor global do Contrato, na modalidade que vier a escolher, dentre as previstas no §1º do art. 70, da Lei nº 13.303/2016, no prazo de até 10 (dez) dias úteis a contar da convocação, sob pena de aplicação de penalidades nos termos do Contrato. A exigência da garantia no percentual indicado visa a assegurar ao BNDES o ressarcimento de eventuais prejuízos e inadimplementos, haja vista a criticidade dos serviços para a consecução do objeto sem onerar excessivamente a proposta de preços para o objeto.').
clause_of('c343_2022_norm_0038','contrato_ocs_343_2022').
et_provenance('c343_2022_norm_0038','et_ocs_343_2022',paragraphs([33])).
et_provenance_page('c343_2022_norm_0038','et_ocs_343_2022',pages([34])).
document_unit_parent('c343_2022_norm_0038','c343_2022_et_0033').
action_type('provide_contract_performance_guarantee').
action_label('provide_contract_performance_guarantee','provide contract performance guarantee').
et_legal_relation('c343_2022_norm_0038','duty_to_act','c343_2022_provider','provide_contract_performance_guarantee','following_convocation','general').
et_action_target('c343_2022_norm_0038','provide_contract_performance_guarantee','contract_performance_guarantee').
et_clause_scope('c343_2022_norm_0038','general').
instance_of('c343_2022_lm_0038','duty_to_act').
instance_of('c343_2022_lm_0038','hsp_burden_or_lack').
legal_moment_source('c343_2022_lm_0038','c343_2022_norm_0038').
legal_moment_bearer('c343_2022_lm_0038','c343_2022_provider').
legal_moment_action('c343_2022_lm_0038','provide_contract_performance_guarantee').
legal_moment_condition('c343_2022_lm_0038','following_convocation').
legal_moment_part_of_agreement('c343_2022_lm_0038','contrato_ocs_343_2022').
contract_annex('contrato_ocs_343_2022',1,'Termo de Referência / Especificações Técnicas',pages(24,35),'onboarded').
contract_annex('contrato_ocs_343_2022',2,'Proposta',pages(36,38),'supplementary_onboarding').
onboarding_scope('doc_ocs_343_2022',pages(36,38),'commercial_proposal').
annex_document_status('contrato_ocs_343_2022',2,'executed_contract_annex').
annex_source_unit('doc_ocs_343_2022',2,'pagina_36',[36],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO II – PROPOSTAS 36').
annex_source_unit('doc_ocs_343_2022',2,'pagina_37',[37],'HD SOLUÇÕES TECNOLÓGICAS LTDA CNPJ 39.378.032/0001-60 END: AV. ANTÔNIO GIL VELOSO 1818 LOJA 01, Box 01 - PRAIA DA COSTA – VILA VELHA/ES REPRESENTANTE LEGAL: Márcia da Silva Cruz Rocha CPF 039.777.446.07 CONTATO: nilson@videobrax.com FONE: (11) 4280-1800 PROPOSTA COMERCIAL Ao PREGÃO ELETRÔNICO Nº 39/2022 – BNDES Sistemas de Videoconferência – Itens I e II: ITEM QTD ESPECIFICAÇÃO MARCA/MODELO VALOR UNIT VALOR TOTAL 126 Sistemas De Videoconferência GoPresence Teams 2a R$5.556,00 R$700.056,00 01 Par De Microfone De Expansão Para 34 Pares De Microfones De Extensão R$1.790,00 R$60.860,00 GoPresence Teams 2a TOTAL GLOBAL R$760.916,00 Declaro ter ciência e aceitar todas as exigências do Edital do Pregão em referência, bem como todas as condições de execução do objeto, propondo sua execução pelo valor global de R$760.916,00 (setecentos e sessenta mil novecentos e dezesseis reais), observado(s) o(s) valor(es) unitário(s) cotado(s) na(s) planilha(s) acima. Declara, outrossim, que o valor proposto inclui todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhistas, contribuições, transporte, viagens, seguro e insumos), necessários ao cumprimento integral do objeto. Vila Velha, 21 de novembro de 2022. MARCIA DA SILVA Assinado de forma digital por MARCIA DA SILVA CRUZ CRUZ ROCHA:03977744607 ROCHA:03977744607 Dados: 2022.11.21 16:40:11 -03''00'' _________________________________________ Márcia da Silva Cruz Rocha Representante Legal').
annex_source_unit('doc_ocs_343_2022',2,'pagina_38',[38],'HD SOLUÇÕES TECNOLÓGICAS LTDA CNPJ 39.378.032/0001-60 END: AV. ANTÔNIO GIL VELOSO 1818 LOJA 01, Box 01 - PRAIA DA COSTA – VILA VELHA/ES REPRESENTANTE LEGAL: Márcia da Silva Cruz Rocha CPF 039.777.446.07 CONTATO: nilson@videobrax.com FONE: (11) 4280-1800 PROPOSTA COMERCIAL Ao PREGÃO ELETRÔNICO Nº 39/2022 – BNDES Sistemas de Videoconferência – Itens I e II: ITEM QTD ESPECIFICAÇÃO MARCA/MODELO VALOR UNIT VALOR TOTAL GoPresence Teams 2ª 41 Sistemas De Videoconferência R$5.556,00 Garantia de 36 meses 02 Par De Microfone De Expansão Para R$ 247.486,00 11 Pares De Microfones De Extensão GoPresence Teams 2ª R$1.790,00 Garantia de 36 meses TOTAL GLOBAL R$ 247.486,00 Declaro ter ciência e aceitar todas as exigências do Edital do Pregão em referência, bem como todas as condições de execução do objeto, propondo sua execução pelo valor global de R$ 247.486,00 (duzentos e quarenta e sete mil quatrocentos e oitenta e seis reais), observado(s) o(s) valor(es) unitário(s) cotado(s) na(s) planilha(s) acima. Declara, outrossim, que o valor proposto inclui todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhistas, contribuições, transporte, viagens, seguro e insumos), necessários ao cumprimento integral do objeto. Vila Velha, 29 de novembro de 2022. Assinado de forma digital por MARCIA DA SILVA CRUZ MARCIA DA SILVA CRUZ ROCHA:03977744607 ROCHA:03977744607 Dados: 2022.11.29 12:17:51 -03''00'' _________________________________________ Márcia da Silva Cruz Rocha Representante Legal').
contract_annex('contrato_ocs_343_2022',3,'Matriz de Riscos',pages(39,41),'supplementary_onboarding').
onboarding_scope('doc_ocs_343_2022',pages(39,41),'risk_matrix').
annex_document_status('contrato_ocs_343_2022',3,'executed_contract_annex').
annex_source_unit('doc_ocs_343_2022',3,'pagina_39',[39],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO III – MATRIZ DE RISCO Categoria Descrição Consequência Medidas Alocação do Mitigadoras do Risco Risco Atraso na execução Aumento do Diligência do Contratad do objeto contratual custo do produto Contratado na o por culpa do e/ou do serviço. execução Contratado. contratual. Fatos retardadores Aumento do Planejamento Contratad ou impeditivos da custo do produto empresarial. o execução do e/ou do serviço. Contrato próprios do risco ordinário da atividade empresarial ou da Risco execução. Atinente Ao Fatos retardadores Aumento do Revisão de BNDES Tempo da ou impeditivos da custo do produto preço. Execução execução do e/ou do serviço. Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço do Contratado. 39').
annex_source_unit('doc_ocs_343_2022',3,'pagina_40',[40],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Alteração de Aumento ou Planejamento Contratad enquadramento diminuição do tributário. o tributário, em razão lucro do do resultado ou de Contratado. mudança da atividade empresarial, bem Risco da como por erro do Atividade Contratado na Empresarial avaliação da hipótese de incidência tributária. Variação da taxa de Aumento ou Instrumentos Contratad câmbio. diminuição do financeiros de o custo do produto proteção e/ou do serviço. cambial (hedge). Elevação dos custos Aumento do Planejamento Contratad operacionais para o custo do produto empresarial. o desenvolvimento da e/ou do serviço. atividade empresarial em geral e para a execução do objeto em particular, tais como aumento de preços de insumos, prestadores de serviço e mão de obra. 40').
annex_source_unit('doc_ocs_343_2022',3,'pagina_41',[41],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Responsabilização Débito ou crédito Ressarciment Contratado do BNDES por tributário ou fiscal o, pelo recolhimento (não tributário). Contratado, indevido em valor ou retenção menor ou maior que de pagamento Risco o necessário, ou e Tributário ainda de ausência compensação e Fiscal (não de recolhimento, com valores a tributário) quando devido, sem este devidos, que haja culpa do da quantia BNDES. despendida pelo BNDES. 41').
contract_annex('contrato_ocs_343_2022',4,'Termo de Confidencialidade para Representante Legal',pages(42,44),'supplementary_onboarding').
onboarding_scope('doc_ocs_343_2022',pages(42,44),'representative_confidentiality_term').
annex_source_unit('doc_ocs_343_2022',4,'pagina_42',[42],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO IV – TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL HD SOLUÇÕES TECNOLÓGICAS LTDA, com sede em Av. Antonio Gil Veloso nº 1818 Box 01, Praia da Costa, Vila Velha/ES, CEP nº 29.101-018, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 39.378.032/0001-60, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 343/2022, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; 42').
annex_source_unit('doc_ocs_343_2022',4,'pagina_43',[43],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Dados pessoais, especialmente de pessoa natural, independentemente do objeto do contrato envolver ou não o processamento de tais dados nos termos da Lei Geral de Proteção de Dados; VI. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 343/2022. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 343/2022, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 343/2022, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 343/2022, a observância do presente Termo, adotando todas 43').
annex_source_unit('doc_ocs_343_2022',4,'pagina_44',[44],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA OITAVA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 343/2022. DE ACORDO, _______________________________________ RESPONSÁVEL 44').
contract_risk_allocation('contrato_ocs_343_2022','c343_2022_risk_39_104','Risco atinente ao tempo da execução','Atraso na execução do objeto contratual por culpa do Contratado.','Aumento do custo do produto e/ou do serviço.','Diligência do Contratado na execução contratual.','Contratad o').
contract_risk_allocation_source('c343_2022_risk_39_104','doc_ocs_343_2022',39,104).
contract_risk_allocation('contrato_ocs_343_2022','c343_2022_risk_39_108','Risco atinente ao tempo da execução','Fatos retardadores ou impeditivos da execução do Contrato próprios do risco ordinário da atividade empresarial ou da execução.','Aumento do custo do produto e/ou do serviço.','Planejamento empresarial.','Contratad o').
contract_risk_allocation_source('c343_2022_risk_39_108','doc_ocs_343_2022',39,108).
contract_risk_allocation('contrato_ocs_343_2022','c343_2022_risk_39_116','Risco atinente ao tempo da execução','Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço do Contratado.','Aumento do custo do produto e/ou do serviço.','Revisão de preço.','BNDES').
contract_risk_allocation_source('c343_2022_risk_39_116','doc_ocs_343_2022',39,116).
contract_risk_allocation('contrato_ocs_343_2022','c343_2022_risk_40_101','Risco da atividade empresarial','Alteração de enquadramento tributário, em razão do resultado ou de mudança da atividade empresarial, bem como por erro do Contratado na avaliação da hipótese de incidência tributária.','Aumento ou diminuição do lucro do Contratado.','Planejamento tributário.','Contratad o').
contract_risk_allocation_source('c343_2022_risk_40_101','doc_ocs_343_2022',40,101).
contract_risk_allocation('contrato_ocs_343_2022','c343_2022_risk_40_106','Risco da atividade empresarial','Variação da taxa de câmbio.','Aumento ou diminuição do custo do produto e/ou do serviço.','Instrumentos financeiros de proteção cambial (hedge).','Contratad o').
contract_risk_allocation_source('c343_2022_risk_40_106','doc_ocs_343_2022',40,106).
contract_risk_allocation('contrato_ocs_343_2022','c343_2022_risk_40_107','Risco da atividade empresarial','Elevação dos custos operacionais para o desenvolvimento da atividade empresarial em geral e para a execução do objeto em particular, tais como aumento de preços de insumos, prestadores de serviço e mão de obra.','Aumento do custo do produto e/ou do serviço.','Planejamento empresarial.','Contratad o').
contract_risk_allocation_source('c343_2022_risk_40_107','doc_ocs_343_2022',40,107).
contract_risk_allocation('contrato_ocs_343_2022','c343_2022_risk_41_101','Riscos tributários e fiscais','Responsabilização do BNDES por recolhimento indevido em valor menor ou maior que o necessário, ou ainda de ausência de recolhimento, quando devido, sem que haja culpa do BNDES.','Débito ou crédito tributário ou fiscal (não tributário).','Ressarciment o, pelo Contratado, ou retenção de pagamento e compensação com valores a este devidos, da quantia despendida pelo BNDES.','Contratado').
contract_risk_allocation_source('c343_2022_risk_41_101','doc_ocs_343_2022',41,101).
% Anexo IV: texto preservado como fonte documental. Corpo prevê assinatura mediante solicitação; não se presume assinatura independente do termo.
% Não se afirma execução de obrigações, incidência de risco ou acesso efetivo.
% Matriz de riscos: cenários legíveis selecionados; demais linhas preservadas nas páginas documentais.
