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

% === ABox: OCS 167/2023 ===
% Fonte exclusiva: documento contratual e seus anexos; TBox congelada.
% Transcrição normalizada; OCR identificado por página. Posições reificadas selecionadas, não exaustivas.
onboarding_ontology('KOA_Service_Contract_TBox.pl','e2db51bbfa979f503f3566069a1d5c7614b84c4bb88cb116a30b46b8550f9e21').
onboarding_source('doc_ocs_167_2023','Contrato_OCS_167_2023.pdf','bb514ff64dbf3846fecea309a8191bb762fe2081cb42d3a833d5e0857f42d251',50).
fkm_document_for_contract('doc_ocs_167_2023','contrato_ocs_167_2023').
source_page('doc_ocs_167_2023',1,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CONTRATO OCS Nº 167/2023 CONTRATO SAP Nº 4400005533 CONTRATO DE FORNECIMENTO DE BENS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E TYCO SERVIÇOS DE COMÉRCIO DE INFORMÁTICA LTDA, NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e TYCO SERVIÇOS DE COMÉRCIO DE INFORMÁTICA LTDA, com sede em Avenida Zélia de Lima Rosa, nº 1089, Bairro: Portal Ville, Azaléia – Boituva – São Paulo inscrito(a) no Cadastro Nacional de Pessoas Jurídicas sob o nº 33.260.627/0001-30, doravante denominado simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 004/2023 - BNDES, autorizado em 24/03/2023, por intermédio da IP ATI/DESET nº 003/2023, de 21/03/2023, conforme previsão orçamentária sob rubrica n° 1750100071, centro de custo nº BN30005000 - ATI/DESET, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes: CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto o fornecimento de computadores portáteis (notebooks), conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 004/2023 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA SEGUNDA – VIGÊNCIA O presente Contrato terá duração de 6 (seis) meses, a contar da data de sua assinatura. CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. 1').
source_page('doc_ocs_167_2023',2,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA QUARTA – RECEBIMENTO DO OBJETO O BNDES efetuará o recebimento do objeto, através da Comissão de Recebimento mencionada na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato. CLÁUSULA QUINTA - GARANTIA DOS BENS FORNECIDOS A garantia será de 36 (trinta e seis) meses, contados do recebimento definitivo dos bens em questão, salvo se a proposta (Anexo II deste Contrato) previr prazo maior, observado o disposto no Anexo I (Termo de Referência) deste Contrato. Parágrafo Primeiro A garantia ocorrerá sem nenhum ônus para o BNDES e será prestada sob responsabilidade do CONTRATADO, inclusive quando for necessário o transporte dos bens ou ainda o traslado e a hospedagem de técnicos do CONTRATADO ou qualquer outro tipo de serviço necessário para o cumprimento da garantia. Parágrafo Segundo O CONTRATADO deverá solucionar todos os vícios e defeitos apresentados pelos bens, dentro do período de garantia, no prazo de 5 (cinco) dias a contar da data da abertura do chamado ou da retirada do equipamento, podendo substitui-los por outros bens, novos e perfeitos, que atendam às mesmas especificações estipuladas neste Contrato e em seus Anexos, no mesmo prazo para o conserto. CLÁUSULA SEXTA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 690.030,00 (seiscentos e noventa mil e trinta reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento: Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato. Parágrafo Segundo Na hipótese de o objeto ser parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis. Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO. Parágrafo Quarto 2').
source_page('doc_ocs_167_2023',3,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo, conforme o caso: I. complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato; ou II. reverter o excedente como lucro, sendo facultada ao BNDES a promoção de negociação com vistas a eventual prorrogação contratual. CLÁUSULA SÉTIMA – PAGAMENTO O BNDES efetuará o pagamento referente ao objeto deste Contrato, em parcela única, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento. Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte do fornecimento do bem. Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso. Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento. Parágrafo Quarto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento. Parágrafo Quinto 3').
source_page('doc_ocs_167_2023',4,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações: I. número da Ordem de Compra/Serviço – OCS; II. número SAP do Contrato; III. número do pedido SAP, a ser informado pelo Gestor do Contrato; IV. descrição detalhada do objeto executado e dos respectivos valores; V. período de referência da execução do objeto; VI. nome e número do [CNPJ / CPF] do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso; VII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal; VIII. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores; IX. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES; X. CNPJ do tomador do serviço: 33.657.248/0001-89; XI. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso; XII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF; XIII. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e XIV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF. Parágrafo Sexto Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios. Parágrafo Sétimo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Estado diferente daquele onde se localiza o estabelecimento do BNDES adquirente do bem e destinatário da cobrança, deverá considerar a condição de não contribuinte do BNDES na emissão da nota fiscal e no recolhimento do diferencial de alíquota do ICMS, se houver. Parágrafo Oitavo O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Estado onde o CONTRATADO esteja estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento. 4').
source_page('doc_ocs_167_2023',5,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Nono Ao documento fiscal ou equivalente legal deverão ser anexados: I. certidões de regularidade fiscal exigidas na fase de habilitação; II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso; III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado. Parágrafo Décimo Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES. Parágrafo Décimo Primeiro Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO. Parágrafo Décimo Segundo Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação. Parágrafo Décimo Terceiro Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade. CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO Considerando o prazo de vigência do presente Contrato, não se admite reajuste ou repactuação de preços, devendo o CONTRATADO arcar com eventuais elevações dos custos decorrentes de fatores ordinários, tais como alterações de acordo ou convenção coletiva de trabalho. Parágrafo Primeiro O BNDES e o CONTRATADO têm direito à revisão de preços, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, desde que ocorra fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou 5').
source_page('doc_ocs_167_2023',6,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte: I. a revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO. Neste último caso, o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador; II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta e do momento do pedido da revisão; e III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado. Parágrafo Segundo O CONTRATADO deverá solicitar a revisão de preços até o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que: I. caso o fato gerador da revisão de preços ocorra com antecedência inferior a 60 (sessenta) dias do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador, para solicitar a revisão de preços; II. o BNDES deverá analisar o pedido de revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e III. caso o CONTRATADO não solicite a revisão de preços nos prazos fixados acima, não fará jus à mesma, operando-se a renúncia ao seu eventual direito. CLÁUSULA NONA – MATRIZ DE RISCOS O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato. Parágrafo Primeiro É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO. 6').
source_page('doc_ocs_167_2023',7,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 34.501,50 (trinta e quatro mil, quinhentos e um reais e cinquenta centavos), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais. I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação; II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes. III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes. Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES. Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a 7').
source_page('doc_ocs_167_2023',8,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES. Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES. CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO: I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES; II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação; III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução; IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato; V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade; VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que venha a emitir em desacordo com a legislação aplicável. VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: 8').
source_page('doc_ocs_167_2023',9,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006; VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato; IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato; X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento; XI. responder, em relação aos seus profissionais, por todas as despesas decorrentes da execução dos serviços, tais como: salários, seguros de acidente, taxas, impostos, contribuições, indenizações, vales-refeição, vales-transportes e outras que porventura venham a ser criadas e exigidas pelo Poder Público ou no instrumento coletivo da categoria.; XII. apresentar, em até 10 dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal; XIII. assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a terceiros a responsabilidade por problemas ou falhas, não estando vedada a continuidade do Contrato se sobrevier regular reorganização societária, tal como cisão, incorporação ou fusão; XIV. atender prontamente quaisquer exigências do representante do BNDES, no que diz respeito às suas necessidades. XV. prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES. XVI. notificar prontamente ao BNDES qualquer divulgação ou uso não autorizado de informações que porventura tomar conhecimento, adotando todas as medidas recomendadas pelo BNDES para remediar qualquer divulgação ou uso. XVII. informar ao BNDES toda e qualquer irregularidade observada no curso da execução contratual. Não usar, copiar, duplicar ou de alguma outra forma reproduzir ou reter todas ou quaisquer informações do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço. XVIII. identificar seus funcionários com crachás da empresa e informar os horários em que estes efetuarão os serviços no BNDES; 9').
source_page('doc_ocs_167_2023',10,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 XIX. devolver, impreterivelmente, ao término do Contrato, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES o tenha fornecido. XX. devolver ao final do Contrato recursos fornecidos pelo BNDES sob pena de indenização dos danificados ou perdidos; XXI. adotar, sempre que cabível, na execução do Contrato, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição; XXII. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos seus profissionais alocados na execução do Contrato, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES; XXIII. cumprir, durante a execução do Contrato, as leis federais, estaduais e municipais vigentes ou que entrarem em vigor, sendo a única responsável pelas infrações cometidas, convencionando-se, desde já, que o BNDES poderá descontar de qualquer crédito da Contratada a importância correspondente a eventuais pagamentos desta natureza que venha efetuar por imposição legal; e CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental. Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a: I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo; II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato; III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau; IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa Anticorrupção do Sistema BNDES, assegurando-se de que seus representantes, 10').
source_page('doc_ocs_167_2023',11,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 administradores e todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios neles constantes; e V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição. Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção. Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé. Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa Anticorrupção do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato. Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307). CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES Caso o CONTRATADO venha a ter acesso a dados, materiais, documentos e informações de natureza sigilosa, direta ou indiretamente, em decorrência da execução do objeto contratual, deverá manter o sigilo dos mesmos, bem como orientar os profissionais envolvidos a cumprir esta obrigação, respeitando-se as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES. Parágrafo Único Assim que solicitado pelo Gestor do Contrato, o CONTRATADO deverá providenciar a assinatura, por seu representante legal e pelos profissionais que tiverem acesso a informações sigilosas, dos Termos de Confidencialidade a serem disponibilizados pelo BNDES. 11').
source_page('doc_ocs_167_2023',12,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas corretas de segurança sob o aspecto técnico, jurídico e administrativo, e observar que: I.Eventual tratamento de dados em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular; II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV.O CONTRATADO se responsabilizará como “Controlador de dados” no caso do tratamento de dados para o cumprimento de suas obrigações legais ou regulatórias, devendo obedecer aos parâmetros previstos na legislação; V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação. VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados. 12').
source_page('doc_ocs_167_2023',13,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais; X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais. XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas. XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais. XIII.Qualquer incidente que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada. XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal. Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados. Parágrafo Segundo Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste contrato. 13').
source_page('doc_ocs_167_2023',14,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Terceiro A transferência internacional de dados deve se dar em caráter excepcional e na estrita observância da legislação, especialmente, dos artigos 33 a 36 da Lei n° 13.709/2018 e nos normativos do Banco Central do Brasil relativos ao processamento e armazenamento de dados das instituições financeiras, e dependerá de autorização prévia do BNDES ao CONTRATADO. Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal. Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação). Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei no 13.709/2018 (Lei Geral de Proteção de Dados - LGPD), bem como informar os titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima. CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES: I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato; II. designar, como Gestor do Contrato, Flávia Tacques do Rego Monteiro, que atualmente exerce a função de Gerente da ATI/DESET/GEAT, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas; III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, quem estiver substituindo na função de gerente; IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO; V. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato; 14').
source_page('doc_ocs_167_2023',15,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 VI. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa Anticorrupção do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES; VII. colocar à disposição do CONTRATADO todas as informações necessárias ao perfeito fornecimento dos bens objeto deste Contrato; e VIII. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato. CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, trabalho infantil ou trabalho escravo, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente. Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso. Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação. CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo. 15').
source_page('doc_ocs_167_2023',16,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos: I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e II. manutenção de todas as condições contratuais e requisitos de habilitação originais. Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes. Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato. CLÁUSULA DÉCIMA OITAVA – PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades: I. advertência; II. multa, de acordo com o Anexo I (Termo de Referência); e III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos das Empresas Integrantes do SISTEMA BNDES. Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato. Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades. 16').
source_page('doc_ocs_167_2023',17,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos. Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013. Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência). Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que: I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos; II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação; III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados. CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que: I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato). Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar. Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente. 17').
source_page('doc_ocs_167_2023',18,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar. CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda: I. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão; II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos; II. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais; III. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo; IV. quando for decretada a falência do CONTRATADO; V. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação; VI. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação; VII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal; VIII. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES; IX. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual; X. em razão da dissolução do CONTRATADO; XI. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato. 18').
source_page('doc_ocs_167_2023',19,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias. Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial. CLÁUSULA VIGÉSIMA PRIMEIRA - DISPOSIÇÕES FINAIS Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto. Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência do Pregão Eletrônico nº 004/2023 - BNDES Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V – Termo de Confidencialidade para Profissionais Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo. CLÁUSULA VIGÉSIMA SEGUNDA – FORO É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento. As folhas deste contrato foram conferidas por Márcio Oliveira da Rocha, advogado do BNDES, por autorização do representante legal que o assina. _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES _____________________________________________________________________ TYCO SERVIÇOS DE COMÉRCIO DE INFORMÁTICA LTDA 19').
source_page('doc_ocs_167_2023',20,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Testemunhas: _______________________________ ___________________________________ ANEXO I - Termo de Referência do Pregão Eletrônico nº 004/2023 - BNDES 1. OBJETO A presente licitação tem por objeto a aquisição de 663 (seiscentos e sessenta e três) computadores portáteis (notebooks), conforme as especificações deste Edital e de seus Anexos, observados os seguintes ITENS: Quantidade para Itens Descrição contratação Computadores portáteis Item I 498 (Notebook) Computadores portáteis Item II (Notebook) – exclusivo 165 ME/EPP 2. DO BENEFÍCIO ÀS MICROEMPRESAS E EMPRESAS DE PEQUENO PORTE: Em cumprimento ao art. 48, III, da Lei Complementar nº 123/2006, será reservado a participação exclusiva de microempresas, empresas de pequeno porte e equiparados (ME/EPP), cota de 25% do quantitativo total do objeto desta contratação (Item II). Na hipótese de não haver vencedor na cota reservada para o item II, esta poderá ser adjudicada ao vencedor da cota principal, item I, ou, diante de sua recusa, às licitantes remanescentes, desde que pratiquem o preço do primeiro colocado da cota principal. A empresa que apresentar propostas para ambas as cotas, deverá ofertar o mesmo produto/marca/modelo para o referido item. 3. CONDIÇÕES GERAIS TODOS OS EQUIPAMENTOS E COMPONENTES A SEREM FORNECIDOS DEVERÃO SER NOVOS E SEM USO, SEM REFORMA OU RECONDICIONADOS, DEVENDO ESTAR ACONDICIONADOS EM SUAS EMBALAGENS ORIGINAIS DE FÁBRICA, ACOMPANHADOS DOS MANUAIS DE INSTALAÇÃO EM PORTUGUÊS DO BRASIL OU EM INGLÊS, PODENDO VIR IMPRESSOS, EM MÍDIA DIGITAL, OU DISPONIBILIZADOS PARA DOWNLOAD NO SITE OFICIAL DO FABRICANTE. DEVERÃO SER FORNECIDOS, EM CONJUNTO COM CADA EQUIPAMENTO OFERTADO, TODOS OS ACESSÓRIOS, SOFTWARE, LICENÇAS DE USO E OPCIONAIS NECESSÁRIOS PARA ATENDIMENTO ÀS CARACTERÍSTICAS DEFINIDAS NO ESCOPO DESTAS ESPECIFICAÇÕES TÉCNICAS. TODAS AS LICENÇAS DE SOFTWARE NECESSÁRIAS PARA O COMPLETO ATENDIMENTO DAS ESPECIFICAÇÕES TÉCNICAS DOS EQUIPAMENTOS DEVERÃO SER DE USO PERPÉTUO SEMPRE QUE O FABRICANTE DO SOFTWARE COMERCIALIZAR NESTA MODALIDADE, OU SEJA, AS LICENÇAS DEVERÃO SE 20').
source_page('doc_ocs_167_2023',21,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 MANTER VÁLIDAS E GARANTIR A OPERAÇÃO DOS EQUIPAMENTOS MESMO APÓS O PERÍODO DE GARANTIA. AS CARACTERÍSTICAS TÉCNICAS DESCRITAS PARA TODOS OS EQUIPAMENTOS, DISPOSITIVOS, MATERIAIS E SOFTWARES SOLICITADOS NESTE DOCUMENTO SÃO AS MÍNIMAS QUE DEVEM SER ATENDIDAS PELAS LICITANTES. ASSIM SENDO, PODEM SER OFERECIDOS QUAISQUER OUTROS DE DESEMPENHO EQUIVALENTES OU SUPERIORES, DESDE QUE COMPATÍVEIS COM OS REQUISITOS DESTAS ESPECIFICAÇÕES TÉCNICAS. NO CASO DE ENTREGA NA FORMA DE LOTES OU EM MOMENTOS TEMPORAIS DISTINTOS, TODOS OS EQUIPAMENTOS ENTREGUES DEVERÃO SER DA MESMA PALETA DE COR ADOTADA DO PRIMEIRO LOTE DE EQUIPAMENTOS ACEITOS E HOMOLOGADOS PELA COMISSÃO DE RECEBIMENTO DO BNDES; O EQUIPAMENTO DEVE PERTENCER, COMPROVADAMENTE, À LINHA DESTINADA AO MERCADO CORPORATIVO, NÃO SENDO ACEITOS EQUIPAMENTOS DESTINADOS AO USO DOMÉSTICO; TODOS OS CABOS DE CONEXÃO À REDE ELÉTRICA DEVERÃO SEGUIR O PADRÃO NBR 14136:2002. O NÚMERO DE SÉRIE DE CADA EQUIPAMENTO DEVE SER ÚNICO, AFIXADO EM LOCAL VISÍVEL, NA PARTE EXTERNA DO GABINETE; OS EQUIPAMENTOS DEVEM SER COMPATÍVEIS COM O SISTEMA OPERACIONAL MICROSOFT WINDOWS 10 PROFESSIONAL 64BITS. O EQUIPAMENTO, INCLUINDO TODAS AS SUAS PEÇAS COMPONENTES, COMO POR EXEMPLO: MICROPROCESSADOR, PLACA MÃE, VENTOINHAS, FONTE DE ALIMENTAÇÃO, PLACAS DE VÍDEO E DEMAIS COMPONENTES INTERNOS NECESSÁRIOS, DEVERÃO EM CONDIÇÕES NORMAIS DE OPERAÇÃO ATENDER AO NÍVEL DE CONFORTO SONORO SEGUNDO A NBR 10152 OU NORMA EQUIVALENTE INTERNACIONAL, AVALIADA SEGUNDO OS PARÂMETROS DO SUBTIPO ''ESCRITÓRIOS-SALAS DE GERÊNCIA, SALAS DE PROJETOS E DE ADMINISTRAÇÃO'' NÃO EXCEDENDO 35 DB(A)". 4. PROPOSTA DE PREÇOS A LICITANTE DEVERÁ COTAR, EM VALORES UNITÁRIOS E GLOBAIS, O FORNECIMENTO DOS EQUIPAMENTOS QUE CONSTITUEM OBJETO DA LICITAÇÃO, CONSIDERANDO A GARANTIA PELO PERÍODO DE 36 (TRINTA E SEIS) MESES, ACRESCIDOS DE TODOS OS COMPONENTES, ACESSÓRIOS, SOFTWARE, LICENÇAS DE USO E OPCIONAIS NECESSÁRIOS À OPERAÇÃO PLENA DO CONJUNTO, DE ACORDO COM AS EXIGÊNCIAS DO EDITAL E SEUS ANEXOS. OS PREÇOS DEVERÃO SER PREENCHIDOS CONFORME O MODELO DE PLANILHA APRESENTADO NO ANEXO II DO EDITAL. CABERÁ À EQUIPE TÉCNICA DO BNDES RESPONSÁVEL PELA ANÁLISE DAS PROPOSTAS A VALIDAÇÃO DOS RESULTADOS DOS CÁLCULOS APRESENTADOS PELA LICITANTE. AS DESCRIÇÕES CONSTANTES NO ANEXO II DO EDITAL, “PLANILHAS DE FORMAÇÃO DE PREÇOS”, ESTÃO APRESENTADAS EM FORMA RESUMIDA, SENDO OBRIGATÓRIA, PORTANTO, A CONSULTA ÀS RESPECTIVAS ESPECIFICAÇÕES 21').
source_page('doc_ocs_167_2023',22,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 NESTE DOCUMENTO, PARA A CORRETA DEFINIÇÃO DO MATERIAL, EQUIPAMENTOS E SERVIÇOS A SEREM FORNECIDOS. NOS PREÇOS COTADOS DEVERÃO ESTAR INCLUÍDAS TODAS AS DESPESAS COM SALÁRIOS, ENCARGOS SOCIAIS, FISCAIS E COMERCIAIS, IMPOSTOS, TAXAS E QUAISQUER OUTROS TRIBUTOS, QUANDO APLICÁVEIS. A PROPOSTA DE PREÇO DEVERÁ SER REDIGIDA EM LÍNGUA PORTUGUESA, SALVO QUANTO ÀS EXPRESSÕES TÉCNICAS DE USO CORRENTE, COM CLAREZA, SEM EMENDAS, RASURAS OU ENTRELINHAS, DEVIDAMENTE DATADA, SENDO FIRME E PRECISA, SEM ALTERNATIVAS DE PREÇOS OU QUALQUER OUTRA CONDIÇÃO QUE INDUZA O JULGAMENTO A TER MAIS DE UM RESULTADO, COM TODOS OS PREÇOS EXPRESSOS EM REAIS (R$). A PROPOSTA DEVERÁ TER PRAZO DE VALIDADE NÃO INFERIOR A 60 DIAS CORRIDOS, A PARTIR DA DATA DE ABERTURA DAS PROPOSTAS. 5. REQUISITOS PARA ACEITAÇÃO DA PROPOSTA SERÃO EXIGIDOS, PARA ACEITAÇÃO DA PROPOSTA, OS SEGUINTES REQUISITOS: 5.1.1. PLANILHA DE PREÇOS PREENCHIDA, CONFORME O MODELO DE PLANILHA APRESENTADO NO ANEXO II DO EDITAL; 5.1.2. DECLARAÇÃO DA PRÓPRIA LICITANTE DE QUE ATENDE A TODOS OS REQUISITOS CONSTANTES NESTAS ESPECIFICAÇÕES TÉCNICAS, CONFORME MODELO DEFINIDO NO ANEXO V DO EDITAL: MODELO DE DECLARAÇÃO DE ATENDIMENTO AOS REQUISITOS; 5.1.3. DECLARAÇÃO DA PRÓPRIA LICITANTE DE QUE CONTRATARÁ, JUNTO AO FABRICANTE DOS EQUIPAMENTOS A SEREM FORNECIDOS, A GARANTIA, NAS CONDIÇÕES DEFINIDAS NESTAS ESPECIFICAÇÕES TÉCNICAS, CONFORME MODELO DEFINIDO NO ANEXO V DO EDITAL: MODELO DE DECLARAÇÃO DE ATENDIMENTO À GARANTIA; 5.1.4. DOCUMENTO CONTENDO, OBRIGATORIAMENTE, A DESCRIÇÃO DETALHADA COM CÓDIGOS DO FABRICANTE E QUANTIDADE DE TODOS OS ITENS OFERTADOS EM ATENDIMENTO AO OBJETO DA LICITAÇÃO, ASSIM COMO A DOCUMENTAÇÃO ORIGINAL (MANUAIS, FOLHETO DE DADOS), E CERTIFICAÇÕES E DECLARAÇÕES EXIGIDAS DOS EQUIPAMENTOS OFERTADOS (ITEM 6.15), PARA FINS DE COMPROVAÇÃO DOS REQUISITOS TÉCNICOS; 5.1.5.Documentação complementar, se requisitada pela equipe técnica de apoio ao Pregoeiro ou pela Comissão, tais como catálogos, declarações do fabricante, página impressa do site do fabricante na Internet, laudos da ABNT ou de outra entidade técnica pertinente ou quaisquer outros documentos que comprovem o atendimento às especificações. 5.1.5.1. Na hipótese de conflito entre a informação sobre atendimento a requisito técnico que consta na documentação complementar e a que consta na declaração referente ao item 5.1.2, prevalecerá, para fins de análise por parte do BNDES, o disposto na documentação complementar apresentada. 5.1.6.Como condição para aceitação da proposta, a equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar consultas ao site do 22').
source_page('doc_ocs_167_2023',23,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 fabricante na Internet, com o objetivo de esclarecer dúvidas sobre as características dos equipamentos, assim como, realizar diligências com vistas a validar a conformidade aos requisitos técnicos mínimos exigidos nestas Especificações Técnicas. 6. ESPECIFICAÇÕES DOS MICROCOMPUTADORES (NOTEBOOKS) PROCESSADOR Os equipamentos deverão ser fornecidos com processador com desempenho (benchmark) igual ou superior a 7.500, sendo adotado para fins desta comparação o site público da empresa PassMark® Software Pty Ltd, www.cpubenchmark.net, na seção High End CPU Chart, tendo como base a referência “CPU Mark Rating” com a classe “CPU Class” na categoria Notebook; 6.1.1.Deverá suportar a execução de instruções em 64bits e 32bits; 6.1.2.Deverá suportar recursos de virtualização assistida por hardware, incluindo AMD-V ou Intel VTx; 6.1.3.Deverá possuir Thermal Design Power (TDP) de no máximo 28 W; 6.1.4.A construção do processador deverá considerar a Litografia de no máximo 14nm (quatorze nanômetros); 6.1.5.A geração do processador deverá ser no mínimo a penúltima geração lançada pelo fabricante do processador. BIOS 6.2.1. Segurança e Atualizações 6.2.1.1. BIOS português ou inglês, em conformidade com a especificação UEFI (http://www.uefi.org). O fabricante do BIOS deverá ser membro da Unified Extensible Firmware Interface (UEFI - http://www.uefi.org/members). 6.2.1.2. Implementação em “flash memory”, em inglês ou português, atualizável diretamente pelo microcomputador, sem requerer troca de chip, com senhas separadas para acesso do usuário comum e do administrador do equipamento, e, suportando o registro de número de série do equipamento, podendo estes números, ser lidos, remotamente via comandos DMI 2.0 ou superior. 6.2.1.3. Proteção contra alterações não autorizadas no BIOS para mitigação do risco de contaminação por vírus de BIOS. 6.2.1.4. O BIOS deverá ser fornecida com todas as atualizações mais recentes já aplicadas. 23').
source_page('doc_ocs_167_2023',24,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 6.2.1.5. As atualizações do BIOS, quando necessárias, devem ser disponibilizadas no website do fabricante. 6.2.1.6. Deve permitir que as atualizações de BIOS possam ser distribuídas e aplicadas remotamente, de maneira não assistida, através de políticas de grupo (Group Policies Objects) do Windows. Caso contrário, a Contratada deverá fornecer software que permita a atualização de firmware/versão do BIOS de forma remota (via rede) e não assistida para um único ou um conjunto específico de equipamentos. 6.2.2. Configuração 6.2.2.1. O BIOS deverá permitir a configuração da sequência de boot, de modo que seja possível iniciar o desktop a partir da placa de rede e de alguma porta USB. 6.2.3. Capacidade de Gerenciamento do Hardware 6.2.3.1. Dispõe de ferramenta de diagnóstico de saúde do hardware para, no mínimo, processo de boot, módulos de memória RAM e dispositivo de armazenamento (SSD), com execução de testes independente do estado/versão sistema operacional. O acompanhamento da execução dos testes deve ser exibido através de interface gráfica para devido acompanhamento do usuário. 6.2.3.2. O BIOS deverá ser compatível com os modos de economia de energia do sistema operacional Microsoft Windows 10, otimizando o consumo de energia de dispositivos como placa principal, disco rígido e monitor de vídeo. Deverá também permitir o desligamento automático do disco rígido e do monitor de vídeo após determinado tempo, e seu religamento pelo usuário através de movimento no dispositivo apontador (mouse) ou no teclado; 6.2.3.3. Deverá possuir recursos de controle de permissão através de senhas, uma para inicializar os notebooks e outra para acesso a alterações das configurações do BIOS. MEMÓRIA 6.3.1. Capacidade 6.3.1.1. A memória RAM física instalada deverá ser de, no mínimo, 16 (dezesseis) GB. 6.3.2. Tecnologia 6.3.3.A memória deverá ser do tipo DDR-4, com frequência de no mínimo 2.400 MHz. 24').
source_page('doc_ocs_167_2023',25,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ARMAZENAMENTO INTERNO 6.4.1. Unidade M.2 com interface PCIe NVMe (Non-Volatile Memory Express) e capacidade mínima de 256 GB (duzentos e cinquenta e seis gigabytes) em estado sólido (SSD); 6.4.2. Desempenho mínimo: velocidade de leitura sequencial de 1500MB/s e velocidade de gravação sequencial de 800MB/s; 6.4.3. Tempo médio entre falhas (MTBF) mínimo de: 1 (um) milhão de horas; INTERFACES DE REDE E CONECTIVIDADE 6.5.1. Rede cabeada (LAN) 6.5.1.1. A interface de rede cabeada deve ser compatível com redes Gigabit Ethernet (1000 Mb/s), no padrão 1000BASE-T, com conectores RJ-45 e com capacidade de autonegociação e auto-sense. Será aceito adaptador RJ45 para porta miniRJ45, desde que mantenha as funcionalidades exigidas para a interface. 6.5.1.2. Deve suportar tráfego multicast à taxa mínima de 10Mb/s 6.5.2. Rede sem fio (WLAN) O notebook deverá possuir dispositivo wireless integrado dual band (2,4GHz e 5GHz), com suporte aos padrões IEEE 802.11 n/ac/ax. 6.5.3. Bluetooth 6.5.3.1. O notebook deverá possuir interface Bluetooth integrada, na versão 4.0 (BLE) ou superior. 6.5.4. Portas USB 6.5.4.1. O notebook deverá possuir pelo menos 3 (três) portas USB, sendo ao menos: 6.5.4.2. 1 (um) conector USB tipo C capaz de transferir dados, vídeo e carregar o equipamento através da conexão de uma dock station. 6.5.4.3. 1 (uma) porta Tipo A versão 3.1 ou superior. 6.5.4.4. 1 (uma) porta Tipo A versão 2.0 ou superior. 6.5.5. Conectores de vídeo 6.5.5.1. O notebook deverá possuir uma porta HDMI para conexão a monitor externo. MONITOR 6.6.1. Tamanho 25').
source_page('doc_ocs_167_2023',26,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 6.6.1.1. Mínimo de 12,5’’ (doze polegadas e meia) e máximo de 14,5’’ (catorze polegadas e meia). 6.6.2. Resolução do monitor 6.6.2.1. Resolução mínima de 1920x1080 (Full HD). 6.6.2.2. Taxa de atualização mínima de 60 Hz. INTERFACE DE VÍDEO 6.7.1. Placa de vídeo 6.7.1.1. Serão aceitos notebooks com placa de vídeo dedicada, integrada à placa mãe ou cujo processador principal tenha processador gráfico integrado. 6.7.2. Resolução da placa de vídeo 6.7.2.1. A interface de vídeo deverá ser capaz de fornecer para um monitor externo (HDMI) resolução mínima de 1920x1080 com qualidade de cor de 32 bpp (trinta e dois bits por pixel), e taxa de atualização de, pelo menos, 60 Hz. 6.7.3. Memória da placa de vídeo 6.7.3.1. A interface de vídeo deverá ser capaz de utilizar sob demanda, no mínimo, 1GB (um gigabyte) de memória, podendo ser utilizada a memória principal através de alocação dinâmica. MULTIMÍDIA 6.8.1. Entrada e saída de Áudio 6.8.1.1. O notebook deverá possuir entrada para microfone e saída para fone de ouvido em um conector P2 do tipo “combo”. 6.8.2. Alto-falantes e microfone 6.8.2.1. O notebook deverá possuir alto-falantes estéreo e microfone embutido. 6.8.3. Controladora de som 6.8.3.1. O notebook deverá possuir controladora de áudio estéreo de alta definição (High Definition) com taxa mínima de 16 (dezesseis) bits. 6.8.4. Câmera de vídeo 6.8.4.1. O notebook deverá possuir câmera de vídeo integrada (web cam) com resolução mínima de 720p. COMPONENTES DE ENTRADA E SAÍDA 6.9.1. Teclado 6.9.1.1. O teclado deverá ser do tipo QWERTY, padrão ABNT-2. 26').
source_page('doc_ocs_167_2023',27,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 6.9.1.2. A impressão sobre as teclas deverá ser do tipo permanente, não podendo apresentar desgaste por abrasão ou uso prolongado. 6.9.1.3. O teclado deverá possuir sistema de proteção contra derramamento de líquidos. 6.9.2. Mouse integrado 6.9.2.1. O notebook deverá possuir um mouse integrado do tipo touchpad, com resolução mínima de 290 dpi (duzentos e noventa dots per inch) na horizontal e 290 (duzentos e noventa dots per inch) dpi na vertical. SEGURANÇA 6.10.1. Chip TPM 6.10.2. Deverá possuir chip de segurança Trusted Platform Module (TPM) soldado à placa mãe configurável no BIOS. O chip TPM fornecido deve ser no mínimo da versão 2.0. Devem ser fornecidos todos os drivers necessários à utilização do chip TPM. Não serão aceitos equipamentos com TPM implementados por firmware (fTPM). 6.10.3. Leitor biométrico 6.10.3.1. O notebook deverá possuir um leitor de impressão digital integrado para autenticação do usuário. 6.10.4. Tranca física 6.10.4.1. O notebook deverá possuir um orifício para conexão com tranca física do tipo Kensington ou similar. ALIMENTAÇÃO 6.11.1. Adaptador de força 6.11.1.1. Adaptador de força AC 100-240V full range, 50/60 Hz universal, com plugue de dois ou três pinos compatível com o padrão de tomadas (NBR 14136). 6.11.2. Bateria 6.11.2.1. Bateria padrão, de íon de lítio (Lithium ion), ou superior, resistente ao “efeito memória”, capaz de fornecer, pelo menos, 38 Wh (trinta e oito watt-hora), com suporte à tecnologia de carregamento rápido (carregar 80% da bateria em até 1 hora). PESO 6.12.1. Equipado com a bateria especificada no item 6.11.2, o notebook deverá apresentar peso máximo de 2 kg (dois quilogramas). 27').
source_page('doc_ocs_167_2023',28,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 APARÊNCIA VISUAL 6.13.1. O notebook deve ter apresentação sóbria, destinada ao uso corporativo. Não serão aceitos efeitos de iluminação ou transparências (janelas). A paleta de cores admitida é: tons de cinza, prata ou preto. Detalhes serão admitidos, desde que discretos, sem descaracterizar a paleta predominante. ACESSÓRIOS 6.14.1. Maleta para transporte 6.14.1.1. Para cada notebook deverá ser entregue uma maleta, pasta ou mochila própria e desenvolvida especificamente para seu transporte, com compartimentos, estofada e de cor preta, cinza ou azul. A maleta, pasta ou mochila deve possuir dimensões compatíveis com o notebook ofertado. 6.14.2. Teclado e mouse externos 6.14.2.1. Cada notebook deverá vir acompanhado de um kit composto por teclado e mouse sem fio (wireless) conectáveis ao notebook através de um único dongle USB. 6.14.2.2. O mouse deve ser do tipo óptico, de três botões e rolete (wheel button) ou equivalente, com resolução mínima de 800 dpi (oitocentos dots per inch). 6.14.2.3. O teclado deve ser do tipo QWERTY, padrão ABNT-2 com impressão sobre as teclas do tipo permanente, não podendo apresentar desgaste por abrasão ou uso prolongado. 6.14.3. Tranca física 6.14.3.1. Para cada notebook deverá ser entregue uma tranca física, fornecida pelo mesmo fabricante do notebook ou comercializada/homologada por este fabricante, com cabo de aço reforçado de, pelo menos, um metro e meio de comprimento. 6.14.3.2. As trancas podem ser do tipo por segredo ou por chave, sendo que a chave ou segredo de uma tranca não deve ser capaz de abrir as demais trancas. CERTIFICAÇÕES E DECLARAÇÕES 6.15.1. Segurança física e elétrica para o usuário e instalações 6.15.1.1. Os equipamentos a serem entregues ao BNDES devem estar conformes com o requisito de “segurança para o usuário e instalações”. Os licitantes deverão apresentar, em sua proposta, certificado que ateste esta exigência. O certificado deve ser emitido por instituição pública ou privada acreditada pelo Instituto Nacional de Metrologia, Normalização e Qualidade Industrial – INMETRO. Alternativamente, também serão aceitos certificados de atendimento a normas internacionais equivalentes, como a IEC-60950 ou a UL-60950. 28').
source_page('doc_ocs_167_2023',29,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 6.15.1.2. O equipamento deve estar em conformidade com o padrão MIL-STD- 810G nas seguintes categorias: 501.5 – Alta Temperatura; 514.6 – Vibração; 516.6 – Impacto. 6.15.2. Responsabilidade ambiental 6.15.2.1. Os equipamentos deverão ser produzidos levando-se em conta critérios ambientais e seus respectivos impactos no seu uso e descarte. Para comprovação desses requisitos, os licitantes deverão apresentar, em sua proposta, uma das seguintes certificações: EPEAT Bronze, Silver ou Gold: comprovável através do website da EPEAT – Ferramenta de avaliação ambiental para produtos eletrônicos (www.epeat.net), registrado no Brasil, ou RoHS: declaração por escrito de que os equipamentos estão conformes com a diretiva RoHS (Restriction of Certain Hazardous Substances) de restrição de certas substâncias nocivas ao meio ambiente. Rótulo Ecológico para Computadores emitido pela ABNT. A comprovação do disposto no subitem 6.15.2.1 poderá também ser feita mediante apresentação de certificação emitida por instituição pública oficial, instituição acreditada, pela apresentação do relatório de conformidade ou por qualquer outro meio de prova que ateste que o bem fornecido cumpre com as exigências. Software Básico, Sistemas e Aplicativos 6.16.1. Os equipamentos deverão estar devidamente licenciados junto à Microsoft para utilização do sistema operacional Microsoft Windows 10 Professional 64bits, no idioma português brasileiro; 6.16.2. Devem ser fornecidas pela CONTRATADA as mídias de instalação bem como as licenças de uso originais da Microsoft, podendo ser ofertada a opção de download da imagem de instalação do site do fabricante. 6.16.3. As licenças fornecidas deverão permitir a utilização e a distribuição do sistema operacional para todos os equipamentos fornecidos por meio da utilização de uma instalação matriz (imagem) sem requerer no processo qualquer intervenção manual para digitação de seriais ou outros códigos para sua ativação. 6.16.4. Deverão ser disponibilizados drivers compatíveis com o sistema operacional Microsoft Windows 10 Professional 64bits para os componentes 29').
source_page('doc_ocs_167_2023',30,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 do microcomputador; os drivers deverão ser disponibilizados em mídia USB e/ou a partir de sítio na internet; 6.16.5. O BNDES admitirá que o próprio equipamento possua um programa específico que possibilite a obtenção de cópias de segurança dos discos de instalação do software do sistema operacional, bem como dos dispositivos instalados. 7. Etiquetagem e Registro Eletrônico de Ativo A CONTRATADA DEVERÁ, PREVIAMENTE À ENTREGA DOS EQUIPAMENTOS, REALIZAR A ETIQUETAGEM FÍSICA DOS EQUIPAMENTOS E A GRAVAÇÃO ELETRÔNICA NA MEMÓRIA NÃO VOLÁTIL DO EQUIPAMENTO (BIOS) DO NÚMERO DE PATRIMÔNIO DO EQUIPAMENTO E DE SEU RESPECTIVO NÚMERO DE SÉRIE, ESTES EM CAMPOS DISTINTOS. O BNDES FORNECERÁ À CONTRATADA AS ETIQUETAS FÍSICAS COM A NUMERAÇÃO PATRIMONIAL E CÓDIGO DE BARRAS PARA A FIXAÇÃO NOS EQUIPAMENTOS. CASO A CONTRATADA JÁ DISPONHA DE ETIQUETAS QUE ATENDAM AOS REQUISITOS DE IDENTIFICAÇÃO DO BNDES, SERÁ FACULTADA À CONTRATADA A ADOÇÃO DESTES, DEVENDO A CONTRATADA APRESENTAR UMA AMOSTRA DA ETIQUETA PARA APROVAÇÃO PELA COMISSÃO DE RECEBIMENTO DO BNDES. A CONTRATADA DEVERÁ ARCAR COM OS CUSTOS DE COLETA DAS ETIQUETAS FÍSICAS QUE SERÃO FORNECIDAS PELO BNDES. AS ETIQUETAS SERÃO DISPONIBILIZADAS PARA COLETA NA LOCALIDADE DO BNDES NO RIO DE JANEIRO DESCRITA NO ITEM 9.7.1. AS ETIQUETAS FÍSICAS DEVERÃO SER FIXADAS EM LOCAL DE FÁCIL ACESSO PARA O USO DE LEITORES DE CÓDIGO DE BARRAS. A CONTRATADA DEVERÁ APRESENTAR E OBTER APROVAÇÃO DO BNDES DO LOCAL INDICADO PARA ESSA FIXAÇÃO. A CONTRATADA DEVERÁ PROVIDENCIAR E GARANTIR A EFETIVA COLAGEM DAS ETIQUETAS AOS CHASSIS DOS EQUIPAMENTOS, ADOTANDO OS MATERIAIS NECESSÁRIOS E EFETIVOS PARA ESSA AFIXAÇÃO, COMO COLAS ESPECIAIS E/OU ADICIONAIS PARA ESTE FIM. O BNDES DISPONIBILIZARÁ PARA A CONTRATADA DE FORMA ELETRÔNICA, NO FORMATO DE PLANILHA EXCEL OU LIBREOFFICE CALC, A RELAÇÃO DE TODOS OS NÚMEROS DE PATRIMÔNIO QUE DEVERÃO SER GRAVADOS E ETIQUETADOS PELA CONTRATADA NOS EQUIPAMENTOS. A CONTRATADA DEVERÁ DISPONIBILIZAR À COMISSÃO DE RECEBIMENTO DO BNDES, POR MEIO ELETRÔNICO, DE FORMA CONSOLIDADA, NO FORMATO DE PLANILHA EXCEL OU LIBREOFFICE CALC, A RELAÇÃO DE TODOS OS NÚMEROS DE SÉRIE COM SEUS RESPECTIVOS NÚMEROS DE PATRIMÔNIO E NOTAS FISCAIS E DATAS DE REMESSA DOS EQUIPAMENTOS FORNECIDOS AO BNDES. EM TODAS AS NOTAS FISCAIS DE REMESSA, A CONTRATADA TAMBÉM DEVERÁ ANEXAR A RELAÇÃO DOS NÚMEROS DE SÉRIE E SEUS RESPECTIVOS NÚMEROS DE PATRIMÔNIO PARA REFERÊNCIA DA COMISSÃO DE RECEBIMENTO DO BNDES NO MOMENTO DA ENTREGA DOS EQUIPAMENTOS. CASO OS NÚMEROS DE PATRIMÔNIO E DE SÉRIE REGISTRADOS NOS EQUIPAMENTOS NÃO SEJAM PASSÍVEIS DE COLETA ATRAVÉS DA INSTRUMENTAÇÃO DO WINDOWS (WINDOWS MANAGEMENT 30').
source_page('doc_ocs_167_2023',31,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 INSTRUMENTATION), A CONTRATADA DEVERÁ FORNECER SOFTWARE, INCLUINDO AS LICENÇAS DE USO, QUE PERMITA A COLETA DESSES DADOS DE FORMA REMOTA VIA REDE. 8. GARANTIA DOS PRODUTOS A GARANTIA DEVERÁ SER FORNECIDA PELO FABRICANTE DO EQUIPAMENTO, PELO PERÍODO DE 36 (TRINTA E SEIS) MESES, CONTADOS A PARTIR DA DATA DE EMISSÃO DO TERMO DE RECEBIMENTO DEFINITIVO DOS EQUIPAMENTOS ENTREGUES, ABRANGENDO A REPOSIÇÃO TOTAL DE COMPONENTES E EQUIPAMENTOS EM CASO DE DEFEITO, INCLUINDO AS BATERIAS, DRIVERS E FIRMWARE, SEM CUSTO ADICIONAL PARA O BNDES. O SERVIÇO DE GARANTIA DEVE INCLUIR COBERTURA A DANOS ACIDENTAIS COMO QUEDAS, COLISÕES, DERRAMAMENTO DE LÍQUIDOS E SOBRECARGA ELÉTRICA. CADA EQUIPAMENTO COBERTO PELA GARANTIA PODERÁ ACIONAR ESSA COBERTURA, PELO MENOS, UMA VEZ AO ANO. 8.2.1. NA HIPÓTESE DE O FABRICANTE DO EQUIPAMENTO NÃO PRESTAR SERVIÇO DE GARANTIA COM COBERTURA A DANOS ACIDENTAIS, A CONTRATADA PODERÁ OFERTAR, COMO ALTERNATIVA À ESTA COBERTURA, UMA RESERVA TÉCNICA COMPOSTA POR 6% (SEIS POR CENTO) DO TOTAL DE NOTEBOOKS. A ENTREGA DOS NOTEBOOKS QUE COMPÕEM A RESERVA TÉCNICA DEVERÁ SER FEITA EM CONJUNTO COM A ENTREGA PRINCIPAL E DEVERÁ OBSERVAR AS MESMAS CONDIÇÕES E PRAZOS. O SERVIÇO DE GARANTIA SERÁ PRESTADO NAS INSTALAÇÕES DO BNDES (“ON SITE”) SITUADAS NO RIO DE JANEIRO, EM SÃO PAULO, EM BRASÍLIA E NO RECIFE, COM REPOSIÇÃO TOTAL DAS PEÇAS E/OU EQUIPAMENTOS EM CASO DE DEFEITOS. NA IMPOSSIBILIDADE DE REPOSIÇÃO DE PEÇAS E/OU COMPONENTES, ESTES DEVERÃO SER SUBSTITUÍDOS POR SOLUÇÕES COMPATÍVEIS QUE NÃO PREJUDIQUEM O DESEMPENHO DOS EQUIPAMENTOS, SEM CUSTO ADICIONAL PARA O BNDES E MEDIANTE SUA PRÉVIA APROVAÇÃO. O ATENDIMENTO DEVERÁ SER REALIZADO DE SEGUNDA A SEXTA-FEIRA, NO HORÁRIO DE 9 ÀS 19 HORAS, NOS LOCAIS ESPECIFICADOS NO ITEM 9.7. DEVERÁ SER DISPONIBILIZADO TELEFONE COM LIGAÇÃO GRATUITA (DO TIPO 0800) OU TELEFONE LOCAL DO MUNICÍPIO DO RIO DE JANEIRO, BEM COMO ENDEREÇO DE CORREIO ELETRÔNICO (E-MAIL) PARA REGISTRAR A ABERTURA DE CHAMADOS. O TEMPO DE RESOLUÇÃO DE PROBLEMAS, INCLUINDO EVENTUAIS REPAROS E/OU SUBSTITUIÇÃO DE COMPONENTES, NÃO DEVERÁ SER SUPERIOR A 5 (CINCO) DIAS ÚTEIS APÓS A ABERTURA DO CHAMADO. HAVENDO NECESSIDADE DE RETIRADA DE EQUIPAMENTO DAS DEPENDÊNCIAS DO BNDES, SUA SUBSTITUIÇÃO POR EQUIPAMENTO COM CONFIGURAÇÃO IGUAL OU SUPERIOR À ORIGINAL DEVERÁ OCORRER NO PRAZO MÁXIMO DE 5 (CINCO) DIAS ÚTEIS APÓS A RETIRADA DO EQUIPAMENTO. AS DESPESAS REFERENTES AOS EQUIPAMENTOS OU COMPONENTES SUBSTITUÍDOS, COMO TRANSPORTE, IMPOSTOS E SEGUROS, SÃO DE RESPONSABILIDADE DA CONTRATADA. A CADA ABERTURA DE CHAMADO TÉCNICO, DEVERÁ SER APRESENTADO AO SETOR DE MANUTENÇÃO DO BNDES UM RELATÓRIO DE ATENDIMENTO TÉCNICO (RAT), COM NUMERAÇÃO PARA CADA ATENDIMENTO, CONSTANDO DATA E HORA 31').
source_page('doc_ocs_167_2023',32,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 DE ABERTURA E DE CONCLUSÃO, DESCREVENDO OS PROBLEMAS E DEFEITOS APRESENTADOS, BEM COMO OS PROCEDIMENTOS EFETUADOS PARA A EFETIVAÇÃO DO REPARO, EM LETRA LEGÍVEL E COM IDENTIFICAÇÃO DO TÉCNICO QUE EFETUOU O REPARO. 9. PRAZO, LOCAL E CONDIÇÕES DE ENTREGA E RECEBIMENTO DOS EQUIPAMENTOS Juntamente com cada conjunto de equipamentos, deverá ser entregue uma lista em arquivo eletrônico (em formato .xls, .csv ou .txt) com o número de série do equipamento associado. TODOS OS EQUIPAMENTOS ENTREGUES NO ESCOPO DE UM MESMO CONTRATO DEVERÃO SER IDÊNTICOS, NÃO SENDO PERMITIDA NENHUMA DIFERENÇA DE CONFIGURAÇÃO DE HARDWARE, DE SOFTWARE E DE APARÊNCIA VISUAL ENTRE ELES. NA OCASIÃO DA ENTREGA, DEVERÁ SER FEITA, JUNTO AO BNDES, PROVA DE PROCEDÊNCIA DOS EQUIPAMENTOS, POR INTERMÉDIO DA APRESENTAÇÃO DE NOTA FISCAL, FABRICADOS EM TERRITÓRIO NACIONAL OU PARA OS IMPORTADOS QUE TENHAM SIDO ADQUIRIDOS DIRETAMENTE PELA REPRESENTAÇÃO DO FABRICANTE ESTABELECIDA EM TERRITÓRIO NACIONAL. PARA EQUIPAMENTOS FABRICADOS NO EXTERIOR, QUE TENHAM SIDO IMPORTADOS DIRETAMENTE PELA CONTRATADA, SERÁ OBRIGATÓRIO APRESENTAR, TAMBÉM, O COMPROVANTE DE IMPORTAÇÃO EMITIDO PELA ALFÂNDEGA BRASILEIRA, JUNTAMENTE COM A COMPROVAÇÃO DA QUITAÇÃO DO TRIBUTO ESTADUAL CORRESPONDENTE OU DOCUMENTO EQUIVALENTE. FICA A CRITÉRIO DO BNDES A COMPROVAÇÃO, JUNTO AO FABRICANTE, DA PROCEDÊNCIA DO EQUIPAMENTO. A Contratada para o item I deverá entregar, em até 45 (quarenta e cinco) dias corridos, a contar da sua convocação pelo BNDES, o quantitativo de 100 (cem) notebooks. Os 398 (trezentos e noventa e oito) notebooks restantes, poderão ser entregues em até 90 (noventa) dias corridos da referida convocação. Após cada entrega, será emitido o Termo de Recebimento Provisório correspondente à parcela entregue. A Contratada para o item II deverá entregar todos os equipamentos em até 90 (noventa) dias corridos, a contar da sua convocação pelo BNDES. Após a entrega, será emitido o Termo de Recebimento Provisório. A Contratada deverá informar a data de entrega com pelo menos 3 (três) dias úteis de antecedência. AS ENTREGAS DEVERÃO SER REALIZADAS EM DIAS ÚTEIS, DAS 10 ÀS 17 HORAS (HORÁRIO LOCAL), NO SEGUINTE ENDEREÇO DO BNDES: 9.7.1. Edifício de Serviços do Rio de Janeiro - EDSERJ, situado à Avenida República do Chile, nº 100, Subsolo 2, Almoxarifado, Centro, Rio de Janeiro - RJ No prazo de até 10 (dez) dias úteis, a contar da emissão do Termo de Recebimento Provisório, a Comissão de Recebimento do BNDES avaliará uma parcela aleatória de 10% (dez por cento) do quantitativo total dos equipamentos entregues. Caso o número de equipamentos com defeitos e não conformidades seja menor ou igual a 10% (dez por cento) da referida parcela, o quantitativo total será considerado conforme, sem prejuízo do acionamento da garantia para os eventuais equipamentos defeituosos, sendo emitido o Termo de Recebimento Definitivo. Caso o quantitativo de bens a serem entregues seja considerado não conforme, ou seja, o número de equipamentos com defeitos e não conformidades seja maior que 10% (dez por cento) da parcela verificada, a Contratada terá o prazo de 10 (dez) dias úteis, a contar 32').
source_page('doc_ocs_167_2023',33,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 da sua convocação pelo BNDES, para substituir a totalidade dos equipamentos fornecidos. 9.10.1. A Comissão de Recebimento do BNDES avaliará, no máximo, até 2 (dois) lotes de equipamentos. Caso ambas sejam consideradas não conformes, a Contratada estará sujeita às penalidades previstas contratualmente. Verificado o atendimento das especificações, quantidades, condições e obrigações previstas neste Termo de Referência, no Contrato e seus demais Anexos, os equipamentos serão recebidos definitivamente pela Comissão de Recebimento do BNDES, com a emissão do respectivo Termo de Recebimento Definitivo, em até 30 (trinta) dias úteis a contar do recebimento provisório, sendo observado que o recebimento definitivo do objeto: I. constitui condição indispensável para o pagamento do valor ajustado; II. não exclui a responsabilidade do Contratado por vícios revelados posteriormente, nem pela garantia dos bens entregues; 10. FORMA E CONDIÇÕES DE PAGAMENTO O pagamento pelos equipamentos adquiridos será efetuado em até 10 (dez) dias úteis, a contar da emissão do respectivo Termo de Recebimento Definitivo. Nos casos de atraso na entrega dos equipamentos (itens 9.4 e 9.10), a Contratada incorrerá em ajuste de pagamento de 0,2% (dois décimos por cento) por dia útil de atraso, sobre o valor de fornecimento dos equipamentos não entregues. 11. PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais ou legais, bem como em caso de mora, sem motivo justificado a CONTRATADA ficará sujeita às seguintes penalidades: 11.1.1. Advertência; 11.1.2. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor Global do respectivo Contrato, para o descumprimento de quaisquer obrigações contratuais; O valor total das multas aplicadas não poderá exceder a 30% (trinta por cento) do valor global do respectivo Contrato; Em qualquer hipótese de aplicação de penalidades serão assegurados à Contratada o contraditório e a ampla defesa. Em caso de descumprimento de qualquer das obrigações decorrentes da garantia dos equipamentos, a Contratada estará sujeita à abertura de Processo Administrativo Punitivo e à aplicação das penalidades cabíveis mesmo após o término da vigência contratual. 12. PRAZO DE VIGÊNCIA DOS CONTRATOS Os Contratos a serem celebrados com as vencedoras do certame deverão ter a vigência de 6 (seis) meses, contados da assinatura do Contrato. 13. GARANTIA CONTRATUAL A Licitante vencedora deverá prestar garantia contratual de 5% (cinco por cento) 33').
source_page('doc_ocs_167_2023',34,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 sobre o valor global de cada Contrato, em até 10 (dez) dias úteis a contar da convocação do BNDES, após a assinatura do Contrato, prorrogáveis a critério do BNDES, na modalidade que vier a escolher, dentre as previstas no §1º do art. 70, da Lei nº 13.303/2016. 13.1.1. Por se tratar de uma contratação sem dedicação de mão-de-obra exclusiva, a garantia não necessita abranger débitos trabalhistas e previdenciários. 14. VALOR ESTIMADO O valor estimado global é de R$ 4.964.855,61 (quatro milhões, novecentos e sessenta e quatro mil, oitocentos e cinquenta e cinco reais e setenta e um centavos) sendo o valor unitário máximo de R$ 7.488,47 (sete mil, quatrocentos e oitenta e oito reais e quarenta e sete centavos), conforme detalhado na tabela a seguir: Valor Valor Total Itens Tipo Cota Descrição Quantidade Unitário Estimado Estimado Livre Computadores portáteis Item I 498 R$ 7.488,47 R$ 3.729.258,06 Concorrência (Notebooks) Exclusivo Computadores portáteis Item II 165 R$ 7.488,47 R$ 1.235.597,55 ME/EPP (Notebooks) Valor Global Estimado R$ 4.964.855,61 15. OBRIGAÇÕES ESPECIAIS DA CONTRATADA Caberá à Contratada cumprir as disposições regulamentares pertinentes a essas especificações técnicas, ficando ainda responsável, além de outras obrigações estipuladas no respectivo Contrato, por: 15.1.1. Indicar um profissional para a função de preposto da Contratada, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais, e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES. 15.1.2. Responder, em relação aos seus profissionais, por todas as despesas decorrentes da execução dos serviços, tais como: salários, seguros de acidente, taxas, impostos, contribuições, indenizações, vales-refeição, vales-transportes e outras que porventura venham a ser criadas e exigidas pelo Poder Público ou no instrumento coletivo da categoria. 34').
source_page('doc_ocs_167_2023',35,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 15.1.3. Ser responsável por quaisquer encargos de natureza civil, tributária, comercial, trabalhista ou previdenciária, decorrentes da execução dos serviços contratados, cumprindo ao BNDES, tão somente, o pagamento do preço na forma ajustada. 15.1.4. Responder pelos danos comprovadamente causados à Administração ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto, quer sejam ocasionados por materiais, equipamentos ou mão-de-obra, em toda a área envolvida na execução dos serviços, bem como por erros ou falhas na execução ou administração dos serviços pertinentes ao objeto do contrato. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da Contratada. 15.1.5. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a terceiros a responsabilidade por problemas ou falhas, não estando vedada a continuidade do Contrato se sobrevier regular reorganização societária, tal como cisão, incorporação ou fusão; 15.1.6. Atender prontamente quaisquer exigências do representante do BNDES, no que diz respeito às suas necessidades. 15.1.7. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES. 15.1.8. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização do Contrato. 15.1.9. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido nestas Especificações Técnicas. 15.1.10. Limitar o acesso às informações aos seus gerentes, diretores e outros profissionais que estejam desempenhando ou supervisionando os trabalhos decorrentes do Contrato. 15.1.11. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude desta contratação, bem como a respeito da execução e resultados obtidos no Contrato, inclusive após o término do seu prazo de vigência, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e privados, e não divulgar ou utilizar quaisquer informações do BNDES junto a terceiros, das quais possa tomar conhecimento durante a execução do Contrato. 15.1.12. Notificar prontamente ao BNDES qualquer divulgação ou uso não autorizado de informações que porventura tomar conhecimento, adotando todas as medidas recomendadas pelo BNDES para remediar qualquer divulgação ou uso. 15.1.13. Informar ao BNDES toda e qualquer irregularidade observada no curso da execução contratual. Não usar, copiar, duplicar ou de alguma outra forma 35').
source_page('doc_ocs_167_2023',36,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 reproduzir ou reter todas ou quaisquer informações do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço. 15.1.14. Identificar seus funcionários com crachás da empresa e informar os horários em que estes efetuarão serviços no BNDES. 15.1.15. Garantir que as pessoas com acesso a qualquer parte das informações do BNDES estejam cientes de sua natureza sigilosa e da obrigação relacionada a este fato. 15.1.16. Cumprir e obedecer a Política Corporativa de Segurança da Informação (PCSI) do BNDES, cuja cópia será disponibilizada para a Contratada após a assinatura do Contrato. 15.1.17. Devolver, impreterivelmente, ao término do Contrato, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha lhe fornecido. 15.1.18. Devolver ao final do Contrato recursos fornecidos pelo BNDES sob pena de indenização dos danificados ou perdidos. 15.1.19. Manter durante a vigência do Contrato todas as condições exigidas na ocasião da contratação, comprovando-as sempre que solicitado pelo BNDES. 15.1.20. Cumprir, durante a execução do Contrato, as leis federais, estaduais e municipais vigentes ou que entrarem em vigor, sendo a única responsável pelas infrações cometidas, convencionando-se, desde já, que o BNDES poderá descontar de qualquer crédito da Contratada a importância correspondente a eventuais pagamentos desta natureza que venha efetuar por imposição legal. 15.1.21. Impedir a participação, direta ou indireta, de empregado ou dirigente do BNDES e suas subsidiárias na execução do objeto do Contrato. 15.1.22. Adotar, sempre que cabível, na execução do Contrato, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição. 15.1.23. Responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos seus profissionais alocados na execução do Contrato, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES. 15.1.24. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços. 36').
source_page('doc_ocs_167_2023',37,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 15.1.25. Manter, durante a vigência do Contrato, todas as condições de habilitação exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES. 15.1.26. Apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada. a) As informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal. 37').
source_page('doc_ocs_167_2023',38,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO II - Proposta 38').
source_page('doc_ocs_167_2023',39,'a contact@tycoit.com www.tycoit.com IT GROUP Ao BANCO NACIONAL DE DESENVOLVIMENTO ECONOMICO E SOCIAL - BNDES PREGAO ELETRONICO N2 004/2023 — BNDES Objeto: O presente Pregdo visa a aquisi¢ao de computadores portateis (notebooks), por menor prego global e modo de disputa aberto e fechado, conforme as especificagées deste Edital e de seus Anexos, observados os seguintes ITENS: ITEM | - 498 computadores portateis (notebooks) — livre concorréncia ITEM II — 165 computadores portateis (notebooks) — exclusivo ME/EPP Prezados Senhores, Apresentamos nossa proposta de comercial para os itens abaixo relacionados objetivando o fornecimento de produtos e servicos, de acordo com 0 disposto no edital e ordenamentos legais cabiveis. Razao Social: TYCO SERVICOS E COMERCIO DE INFORMATICA LTDA Nome Fantasia: TYCO IT GROUP CNPJ: 33.260.627/0001-30 Inscrigdo Estadual: 219.143.262.116 Inscrig¢éo Municipal: 019291 Data de Abertura: 05/04/2019 NIRE: 53202442091 Natureza Juridica: | Sociedade Empresaria Limitada Porte: EPP Endereco: Avenida Zelia de Lima Rosa,1089 Bairro: Portal Ville Azaleia Cidade: Boituva UF: SP CEP: 18552-320 Telefone/Fax: +55(15)3316-5766 E-mail: contact@tycoit.com Banco: 001 — Banco do Brasil Agéncia: 1231-9 Conta Corrente: 62.665-1 Representante Legal: Davi Vernon Carlos de Oliveira Cargo/ Fungao: Representante Legal Estado Civil ; Naturalidade: Lee! Nacionalidade: De Carteiradeldentidade: [x CPF: fs Telefone: +55(15)3316-5766 E-ma administracao@tycoit.com Endereco: CSC‘ Bairro: | Cidade: | Estado: Le CEP: Le! Declaramos que; Nos valores propostos, estado inclusos todos e quaisquer encargos inerentes ao fornecimento do objeto desta proposta, tais como: tributos, taxas, transportes, carregamento, descarregamento, encargos sociais, trabalhistas, frete, seguro, e outros que, direta e indiretamente, incidam sobre o perfeito e integral cumprimento da proposta apresentada. Os produtos ofertados sao novos, nao recondicionados, ndo remanufaturados ou reciclados. Cumprimos plenamente todos os requisitos para habilitagéo estabalecidos no edital e seus anexos do presente processo licitatério. Temos ciéncia de todas as solicitagdes e condigdes para habilitagdo e contratacdo prevista no presente processo e com elas concordamos. Que nao possuimos em nosso quadro de funcionarios, gerentes, diretores ou no quadro societario da empresa, empregado publico ou membro comissionado de orgao direto ou indireto da Administracao Publica de qualquer esfera ou que se enquadrem nas condicées referidas nos artigos 12 e 22 da Resolugdo n2 37/209 do Conselho Nacional do Ministério Publico. aT Avenida Zélia de Lima Rosa, 1089 Sala 2U - Portal Ville Azaleia - Boituva - SP - CEP: 18552-320').
source_page('doc_ocs_167_2023',40,'contact@tycoit.com www.tycoit.com IT GROUP Nos enquadramos na condi¢ao de empresa de pequeno porte nos termos do Art. 32 da LC 123, de 14 de dezembro de 2006, e nado estamos inseridos em nenhuma das excludentes hipdteses do § 42 do mesmo Artigo, estando apta a usufruir do tratamento favorecido em licitagdes, previsto na referida Lei Complementar. PLANILHA DE PRECOS ITEM _DESCRICAO MARCA: Positivo MODELO: Master N6440 QTD. PRECOUNITARIO PRECO TOTAL 165 RS 4.182,00 R$ 690.030,00 NOTEBOOK N6440 - CORE 13 -121SU- MEM 16GBSSD 256 - WIN 10 PRO + MOUSE + TECLADO + MALETA + TRANCA + 36 MESES ON-SITE VALOR GLOBAL DA PROPOSTA: R$ 690.030,00 CONDICOES GERIAS Validade da Proposta: 60 (sessenta) dias, a contar da abertura da sessdo. Prazo de Entrega: até 90 (noventa) dias corridos, a contar da sua convocacao pelo BNDES; Garantia do Produto: 36 (trinta e seis) meses on-site; Prazo de Pagamento: até 10 (dez) dias titeis, a contar da emissdo do respectivo Termo de Recebimento Definitivo. Boituva, 30 de maio de 2023, Assinado de forma digital TYCO SERVICOS E por TYCO SERVICOS E COMERCIO DE COMERCIO DE INFORMATICA IQFORMATICA LTDA:33260627000130 LTDA:33260627000130 Dados: 2023.05.30 14:37:39 -03''00'' Davi Vernon Carlos de Oliveira Sécio Administrador RG: FF; Avenida Zélia de Lima Rosa, 1089 Sala 2U - Portal Ville Azaleia - Boituva - SP - CEP: 18552-320').
source_page('doc_ocs_167_2023',41,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO III - Matriz de Risco Categoria do Descrição Consequência Medidas Alocação do Risco Mitigadoras Risco Atraso na execução Aumento do custo Diligência do Contratado do objeto contratual do produto e/ou do Contratado na por culpa do serviço. execução Contratado. contratual. Fatos retardadores ou Aumento do custo Planejamento Contratado impeditivos da do produto e/ou do empresarial. execução do Contrato serviço. próprios do risco ordinário da atividade empresarial ou da execução. Risco Atinente Ao Tempo da Fatos retardadores ou Aumento do custo Revisão de BNDES Execução impeditivos da do produto e/ou do preço. execução do Contrato serviço. que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço do Contratado. Alteração de Aumento ou Planejamento Contratado enquadramento diminuição do lucro tributário. tributário, em razão do do Contratado. resultado ou de mudança da atividade empresarial, bem como por erro do Contratado na Risco da avaliação da hipótese Atividade de incidência Empresarial tributária. Variação da taxa de Aumento ou Instrumentos Contratado câmbio. diminuição do financeiros de custo do produto proteção e/ou do serviço. cambial (hedge). Elevação dos custos Aumento do custo Planejamento Contratado operacionais para o do produto e/ou do empresarial. desenvolvimento da serviço. atividade empresarial em geral e para a execução do objeto em particular, tais como aumento de 41').
source_page('doc_ocs_167_2023',42,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 preços de insumos, prestadores de serviço e mão de obra. Responsabilização do Débito ou crédito Ressarcimento, Contratado BNDES por tributário ou fiscal pelo recolhimento indevido (não tributário). Contratado, em valor menor ou ou retenção de Risco maior que o pagamento e Tributário necessário, ou ainda compensação e Fiscal (não de ausência de com valores a tributário) recolhimento, quando este devidos, devido, sem que haja da quantia culpa do BNDES. despendida pelo BNDES. 42').
source_page('doc_ocs_167_2023',43,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO IV - Termo de Confidencialidade para Representante Legal TERMO DE CONFIDENCIALIDADE PARA CONTRATOS ADMINISTRATIVOS TYCO SERVIÇOS DE COMÉRCIO DE INFORMÁTICA LTDA, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 167/2023, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; 43').
source_page('doc_ocs_167_2023',44,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Dados pessoais, especialmente de pessoa natural, independentemente do objeto do contrato envolver ou não o processamento de tais dados nos termos da Lei Geral de Proteção de Dados; VI. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 167/2023. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº167/2023, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 167/2023, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação 44').
source_page('doc_ocs_167_2023',45,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 167/2023, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA OITAVA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada 45').
source_page('doc_ocs_167_2023',46,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 167/2023. DE ACORDO, _______________________________________ RESPONSÁVEL 46').
source_page('doc_ocs_167_2023',47,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO V - Termo de Confidencialidade para Profissionais TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS (identificação – Nome e CPF) , doravante designado simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 167/2023, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO SISTEMA BNDES; 47').
source_page('doc_ocs_167_2023',48,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Dados pessoais, especialmente de pessoa natural identificada ou identificável; VI. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 167/2023. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 167/2023, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 167/2023, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar 48').
source_page('doc_ocs_167_2023',49,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº 167/2023, e abrangem as informações presentes e futuras. DE ACORDO, Rio de Janeiro, de de 2023. RESPONSÁVEL 49').
source_page('doc_ocs_167_2023',50,'Lista de Assinaturas Sistema SMD / Trâmite: 105821').
source_page_extraction_method('doc_ocs_167_2023',39,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_167_2023',40,'ocr_english_language_model_portuguese_document').
instance_of('contrato_ocs_167_2023','legal_service_agreement').
instance_of('c167_2023_provider','agent').
instance_of('c167_2023_customer','agent').
contract('contrato_ocs_167_2023').
plays_role('c167_2023_provider','hired_service_provider_role','contrato_ocs_167_2023').
plays_role('c167_2023_customer','service_customer_role','contrato_ocs_167_2023').
contract_metadata('contrato_ocs_167_2023','numero_ocs','167/2023').
contract_metadata_source('contrato_ocs_167_2023','numero_ocs','doc_ocs_167_2023',1).
contract_metadata('contrato_ocs_167_2023','numero_sap','4400005533').
contract_metadata_source('contrato_ocs_167_2023','numero_sap','doc_ocs_167_2023',1).
contract_metadata('contrato_ocs_167_2023','contratado','TYCO SERVIÇOS DE COMÉRCIO DE INFORMÁTICA LTDA').
contract_metadata_source('contrato_ocs_167_2023','contratado','doc_ocs_167_2023',1).
contract_metadata('contrato_ocs_167_2023','contratante','BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES').
contract_metadata_source('contrato_ocs_167_2023','contratante','doc_ocs_167_2023',1).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00001','Preambulo','CONTRATO SAP Nº 4400005533').
clause_of('c167_2023_main_00001','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',1,'Preambulo','CONTRATO SAP Nº 4400005533').
contract_source_location('doc_ocs_167_2023',1,pages([1])).
contract_provenance('c167_2023_main_00001','doc_ocs_167_2023',paragraphs([1])).
contract_provenance_page('c167_2023_main_00001','doc_ocs_167_2023',pages([1])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00002','Preambulo','CONTRATO DE FORNECIMENTO DE BENS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E TYCO SERVIÇOS DE COMÉRCIO DE INFORMÁTICA LTDA, NA FORMA ABAIXO:').
clause_of('c167_2023_main_00002','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',2,'Preambulo','CONTRATO DE FORNECIMENTO DE BENS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E TYCO SERVIÇOS DE COMÉRCIO DE INFORMÁTICA LTDA, NA FORMA ABAIXO:').
contract_source_location('doc_ocs_167_2023',2,pages([1])).
contract_provenance('c167_2023_main_00002','doc_ocs_167_2023',paragraphs([2])).
contract_provenance_page('c167_2023_main_00002','doc_ocs_167_2023',pages([1])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00003','Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e TYCO SERVIÇOS DE COMÉRCIO DE INFORMÁTICA LTDA, com sede em Avenida Zélia de Lima Rosa, nº 1089, Bairro: Portal Ville, Azaléia – Boituva – São Paulo inscrito(a) no Cadastro Nacional de Pessoas Jurídicas sob o nº 33.260.627/0001-30, doravante denominado simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 004/2023 - BNDES, autorizado em 24/03/2023, por intermédio da IP ATI/DESET nº 003/2023, de 21/03/2023, conforme previsão orçamentária sob rubrica n° 1750100071, centro de custo nº BN30005000 - ATI/DESET, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
clause_of('c167_2023_main_00003','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',3,'Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e TYCO SERVIÇOS DE COMÉRCIO DE INFORMÁTICA LTDA, com sede em Avenida Zélia de Lima Rosa, nº 1089, Bairro: Portal Ville, Azaléia – Boituva – São Paulo inscrito(a) no Cadastro Nacional de Pessoas Jurídicas sob o nº 33.260.627/0001-30, doravante denominado simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 004/2023 - BNDES, autorizado em 24/03/2023, por intermédio da IP ATI/DESET nº 003/2023, de 21/03/2023, conforme previsão orçamentária sob rubrica n° 1750100071, centro de custo nº BN30005000 - ATI/DESET, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
contract_source_location('doc_ocs_167_2023',3,pages([1])).
contract_provenance('c167_2023_main_00003','doc_ocs_167_2023',paragraphs([3])).
contract_provenance_page('c167_2023_main_00003','doc_ocs_167_2023',pages([1])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00004','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto o fornecimento de computadores portáteis (notebooks), conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 004/2023 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c167_2023_main_00004','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',4,'CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto o fornecimento de computadores portáteis (notebooks), conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 004/2023 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_167_2023',4,pages([1])).
contract_provenance('c167_2023_main_00004','doc_ocs_167_2023',paragraphs([4])).
contract_provenance_page('c167_2023_main_00004','doc_ocs_167_2023',pages([1])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00005','CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração de 6 (seis) meses, a contar da data de sua assinatura.').
clause_of('c167_2023_main_00005','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',5,'CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração de 6 (seis) meses, a contar da data de sua assinatura.').
contract_source_location('doc_ocs_167_2023',5,pages([1])).
contract_provenance('c167_2023_main_00005','doc_ocs_167_2023',paragraphs([5])).
contract_provenance_page('c167_2023_main_00005','doc_ocs_167_2023',pages([1])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00006','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c167_2023_main_00006','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',6,'CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_167_2023',6,pages([1])).
contract_provenance('c167_2023_main_00006','doc_ocs_167_2023',paragraphs([6])).
contract_provenance_page('c167_2023_main_00006','doc_ocs_167_2023',pages([1])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00007','CLÁUSULA QUARTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através da Comissão de Recebimento mencionada na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c167_2023_main_00007','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',7,'CLÁUSULA QUARTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através da Comissão de Recebimento mencionada na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_167_2023',7,pages([2])).
contract_provenance('c167_2023_main_00007','doc_ocs_167_2023',paragraphs([7])).
contract_provenance_page('c167_2023_main_00007','doc_ocs_167_2023',pages([2])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00008','CLÁUSULA QUINTA - GARANTIA DOS BENS FORNECIDOS','A garantia será de 36 (trinta e seis) meses, contados do recebimento definitivo dos bens em questão, salvo se a proposta (Anexo II deste Contrato) previr prazo maior, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c167_2023_main_00008','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',8,'CLÁUSULA QUINTA - GARANTIA DOS BENS FORNECIDOS','A garantia será de 36 (trinta e seis) meses, contados do recebimento definitivo dos bens em questão, salvo se a proposta (Anexo II deste Contrato) previr prazo maior, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_167_2023',8,pages([2])).
contract_provenance('c167_2023_main_00008','doc_ocs_167_2023',paragraphs([8])).
contract_provenance_page('c167_2023_main_00008','doc_ocs_167_2023',pages([2])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00009','CLÁUSULA QUINTA - GARANTIA DOS BENS FORNECIDOS','Parágrafo Primeiro A garantia ocorrerá sem nenhum ônus para o BNDES e será prestada sob responsabilidade do CONTRATADO, inclusive quando for necessário o transporte dos bens ou ainda o traslado e a hospedagem de técnicos do CONTRATADO ou qualquer outro tipo de serviço necessário para o cumprimento da garantia.').
clause_of('c167_2023_main_00009','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',9,'CLÁUSULA QUINTA - GARANTIA DOS BENS FORNECIDOS','Parágrafo Primeiro A garantia ocorrerá sem nenhum ônus para o BNDES e será prestada sob responsabilidade do CONTRATADO, inclusive quando for necessário o transporte dos bens ou ainda o traslado e a hospedagem de técnicos do CONTRATADO ou qualquer outro tipo de serviço necessário para o cumprimento da garantia.').
contract_source_location('doc_ocs_167_2023',9,pages([2])).
contract_provenance('c167_2023_main_00009','doc_ocs_167_2023',paragraphs([9])).
contract_provenance_page('c167_2023_main_00009','doc_ocs_167_2023',pages([2])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00010','CLÁUSULA QUINTA - GARANTIA DOS BENS FORNECIDOS','Parágrafo Segundo O CONTRATADO deverá solucionar todos os vícios e defeitos apresentados pelos bens, dentro do período de garantia, no prazo de 5 (cinco) dias a contar da data da abertura do chamado ou da retirada do equipamento, podendo substitui-los por outros bens, novos e perfeitos, que atendam às mesmas especificações estipuladas neste Contrato e em seus Anexos, no mesmo prazo para o conserto.').
clause_of('c167_2023_main_00010','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',10,'CLÁUSULA QUINTA - GARANTIA DOS BENS FORNECIDOS','Parágrafo Segundo O CONTRATADO deverá solucionar todos os vícios e defeitos apresentados pelos bens, dentro do período de garantia, no prazo de 5 (cinco) dias a contar da data da abertura do chamado ou da retirada do equipamento, podendo substitui-los por outros bens, novos e perfeitos, que atendam às mesmas especificações estipuladas neste Contrato e em seus Anexos, no mesmo prazo para o conserto.').
contract_source_location('doc_ocs_167_2023',10,pages([2])).
contract_provenance('c167_2023_main_00010','doc_ocs_167_2023',paragraphs([10])).
contract_provenance_page('c167_2023_main_00010','doc_ocs_167_2023',pages([2])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00011','CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 690.030,00 (seiscentos e noventa mil e trinta reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento:').
clause_of('c167_2023_main_00011','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',11,'CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 690.030,00 (seiscentos e noventa mil e trinta reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento:').
contract_source_location('doc_ocs_167_2023',11,pages([2])).
contract_provenance('c167_2023_main_00011','doc_ocs_167_2023',paragraphs([11])).
contract_provenance_page('c167_2023_main_00011','doc_ocs_167_2023',pages([2])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00012','CLÁUSULA SEXTA – PREÇO','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
clause_of('c167_2023_main_00012','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',12,'CLÁUSULA SEXTA – PREÇO','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
contract_source_location('doc_ocs_167_2023',12,pages([2])).
contract_provenance('c167_2023_main_00012','doc_ocs_167_2023',paragraphs([12])).
contract_provenance_page('c167_2023_main_00012','doc_ocs_167_2023',pages([2])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00013','CLÁUSULA SEXTA – PREÇO','Parágrafo Segundo Na hipótese de o objeto ser parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
clause_of('c167_2023_main_00013','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',13,'CLÁUSULA SEXTA – PREÇO','Parágrafo Segundo Na hipótese de o objeto ser parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
contract_source_location('doc_ocs_167_2023',13,pages([2])).
contract_provenance('c167_2023_main_00013','doc_ocs_167_2023',paragraphs([13])).
contract_provenance_page('c167_2023_main_00013','doc_ocs_167_2023',pages([2])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00014','CLÁUSULA SEXTA – PREÇO','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
clause_of('c167_2023_main_00014','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',14,'CLÁUSULA SEXTA – PREÇO','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
contract_source_location('doc_ocs_167_2023',14,pages([2])).
contract_provenance('c167_2023_main_00014','doc_ocs_167_2023',paragraphs([14])).
contract_provenance_page('c167_2023_main_00014','doc_ocs_167_2023',pages([2])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00015','CLÁUSULA SEXTA – PREÇO','Parágrafo Quarto').
clause_of('c167_2023_main_00015','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',15,'CLÁUSULA SEXTA – PREÇO','Parágrafo Quarto').
contract_source_location('doc_ocs_167_2023',15,pages([2])).
contract_provenance('c167_2023_main_00015','doc_ocs_167_2023',paragraphs([15])).
contract_provenance_page('c167_2023_main_00015','doc_ocs_167_2023',pages([2])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00016','CLÁUSULA SEXTA – PREÇO','O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo, conforme o caso:').
clause_of('c167_2023_main_00016','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',16,'CLÁUSULA SEXTA – PREÇO','O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo, conforme o caso:').
contract_source_location('doc_ocs_167_2023',16,pages([3])).
contract_provenance('c167_2023_main_00016','doc_ocs_167_2023',paragraphs([16])).
contract_provenance_page('c167_2023_main_00016','doc_ocs_167_2023',pages([3])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00017','CLÁUSULA SEXTA – PREÇO','I. complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato; ou').
clause_of('c167_2023_main_00017','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',17,'CLÁUSULA SEXTA – PREÇO','I. complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato; ou').
contract_source_location('doc_ocs_167_2023',17,pages([3])).
contract_provenance('c167_2023_main_00017','doc_ocs_167_2023',paragraphs([17])).
contract_provenance_page('c167_2023_main_00017','doc_ocs_167_2023',pages([3])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00018','CLÁUSULA SEXTA – PREÇO','II. reverter o excedente como lucro, sendo facultada ao BNDES a promoção de negociação com vistas a eventual prorrogação contratual.').
clause_of('c167_2023_main_00018','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',18,'CLÁUSULA SEXTA – PREÇO','II. reverter o excedente como lucro, sendo facultada ao BNDES a promoção de negociação com vistas a eventual prorrogação contratual.').
contract_source_location('doc_ocs_167_2023',18,pages([3])).
contract_provenance('c167_2023_main_00018','doc_ocs_167_2023',paragraphs([18])).
contract_provenance_page('c167_2023_main_00018','doc_ocs_167_2023',pages([3])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00019','CLÁUSULA SÉTIMA – PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, em parcela única, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
clause_of('c167_2023_main_00019','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',19,'CLÁUSULA SÉTIMA – PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, em parcela única, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
contract_source_location('doc_ocs_167_2023',19,pages([3])).
contract_provenance('c167_2023_main_00019','doc_ocs_167_2023',paragraphs([19])).
contract_provenance_page('c167_2023_main_00019','doc_ocs_167_2023',pages([3])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00020','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte do fornecimento do bem.').
clause_of('c167_2023_main_00020','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',20,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte do fornecimento do bem.').
contract_source_location('doc_ocs_167_2023',20,pages([3])).
contract_provenance('c167_2023_main_00020','doc_ocs_167_2023',paragraphs([20])).
contract_provenance_page('c167_2023_main_00020','doc_ocs_167_2023',pages([3])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00021','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
clause_of('c167_2023_main_00021','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',21,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
contract_source_location('doc_ocs_167_2023',21,pages([3])).
contract_provenance('c167_2023_main_00021','doc_ocs_167_2023',paragraphs([21])).
contract_provenance_page('c167_2023_main_00021','doc_ocs_167_2023',pages([3])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00022','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
clause_of('c167_2023_main_00022','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',22,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
contract_source_location('doc_ocs_167_2023',22,pages([3])).
contract_provenance('c167_2023_main_00022','doc_ocs_167_2023',paragraphs([22])).
contract_provenance_page('c167_2023_main_00022','doc_ocs_167_2023',pages([3])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00023','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quarto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
clause_of('c167_2023_main_00023','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',23,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quarto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
contract_source_location('doc_ocs_167_2023',23,pages([3])).
contract_provenance('c167_2023_main_00023','doc_ocs_167_2023',paragraphs([23])).
contract_provenance_page('c167_2023_main_00023','doc_ocs_167_2023',pages([3])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00024','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quinto').
clause_of('c167_2023_main_00024','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',24,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quinto').
contract_source_location('doc_ocs_167_2023',24,pages([3])).
contract_provenance('c167_2023_main_00024','doc_ocs_167_2023',paragraphs([24])).
contract_provenance_page('c167_2023_main_00024','doc_ocs_167_2023',pages([3])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00025','CLÁUSULA SÉTIMA – PAGAMENTO','O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
clause_of('c167_2023_main_00025','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',25,'CLÁUSULA SÉTIMA – PAGAMENTO','O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
contract_source_location('doc_ocs_167_2023',25,pages([4])).
contract_provenance('c167_2023_main_00025','doc_ocs_167_2023',paragraphs([25])).
contract_provenance_page('c167_2023_main_00025','doc_ocs_167_2023',pages([4])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00026','CLÁUSULA SÉTIMA – PAGAMENTO','I. número da Ordem de Compra/Serviço – OCS;').
clause_of('c167_2023_main_00026','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',26,'CLÁUSULA SÉTIMA – PAGAMENTO','I. número da Ordem de Compra/Serviço – OCS;').
contract_source_location('doc_ocs_167_2023',26,pages([4])).
contract_provenance('c167_2023_main_00026','doc_ocs_167_2023',paragraphs([26])).
contract_provenance_page('c167_2023_main_00026','doc_ocs_167_2023',pages([4])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00027','CLÁUSULA SÉTIMA – PAGAMENTO','II. número SAP do Contrato;').
clause_of('c167_2023_main_00027','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',27,'CLÁUSULA SÉTIMA – PAGAMENTO','II. número SAP do Contrato;').
contract_source_location('doc_ocs_167_2023',27,pages([4])).
contract_provenance('c167_2023_main_00027','doc_ocs_167_2023',paragraphs([27])).
contract_provenance_page('c167_2023_main_00027','doc_ocs_167_2023',pages([4])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00028','CLÁUSULA SÉTIMA – PAGAMENTO','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
clause_of('c167_2023_main_00028','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',28,'CLÁUSULA SÉTIMA – PAGAMENTO','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_167_2023',28,pages([4])).
contract_provenance('c167_2023_main_00028','doc_ocs_167_2023',paragraphs([28])).
contract_provenance_page('c167_2023_main_00028','doc_ocs_167_2023',pages([4])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00029','CLÁUSULA SÉTIMA – PAGAMENTO','IV. descrição detalhada do objeto executado e dos respectivos valores;').
clause_of('c167_2023_main_00029','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',29,'CLÁUSULA SÉTIMA – PAGAMENTO','IV. descrição detalhada do objeto executado e dos respectivos valores;').
contract_source_location('doc_ocs_167_2023',29,pages([4])).
contract_provenance('c167_2023_main_00029','doc_ocs_167_2023',paragraphs([29])).
contract_provenance_page('c167_2023_main_00029','doc_ocs_167_2023',pages([4])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00030','CLÁUSULA SÉTIMA – PAGAMENTO','V. período de referência da execução do objeto;').
clause_of('c167_2023_main_00030','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',30,'CLÁUSULA SÉTIMA – PAGAMENTO','V. período de referência da execução do objeto;').
contract_source_location('doc_ocs_167_2023',30,pages([4])).
contract_provenance('c167_2023_main_00030','doc_ocs_167_2023',paragraphs([30])).
contract_provenance_page('c167_2023_main_00030','doc_ocs_167_2023',pages([4])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00031','CLÁUSULA SÉTIMA – PAGAMENTO','VI. nome e número do [CNPJ / CPF] do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
clause_of('c167_2023_main_00031','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',31,'CLÁUSULA SÉTIMA – PAGAMENTO','VI. nome e número do [CNPJ / CPF] do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
contract_source_location('doc_ocs_167_2023',31,pages([4])).
contract_provenance('c167_2023_main_00031','doc_ocs_167_2023',paragraphs([31])).
contract_provenance_page('c167_2023_main_00031','doc_ocs_167_2023',pages([4])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00032','CLÁUSULA SÉTIMA – PAGAMENTO','VII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
clause_of('c167_2023_main_00032','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',32,'CLÁUSULA SÉTIMA – PAGAMENTO','VII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_167_2023',32,pages([4])).
contract_provenance('c167_2023_main_00032','doc_ocs_167_2023',paragraphs([32])).
contract_provenance_page('c167_2023_main_00032','doc_ocs_167_2023',pages([4])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00033','CLÁUSULA SÉTIMA – PAGAMENTO','VIII. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
clause_of('c167_2023_main_00033','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',33,'CLÁUSULA SÉTIMA – PAGAMENTO','VIII. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
contract_source_location('doc_ocs_167_2023',33,pages([4])).
contract_provenance('c167_2023_main_00033','doc_ocs_167_2023',paragraphs([33])).
contract_provenance_page('c167_2023_main_00033','doc_ocs_167_2023',pages([4])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00034','CLÁUSULA SÉTIMA – PAGAMENTO','IX. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
clause_of('c167_2023_main_00034','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',34,'CLÁUSULA SÉTIMA – PAGAMENTO','IX. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
contract_source_location('doc_ocs_167_2023',34,pages([4])).
contract_provenance('c167_2023_main_00034','doc_ocs_167_2023',paragraphs([34])).
contract_provenance_page('c167_2023_main_00034','doc_ocs_167_2023',pages([4])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00035','CLÁUSULA SÉTIMA – PAGAMENTO','X. CNPJ do tomador do serviço: 33.657.248/0001-89;').
clause_of('c167_2023_main_00035','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',35,'CLÁUSULA SÉTIMA – PAGAMENTO','X. CNPJ do tomador do serviço: 33.657.248/0001-89;').
contract_source_location('doc_ocs_167_2023',35,pages([4])).
contract_provenance('c167_2023_main_00035','doc_ocs_167_2023',paragraphs([35])).
contract_provenance_page('c167_2023_main_00035','doc_ocs_167_2023',pages([4])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00036','CLÁUSULA SÉTIMA – PAGAMENTO','XI. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
clause_of('c167_2023_main_00036','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',36,'CLÁUSULA SÉTIMA – PAGAMENTO','XI. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
contract_source_location('doc_ocs_167_2023',36,pages([4])).
contract_provenance('c167_2023_main_00036','doc_ocs_167_2023',paragraphs([36])).
contract_provenance_page('c167_2023_main_00036','doc_ocs_167_2023',pages([4])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00037','CLÁUSULA SÉTIMA – PAGAMENTO','XII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
clause_of('c167_2023_main_00037','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',37,'CLÁUSULA SÉTIMA – PAGAMENTO','XII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
contract_source_location('doc_ocs_167_2023',37,pages([4])).
contract_provenance('c167_2023_main_00037','doc_ocs_167_2023',paragraphs([37])).
contract_provenance_page('c167_2023_main_00037','doc_ocs_167_2023',pages([4])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00038','CLÁUSULA SÉTIMA – PAGAMENTO','XIII. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
clause_of('c167_2023_main_00038','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',38,'CLÁUSULA SÉTIMA – PAGAMENTO','XIII. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
contract_source_location('doc_ocs_167_2023',38,pages([4])).
contract_provenance('c167_2023_main_00038','doc_ocs_167_2023',paragraphs([38])).
contract_provenance_page('c167_2023_main_00038','doc_ocs_167_2023',pages([4])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00039','CLÁUSULA SÉTIMA – PAGAMENTO','XIV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
clause_of('c167_2023_main_00039','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',39,'CLÁUSULA SÉTIMA – PAGAMENTO','XIV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
contract_source_location('doc_ocs_167_2023',39,pages([4])).
contract_provenance('c167_2023_main_00039','doc_ocs_167_2023',paragraphs([39])).
contract_provenance_page('c167_2023_main_00039','doc_ocs_167_2023',pages([4])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00040','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sexto Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
clause_of('c167_2023_main_00040','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',40,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sexto Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
contract_source_location('doc_ocs_167_2023',40,pages([4])).
contract_provenance('c167_2023_main_00040','doc_ocs_167_2023',paragraphs([40])).
contract_provenance_page('c167_2023_main_00040','doc_ocs_167_2023',pages([4])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00041','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sétimo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Estado diferente daquele onde se localiza o estabelecimento do BNDES adquirente do bem e destinatário da cobrança, deverá considerar a condição de não contribuinte do BNDES na emissão da nota fiscal e no recolhimento do diferencial de alíquota do ICMS, se houver.').
clause_of('c167_2023_main_00041','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',41,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sétimo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Estado diferente daquele onde se localiza o estabelecimento do BNDES adquirente do bem e destinatário da cobrança, deverá considerar a condição de não contribuinte do BNDES na emissão da nota fiscal e no recolhimento do diferencial de alíquota do ICMS, se houver.').
contract_source_location('doc_ocs_167_2023',41,pages([4])).
contract_provenance('c167_2023_main_00041','doc_ocs_167_2023',paragraphs([41])).
contract_provenance_page('c167_2023_main_00041','doc_ocs_167_2023',pages([4])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00042','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Oitavo O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Estado onde o CONTRATADO esteja estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
clause_of('c167_2023_main_00042','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',42,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Oitavo O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Estado onde o CONTRATADO esteja estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
contract_source_location('doc_ocs_167_2023',42,pages([4])).
contract_provenance('c167_2023_main_00042','doc_ocs_167_2023',paragraphs([42])).
contract_provenance_page('c167_2023_main_00042','doc_ocs_167_2023',pages([4])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00043','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Nono Ao documento fiscal ou equivalente legal deverão ser anexados:').
clause_of('c167_2023_main_00043','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',43,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Nono Ao documento fiscal ou equivalente legal deverão ser anexados:').
contract_source_location('doc_ocs_167_2023',43,pages([5])).
contract_provenance('c167_2023_main_00043','doc_ocs_167_2023',paragraphs([43])).
contract_provenance_page('c167_2023_main_00043','doc_ocs_167_2023',pages([5])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00044','CLÁUSULA SÉTIMA – PAGAMENTO','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
clause_of('c167_2023_main_00044','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',44,'CLÁUSULA SÉTIMA – PAGAMENTO','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
contract_source_location('doc_ocs_167_2023',44,pages([5])).
contract_provenance('c167_2023_main_00044','doc_ocs_167_2023',paragraphs([44])).
contract_provenance_page('c167_2023_main_00044','doc_ocs_167_2023',pages([5])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00045','CLÁUSULA SÉTIMA – PAGAMENTO','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
clause_of('c167_2023_main_00045','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',45,'CLÁUSULA SÉTIMA – PAGAMENTO','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
contract_source_location('doc_ocs_167_2023',45,pages([5])).
contract_provenance('c167_2023_main_00045','doc_ocs_167_2023',paragraphs([45])).
contract_provenance_page('c167_2023_main_00045','doc_ocs_167_2023',pages([5])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00046','CLÁUSULA SÉTIMA – PAGAMENTO','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
clause_of('c167_2023_main_00046','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',46,'CLÁUSULA SÉTIMA – PAGAMENTO','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
contract_source_location('doc_ocs_167_2023',46,pages([5])).
contract_provenance('c167_2023_main_00046','doc_ocs_167_2023',paragraphs([46])).
contract_provenance_page('c167_2023_main_00046','doc_ocs_167_2023',pages([5])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00047','CLÁUSULA SÉTIMA – PAGAMENTO','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado.').
clause_of('c167_2023_main_00047','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',47,'CLÁUSULA SÉTIMA – PAGAMENTO','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado.').
contract_source_location('doc_ocs_167_2023',47,pages([5])).
contract_provenance('c167_2023_main_00047','doc_ocs_167_2023',paragraphs([47])).
contract_provenance_page('c167_2023_main_00047','doc_ocs_167_2023',pages([5])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00048','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
clause_of('c167_2023_main_00048','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',48,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
contract_source_location('doc_ocs_167_2023',48,pages([5])).
contract_provenance('c167_2023_main_00048','doc_ocs_167_2023',paragraphs([48])).
contract_provenance_page('c167_2023_main_00048','doc_ocs_167_2023',pages([5])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00049','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Primeiro Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
clause_of('c167_2023_main_00049','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',49,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Primeiro Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
contract_source_location('doc_ocs_167_2023',49,pages([5])).
contract_provenance('c167_2023_main_00049','doc_ocs_167_2023',paragraphs([49])).
contract_provenance_page('c167_2023_main_00049','doc_ocs_167_2023',pages([5])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00050','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Segundo Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
clause_of('c167_2023_main_00050','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',50,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Segundo Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
contract_source_location('doc_ocs_167_2023',50,pages([5])).
contract_provenance('c167_2023_main_00050','doc_ocs_167_2023',paragraphs([50])).
contract_provenance_page('c167_2023_main_00050','doc_ocs_167_2023',pages([5])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00051','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Terceiro Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
clause_of('c167_2023_main_00051','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',51,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Terceiro Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
contract_source_location('doc_ocs_167_2023',51,pages([5])).
contract_provenance('c167_2023_main_00051','doc_ocs_167_2023',paragraphs([51])).
contract_provenance_page('c167_2023_main_00051','doc_ocs_167_2023',pages([5])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00052','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Considerando o prazo de vigência do presente Contrato, não se admite reajuste ou repactuação de preços, devendo o CONTRATADO arcar com eventuais elevações dos custos decorrentes de fatores ordinários, tais como alterações de acordo ou convenção coletiva de trabalho.').
clause_of('c167_2023_main_00052','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',52,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Considerando o prazo de vigência do presente Contrato, não se admite reajuste ou repactuação de preços, devendo o CONTRATADO arcar com eventuais elevações dos custos decorrentes de fatores ordinários, tais como alterações de acordo ou convenção coletiva de trabalho.').
contract_source_location('doc_ocs_167_2023',52,pages([5])).
contract_provenance('c167_2023_main_00052','doc_ocs_167_2023',paragraphs([52])).
contract_provenance_page('c167_2023_main_00052','doc_ocs_167_2023',pages([5])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00053','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Primeiro O BNDES e o CONTRATADO têm direito à revisão de preços, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, desde que ocorra fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou').
clause_of('c167_2023_main_00053','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',53,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Primeiro O BNDES e o CONTRATADO têm direito à revisão de preços, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, desde que ocorra fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou').
contract_source_location('doc_ocs_167_2023',53,pages([5])).
contract_provenance('c167_2023_main_00053','doc_ocs_167_2023',paragraphs([53])).
contract_provenance_page('c167_2023_main_00053','doc_ocs_167_2023',pages([5])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00054','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
clause_of('c167_2023_main_00054','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',54,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
contract_source_location('doc_ocs_167_2023',54,pages([6])).
contract_provenance('c167_2023_main_00054','doc_ocs_167_2023',paragraphs([54])).
contract_provenance_page('c167_2023_main_00054','doc_ocs_167_2023',pages([6])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00055','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. a revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO. Neste último caso, o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
clause_of('c167_2023_main_00055','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',55,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. a revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO. Neste último caso, o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
contract_source_location('doc_ocs_167_2023',55,pages([6])).
contract_provenance('c167_2023_main_00055','doc_ocs_167_2023',paragraphs([55])).
contract_provenance_page('c167_2023_main_00055','doc_ocs_167_2023',pages([6])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00056','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta e do momento do pedido da revisão; e').
clause_of('c167_2023_main_00056','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',56,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta e do momento do pedido da revisão; e').
contract_source_location('doc_ocs_167_2023',56,pages([6])).
contract_provenance('c167_2023_main_00056','doc_ocs_167_2023',paragraphs([56])).
contract_provenance_page('c167_2023_main_00056','doc_ocs_167_2023',pages([6])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00057','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
clause_of('c167_2023_main_00057','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',57,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
contract_source_location('doc_ocs_167_2023',57,pages([6])).
contract_provenance('c167_2023_main_00057','doc_ocs_167_2023',paragraphs([57])).
contract_provenance_page('c167_2023_main_00057','doc_ocs_167_2023',pages([6])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00058','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Segundo O CONTRATADO deverá solicitar a revisão de preços até o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
clause_of('c167_2023_main_00058','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',58,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Segundo O CONTRATADO deverá solicitar a revisão de preços até o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
contract_source_location('doc_ocs_167_2023',58,pages([6])).
contract_provenance('c167_2023_main_00058','doc_ocs_167_2023',paragraphs([58])).
contract_provenance_page('c167_2023_main_00058','doc_ocs_167_2023',pages([6])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00059','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. caso o fato gerador da revisão de preços ocorra com antecedência inferior a 60 (sessenta) dias do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador, para solicitar a revisão de preços;').
clause_of('c167_2023_main_00059','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',59,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. caso o fato gerador da revisão de preços ocorra com antecedência inferior a 60 (sessenta) dias do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador, para solicitar a revisão de preços;').
contract_source_location('doc_ocs_167_2023',59,pages([6])).
contract_provenance('c167_2023_main_00059','doc_ocs_167_2023',paragraphs([59])).
contract_provenance_page('c167_2023_main_00059','doc_ocs_167_2023',pages([6])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00060','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. o BNDES deverá analisar o pedido de revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
clause_of('c167_2023_main_00060','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',60,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. o BNDES deverá analisar o pedido de revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
contract_source_location('doc_ocs_167_2023',60,pages([6])).
contract_provenance('c167_2023_main_00060','doc_ocs_167_2023',paragraphs([60])).
contract_provenance_page('c167_2023_main_00060','doc_ocs_167_2023',pages([6])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00061','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. caso o CONTRATADO não solicite a revisão de preços nos prazos fixados acima, não fará jus à mesma, operando-se a renúncia ao seu eventual direito.').
clause_of('c167_2023_main_00061','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',61,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. caso o CONTRATADO não solicite a revisão de preços nos prazos fixados acima, não fará jus à mesma, operando-se a renúncia ao seu eventual direito.').
contract_source_location('doc_ocs_167_2023',61,pages([6])).
contract_provenance('c167_2023_main_00061','doc_ocs_167_2023',paragraphs([61])).
contract_provenance_page('c167_2023_main_00061','doc_ocs_167_2023',pages([6])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00062','CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
clause_of('c167_2023_main_00062','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',62,'CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
contract_source_location('doc_ocs_167_2023',62,pages([6])).
contract_provenance('c167_2023_main_00062','doc_ocs_167_2023',paragraphs([62])).
contract_provenance_page('c167_2023_main_00062','doc_ocs_167_2023',pages([6])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00063','CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Primeiro É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
clause_of('c167_2023_main_00063','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',63,'CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Primeiro É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
contract_source_location('doc_ocs_167_2023',63,pages([6])).
contract_provenance('c167_2023_main_00063','doc_ocs_167_2023',paragraphs([63])).
contract_provenance_page('c167_2023_main_00063','doc_ocs_167_2023',pages([6])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00064','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 34.501,50 (trinta e quatro mil, quinhentos e um reais e cinquenta centavos), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
clause_of('c167_2023_main_00064','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',64,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 34.501,50 (trinta e quatro mil, quinhentos e um reais e cinquenta centavos), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
contract_source_location('doc_ocs_167_2023',64,pages([7])).
contract_provenance('c167_2023_main_00064','doc_ocs_167_2023',paragraphs([64])).
contract_provenance_page('c167_2023_main_00064','doc_ocs_167_2023',pages([7])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00065','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação;').
clause_of('c167_2023_main_00065','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',65,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação;').
contract_source_location('doc_ocs_167_2023',65,pages([7])).
contract_provenance('c167_2023_main_00065','doc_ocs_167_2023',paragraphs([65])).
contract_provenance_page('c167_2023_main_00065','doc_ocs_167_2023',pages([7])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00066','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes.').
clause_of('c167_2023_main_00066','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',66,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes.').
contract_source_location('doc_ocs_167_2023',66,pages([7])).
contract_provenance('c167_2023_main_00066','doc_ocs_167_2023',paragraphs([66])).
contract_provenance_page('c167_2023_main_00066','doc_ocs_167_2023',pages([7])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00067','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
clause_of('c167_2023_main_00067','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',67,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
contract_source_location('doc_ocs_167_2023',67,pages([7])).
contract_provenance('c167_2023_main_00067','doc_ocs_167_2023',paragraphs([67])).
contract_provenance_page('c167_2023_main_00067','doc_ocs_167_2023',pages([7])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00068','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
clause_of('c167_2023_main_00068','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',68,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
contract_source_location('doc_ocs_167_2023',68,pages([7])).
contract_provenance('c167_2023_main_00068','doc_ocs_167_2023',paragraphs([68])).
contract_provenance_page('c167_2023_main_00068','doc_ocs_167_2023',pages([7])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00069','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a').
clause_of('c167_2023_main_00069','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',69,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a').
contract_source_location('doc_ocs_167_2023',69,pages([7])).
contract_provenance('c167_2023_main_00069','doc_ocs_167_2023',paragraphs([69])).
contract_provenance_page('c167_2023_main_00069','doc_ocs_167_2023',pages([7])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00070','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c167_2023_main_00070','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',70,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_167_2023',70,pages([8])).
contract_provenance('c167_2023_main_00070','doc_ocs_167_2023',paragraphs([70])).
contract_provenance_page('c167_2023_main_00070','doc_ocs_167_2023',pages([8])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00071','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES.').
clause_of('c167_2023_main_00071','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',71,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES.').
contract_source_location('doc_ocs_167_2023',71,pages([8])).
contract_provenance('c167_2023_main_00071','doc_ocs_167_2023',paragraphs([71])).
contract_provenance_page('c167_2023_main_00071','doc_ocs_167_2023',pages([8])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00072','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.').
clause_of('c167_2023_main_00072','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',72,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.').
contract_source_location('doc_ocs_167_2023',72,pages([8])).
contract_provenance('c167_2023_main_00072','doc_ocs_167_2023',paragraphs([72])).
contract_provenance_page('c167_2023_main_00072','doc_ocs_167_2023',pages([8])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00073','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
clause_of('c167_2023_main_00073','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',73,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
contract_source_location('doc_ocs_167_2023',73,pages([8])).
contract_provenance('c167_2023_main_00073','doc_ocs_167_2023',paragraphs([73])).
contract_provenance_page('c167_2023_main_00073','doc_ocs_167_2023',pages([8])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00074','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of('c167_2023_main_00074','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',74,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
contract_source_location('doc_ocs_167_2023',74,pages([8])).
contract_provenance('c167_2023_main_00074','doc_ocs_167_2023',paragraphs([74])).
contract_provenance_page('c167_2023_main_00074','doc_ocs_167_2023',pages([8])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00075','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
clause_of('c167_2023_main_00075','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',75,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
contract_source_location('doc_ocs_167_2023',75,pages([8])).
contract_provenance('c167_2023_main_00075','doc_ocs_167_2023',paragraphs([75])).
contract_provenance_page('c167_2023_main_00075','doc_ocs_167_2023',pages([8])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00076','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução;').
clause_of('c167_2023_main_00076','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',76,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução;').
contract_source_location('doc_ocs_167_2023',76,pages([8])).
contract_provenance('c167_2023_main_00076','doc_ocs_167_2023',paragraphs([76])).
contract_provenance_page('c167_2023_main_00076','doc_ocs_167_2023',pages([8])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00077','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
clause_of('c167_2023_main_00077','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',77,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
contract_source_location('doc_ocs_167_2023',77,pages([8])).
contract_provenance('c167_2023_main_00077','doc_ocs_167_2023',paragraphs([77])).
contract_provenance_page('c167_2023_main_00077','doc_ocs_167_2023',pages([8])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00078','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
clause_of('c167_2023_main_00078','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',78,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
contract_source_location('doc_ocs_167_2023',78,pages([8])).
contract_provenance('c167_2023_main_00078','doc_ocs_167_2023',paragraphs([78])).
contract_provenance_page('c167_2023_main_00078','doc_ocs_167_2023',pages([8])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00079','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que venha a emitir em desacordo com a legislação aplicável.').
clause_of('c167_2023_main_00079','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',79,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que venha a emitir em desacordo com a legislação aplicável.').
contract_source_location('doc_ocs_167_2023',79,pages([8])).
contract_provenance('c167_2023_main_00079','doc_ocs_167_2023',paragraphs([79])).
contract_provenance_page('c167_2023_main_00079','doc_ocs_167_2023',pages([8])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00080','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante:').
clause_of('c167_2023_main_00080','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',80,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante:').
contract_source_location('doc_ocs_167_2023',80,pages([8])).
contract_provenance('c167_2023_main_00080','doc_ocs_167_2023',paragraphs([80])).
contract_provenance_page('c167_2023_main_00080','doc_ocs_167_2023',pages([8])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00081','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
clause_of('c167_2023_main_00081','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',81,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
contract_source_location('doc_ocs_167_2023',81,pages([9])).
contract_provenance('c167_2023_main_00081','doc_ocs_167_2023',paragraphs([81])).
contract_provenance_page('c167_2023_main_00081','doc_ocs_167_2023',pages([9])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00082','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
clause_of('c167_2023_main_00082','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',82,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
contract_source_location('doc_ocs_167_2023',82,pages([9])).
contract_provenance('c167_2023_main_00082','doc_ocs_167_2023',paragraphs([82])).
contract_provenance_page('c167_2023_main_00082','doc_ocs_167_2023',pages([9])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00083','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
clause_of('c167_2023_main_00083','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',83,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
contract_source_location('doc_ocs_167_2023',83,pages([9])).
contract_provenance('c167_2023_main_00083','doc_ocs_167_2023',paragraphs([83])).
contract_provenance_page('c167_2023_main_00083','doc_ocs_167_2023',pages([9])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00084','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
clause_of('c167_2023_main_00084','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',84,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
contract_source_location('doc_ocs_167_2023',84,pages([9])).
contract_provenance('c167_2023_main_00084','doc_ocs_167_2023',paragraphs([84])).
contract_provenance_page('c167_2023_main_00084','doc_ocs_167_2023',pages([9])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00085','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XI. responder, em relação aos seus profissionais, por todas as despesas decorrentes da execução dos serviços, tais como: salários, seguros de acidente, taxas, impostos, contribuições, indenizações, vales-refeição, vales-transportes e outras que porventura venham a ser criadas e exigidas pelo Poder Público ou no instrumento coletivo da categoria.;').
clause_of('c167_2023_main_00085','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',85,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XI. responder, em relação aos seus profissionais, por todas as despesas decorrentes da execução dos serviços, tais como: salários, seguros de acidente, taxas, impostos, contribuições, indenizações, vales-refeição, vales-transportes e outras que porventura venham a ser criadas e exigidas pelo Poder Público ou no instrumento coletivo da categoria.;').
contract_source_location('doc_ocs_167_2023',85,pages([9])).
contract_provenance('c167_2023_main_00085','doc_ocs_167_2023',paragraphs([85])).
contract_provenance_page('c167_2023_main_00085','doc_ocs_167_2023',pages([9])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00086','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XII. apresentar, em até 10 dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
clause_of('c167_2023_main_00086','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',86,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XII. apresentar, em até 10 dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_167_2023',86,pages([9])).
contract_provenance('c167_2023_main_00086','doc_ocs_167_2023',paragraphs([86])).
contract_provenance_page('c167_2023_main_00086','doc_ocs_167_2023',pages([9])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00087','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIII. assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a terceiros a responsabilidade por problemas ou falhas, não estando vedada a continuidade do Contrato se sobrevier regular reorganização societária, tal como cisão, incorporação ou fusão;').
clause_of('c167_2023_main_00087','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',87,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIII. assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a terceiros a responsabilidade por problemas ou falhas, não estando vedada a continuidade do Contrato se sobrevier regular reorganização societária, tal como cisão, incorporação ou fusão;').
contract_source_location('doc_ocs_167_2023',87,pages([9])).
contract_provenance('c167_2023_main_00087','doc_ocs_167_2023',paragraphs([87])).
contract_provenance_page('c167_2023_main_00087','doc_ocs_167_2023',pages([9])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00088','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIV. atender prontamente quaisquer exigências do representante do BNDES, no que diz respeito às suas necessidades.').
clause_of('c167_2023_main_00088','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',88,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIV. atender prontamente quaisquer exigências do representante do BNDES, no que diz respeito às suas necessidades.').
contract_source_location('doc_ocs_167_2023',88,pages([9])).
contract_provenance('c167_2023_main_00088','doc_ocs_167_2023',paragraphs([88])).
contract_provenance_page('c167_2023_main_00088','doc_ocs_167_2023',pages([9])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00089','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XV. prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES.').
clause_of('c167_2023_main_00089','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',89,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XV. prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES.').
contract_source_location('doc_ocs_167_2023',89,pages([9])).
contract_provenance('c167_2023_main_00089','doc_ocs_167_2023',paragraphs([89])).
contract_provenance_page('c167_2023_main_00089','doc_ocs_167_2023',pages([9])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00090','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XVI. notificar prontamente ao BNDES qualquer divulgação ou uso não autorizado de informações que porventura tomar conhecimento, adotando todas as medidas recomendadas pelo BNDES para remediar qualquer divulgação ou uso.').
clause_of('c167_2023_main_00090','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',90,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XVI. notificar prontamente ao BNDES qualquer divulgação ou uso não autorizado de informações que porventura tomar conhecimento, adotando todas as medidas recomendadas pelo BNDES para remediar qualquer divulgação ou uso.').
contract_source_location('doc_ocs_167_2023',90,pages([9])).
contract_provenance('c167_2023_main_00090','doc_ocs_167_2023',paragraphs([90])).
contract_provenance_page('c167_2023_main_00090','doc_ocs_167_2023',pages([9])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00091','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XVII. informar ao BNDES toda e qualquer irregularidade observada no curso da execução contratual. Não usar, copiar, duplicar ou de alguma outra forma reproduzir ou reter todas ou quaisquer informações do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço.').
clause_of('c167_2023_main_00091','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',91,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XVII. informar ao BNDES toda e qualquer irregularidade observada no curso da execução contratual. Não usar, copiar, duplicar ou de alguma outra forma reproduzir ou reter todas ou quaisquer informações do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço.').
contract_source_location('doc_ocs_167_2023',91,pages([9])).
contract_provenance('c167_2023_main_00091','doc_ocs_167_2023',paragraphs([91])).
contract_provenance_page('c167_2023_main_00091','doc_ocs_167_2023',pages([9])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00092','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XVIII. identificar seus funcionários com crachás da empresa e informar os horários em que estes efetuarão os serviços no BNDES;').
clause_of('c167_2023_main_00092','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',92,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XVIII. identificar seus funcionários com crachás da empresa e informar os horários em que estes efetuarão os serviços no BNDES;').
contract_source_location('doc_ocs_167_2023',92,pages([9])).
contract_provenance('c167_2023_main_00092','doc_ocs_167_2023',paragraphs([92])).
contract_provenance_page('c167_2023_main_00092','doc_ocs_167_2023',pages([9])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00093','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIX. devolver, impreterivelmente, ao término do Contrato, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES o tenha fornecido.').
clause_of('c167_2023_main_00093','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',93,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIX. devolver, impreterivelmente, ao término do Contrato, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES o tenha fornecido.').
contract_source_location('doc_ocs_167_2023',93,pages([10])).
contract_provenance('c167_2023_main_00093','doc_ocs_167_2023',paragraphs([93])).
contract_provenance_page('c167_2023_main_00093','doc_ocs_167_2023',pages([10])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00094','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XX. devolver ao final do Contrato recursos fornecidos pelo BNDES sob pena de indenização dos danificados ou perdidos;').
clause_of('c167_2023_main_00094','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',94,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XX. devolver ao final do Contrato recursos fornecidos pelo BNDES sob pena de indenização dos danificados ou perdidos;').
contract_source_location('doc_ocs_167_2023',94,pages([10])).
contract_provenance('c167_2023_main_00094','doc_ocs_167_2023',paragraphs([94])).
contract_provenance_page('c167_2023_main_00094','doc_ocs_167_2023',pages([10])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00095','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XXI. adotar, sempre que cabível, na execução do Contrato, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição;').
clause_of('c167_2023_main_00095','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',95,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XXI. adotar, sempre que cabível, na execução do Contrato, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição;').
contract_source_location('doc_ocs_167_2023',95,pages([10])).
contract_provenance('c167_2023_main_00095','doc_ocs_167_2023',paragraphs([95])).
contract_provenance_page('c167_2023_main_00095','doc_ocs_167_2023',pages([10])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00096','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XXII. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos seus profissionais alocados na execução do Contrato, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES;').
clause_of('c167_2023_main_00096','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',96,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XXII. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos seus profissionais alocados na execução do Contrato, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES;').
contract_source_location('doc_ocs_167_2023',96,pages([10])).
contract_provenance('c167_2023_main_00096','doc_ocs_167_2023',paragraphs([96])).
contract_provenance_page('c167_2023_main_00096','doc_ocs_167_2023',pages([10])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00097','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XXIII. cumprir, durante a execução do Contrato, as leis federais, estaduais e municipais vigentes ou que entrarem em vigor, sendo a única responsável pelas infrações cometidas, convencionando-se, desde já, que o BNDES poderá descontar de qualquer crédito da Contratada a importância correspondente a eventuais pagamentos desta natureza que venha efetuar por imposição legal; e').
clause_of('c167_2023_main_00097','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',97,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XXIII. cumprir, durante a execução do Contrato, as leis federais, estaduais e municipais vigentes ou que entrarem em vigor, sendo a única responsável pelas infrações cometidas, convencionando-se, desde já, que o BNDES poderá descontar de qualquer crédito da Contratada a importância correspondente a eventuais pagamentos desta natureza que venha efetuar por imposição legal; e').
contract_source_location('doc_ocs_167_2023',97,pages([10])).
contract_provenance('c167_2023_main_00097','doc_ocs_167_2023',paragraphs([97])).
contract_provenance_page('c167_2023_main_00097','doc_ocs_167_2023',pages([10])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00098','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
clause_of('c167_2023_main_00098','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',98,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
contract_source_location('doc_ocs_167_2023',98,pages([10])).
contract_provenance('c167_2023_main_00098','doc_ocs_167_2023',paragraphs([98])).
contract_provenance_page('c167_2023_main_00098','doc_ocs_167_2023',pages([10])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00099','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
clause_of('c167_2023_main_00099','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',99,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
contract_source_location('doc_ocs_167_2023',99,pages([10])).
contract_provenance('c167_2023_main_00099','doc_ocs_167_2023',paragraphs([99])).
contract_provenance_page('c167_2023_main_00099','doc_ocs_167_2023',pages([10])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00100','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
clause_of('c167_2023_main_00100','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',100,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
contract_source_location('doc_ocs_167_2023',100,pages([10])).
contract_provenance('c167_2023_main_00100','doc_ocs_167_2023',paragraphs([100])).
contract_provenance_page('c167_2023_main_00100','doc_ocs_167_2023',pages([10])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00101','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
clause_of('c167_2023_main_00101','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',101,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
contract_source_location('doc_ocs_167_2023',101,pages([10])).
contract_provenance('c167_2023_main_00101','doc_ocs_167_2023',paragraphs([101])).
contract_provenance_page('c167_2023_main_00101','doc_ocs_167_2023',pages([10])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00102','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
clause_of('c167_2023_main_00102','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',102,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
contract_source_location('doc_ocs_167_2023',102,pages([10])).
contract_provenance('c167_2023_main_00102','doc_ocs_167_2023',paragraphs([102])).
contract_provenance_page('c167_2023_main_00102','doc_ocs_167_2023',pages([10])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00103','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa Anticorrupção do Sistema BNDES, assegurando-se de que seus representantes,').
clause_of('c167_2023_main_00103','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',103,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa Anticorrupção do Sistema BNDES, assegurando-se de que seus representantes,').
contract_source_location('doc_ocs_167_2023',103,pages([10])).
contract_provenance('c167_2023_main_00103','doc_ocs_167_2023',paragraphs([103])).
contract_provenance_page('c167_2023_main_00103','doc_ocs_167_2023',pages([10])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00104','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','administradores e todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios neles constantes; e').
clause_of('c167_2023_main_00104','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',104,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','administradores e todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios neles constantes; e').
contract_source_location('doc_ocs_167_2023',104,pages([11])).
contract_provenance('c167_2023_main_00104','doc_ocs_167_2023',paragraphs([104])).
contract_provenance_page('c167_2023_main_00104','doc_ocs_167_2023',pages([11])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00105','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição.').
clause_of('c167_2023_main_00105','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',105,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição.').
contract_source_location('doc_ocs_167_2023',105,pages([11])).
contract_provenance('c167_2023_main_00105','doc_ocs_167_2023',paragraphs([105])).
contract_provenance_page('c167_2023_main_00105','doc_ocs_167_2023',pages([11])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00106','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
clause_of('c167_2023_main_00106','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',106,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
contract_source_location('doc_ocs_167_2023',106,pages([11])).
contract_provenance('c167_2023_main_00106','doc_ocs_167_2023',paragraphs([106])).
contract_provenance_page('c167_2023_main_00106','doc_ocs_167_2023',pages([11])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00107','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
clause_of('c167_2023_main_00107','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',107,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
contract_source_location('doc_ocs_167_2023',107,pages([11])).
contract_provenance('c167_2023_main_00107','doc_ocs_167_2023',paragraphs([107])).
contract_provenance_page('c167_2023_main_00107','doc_ocs_167_2023',pages([11])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00108','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa Anticorrupção do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
clause_of('c167_2023_main_00108','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',108,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa Anticorrupção do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
contract_source_location('doc_ocs_167_2023',108,pages([11])).
contract_provenance('c167_2023_main_00108','doc_ocs_167_2023',paragraphs([108])).
contract_provenance_page('c167_2023_main_00108','doc_ocs_167_2023',pages([11])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00109','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
clause_of('c167_2023_main_00109','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',109,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
contract_source_location('doc_ocs_167_2023',109,pages([11])).
contract_provenance('c167_2023_main_00109','doc_ocs_167_2023',paragraphs([109])).
contract_provenance_page('c167_2023_main_00109','doc_ocs_167_2023',pages([11])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00110','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','Caso o CONTRATADO venha a ter acesso a dados, materiais, documentos e informações de natureza sigilosa, direta ou indiretamente, em decorrência da execução do objeto contratual, deverá manter o sigilo dos mesmos, bem como orientar os profissionais envolvidos a cumprir esta obrigação, respeitando-se as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES.').
clause_of('c167_2023_main_00110','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',110,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','Caso o CONTRATADO venha a ter acesso a dados, materiais, documentos e informações de natureza sigilosa, direta ou indiretamente, em decorrência da execução do objeto contratual, deverá manter o sigilo dos mesmos, bem como orientar os profissionais envolvidos a cumprir esta obrigação, respeitando-se as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES.').
contract_source_location('doc_ocs_167_2023',110,pages([11])).
contract_provenance('c167_2023_main_00110','doc_ocs_167_2023',paragraphs([110])).
contract_provenance_page('c167_2023_main_00110','doc_ocs_167_2023',pages([11])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00111','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','Parágrafo Único Assim que solicitado pelo Gestor do Contrato, o CONTRATADO deverá providenciar a assinatura, por seu representante legal e pelos profissionais que tiverem acesso a informações sigilosas, dos Termos de Confidencialidade a serem disponibilizados pelo BNDES.').
clause_of('c167_2023_main_00111','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',111,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','Parágrafo Único Assim que solicitado pelo Gestor do Contrato, o CONTRATADO deverá providenciar a assinatura, por seu representante legal e pelos profissionais que tiverem acesso a informações sigilosas, dos Termos de Confidencialidade a serem disponibilizados pelo BNDES.').
contract_source_location('doc_ocs_167_2023',111,pages([11])).
contract_provenance('c167_2023_main_00111','doc_ocs_167_2023',paragraphs([111])).
contract_provenance_page('c167_2023_main_00111','doc_ocs_167_2023',pages([11])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00112','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas corretas de segurança sob o aspecto técnico, jurídico e administrativo, e observar que:').
clause_of('c167_2023_main_00112','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',112,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas corretas de segurança sob o aspecto técnico, jurídico e administrativo, e observar que:').
contract_source_location('doc_ocs_167_2023',112,pages([12])).
contract_provenance('c167_2023_main_00112','doc_ocs_167_2023',paragraphs([112])).
contract_provenance_page('c167_2023_main_00112','doc_ocs_167_2023',pages([12])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00113','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','I.Eventual tratamento de dados em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
clause_of('c167_2023_main_00113','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',113,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','I.Eventual tratamento de dados em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
contract_source_location('doc_ocs_167_2023',113,pages([12])).
contract_provenance('c167_2023_main_00113','doc_ocs_167_2023',paragraphs([113])).
contract_provenance_page('c167_2023_main_00113','doc_ocs_167_2023',pages([12])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00114','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida;').
clause_of('c167_2023_main_00114','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',114,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida;').
contract_source_location('doc_ocs_167_2023',114,pages([12])).
contract_provenance('c167_2023_main_00114','doc_ocs_167_2023',paragraphs([114])).
contract_provenance_page('c167_2023_main_00114','doc_ocs_167_2023',pages([12])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00115','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais;').
clause_of('c167_2023_main_00115','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',115,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais;').
contract_source_location('doc_ocs_167_2023',115,pages([12])).
contract_provenance('c167_2023_main_00115','doc_ocs_167_2023',paragraphs([115])).
contract_provenance_page('c167_2023_main_00115','doc_ocs_167_2023',pages([12])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00116','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IV.O CONTRATADO se responsabilizará como “Controlador de dados” no caso do tratamento de dados para o cumprimento de suas obrigações legais ou regulatórias, devendo obedecer aos parâmetros previstos na legislação;').
clause_of('c167_2023_main_00116','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',116,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IV.O CONTRATADO se responsabilizará como “Controlador de dados” no caso do tratamento de dados para o cumprimento de suas obrigações legais ou regulatórias, devendo obedecer aos parâmetros previstos na legislação;').
contract_source_location('doc_ocs_167_2023',116,pages([12])).
contract_provenance('c167_2023_main_00116','doc_ocs_167_2023',paragraphs([116])).
contract_provenance_page('c167_2023_main_00116','doc_ocs_167_2023',pages([12])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00117','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto;').
clause_of('c167_2023_main_00117','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',117,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto;').
contract_source_location('doc_ocs_167_2023',117,pages([12])).
contract_provenance('c167_2023_main_00117','doc_ocs_167_2023',paragraphs([117])).
contract_provenance_page('c167_2023_main_00117','doc_ocs_167_2023',pages([12])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00118','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos;').
clause_of('c167_2023_main_00118','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',118,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos;').
contract_source_location('doc_ocs_167_2023',118,pages([12])).
contract_provenance('c167_2023_main_00118','doc_ocs_167_2023',paragraphs([118])).
contract_provenance_page('c167_2023_main_00118','doc_ocs_167_2023',pages([12])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00119','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação.').
clause_of('c167_2023_main_00119','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',119,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação.').
contract_source_location('doc_ocs_167_2023',119,pages([12])).
contract_provenance('c167_2023_main_00119','doc_ocs_167_2023',paragraphs([119])).
contract_provenance_page('c167_2023_main_00119','doc_ocs_167_2023',pages([12])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00120','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados.').
clause_of('c167_2023_main_00120','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',120,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados.').
contract_source_location('doc_ocs_167_2023',120,pages([12])).
contract_provenance('c167_2023_main_00120','doc_ocs_167_2023',paragraphs([120])).
contract_provenance_page('c167_2023_main_00120','doc_ocs_167_2023',pages([12])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00121','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais;').
clause_of('c167_2023_main_00121','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',121,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais;').
contract_source_location('doc_ocs_167_2023',121,pages([13])).
contract_provenance('c167_2023_main_00121','doc_ocs_167_2023',paragraphs([121])).
contract_provenance_page('c167_2023_main_00121','doc_ocs_167_2023',pages([13])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00122','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais.').
clause_of('c167_2023_main_00122','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',122,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais.').
contract_source_location('doc_ocs_167_2023',122,pages([13])).
contract_provenance('c167_2023_main_00122','doc_ocs_167_2023',paragraphs([122])).
contract_provenance_page('c167_2023_main_00122','doc_ocs_167_2023',pages([13])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00123','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas.').
clause_of('c167_2023_main_00123','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',123,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas.').
contract_source_location('doc_ocs_167_2023',123,pages([13])).
contract_provenance('c167_2023_main_00123','doc_ocs_167_2023',paragraphs([123])).
contract_provenance_page('c167_2023_main_00123','doc_ocs_167_2023',pages([13])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00124','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais.').
clause_of('c167_2023_main_00124','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',124,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais.').
contract_source_location('doc_ocs_167_2023',124,pages([13])).
contract_provenance('c167_2023_main_00124','doc_ocs_167_2023',paragraphs([124])).
contract_provenance_page('c167_2023_main_00124','doc_ocs_167_2023',pages([13])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00125','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIII.Qualquer incidente que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada.').
clause_of('c167_2023_main_00125','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',125,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIII.Qualquer incidente que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada.').
contract_source_location('doc_ocs_167_2023',125,pages([13])).
contract_provenance('c167_2023_main_00125','doc_ocs_167_2023',paragraphs([125])).
contract_provenance_page('c167_2023_main_00125','doc_ocs_167_2023',pages([13])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00126','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
clause_of('c167_2023_main_00126','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',126,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_167_2023',126,pages([13])).
contract_provenance('c167_2023_main_00126','doc_ocs_167_2023',paragraphs([126])).
contract_provenance_page('c167_2023_main_00126','doc_ocs_167_2023',pages([13])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00127','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
clause_of('c167_2023_main_00127','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',127,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
contract_source_location('doc_ocs_167_2023',127,pages([13])).
contract_provenance('c167_2023_main_00127','doc_ocs_167_2023',paragraphs([127])).
contract_provenance_page('c167_2023_main_00127','doc_ocs_167_2023',pages([13])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00128','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Segundo Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste contrato.').
clause_of('c167_2023_main_00128','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',128,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Segundo Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste contrato.').
contract_source_location('doc_ocs_167_2023',128,pages([13])).
contract_provenance('c167_2023_main_00128','doc_ocs_167_2023',paragraphs([128])).
contract_provenance_page('c167_2023_main_00128','doc_ocs_167_2023',pages([13])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00129','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Terceiro A transferência internacional de dados deve se dar em caráter excepcional e na estrita observância da legislação, especialmente, dos artigos 33 a 36 da Lei n° 13.709/2018 e nos normativos do Banco Central do Brasil relativos ao processamento e armazenamento de dados das instituições financeiras, e dependerá de autorização prévia do BNDES ao CONTRATADO.').
clause_of('c167_2023_main_00129','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',129,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Terceiro A transferência internacional de dados deve se dar em caráter excepcional e na estrita observância da legislação, especialmente, dos artigos 33 a 36 da Lei n° 13.709/2018 e nos normativos do Banco Central do Brasil relativos ao processamento e armazenamento de dados das instituições financeiras, e dependerá de autorização prévia do BNDES ao CONTRATADO.').
contract_source_location('doc_ocs_167_2023',129,pages([14])).
contract_provenance('c167_2023_main_00129','doc_ocs_167_2023',paragraphs([129])).
contract_provenance_page('c167_2023_main_00129','doc_ocs_167_2023',pages([14])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00130','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
clause_of('c167_2023_main_00130','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',130,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_167_2023',130,pages([14])).
contract_provenance('c167_2023_main_00130','doc_ocs_167_2023',paragraphs([130])).
contract_provenance_page('c167_2023_main_00130','doc_ocs_167_2023',pages([14])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00131','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
clause_of('c167_2023_main_00131','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',131,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
contract_source_location('doc_ocs_167_2023',131,pages([14])).
contract_provenance('c167_2023_main_00131','doc_ocs_167_2023',paragraphs([131])).
contract_provenance_page('c167_2023_main_00131','doc_ocs_167_2023',pages([14])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00132','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei no 13.709/2018 (Lei Geral de Proteção de Dados - LGPD), bem como informar os titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
clause_of('c167_2023_main_00132','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',132,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei no 13.709/2018 (Lei Geral de Proteção de Dados - LGPD), bem como informar os titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
contract_source_location('doc_ocs_167_2023',132,pages([14])).
contract_provenance('c167_2023_main_00132','doc_ocs_167_2023',paragraphs([132])).
contract_provenance_page('c167_2023_main_00132','doc_ocs_167_2023',pages([14])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00133','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
clause_of('c167_2023_main_00133','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',133,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
contract_source_location('doc_ocs_167_2023',133,pages([14])).
contract_provenance('c167_2023_main_00133','doc_ocs_167_2023',paragraphs([133])).
contract_provenance_page('c167_2023_main_00133','doc_ocs_167_2023',pages([14])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00134','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
clause_of('c167_2023_main_00134','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',134,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
contract_source_location('doc_ocs_167_2023',134,pages([14])).
contract_provenance('c167_2023_main_00134','doc_ocs_167_2023',paragraphs([134])).
contract_provenance_page('c167_2023_main_00134','doc_ocs_167_2023',pages([14])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00135','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, Flávia Tacques do Rego Monteiro, que atualmente exerce a função de Gerente da ATI/DESET/GEAT, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c167_2023_main_00135','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',135,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, Flávia Tacques do Rego Monteiro, que atualmente exerce a função de Gerente da ATI/DESET/GEAT, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
contract_source_location('doc_ocs_167_2023',135,pages([14])).
contract_provenance('c167_2023_main_00135','doc_ocs_167_2023',paragraphs([135])).
contract_provenance_page('c167_2023_main_00135','doc_ocs_167_2023',pages([14])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00136','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, quem estiver substituindo na função de gerente;').
clause_of('c167_2023_main_00136','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',136,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, quem estiver substituindo na função de gerente;').
contract_source_location('doc_ocs_167_2023',136,pages([14])).
contract_provenance('c167_2023_main_00136','doc_ocs_167_2023',paragraphs([136])).
contract_provenance_page('c167_2023_main_00136','doc_ocs_167_2023',pages([14])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00137','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
clause_of('c167_2023_main_00137','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',137,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
contract_source_location('doc_ocs_167_2023',137,pages([14])).
contract_provenance('c167_2023_main_00137','doc_ocs_167_2023',paragraphs([137])).
contract_provenance_page('c167_2023_main_00137','doc_ocs_167_2023',pages([14])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00138','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','V. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato;').
clause_of('c167_2023_main_00138','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',138,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','V. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato;').
contract_source_location('doc_ocs_167_2023',138,pages([14])).
contract_provenance('c167_2023_main_00138','doc_ocs_167_2023',paragraphs([138])).
contract_provenance_page('c167_2023_main_00138','doc_ocs_167_2023',pages([14])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00139','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VI. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa Anticorrupção do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
clause_of('c167_2023_main_00139','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',139,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VI. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa Anticorrupção do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
contract_source_location('doc_ocs_167_2023',139,pages([15])).
contract_provenance('c167_2023_main_00139','doc_ocs_167_2023',paragraphs([139])).
contract_provenance_page('c167_2023_main_00139','doc_ocs_167_2023',pages([15])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00140','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VII. colocar à disposição do CONTRATADO todas as informações necessárias ao perfeito fornecimento dos bens objeto deste Contrato; e').
clause_of('c167_2023_main_00140','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',140,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VII. colocar à disposição do CONTRATADO todas as informações necessárias ao perfeito fornecimento dos bens objeto deste Contrato; e').
contract_source_location('doc_ocs_167_2023',140,pages([15])).
contract_provenance('c167_2023_main_00140','doc_ocs_167_2023',paragraphs([140])).
contract_provenance_page('c167_2023_main_00140','doc_ocs_167_2023',pages([15])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00141','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VIII. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato.').
clause_of('c167_2023_main_00141','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',141,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VIII. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato.').
contract_source_location('doc_ocs_167_2023',141,pages([15])).
contract_provenance('c167_2023_main_00141','doc_ocs_167_2023',paragraphs([141])).
contract_provenance_page('c167_2023_main_00141','doc_ocs_167_2023',pages([15])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00142','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE').
clause_of('c167_2023_main_00142','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',142,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE').
contract_source_location('doc_ocs_167_2023',142,pages([15])).
contract_provenance('c167_2023_main_00142','doc_ocs_167_2023',paragraphs([142])).
contract_provenance_page('c167_2023_main_00142','doc_ocs_167_2023',pages([15])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00143','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, trabalho infantil ou trabalho escravo, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
clause_of('c167_2023_main_00143','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',143,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, trabalho infantil ou trabalho escravo, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
contract_source_location('doc_ocs_167_2023',143,pages([15])).
contract_provenance('c167_2023_main_00143','doc_ocs_167_2023',paragraphs([143])).
contract_provenance_page('c167_2023_main_00143','doc_ocs_167_2023',pages([15])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00144','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
clause_of('c167_2023_main_00144','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',144,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
contract_source_location('doc_ocs_167_2023',144,pages([15])).
contract_provenance('c167_2023_main_00144','doc_ocs_167_2023',paragraphs([144])).
contract_provenance_page('c167_2023_main_00144','doc_ocs_167_2023',pages([15])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00145','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
clause_of('c167_2023_main_00145','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',145,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
contract_source_location('doc_ocs_167_2023',145,pages([15])).
contract_provenance('c167_2023_main_00145','doc_ocs_167_2023',paragraphs([145])).
contract_provenance_page('c167_2023_main_00145','doc_ocs_167_2023',pages([15])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00146','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
clause_of('c167_2023_main_00146','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',146,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
contract_source_location('doc_ocs_167_2023',146,pages([15])).
contract_provenance('c167_2023_main_00146','doc_ocs_167_2023',paragraphs([146])).
contract_provenance_page('c167_2023_main_00146','doc_ocs_167_2023',pages([15])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00147','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
clause_of('c167_2023_main_00147','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',147,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
contract_source_location('doc_ocs_167_2023',147,pages([16])).
contract_provenance('c167_2023_main_00147','doc_ocs_167_2023',paragraphs([147])).
contract_provenance_page('c167_2023_main_00147','doc_ocs_167_2023',pages([16])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00148','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
clause_of('c167_2023_main_00148','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',148,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
contract_source_location('doc_ocs_167_2023',148,pages([16])).
contract_provenance('c167_2023_main_00148','doc_ocs_167_2023',paragraphs([148])).
contract_provenance_page('c167_2023_main_00148','doc_ocs_167_2023',pages([16])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00149','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
clause_of('c167_2023_main_00149','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',149,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
contract_source_location('doc_ocs_167_2023',149,pages([16])).
contract_provenance('c167_2023_main_00149','doc_ocs_167_2023',paragraphs([149])).
contract_provenance_page('c167_2023_main_00149','doc_ocs_167_2023',pages([16])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00150','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
clause_of('c167_2023_main_00150','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',150,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
contract_source_location('doc_ocs_167_2023',150,pages([16])).
contract_provenance('c167_2023_main_00150','doc_ocs_167_2023',paragraphs([150])).
contract_provenance_page('c167_2023_main_00150','doc_ocs_167_2023',pages([16])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00151','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
clause_of('c167_2023_main_00151','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',151,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
contract_source_location('doc_ocs_167_2023',151,pages([16])).
contract_provenance('c167_2023_main_00151','doc_ocs_167_2023',paragraphs([151])).
contract_provenance_page('c167_2023_main_00151','doc_ocs_167_2023',pages([16])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00152','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
clause_of('c167_2023_main_00152','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',152,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
contract_source_location('doc_ocs_167_2023',152,pages([16])).
contract_provenance('c167_2023_main_00152','doc_ocs_167_2023',paragraphs([152])).
contract_provenance_page('c167_2023_main_00152','doc_ocs_167_2023',pages([16])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00153','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','I. advertência;').
clause_of('c167_2023_main_00153','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',153,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','I. advertência;').
contract_source_location('doc_ocs_167_2023',153,pages([16])).
contract_provenance('c167_2023_main_00153','doc_ocs_167_2023',paragraphs([153])).
contract_provenance_page('c167_2023_main_00153','doc_ocs_167_2023',pages([16])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00154','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','II. multa, de acordo com o Anexo I (Termo de Referência); e').
clause_of('c167_2023_main_00154','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',154,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','II. multa, de acordo com o Anexo I (Termo de Referência); e').
contract_source_location('doc_ocs_167_2023',154,pages([16])).
contract_provenance('c167_2023_main_00154','doc_ocs_167_2023',paragraphs([154])).
contract_provenance_page('c167_2023_main_00154','doc_ocs_167_2023',pages([16])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00155','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
clause_of('c167_2023_main_00155','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',155,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
contract_source_location('doc_ocs_167_2023',155,pages([16])).
contract_provenance('c167_2023_main_00155','doc_ocs_167_2023',paragraphs([155])).
contract_provenance_page('c167_2023_main_00155','doc_ocs_167_2023',pages([16])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00156','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos das Empresas Integrantes do SISTEMA BNDES.').
clause_of('c167_2023_main_00156','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',156,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos das Empresas Integrantes do SISTEMA BNDES.').
contract_source_location('doc_ocs_167_2023',156,pages([16])).
contract_provenance('c167_2023_main_00156','doc_ocs_167_2023',paragraphs([156])).
contract_provenance_page('c167_2023_main_00156','doc_ocs_167_2023',pages([16])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00157','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c167_2023_main_00157','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',157,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_167_2023',157,pages([16])).
contract_provenance('c167_2023_main_00157','doc_ocs_167_2023',paragraphs([157])).
contract_provenance_page('c167_2023_main_00157','doc_ocs_167_2023',pages([16])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00158','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
clause_of('c167_2023_main_00158','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',158,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
contract_source_location('doc_ocs_167_2023',158,pages([16])).
contract_provenance('c167_2023_main_00158','doc_ocs_167_2023',paragraphs([158])).
contract_provenance_page('c167_2023_main_00158','doc_ocs_167_2023',pages([16])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00159','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
clause_of('c167_2023_main_00159','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',159,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
contract_source_location('doc_ocs_167_2023',159,pages([16])).
contract_provenance('c167_2023_main_00159','doc_ocs_167_2023',paragraphs([159])).
contract_provenance_page('c167_2023_main_00159','doc_ocs_167_2023',pages([16])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00160','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
clause_of('c167_2023_main_00160','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',160,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
contract_source_location('doc_ocs_167_2023',160,pages([17])).
contract_provenance('c167_2023_main_00160','doc_ocs_167_2023',paragraphs([160])).
contract_provenance_page('c167_2023_main_00160','doc_ocs_167_2023',pages([17])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00161','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013.').
clause_of('c167_2023_main_00161','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',161,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013.').
contract_source_location('doc_ocs_167_2023',161,pages([17])).
contract_provenance('c167_2023_main_00161','doc_ocs_167_2023',paragraphs([161])).
contract_provenance_page('c167_2023_main_00161','doc_ocs_167_2023',pages([17])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00162','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
clause_of('c167_2023_main_00162','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',162,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
contract_source_location('doc_ocs_167_2023',162,pages([17])).
contract_provenance('c167_2023_main_00162','doc_ocs_167_2023',paragraphs([162])).
contract_provenance_page('c167_2023_main_00162','doc_ocs_167_2023',pages([17])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00163','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
clause_of('c167_2023_main_00163','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',163,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
contract_source_location('doc_ocs_167_2023',163,pages([17])).
contract_provenance('c167_2023_main_00163','doc_ocs_167_2023',paragraphs([163])).
contract_provenance_page('c167_2023_main_00163','doc_ocs_167_2023',pages([17])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00164','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
clause_of('c167_2023_main_00164','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',164,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
contract_source_location('doc_ocs_167_2023',164,pages([17])).
contract_provenance('c167_2023_main_00164','doc_ocs_167_2023',paragraphs([164])).
contract_provenance_page('c167_2023_main_00164','doc_ocs_167_2023',pages([17])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00165','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
clause_of('c167_2023_main_00165','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',165,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
contract_source_location('doc_ocs_167_2023',165,pages([17])).
contract_provenance('c167_2023_main_00165','doc_ocs_167_2023',paragraphs([165])).
contract_provenance_page('c167_2023_main_00165','doc_ocs_167_2023',pages([17])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00166','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
clause_of('c167_2023_main_00166','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',166,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
contract_source_location('doc_ocs_167_2023',166,pages([17])).
contract_provenance('c167_2023_main_00166','doc_ocs_167_2023',paragraphs([166])).
contract_provenance_page('c167_2023_main_00166','doc_ocs_167_2023',pages([17])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00167','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
clause_of('c167_2023_main_00167','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',167,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
contract_source_location('doc_ocs_167_2023',167,pages([17])).
contract_provenance('c167_2023_main_00167','doc_ocs_167_2023',paragraphs([167])).
contract_provenance_page('c167_2023_main_00167','doc_ocs_167_2023',pages([17])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00168','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
clause_of('c167_2023_main_00168','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',168,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
contract_source_location('doc_ocs_167_2023',168,pages([17])).
contract_provenance('c167_2023_main_00168','doc_ocs_167_2023',paragraphs([168])).
contract_provenance_page('c167_2023_main_00168','doc_ocs_167_2023',pages([17])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00169','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
clause_of('c167_2023_main_00169','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',169,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
contract_source_location('doc_ocs_167_2023',169,pages([17])).
contract_provenance('c167_2023_main_00169','doc_ocs_167_2023',paragraphs([169])).
contract_provenance_page('c167_2023_main_00169','doc_ocs_167_2023',pages([17])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00170','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
clause_of('c167_2023_main_00170','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',170,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
contract_source_location('doc_ocs_167_2023',170,pages([17])).
contract_provenance('c167_2023_main_00170','doc_ocs_167_2023',paragraphs([170])).
contract_provenance_page('c167_2023_main_00170','doc_ocs_167_2023',pages([17])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00171','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
clause_of('c167_2023_main_00171','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',171,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
contract_source_location('doc_ocs_167_2023',171,pages([17])).
contract_provenance('c167_2023_main_00171','doc_ocs_167_2023',paragraphs([171])).
contract_provenance_page('c167_2023_main_00171','doc_ocs_167_2023',pages([17])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00172','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
clause_of('c167_2023_main_00172','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',172,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
contract_source_location('doc_ocs_167_2023',172,pages([18])).
contract_provenance('c167_2023_main_00172','doc_ocs_167_2023',paragraphs([172])).
contract_provenance_page('c167_2023_main_00172','doc_ocs_167_2023',pages([18])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00173','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
clause_of('c167_2023_main_00173','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',173,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
contract_source_location('doc_ocs_167_2023',173,pages([18])).
contract_provenance('c167_2023_main_00173','doc_ocs_167_2023',paragraphs([173])).
contract_provenance_page('c167_2023_main_00173','doc_ocs_167_2023',pages([18])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00174','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','I. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
clause_of('c167_2023_main_00174','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',174,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','I. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
contract_source_location('doc_ocs_167_2023',174,pages([18])).
contract_provenance('c167_2023_main_00174','doc_ocs_167_2023',paragraphs([174])).
contract_provenance_page('c167_2023_main_00174','doc_ocs_167_2023',pages([18])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00175','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
clause_of('c167_2023_main_00175','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',175,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
contract_source_location('doc_ocs_167_2023',175,pages([18])).
contract_provenance('c167_2023_main_00175','doc_ocs_167_2023',paragraphs([175])).
contract_provenance_page('c167_2023_main_00175','doc_ocs_167_2023',pages([18])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00176','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','II. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
clause_of('c167_2023_main_00176','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',176,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','II. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
contract_source_location('doc_ocs_167_2023',176,pages([18])).
contract_provenance('c167_2023_main_00176','doc_ocs_167_2023',paragraphs([176])).
contract_provenance_page('c167_2023_main_00176','doc_ocs_167_2023',pages([18])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00177','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','III. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
clause_of('c167_2023_main_00177','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',177,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','III. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
contract_source_location('doc_ocs_167_2023',177,pages([18])).
contract_provenance('c167_2023_main_00177','doc_ocs_167_2023',paragraphs([177])).
contract_provenance_page('c167_2023_main_00177','doc_ocs_167_2023',pages([18])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00178','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','IV. quando for decretada a falência do CONTRATADO;').
clause_of('c167_2023_main_00178','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',178,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','IV. quando for decretada a falência do CONTRATADO;').
contract_source_location('doc_ocs_167_2023',178,pages([18])).
contract_provenance('c167_2023_main_00178','doc_ocs_167_2023',paragraphs([178])).
contract_provenance_page('c167_2023_main_00178','doc_ocs_167_2023',pages([18])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00179','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','V. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
clause_of('c167_2023_main_00179','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',179,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','V. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
contract_source_location('doc_ocs_167_2023',179,pages([18])).
contract_provenance('c167_2023_main_00179','doc_ocs_167_2023',paragraphs([179])).
contract_provenance_page('c167_2023_main_00179','doc_ocs_167_2023',pages([18])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00180','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VI. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
clause_of('c167_2023_main_00180','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',180,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VI. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
contract_source_location('doc_ocs_167_2023',180,pages([18])).
contract_provenance('c167_2023_main_00180','doc_ocs_167_2023',paragraphs([180])).
contract_provenance_page('c167_2023_main_00180','doc_ocs_167_2023',pages([18])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00181','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
clause_of('c167_2023_main_00181','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',181,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
contract_source_location('doc_ocs_167_2023',181,pages([18])).
contract_provenance('c167_2023_main_00181','doc_ocs_167_2023',paragraphs([181])).
contract_provenance_page('c167_2023_main_00181','doc_ocs_167_2023',pages([18])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00182','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VIII. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
clause_of('c167_2023_main_00182','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',182,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VIII. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
contract_source_location('doc_ocs_167_2023',182,pages([18])).
contract_provenance('c167_2023_main_00182','doc_ocs_167_2023',paragraphs([182])).
contract_provenance_page('c167_2023_main_00182','doc_ocs_167_2023',pages([18])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00183','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','IX. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
clause_of('c167_2023_main_00183','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',183,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','IX. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
contract_source_location('doc_ocs_167_2023',183,pages([18])).
contract_provenance('c167_2023_main_00183','doc_ocs_167_2023',paragraphs([183])).
contract_provenance_page('c167_2023_main_00183','doc_ocs_167_2023',pages([18])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00184','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','X. em razão da dissolução do CONTRATADO;').
clause_of('c167_2023_main_00184','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',184,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','X. em razão da dissolução do CONTRATADO;').
contract_source_location('doc_ocs_167_2023',184,pages([18])).
contract_provenance('c167_2023_main_00184','doc_ocs_167_2023',paragraphs([184])).
contract_provenance_page('c167_2023_main_00184','doc_ocs_167_2023',pages([18])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00185','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','XI. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
clause_of('c167_2023_main_00185','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',185,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','XI. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
contract_source_location('doc_ocs_167_2023',185,pages([18])).
contract_provenance('c167_2023_main_00185','doc_ocs_167_2023',paragraphs([185])).
contract_provenance_page('c167_2023_main_00185','doc_ocs_167_2023',pages([18])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00186','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
clause_of('c167_2023_main_00186','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',186,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
contract_source_location('doc_ocs_167_2023',186,pages([19])).
contract_provenance('c167_2023_main_00186','doc_ocs_167_2023',paragraphs([186])).
contract_provenance_page('c167_2023_main_00186','doc_ocs_167_2023',pages([19])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00187','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
clause_of('c167_2023_main_00187','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',187,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
contract_source_location('doc_ocs_167_2023',187,pages([19])).
contract_provenance('c167_2023_main_00187','doc_ocs_167_2023',paragraphs([187])).
contract_provenance_page('c167_2023_main_00187','doc_ocs_167_2023',pages([19])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00188','CLÁUSULA VIGÉSIMA PRIMEIRA - DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
clause_of('c167_2023_main_00188','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',188,'CLÁUSULA VIGÉSIMA PRIMEIRA - DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
contract_source_location('doc_ocs_167_2023',188,pages([19])).
contract_provenance('c167_2023_main_00188','doc_ocs_167_2023',paragraphs([188])).
contract_provenance_page('c167_2023_main_00188','doc_ocs_167_2023',pages([19])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00189','CLÁUSULA VIGÉSIMA PRIMEIRA - DISPOSIÇÕES FINAIS','Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência do Pregão Eletrônico nº 004/2023 - BNDES Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V – Termo de Confidencialidade para Profissionais').
clause_of('c167_2023_main_00189','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',189,'CLÁUSULA VIGÉSIMA PRIMEIRA - DISPOSIÇÕES FINAIS','Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência do Pregão Eletrônico nº 004/2023 - BNDES Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V – Termo de Confidencialidade para Profissionais').
contract_source_location('doc_ocs_167_2023',189,pages([19])).
contract_provenance('c167_2023_main_00189','doc_ocs_167_2023',paragraphs([189])).
contract_provenance_page('c167_2023_main_00189','doc_ocs_167_2023',pages([19])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00190','CLÁUSULA VIGÉSIMA PRIMEIRA - DISPOSIÇÕES FINAIS','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
clause_of('c167_2023_main_00190','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',190,'CLÁUSULA VIGÉSIMA PRIMEIRA - DISPOSIÇÕES FINAIS','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
contract_source_location('doc_ocs_167_2023',190,pages([19])).
contract_provenance('c167_2023_main_00190','doc_ocs_167_2023',paragraphs([190])).
contract_provenance_page('c167_2023_main_00190','doc_ocs_167_2023',pages([19])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00191','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
clause_of('c167_2023_main_00191','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',191,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
contract_source_location('doc_ocs_167_2023',191,pages([19])).
contract_provenance('c167_2023_main_00191','doc_ocs_167_2023',paragraphs([191])).
contract_provenance_page('c167_2023_main_00191','doc_ocs_167_2023',pages([19])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00192','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento.').
clause_of('c167_2023_main_00192','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',192,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento.').
contract_source_location('doc_ocs_167_2023',192,pages([19])).
contract_provenance('c167_2023_main_00192','doc_ocs_167_2023',paragraphs([192])).
contract_provenance_page('c167_2023_main_00192','doc_ocs_167_2023',pages([19])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00193','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As folhas deste contrato foram conferidas por Márcio Oliveira da Rocha, advogado do BNDES, por autorização do representante legal que o assina.').
clause_of('c167_2023_main_00193','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',193,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As folhas deste contrato foram conferidas por Márcio Oliveira da Rocha, advogado do BNDES, por autorização do representante legal que o assina.').
contract_source_location('doc_ocs_167_2023',193,pages([19])).
contract_provenance('c167_2023_main_00193','doc_ocs_167_2023',paragraphs([193])).
contract_provenance_page('c167_2023_main_00193','doc_ocs_167_2023',pages([19])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00194','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','_____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
clause_of('c167_2023_main_00194','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',194,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','_____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
contract_source_location('doc_ocs_167_2023',194,pages([19])).
contract_provenance('c167_2023_main_00194','doc_ocs_167_2023',paragraphs([194])).
contract_provenance_page('c167_2023_main_00194','doc_ocs_167_2023',pages([19])).
contract_clause('contrato_ocs_167_2023','c167_2023_main_00195','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','_____________________________________________________________________ TYCO SERVIÇOS DE COMÉRCIO DE INFORMÁTICA LTDA').
clause_of('c167_2023_main_00195','contrato_ocs_167_2023').
contract_source_unit('doc_ocs_167_2023',195,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','_____________________________________________________________________ TYCO SERVIÇOS DE COMÉRCIO DE INFORMÁTICA LTDA').
contract_source_location('doc_ocs_167_2023',195,pages([19])).
contract_provenance('c167_2023_main_00195','doc_ocs_167_2023',paragraphs([195])).
contract_provenance_page('c167_2023_main_00195','doc_ocs_167_2023',pages([19])).
contract_clause('contrato_ocs_167_2023','c167_2023_et_00001','Preambulo','Testemunhas:').
clause_of('c167_2023_et_00001','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',1,'Testemunhas:').
et_source_item('et_ocs_167_2023',1,'pagina_20').
et_source_location('et_ocs_167_2023',1,pages([20])).
et_specification('et_ocs_167_2023',1,'notebook_supply_and_warranty','documented_item','Testemunhas:').
et_provenance('c167_2023_et_00001','et_ocs_167_2023',paragraphs([1])).
et_provenance_page('c167_2023_et_00001','et_ocs_167_2023',pages([20])).
et_clause_scope('c167_2023_et_00001','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00002','Preambulo','_______________________________ ___________________________________ ANEXO I - Termo de Referência do Pregão Eletrônico nº 004/2023 - BNDES').
clause_of('c167_2023_et_00002','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',2,'_______________________________ ___________________________________ ANEXO I - Termo de Referência do Pregão Eletrônico nº 004/2023 - BNDES').
et_source_item('et_ocs_167_2023',2,'pagina_20').
et_source_location('et_ocs_167_2023',2,pages([20])).
et_specification('et_ocs_167_2023',2,'notebook_supply_and_warranty','documented_item','_______________________________ ___________________________________ ANEXO I - Termo de Referência do Pregão Eletrônico nº 004/2023 - BNDES').
et_provenance('c167_2023_et_00002','et_ocs_167_2023',paragraphs([2])).
et_provenance_page('c167_2023_et_00002','et_ocs_167_2023',pages([20])).
et_clause_scope('c167_2023_et_00002','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00003','ET 1','1. OBJETO A presente licitação tem por objeto a aquisição de 663 (seiscentos e sessenta e três) computadores portáteis (notebooks), conforme as especificações deste Edital e de seus Anexos, observados os seguintes ITENS: Quantidade para Itens Descrição contratação Computadores portáteis Item I 498 (Notebook) Computadores portáteis Item II (Notebook) – exclusivo 165 ME/EPP').
clause_of('c167_2023_et_00003','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',3,'1. OBJETO A presente licitação tem por objeto a aquisição de 663 (seiscentos e sessenta e três) computadores portáteis (notebooks), conforme as especificações deste Edital e de seus Anexos, observados os seguintes ITENS: Quantidade para Itens Descrição contratação Computadores portáteis Item I 498 (Notebook) Computadores portáteis Item II (Notebook) – exclusivo 165 ME/EPP').
et_source_item('et_ocs_167_2023',3,'1').
et_source_location('et_ocs_167_2023',3,pages([20])).
et_specification('et_ocs_167_2023',3,'notebook_supply_and_warranty','documented_item','1. OBJETO A presente licitação tem por objeto a aquisição de 663 (seiscentos e sessenta e três) computadores portáteis (notebooks), conforme as especificações deste Edital e de seus Anexos, observados os seguintes ITENS: Quantidade para Itens Descrição contratação Computadores portáteis Item I 498 (Notebook) Computadores portáteis Item II (Notebook) – exclusivo 165 ME/EPP').
et_provenance('c167_2023_et_00003','et_ocs_167_2023',paragraphs([3])).
et_provenance_page('c167_2023_et_00003','et_ocs_167_2023',pages([20])).
et_clause_scope('c167_2023_et_00003','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00004','ET 2','2. DO BENEFÍCIO ÀS MICROEMPRESAS E EMPRESAS DE PEQUENO PORTE: Em cumprimento ao art. 48, III, da Lei Complementar nº 123/2006, será reservado a participação exclusiva de microempresas, empresas de pequeno porte e equiparados (ME/EPP), cota de 25% do quantitativo total do objeto desta contratação (Item II). Na hipótese de não haver vencedor na cota reservada para o item II, esta poderá ser adjudicada ao vencedor da cota principal, item I, ou, diante de sua recusa, às licitantes remanescentes, desde que pratiquem o preço do primeiro colocado da cota principal. A empresa que apresentar propostas para ambas as cotas, deverá ofertar o mesmo produto/marca/modelo para o referido item.').
clause_of('c167_2023_et_00004','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',4,'2. DO BENEFÍCIO ÀS MICROEMPRESAS E EMPRESAS DE PEQUENO PORTE: Em cumprimento ao art. 48, III, da Lei Complementar nº 123/2006, será reservado a participação exclusiva de microempresas, empresas de pequeno porte e equiparados (ME/EPP), cota de 25% do quantitativo total do objeto desta contratação (Item II). Na hipótese de não haver vencedor na cota reservada para o item II, esta poderá ser adjudicada ao vencedor da cota principal, item I, ou, diante de sua recusa, às licitantes remanescentes, desde que pratiquem o preço do primeiro colocado da cota principal. A empresa que apresentar propostas para ambas as cotas, deverá ofertar o mesmo produto/marca/modelo para o referido item.').
et_source_item('et_ocs_167_2023',4,'2').
et_source_location('et_ocs_167_2023',4,pages([20])).
et_specification('et_ocs_167_2023',4,'notebook_supply_and_warranty','documented_item','2. DO BENEFÍCIO ÀS MICROEMPRESAS E EMPRESAS DE PEQUENO PORTE: Em cumprimento ao art. 48, III, da Lei Complementar nº 123/2006, será reservado a participação exclusiva de microempresas, empresas de pequeno porte e equiparados (ME/EPP), cota de 25% do quantitativo total do objeto desta contratação (Item II). Na hipótese de não haver vencedor na cota reservada para o item II, esta poderá ser adjudicada ao vencedor da cota principal, item I, ou, diante de sua recusa, às licitantes remanescentes, desde que pratiquem o preço do primeiro colocado da cota principal. A empresa que apresentar propostas para ambas as cotas, deverá ofertar o mesmo produto/marca/modelo para o referido item.').
et_provenance('c167_2023_et_00004','et_ocs_167_2023',paragraphs([4])).
et_provenance_page('c167_2023_et_00004','et_ocs_167_2023',pages([20])).
et_clause_scope('c167_2023_et_00004','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00005','ET 3','3. CONDIÇÕES GERAIS TODOS OS EQUIPAMENTOS E COMPONENTES A SEREM FORNECIDOS DEVERÃO SER NOVOS E SEM USO, SEM REFORMA OU RECONDICIONADOS, DEVENDO ESTAR ACONDICIONADOS EM SUAS EMBALAGENS ORIGINAIS DE FÁBRICA, ACOMPANHADOS DOS MANUAIS DE INSTALAÇÃO EM PORTUGUÊS DO BRASIL OU EM INGLÊS, PODENDO VIR IMPRESSOS, EM MÍDIA DIGITAL, OU DISPONIBILIZADOS PARA DOWNLOAD NO SITE OFICIAL DO FABRICANTE. DEVERÃO SER FORNECIDOS, EM CONJUNTO COM CADA EQUIPAMENTO OFERTADO, TODOS OS ACESSÓRIOS, SOFTWARE, LICENÇAS DE USO E OPCIONAIS NECESSÁRIOS PARA ATENDIMENTO ÀS CARACTERÍSTICAS DEFINIDAS NO ESCOPO DESTAS ESPECIFICAÇÕES TÉCNICAS. TODAS AS LICENÇAS DE SOFTWARE NECESSÁRIAS PARA O COMPLETO ATENDIMENTO DAS ESPECIFICAÇÕES TÉCNICAS DOS EQUIPAMENTOS DEVERÃO SER DE USO PERPÉTUO SEMPRE QUE O FABRICANTE DO SOFTWARE COMERCIALIZAR NESTA MODALIDADE, OU SEJA, AS LICENÇAS DEVERÃO SE').
clause_of('c167_2023_et_00005','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',5,'3. CONDIÇÕES GERAIS TODOS OS EQUIPAMENTOS E COMPONENTES A SEREM FORNECIDOS DEVERÃO SER NOVOS E SEM USO, SEM REFORMA OU RECONDICIONADOS, DEVENDO ESTAR ACONDICIONADOS EM SUAS EMBALAGENS ORIGINAIS DE FÁBRICA, ACOMPANHADOS DOS MANUAIS DE INSTALAÇÃO EM PORTUGUÊS DO BRASIL OU EM INGLÊS, PODENDO VIR IMPRESSOS, EM MÍDIA DIGITAL, OU DISPONIBILIZADOS PARA DOWNLOAD NO SITE OFICIAL DO FABRICANTE. DEVERÃO SER FORNECIDOS, EM CONJUNTO COM CADA EQUIPAMENTO OFERTADO, TODOS OS ACESSÓRIOS, SOFTWARE, LICENÇAS DE USO E OPCIONAIS NECESSÁRIOS PARA ATENDIMENTO ÀS CARACTERÍSTICAS DEFINIDAS NO ESCOPO DESTAS ESPECIFICAÇÕES TÉCNICAS. TODAS AS LICENÇAS DE SOFTWARE NECESSÁRIAS PARA O COMPLETO ATENDIMENTO DAS ESPECIFICAÇÕES TÉCNICAS DOS EQUIPAMENTOS DEVERÃO SER DE USO PERPÉTUO SEMPRE QUE O FABRICANTE DO SOFTWARE COMERCIALIZAR NESTA MODALIDADE, OU SEJA, AS LICENÇAS DEVERÃO SE').
et_source_item('et_ocs_167_2023',5,'3').
et_source_location('et_ocs_167_2023',5,pages([20])).
et_specification('et_ocs_167_2023',5,'notebook_supply_and_warranty','documented_item','3. CONDIÇÕES GERAIS TODOS OS EQUIPAMENTOS E COMPONENTES A SEREM FORNECIDOS DEVERÃO SER NOVOS E SEM USO, SEM REFORMA OU RECONDICIONADOS, DEVENDO ESTAR ACONDICIONADOS EM SUAS EMBALAGENS ORIGINAIS DE FÁBRICA, ACOMPANHADOS DOS MANUAIS DE INSTALAÇÃO EM PORTUGUÊS DO BRASIL OU EM INGLÊS, PODENDO VIR IMPRESSOS, EM MÍDIA DIGITAL, OU DISPONIBILIZADOS PARA DOWNLOAD NO SITE OFICIAL DO FABRICANTE. DEVERÃO SER FORNECIDOS, EM CONJUNTO COM CADA EQUIPAMENTO OFERTADO, TODOS OS ACESSÓRIOS, SOFTWARE, LICENÇAS DE USO E OPCIONAIS NECESSÁRIOS PARA ATENDIMENTO ÀS CARACTERÍSTICAS DEFINIDAS NO ESCOPO DESTAS ESPECIFICAÇÕES TÉCNICAS. TODAS AS LICENÇAS DE SOFTWARE NECESSÁRIAS PARA O COMPLETO ATENDIMENTO DAS ESPECIFICAÇÕES TÉCNICAS DOS EQUIPAMENTOS DEVERÃO SER DE USO PERPÉTUO SEMPRE QUE O FABRICANTE DO SOFTWARE COMERCIALIZAR NESTA MODALIDADE, OU SEJA, AS LICENÇAS DEVERÃO SE').
et_provenance('c167_2023_et_00005','et_ocs_167_2023',paragraphs([5])).
et_provenance_page('c167_2023_et_00005','et_ocs_167_2023',pages([20])).
et_clause_scope('c167_2023_et_00005','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00006','ET 3','MANTER VÁLIDAS E GARANTIR A OPERAÇÃO DOS EQUIPAMENTOS MESMO APÓS O PERÍODO DE GARANTIA.').
clause_of('c167_2023_et_00006','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',6,'MANTER VÁLIDAS E GARANTIR A OPERAÇÃO DOS EQUIPAMENTOS MESMO APÓS O PERÍODO DE GARANTIA.').
et_source_item('et_ocs_167_2023',6,'pagina_21').
et_source_location('et_ocs_167_2023',6,pages([21])).
et_specification('et_ocs_167_2023',6,'notebook_supply_and_warranty','documented_item','MANTER VÁLIDAS E GARANTIR A OPERAÇÃO DOS EQUIPAMENTOS MESMO APÓS O PERÍODO DE GARANTIA.').
et_provenance('c167_2023_et_00006','et_ocs_167_2023',paragraphs([6])).
et_provenance_page('c167_2023_et_00006','et_ocs_167_2023',pages([21])).
et_clause_scope('c167_2023_et_00006','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00007','ET 3','AS CARACTERÍSTICAS TÉCNICAS DESCRITAS PARA TODOS OS EQUIPAMENTOS, DISPOSITIVOS, MATERIAIS E SOFTWARES SOLICITADOS NESTE DOCUMENTO SÃO AS MÍNIMAS QUE DEVEM SER ATENDIDAS PELAS LICITANTES. ASSIM SENDO, PODEM SER OFERECIDOS QUAISQUER OUTROS DE DESEMPENHO EQUIVALENTES OU SUPERIORES, DESDE QUE COMPATÍVEIS COM OS REQUISITOS DESTAS ESPECIFICAÇÕES TÉCNICAS.').
clause_of('c167_2023_et_00007','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',7,'AS CARACTERÍSTICAS TÉCNICAS DESCRITAS PARA TODOS OS EQUIPAMENTOS, DISPOSITIVOS, MATERIAIS E SOFTWARES SOLICITADOS NESTE DOCUMENTO SÃO AS MÍNIMAS QUE DEVEM SER ATENDIDAS PELAS LICITANTES. ASSIM SENDO, PODEM SER OFERECIDOS QUAISQUER OUTROS DE DESEMPENHO EQUIVALENTES OU SUPERIORES, DESDE QUE COMPATÍVEIS COM OS REQUISITOS DESTAS ESPECIFICAÇÕES TÉCNICAS.').
et_source_item('et_ocs_167_2023',7,'pagina_21').
et_source_location('et_ocs_167_2023',7,pages([21])).
et_specification('et_ocs_167_2023',7,'notebook_supply_and_warranty','documented_item','AS CARACTERÍSTICAS TÉCNICAS DESCRITAS PARA TODOS OS EQUIPAMENTOS, DISPOSITIVOS, MATERIAIS E SOFTWARES SOLICITADOS NESTE DOCUMENTO SÃO AS MÍNIMAS QUE DEVEM SER ATENDIDAS PELAS LICITANTES. ASSIM SENDO, PODEM SER OFERECIDOS QUAISQUER OUTROS DE DESEMPENHO EQUIVALENTES OU SUPERIORES, DESDE QUE COMPATÍVEIS COM OS REQUISITOS DESTAS ESPECIFICAÇÕES TÉCNICAS.').
et_provenance('c167_2023_et_00007','et_ocs_167_2023',paragraphs([7])).
et_provenance_page('c167_2023_et_00007','et_ocs_167_2023',pages([21])).
et_clause_scope('c167_2023_et_00007','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00008','ET 3','NO CASO DE ENTREGA NA FORMA DE LOTES OU EM MOMENTOS TEMPORAIS DISTINTOS, TODOS OS EQUIPAMENTOS ENTREGUES DEVERÃO SER DA MESMA PALETA DE COR ADOTADA DO PRIMEIRO LOTE DE EQUIPAMENTOS ACEITOS E HOMOLOGADOS PELA COMISSÃO DE RECEBIMENTO DO BNDES;').
clause_of('c167_2023_et_00008','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',8,'NO CASO DE ENTREGA NA FORMA DE LOTES OU EM MOMENTOS TEMPORAIS DISTINTOS, TODOS OS EQUIPAMENTOS ENTREGUES DEVERÃO SER DA MESMA PALETA DE COR ADOTADA DO PRIMEIRO LOTE DE EQUIPAMENTOS ACEITOS E HOMOLOGADOS PELA COMISSÃO DE RECEBIMENTO DO BNDES;').
et_source_item('et_ocs_167_2023',8,'pagina_21').
et_source_location('et_ocs_167_2023',8,pages([21])).
et_specification('et_ocs_167_2023',8,'notebook_supply_and_warranty','documented_item','NO CASO DE ENTREGA NA FORMA DE LOTES OU EM MOMENTOS TEMPORAIS DISTINTOS, TODOS OS EQUIPAMENTOS ENTREGUES DEVERÃO SER DA MESMA PALETA DE COR ADOTADA DO PRIMEIRO LOTE DE EQUIPAMENTOS ACEITOS E HOMOLOGADOS PELA COMISSÃO DE RECEBIMENTO DO BNDES;').
et_provenance('c167_2023_et_00008','et_ocs_167_2023',paragraphs([8])).
et_provenance_page('c167_2023_et_00008','et_ocs_167_2023',pages([21])).
et_clause_scope('c167_2023_et_00008','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00009','ET 3','O EQUIPAMENTO DEVE PERTENCER, COMPROVADAMENTE, À LINHA DESTINADA AO MERCADO CORPORATIVO, NÃO SENDO ACEITOS EQUIPAMENTOS DESTINADOS AO USO DOMÉSTICO;').
clause_of('c167_2023_et_00009','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',9,'O EQUIPAMENTO DEVE PERTENCER, COMPROVADAMENTE, À LINHA DESTINADA AO MERCADO CORPORATIVO, NÃO SENDO ACEITOS EQUIPAMENTOS DESTINADOS AO USO DOMÉSTICO;').
et_source_item('et_ocs_167_2023',9,'pagina_21').
et_source_location('et_ocs_167_2023',9,pages([21])).
et_specification('et_ocs_167_2023',9,'notebook_supply_and_warranty','documented_item','O EQUIPAMENTO DEVE PERTENCER, COMPROVADAMENTE, À LINHA DESTINADA AO MERCADO CORPORATIVO, NÃO SENDO ACEITOS EQUIPAMENTOS DESTINADOS AO USO DOMÉSTICO;').
et_provenance('c167_2023_et_00009','et_ocs_167_2023',paragraphs([9])).
et_provenance_page('c167_2023_et_00009','et_ocs_167_2023',pages([21])).
et_clause_scope('c167_2023_et_00009','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00010','ET 3','TODOS OS CABOS DE CONEXÃO À REDE ELÉTRICA DEVERÃO SEGUIR O PADRÃO NBR 14136:2002.').
clause_of('c167_2023_et_00010','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',10,'TODOS OS CABOS DE CONEXÃO À REDE ELÉTRICA DEVERÃO SEGUIR O PADRÃO NBR 14136:2002.').
et_source_item('et_ocs_167_2023',10,'pagina_21').
et_source_location('et_ocs_167_2023',10,pages([21])).
et_specification('et_ocs_167_2023',10,'notebook_supply_and_warranty','documented_item','TODOS OS CABOS DE CONEXÃO À REDE ELÉTRICA DEVERÃO SEGUIR O PADRÃO NBR 14136:2002.').
et_provenance('c167_2023_et_00010','et_ocs_167_2023',paragraphs([10])).
et_provenance_page('c167_2023_et_00010','et_ocs_167_2023',pages([21])).
et_clause_scope('c167_2023_et_00010','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00011','ET 3','O NÚMERO DE SÉRIE DE CADA EQUIPAMENTO DEVE SER ÚNICO, AFIXADO EM LOCAL VISÍVEL, NA PARTE EXTERNA DO GABINETE;').
clause_of('c167_2023_et_00011','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',11,'O NÚMERO DE SÉRIE DE CADA EQUIPAMENTO DEVE SER ÚNICO, AFIXADO EM LOCAL VISÍVEL, NA PARTE EXTERNA DO GABINETE;').
et_source_item('et_ocs_167_2023',11,'pagina_21').
et_source_location('et_ocs_167_2023',11,pages([21])).
et_specification('et_ocs_167_2023',11,'notebook_supply_and_warranty','documented_item','O NÚMERO DE SÉRIE DE CADA EQUIPAMENTO DEVE SER ÚNICO, AFIXADO EM LOCAL VISÍVEL, NA PARTE EXTERNA DO GABINETE;').
et_provenance('c167_2023_et_00011','et_ocs_167_2023',paragraphs([11])).
et_provenance_page('c167_2023_et_00011','et_ocs_167_2023',pages([21])).
et_clause_scope('c167_2023_et_00011','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00012','ET 3','OS EQUIPAMENTOS DEVEM SER COMPATÍVEIS COM O SISTEMA OPERACIONAL MICROSOFT WINDOWS 10 PROFESSIONAL 64BITS.').
clause_of('c167_2023_et_00012','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',12,'OS EQUIPAMENTOS DEVEM SER COMPATÍVEIS COM O SISTEMA OPERACIONAL MICROSOFT WINDOWS 10 PROFESSIONAL 64BITS.').
et_source_item('et_ocs_167_2023',12,'pagina_21').
et_source_location('et_ocs_167_2023',12,pages([21])).
et_specification('et_ocs_167_2023',12,'notebook_supply_and_warranty','documented_item','OS EQUIPAMENTOS DEVEM SER COMPATÍVEIS COM O SISTEMA OPERACIONAL MICROSOFT WINDOWS 10 PROFESSIONAL 64BITS.').
et_provenance('c167_2023_et_00012','et_ocs_167_2023',paragraphs([12])).
et_provenance_page('c167_2023_et_00012','et_ocs_167_2023',pages([21])).
et_clause_scope('c167_2023_et_00012','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00013','ET 3','O EQUIPAMENTO, INCLUINDO TODAS AS SUAS PEÇAS COMPONENTES, COMO POR EXEMPLO: MICROPROCESSADOR, PLACA MÃE, VENTOINHAS, FONTE DE ALIMENTAÇÃO, PLACAS DE VÍDEO E DEMAIS COMPONENTES INTERNOS NECESSÁRIOS, DEVERÃO EM CONDIÇÕES NORMAIS DE OPERAÇÃO ATENDER AO NÍVEL DE CONFORTO SONORO SEGUNDO A NBR 10152 OU NORMA EQUIVALENTE INTERNACIONAL, AVALIADA SEGUNDO OS PARÂMETROS DO SUBTIPO ''ESCRITÓRIOS-SALAS DE GERÊNCIA, SALAS DE PROJETOS E DE ADMINISTRAÇÃO'' NÃO EXCEDENDO 35 DB(A)".').
clause_of('c167_2023_et_00013','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',13,'O EQUIPAMENTO, INCLUINDO TODAS AS SUAS PEÇAS COMPONENTES, COMO POR EXEMPLO: MICROPROCESSADOR, PLACA MÃE, VENTOINHAS, FONTE DE ALIMENTAÇÃO, PLACAS DE VÍDEO E DEMAIS COMPONENTES INTERNOS NECESSÁRIOS, DEVERÃO EM CONDIÇÕES NORMAIS DE OPERAÇÃO ATENDER AO NÍVEL DE CONFORTO SONORO SEGUNDO A NBR 10152 OU NORMA EQUIVALENTE INTERNACIONAL, AVALIADA SEGUNDO OS PARÂMETROS DO SUBTIPO ''ESCRITÓRIOS-SALAS DE GERÊNCIA, SALAS DE PROJETOS E DE ADMINISTRAÇÃO'' NÃO EXCEDENDO 35 DB(A)".').
et_source_item('et_ocs_167_2023',13,'pagina_21').
et_source_location('et_ocs_167_2023',13,pages([21])).
et_specification('et_ocs_167_2023',13,'notebook_supply_and_warranty','documented_item','O EQUIPAMENTO, INCLUINDO TODAS AS SUAS PEÇAS COMPONENTES, COMO POR EXEMPLO: MICROPROCESSADOR, PLACA MÃE, VENTOINHAS, FONTE DE ALIMENTAÇÃO, PLACAS DE VÍDEO E DEMAIS COMPONENTES INTERNOS NECESSÁRIOS, DEVERÃO EM CONDIÇÕES NORMAIS DE OPERAÇÃO ATENDER AO NÍVEL DE CONFORTO SONORO SEGUNDO A NBR 10152 OU NORMA EQUIVALENTE INTERNACIONAL, AVALIADA SEGUNDO OS PARÂMETROS DO SUBTIPO ''ESCRITÓRIOS-SALAS DE GERÊNCIA, SALAS DE PROJETOS E DE ADMINISTRAÇÃO'' NÃO EXCEDENDO 35 DB(A)".').
et_provenance('c167_2023_et_00013','et_ocs_167_2023',paragraphs([13])).
et_provenance_page('c167_2023_et_00013','et_ocs_167_2023',pages([21])).
et_clause_scope('c167_2023_et_00013','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00014','ET 4','4. PROPOSTA DE PREÇOS A LICITANTE DEVERÁ COTAR, EM VALORES UNITÁRIOS E GLOBAIS, O FORNECIMENTO DOS EQUIPAMENTOS QUE CONSTITUEM OBJETO DA LICITAÇÃO, CONSIDERANDO A GARANTIA PELO PERÍODO DE 36 (TRINTA E SEIS) MESES, ACRESCIDOS DE TODOS OS COMPONENTES, ACESSÓRIOS, SOFTWARE, LICENÇAS DE USO E OPCIONAIS NECESSÁRIOS À OPERAÇÃO PLENA DO CONJUNTO, DE ACORDO COM AS EXIGÊNCIAS DO EDITAL E SEUS ANEXOS. OS PREÇOS DEVERÃO SER PREENCHIDOS CONFORME O MODELO DE PLANILHA APRESENTADO NO ANEXO II DO EDITAL. CABERÁ À EQUIPE TÉCNICA DO BNDES RESPONSÁVEL PELA ANÁLISE DAS PROPOSTAS A VALIDAÇÃO DOS RESULTADOS DOS CÁLCULOS APRESENTADOS PELA LICITANTE. AS DESCRIÇÕES CONSTANTES NO ANEXO II DO EDITAL, “PLANILHAS DE FORMAÇÃO DE PREÇOS”, ESTÃO APRESENTADAS EM FORMA RESUMIDA, SENDO OBRIGATÓRIA, PORTANTO, A CONSULTA ÀS RESPECTIVAS ESPECIFICAÇÕES').
clause_of('c167_2023_et_00014','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',14,'4. PROPOSTA DE PREÇOS A LICITANTE DEVERÁ COTAR, EM VALORES UNITÁRIOS E GLOBAIS, O FORNECIMENTO DOS EQUIPAMENTOS QUE CONSTITUEM OBJETO DA LICITAÇÃO, CONSIDERANDO A GARANTIA PELO PERÍODO DE 36 (TRINTA E SEIS) MESES, ACRESCIDOS DE TODOS OS COMPONENTES, ACESSÓRIOS, SOFTWARE, LICENÇAS DE USO E OPCIONAIS NECESSÁRIOS À OPERAÇÃO PLENA DO CONJUNTO, DE ACORDO COM AS EXIGÊNCIAS DO EDITAL E SEUS ANEXOS. OS PREÇOS DEVERÃO SER PREENCHIDOS CONFORME O MODELO DE PLANILHA APRESENTADO NO ANEXO II DO EDITAL. CABERÁ À EQUIPE TÉCNICA DO BNDES RESPONSÁVEL PELA ANÁLISE DAS PROPOSTAS A VALIDAÇÃO DOS RESULTADOS DOS CÁLCULOS APRESENTADOS PELA LICITANTE. AS DESCRIÇÕES CONSTANTES NO ANEXO II DO EDITAL, “PLANILHAS DE FORMAÇÃO DE PREÇOS”, ESTÃO APRESENTADAS EM FORMA RESUMIDA, SENDO OBRIGATÓRIA, PORTANTO, A CONSULTA ÀS RESPECTIVAS ESPECIFICAÇÕES').
et_source_item('et_ocs_167_2023',14,'4').
et_source_location('et_ocs_167_2023',14,pages([21])).
et_specification('et_ocs_167_2023',14,'notebook_supply_and_warranty','documented_item','4. PROPOSTA DE PREÇOS A LICITANTE DEVERÁ COTAR, EM VALORES UNITÁRIOS E GLOBAIS, O FORNECIMENTO DOS EQUIPAMENTOS QUE CONSTITUEM OBJETO DA LICITAÇÃO, CONSIDERANDO A GARANTIA PELO PERÍODO DE 36 (TRINTA E SEIS) MESES, ACRESCIDOS DE TODOS OS COMPONENTES, ACESSÓRIOS, SOFTWARE, LICENÇAS DE USO E OPCIONAIS NECESSÁRIOS À OPERAÇÃO PLENA DO CONJUNTO, DE ACORDO COM AS EXIGÊNCIAS DO EDITAL E SEUS ANEXOS. OS PREÇOS DEVERÃO SER PREENCHIDOS CONFORME O MODELO DE PLANILHA APRESENTADO NO ANEXO II DO EDITAL. CABERÁ À EQUIPE TÉCNICA DO BNDES RESPONSÁVEL PELA ANÁLISE DAS PROPOSTAS A VALIDAÇÃO DOS RESULTADOS DOS CÁLCULOS APRESENTADOS PELA LICITANTE. AS DESCRIÇÕES CONSTANTES NO ANEXO II DO EDITAL, “PLANILHAS DE FORMAÇÃO DE PREÇOS”, ESTÃO APRESENTADAS EM FORMA RESUMIDA, SENDO OBRIGATÓRIA, PORTANTO, A CONSULTA ÀS RESPECTIVAS ESPECIFICAÇÕES').
et_provenance('c167_2023_et_00014','et_ocs_167_2023',paragraphs([14])).
et_provenance_page('c167_2023_et_00014','et_ocs_167_2023',pages([21])).
et_clause_scope('c167_2023_et_00014','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00015','ET 4','NESTE DOCUMENTO, PARA A CORRETA DEFINIÇÃO DO MATERIAL, EQUIPAMENTOS E SERVIÇOS A SEREM FORNECIDOS.').
clause_of('c167_2023_et_00015','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',15,'NESTE DOCUMENTO, PARA A CORRETA DEFINIÇÃO DO MATERIAL, EQUIPAMENTOS E SERVIÇOS A SEREM FORNECIDOS.').
et_source_item('et_ocs_167_2023',15,'pagina_22').
et_source_location('et_ocs_167_2023',15,pages([22])).
et_specification('et_ocs_167_2023',15,'notebook_supply_and_warranty','documented_item','NESTE DOCUMENTO, PARA A CORRETA DEFINIÇÃO DO MATERIAL, EQUIPAMENTOS E SERVIÇOS A SEREM FORNECIDOS.').
et_provenance('c167_2023_et_00015','et_ocs_167_2023',paragraphs([15])).
et_provenance_page('c167_2023_et_00015','et_ocs_167_2023',pages([22])).
et_clause_scope('c167_2023_et_00015','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00016','ET 4','NOS PREÇOS COTADOS DEVERÃO ESTAR INCLUÍDAS TODAS AS DESPESAS COM SALÁRIOS, ENCARGOS SOCIAIS, FISCAIS E COMERCIAIS, IMPOSTOS, TAXAS E QUAISQUER OUTROS TRIBUTOS, QUANDO APLICÁVEIS.').
clause_of('c167_2023_et_00016','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',16,'NOS PREÇOS COTADOS DEVERÃO ESTAR INCLUÍDAS TODAS AS DESPESAS COM SALÁRIOS, ENCARGOS SOCIAIS, FISCAIS E COMERCIAIS, IMPOSTOS, TAXAS E QUAISQUER OUTROS TRIBUTOS, QUANDO APLICÁVEIS.').
et_source_item('et_ocs_167_2023',16,'pagina_22').
et_source_location('et_ocs_167_2023',16,pages([22])).
et_specification('et_ocs_167_2023',16,'notebook_supply_and_warranty','documented_item','NOS PREÇOS COTADOS DEVERÃO ESTAR INCLUÍDAS TODAS AS DESPESAS COM SALÁRIOS, ENCARGOS SOCIAIS, FISCAIS E COMERCIAIS, IMPOSTOS, TAXAS E QUAISQUER OUTROS TRIBUTOS, QUANDO APLICÁVEIS.').
et_provenance('c167_2023_et_00016','et_ocs_167_2023',paragraphs([16])).
et_provenance_page('c167_2023_et_00016','et_ocs_167_2023',pages([22])).
et_clause_scope('c167_2023_et_00016','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00017','ET 4','A PROPOSTA DE PREÇO DEVERÁ SER REDIGIDA EM LÍNGUA PORTUGUESA, SALVO QUANTO ÀS EXPRESSÕES TÉCNICAS DE USO CORRENTE, COM CLAREZA, SEM EMENDAS, RASURAS OU ENTRELINHAS, DEVIDAMENTE DATADA, SENDO FIRME E PRECISA, SEM ALTERNATIVAS DE PREÇOS OU QUALQUER OUTRA CONDIÇÃO QUE INDUZA O JULGAMENTO A TER MAIS DE UM RESULTADO, COM TODOS OS PREÇOS EXPRESSOS EM REAIS (R$).').
clause_of('c167_2023_et_00017','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',17,'A PROPOSTA DE PREÇO DEVERÁ SER REDIGIDA EM LÍNGUA PORTUGUESA, SALVO QUANTO ÀS EXPRESSÕES TÉCNICAS DE USO CORRENTE, COM CLAREZA, SEM EMENDAS, RASURAS OU ENTRELINHAS, DEVIDAMENTE DATADA, SENDO FIRME E PRECISA, SEM ALTERNATIVAS DE PREÇOS OU QUALQUER OUTRA CONDIÇÃO QUE INDUZA O JULGAMENTO A TER MAIS DE UM RESULTADO, COM TODOS OS PREÇOS EXPRESSOS EM REAIS (R$).').
et_source_item('et_ocs_167_2023',17,'pagina_22').
et_source_location('et_ocs_167_2023',17,pages([22])).
et_specification('et_ocs_167_2023',17,'notebook_supply_and_warranty','documented_item','A PROPOSTA DE PREÇO DEVERÁ SER REDIGIDA EM LÍNGUA PORTUGUESA, SALVO QUANTO ÀS EXPRESSÕES TÉCNICAS DE USO CORRENTE, COM CLAREZA, SEM EMENDAS, RASURAS OU ENTRELINHAS, DEVIDAMENTE DATADA, SENDO FIRME E PRECISA, SEM ALTERNATIVAS DE PREÇOS OU QUALQUER OUTRA CONDIÇÃO QUE INDUZA O JULGAMENTO A TER MAIS DE UM RESULTADO, COM TODOS OS PREÇOS EXPRESSOS EM REAIS (R$).').
et_provenance('c167_2023_et_00017','et_ocs_167_2023',paragraphs([17])).
et_provenance_page('c167_2023_et_00017','et_ocs_167_2023',pages([22])).
et_clause_scope('c167_2023_et_00017','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00018','ET 4','A PROPOSTA DEVERÁ TER PRAZO DE VALIDADE NÃO INFERIOR A 60 DIAS CORRIDOS, A PARTIR DA DATA DE ABERTURA DAS PROPOSTAS.').
clause_of('c167_2023_et_00018','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',18,'A PROPOSTA DEVERÁ TER PRAZO DE VALIDADE NÃO INFERIOR A 60 DIAS CORRIDOS, A PARTIR DA DATA DE ABERTURA DAS PROPOSTAS.').
et_source_item('et_ocs_167_2023',18,'pagina_22').
et_source_location('et_ocs_167_2023',18,pages([22])).
et_specification('et_ocs_167_2023',18,'notebook_supply_and_warranty','documented_item','A PROPOSTA DEVERÁ TER PRAZO DE VALIDADE NÃO INFERIOR A 60 DIAS CORRIDOS, A PARTIR DA DATA DE ABERTURA DAS PROPOSTAS.').
et_provenance('c167_2023_et_00018','et_ocs_167_2023',paragraphs([18])).
et_provenance_page('c167_2023_et_00018','et_ocs_167_2023',pages([22])).
et_clause_scope('c167_2023_et_00018','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00019','ET 5','5. REQUISITOS PARA ACEITAÇÃO DA PROPOSTA SERÃO EXIGIDOS, PARA ACEITAÇÃO DA PROPOSTA, OS SEGUINTES REQUISITOS:').
clause_of('c167_2023_et_00019','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',19,'5. REQUISITOS PARA ACEITAÇÃO DA PROPOSTA SERÃO EXIGIDOS, PARA ACEITAÇÃO DA PROPOSTA, OS SEGUINTES REQUISITOS:').
et_source_item('et_ocs_167_2023',19,'5').
et_source_location('et_ocs_167_2023',19,pages([22])).
et_specification('et_ocs_167_2023',19,'notebook_supply_and_warranty','documented_item','5. REQUISITOS PARA ACEITAÇÃO DA PROPOSTA SERÃO EXIGIDOS, PARA ACEITAÇÃO DA PROPOSTA, OS SEGUINTES REQUISITOS:').
et_provenance('c167_2023_et_00019','et_ocs_167_2023',paragraphs([19])).
et_provenance_page('c167_2023_et_00019','et_ocs_167_2023',pages([22])).
et_clause_scope('c167_2023_et_00019','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00020','ET 5.1.1','5.1.1. PLANILHA DE PREÇOS PREENCHIDA, CONFORME O MODELO DE PLANILHA APRESENTADO NO ANEXO II DO EDITAL;').
clause_of('c167_2023_et_00020','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',20,'5.1.1. PLANILHA DE PREÇOS PREENCHIDA, CONFORME O MODELO DE PLANILHA APRESENTADO NO ANEXO II DO EDITAL;').
et_source_item('et_ocs_167_2023',20,'5.1.1').
et_source_location('et_ocs_167_2023',20,pages([22])).
et_specification('et_ocs_167_2023',20,'notebook_supply_and_warranty','documented_item','5.1.1. PLANILHA DE PREÇOS PREENCHIDA, CONFORME O MODELO DE PLANILHA APRESENTADO NO ANEXO II DO EDITAL;').
et_provenance('c167_2023_et_00020','et_ocs_167_2023',paragraphs([20])).
et_provenance_page('c167_2023_et_00020','et_ocs_167_2023',pages([22])).
et_clause_scope('c167_2023_et_00020','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00021','ET 5.1.2','5.1.2. DECLARAÇÃO DA PRÓPRIA LICITANTE DE QUE ATENDE A TODOS OS REQUISITOS CONSTANTES NESTAS ESPECIFICAÇÕES TÉCNICAS, CONFORME MODELO DEFINIDO NO ANEXO V DO EDITAL: MODELO DE DECLARAÇÃO DE ATENDIMENTO AOS REQUISITOS;').
clause_of('c167_2023_et_00021','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',21,'5.1.2. DECLARAÇÃO DA PRÓPRIA LICITANTE DE QUE ATENDE A TODOS OS REQUISITOS CONSTANTES NESTAS ESPECIFICAÇÕES TÉCNICAS, CONFORME MODELO DEFINIDO NO ANEXO V DO EDITAL: MODELO DE DECLARAÇÃO DE ATENDIMENTO AOS REQUISITOS;').
et_source_item('et_ocs_167_2023',21,'5.1.2').
et_source_location('et_ocs_167_2023',21,pages([22])).
et_specification('et_ocs_167_2023',21,'notebook_supply_and_warranty','documented_item','5.1.2. DECLARAÇÃO DA PRÓPRIA LICITANTE DE QUE ATENDE A TODOS OS REQUISITOS CONSTANTES NESTAS ESPECIFICAÇÕES TÉCNICAS, CONFORME MODELO DEFINIDO NO ANEXO V DO EDITAL: MODELO DE DECLARAÇÃO DE ATENDIMENTO AOS REQUISITOS;').
et_provenance('c167_2023_et_00021','et_ocs_167_2023',paragraphs([21])).
et_provenance_page('c167_2023_et_00021','et_ocs_167_2023',pages([22])).
et_clause_scope('c167_2023_et_00021','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00022','ET 5.1.3','5.1.3. DECLARAÇÃO DA PRÓPRIA LICITANTE DE QUE CONTRATARÁ, JUNTO AO FABRICANTE DOS EQUIPAMENTOS A SEREM FORNECIDOS, A GARANTIA, NAS CONDIÇÕES DEFINIDAS NESTAS ESPECIFICAÇÕES TÉCNICAS, CONFORME MODELO DEFINIDO NO ANEXO V DO EDITAL: MODELO DE DECLARAÇÃO DE ATENDIMENTO À GARANTIA;').
clause_of('c167_2023_et_00022','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',22,'5.1.3. DECLARAÇÃO DA PRÓPRIA LICITANTE DE QUE CONTRATARÁ, JUNTO AO FABRICANTE DOS EQUIPAMENTOS A SEREM FORNECIDOS, A GARANTIA, NAS CONDIÇÕES DEFINIDAS NESTAS ESPECIFICAÇÕES TÉCNICAS, CONFORME MODELO DEFINIDO NO ANEXO V DO EDITAL: MODELO DE DECLARAÇÃO DE ATENDIMENTO À GARANTIA;').
et_source_item('et_ocs_167_2023',22,'5.1.3').
et_source_location('et_ocs_167_2023',22,pages([22])).
et_specification('et_ocs_167_2023',22,'notebook_supply_and_warranty','documented_item','5.1.3. DECLARAÇÃO DA PRÓPRIA LICITANTE DE QUE CONTRATARÁ, JUNTO AO FABRICANTE DOS EQUIPAMENTOS A SEREM FORNECIDOS, A GARANTIA, NAS CONDIÇÕES DEFINIDAS NESTAS ESPECIFICAÇÕES TÉCNICAS, CONFORME MODELO DEFINIDO NO ANEXO V DO EDITAL: MODELO DE DECLARAÇÃO DE ATENDIMENTO À GARANTIA;').
et_provenance('c167_2023_et_00022','et_ocs_167_2023',paragraphs([22])).
et_provenance_page('c167_2023_et_00022','et_ocs_167_2023',pages([22])).
et_clause_scope('c167_2023_et_00022','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00023','ET 5.1.4','5.1.4. DOCUMENTO CONTENDO, OBRIGATORIAMENTE, A DESCRIÇÃO DETALHADA COM CÓDIGOS DO FABRICANTE E QUANTIDADE DE TODOS OS ITENS OFERTADOS EM ATENDIMENTO AO OBJETO DA LICITAÇÃO, ASSIM COMO A DOCUMENTAÇÃO ORIGINAL (MANUAIS, FOLHETO DE DADOS), E CERTIFICAÇÕES E DECLARAÇÕES EXIGIDAS DOS EQUIPAMENTOS OFERTADOS (ITEM 6.15), PARA FINS DE COMPROVAÇÃO DOS REQUISITOS TÉCNICOS; 5.1.5.Documentação complementar, se requisitada pela equipe técnica de apoio ao Pregoeiro ou pela Comissão, tais como catálogos, declarações do fabricante, página impressa do site do fabricante na Internet, laudos da ABNT ou de outra entidade técnica pertinente ou quaisquer outros documentos que comprovem o atendimento às especificações.').
clause_of('c167_2023_et_00023','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',23,'5.1.4. DOCUMENTO CONTENDO, OBRIGATORIAMENTE, A DESCRIÇÃO DETALHADA COM CÓDIGOS DO FABRICANTE E QUANTIDADE DE TODOS OS ITENS OFERTADOS EM ATENDIMENTO AO OBJETO DA LICITAÇÃO, ASSIM COMO A DOCUMENTAÇÃO ORIGINAL (MANUAIS, FOLHETO DE DADOS), E CERTIFICAÇÕES E DECLARAÇÕES EXIGIDAS DOS EQUIPAMENTOS OFERTADOS (ITEM 6.15), PARA FINS DE COMPROVAÇÃO DOS REQUISITOS TÉCNICOS; 5.1.5.Documentação complementar, se requisitada pela equipe técnica de apoio ao Pregoeiro ou pela Comissão, tais como catálogos, declarações do fabricante, página impressa do site do fabricante na Internet, laudos da ABNT ou de outra entidade técnica pertinente ou quaisquer outros documentos que comprovem o atendimento às especificações.').
et_source_item('et_ocs_167_2023',23,'5.1.4').
et_source_location('et_ocs_167_2023',23,pages([22])).
et_specification('et_ocs_167_2023',23,'notebook_supply_and_warranty','documented_item','5.1.4. DOCUMENTO CONTENDO, OBRIGATORIAMENTE, A DESCRIÇÃO DETALHADA COM CÓDIGOS DO FABRICANTE E QUANTIDADE DE TODOS OS ITENS OFERTADOS EM ATENDIMENTO AO OBJETO DA LICITAÇÃO, ASSIM COMO A DOCUMENTAÇÃO ORIGINAL (MANUAIS, FOLHETO DE DADOS), E CERTIFICAÇÕES E DECLARAÇÕES EXIGIDAS DOS EQUIPAMENTOS OFERTADOS (ITEM 6.15), PARA FINS DE COMPROVAÇÃO DOS REQUISITOS TÉCNICOS; 5.1.5.Documentação complementar, se requisitada pela equipe técnica de apoio ao Pregoeiro ou pela Comissão, tais como catálogos, declarações do fabricante, página impressa do site do fabricante na Internet, laudos da ABNT ou de outra entidade técnica pertinente ou quaisquer outros documentos que comprovem o atendimento às especificações.').
et_provenance('c167_2023_et_00023','et_ocs_167_2023',paragraphs([23])).
et_provenance_page('c167_2023_et_00023','et_ocs_167_2023',pages([22])).
et_clause_scope('c167_2023_et_00023','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00024','ET 5.1.5.1','5.1.5.1. Na hipótese de conflito entre a informação sobre atendimento a requisito técnico que consta na documentação complementar e a que consta na declaração referente ao item 5.1.2, prevalecerá, para fins de análise por parte do BNDES, o disposto na documentação complementar apresentada. 5.1.6.Como condição para aceitação da proposta, a equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar consultas ao site do').
clause_of('c167_2023_et_00024','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',24,'5.1.5.1. Na hipótese de conflito entre a informação sobre atendimento a requisito técnico que consta na documentação complementar e a que consta na declaração referente ao item 5.1.2, prevalecerá, para fins de análise por parte do BNDES, o disposto na documentação complementar apresentada. 5.1.6.Como condição para aceitação da proposta, a equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar consultas ao site do').
et_source_item('et_ocs_167_2023',24,'5.1.5.1').
et_source_location('et_ocs_167_2023',24,pages([22])).
et_specification('et_ocs_167_2023',24,'notebook_supply_and_warranty','documented_item','5.1.5.1. Na hipótese de conflito entre a informação sobre atendimento a requisito técnico que consta na documentação complementar e a que consta na declaração referente ao item 5.1.2, prevalecerá, para fins de análise por parte do BNDES, o disposto na documentação complementar apresentada. 5.1.6.Como condição para aceitação da proposta, a equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar consultas ao site do').
et_provenance('c167_2023_et_00024','et_ocs_167_2023',paragraphs([24])).
et_provenance_page('c167_2023_et_00024','et_ocs_167_2023',pages([22])).
et_clause_scope('c167_2023_et_00024','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00025','ET 5.1.5.1','fabricante na Internet, com o objetivo de esclarecer dúvidas sobre as características dos equipamentos, assim como, realizar diligências com vistas a validar a conformidade aos requisitos técnicos mínimos exigidos nestas Especificações Técnicas.').
clause_of('c167_2023_et_00025','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',25,'fabricante na Internet, com o objetivo de esclarecer dúvidas sobre as características dos equipamentos, assim como, realizar diligências com vistas a validar a conformidade aos requisitos técnicos mínimos exigidos nestas Especificações Técnicas.').
et_source_item('et_ocs_167_2023',25,'pagina_23').
et_source_location('et_ocs_167_2023',25,pages([23])).
et_specification('et_ocs_167_2023',25,'notebook_supply_and_warranty','documented_item','fabricante na Internet, com o objetivo de esclarecer dúvidas sobre as características dos equipamentos, assim como, realizar diligências com vistas a validar a conformidade aos requisitos técnicos mínimos exigidos nestas Especificações Técnicas.').
et_provenance('c167_2023_et_00025','et_ocs_167_2023',paragraphs([25])).
et_provenance_page('c167_2023_et_00025','et_ocs_167_2023',pages([23])).
et_clause_scope('c167_2023_et_00025','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00026','ET 6','6. ESPECIFICAÇÕES DOS MICROCOMPUTADORES (NOTEBOOKS) PROCESSADOR Os equipamentos deverão ser fornecidos com processador com desempenho (benchmark) igual ou superior a 7.500, sendo adotado para fins desta comparação o site público da empresa PassMark® Software Pty Ltd, www.cpubenchmark.net, na seção High End CPU Chart, tendo como base a referência “CPU Mark Rating” com a classe “CPU Class” na categoria Notebook; 6.1.1.Deverá suportar a execução de instruções em 64bits e 32bits; 6.1.2.Deverá suportar recursos de virtualização assistida por hardware, incluindo AMD-V ou Intel VTx; 6.1.3.Deverá possuir Thermal Design Power (TDP) de no máximo 28 W; 6.1.4.A construção do processador deverá considerar a Litografia de no máximo 14nm (quatorze nanômetros); 6.1.5.A geração do processador deverá ser no mínimo a penúltima geração lançada pelo fabricante do processador. BIOS').
clause_of('c167_2023_et_00026','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',26,'6. ESPECIFICAÇÕES DOS MICROCOMPUTADORES (NOTEBOOKS) PROCESSADOR Os equipamentos deverão ser fornecidos com processador com desempenho (benchmark) igual ou superior a 7.500, sendo adotado para fins desta comparação o site público da empresa PassMark® Software Pty Ltd, www.cpubenchmark.net, na seção High End CPU Chart, tendo como base a referência “CPU Mark Rating” com a classe “CPU Class” na categoria Notebook; 6.1.1.Deverá suportar a execução de instruções em 64bits e 32bits; 6.1.2.Deverá suportar recursos de virtualização assistida por hardware, incluindo AMD-V ou Intel VTx; 6.1.3.Deverá possuir Thermal Design Power (TDP) de no máximo 28 W; 6.1.4.A construção do processador deverá considerar a Litografia de no máximo 14nm (quatorze nanômetros); 6.1.5.A geração do processador deverá ser no mínimo a penúltima geração lançada pelo fabricante do processador. BIOS').
et_source_item('et_ocs_167_2023',26,'6').
et_source_location('et_ocs_167_2023',26,pages([23])).
et_specification('et_ocs_167_2023',26,'notebook_supply_and_warranty','documented_item','6. ESPECIFICAÇÕES DOS MICROCOMPUTADORES (NOTEBOOKS) PROCESSADOR Os equipamentos deverão ser fornecidos com processador com desempenho (benchmark) igual ou superior a 7.500, sendo adotado para fins desta comparação o site público da empresa PassMark® Software Pty Ltd, www.cpubenchmark.net, na seção High End CPU Chart, tendo como base a referência “CPU Mark Rating” com a classe “CPU Class” na categoria Notebook; 6.1.1.Deverá suportar a execução de instruções em 64bits e 32bits; 6.1.2.Deverá suportar recursos de virtualização assistida por hardware, incluindo AMD-V ou Intel VTx; 6.1.3.Deverá possuir Thermal Design Power (TDP) de no máximo 28 W; 6.1.4.A construção do processador deverá considerar a Litografia de no máximo 14nm (quatorze nanômetros); 6.1.5.A geração do processador deverá ser no mínimo a penúltima geração lançada pelo fabricante do processador. BIOS').
et_provenance('c167_2023_et_00026','et_ocs_167_2023',paragraphs([26])).
et_provenance_page('c167_2023_et_00026','et_ocs_167_2023',pages([23])).
et_clause_scope('c167_2023_et_00026','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00027','ET 6.2.1','6.2.1. Segurança e Atualizações').
clause_of('c167_2023_et_00027','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',27,'6.2.1. Segurança e Atualizações').
et_source_item('et_ocs_167_2023',27,'6.2.1').
et_source_location('et_ocs_167_2023',27,pages([23])).
et_specification('et_ocs_167_2023',27,'notebook_supply_and_warranty','documented_item','6.2.1. Segurança e Atualizações').
et_provenance('c167_2023_et_00027','et_ocs_167_2023',paragraphs([27])).
et_provenance_page('c167_2023_et_00027','et_ocs_167_2023',pages([23])).
et_clause_scope('c167_2023_et_00027','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00028','ET 6.2.1.1','6.2.1.1. BIOS português ou inglês, em conformidade com a especificação UEFI (http://www.uefi.org). O fabricante do BIOS deverá ser membro da Unified Extensible Firmware Interface (UEFI - http://www.uefi.org/members).').
clause_of('c167_2023_et_00028','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',28,'6.2.1.1. BIOS português ou inglês, em conformidade com a especificação UEFI (http://www.uefi.org). O fabricante do BIOS deverá ser membro da Unified Extensible Firmware Interface (UEFI - http://www.uefi.org/members).').
et_source_item('et_ocs_167_2023',28,'6.2.1.1').
et_source_location('et_ocs_167_2023',28,pages([23])).
et_specification('et_ocs_167_2023',28,'notebook_supply_and_warranty','documented_item','6.2.1.1. BIOS português ou inglês, em conformidade com a especificação UEFI (http://www.uefi.org). O fabricante do BIOS deverá ser membro da Unified Extensible Firmware Interface (UEFI - http://www.uefi.org/members).').
et_provenance('c167_2023_et_00028','et_ocs_167_2023',paragraphs([28])).
et_provenance_page('c167_2023_et_00028','et_ocs_167_2023',pages([23])).
et_clause_scope('c167_2023_et_00028','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00029','ET 6.2.1.2','6.2.1.2. Implementação em “flash memory”, em inglês ou português, atualizável diretamente pelo microcomputador, sem requerer troca de chip, com senhas separadas para acesso do usuário comum e do administrador do equipamento, e, suportando o registro de número de série do equipamento, podendo estes números, ser lidos, remotamente via comandos DMI 2.0 ou superior.').
clause_of('c167_2023_et_00029','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',29,'6.2.1.2. Implementação em “flash memory”, em inglês ou português, atualizável diretamente pelo microcomputador, sem requerer troca de chip, com senhas separadas para acesso do usuário comum e do administrador do equipamento, e, suportando o registro de número de série do equipamento, podendo estes números, ser lidos, remotamente via comandos DMI 2.0 ou superior.').
et_source_item('et_ocs_167_2023',29,'6.2.1.2').
et_source_location('et_ocs_167_2023',29,pages([23])).
et_specification('et_ocs_167_2023',29,'notebook_supply_and_warranty','documented_item','6.2.1.2. Implementação em “flash memory”, em inglês ou português, atualizável diretamente pelo microcomputador, sem requerer troca de chip, com senhas separadas para acesso do usuário comum e do administrador do equipamento, e, suportando o registro de número de série do equipamento, podendo estes números, ser lidos, remotamente via comandos DMI 2.0 ou superior.').
et_provenance('c167_2023_et_00029','et_ocs_167_2023',paragraphs([29])).
et_provenance_page('c167_2023_et_00029','et_ocs_167_2023',pages([23])).
et_clause_scope('c167_2023_et_00029','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00030','ET 6.2.1.3','6.2.1.3. Proteção contra alterações não autorizadas no BIOS para mitigação do risco de contaminação por vírus de BIOS.').
clause_of('c167_2023_et_00030','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',30,'6.2.1.3. Proteção contra alterações não autorizadas no BIOS para mitigação do risco de contaminação por vírus de BIOS.').
et_source_item('et_ocs_167_2023',30,'6.2.1.3').
et_source_location('et_ocs_167_2023',30,pages([23])).
et_specification('et_ocs_167_2023',30,'notebook_supply_and_warranty','documented_item','6.2.1.3. Proteção contra alterações não autorizadas no BIOS para mitigação do risco de contaminação por vírus de BIOS.').
et_provenance('c167_2023_et_00030','et_ocs_167_2023',paragraphs([30])).
et_provenance_page('c167_2023_et_00030','et_ocs_167_2023',pages([23])).
et_clause_scope('c167_2023_et_00030','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00031','ET 6.2.1.4','6.2.1.4. O BIOS deverá ser fornecida com todas as atualizações mais recentes já aplicadas.').
clause_of('c167_2023_et_00031','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',31,'6.2.1.4. O BIOS deverá ser fornecida com todas as atualizações mais recentes já aplicadas.').
et_source_item('et_ocs_167_2023',31,'6.2.1.4').
et_source_location('et_ocs_167_2023',31,pages([23])).
et_specification('et_ocs_167_2023',31,'notebook_supply_and_warranty','documented_item','6.2.1.4. O BIOS deverá ser fornecida com todas as atualizações mais recentes já aplicadas.').
et_provenance('c167_2023_et_00031','et_ocs_167_2023',paragraphs([31])).
et_provenance_page('c167_2023_et_00031','et_ocs_167_2023',pages([23])).
et_clause_scope('c167_2023_et_00031','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00032','ET 6.2.1.5','6.2.1.5. As atualizações do BIOS, quando necessárias, devem ser disponibilizadas no website do fabricante.').
clause_of('c167_2023_et_00032','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',32,'6.2.1.5. As atualizações do BIOS, quando necessárias, devem ser disponibilizadas no website do fabricante.').
et_source_item('et_ocs_167_2023',32,'6.2.1.5').
et_source_location('et_ocs_167_2023',32,pages([24])).
et_specification('et_ocs_167_2023',32,'notebook_supply_and_warranty','documented_item','6.2.1.5. As atualizações do BIOS, quando necessárias, devem ser disponibilizadas no website do fabricante.').
et_provenance('c167_2023_et_00032','et_ocs_167_2023',paragraphs([32])).
et_provenance_page('c167_2023_et_00032','et_ocs_167_2023',pages([24])).
et_clause_scope('c167_2023_et_00032','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00033','ET 6.2.1.6','6.2.1.6. Deve permitir que as atualizações de BIOS possam ser distribuídas e aplicadas remotamente, de maneira não assistida, através de políticas de grupo (Group Policies Objects) do Windows. Caso contrário, a Contratada deverá fornecer software que permita a atualização de firmware/versão do BIOS de forma remota (via rede) e não assistida para um único ou um conjunto específico de equipamentos.').
clause_of('c167_2023_et_00033','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',33,'6.2.1.6. Deve permitir que as atualizações de BIOS possam ser distribuídas e aplicadas remotamente, de maneira não assistida, através de políticas de grupo (Group Policies Objects) do Windows. Caso contrário, a Contratada deverá fornecer software que permita a atualização de firmware/versão do BIOS de forma remota (via rede) e não assistida para um único ou um conjunto específico de equipamentos.').
et_source_item('et_ocs_167_2023',33,'6.2.1.6').
et_source_location('et_ocs_167_2023',33,pages([24])).
et_specification('et_ocs_167_2023',33,'notebook_supply_and_warranty','documented_item','6.2.1.6. Deve permitir que as atualizações de BIOS possam ser distribuídas e aplicadas remotamente, de maneira não assistida, através de políticas de grupo (Group Policies Objects) do Windows. Caso contrário, a Contratada deverá fornecer software que permita a atualização de firmware/versão do BIOS de forma remota (via rede) e não assistida para um único ou um conjunto específico de equipamentos.').
et_provenance('c167_2023_et_00033','et_ocs_167_2023',paragraphs([33])).
et_provenance_page('c167_2023_et_00033','et_ocs_167_2023',pages([24])).
et_clause_scope('c167_2023_et_00033','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00034','ET 6.2.2','6.2.2. Configuração').
clause_of('c167_2023_et_00034','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',34,'6.2.2. Configuração').
et_source_item('et_ocs_167_2023',34,'6.2.2').
et_source_location('et_ocs_167_2023',34,pages([24])).
et_specification('et_ocs_167_2023',34,'notebook_supply_and_warranty','documented_item','6.2.2. Configuração').
et_provenance('c167_2023_et_00034','et_ocs_167_2023',paragraphs([34])).
et_provenance_page('c167_2023_et_00034','et_ocs_167_2023',pages([24])).
et_clause_scope('c167_2023_et_00034','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00035','ET 6.2.2.1','6.2.2.1. O BIOS deverá permitir a configuração da sequência de boot, de modo que seja possível iniciar o desktop a partir da placa de rede e de alguma porta USB.').
clause_of('c167_2023_et_00035','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',35,'6.2.2.1. O BIOS deverá permitir a configuração da sequência de boot, de modo que seja possível iniciar o desktop a partir da placa de rede e de alguma porta USB.').
et_source_item('et_ocs_167_2023',35,'6.2.2.1').
et_source_location('et_ocs_167_2023',35,pages([24])).
et_specification('et_ocs_167_2023',35,'notebook_supply_and_warranty','documented_item','6.2.2.1. O BIOS deverá permitir a configuração da sequência de boot, de modo que seja possível iniciar o desktop a partir da placa de rede e de alguma porta USB.').
et_provenance('c167_2023_et_00035','et_ocs_167_2023',paragraphs([35])).
et_provenance_page('c167_2023_et_00035','et_ocs_167_2023',pages([24])).
et_clause_scope('c167_2023_et_00035','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00036','ET 6.2.3','6.2.3. Capacidade de Gerenciamento do Hardware').
clause_of('c167_2023_et_00036','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',36,'6.2.3. Capacidade de Gerenciamento do Hardware').
et_source_item('et_ocs_167_2023',36,'6.2.3').
et_source_location('et_ocs_167_2023',36,pages([24])).
et_specification('et_ocs_167_2023',36,'notebook_supply_and_warranty','documented_item','6.2.3. Capacidade de Gerenciamento do Hardware').
et_provenance('c167_2023_et_00036','et_ocs_167_2023',paragraphs([36])).
et_provenance_page('c167_2023_et_00036','et_ocs_167_2023',pages([24])).
et_clause_scope('c167_2023_et_00036','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00037','ET 6.2.3.1','6.2.3.1. Dispõe de ferramenta de diagnóstico de saúde do hardware para, no mínimo, processo de boot, módulos de memória RAM e dispositivo de armazenamento (SSD), com execução de testes independente do estado/versão sistema operacional. O acompanhamento da execução dos testes deve ser exibido através de interface gráfica para devido acompanhamento do usuário.').
clause_of('c167_2023_et_00037','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',37,'6.2.3.1. Dispõe de ferramenta de diagnóstico de saúde do hardware para, no mínimo, processo de boot, módulos de memória RAM e dispositivo de armazenamento (SSD), com execução de testes independente do estado/versão sistema operacional. O acompanhamento da execução dos testes deve ser exibido através de interface gráfica para devido acompanhamento do usuário.').
et_source_item('et_ocs_167_2023',37,'6.2.3.1').
et_source_location('et_ocs_167_2023',37,pages([24])).
et_specification('et_ocs_167_2023',37,'notebook_supply_and_warranty','documented_item','6.2.3.1. Dispõe de ferramenta de diagnóstico de saúde do hardware para, no mínimo, processo de boot, módulos de memória RAM e dispositivo de armazenamento (SSD), com execução de testes independente do estado/versão sistema operacional. O acompanhamento da execução dos testes deve ser exibido através de interface gráfica para devido acompanhamento do usuário.').
et_provenance('c167_2023_et_00037','et_ocs_167_2023',paragraphs([37])).
et_provenance_page('c167_2023_et_00037','et_ocs_167_2023',pages([24])).
et_clause_scope('c167_2023_et_00037','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00038','ET 6.2.3.2','6.2.3.2. O BIOS deverá ser compatível com os modos de economia de energia do sistema operacional Microsoft Windows 10, otimizando o consumo de energia de dispositivos como placa principal, disco rígido e monitor de vídeo. Deverá também permitir o desligamento automático do disco rígido e do monitor de vídeo após determinado tempo, e seu religamento pelo usuário através de movimento no dispositivo apontador (mouse) ou no teclado;').
clause_of('c167_2023_et_00038','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',38,'6.2.3.2. O BIOS deverá ser compatível com os modos de economia de energia do sistema operacional Microsoft Windows 10, otimizando o consumo de energia de dispositivos como placa principal, disco rígido e monitor de vídeo. Deverá também permitir o desligamento automático do disco rígido e do monitor de vídeo após determinado tempo, e seu religamento pelo usuário através de movimento no dispositivo apontador (mouse) ou no teclado;').
et_source_item('et_ocs_167_2023',38,'6.2.3.2').
et_source_location('et_ocs_167_2023',38,pages([24])).
et_specification('et_ocs_167_2023',38,'notebook_supply_and_warranty','documented_item','6.2.3.2. O BIOS deverá ser compatível com os modos de economia de energia do sistema operacional Microsoft Windows 10, otimizando o consumo de energia de dispositivos como placa principal, disco rígido e monitor de vídeo. Deverá também permitir o desligamento automático do disco rígido e do monitor de vídeo após determinado tempo, e seu religamento pelo usuário através de movimento no dispositivo apontador (mouse) ou no teclado;').
et_provenance('c167_2023_et_00038','et_ocs_167_2023',paragraphs([38])).
et_provenance_page('c167_2023_et_00038','et_ocs_167_2023',pages([24])).
et_clause_scope('c167_2023_et_00038','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00039','ET 6.2.3.3','6.2.3.3. Deverá possuir recursos de controle de permissão através de senhas, uma para inicializar os notebooks e outra para acesso a alterações das configurações do BIOS. MEMÓRIA').
clause_of('c167_2023_et_00039','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',39,'6.2.3.3. Deverá possuir recursos de controle de permissão através de senhas, uma para inicializar os notebooks e outra para acesso a alterações das configurações do BIOS. MEMÓRIA').
et_source_item('et_ocs_167_2023',39,'6.2.3.3').
et_source_location('et_ocs_167_2023',39,pages([24])).
et_specification('et_ocs_167_2023',39,'notebook_supply_and_warranty','documented_item','6.2.3.3. Deverá possuir recursos de controle de permissão através de senhas, uma para inicializar os notebooks e outra para acesso a alterações das configurações do BIOS. MEMÓRIA').
et_provenance('c167_2023_et_00039','et_ocs_167_2023',paragraphs([39])).
et_provenance_page('c167_2023_et_00039','et_ocs_167_2023',pages([24])).
et_clause_scope('c167_2023_et_00039','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00040','ET 6.3.1','6.3.1. Capacidade').
clause_of('c167_2023_et_00040','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',40,'6.3.1. Capacidade').
et_source_item('et_ocs_167_2023',40,'6.3.1').
et_source_location('et_ocs_167_2023',40,pages([24])).
et_specification('et_ocs_167_2023',40,'notebook_supply_and_warranty','documented_item','6.3.1. Capacidade').
et_provenance('c167_2023_et_00040','et_ocs_167_2023',paragraphs([40])).
et_provenance_page('c167_2023_et_00040','et_ocs_167_2023',pages([24])).
et_clause_scope('c167_2023_et_00040','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00041','ET 6.3.1.1','6.3.1.1. A memória RAM física instalada deverá ser de, no mínimo, 16 (dezesseis) GB.').
clause_of('c167_2023_et_00041','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',41,'6.3.1.1. A memória RAM física instalada deverá ser de, no mínimo, 16 (dezesseis) GB.').
et_source_item('et_ocs_167_2023',41,'6.3.1.1').
et_source_location('et_ocs_167_2023',41,pages([24])).
et_specification('et_ocs_167_2023',41,'notebook_supply_and_warranty','documented_item','6.3.1.1. A memória RAM física instalada deverá ser de, no mínimo, 16 (dezesseis) GB.').
et_provenance('c167_2023_et_00041','et_ocs_167_2023',paragraphs([41])).
et_provenance_page('c167_2023_et_00041','et_ocs_167_2023',pages([24])).
et_clause_scope('c167_2023_et_00041','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00042','ET 6.3.2','6.3.2. Tecnologia 6.3.3.A memória deverá ser do tipo DDR-4, com frequência de no mínimo 2.400 MHz.').
clause_of('c167_2023_et_00042','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',42,'6.3.2. Tecnologia 6.3.3.A memória deverá ser do tipo DDR-4, com frequência de no mínimo 2.400 MHz.').
et_source_item('et_ocs_167_2023',42,'6.3.2').
et_source_location('et_ocs_167_2023',42,pages([24])).
et_specification('et_ocs_167_2023',42,'notebook_supply_and_warranty','documented_item','6.3.2. Tecnologia 6.3.3.A memória deverá ser do tipo DDR-4, com frequência de no mínimo 2.400 MHz.').
et_provenance('c167_2023_et_00042','et_ocs_167_2023',paragraphs([42])).
et_provenance_page('c167_2023_et_00042','et_ocs_167_2023',pages([24])).
et_clause_scope('c167_2023_et_00042','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00043','ET 6.3.2','ARMAZENAMENTO INTERNO').
clause_of('c167_2023_et_00043','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',43,'ARMAZENAMENTO INTERNO').
et_source_item('et_ocs_167_2023',43,'pagina_25').
et_source_location('et_ocs_167_2023',43,pages([25])).
et_specification('et_ocs_167_2023',43,'notebook_supply_and_warranty','documented_item','ARMAZENAMENTO INTERNO').
et_provenance('c167_2023_et_00043','et_ocs_167_2023',paragraphs([43])).
et_provenance_page('c167_2023_et_00043','et_ocs_167_2023',pages([25])).
et_clause_scope('c167_2023_et_00043','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00044','ET 6.4.1','6.4.1. Unidade M.2 com interface PCIe NVMe (Non-Volatile Memory Express) e capacidade mínima de 256 GB (duzentos e cinquenta e seis gigabytes) em estado sólido (SSD);').
clause_of('c167_2023_et_00044','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',44,'6.4.1. Unidade M.2 com interface PCIe NVMe (Non-Volatile Memory Express) e capacidade mínima de 256 GB (duzentos e cinquenta e seis gigabytes) em estado sólido (SSD);').
et_source_item('et_ocs_167_2023',44,'6.4.1').
et_source_location('et_ocs_167_2023',44,pages([25])).
et_specification('et_ocs_167_2023',44,'notebook_supply_and_warranty','documented_item','6.4.1. Unidade M.2 com interface PCIe NVMe (Non-Volatile Memory Express) e capacidade mínima de 256 GB (duzentos e cinquenta e seis gigabytes) em estado sólido (SSD);').
et_provenance('c167_2023_et_00044','et_ocs_167_2023',paragraphs([44])).
et_provenance_page('c167_2023_et_00044','et_ocs_167_2023',pages([25])).
et_clause_scope('c167_2023_et_00044','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00045','ET 6.4.2','6.4.2. Desempenho mínimo: velocidade de leitura sequencial de 1500MB/s e velocidade de gravação sequencial de 800MB/s;').
clause_of('c167_2023_et_00045','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',45,'6.4.2. Desempenho mínimo: velocidade de leitura sequencial de 1500MB/s e velocidade de gravação sequencial de 800MB/s;').
et_source_item('et_ocs_167_2023',45,'6.4.2').
et_source_location('et_ocs_167_2023',45,pages([25])).
et_specification('et_ocs_167_2023',45,'notebook_supply_and_warranty','documented_item','6.4.2. Desempenho mínimo: velocidade de leitura sequencial de 1500MB/s e velocidade de gravação sequencial de 800MB/s;').
et_provenance('c167_2023_et_00045','et_ocs_167_2023',paragraphs([45])).
et_provenance_page('c167_2023_et_00045','et_ocs_167_2023',pages([25])).
et_clause_scope('c167_2023_et_00045','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00046','ET 6.4.3','6.4.3. Tempo médio entre falhas (MTBF) mínimo de: 1 (um) milhão de horas; INTERFACES DE REDE E CONECTIVIDADE').
clause_of('c167_2023_et_00046','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',46,'6.4.3. Tempo médio entre falhas (MTBF) mínimo de: 1 (um) milhão de horas; INTERFACES DE REDE E CONECTIVIDADE').
et_source_item('et_ocs_167_2023',46,'6.4.3').
et_source_location('et_ocs_167_2023',46,pages([25])).
et_specification('et_ocs_167_2023',46,'notebook_supply_and_warranty','documented_item','6.4.3. Tempo médio entre falhas (MTBF) mínimo de: 1 (um) milhão de horas; INTERFACES DE REDE E CONECTIVIDADE').
et_provenance('c167_2023_et_00046','et_ocs_167_2023',paragraphs([46])).
et_provenance_page('c167_2023_et_00046','et_ocs_167_2023',pages([25])).
et_clause_scope('c167_2023_et_00046','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00047','ET 6.5.1','6.5.1. Rede cabeada (LAN)').
clause_of('c167_2023_et_00047','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',47,'6.5.1. Rede cabeada (LAN)').
et_source_item('et_ocs_167_2023',47,'6.5.1').
et_source_location('et_ocs_167_2023',47,pages([25])).
et_specification('et_ocs_167_2023',47,'notebook_supply_and_warranty','documented_item','6.5.1. Rede cabeada (LAN)').
et_provenance('c167_2023_et_00047','et_ocs_167_2023',paragraphs([47])).
et_provenance_page('c167_2023_et_00047','et_ocs_167_2023',pages([25])).
et_clause_scope('c167_2023_et_00047','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00048','ET 6.5.1.1','6.5.1.1. A interface de rede cabeada deve ser compatível com redes Gigabit Ethernet (1000 Mb/s), no padrão 1000BASE-T, com conectores RJ-45 e com capacidade de autonegociação e auto-sense. Será aceito adaptador RJ45 para porta miniRJ45, desde que mantenha as funcionalidades exigidas para a interface.').
clause_of('c167_2023_et_00048','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',48,'6.5.1.1. A interface de rede cabeada deve ser compatível com redes Gigabit Ethernet (1000 Mb/s), no padrão 1000BASE-T, com conectores RJ-45 e com capacidade de autonegociação e auto-sense. Será aceito adaptador RJ45 para porta miniRJ45, desde que mantenha as funcionalidades exigidas para a interface.').
et_source_item('et_ocs_167_2023',48,'6.5.1.1').
et_source_location('et_ocs_167_2023',48,pages([25])).
et_specification('et_ocs_167_2023',48,'notebook_supply_and_warranty','documented_item','6.5.1.1. A interface de rede cabeada deve ser compatível com redes Gigabit Ethernet (1000 Mb/s), no padrão 1000BASE-T, com conectores RJ-45 e com capacidade de autonegociação e auto-sense. Será aceito adaptador RJ45 para porta miniRJ45, desde que mantenha as funcionalidades exigidas para a interface.').
et_provenance('c167_2023_et_00048','et_ocs_167_2023',paragraphs([48])).
et_provenance_page('c167_2023_et_00048','et_ocs_167_2023',pages([25])).
et_clause_scope('c167_2023_et_00048','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00049','ET 6.5.1.2','6.5.1.2. Deve suportar tráfego multicast à taxa mínima de 10Mb/s').
clause_of('c167_2023_et_00049','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',49,'6.5.1.2. Deve suportar tráfego multicast à taxa mínima de 10Mb/s').
et_source_item('et_ocs_167_2023',49,'6.5.1.2').
et_source_location('et_ocs_167_2023',49,pages([25])).
et_specification('et_ocs_167_2023',49,'notebook_supply_and_warranty','documented_item','6.5.1.2. Deve suportar tráfego multicast à taxa mínima de 10Mb/s').
et_provenance('c167_2023_et_00049','et_ocs_167_2023',paragraphs([49])).
et_provenance_page('c167_2023_et_00049','et_ocs_167_2023',pages([25])).
et_clause_scope('c167_2023_et_00049','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00050','ET 6.5.2','6.5.2. Rede sem fio (WLAN) O notebook deverá possuir dispositivo wireless integrado dual band (2,4GHz e 5GHz), com suporte aos padrões IEEE 802.11 n/ac/ax.').
clause_of('c167_2023_et_00050','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',50,'6.5.2. Rede sem fio (WLAN) O notebook deverá possuir dispositivo wireless integrado dual band (2,4GHz e 5GHz), com suporte aos padrões IEEE 802.11 n/ac/ax.').
et_source_item('et_ocs_167_2023',50,'6.5.2').
et_source_location('et_ocs_167_2023',50,pages([25])).
et_specification('et_ocs_167_2023',50,'notebook_supply_and_warranty','documented_item','6.5.2. Rede sem fio (WLAN) O notebook deverá possuir dispositivo wireless integrado dual band (2,4GHz e 5GHz), com suporte aos padrões IEEE 802.11 n/ac/ax.').
et_provenance('c167_2023_et_00050','et_ocs_167_2023',paragraphs([50])).
et_provenance_page('c167_2023_et_00050','et_ocs_167_2023',pages([25])).
et_clause_scope('c167_2023_et_00050','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00051','ET 6.5.3','6.5.3. Bluetooth').
clause_of('c167_2023_et_00051','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',51,'6.5.3. Bluetooth').
et_source_item('et_ocs_167_2023',51,'6.5.3').
et_source_location('et_ocs_167_2023',51,pages([25])).
et_specification('et_ocs_167_2023',51,'notebook_supply_and_warranty','documented_item','6.5.3. Bluetooth').
et_provenance('c167_2023_et_00051','et_ocs_167_2023',paragraphs([51])).
et_provenance_page('c167_2023_et_00051','et_ocs_167_2023',pages([25])).
et_clause_scope('c167_2023_et_00051','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00052','ET 6.5.3.1','6.5.3.1. O notebook deverá possuir interface Bluetooth integrada, na versão 4.0 (BLE) ou superior.').
clause_of('c167_2023_et_00052','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',52,'6.5.3.1. O notebook deverá possuir interface Bluetooth integrada, na versão 4.0 (BLE) ou superior.').
et_source_item('et_ocs_167_2023',52,'6.5.3.1').
et_source_location('et_ocs_167_2023',52,pages([25])).
et_specification('et_ocs_167_2023',52,'notebook_supply_and_warranty','documented_item','6.5.3.1. O notebook deverá possuir interface Bluetooth integrada, na versão 4.0 (BLE) ou superior.').
et_provenance('c167_2023_et_00052','et_ocs_167_2023',paragraphs([52])).
et_provenance_page('c167_2023_et_00052','et_ocs_167_2023',pages([25])).
et_clause_scope('c167_2023_et_00052','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00053','ET 6.5.4','6.5.4. Portas USB').
clause_of('c167_2023_et_00053','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',53,'6.5.4. Portas USB').
et_source_item('et_ocs_167_2023',53,'6.5.4').
et_source_location('et_ocs_167_2023',53,pages([25])).
et_specification('et_ocs_167_2023',53,'notebook_supply_and_warranty','documented_item','6.5.4. Portas USB').
et_provenance('c167_2023_et_00053','et_ocs_167_2023',paragraphs([53])).
et_provenance_page('c167_2023_et_00053','et_ocs_167_2023',pages([25])).
et_clause_scope('c167_2023_et_00053','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00054','ET 6.5.4.1','6.5.4.1. O notebook deverá possuir pelo menos 3 (três) portas USB, sendo ao menos:').
clause_of('c167_2023_et_00054','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',54,'6.5.4.1. O notebook deverá possuir pelo menos 3 (três) portas USB, sendo ao menos:').
et_source_item('et_ocs_167_2023',54,'6.5.4.1').
et_source_location('et_ocs_167_2023',54,pages([25])).
et_specification('et_ocs_167_2023',54,'notebook_supply_and_warranty','documented_item','6.5.4.1. O notebook deverá possuir pelo menos 3 (três) portas USB, sendo ao menos:').
et_provenance('c167_2023_et_00054','et_ocs_167_2023',paragraphs([54])).
et_provenance_page('c167_2023_et_00054','et_ocs_167_2023',pages([25])).
et_clause_scope('c167_2023_et_00054','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00055','ET 6.5.4.2','6.5.4.2. 1 (um) conector USB tipo C capaz de transferir dados, vídeo e carregar o equipamento através da conexão de uma dock station.').
clause_of('c167_2023_et_00055','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',55,'6.5.4.2. 1 (um) conector USB tipo C capaz de transferir dados, vídeo e carregar o equipamento através da conexão de uma dock station.').
et_source_item('et_ocs_167_2023',55,'6.5.4.2').
et_source_location('et_ocs_167_2023',55,pages([25])).
et_specification('et_ocs_167_2023',55,'notebook_supply_and_warranty','documented_item','6.5.4.2. 1 (um) conector USB tipo C capaz de transferir dados, vídeo e carregar o equipamento através da conexão de uma dock station.').
et_provenance('c167_2023_et_00055','et_ocs_167_2023',paragraphs([55])).
et_provenance_page('c167_2023_et_00055','et_ocs_167_2023',pages([25])).
et_clause_scope('c167_2023_et_00055','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00056','ET 6.5.4.3','6.5.4.3. 1 (uma) porta Tipo A versão 3.1 ou superior.').
clause_of('c167_2023_et_00056','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',56,'6.5.4.3. 1 (uma) porta Tipo A versão 3.1 ou superior.').
et_source_item('et_ocs_167_2023',56,'6.5.4.3').
et_source_location('et_ocs_167_2023',56,pages([25])).
et_specification('et_ocs_167_2023',56,'notebook_supply_and_warranty','documented_item','6.5.4.3. 1 (uma) porta Tipo A versão 3.1 ou superior.').
et_provenance('c167_2023_et_00056','et_ocs_167_2023',paragraphs([56])).
et_provenance_page('c167_2023_et_00056','et_ocs_167_2023',pages([25])).
et_clause_scope('c167_2023_et_00056','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00057','ET 6.5.4.4','6.5.4.4. 1 (uma) porta Tipo A versão 2.0 ou superior.').
clause_of('c167_2023_et_00057','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',57,'6.5.4.4. 1 (uma) porta Tipo A versão 2.0 ou superior.').
et_source_item('et_ocs_167_2023',57,'6.5.4.4').
et_source_location('et_ocs_167_2023',57,pages([25])).
et_specification('et_ocs_167_2023',57,'notebook_supply_and_warranty','documented_item','6.5.4.4. 1 (uma) porta Tipo A versão 2.0 ou superior.').
et_provenance('c167_2023_et_00057','et_ocs_167_2023',paragraphs([57])).
et_provenance_page('c167_2023_et_00057','et_ocs_167_2023',pages([25])).
et_clause_scope('c167_2023_et_00057','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00058','ET 6.5.5','6.5.5. Conectores de vídeo').
clause_of('c167_2023_et_00058','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',58,'6.5.5. Conectores de vídeo').
et_source_item('et_ocs_167_2023',58,'6.5.5').
et_source_location('et_ocs_167_2023',58,pages([25])).
et_specification('et_ocs_167_2023',58,'notebook_supply_and_warranty','documented_item','6.5.5. Conectores de vídeo').
et_provenance('c167_2023_et_00058','et_ocs_167_2023',paragraphs([58])).
et_provenance_page('c167_2023_et_00058','et_ocs_167_2023',pages([25])).
et_clause_scope('c167_2023_et_00058','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00059','ET 6.5.5.1','6.5.5.1. O notebook deverá possuir uma porta HDMI para conexão a monitor externo. MONITOR').
clause_of('c167_2023_et_00059','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',59,'6.5.5.1. O notebook deverá possuir uma porta HDMI para conexão a monitor externo. MONITOR').
et_source_item('et_ocs_167_2023',59,'6.5.5.1').
et_source_location('et_ocs_167_2023',59,pages([25])).
et_specification('et_ocs_167_2023',59,'notebook_supply_and_warranty','documented_item','6.5.5.1. O notebook deverá possuir uma porta HDMI para conexão a monitor externo. MONITOR').
et_provenance('c167_2023_et_00059','et_ocs_167_2023',paragraphs([59])).
et_provenance_page('c167_2023_et_00059','et_ocs_167_2023',pages([25])).
et_clause_scope('c167_2023_et_00059','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00060','ET 6.6.1','6.6.1. Tamanho').
clause_of('c167_2023_et_00060','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',60,'6.6.1. Tamanho').
et_source_item('et_ocs_167_2023',60,'6.6.1').
et_source_location('et_ocs_167_2023',60,pages([25])).
et_specification('et_ocs_167_2023',60,'notebook_supply_and_warranty','documented_item','6.6.1. Tamanho').
et_provenance('c167_2023_et_00060','et_ocs_167_2023',paragraphs([60])).
et_provenance_page('c167_2023_et_00060','et_ocs_167_2023',pages([25])).
et_clause_scope('c167_2023_et_00060','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00061','ET 6.6.1.1','6.6.1.1. Mínimo de 12,5’’ (doze polegadas e meia) e máximo de 14,5’’ (catorze polegadas e meia).').
clause_of('c167_2023_et_00061','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',61,'6.6.1.1. Mínimo de 12,5’’ (doze polegadas e meia) e máximo de 14,5’’ (catorze polegadas e meia).').
et_source_item('et_ocs_167_2023',61,'6.6.1.1').
et_source_location('et_ocs_167_2023',61,pages([26])).
et_specification('et_ocs_167_2023',61,'notebook_supply_and_warranty','documented_item','6.6.1.1. Mínimo de 12,5’’ (doze polegadas e meia) e máximo de 14,5’’ (catorze polegadas e meia).').
et_provenance('c167_2023_et_00061','et_ocs_167_2023',paragraphs([61])).
et_provenance_page('c167_2023_et_00061','et_ocs_167_2023',pages([26])).
et_clause_scope('c167_2023_et_00061','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00062','ET 6.6.2','6.6.2. Resolução do monitor').
clause_of('c167_2023_et_00062','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',62,'6.6.2. Resolução do monitor').
et_source_item('et_ocs_167_2023',62,'6.6.2').
et_source_location('et_ocs_167_2023',62,pages([26])).
et_specification('et_ocs_167_2023',62,'notebook_supply_and_warranty','documented_item','6.6.2. Resolução do monitor').
et_provenance('c167_2023_et_00062','et_ocs_167_2023',paragraphs([62])).
et_provenance_page('c167_2023_et_00062','et_ocs_167_2023',pages([26])).
et_clause_scope('c167_2023_et_00062','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00063','ET 6.6.2.1','6.6.2.1. Resolução mínima de 1920x1080 (Full HD).').
clause_of('c167_2023_et_00063','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',63,'6.6.2.1. Resolução mínima de 1920x1080 (Full HD).').
et_source_item('et_ocs_167_2023',63,'6.6.2.1').
et_source_location('et_ocs_167_2023',63,pages([26])).
et_specification('et_ocs_167_2023',63,'notebook_supply_and_warranty','documented_item','6.6.2.1. Resolução mínima de 1920x1080 (Full HD).').
et_provenance('c167_2023_et_00063','et_ocs_167_2023',paragraphs([63])).
et_provenance_page('c167_2023_et_00063','et_ocs_167_2023',pages([26])).
et_clause_scope('c167_2023_et_00063','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00064','ET 6.6.2.2','6.6.2.2. Taxa de atualização mínima de 60 Hz. INTERFACE DE VÍDEO').
clause_of('c167_2023_et_00064','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',64,'6.6.2.2. Taxa de atualização mínima de 60 Hz. INTERFACE DE VÍDEO').
et_source_item('et_ocs_167_2023',64,'6.6.2.2').
et_source_location('et_ocs_167_2023',64,pages([26])).
et_specification('et_ocs_167_2023',64,'notebook_supply_and_warranty','documented_item','6.6.2.2. Taxa de atualização mínima de 60 Hz. INTERFACE DE VÍDEO').
et_provenance('c167_2023_et_00064','et_ocs_167_2023',paragraphs([64])).
et_provenance_page('c167_2023_et_00064','et_ocs_167_2023',pages([26])).
et_clause_scope('c167_2023_et_00064','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00065','ET 6.7.1','6.7.1. Placa de vídeo').
clause_of('c167_2023_et_00065','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',65,'6.7.1. Placa de vídeo').
et_source_item('et_ocs_167_2023',65,'6.7.1').
et_source_location('et_ocs_167_2023',65,pages([26])).
et_specification('et_ocs_167_2023',65,'notebook_supply_and_warranty','documented_item','6.7.1. Placa de vídeo').
et_provenance('c167_2023_et_00065','et_ocs_167_2023',paragraphs([65])).
et_provenance_page('c167_2023_et_00065','et_ocs_167_2023',pages([26])).
et_clause_scope('c167_2023_et_00065','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00066','ET 6.7.1.1','6.7.1.1. Serão aceitos notebooks com placa de vídeo dedicada, integrada à placa mãe ou cujo processador principal tenha processador gráfico integrado.').
clause_of('c167_2023_et_00066','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',66,'6.7.1.1. Serão aceitos notebooks com placa de vídeo dedicada, integrada à placa mãe ou cujo processador principal tenha processador gráfico integrado.').
et_source_item('et_ocs_167_2023',66,'6.7.1.1').
et_source_location('et_ocs_167_2023',66,pages([26])).
et_specification('et_ocs_167_2023',66,'notebook_supply_and_warranty','documented_item','6.7.1.1. Serão aceitos notebooks com placa de vídeo dedicada, integrada à placa mãe ou cujo processador principal tenha processador gráfico integrado.').
et_provenance('c167_2023_et_00066','et_ocs_167_2023',paragraphs([66])).
et_provenance_page('c167_2023_et_00066','et_ocs_167_2023',pages([26])).
et_clause_scope('c167_2023_et_00066','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00067','ET 6.7.2','6.7.2. Resolução da placa de vídeo').
clause_of('c167_2023_et_00067','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',67,'6.7.2. Resolução da placa de vídeo').
et_source_item('et_ocs_167_2023',67,'6.7.2').
et_source_location('et_ocs_167_2023',67,pages([26])).
et_specification('et_ocs_167_2023',67,'notebook_supply_and_warranty','documented_item','6.7.2. Resolução da placa de vídeo').
et_provenance('c167_2023_et_00067','et_ocs_167_2023',paragraphs([67])).
et_provenance_page('c167_2023_et_00067','et_ocs_167_2023',pages([26])).
et_clause_scope('c167_2023_et_00067','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00068','ET 6.7.2.1','6.7.2.1. A interface de vídeo deverá ser capaz de fornecer para um monitor externo (HDMI) resolução mínima de 1920x1080 com qualidade de cor de 32 bpp (trinta e dois bits por pixel), e taxa de atualização de, pelo menos, 60 Hz.').
clause_of('c167_2023_et_00068','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',68,'6.7.2.1. A interface de vídeo deverá ser capaz de fornecer para um monitor externo (HDMI) resolução mínima de 1920x1080 com qualidade de cor de 32 bpp (trinta e dois bits por pixel), e taxa de atualização de, pelo menos, 60 Hz.').
et_source_item('et_ocs_167_2023',68,'6.7.2.1').
et_source_location('et_ocs_167_2023',68,pages([26])).
et_specification('et_ocs_167_2023',68,'notebook_supply_and_warranty','documented_item','6.7.2.1. A interface de vídeo deverá ser capaz de fornecer para um monitor externo (HDMI) resolução mínima de 1920x1080 com qualidade de cor de 32 bpp (trinta e dois bits por pixel), e taxa de atualização de, pelo menos, 60 Hz.').
et_provenance('c167_2023_et_00068','et_ocs_167_2023',paragraphs([68])).
et_provenance_page('c167_2023_et_00068','et_ocs_167_2023',pages([26])).
et_clause_scope('c167_2023_et_00068','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00069','ET 6.7.3','6.7.3. Memória da placa de vídeo').
clause_of('c167_2023_et_00069','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',69,'6.7.3. Memória da placa de vídeo').
et_source_item('et_ocs_167_2023',69,'6.7.3').
et_source_location('et_ocs_167_2023',69,pages([26])).
et_specification('et_ocs_167_2023',69,'notebook_supply_and_warranty','documented_item','6.7.3. Memória da placa de vídeo').
et_provenance('c167_2023_et_00069','et_ocs_167_2023',paragraphs([69])).
et_provenance_page('c167_2023_et_00069','et_ocs_167_2023',pages([26])).
et_clause_scope('c167_2023_et_00069','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00070','ET 6.7.3.1','6.7.3.1. A interface de vídeo deverá ser capaz de utilizar sob demanda, no mínimo, 1GB (um gigabyte) de memória, podendo ser utilizada a memória principal através de alocação dinâmica. MULTIMÍDIA').
clause_of('c167_2023_et_00070','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',70,'6.7.3.1. A interface de vídeo deverá ser capaz de utilizar sob demanda, no mínimo, 1GB (um gigabyte) de memória, podendo ser utilizada a memória principal através de alocação dinâmica. MULTIMÍDIA').
et_source_item('et_ocs_167_2023',70,'6.7.3.1').
et_source_location('et_ocs_167_2023',70,pages([26])).
et_specification('et_ocs_167_2023',70,'notebook_supply_and_warranty','documented_item','6.7.3.1. A interface de vídeo deverá ser capaz de utilizar sob demanda, no mínimo, 1GB (um gigabyte) de memória, podendo ser utilizada a memória principal através de alocação dinâmica. MULTIMÍDIA').
et_provenance('c167_2023_et_00070','et_ocs_167_2023',paragraphs([70])).
et_provenance_page('c167_2023_et_00070','et_ocs_167_2023',pages([26])).
et_clause_scope('c167_2023_et_00070','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00071','ET 6.8.1','6.8.1. Entrada e saída de Áudio').
clause_of('c167_2023_et_00071','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',71,'6.8.1. Entrada e saída de Áudio').
et_source_item('et_ocs_167_2023',71,'6.8.1').
et_source_location('et_ocs_167_2023',71,pages([26])).
et_specification('et_ocs_167_2023',71,'notebook_supply_and_warranty','documented_item','6.8.1. Entrada e saída de Áudio').
et_provenance('c167_2023_et_00071','et_ocs_167_2023',paragraphs([71])).
et_provenance_page('c167_2023_et_00071','et_ocs_167_2023',pages([26])).
et_clause_scope('c167_2023_et_00071','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00072','ET 6.8.1.1','6.8.1.1. O notebook deverá possuir entrada para microfone e saída para fone de ouvido em um conector P2 do tipo “combo”.').
clause_of('c167_2023_et_00072','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',72,'6.8.1.1. O notebook deverá possuir entrada para microfone e saída para fone de ouvido em um conector P2 do tipo “combo”.').
et_source_item('et_ocs_167_2023',72,'6.8.1.1').
et_source_location('et_ocs_167_2023',72,pages([26])).
et_specification('et_ocs_167_2023',72,'notebook_supply_and_warranty','documented_item','6.8.1.1. O notebook deverá possuir entrada para microfone e saída para fone de ouvido em um conector P2 do tipo “combo”.').
et_provenance('c167_2023_et_00072','et_ocs_167_2023',paragraphs([72])).
et_provenance_page('c167_2023_et_00072','et_ocs_167_2023',pages([26])).
et_clause_scope('c167_2023_et_00072','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00073','ET 6.8.2','6.8.2. Alto-falantes e microfone').
clause_of('c167_2023_et_00073','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',73,'6.8.2. Alto-falantes e microfone').
et_source_item('et_ocs_167_2023',73,'6.8.2').
et_source_location('et_ocs_167_2023',73,pages([26])).
et_specification('et_ocs_167_2023',73,'notebook_supply_and_warranty','documented_item','6.8.2. Alto-falantes e microfone').
et_provenance('c167_2023_et_00073','et_ocs_167_2023',paragraphs([73])).
et_provenance_page('c167_2023_et_00073','et_ocs_167_2023',pages([26])).
et_clause_scope('c167_2023_et_00073','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00074','ET 6.8.2.1','6.8.2.1. O notebook deverá possuir alto-falantes estéreo e microfone embutido.').
clause_of('c167_2023_et_00074','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',74,'6.8.2.1. O notebook deverá possuir alto-falantes estéreo e microfone embutido.').
et_source_item('et_ocs_167_2023',74,'6.8.2.1').
et_source_location('et_ocs_167_2023',74,pages([26])).
et_specification('et_ocs_167_2023',74,'notebook_supply_and_warranty','documented_item','6.8.2.1. O notebook deverá possuir alto-falantes estéreo e microfone embutido.').
et_provenance('c167_2023_et_00074','et_ocs_167_2023',paragraphs([74])).
et_provenance_page('c167_2023_et_00074','et_ocs_167_2023',pages([26])).
et_clause_scope('c167_2023_et_00074','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00075','ET 6.8.3','6.8.3. Controladora de som').
clause_of('c167_2023_et_00075','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',75,'6.8.3. Controladora de som').
et_source_item('et_ocs_167_2023',75,'6.8.3').
et_source_location('et_ocs_167_2023',75,pages([26])).
et_specification('et_ocs_167_2023',75,'notebook_supply_and_warranty','documented_item','6.8.3. Controladora de som').
et_provenance('c167_2023_et_00075','et_ocs_167_2023',paragraphs([75])).
et_provenance_page('c167_2023_et_00075','et_ocs_167_2023',pages([26])).
et_clause_scope('c167_2023_et_00075','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00076','ET 6.8.3.1','6.8.3.1. O notebook deverá possuir controladora de áudio estéreo de alta definição (High Definition) com taxa mínima de 16 (dezesseis) bits.').
clause_of('c167_2023_et_00076','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',76,'6.8.3.1. O notebook deverá possuir controladora de áudio estéreo de alta definição (High Definition) com taxa mínima de 16 (dezesseis) bits.').
et_source_item('et_ocs_167_2023',76,'6.8.3.1').
et_source_location('et_ocs_167_2023',76,pages([26])).
et_specification('et_ocs_167_2023',76,'notebook_supply_and_warranty','documented_item','6.8.3.1. O notebook deverá possuir controladora de áudio estéreo de alta definição (High Definition) com taxa mínima de 16 (dezesseis) bits.').
et_provenance('c167_2023_et_00076','et_ocs_167_2023',paragraphs([76])).
et_provenance_page('c167_2023_et_00076','et_ocs_167_2023',pages([26])).
et_clause_scope('c167_2023_et_00076','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00077','ET 6.8.4','6.8.4. Câmera de vídeo').
clause_of('c167_2023_et_00077','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',77,'6.8.4. Câmera de vídeo').
et_source_item('et_ocs_167_2023',77,'6.8.4').
et_source_location('et_ocs_167_2023',77,pages([26])).
et_specification('et_ocs_167_2023',77,'notebook_supply_and_warranty','documented_item','6.8.4. Câmera de vídeo').
et_provenance('c167_2023_et_00077','et_ocs_167_2023',paragraphs([77])).
et_provenance_page('c167_2023_et_00077','et_ocs_167_2023',pages([26])).
et_clause_scope('c167_2023_et_00077','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00078','ET 6.8.4.1','6.8.4.1. O notebook deverá possuir câmera de vídeo integrada (web cam) com resolução mínima de 720p. COMPONENTES DE ENTRADA E SAÍDA').
clause_of('c167_2023_et_00078','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',78,'6.8.4.1. O notebook deverá possuir câmera de vídeo integrada (web cam) com resolução mínima de 720p. COMPONENTES DE ENTRADA E SAÍDA').
et_source_item('et_ocs_167_2023',78,'6.8.4.1').
et_source_location('et_ocs_167_2023',78,pages([26])).
et_specification('et_ocs_167_2023',78,'notebook_supply_and_warranty','documented_item','6.8.4.1. O notebook deverá possuir câmera de vídeo integrada (web cam) com resolução mínima de 720p. COMPONENTES DE ENTRADA E SAÍDA').
et_provenance('c167_2023_et_00078','et_ocs_167_2023',paragraphs([78])).
et_provenance_page('c167_2023_et_00078','et_ocs_167_2023',pages([26])).
et_clause_scope('c167_2023_et_00078','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00079','ET 6.9.1','6.9.1. Teclado').
clause_of('c167_2023_et_00079','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',79,'6.9.1. Teclado').
et_source_item('et_ocs_167_2023',79,'6.9.1').
et_source_location('et_ocs_167_2023',79,pages([26])).
et_specification('et_ocs_167_2023',79,'notebook_supply_and_warranty','documented_item','6.9.1. Teclado').
et_provenance('c167_2023_et_00079','et_ocs_167_2023',paragraphs([79])).
et_provenance_page('c167_2023_et_00079','et_ocs_167_2023',pages([26])).
et_clause_scope('c167_2023_et_00079','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00080','ET 6.9.1.1','6.9.1.1. O teclado deverá ser do tipo QWERTY, padrão ABNT-2.').
clause_of('c167_2023_et_00080','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',80,'6.9.1.1. O teclado deverá ser do tipo QWERTY, padrão ABNT-2.').
et_source_item('et_ocs_167_2023',80,'6.9.1.1').
et_source_location('et_ocs_167_2023',80,pages([26])).
et_specification('et_ocs_167_2023',80,'notebook_supply_and_warranty','documented_item','6.9.1.1. O teclado deverá ser do tipo QWERTY, padrão ABNT-2.').
et_provenance('c167_2023_et_00080','et_ocs_167_2023',paragraphs([80])).
et_provenance_page('c167_2023_et_00080','et_ocs_167_2023',pages([26])).
et_clause_scope('c167_2023_et_00080','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00081','ET 6.9.1.2','6.9.1.2. A impressão sobre as teclas deverá ser do tipo permanente, não podendo apresentar desgaste por abrasão ou uso prolongado.').
clause_of('c167_2023_et_00081','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',81,'6.9.1.2. A impressão sobre as teclas deverá ser do tipo permanente, não podendo apresentar desgaste por abrasão ou uso prolongado.').
et_source_item('et_ocs_167_2023',81,'6.9.1.2').
et_source_location('et_ocs_167_2023',81,pages([27])).
et_specification('et_ocs_167_2023',81,'notebook_supply_and_warranty','documented_item','6.9.1.2. A impressão sobre as teclas deverá ser do tipo permanente, não podendo apresentar desgaste por abrasão ou uso prolongado.').
et_provenance('c167_2023_et_00081','et_ocs_167_2023',paragraphs([81])).
et_provenance_page('c167_2023_et_00081','et_ocs_167_2023',pages([27])).
et_clause_scope('c167_2023_et_00081','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00082','ET 6.9.1.3','6.9.1.3. O teclado deverá possuir sistema de proteção contra derramamento de líquidos.').
clause_of('c167_2023_et_00082','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',82,'6.9.1.3. O teclado deverá possuir sistema de proteção contra derramamento de líquidos.').
et_source_item('et_ocs_167_2023',82,'6.9.1.3').
et_source_location('et_ocs_167_2023',82,pages([27])).
et_specification('et_ocs_167_2023',82,'notebook_supply_and_warranty','documented_item','6.9.1.3. O teclado deverá possuir sistema de proteção contra derramamento de líquidos.').
et_provenance('c167_2023_et_00082','et_ocs_167_2023',paragraphs([82])).
et_provenance_page('c167_2023_et_00082','et_ocs_167_2023',pages([27])).
et_clause_scope('c167_2023_et_00082','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00083','ET 6.9.2','6.9.2. Mouse integrado').
clause_of('c167_2023_et_00083','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',83,'6.9.2. Mouse integrado').
et_source_item('et_ocs_167_2023',83,'6.9.2').
et_source_location('et_ocs_167_2023',83,pages([27])).
et_specification('et_ocs_167_2023',83,'notebook_supply_and_warranty','documented_item','6.9.2. Mouse integrado').
et_provenance('c167_2023_et_00083','et_ocs_167_2023',paragraphs([83])).
et_provenance_page('c167_2023_et_00083','et_ocs_167_2023',pages([27])).
et_clause_scope('c167_2023_et_00083','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00084','ET 6.9.2.1','6.9.2.1. O notebook deverá possuir um mouse integrado do tipo touchpad, com resolução mínima de 290 dpi (duzentos e noventa dots per inch) na horizontal e 290 (duzentos e noventa dots per inch) dpi na vertical. SEGURANÇA').
clause_of('c167_2023_et_00084','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',84,'6.9.2.1. O notebook deverá possuir um mouse integrado do tipo touchpad, com resolução mínima de 290 dpi (duzentos e noventa dots per inch) na horizontal e 290 (duzentos e noventa dots per inch) dpi na vertical. SEGURANÇA').
et_source_item('et_ocs_167_2023',84,'6.9.2.1').
et_source_location('et_ocs_167_2023',84,pages([27])).
et_specification('et_ocs_167_2023',84,'notebook_supply_and_warranty','documented_item','6.9.2.1. O notebook deverá possuir um mouse integrado do tipo touchpad, com resolução mínima de 290 dpi (duzentos e noventa dots per inch) na horizontal e 290 (duzentos e noventa dots per inch) dpi na vertical. SEGURANÇA').
et_provenance('c167_2023_et_00084','et_ocs_167_2023',paragraphs([84])).
et_provenance_page('c167_2023_et_00084','et_ocs_167_2023',pages([27])).
et_clause_scope('c167_2023_et_00084','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00085','ET 6.10.1','6.10.1. Chip TPM').
clause_of('c167_2023_et_00085','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',85,'6.10.1. Chip TPM').
et_source_item('et_ocs_167_2023',85,'6.10.1').
et_source_location('et_ocs_167_2023',85,pages([27])).
et_specification('et_ocs_167_2023',85,'notebook_supply_and_warranty','documented_item','6.10.1. Chip TPM').
et_provenance('c167_2023_et_00085','et_ocs_167_2023',paragraphs([85])).
et_provenance_page('c167_2023_et_00085','et_ocs_167_2023',pages([27])).
et_clause_scope('c167_2023_et_00085','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00086','ET 6.10.2','6.10.2. Deverá possuir chip de segurança Trusted Platform Module (TPM) soldado à placa mãe configurável no BIOS. O chip TPM fornecido deve ser no mínimo da versão 2.0. Devem ser fornecidos todos os drivers necessários à utilização do chip TPM. Não serão aceitos equipamentos com TPM implementados por firmware (fTPM).').
clause_of('c167_2023_et_00086','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',86,'6.10.2. Deverá possuir chip de segurança Trusted Platform Module (TPM) soldado à placa mãe configurável no BIOS. O chip TPM fornecido deve ser no mínimo da versão 2.0. Devem ser fornecidos todos os drivers necessários à utilização do chip TPM. Não serão aceitos equipamentos com TPM implementados por firmware (fTPM).').
et_source_item('et_ocs_167_2023',86,'6.10.2').
et_source_location('et_ocs_167_2023',86,pages([27])).
et_specification('et_ocs_167_2023',86,'notebook_supply_and_warranty','documented_item','6.10.2. Deverá possuir chip de segurança Trusted Platform Module (TPM) soldado à placa mãe configurável no BIOS. O chip TPM fornecido deve ser no mínimo da versão 2.0. Devem ser fornecidos todos os drivers necessários à utilização do chip TPM. Não serão aceitos equipamentos com TPM implementados por firmware (fTPM).').
et_provenance('c167_2023_et_00086','et_ocs_167_2023',paragraphs([86])).
et_provenance_page('c167_2023_et_00086','et_ocs_167_2023',pages([27])).
et_clause_scope('c167_2023_et_00086','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00087','ET 6.10.3','6.10.3. Leitor biométrico').
clause_of('c167_2023_et_00087','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',87,'6.10.3. Leitor biométrico').
et_source_item('et_ocs_167_2023',87,'6.10.3').
et_source_location('et_ocs_167_2023',87,pages([27])).
et_specification('et_ocs_167_2023',87,'notebook_supply_and_warranty','documented_item','6.10.3. Leitor biométrico').
et_provenance('c167_2023_et_00087','et_ocs_167_2023',paragraphs([87])).
et_provenance_page('c167_2023_et_00087','et_ocs_167_2023',pages([27])).
et_clause_scope('c167_2023_et_00087','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00088','ET 6.10.3.1','6.10.3.1. O notebook deverá possuir um leitor de impressão digital integrado para autenticação do usuário.').
clause_of('c167_2023_et_00088','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',88,'6.10.3.1. O notebook deverá possuir um leitor de impressão digital integrado para autenticação do usuário.').
et_source_item('et_ocs_167_2023',88,'6.10.3.1').
et_source_location('et_ocs_167_2023',88,pages([27])).
et_specification('et_ocs_167_2023',88,'notebook_supply_and_warranty','documented_item','6.10.3.1. O notebook deverá possuir um leitor de impressão digital integrado para autenticação do usuário.').
et_provenance('c167_2023_et_00088','et_ocs_167_2023',paragraphs([88])).
et_provenance_page('c167_2023_et_00088','et_ocs_167_2023',pages([27])).
et_clause_scope('c167_2023_et_00088','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00089','ET 6.10.4','6.10.4. Tranca física').
clause_of('c167_2023_et_00089','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',89,'6.10.4. Tranca física').
et_source_item('et_ocs_167_2023',89,'6.10.4').
et_source_location('et_ocs_167_2023',89,pages([27])).
et_specification('et_ocs_167_2023',89,'notebook_supply_and_warranty','documented_item','6.10.4. Tranca física').
et_provenance('c167_2023_et_00089','et_ocs_167_2023',paragraphs([89])).
et_provenance_page('c167_2023_et_00089','et_ocs_167_2023',pages([27])).
et_clause_scope('c167_2023_et_00089','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00090','ET 6.10.4.1','6.10.4.1. O notebook deverá possuir um orifício para conexão com tranca física do tipo Kensington ou similar. ALIMENTAÇÃO').
clause_of('c167_2023_et_00090','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',90,'6.10.4.1. O notebook deverá possuir um orifício para conexão com tranca física do tipo Kensington ou similar. ALIMENTAÇÃO').
et_source_item('et_ocs_167_2023',90,'6.10.4.1').
et_source_location('et_ocs_167_2023',90,pages([27])).
et_specification('et_ocs_167_2023',90,'notebook_supply_and_warranty','documented_item','6.10.4.1. O notebook deverá possuir um orifício para conexão com tranca física do tipo Kensington ou similar. ALIMENTAÇÃO').
et_provenance('c167_2023_et_00090','et_ocs_167_2023',paragraphs([90])).
et_provenance_page('c167_2023_et_00090','et_ocs_167_2023',pages([27])).
et_clause_scope('c167_2023_et_00090','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00091','ET 6.11.1','6.11.1. Adaptador de força').
clause_of('c167_2023_et_00091','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',91,'6.11.1. Adaptador de força').
et_source_item('et_ocs_167_2023',91,'6.11.1').
et_source_location('et_ocs_167_2023',91,pages([27])).
et_specification('et_ocs_167_2023',91,'notebook_supply_and_warranty','documented_item','6.11.1. Adaptador de força').
et_provenance('c167_2023_et_00091','et_ocs_167_2023',paragraphs([91])).
et_provenance_page('c167_2023_et_00091','et_ocs_167_2023',pages([27])).
et_clause_scope('c167_2023_et_00091','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00092','ET 6.11.1.1','6.11.1.1. Adaptador de força AC 100-240V full range, 50/60 Hz universal, com plugue de dois ou três pinos compatível com o padrão de tomadas (NBR 14136).').
clause_of('c167_2023_et_00092','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',92,'6.11.1.1. Adaptador de força AC 100-240V full range, 50/60 Hz universal, com plugue de dois ou três pinos compatível com o padrão de tomadas (NBR 14136).').
et_source_item('et_ocs_167_2023',92,'6.11.1.1').
et_source_location('et_ocs_167_2023',92,pages([27])).
et_specification('et_ocs_167_2023',92,'notebook_supply_and_warranty','documented_item','6.11.1.1. Adaptador de força AC 100-240V full range, 50/60 Hz universal, com plugue de dois ou três pinos compatível com o padrão de tomadas (NBR 14136).').
et_provenance('c167_2023_et_00092','et_ocs_167_2023',paragraphs([92])).
et_provenance_page('c167_2023_et_00092','et_ocs_167_2023',pages([27])).
et_clause_scope('c167_2023_et_00092','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00093','ET 6.11.2','6.11.2. Bateria').
clause_of('c167_2023_et_00093','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',93,'6.11.2. Bateria').
et_source_item('et_ocs_167_2023',93,'6.11.2').
et_source_location('et_ocs_167_2023',93,pages([27])).
et_specification('et_ocs_167_2023',93,'notebook_supply_and_warranty','documented_item','6.11.2. Bateria').
et_provenance('c167_2023_et_00093','et_ocs_167_2023',paragraphs([93])).
et_provenance_page('c167_2023_et_00093','et_ocs_167_2023',pages([27])).
et_clause_scope('c167_2023_et_00093','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00094','ET 6.11.2.1','6.11.2.1. Bateria padrão, de íon de lítio (Lithium ion), ou superior, resistente ao “efeito memória”, capaz de fornecer, pelo menos, 38 Wh (trinta e oito watt-hora), com suporte à tecnologia de carregamento rápido (carregar 80% da bateria em até 1 hora). PESO').
clause_of('c167_2023_et_00094','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',94,'6.11.2.1. Bateria padrão, de íon de lítio (Lithium ion), ou superior, resistente ao “efeito memória”, capaz de fornecer, pelo menos, 38 Wh (trinta e oito watt-hora), com suporte à tecnologia de carregamento rápido (carregar 80% da bateria em até 1 hora). PESO').
et_source_item('et_ocs_167_2023',94,'6.11.2.1').
et_source_location('et_ocs_167_2023',94,pages([27])).
et_specification('et_ocs_167_2023',94,'notebook_supply_and_warranty','documented_item','6.11.2.1. Bateria padrão, de íon de lítio (Lithium ion), ou superior, resistente ao “efeito memória”, capaz de fornecer, pelo menos, 38 Wh (trinta e oito watt-hora), com suporte à tecnologia de carregamento rápido (carregar 80% da bateria em até 1 hora). PESO').
et_provenance('c167_2023_et_00094','et_ocs_167_2023',paragraphs([94])).
et_provenance_page('c167_2023_et_00094','et_ocs_167_2023',pages([27])).
et_clause_scope('c167_2023_et_00094','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00095','ET 6.12.1','6.12.1. Equipado com a bateria especificada no item 6.11.2, o notebook deverá apresentar peso máximo de 2 kg (dois quilogramas).').
clause_of('c167_2023_et_00095','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',95,'6.12.1. Equipado com a bateria especificada no item 6.11.2, o notebook deverá apresentar peso máximo de 2 kg (dois quilogramas).').
et_source_item('et_ocs_167_2023',95,'6.12.1').
et_source_location('et_ocs_167_2023',95,pages([27])).
et_specification('et_ocs_167_2023',95,'notebook_supply_and_warranty','documented_item','6.12.1. Equipado com a bateria especificada no item 6.11.2, o notebook deverá apresentar peso máximo de 2 kg (dois quilogramas).').
et_provenance('c167_2023_et_00095','et_ocs_167_2023',paragraphs([95])).
et_provenance_page('c167_2023_et_00095','et_ocs_167_2023',pages([27])).
et_clause_scope('c167_2023_et_00095','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00096','ET 6.12.1','APARÊNCIA VISUAL').
clause_of('c167_2023_et_00096','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',96,'APARÊNCIA VISUAL').
et_source_item('et_ocs_167_2023',96,'pagina_28').
et_source_location('et_ocs_167_2023',96,pages([28])).
et_specification('et_ocs_167_2023',96,'notebook_supply_and_warranty','documented_item','APARÊNCIA VISUAL').
et_provenance('c167_2023_et_00096','et_ocs_167_2023',paragraphs([96])).
et_provenance_page('c167_2023_et_00096','et_ocs_167_2023',pages([28])).
et_clause_scope('c167_2023_et_00096','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00097','ET 6.13.1','6.13.1. O notebook deve ter apresentação sóbria, destinada ao uso corporativo. Não serão aceitos efeitos de iluminação ou transparências (janelas). A paleta de cores admitida é: tons de cinza, prata ou preto. Detalhes serão admitidos, desde que discretos, sem descaracterizar a paleta predominante. ACESSÓRIOS').
clause_of('c167_2023_et_00097','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',97,'6.13.1. O notebook deve ter apresentação sóbria, destinada ao uso corporativo. Não serão aceitos efeitos de iluminação ou transparências (janelas). A paleta de cores admitida é: tons de cinza, prata ou preto. Detalhes serão admitidos, desde que discretos, sem descaracterizar a paleta predominante. ACESSÓRIOS').
et_source_item('et_ocs_167_2023',97,'6.13.1').
et_source_location('et_ocs_167_2023',97,pages([28])).
et_specification('et_ocs_167_2023',97,'notebook_supply_and_warranty','documented_item','6.13.1. O notebook deve ter apresentação sóbria, destinada ao uso corporativo. Não serão aceitos efeitos de iluminação ou transparências (janelas). A paleta de cores admitida é: tons de cinza, prata ou preto. Detalhes serão admitidos, desde que discretos, sem descaracterizar a paleta predominante. ACESSÓRIOS').
et_provenance('c167_2023_et_00097','et_ocs_167_2023',paragraphs([97])).
et_provenance_page('c167_2023_et_00097','et_ocs_167_2023',pages([28])).
et_clause_scope('c167_2023_et_00097','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00098','ET 6.14.1','6.14.1. Maleta para transporte').
clause_of('c167_2023_et_00098','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',98,'6.14.1. Maleta para transporte').
et_source_item('et_ocs_167_2023',98,'6.14.1').
et_source_location('et_ocs_167_2023',98,pages([28])).
et_specification('et_ocs_167_2023',98,'notebook_supply_and_warranty','documented_item','6.14.1. Maleta para transporte').
et_provenance('c167_2023_et_00098','et_ocs_167_2023',paragraphs([98])).
et_provenance_page('c167_2023_et_00098','et_ocs_167_2023',pages([28])).
et_clause_scope('c167_2023_et_00098','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00099','ET 6.14.1.1','6.14.1.1. Para cada notebook deverá ser entregue uma maleta, pasta ou mochila própria e desenvolvida especificamente para seu transporte, com compartimentos, estofada e de cor preta, cinza ou azul. A maleta, pasta ou mochila deve possuir dimensões compatíveis com o notebook ofertado.').
clause_of('c167_2023_et_00099','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',99,'6.14.1.1. Para cada notebook deverá ser entregue uma maleta, pasta ou mochila própria e desenvolvida especificamente para seu transporte, com compartimentos, estofada e de cor preta, cinza ou azul. A maleta, pasta ou mochila deve possuir dimensões compatíveis com o notebook ofertado.').
et_source_item('et_ocs_167_2023',99,'6.14.1.1').
et_source_location('et_ocs_167_2023',99,pages([28])).
et_specification('et_ocs_167_2023',99,'notebook_supply_and_warranty','documented_item','6.14.1.1. Para cada notebook deverá ser entregue uma maleta, pasta ou mochila própria e desenvolvida especificamente para seu transporte, com compartimentos, estofada e de cor preta, cinza ou azul. A maleta, pasta ou mochila deve possuir dimensões compatíveis com o notebook ofertado.').
et_provenance('c167_2023_et_00099','et_ocs_167_2023',paragraphs([99])).
et_provenance_page('c167_2023_et_00099','et_ocs_167_2023',pages([28])).
et_clause_scope('c167_2023_et_00099','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00100','ET 6.14.2','6.14.2. Teclado e mouse externos').
clause_of('c167_2023_et_00100','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',100,'6.14.2. Teclado e mouse externos').
et_source_item('et_ocs_167_2023',100,'6.14.2').
et_source_location('et_ocs_167_2023',100,pages([28])).
et_specification('et_ocs_167_2023',100,'notebook_supply_and_warranty','documented_item','6.14.2. Teclado e mouse externos').
et_provenance('c167_2023_et_00100','et_ocs_167_2023',paragraphs([100])).
et_provenance_page('c167_2023_et_00100','et_ocs_167_2023',pages([28])).
et_clause_scope('c167_2023_et_00100','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00101','ET 6.14.2.1','6.14.2.1. Cada notebook deverá vir acompanhado de um kit composto por teclado e mouse sem fio (wireless) conectáveis ao notebook através de um único dongle USB.').
clause_of('c167_2023_et_00101','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',101,'6.14.2.1. Cada notebook deverá vir acompanhado de um kit composto por teclado e mouse sem fio (wireless) conectáveis ao notebook através de um único dongle USB.').
et_source_item('et_ocs_167_2023',101,'6.14.2.1').
et_source_location('et_ocs_167_2023',101,pages([28])).
et_specification('et_ocs_167_2023',101,'notebook_supply_and_warranty','documented_item','6.14.2.1. Cada notebook deverá vir acompanhado de um kit composto por teclado e mouse sem fio (wireless) conectáveis ao notebook através de um único dongle USB.').
et_provenance('c167_2023_et_00101','et_ocs_167_2023',paragraphs([101])).
et_provenance_page('c167_2023_et_00101','et_ocs_167_2023',pages([28])).
et_clause_scope('c167_2023_et_00101','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00102','ET 6.14.2.2','6.14.2.2. O mouse deve ser do tipo óptico, de três botões e rolete (wheel button) ou equivalente, com resolução mínima de 800 dpi (oitocentos dots per inch).').
clause_of('c167_2023_et_00102','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',102,'6.14.2.2. O mouse deve ser do tipo óptico, de três botões e rolete (wheel button) ou equivalente, com resolução mínima de 800 dpi (oitocentos dots per inch).').
et_source_item('et_ocs_167_2023',102,'6.14.2.2').
et_source_location('et_ocs_167_2023',102,pages([28])).
et_specification('et_ocs_167_2023',102,'notebook_supply_and_warranty','documented_item','6.14.2.2. O mouse deve ser do tipo óptico, de três botões e rolete (wheel button) ou equivalente, com resolução mínima de 800 dpi (oitocentos dots per inch).').
et_provenance('c167_2023_et_00102','et_ocs_167_2023',paragraphs([102])).
et_provenance_page('c167_2023_et_00102','et_ocs_167_2023',pages([28])).
et_clause_scope('c167_2023_et_00102','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00103','ET 6.14.2.3','6.14.2.3. O teclado deve ser do tipo QWERTY, padrão ABNT-2 com impressão sobre as teclas do tipo permanente, não podendo apresentar desgaste por abrasão ou uso prolongado.').
clause_of('c167_2023_et_00103','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',103,'6.14.2.3. O teclado deve ser do tipo QWERTY, padrão ABNT-2 com impressão sobre as teclas do tipo permanente, não podendo apresentar desgaste por abrasão ou uso prolongado.').
et_source_item('et_ocs_167_2023',103,'6.14.2.3').
et_source_location('et_ocs_167_2023',103,pages([28])).
et_specification('et_ocs_167_2023',103,'notebook_supply_and_warranty','documented_item','6.14.2.3. O teclado deve ser do tipo QWERTY, padrão ABNT-2 com impressão sobre as teclas do tipo permanente, não podendo apresentar desgaste por abrasão ou uso prolongado.').
et_provenance('c167_2023_et_00103','et_ocs_167_2023',paragraphs([103])).
et_provenance_page('c167_2023_et_00103','et_ocs_167_2023',pages([28])).
et_clause_scope('c167_2023_et_00103','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00104','ET 6.14.3','6.14.3. Tranca física').
clause_of('c167_2023_et_00104','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',104,'6.14.3. Tranca física').
et_source_item('et_ocs_167_2023',104,'6.14.3').
et_source_location('et_ocs_167_2023',104,pages([28])).
et_specification('et_ocs_167_2023',104,'notebook_supply_and_warranty','documented_item','6.14.3. Tranca física').
et_provenance('c167_2023_et_00104','et_ocs_167_2023',paragraphs([104])).
et_provenance_page('c167_2023_et_00104','et_ocs_167_2023',pages([28])).
et_clause_scope('c167_2023_et_00104','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00105','ET 6.14.3.1','6.14.3.1. Para cada notebook deverá ser entregue uma tranca física, fornecida pelo mesmo fabricante do notebook ou comercializada/homologada por este fabricante, com cabo de aço reforçado de, pelo menos, um metro e meio de comprimento.').
clause_of('c167_2023_et_00105','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',105,'6.14.3.1. Para cada notebook deverá ser entregue uma tranca física, fornecida pelo mesmo fabricante do notebook ou comercializada/homologada por este fabricante, com cabo de aço reforçado de, pelo menos, um metro e meio de comprimento.').
et_source_item('et_ocs_167_2023',105,'6.14.3.1').
et_source_location('et_ocs_167_2023',105,pages([28])).
et_specification('et_ocs_167_2023',105,'notebook_supply_and_warranty','documented_item','6.14.3.1. Para cada notebook deverá ser entregue uma tranca física, fornecida pelo mesmo fabricante do notebook ou comercializada/homologada por este fabricante, com cabo de aço reforçado de, pelo menos, um metro e meio de comprimento.').
et_provenance('c167_2023_et_00105','et_ocs_167_2023',paragraphs([105])).
et_provenance_page('c167_2023_et_00105','et_ocs_167_2023',pages([28])).
et_clause_scope('c167_2023_et_00105','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00106','ET 6.14.3.2','6.14.3.2. As trancas podem ser do tipo por segredo ou por chave, sendo que a chave ou segredo de uma tranca não deve ser capaz de abrir as demais trancas. CERTIFICAÇÕES E DECLARAÇÕES').
clause_of('c167_2023_et_00106','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',106,'6.14.3.2. As trancas podem ser do tipo por segredo ou por chave, sendo que a chave ou segredo de uma tranca não deve ser capaz de abrir as demais trancas. CERTIFICAÇÕES E DECLARAÇÕES').
et_source_item('et_ocs_167_2023',106,'6.14.3.2').
et_source_location('et_ocs_167_2023',106,pages([28])).
et_specification('et_ocs_167_2023',106,'notebook_supply_and_warranty','documented_item','6.14.3.2. As trancas podem ser do tipo por segredo ou por chave, sendo que a chave ou segredo de uma tranca não deve ser capaz de abrir as demais trancas. CERTIFICAÇÕES E DECLARAÇÕES').
et_provenance('c167_2023_et_00106','et_ocs_167_2023',paragraphs([106])).
et_provenance_page('c167_2023_et_00106','et_ocs_167_2023',pages([28])).
et_clause_scope('c167_2023_et_00106','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00107','ET 6.15.1','6.15.1. Segurança física e elétrica para o usuário e instalações').
clause_of('c167_2023_et_00107','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',107,'6.15.1. Segurança física e elétrica para o usuário e instalações').
et_source_item('et_ocs_167_2023',107,'6.15.1').
et_source_location('et_ocs_167_2023',107,pages([28])).
et_specification('et_ocs_167_2023',107,'notebook_supply_and_warranty','documented_item','6.15.1. Segurança física e elétrica para o usuário e instalações').
et_provenance('c167_2023_et_00107','et_ocs_167_2023',paragraphs([107])).
et_provenance_page('c167_2023_et_00107','et_ocs_167_2023',pages([28])).
et_clause_scope('c167_2023_et_00107','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00108','ET 6.15.1.1','6.15.1.1. Os equipamentos a serem entregues ao BNDES devem estar conformes com o requisito de “segurança para o usuário e instalações”. Os licitantes deverão apresentar, em sua proposta, certificado que ateste esta exigência. O certificado deve ser emitido por instituição pública ou privada acreditada pelo Instituto Nacional de Metrologia, Normalização e Qualidade Industrial – INMETRO. Alternativamente, também serão aceitos certificados de atendimento a normas internacionais equivalentes, como a IEC-60950 ou a UL-60950.').
clause_of('c167_2023_et_00108','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',108,'6.15.1.1. Os equipamentos a serem entregues ao BNDES devem estar conformes com o requisito de “segurança para o usuário e instalações”. Os licitantes deverão apresentar, em sua proposta, certificado que ateste esta exigência. O certificado deve ser emitido por instituição pública ou privada acreditada pelo Instituto Nacional de Metrologia, Normalização e Qualidade Industrial – INMETRO. Alternativamente, também serão aceitos certificados de atendimento a normas internacionais equivalentes, como a IEC-60950 ou a UL-60950.').
et_source_item('et_ocs_167_2023',108,'6.15.1.1').
et_source_location('et_ocs_167_2023',108,pages([28])).
et_specification('et_ocs_167_2023',108,'notebook_supply_and_warranty','documented_item','6.15.1.1. Os equipamentos a serem entregues ao BNDES devem estar conformes com o requisito de “segurança para o usuário e instalações”. Os licitantes deverão apresentar, em sua proposta, certificado que ateste esta exigência. O certificado deve ser emitido por instituição pública ou privada acreditada pelo Instituto Nacional de Metrologia, Normalização e Qualidade Industrial – INMETRO. Alternativamente, também serão aceitos certificados de atendimento a normas internacionais equivalentes, como a IEC-60950 ou a UL-60950.').
et_provenance('c167_2023_et_00108','et_ocs_167_2023',paragraphs([108])).
et_provenance_page('c167_2023_et_00108','et_ocs_167_2023',pages([28])).
et_clause_scope('c167_2023_et_00108','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00109','ET 6.15.1.2','6.15.1.2. O equipamento deve estar em conformidade com o padrão MIL-STD- 810G nas seguintes categorias:').
clause_of('c167_2023_et_00109','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',109,'6.15.1.2. O equipamento deve estar em conformidade com o padrão MIL-STD- 810G nas seguintes categorias:').
et_source_item('et_ocs_167_2023',109,'6.15.1.2').
et_source_location('et_ocs_167_2023',109,pages([29])).
et_specification('et_ocs_167_2023',109,'notebook_supply_and_warranty','documented_item','6.15.1.2. O equipamento deve estar em conformidade com o padrão MIL-STD- 810G nas seguintes categorias:').
et_provenance('c167_2023_et_00109','et_ocs_167_2023',paragraphs([109])).
et_provenance_page('c167_2023_et_00109','et_ocs_167_2023',pages([29])).
et_clause_scope('c167_2023_et_00109','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00110','ET 501.5','501.5 – Alta Temperatura;').
clause_of('c167_2023_et_00110','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',110,'501.5 – Alta Temperatura;').
et_source_item('et_ocs_167_2023',110,'501.5').
et_source_location('et_ocs_167_2023',110,pages([29])).
et_specification('et_ocs_167_2023',110,'notebook_supply_and_warranty','documented_item','501.5 – Alta Temperatura;').
et_provenance('c167_2023_et_00110','et_ocs_167_2023',paragraphs([110])).
et_provenance_page('c167_2023_et_00110','et_ocs_167_2023',pages([29])).
et_clause_scope('c167_2023_et_00110','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00111','ET 514.6','514.6 – Vibração;').
clause_of('c167_2023_et_00111','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',111,'514.6 – Vibração;').
et_source_item('et_ocs_167_2023',111,'514.6').
et_source_location('et_ocs_167_2023',111,pages([29])).
et_specification('et_ocs_167_2023',111,'notebook_supply_and_warranty','documented_item','514.6 – Vibração;').
et_provenance('c167_2023_et_00111','et_ocs_167_2023',paragraphs([111])).
et_provenance_page('c167_2023_et_00111','et_ocs_167_2023',pages([29])).
et_clause_scope('c167_2023_et_00111','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00112','ET 516.6','516.6 – Impacto.').
clause_of('c167_2023_et_00112','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',112,'516.6 – Impacto.').
et_source_item('et_ocs_167_2023',112,'516.6').
et_source_location('et_ocs_167_2023',112,pages([29])).
et_specification('et_ocs_167_2023',112,'notebook_supply_and_warranty','documented_item','516.6 – Impacto.').
et_provenance('c167_2023_et_00112','et_ocs_167_2023',paragraphs([112])).
et_provenance_page('c167_2023_et_00112','et_ocs_167_2023',pages([29])).
et_clause_scope('c167_2023_et_00112','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00113','ET 6.15.2','6.15.2. Responsabilidade ambiental').
clause_of('c167_2023_et_00113','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',113,'6.15.2. Responsabilidade ambiental').
et_source_item('et_ocs_167_2023',113,'6.15.2').
et_source_location('et_ocs_167_2023',113,pages([29])).
et_specification('et_ocs_167_2023',113,'notebook_supply_and_warranty','documented_item','6.15.2. Responsabilidade ambiental').
et_provenance('c167_2023_et_00113','et_ocs_167_2023',paragraphs([113])).
et_provenance_page('c167_2023_et_00113','et_ocs_167_2023',pages([29])).
et_clause_scope('c167_2023_et_00113','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00114','ET 6.15.2.1','6.15.2.1. Os equipamentos deverão ser produzidos levando-se em conta critérios ambientais e seus respectivos impactos no seu uso e descarte. Para comprovação desses requisitos, os licitantes deverão apresentar, em sua proposta, uma das seguintes certificações: EPEAT Bronze, Silver ou Gold: comprovável através do website da EPEAT – Ferramenta de avaliação ambiental para produtos eletrônicos (www.epeat.net), registrado no Brasil, ou RoHS: declaração por escrito de que os equipamentos estão conformes com a diretiva RoHS (Restriction of Certain Hazardous Substances) de restrição de certas substâncias nocivas ao meio ambiente. Rótulo Ecológico para Computadores emitido pela ABNT. A comprovação do disposto no subitem 6.15.2.1 poderá também ser feita mediante apresentação de certificação emitida por instituição pública oficial, instituição acreditada, pela apresentação do relatório de conformidade ou por qualquer outro meio de prova que ateste que o bem fornecido cumpre com as exigências. Software Básico, Sistemas e Aplicativos').
clause_of('c167_2023_et_00114','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',114,'6.15.2.1. Os equipamentos deverão ser produzidos levando-se em conta critérios ambientais e seus respectivos impactos no seu uso e descarte. Para comprovação desses requisitos, os licitantes deverão apresentar, em sua proposta, uma das seguintes certificações: EPEAT Bronze, Silver ou Gold: comprovável através do website da EPEAT – Ferramenta de avaliação ambiental para produtos eletrônicos (www.epeat.net), registrado no Brasil, ou RoHS: declaração por escrito de que os equipamentos estão conformes com a diretiva RoHS (Restriction of Certain Hazardous Substances) de restrição de certas substâncias nocivas ao meio ambiente. Rótulo Ecológico para Computadores emitido pela ABNT. A comprovação do disposto no subitem 6.15.2.1 poderá também ser feita mediante apresentação de certificação emitida por instituição pública oficial, instituição acreditada, pela apresentação do relatório de conformidade ou por qualquer outro meio de prova que ateste que o bem fornecido cumpre com as exigências. Software Básico, Sistemas e Aplicativos').
et_source_item('et_ocs_167_2023',114,'6.15.2.1').
et_source_location('et_ocs_167_2023',114,pages([29])).
et_specification('et_ocs_167_2023',114,'notebook_supply_and_warranty','documented_item','6.15.2.1. Os equipamentos deverão ser produzidos levando-se em conta critérios ambientais e seus respectivos impactos no seu uso e descarte. Para comprovação desses requisitos, os licitantes deverão apresentar, em sua proposta, uma das seguintes certificações: EPEAT Bronze, Silver ou Gold: comprovável através do website da EPEAT – Ferramenta de avaliação ambiental para produtos eletrônicos (www.epeat.net), registrado no Brasil, ou RoHS: declaração por escrito de que os equipamentos estão conformes com a diretiva RoHS (Restriction of Certain Hazardous Substances) de restrição de certas substâncias nocivas ao meio ambiente. Rótulo Ecológico para Computadores emitido pela ABNT. A comprovação do disposto no subitem 6.15.2.1 poderá também ser feita mediante apresentação de certificação emitida por instituição pública oficial, instituição acreditada, pela apresentação do relatório de conformidade ou por qualquer outro meio de prova que ateste que o bem fornecido cumpre com as exigências. Software Básico, Sistemas e Aplicativos').
et_provenance('c167_2023_et_00114','et_ocs_167_2023',paragraphs([114])).
et_provenance_page('c167_2023_et_00114','et_ocs_167_2023',pages([29])).
et_clause_scope('c167_2023_et_00114','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00115','ET 6.16.1','6.16.1. Os equipamentos deverão estar devidamente licenciados junto à Microsoft para utilização do sistema operacional Microsoft Windows 10 Professional 64bits, no idioma português brasileiro;').
clause_of('c167_2023_et_00115','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',115,'6.16.1. Os equipamentos deverão estar devidamente licenciados junto à Microsoft para utilização do sistema operacional Microsoft Windows 10 Professional 64bits, no idioma português brasileiro;').
et_source_item('et_ocs_167_2023',115,'6.16.1').
et_source_location('et_ocs_167_2023',115,pages([29])).
et_specification('et_ocs_167_2023',115,'notebook_supply_and_warranty','documented_item','6.16.1. Os equipamentos deverão estar devidamente licenciados junto à Microsoft para utilização do sistema operacional Microsoft Windows 10 Professional 64bits, no idioma português brasileiro;').
et_provenance('c167_2023_et_00115','et_ocs_167_2023',paragraphs([115])).
et_provenance_page('c167_2023_et_00115','et_ocs_167_2023',pages([29])).
et_clause_scope('c167_2023_et_00115','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00116','ET 6.16.2','6.16.2. Devem ser fornecidas pela CONTRATADA as mídias de instalação bem como as licenças de uso originais da Microsoft, podendo ser ofertada a opção de download da imagem de instalação do site do fabricante.').
clause_of('c167_2023_et_00116','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',116,'6.16.2. Devem ser fornecidas pela CONTRATADA as mídias de instalação bem como as licenças de uso originais da Microsoft, podendo ser ofertada a opção de download da imagem de instalação do site do fabricante.').
et_source_item('et_ocs_167_2023',116,'6.16.2').
et_source_location('et_ocs_167_2023',116,pages([29])).
et_specification('et_ocs_167_2023',116,'notebook_supply_and_warranty','documented_item','6.16.2. Devem ser fornecidas pela CONTRATADA as mídias de instalação bem como as licenças de uso originais da Microsoft, podendo ser ofertada a opção de download da imagem de instalação do site do fabricante.').
et_provenance('c167_2023_et_00116','et_ocs_167_2023',paragraphs([116])).
et_provenance_page('c167_2023_et_00116','et_ocs_167_2023',pages([29])).
et_clause_scope('c167_2023_et_00116','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00117','ET 6.16.3','6.16.3. As licenças fornecidas deverão permitir a utilização e a distribuição do sistema operacional para todos os equipamentos fornecidos por meio da utilização de uma instalação matriz (imagem) sem requerer no processo qualquer intervenção manual para digitação de seriais ou outros códigos para sua ativação.').
clause_of('c167_2023_et_00117','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',117,'6.16.3. As licenças fornecidas deverão permitir a utilização e a distribuição do sistema operacional para todos os equipamentos fornecidos por meio da utilização de uma instalação matriz (imagem) sem requerer no processo qualquer intervenção manual para digitação de seriais ou outros códigos para sua ativação.').
et_source_item('et_ocs_167_2023',117,'6.16.3').
et_source_location('et_ocs_167_2023',117,pages([29])).
et_specification('et_ocs_167_2023',117,'notebook_supply_and_warranty','documented_item','6.16.3. As licenças fornecidas deverão permitir a utilização e a distribuição do sistema operacional para todos os equipamentos fornecidos por meio da utilização de uma instalação matriz (imagem) sem requerer no processo qualquer intervenção manual para digitação de seriais ou outros códigos para sua ativação.').
et_provenance('c167_2023_et_00117','et_ocs_167_2023',paragraphs([117])).
et_provenance_page('c167_2023_et_00117','et_ocs_167_2023',pages([29])).
et_clause_scope('c167_2023_et_00117','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00118','ET 6.16.4','6.16.4. Deverão ser disponibilizados drivers compatíveis com o sistema operacional Microsoft Windows 10 Professional 64bits para os componentes').
clause_of('c167_2023_et_00118','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',118,'6.16.4. Deverão ser disponibilizados drivers compatíveis com o sistema operacional Microsoft Windows 10 Professional 64bits para os componentes').
et_source_item('et_ocs_167_2023',118,'6.16.4').
et_source_location('et_ocs_167_2023',118,pages([29])).
et_specification('et_ocs_167_2023',118,'notebook_supply_and_warranty','documented_item','6.16.4. Deverão ser disponibilizados drivers compatíveis com o sistema operacional Microsoft Windows 10 Professional 64bits para os componentes').
et_provenance('c167_2023_et_00118','et_ocs_167_2023',paragraphs([118])).
et_provenance_page('c167_2023_et_00118','et_ocs_167_2023',pages([29])).
et_clause_scope('c167_2023_et_00118','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00119','ET 6.16.4','do microcomputador; os drivers deverão ser disponibilizados em mídia USB e/ou a partir de sítio na internet;').
clause_of('c167_2023_et_00119','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',119,'do microcomputador; os drivers deverão ser disponibilizados em mídia USB e/ou a partir de sítio na internet;').
et_source_item('et_ocs_167_2023',119,'pagina_30').
et_source_location('et_ocs_167_2023',119,pages([30])).
et_specification('et_ocs_167_2023',119,'notebook_supply_and_warranty','documented_item','do microcomputador; os drivers deverão ser disponibilizados em mídia USB e/ou a partir de sítio na internet;').
et_provenance('c167_2023_et_00119','et_ocs_167_2023',paragraphs([119])).
et_provenance_page('c167_2023_et_00119','et_ocs_167_2023',pages([30])).
et_clause_scope('c167_2023_et_00119','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00120','ET 6.16.5','6.16.5. O BNDES admitirá que o próprio equipamento possua um programa específico que possibilite a obtenção de cópias de segurança dos discos de instalação do software do sistema operacional, bem como dos dispositivos instalados.').
clause_of('c167_2023_et_00120','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',120,'6.16.5. O BNDES admitirá que o próprio equipamento possua um programa específico que possibilite a obtenção de cópias de segurança dos discos de instalação do software do sistema operacional, bem como dos dispositivos instalados.').
et_source_item('et_ocs_167_2023',120,'6.16.5').
et_source_location('et_ocs_167_2023',120,pages([30])).
et_specification('et_ocs_167_2023',120,'notebook_supply_and_warranty','documented_item','6.16.5. O BNDES admitirá que o próprio equipamento possua um programa específico que possibilite a obtenção de cópias de segurança dos discos de instalação do software do sistema operacional, bem como dos dispositivos instalados.').
et_provenance('c167_2023_et_00120','et_ocs_167_2023',paragraphs([120])).
et_provenance_page('c167_2023_et_00120','et_ocs_167_2023',pages([30])).
et_clause_scope('c167_2023_et_00120','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00121','ET 7','7. Etiquetagem e Registro Eletrônico de Ativo A CONTRATADA DEVERÁ, PREVIAMENTE À ENTREGA DOS EQUIPAMENTOS, REALIZAR A ETIQUETAGEM FÍSICA DOS EQUIPAMENTOS E A GRAVAÇÃO ELETRÔNICA NA MEMÓRIA NÃO VOLÁTIL DO EQUIPAMENTO (BIOS) DO NÚMERO DE PATRIMÔNIO DO EQUIPAMENTO E DE SEU RESPECTIVO NÚMERO DE SÉRIE, ESTES EM CAMPOS DISTINTOS. O BNDES FORNECERÁ À CONTRATADA AS ETIQUETAS FÍSICAS COM A NUMERAÇÃO PATRIMONIAL E CÓDIGO DE BARRAS PARA A FIXAÇÃO NOS EQUIPAMENTOS. CASO A CONTRATADA JÁ DISPONHA DE ETIQUETAS QUE ATENDAM AOS REQUISITOS DE IDENTIFICAÇÃO DO BNDES, SERÁ FACULTADA À CONTRATADA A ADOÇÃO DESTES, DEVENDO A CONTRATADA APRESENTAR UMA AMOSTRA DA ETIQUETA PARA APROVAÇÃO PELA COMISSÃO DE RECEBIMENTO DO BNDES. A CONTRATADA DEVERÁ ARCAR COM OS CUSTOS DE COLETA DAS ETIQUETAS FÍSICAS QUE SERÃO FORNECIDAS PELO BNDES. AS ETIQUETAS SERÃO DISPONIBILIZADAS PARA COLETA NA LOCALIDADE DO BNDES NO RIO DE JANEIRO DESCRITA NO ITEM 9.7.1. AS ETIQUETAS FÍSICAS DEVERÃO SER FIXADAS EM LOCAL DE FÁCIL ACESSO PARA O USO DE LEITORES DE CÓDIGO DE BARRAS. A CONTRATADA DEVERÁ APRESENTAR E OBTER APROVAÇÃO DO BNDES DO LOCAL INDICADO PARA ESSA FIXAÇÃO. A CONTRATADA DEVERÁ PROVIDENCIAR E GARANTIR A EFETIVA COLAGEM DAS ETIQUETAS AOS CHASSIS DOS EQUIPAMENTOS, ADOTANDO OS MATERIAIS NECESSÁRIOS E EFETIVOS PARA ESSA AFIXAÇÃO, COMO COLAS ESPECIAIS E/OU ADICIONAIS PARA ESTE FIM. O BNDES DISPONIBILIZARÁ PARA A CONTRATADA DE FORMA ELETRÔNICA, NO FORMATO DE PLANILHA EXCEL OU LIBREOFFICE CALC, A RELAÇÃO DE TODOS OS NÚMEROS DE PATRIMÔNIO QUE DEVERÃO SER GRAVADOS E ETIQUETADOS PELA CONTRATADA NOS EQUIPAMENTOS. A CONTRATADA DEVERÁ DISPONIBILIZAR À COMISSÃO DE RECEBIMENTO DO BNDES, POR MEIO ELETRÔNICO, DE FORMA CONSOLIDADA, NO FORMATO DE PLANILHA EXCEL OU LIBREOFFICE CALC, A RELAÇÃO DE TODOS OS NÚMEROS DE SÉRIE COM SEUS RESPECTIVOS NÚMEROS DE PATRIMÔNIO E NOTAS FISCAIS E DATAS DE REMESSA DOS EQUIPAMENTOS FORNECIDOS AO BNDES. EM TODAS AS NOTAS FISCAIS DE REMESSA, A CONTRATADA TAMBÉM DEVERÁ ANEXAR A RELAÇÃO DOS NÚMEROS DE SÉRIE E SEUS RESPECTIVOS NÚMEROS DE PATRIMÔNIO PARA REFERÊNCIA DA COMISSÃO DE RECEBIMENTO DO BNDES NO MOMENTO DA ENTREGA DOS EQUIPAMENTOS. CASO OS NÚMEROS DE PATRIMÔNIO E DE SÉRIE REGISTRADOS NOS EQUIPAMENTOS NÃO SEJAM PASSÍVEIS DE COLETA ATRAVÉS DA INSTRUMENTAÇÃO DO WINDOWS (WINDOWS MANAGEMENT').
clause_of('c167_2023_et_00121','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',121,'7. Etiquetagem e Registro Eletrônico de Ativo A CONTRATADA DEVERÁ, PREVIAMENTE À ENTREGA DOS EQUIPAMENTOS, REALIZAR A ETIQUETAGEM FÍSICA DOS EQUIPAMENTOS E A GRAVAÇÃO ELETRÔNICA NA MEMÓRIA NÃO VOLÁTIL DO EQUIPAMENTO (BIOS) DO NÚMERO DE PATRIMÔNIO DO EQUIPAMENTO E DE SEU RESPECTIVO NÚMERO DE SÉRIE, ESTES EM CAMPOS DISTINTOS. O BNDES FORNECERÁ À CONTRATADA AS ETIQUETAS FÍSICAS COM A NUMERAÇÃO PATRIMONIAL E CÓDIGO DE BARRAS PARA A FIXAÇÃO NOS EQUIPAMENTOS. CASO A CONTRATADA JÁ DISPONHA DE ETIQUETAS QUE ATENDAM AOS REQUISITOS DE IDENTIFICAÇÃO DO BNDES, SERÁ FACULTADA À CONTRATADA A ADOÇÃO DESTES, DEVENDO A CONTRATADA APRESENTAR UMA AMOSTRA DA ETIQUETA PARA APROVAÇÃO PELA COMISSÃO DE RECEBIMENTO DO BNDES. A CONTRATADA DEVERÁ ARCAR COM OS CUSTOS DE COLETA DAS ETIQUETAS FÍSICAS QUE SERÃO FORNECIDAS PELO BNDES. AS ETIQUETAS SERÃO DISPONIBILIZADAS PARA COLETA NA LOCALIDADE DO BNDES NO RIO DE JANEIRO DESCRITA NO ITEM 9.7.1. AS ETIQUETAS FÍSICAS DEVERÃO SER FIXADAS EM LOCAL DE FÁCIL ACESSO PARA O USO DE LEITORES DE CÓDIGO DE BARRAS. A CONTRATADA DEVERÁ APRESENTAR E OBTER APROVAÇÃO DO BNDES DO LOCAL INDICADO PARA ESSA FIXAÇÃO. A CONTRATADA DEVERÁ PROVIDENCIAR E GARANTIR A EFETIVA COLAGEM DAS ETIQUETAS AOS CHASSIS DOS EQUIPAMENTOS, ADOTANDO OS MATERIAIS NECESSÁRIOS E EFETIVOS PARA ESSA AFIXAÇÃO, COMO COLAS ESPECIAIS E/OU ADICIONAIS PARA ESTE FIM. O BNDES DISPONIBILIZARÁ PARA A CONTRATADA DE FORMA ELETRÔNICA, NO FORMATO DE PLANILHA EXCEL OU LIBREOFFICE CALC, A RELAÇÃO DE TODOS OS NÚMEROS DE PATRIMÔNIO QUE DEVERÃO SER GRAVADOS E ETIQUETADOS PELA CONTRATADA NOS EQUIPAMENTOS. A CONTRATADA DEVERÁ DISPONIBILIZAR À COMISSÃO DE RECEBIMENTO DO BNDES, POR MEIO ELETRÔNICO, DE FORMA CONSOLIDADA, NO FORMATO DE PLANILHA EXCEL OU LIBREOFFICE CALC, A RELAÇÃO DE TODOS OS NÚMEROS DE SÉRIE COM SEUS RESPECTIVOS NÚMEROS DE PATRIMÔNIO E NOTAS FISCAIS E DATAS DE REMESSA DOS EQUIPAMENTOS FORNECIDOS AO BNDES. EM TODAS AS NOTAS FISCAIS DE REMESSA, A CONTRATADA TAMBÉM DEVERÁ ANEXAR A RELAÇÃO DOS NÚMEROS DE SÉRIE E SEUS RESPECTIVOS NÚMEROS DE PATRIMÔNIO PARA REFERÊNCIA DA COMISSÃO DE RECEBIMENTO DO BNDES NO MOMENTO DA ENTREGA DOS EQUIPAMENTOS. CASO OS NÚMEROS DE PATRIMÔNIO E DE SÉRIE REGISTRADOS NOS EQUIPAMENTOS NÃO SEJAM PASSÍVEIS DE COLETA ATRAVÉS DA INSTRUMENTAÇÃO DO WINDOWS (WINDOWS MANAGEMENT').
et_source_item('et_ocs_167_2023',121,'7').
et_source_location('et_ocs_167_2023',121,pages([30])).
et_specification('et_ocs_167_2023',121,'notebook_supply_and_warranty','documented_item','7. Etiquetagem e Registro Eletrônico de Ativo A CONTRATADA DEVERÁ, PREVIAMENTE À ENTREGA DOS EQUIPAMENTOS, REALIZAR A ETIQUETAGEM FÍSICA DOS EQUIPAMENTOS E A GRAVAÇÃO ELETRÔNICA NA MEMÓRIA NÃO VOLÁTIL DO EQUIPAMENTO (BIOS) DO NÚMERO DE PATRIMÔNIO DO EQUIPAMENTO E DE SEU RESPECTIVO NÚMERO DE SÉRIE, ESTES EM CAMPOS DISTINTOS. O BNDES FORNECERÁ À CONTRATADA AS ETIQUETAS FÍSICAS COM A NUMERAÇÃO PATRIMONIAL E CÓDIGO DE BARRAS PARA A FIXAÇÃO NOS EQUIPAMENTOS. CASO A CONTRATADA JÁ DISPONHA DE ETIQUETAS QUE ATENDAM AOS REQUISITOS DE IDENTIFICAÇÃO DO BNDES, SERÁ FACULTADA À CONTRATADA A ADOÇÃO DESTES, DEVENDO A CONTRATADA APRESENTAR UMA AMOSTRA DA ETIQUETA PARA APROVAÇÃO PELA COMISSÃO DE RECEBIMENTO DO BNDES. A CONTRATADA DEVERÁ ARCAR COM OS CUSTOS DE COLETA DAS ETIQUETAS FÍSICAS QUE SERÃO FORNECIDAS PELO BNDES. AS ETIQUETAS SERÃO DISPONIBILIZADAS PARA COLETA NA LOCALIDADE DO BNDES NO RIO DE JANEIRO DESCRITA NO ITEM 9.7.1. AS ETIQUETAS FÍSICAS DEVERÃO SER FIXADAS EM LOCAL DE FÁCIL ACESSO PARA O USO DE LEITORES DE CÓDIGO DE BARRAS. A CONTRATADA DEVERÁ APRESENTAR E OBTER APROVAÇÃO DO BNDES DO LOCAL INDICADO PARA ESSA FIXAÇÃO. A CONTRATADA DEVERÁ PROVIDENCIAR E GARANTIR A EFETIVA COLAGEM DAS ETIQUETAS AOS CHASSIS DOS EQUIPAMENTOS, ADOTANDO OS MATERIAIS NECESSÁRIOS E EFETIVOS PARA ESSA AFIXAÇÃO, COMO COLAS ESPECIAIS E/OU ADICIONAIS PARA ESTE FIM. O BNDES DISPONIBILIZARÁ PARA A CONTRATADA DE FORMA ELETRÔNICA, NO FORMATO DE PLANILHA EXCEL OU LIBREOFFICE CALC, A RELAÇÃO DE TODOS OS NÚMEROS DE PATRIMÔNIO QUE DEVERÃO SER GRAVADOS E ETIQUETADOS PELA CONTRATADA NOS EQUIPAMENTOS. A CONTRATADA DEVERÁ DISPONIBILIZAR À COMISSÃO DE RECEBIMENTO DO BNDES, POR MEIO ELETRÔNICO, DE FORMA CONSOLIDADA, NO FORMATO DE PLANILHA EXCEL OU LIBREOFFICE CALC, A RELAÇÃO DE TODOS OS NÚMEROS DE SÉRIE COM SEUS RESPECTIVOS NÚMEROS DE PATRIMÔNIO E NOTAS FISCAIS E DATAS DE REMESSA DOS EQUIPAMENTOS FORNECIDOS AO BNDES. EM TODAS AS NOTAS FISCAIS DE REMESSA, A CONTRATADA TAMBÉM DEVERÁ ANEXAR A RELAÇÃO DOS NÚMEROS DE SÉRIE E SEUS RESPECTIVOS NÚMEROS DE PATRIMÔNIO PARA REFERÊNCIA DA COMISSÃO DE RECEBIMENTO DO BNDES NO MOMENTO DA ENTREGA DOS EQUIPAMENTOS. CASO OS NÚMEROS DE PATRIMÔNIO E DE SÉRIE REGISTRADOS NOS EQUIPAMENTOS NÃO SEJAM PASSÍVEIS DE COLETA ATRAVÉS DA INSTRUMENTAÇÃO DO WINDOWS (WINDOWS MANAGEMENT').
et_provenance('c167_2023_et_00121','et_ocs_167_2023',paragraphs([121])).
et_provenance_page('c167_2023_et_00121','et_ocs_167_2023',pages([30])).
et_clause_scope('c167_2023_et_00121','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00122','ET 7','INSTRUMENTATION), A CONTRATADA DEVERÁ FORNECER SOFTWARE, INCLUINDO AS LICENÇAS DE USO, QUE PERMITA A COLETA DESSES DADOS DE FORMA REMOTA VIA REDE.').
clause_of('c167_2023_et_00122','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',122,'INSTRUMENTATION), A CONTRATADA DEVERÁ FORNECER SOFTWARE, INCLUINDO AS LICENÇAS DE USO, QUE PERMITA A COLETA DESSES DADOS DE FORMA REMOTA VIA REDE.').
et_source_item('et_ocs_167_2023',122,'pagina_31').
et_source_location('et_ocs_167_2023',122,pages([31])).
et_specification('et_ocs_167_2023',122,'notebook_supply_and_warranty','documented_item','INSTRUMENTATION), A CONTRATADA DEVERÁ FORNECER SOFTWARE, INCLUINDO AS LICENÇAS DE USO, QUE PERMITA A COLETA DESSES DADOS DE FORMA REMOTA VIA REDE.').
et_provenance('c167_2023_et_00122','et_ocs_167_2023',paragraphs([122])).
et_provenance_page('c167_2023_et_00122','et_ocs_167_2023',pages([31])).
et_clause_scope('c167_2023_et_00122','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00123','ET 8','8. GARANTIA DOS PRODUTOS A GARANTIA DEVERÁ SER FORNECIDA PELO FABRICANTE DO EQUIPAMENTO, PELO PERÍODO DE 36 (TRINTA E SEIS) MESES, CONTADOS A PARTIR DA DATA DE EMISSÃO DO TERMO DE RECEBIMENTO DEFINITIVO DOS EQUIPAMENTOS ENTREGUES, ABRANGENDO A REPOSIÇÃO TOTAL DE COMPONENTES E EQUIPAMENTOS EM CASO DE DEFEITO, INCLUINDO AS BATERIAS, DRIVERS E FIRMWARE, SEM CUSTO ADICIONAL PARA O BNDES. O SERVIÇO DE GARANTIA DEVE INCLUIR COBERTURA A DANOS ACIDENTAIS COMO QUEDAS, COLISÕES, DERRAMAMENTO DE LÍQUIDOS E SOBRECARGA ELÉTRICA. CADA EQUIPAMENTO COBERTO PELA GARANTIA PODERÁ ACIONAR ESSA COBERTURA, PELO MENOS, UMA VEZ AO ANO.').
clause_of('c167_2023_et_00123','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',123,'8. GARANTIA DOS PRODUTOS A GARANTIA DEVERÁ SER FORNECIDA PELO FABRICANTE DO EQUIPAMENTO, PELO PERÍODO DE 36 (TRINTA E SEIS) MESES, CONTADOS A PARTIR DA DATA DE EMISSÃO DO TERMO DE RECEBIMENTO DEFINITIVO DOS EQUIPAMENTOS ENTREGUES, ABRANGENDO A REPOSIÇÃO TOTAL DE COMPONENTES E EQUIPAMENTOS EM CASO DE DEFEITO, INCLUINDO AS BATERIAS, DRIVERS E FIRMWARE, SEM CUSTO ADICIONAL PARA O BNDES. O SERVIÇO DE GARANTIA DEVE INCLUIR COBERTURA A DANOS ACIDENTAIS COMO QUEDAS, COLISÕES, DERRAMAMENTO DE LÍQUIDOS E SOBRECARGA ELÉTRICA. CADA EQUIPAMENTO COBERTO PELA GARANTIA PODERÁ ACIONAR ESSA COBERTURA, PELO MENOS, UMA VEZ AO ANO.').
et_source_item('et_ocs_167_2023',123,'8').
et_source_location('et_ocs_167_2023',123,pages([31])).
et_specification('et_ocs_167_2023',123,'notebook_supply_and_warranty','documented_item','8. GARANTIA DOS PRODUTOS A GARANTIA DEVERÁ SER FORNECIDA PELO FABRICANTE DO EQUIPAMENTO, PELO PERÍODO DE 36 (TRINTA E SEIS) MESES, CONTADOS A PARTIR DA DATA DE EMISSÃO DO TERMO DE RECEBIMENTO DEFINITIVO DOS EQUIPAMENTOS ENTREGUES, ABRANGENDO A REPOSIÇÃO TOTAL DE COMPONENTES E EQUIPAMENTOS EM CASO DE DEFEITO, INCLUINDO AS BATERIAS, DRIVERS E FIRMWARE, SEM CUSTO ADICIONAL PARA O BNDES. O SERVIÇO DE GARANTIA DEVE INCLUIR COBERTURA A DANOS ACIDENTAIS COMO QUEDAS, COLISÕES, DERRAMAMENTO DE LÍQUIDOS E SOBRECARGA ELÉTRICA. CADA EQUIPAMENTO COBERTO PELA GARANTIA PODERÁ ACIONAR ESSA COBERTURA, PELO MENOS, UMA VEZ AO ANO.').
et_provenance('c167_2023_et_00123','et_ocs_167_2023',paragraphs([123])).
et_provenance_page('c167_2023_et_00123','et_ocs_167_2023',pages([31])).
et_clause_scope('c167_2023_et_00123','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00124','ET 8.2.1','8.2.1. NA HIPÓTESE DE O FABRICANTE DO EQUIPAMENTO NÃO PRESTAR SERVIÇO DE GARANTIA COM COBERTURA A DANOS ACIDENTAIS, A CONTRATADA PODERÁ OFERTAR, COMO ALTERNATIVA À ESTA COBERTURA, UMA RESERVA TÉCNICA COMPOSTA POR 6% (SEIS POR CENTO) DO TOTAL DE NOTEBOOKS. A ENTREGA DOS NOTEBOOKS QUE COMPÕEM A RESERVA TÉCNICA DEVERÁ SER FEITA EM CONJUNTO COM A ENTREGA PRINCIPAL E DEVERÁ OBSERVAR AS MESMAS CONDIÇÕES E PRAZOS. O SERVIÇO DE GARANTIA SERÁ PRESTADO NAS INSTALAÇÕES DO BNDES (“ON SITE”) SITUADAS NO RIO DE JANEIRO, EM SÃO PAULO, EM BRASÍLIA E NO RECIFE, COM REPOSIÇÃO TOTAL DAS PEÇAS E/OU EQUIPAMENTOS EM CASO DE DEFEITOS. NA IMPOSSIBILIDADE DE REPOSIÇÃO DE PEÇAS E/OU COMPONENTES, ESTES DEVERÃO SER SUBSTITUÍDOS POR SOLUÇÕES COMPATÍVEIS QUE NÃO PREJUDIQUEM O DESEMPENHO DOS EQUIPAMENTOS, SEM CUSTO ADICIONAL PARA O BNDES E MEDIANTE SUA PRÉVIA APROVAÇÃO. O ATENDIMENTO DEVERÁ SER REALIZADO DE SEGUNDA A SEXTA-FEIRA, NO HORÁRIO DE 9 ÀS 19 HORAS, NOS LOCAIS ESPECIFICADOS NO ITEM 9.7. DEVERÁ SER DISPONIBILIZADO TELEFONE COM LIGAÇÃO GRATUITA (DO TIPO 0800) OU TELEFONE LOCAL DO MUNICÍPIO DO RIO DE JANEIRO, BEM COMO ENDEREÇO DE CORREIO ELETRÔNICO (E-MAIL) PARA REGISTRAR A ABERTURA DE CHAMADOS. O TEMPO DE RESOLUÇÃO DE PROBLEMAS, INCLUINDO EVENTUAIS REPAROS E/OU SUBSTITUIÇÃO DE COMPONENTES, NÃO DEVERÁ SER SUPERIOR A 5 (CINCO) DIAS ÚTEIS APÓS A ABERTURA DO CHAMADO. HAVENDO NECESSIDADE DE RETIRADA DE EQUIPAMENTO DAS DEPENDÊNCIAS DO BNDES, SUA SUBSTITUIÇÃO POR EQUIPAMENTO COM CONFIGURAÇÃO IGUAL OU SUPERIOR À ORIGINAL DEVERÁ OCORRER NO PRAZO MÁXIMO DE 5 (CINCO) DIAS ÚTEIS APÓS A RETIRADA DO EQUIPAMENTO. AS DESPESAS REFERENTES AOS EQUIPAMENTOS OU COMPONENTES SUBSTITUÍDOS, COMO TRANSPORTE, IMPOSTOS E SEGUROS, SÃO DE RESPONSABILIDADE DA CONTRATADA. A CADA ABERTURA DE CHAMADO TÉCNICO, DEVERÁ SER APRESENTADO AO SETOR DE MANUTENÇÃO DO BNDES UM RELATÓRIO DE ATENDIMENTO TÉCNICO (RAT), COM NUMERAÇÃO PARA CADA ATENDIMENTO, CONSTANDO DATA E HORA').
clause_of('c167_2023_et_00124','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',124,'8.2.1. NA HIPÓTESE DE O FABRICANTE DO EQUIPAMENTO NÃO PRESTAR SERVIÇO DE GARANTIA COM COBERTURA A DANOS ACIDENTAIS, A CONTRATADA PODERÁ OFERTAR, COMO ALTERNATIVA À ESTA COBERTURA, UMA RESERVA TÉCNICA COMPOSTA POR 6% (SEIS POR CENTO) DO TOTAL DE NOTEBOOKS. A ENTREGA DOS NOTEBOOKS QUE COMPÕEM A RESERVA TÉCNICA DEVERÁ SER FEITA EM CONJUNTO COM A ENTREGA PRINCIPAL E DEVERÁ OBSERVAR AS MESMAS CONDIÇÕES E PRAZOS. O SERVIÇO DE GARANTIA SERÁ PRESTADO NAS INSTALAÇÕES DO BNDES (“ON SITE”) SITUADAS NO RIO DE JANEIRO, EM SÃO PAULO, EM BRASÍLIA E NO RECIFE, COM REPOSIÇÃO TOTAL DAS PEÇAS E/OU EQUIPAMENTOS EM CASO DE DEFEITOS. NA IMPOSSIBILIDADE DE REPOSIÇÃO DE PEÇAS E/OU COMPONENTES, ESTES DEVERÃO SER SUBSTITUÍDOS POR SOLUÇÕES COMPATÍVEIS QUE NÃO PREJUDIQUEM O DESEMPENHO DOS EQUIPAMENTOS, SEM CUSTO ADICIONAL PARA O BNDES E MEDIANTE SUA PRÉVIA APROVAÇÃO. O ATENDIMENTO DEVERÁ SER REALIZADO DE SEGUNDA A SEXTA-FEIRA, NO HORÁRIO DE 9 ÀS 19 HORAS, NOS LOCAIS ESPECIFICADOS NO ITEM 9.7. DEVERÁ SER DISPONIBILIZADO TELEFONE COM LIGAÇÃO GRATUITA (DO TIPO 0800) OU TELEFONE LOCAL DO MUNICÍPIO DO RIO DE JANEIRO, BEM COMO ENDEREÇO DE CORREIO ELETRÔNICO (E-MAIL) PARA REGISTRAR A ABERTURA DE CHAMADOS. O TEMPO DE RESOLUÇÃO DE PROBLEMAS, INCLUINDO EVENTUAIS REPAROS E/OU SUBSTITUIÇÃO DE COMPONENTES, NÃO DEVERÁ SER SUPERIOR A 5 (CINCO) DIAS ÚTEIS APÓS A ABERTURA DO CHAMADO. HAVENDO NECESSIDADE DE RETIRADA DE EQUIPAMENTO DAS DEPENDÊNCIAS DO BNDES, SUA SUBSTITUIÇÃO POR EQUIPAMENTO COM CONFIGURAÇÃO IGUAL OU SUPERIOR À ORIGINAL DEVERÁ OCORRER NO PRAZO MÁXIMO DE 5 (CINCO) DIAS ÚTEIS APÓS A RETIRADA DO EQUIPAMENTO. AS DESPESAS REFERENTES AOS EQUIPAMENTOS OU COMPONENTES SUBSTITUÍDOS, COMO TRANSPORTE, IMPOSTOS E SEGUROS, SÃO DE RESPONSABILIDADE DA CONTRATADA. A CADA ABERTURA DE CHAMADO TÉCNICO, DEVERÁ SER APRESENTADO AO SETOR DE MANUTENÇÃO DO BNDES UM RELATÓRIO DE ATENDIMENTO TÉCNICO (RAT), COM NUMERAÇÃO PARA CADA ATENDIMENTO, CONSTANDO DATA E HORA').
et_source_item('et_ocs_167_2023',124,'8.2.1').
et_source_location('et_ocs_167_2023',124,pages([31])).
et_specification('et_ocs_167_2023',124,'notebook_supply_and_warranty','documented_item','8.2.1. NA HIPÓTESE DE O FABRICANTE DO EQUIPAMENTO NÃO PRESTAR SERVIÇO DE GARANTIA COM COBERTURA A DANOS ACIDENTAIS, A CONTRATADA PODERÁ OFERTAR, COMO ALTERNATIVA À ESTA COBERTURA, UMA RESERVA TÉCNICA COMPOSTA POR 6% (SEIS POR CENTO) DO TOTAL DE NOTEBOOKS. A ENTREGA DOS NOTEBOOKS QUE COMPÕEM A RESERVA TÉCNICA DEVERÁ SER FEITA EM CONJUNTO COM A ENTREGA PRINCIPAL E DEVERÁ OBSERVAR AS MESMAS CONDIÇÕES E PRAZOS. O SERVIÇO DE GARANTIA SERÁ PRESTADO NAS INSTALAÇÕES DO BNDES (“ON SITE”) SITUADAS NO RIO DE JANEIRO, EM SÃO PAULO, EM BRASÍLIA E NO RECIFE, COM REPOSIÇÃO TOTAL DAS PEÇAS E/OU EQUIPAMENTOS EM CASO DE DEFEITOS. NA IMPOSSIBILIDADE DE REPOSIÇÃO DE PEÇAS E/OU COMPONENTES, ESTES DEVERÃO SER SUBSTITUÍDOS POR SOLUÇÕES COMPATÍVEIS QUE NÃO PREJUDIQUEM O DESEMPENHO DOS EQUIPAMENTOS, SEM CUSTO ADICIONAL PARA O BNDES E MEDIANTE SUA PRÉVIA APROVAÇÃO. O ATENDIMENTO DEVERÁ SER REALIZADO DE SEGUNDA A SEXTA-FEIRA, NO HORÁRIO DE 9 ÀS 19 HORAS, NOS LOCAIS ESPECIFICADOS NO ITEM 9.7. DEVERÁ SER DISPONIBILIZADO TELEFONE COM LIGAÇÃO GRATUITA (DO TIPO 0800) OU TELEFONE LOCAL DO MUNICÍPIO DO RIO DE JANEIRO, BEM COMO ENDEREÇO DE CORREIO ELETRÔNICO (E-MAIL) PARA REGISTRAR A ABERTURA DE CHAMADOS. O TEMPO DE RESOLUÇÃO DE PROBLEMAS, INCLUINDO EVENTUAIS REPAROS E/OU SUBSTITUIÇÃO DE COMPONENTES, NÃO DEVERÁ SER SUPERIOR A 5 (CINCO) DIAS ÚTEIS APÓS A ABERTURA DO CHAMADO. HAVENDO NECESSIDADE DE RETIRADA DE EQUIPAMENTO DAS DEPENDÊNCIAS DO BNDES, SUA SUBSTITUIÇÃO POR EQUIPAMENTO COM CONFIGURAÇÃO IGUAL OU SUPERIOR À ORIGINAL DEVERÁ OCORRER NO PRAZO MÁXIMO DE 5 (CINCO) DIAS ÚTEIS APÓS A RETIRADA DO EQUIPAMENTO. AS DESPESAS REFERENTES AOS EQUIPAMENTOS OU COMPONENTES SUBSTITUÍDOS, COMO TRANSPORTE, IMPOSTOS E SEGUROS, SÃO DE RESPONSABILIDADE DA CONTRATADA. A CADA ABERTURA DE CHAMADO TÉCNICO, DEVERÁ SER APRESENTADO AO SETOR DE MANUTENÇÃO DO BNDES UM RELATÓRIO DE ATENDIMENTO TÉCNICO (RAT), COM NUMERAÇÃO PARA CADA ATENDIMENTO, CONSTANDO DATA E HORA').
et_provenance('c167_2023_et_00124','et_ocs_167_2023',paragraphs([124])).
et_provenance_page('c167_2023_et_00124','et_ocs_167_2023',pages([31])).
et_clause_scope('c167_2023_et_00124','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00125','ET 8.2.1','DE ABERTURA E DE CONCLUSÃO, DESCREVENDO OS PROBLEMAS E DEFEITOS APRESENTADOS, BEM COMO OS PROCEDIMENTOS EFETUADOS PARA A EFETIVAÇÃO DO REPARO, EM LETRA LEGÍVEL E COM IDENTIFICAÇÃO DO TÉCNICO QUE EFETUOU O REPARO.').
clause_of('c167_2023_et_00125','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',125,'DE ABERTURA E DE CONCLUSÃO, DESCREVENDO OS PROBLEMAS E DEFEITOS APRESENTADOS, BEM COMO OS PROCEDIMENTOS EFETUADOS PARA A EFETIVAÇÃO DO REPARO, EM LETRA LEGÍVEL E COM IDENTIFICAÇÃO DO TÉCNICO QUE EFETUOU O REPARO.').
et_source_item('et_ocs_167_2023',125,'pagina_32').
et_source_location('et_ocs_167_2023',125,pages([32])).
et_specification('et_ocs_167_2023',125,'notebook_supply_and_warranty','documented_item','DE ABERTURA E DE CONCLUSÃO, DESCREVENDO OS PROBLEMAS E DEFEITOS APRESENTADOS, BEM COMO OS PROCEDIMENTOS EFETUADOS PARA A EFETIVAÇÃO DO REPARO, EM LETRA LEGÍVEL E COM IDENTIFICAÇÃO DO TÉCNICO QUE EFETUOU O REPARO.').
et_provenance('c167_2023_et_00125','et_ocs_167_2023',paragraphs([125])).
et_provenance_page('c167_2023_et_00125','et_ocs_167_2023',pages([32])).
et_clause_scope('c167_2023_et_00125','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00126','ET 9','9. PRAZO, LOCAL E CONDIÇÕES DE ENTREGA E RECEBIMENTO DOS EQUIPAMENTOS Juntamente com cada conjunto de equipamentos, deverá ser entregue uma lista em arquivo eletrônico (em formato .xls, .csv ou .txt) com o número de série do equipamento associado. TODOS OS EQUIPAMENTOS ENTREGUES NO ESCOPO DE UM MESMO CONTRATO DEVERÃO SER IDÊNTICOS, NÃO SENDO PERMITIDA NENHUMA DIFERENÇA DE CONFIGURAÇÃO DE HARDWARE, DE SOFTWARE E DE APARÊNCIA VISUAL ENTRE ELES. NA OCASIÃO DA ENTREGA, DEVERÁ SER FEITA, JUNTO AO BNDES, PROVA DE PROCEDÊNCIA DOS EQUIPAMENTOS, POR INTERMÉDIO DA APRESENTAÇÃO DE NOTA FISCAL, FABRICADOS EM TERRITÓRIO NACIONAL OU PARA OS IMPORTADOS QUE TENHAM SIDO ADQUIRIDOS DIRETAMENTE PELA REPRESENTAÇÃO DO FABRICANTE ESTABELECIDA EM TERRITÓRIO NACIONAL. PARA EQUIPAMENTOS FABRICADOS NO EXTERIOR, QUE TENHAM SIDO IMPORTADOS DIRETAMENTE PELA CONTRATADA, SERÁ OBRIGATÓRIO APRESENTAR, TAMBÉM, O COMPROVANTE DE IMPORTAÇÃO EMITIDO PELA ALFÂNDEGA BRASILEIRA, JUNTAMENTE COM A COMPROVAÇÃO DA QUITAÇÃO DO TRIBUTO ESTADUAL CORRESPONDENTE OU DOCUMENTO EQUIVALENTE. FICA A CRITÉRIO DO BNDES A COMPROVAÇÃO, JUNTO AO FABRICANTE, DA PROCEDÊNCIA DO EQUIPAMENTO. A Contratada para o item I deverá entregar, em até 45 (quarenta e cinco) dias corridos, a contar da sua convocação pelo BNDES, o quantitativo de 100 (cem) notebooks. Os 398 (trezentos e noventa e oito) notebooks restantes, poderão ser entregues em até 90 (noventa) dias corridos da referida convocação. Após cada entrega, será emitido o Termo de Recebimento Provisório correspondente à parcela entregue. A Contratada para o item II deverá entregar todos os equipamentos em até 90 (noventa) dias corridos, a contar da sua convocação pelo BNDES. Após a entrega, será emitido o Termo de Recebimento Provisório. A Contratada deverá informar a data de entrega com pelo menos 3 (três) dias úteis de antecedência. AS ENTREGAS DEVERÃO SER REALIZADAS EM DIAS ÚTEIS, DAS 10 ÀS 17 HORAS (HORÁRIO LOCAL), NO SEGUINTE ENDEREÇO DO BNDES:').
clause_of('c167_2023_et_00126','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',126,'9. PRAZO, LOCAL E CONDIÇÕES DE ENTREGA E RECEBIMENTO DOS EQUIPAMENTOS Juntamente com cada conjunto de equipamentos, deverá ser entregue uma lista em arquivo eletrônico (em formato .xls, .csv ou .txt) com o número de série do equipamento associado. TODOS OS EQUIPAMENTOS ENTREGUES NO ESCOPO DE UM MESMO CONTRATO DEVERÃO SER IDÊNTICOS, NÃO SENDO PERMITIDA NENHUMA DIFERENÇA DE CONFIGURAÇÃO DE HARDWARE, DE SOFTWARE E DE APARÊNCIA VISUAL ENTRE ELES. NA OCASIÃO DA ENTREGA, DEVERÁ SER FEITA, JUNTO AO BNDES, PROVA DE PROCEDÊNCIA DOS EQUIPAMENTOS, POR INTERMÉDIO DA APRESENTAÇÃO DE NOTA FISCAL, FABRICADOS EM TERRITÓRIO NACIONAL OU PARA OS IMPORTADOS QUE TENHAM SIDO ADQUIRIDOS DIRETAMENTE PELA REPRESENTAÇÃO DO FABRICANTE ESTABELECIDA EM TERRITÓRIO NACIONAL. PARA EQUIPAMENTOS FABRICADOS NO EXTERIOR, QUE TENHAM SIDO IMPORTADOS DIRETAMENTE PELA CONTRATADA, SERÁ OBRIGATÓRIO APRESENTAR, TAMBÉM, O COMPROVANTE DE IMPORTAÇÃO EMITIDO PELA ALFÂNDEGA BRASILEIRA, JUNTAMENTE COM A COMPROVAÇÃO DA QUITAÇÃO DO TRIBUTO ESTADUAL CORRESPONDENTE OU DOCUMENTO EQUIVALENTE. FICA A CRITÉRIO DO BNDES A COMPROVAÇÃO, JUNTO AO FABRICANTE, DA PROCEDÊNCIA DO EQUIPAMENTO. A Contratada para o item I deverá entregar, em até 45 (quarenta e cinco) dias corridos, a contar da sua convocação pelo BNDES, o quantitativo de 100 (cem) notebooks. Os 398 (trezentos e noventa e oito) notebooks restantes, poderão ser entregues em até 90 (noventa) dias corridos da referida convocação. Após cada entrega, será emitido o Termo de Recebimento Provisório correspondente à parcela entregue. A Contratada para o item II deverá entregar todos os equipamentos em até 90 (noventa) dias corridos, a contar da sua convocação pelo BNDES. Após a entrega, será emitido o Termo de Recebimento Provisório. A Contratada deverá informar a data de entrega com pelo menos 3 (três) dias úteis de antecedência. AS ENTREGAS DEVERÃO SER REALIZADAS EM DIAS ÚTEIS, DAS 10 ÀS 17 HORAS (HORÁRIO LOCAL), NO SEGUINTE ENDEREÇO DO BNDES:').
et_source_item('et_ocs_167_2023',126,'9').
et_source_location('et_ocs_167_2023',126,pages([32])).
et_specification('et_ocs_167_2023',126,'notebook_supply_and_warranty','documented_item','9. PRAZO, LOCAL E CONDIÇÕES DE ENTREGA E RECEBIMENTO DOS EQUIPAMENTOS Juntamente com cada conjunto de equipamentos, deverá ser entregue uma lista em arquivo eletrônico (em formato .xls, .csv ou .txt) com o número de série do equipamento associado. TODOS OS EQUIPAMENTOS ENTREGUES NO ESCOPO DE UM MESMO CONTRATO DEVERÃO SER IDÊNTICOS, NÃO SENDO PERMITIDA NENHUMA DIFERENÇA DE CONFIGURAÇÃO DE HARDWARE, DE SOFTWARE E DE APARÊNCIA VISUAL ENTRE ELES. NA OCASIÃO DA ENTREGA, DEVERÁ SER FEITA, JUNTO AO BNDES, PROVA DE PROCEDÊNCIA DOS EQUIPAMENTOS, POR INTERMÉDIO DA APRESENTAÇÃO DE NOTA FISCAL, FABRICADOS EM TERRITÓRIO NACIONAL OU PARA OS IMPORTADOS QUE TENHAM SIDO ADQUIRIDOS DIRETAMENTE PELA REPRESENTAÇÃO DO FABRICANTE ESTABELECIDA EM TERRITÓRIO NACIONAL. PARA EQUIPAMENTOS FABRICADOS NO EXTERIOR, QUE TENHAM SIDO IMPORTADOS DIRETAMENTE PELA CONTRATADA, SERÁ OBRIGATÓRIO APRESENTAR, TAMBÉM, O COMPROVANTE DE IMPORTAÇÃO EMITIDO PELA ALFÂNDEGA BRASILEIRA, JUNTAMENTE COM A COMPROVAÇÃO DA QUITAÇÃO DO TRIBUTO ESTADUAL CORRESPONDENTE OU DOCUMENTO EQUIVALENTE. FICA A CRITÉRIO DO BNDES A COMPROVAÇÃO, JUNTO AO FABRICANTE, DA PROCEDÊNCIA DO EQUIPAMENTO. A Contratada para o item I deverá entregar, em até 45 (quarenta e cinco) dias corridos, a contar da sua convocação pelo BNDES, o quantitativo de 100 (cem) notebooks. Os 398 (trezentos e noventa e oito) notebooks restantes, poderão ser entregues em até 90 (noventa) dias corridos da referida convocação. Após cada entrega, será emitido o Termo de Recebimento Provisório correspondente à parcela entregue. A Contratada para o item II deverá entregar todos os equipamentos em até 90 (noventa) dias corridos, a contar da sua convocação pelo BNDES. Após a entrega, será emitido o Termo de Recebimento Provisório. A Contratada deverá informar a data de entrega com pelo menos 3 (três) dias úteis de antecedência. AS ENTREGAS DEVERÃO SER REALIZADAS EM DIAS ÚTEIS, DAS 10 ÀS 17 HORAS (HORÁRIO LOCAL), NO SEGUINTE ENDEREÇO DO BNDES:').
et_provenance('c167_2023_et_00126','et_ocs_167_2023',paragraphs([126])).
et_provenance_page('c167_2023_et_00126','et_ocs_167_2023',pages([32])).
et_clause_scope('c167_2023_et_00126','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00127','ET 9.7.1','9.7.1. Edifício de Serviços do Rio de Janeiro - EDSERJ, situado à Avenida República do Chile, nº 100, Subsolo 2, Almoxarifado, Centro, Rio de Janeiro - RJ No prazo de até 10 (dez) dias úteis, a contar da emissão do Termo de Recebimento Provisório, a Comissão de Recebimento do BNDES avaliará uma parcela aleatória de 10% (dez por cento) do quantitativo total dos equipamentos entregues. Caso o número de equipamentos com defeitos e não conformidades seja menor ou igual a 10% (dez por cento) da referida parcela, o quantitativo total será considerado conforme, sem prejuízo do acionamento da garantia para os eventuais equipamentos defeituosos, sendo emitido o Termo de Recebimento Definitivo. Caso o quantitativo de bens a serem entregues seja considerado não conforme, ou seja, o número de equipamentos com defeitos e não conformidades seja maior que 10% (dez por cento) da parcela verificada, a Contratada terá o prazo de 10 (dez) dias úteis, a contar').
clause_of('c167_2023_et_00127','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',127,'9.7.1. Edifício de Serviços do Rio de Janeiro - EDSERJ, situado à Avenida República do Chile, nº 100, Subsolo 2, Almoxarifado, Centro, Rio de Janeiro - RJ No prazo de até 10 (dez) dias úteis, a contar da emissão do Termo de Recebimento Provisório, a Comissão de Recebimento do BNDES avaliará uma parcela aleatória de 10% (dez por cento) do quantitativo total dos equipamentos entregues. Caso o número de equipamentos com defeitos e não conformidades seja menor ou igual a 10% (dez por cento) da referida parcela, o quantitativo total será considerado conforme, sem prejuízo do acionamento da garantia para os eventuais equipamentos defeituosos, sendo emitido o Termo de Recebimento Definitivo. Caso o quantitativo de bens a serem entregues seja considerado não conforme, ou seja, o número de equipamentos com defeitos e não conformidades seja maior que 10% (dez por cento) da parcela verificada, a Contratada terá o prazo de 10 (dez) dias úteis, a contar').
et_source_item('et_ocs_167_2023',127,'9.7.1').
et_source_location('et_ocs_167_2023',127,pages([32])).
et_specification('et_ocs_167_2023',127,'notebook_supply_and_warranty','documented_item','9.7.1. Edifício de Serviços do Rio de Janeiro - EDSERJ, situado à Avenida República do Chile, nº 100, Subsolo 2, Almoxarifado, Centro, Rio de Janeiro - RJ No prazo de até 10 (dez) dias úteis, a contar da emissão do Termo de Recebimento Provisório, a Comissão de Recebimento do BNDES avaliará uma parcela aleatória de 10% (dez por cento) do quantitativo total dos equipamentos entregues. Caso o número de equipamentos com defeitos e não conformidades seja menor ou igual a 10% (dez por cento) da referida parcela, o quantitativo total será considerado conforme, sem prejuízo do acionamento da garantia para os eventuais equipamentos defeituosos, sendo emitido o Termo de Recebimento Definitivo. Caso o quantitativo de bens a serem entregues seja considerado não conforme, ou seja, o número de equipamentos com defeitos e não conformidades seja maior que 10% (dez por cento) da parcela verificada, a Contratada terá o prazo de 10 (dez) dias úteis, a contar').
et_provenance('c167_2023_et_00127','et_ocs_167_2023',paragraphs([127])).
et_provenance_page('c167_2023_et_00127','et_ocs_167_2023',pages([32])).
et_clause_scope('c167_2023_et_00127','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00128','ET 9.7.1','da sua convocação pelo BNDES, para substituir a totalidade dos equipamentos fornecidos.').
clause_of('c167_2023_et_00128','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',128,'da sua convocação pelo BNDES, para substituir a totalidade dos equipamentos fornecidos.').
et_source_item('et_ocs_167_2023',128,'pagina_33').
et_source_location('et_ocs_167_2023',128,pages([33])).
et_specification('et_ocs_167_2023',128,'notebook_supply_and_warranty','documented_item','da sua convocação pelo BNDES, para substituir a totalidade dos equipamentos fornecidos.').
et_provenance('c167_2023_et_00128','et_ocs_167_2023',paragraphs([128])).
et_provenance_page('c167_2023_et_00128','et_ocs_167_2023',pages([33])).
et_clause_scope('c167_2023_et_00128','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00129','ET 9.10.1','9.10.1. A Comissão de Recebimento do BNDES avaliará, no máximo, até 2 (dois) lotes de equipamentos. Caso ambas sejam consideradas não conformes, a Contratada estará sujeita às penalidades previstas contratualmente. Verificado o atendimento das especificações, quantidades, condições e obrigações previstas neste Termo de Referência, no Contrato e seus demais Anexos, os equipamentos serão recebidos definitivamente pela Comissão de Recebimento do BNDES, com a emissão do respectivo Termo de Recebimento Definitivo, em até 30 (trinta) dias úteis a contar do recebimento provisório, sendo observado que o recebimento definitivo do objeto: I. constitui condição indispensável para o pagamento do valor ajustado; II. não exclui a responsabilidade do Contratado por vícios revelados posteriormente, nem pela garantia dos bens entregues;').
clause_of('c167_2023_et_00129','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',129,'9.10.1. A Comissão de Recebimento do BNDES avaliará, no máximo, até 2 (dois) lotes de equipamentos. Caso ambas sejam consideradas não conformes, a Contratada estará sujeita às penalidades previstas contratualmente. Verificado o atendimento das especificações, quantidades, condições e obrigações previstas neste Termo de Referência, no Contrato e seus demais Anexos, os equipamentos serão recebidos definitivamente pela Comissão de Recebimento do BNDES, com a emissão do respectivo Termo de Recebimento Definitivo, em até 30 (trinta) dias úteis a contar do recebimento provisório, sendo observado que o recebimento definitivo do objeto: I. constitui condição indispensável para o pagamento do valor ajustado; II. não exclui a responsabilidade do Contratado por vícios revelados posteriormente, nem pela garantia dos bens entregues;').
et_source_item('et_ocs_167_2023',129,'9.10.1').
et_source_location('et_ocs_167_2023',129,pages([33])).
et_specification('et_ocs_167_2023',129,'notebook_supply_and_warranty','documented_item','9.10.1. A Comissão de Recebimento do BNDES avaliará, no máximo, até 2 (dois) lotes de equipamentos. Caso ambas sejam consideradas não conformes, a Contratada estará sujeita às penalidades previstas contratualmente. Verificado o atendimento das especificações, quantidades, condições e obrigações previstas neste Termo de Referência, no Contrato e seus demais Anexos, os equipamentos serão recebidos definitivamente pela Comissão de Recebimento do BNDES, com a emissão do respectivo Termo de Recebimento Definitivo, em até 30 (trinta) dias úteis a contar do recebimento provisório, sendo observado que o recebimento definitivo do objeto: I. constitui condição indispensável para o pagamento do valor ajustado; II. não exclui a responsabilidade do Contratado por vícios revelados posteriormente, nem pela garantia dos bens entregues;').
et_provenance('c167_2023_et_00129','et_ocs_167_2023',paragraphs([129])).
et_provenance_page('c167_2023_et_00129','et_ocs_167_2023',pages([33])).
et_clause_scope('c167_2023_et_00129','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00130','ET 10','10. FORMA E CONDIÇÕES DE PAGAMENTO O pagamento pelos equipamentos adquiridos será efetuado em até 10 (dez) dias úteis, a contar da emissão do respectivo Termo de Recebimento Definitivo. Nos casos de atraso na entrega dos equipamentos (itens 9.4 e 9.10), a Contratada incorrerá em ajuste de pagamento de 0,2% (dois décimos por cento) por dia útil de atraso, sobre o valor de fornecimento dos equipamentos não entregues.').
clause_of('c167_2023_et_00130','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',130,'10. FORMA E CONDIÇÕES DE PAGAMENTO O pagamento pelos equipamentos adquiridos será efetuado em até 10 (dez) dias úteis, a contar da emissão do respectivo Termo de Recebimento Definitivo. Nos casos de atraso na entrega dos equipamentos (itens 9.4 e 9.10), a Contratada incorrerá em ajuste de pagamento de 0,2% (dois décimos por cento) por dia útil de atraso, sobre o valor de fornecimento dos equipamentos não entregues.').
et_source_item('et_ocs_167_2023',130,'10').
et_source_location('et_ocs_167_2023',130,pages([33])).
et_specification('et_ocs_167_2023',130,'notebook_supply_and_warranty','documented_item','10. FORMA E CONDIÇÕES DE PAGAMENTO O pagamento pelos equipamentos adquiridos será efetuado em até 10 (dez) dias úteis, a contar da emissão do respectivo Termo de Recebimento Definitivo. Nos casos de atraso na entrega dos equipamentos (itens 9.4 e 9.10), a Contratada incorrerá em ajuste de pagamento de 0,2% (dois décimos por cento) por dia útil de atraso, sobre o valor de fornecimento dos equipamentos não entregues.').
et_provenance('c167_2023_et_00130','et_ocs_167_2023',paragraphs([130])).
et_provenance_page('c167_2023_et_00130','et_ocs_167_2023',pages([33])).
et_clause_scope('c167_2023_et_00130','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00131','ET 11','11. PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais ou legais, bem como em caso de mora, sem motivo justificado a CONTRATADA ficará sujeita às seguintes penalidades:').
clause_of('c167_2023_et_00131','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',131,'11. PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais ou legais, bem como em caso de mora, sem motivo justificado a CONTRATADA ficará sujeita às seguintes penalidades:').
et_source_item('et_ocs_167_2023',131,'11').
et_source_location('et_ocs_167_2023',131,pages([33])).
et_specification('et_ocs_167_2023',131,'notebook_supply_and_warranty','documented_item','11. PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais ou legais, bem como em caso de mora, sem motivo justificado a CONTRATADA ficará sujeita às seguintes penalidades:').
et_provenance('c167_2023_et_00131','et_ocs_167_2023',paragraphs([131])).
et_provenance_page('c167_2023_et_00131','et_ocs_167_2023',pages([33])).
et_clause_scope('c167_2023_et_00131','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00132','ET 11.1.1','11.1.1. Advertência;').
clause_of('c167_2023_et_00132','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',132,'11.1.1. Advertência;').
et_source_item('et_ocs_167_2023',132,'11.1.1').
et_source_location('et_ocs_167_2023',132,pages([33])).
et_specification('et_ocs_167_2023',132,'notebook_supply_and_warranty','documented_item','11.1.1. Advertência;').
et_provenance('c167_2023_et_00132','et_ocs_167_2023',paragraphs([132])).
et_provenance_page('c167_2023_et_00132','et_ocs_167_2023',pages([33])).
et_clause_scope('c167_2023_et_00132','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00133','ET 11.1.2','11.1.2. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor Global do respectivo Contrato, para o descumprimento de quaisquer obrigações contratuais; O valor total das multas aplicadas não poderá exceder a 30% (trinta por cento) do valor global do respectivo Contrato; Em qualquer hipótese de aplicação de penalidades serão assegurados à Contratada o contraditório e a ampla defesa. Em caso de descumprimento de qualquer das obrigações decorrentes da garantia dos equipamentos, a Contratada estará sujeita à abertura de Processo Administrativo Punitivo e à aplicação das penalidades cabíveis mesmo após o término da vigência contratual.').
clause_of('c167_2023_et_00133','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',133,'11.1.2. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor Global do respectivo Contrato, para o descumprimento de quaisquer obrigações contratuais; O valor total das multas aplicadas não poderá exceder a 30% (trinta por cento) do valor global do respectivo Contrato; Em qualquer hipótese de aplicação de penalidades serão assegurados à Contratada o contraditório e a ampla defesa. Em caso de descumprimento de qualquer das obrigações decorrentes da garantia dos equipamentos, a Contratada estará sujeita à abertura de Processo Administrativo Punitivo e à aplicação das penalidades cabíveis mesmo após o término da vigência contratual.').
et_source_item('et_ocs_167_2023',133,'11.1.2').
et_source_location('et_ocs_167_2023',133,pages([33])).
et_specification('et_ocs_167_2023',133,'notebook_supply_and_warranty','documented_item','11.1.2. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor Global do respectivo Contrato, para o descumprimento de quaisquer obrigações contratuais; O valor total das multas aplicadas não poderá exceder a 30% (trinta por cento) do valor global do respectivo Contrato; Em qualquer hipótese de aplicação de penalidades serão assegurados à Contratada o contraditório e a ampla defesa. Em caso de descumprimento de qualquer das obrigações decorrentes da garantia dos equipamentos, a Contratada estará sujeita à abertura de Processo Administrativo Punitivo e à aplicação das penalidades cabíveis mesmo após o término da vigência contratual.').
et_provenance('c167_2023_et_00133','et_ocs_167_2023',paragraphs([133])).
et_provenance_page('c167_2023_et_00133','et_ocs_167_2023',pages([33])).
et_clause_scope('c167_2023_et_00133','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00134','ET 12','12. PRAZO DE VIGÊNCIA DOS CONTRATOS Os Contratos a serem celebrados com as vencedoras do certame deverão ter a vigência de 6 (seis) meses, contados da assinatura do Contrato.').
clause_of('c167_2023_et_00134','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',134,'12. PRAZO DE VIGÊNCIA DOS CONTRATOS Os Contratos a serem celebrados com as vencedoras do certame deverão ter a vigência de 6 (seis) meses, contados da assinatura do Contrato.').
et_source_item('et_ocs_167_2023',134,'12').
et_source_location('et_ocs_167_2023',134,pages([33])).
et_specification('et_ocs_167_2023',134,'notebook_supply_and_warranty','documented_item','12. PRAZO DE VIGÊNCIA DOS CONTRATOS Os Contratos a serem celebrados com as vencedoras do certame deverão ter a vigência de 6 (seis) meses, contados da assinatura do Contrato.').
et_provenance('c167_2023_et_00134','et_ocs_167_2023',paragraphs([134])).
et_provenance_page('c167_2023_et_00134','et_ocs_167_2023',pages([33])).
et_clause_scope('c167_2023_et_00134','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00135','ET 13','13. GARANTIA CONTRATUAL A Licitante vencedora deverá prestar garantia contratual de 5% (cinco por cento)').
clause_of('c167_2023_et_00135','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',135,'13. GARANTIA CONTRATUAL A Licitante vencedora deverá prestar garantia contratual de 5% (cinco por cento)').
et_source_item('et_ocs_167_2023',135,'13').
et_source_location('et_ocs_167_2023',135,pages([33])).
et_specification('et_ocs_167_2023',135,'notebook_supply_and_warranty','documented_item','13. GARANTIA CONTRATUAL A Licitante vencedora deverá prestar garantia contratual de 5% (cinco por cento)').
et_provenance('c167_2023_et_00135','et_ocs_167_2023',paragraphs([135])).
et_provenance_page('c167_2023_et_00135','et_ocs_167_2023',pages([33])).
et_clause_scope('c167_2023_et_00135','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00136','ET 13','sobre o valor global de cada Contrato, em até 10 (dez) dias úteis a contar da convocação do BNDES, após a assinatura do Contrato, prorrogáveis a critério do BNDES, na modalidade que vier a escolher, dentre as previstas no §1º do art. 70, da Lei nº 13.303/2016.').
clause_of('c167_2023_et_00136','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',136,'sobre o valor global de cada Contrato, em até 10 (dez) dias úteis a contar da convocação do BNDES, após a assinatura do Contrato, prorrogáveis a critério do BNDES, na modalidade que vier a escolher, dentre as previstas no §1º do art. 70, da Lei nº 13.303/2016.').
et_source_item('et_ocs_167_2023',136,'pagina_34').
et_source_location('et_ocs_167_2023',136,pages([34])).
et_specification('et_ocs_167_2023',136,'notebook_supply_and_warranty','documented_item','sobre o valor global de cada Contrato, em até 10 (dez) dias úteis a contar da convocação do BNDES, após a assinatura do Contrato, prorrogáveis a critério do BNDES, na modalidade que vier a escolher, dentre as previstas no §1º do art. 70, da Lei nº 13.303/2016.').
et_provenance('c167_2023_et_00136','et_ocs_167_2023',paragraphs([136])).
et_provenance_page('c167_2023_et_00136','et_ocs_167_2023',pages([34])).
et_clause_scope('c167_2023_et_00136','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00137','ET 13.1.1','13.1.1. Por se tratar de uma contratação sem dedicação de mão-de-obra exclusiva, a garantia não necessita abranger débitos trabalhistas e previdenciários.').
clause_of('c167_2023_et_00137','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',137,'13.1.1. Por se tratar de uma contratação sem dedicação de mão-de-obra exclusiva, a garantia não necessita abranger débitos trabalhistas e previdenciários.').
et_source_item('et_ocs_167_2023',137,'13.1.1').
et_source_location('et_ocs_167_2023',137,pages([34])).
et_specification('et_ocs_167_2023',137,'notebook_supply_and_warranty','documented_item','13.1.1. Por se tratar de uma contratação sem dedicação de mão-de-obra exclusiva, a garantia não necessita abranger débitos trabalhistas e previdenciários.').
et_provenance('c167_2023_et_00137','et_ocs_167_2023',paragraphs([137])).
et_provenance_page('c167_2023_et_00137','et_ocs_167_2023',pages([34])).
et_clause_scope('c167_2023_et_00137','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00138','ET 14','14. VALOR ESTIMADO O valor estimado global é de R$ 4.964.855,61 (quatro milhões, novecentos e sessenta e quatro mil, oitocentos e cinquenta e cinco reais e setenta e um centavos) sendo o valor unitário máximo de R$ 7.488,47 (sete mil, quatrocentos e oitenta e oito reais e quarenta e sete centavos), conforme detalhado na tabela a seguir: Valor Valor Total Itens Tipo Cota Descrição Quantidade Unitário Estimado Estimado Livre Computadores portáteis Item I 498 R$ 7.488,47 R$ 3.729.258,06 Concorrência (Notebooks) Exclusivo Computadores portáteis Item II 165 R$ 7.488,47 R$ 1.235.597,55 ME/EPP (Notebooks) Valor Global Estimado R$ 4.964.855,61').
clause_of('c167_2023_et_00138','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',138,'14. VALOR ESTIMADO O valor estimado global é de R$ 4.964.855,61 (quatro milhões, novecentos e sessenta e quatro mil, oitocentos e cinquenta e cinco reais e setenta e um centavos) sendo o valor unitário máximo de R$ 7.488,47 (sete mil, quatrocentos e oitenta e oito reais e quarenta e sete centavos), conforme detalhado na tabela a seguir: Valor Valor Total Itens Tipo Cota Descrição Quantidade Unitário Estimado Estimado Livre Computadores portáteis Item I 498 R$ 7.488,47 R$ 3.729.258,06 Concorrência (Notebooks) Exclusivo Computadores portáteis Item II 165 R$ 7.488,47 R$ 1.235.597,55 ME/EPP (Notebooks) Valor Global Estimado R$ 4.964.855,61').
et_source_item('et_ocs_167_2023',138,'14').
et_source_location('et_ocs_167_2023',138,pages([34])).
et_specification('et_ocs_167_2023',138,'notebook_supply_and_warranty','documented_item','14. VALOR ESTIMADO O valor estimado global é de R$ 4.964.855,61 (quatro milhões, novecentos e sessenta e quatro mil, oitocentos e cinquenta e cinco reais e setenta e um centavos) sendo o valor unitário máximo de R$ 7.488,47 (sete mil, quatrocentos e oitenta e oito reais e quarenta e sete centavos), conforme detalhado na tabela a seguir: Valor Valor Total Itens Tipo Cota Descrição Quantidade Unitário Estimado Estimado Livre Computadores portáteis Item I 498 R$ 7.488,47 R$ 3.729.258,06 Concorrência (Notebooks) Exclusivo Computadores portáteis Item II 165 R$ 7.488,47 R$ 1.235.597,55 ME/EPP (Notebooks) Valor Global Estimado R$ 4.964.855,61').
et_provenance('c167_2023_et_00138','et_ocs_167_2023',paragraphs([138])).
et_provenance_page('c167_2023_et_00138','et_ocs_167_2023',pages([34])).
et_clause_scope('c167_2023_et_00138','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00139','ET 15','15. OBRIGAÇÕES ESPECIAIS DA CONTRATADA Caberá à Contratada cumprir as disposições regulamentares pertinentes a essas especificações técnicas, ficando ainda responsável, além de outras obrigações estipuladas no respectivo Contrato, por:').
clause_of('c167_2023_et_00139','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',139,'15. OBRIGAÇÕES ESPECIAIS DA CONTRATADA Caberá à Contratada cumprir as disposições regulamentares pertinentes a essas especificações técnicas, ficando ainda responsável, além de outras obrigações estipuladas no respectivo Contrato, por:').
et_source_item('et_ocs_167_2023',139,'15').
et_source_location('et_ocs_167_2023',139,pages([34])).
et_specification('et_ocs_167_2023',139,'notebook_supply_and_warranty','documented_item','15. OBRIGAÇÕES ESPECIAIS DA CONTRATADA Caberá à Contratada cumprir as disposições regulamentares pertinentes a essas especificações técnicas, ficando ainda responsável, além de outras obrigações estipuladas no respectivo Contrato, por:').
et_provenance('c167_2023_et_00139','et_ocs_167_2023',paragraphs([139])).
et_provenance_page('c167_2023_et_00139','et_ocs_167_2023',pages([34])).
et_clause_scope('c167_2023_et_00139','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00140','ET 15.1.1','15.1.1. Indicar um profissional para a função de preposto da Contratada, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais, e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES.').
clause_of('c167_2023_et_00140','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',140,'15.1.1. Indicar um profissional para a função de preposto da Contratada, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais, e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES.').
et_source_item('et_ocs_167_2023',140,'15.1.1').
et_source_location('et_ocs_167_2023',140,pages([34])).
et_specification('et_ocs_167_2023',140,'notebook_supply_and_warranty','documented_item','15.1.1. Indicar um profissional para a função de preposto da Contratada, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais, e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES.').
et_provenance('c167_2023_et_00140','et_ocs_167_2023',paragraphs([140])).
et_provenance_page('c167_2023_et_00140','et_ocs_167_2023',pages([34])).
et_clause_scope('c167_2023_et_00140','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00141','ET 15.1.2','15.1.2. Responder, em relação aos seus profissionais, por todas as despesas decorrentes da execução dos serviços, tais como: salários, seguros de acidente, taxas, impostos, contribuições, indenizações, vales-refeição, vales-transportes e outras que porventura venham a ser criadas e exigidas pelo Poder Público ou no instrumento coletivo da categoria.').
clause_of('c167_2023_et_00141','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',141,'15.1.2. Responder, em relação aos seus profissionais, por todas as despesas decorrentes da execução dos serviços, tais como: salários, seguros de acidente, taxas, impostos, contribuições, indenizações, vales-refeição, vales-transportes e outras que porventura venham a ser criadas e exigidas pelo Poder Público ou no instrumento coletivo da categoria.').
et_source_item('et_ocs_167_2023',141,'15.1.2').
et_source_location('et_ocs_167_2023',141,pages([34])).
et_specification('et_ocs_167_2023',141,'notebook_supply_and_warranty','documented_item','15.1.2. Responder, em relação aos seus profissionais, por todas as despesas decorrentes da execução dos serviços, tais como: salários, seguros de acidente, taxas, impostos, contribuições, indenizações, vales-refeição, vales-transportes e outras que porventura venham a ser criadas e exigidas pelo Poder Público ou no instrumento coletivo da categoria.').
et_provenance('c167_2023_et_00141','et_ocs_167_2023',paragraphs([141])).
et_provenance_page('c167_2023_et_00141','et_ocs_167_2023',pages([34])).
et_clause_scope('c167_2023_et_00141','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00142','ET 15.1.3','15.1.3. Ser responsável por quaisquer encargos de natureza civil, tributária, comercial, trabalhista ou previdenciária, decorrentes da execução dos serviços contratados, cumprindo ao BNDES, tão somente, o pagamento do preço na forma ajustada.').
clause_of('c167_2023_et_00142','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',142,'15.1.3. Ser responsável por quaisquer encargos de natureza civil, tributária, comercial, trabalhista ou previdenciária, decorrentes da execução dos serviços contratados, cumprindo ao BNDES, tão somente, o pagamento do preço na forma ajustada.').
et_source_item('et_ocs_167_2023',142,'15.1.3').
et_source_location('et_ocs_167_2023',142,pages([35])).
et_specification('et_ocs_167_2023',142,'notebook_supply_and_warranty','documented_item','15.1.3. Ser responsável por quaisquer encargos de natureza civil, tributária, comercial, trabalhista ou previdenciária, decorrentes da execução dos serviços contratados, cumprindo ao BNDES, tão somente, o pagamento do preço na forma ajustada.').
et_provenance('c167_2023_et_00142','et_ocs_167_2023',paragraphs([142])).
et_provenance_page('c167_2023_et_00142','et_ocs_167_2023',pages([35])).
et_clause_scope('c167_2023_et_00142','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00143','ET 15.1.4','15.1.4. Responder pelos danos comprovadamente causados à Administração ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto, quer sejam ocasionados por materiais, equipamentos ou mão-de-obra, em toda a área envolvida na execução dos serviços, bem como por erros ou falhas na execução ou administração dos serviços pertinentes ao objeto do contrato. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da Contratada.').
clause_of('c167_2023_et_00143','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',143,'15.1.4. Responder pelos danos comprovadamente causados à Administração ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto, quer sejam ocasionados por materiais, equipamentos ou mão-de-obra, em toda a área envolvida na execução dos serviços, bem como por erros ou falhas na execução ou administração dos serviços pertinentes ao objeto do contrato. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da Contratada.').
et_source_item('et_ocs_167_2023',143,'15.1.4').
et_source_location('et_ocs_167_2023',143,pages([35])).
et_specification('et_ocs_167_2023',143,'notebook_supply_and_warranty','documented_item','15.1.4. Responder pelos danos comprovadamente causados à Administração ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto, quer sejam ocasionados por materiais, equipamentos ou mão-de-obra, em toda a área envolvida na execução dos serviços, bem como por erros ou falhas na execução ou administração dos serviços pertinentes ao objeto do contrato. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da Contratada.').
et_provenance('c167_2023_et_00143','et_ocs_167_2023',paragraphs([143])).
et_provenance_page('c167_2023_et_00143','et_ocs_167_2023',pages([35])).
et_clause_scope('c167_2023_et_00143','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00144','ET 15.1.5','15.1.5. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a terceiros a responsabilidade por problemas ou falhas, não estando vedada a continuidade do Contrato se sobrevier regular reorganização societária, tal como cisão, incorporação ou fusão;').
clause_of('c167_2023_et_00144','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',144,'15.1.5. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a terceiros a responsabilidade por problemas ou falhas, não estando vedada a continuidade do Contrato se sobrevier regular reorganização societária, tal como cisão, incorporação ou fusão;').
et_source_item('et_ocs_167_2023',144,'15.1.5').
et_source_location('et_ocs_167_2023',144,pages([35])).
et_specification('et_ocs_167_2023',144,'notebook_supply_and_warranty','documented_item','15.1.5. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a terceiros a responsabilidade por problemas ou falhas, não estando vedada a continuidade do Contrato se sobrevier regular reorganização societária, tal como cisão, incorporação ou fusão;').
et_provenance('c167_2023_et_00144','et_ocs_167_2023',paragraphs([144])).
et_provenance_page('c167_2023_et_00144','et_ocs_167_2023',pages([35])).
et_clause_scope('c167_2023_et_00144','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00145','ET 15.1.6','15.1.6. Atender prontamente quaisquer exigências do representante do BNDES, no que diz respeito às suas necessidades.').
clause_of('c167_2023_et_00145','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',145,'15.1.6. Atender prontamente quaisquer exigências do representante do BNDES, no que diz respeito às suas necessidades.').
et_source_item('et_ocs_167_2023',145,'15.1.6').
et_source_location('et_ocs_167_2023',145,pages([35])).
et_specification('et_ocs_167_2023',145,'notebook_supply_and_warranty','documented_item','15.1.6. Atender prontamente quaisquer exigências do representante do BNDES, no que diz respeito às suas necessidades.').
et_provenance('c167_2023_et_00145','et_ocs_167_2023',paragraphs([145])).
et_provenance_page('c167_2023_et_00145','et_ocs_167_2023',pages([35])).
et_clause_scope('c167_2023_et_00145','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00146','ET 15.1.7','15.1.7. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES.').
clause_of('c167_2023_et_00146','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',146,'15.1.7. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES.').
et_source_item('et_ocs_167_2023',146,'15.1.7').
et_source_location('et_ocs_167_2023',146,pages([35])).
et_specification('et_ocs_167_2023',146,'notebook_supply_and_warranty','documented_item','15.1.7. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES.').
et_provenance('c167_2023_et_00146','et_ocs_167_2023',paragraphs([146])).
et_provenance_page('c167_2023_et_00146','et_ocs_167_2023',pages([35])).
et_clause_scope('c167_2023_et_00146','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00147','ET 15.1.8','15.1.8. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização do Contrato.').
clause_of('c167_2023_et_00147','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',147,'15.1.8. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização do Contrato.').
et_source_item('et_ocs_167_2023',147,'15.1.8').
et_source_location('et_ocs_167_2023',147,pages([35])).
et_specification('et_ocs_167_2023',147,'notebook_supply_and_warranty','documented_item','15.1.8. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização do Contrato.').
et_provenance('c167_2023_et_00147','et_ocs_167_2023',paragraphs([147])).
et_provenance_page('c167_2023_et_00147','et_ocs_167_2023',pages([35])).
et_clause_scope('c167_2023_et_00147','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00148','ET 15.1.9','15.1.9. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido nestas Especificações Técnicas.').
clause_of('c167_2023_et_00148','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',148,'15.1.9. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido nestas Especificações Técnicas.').
et_source_item('et_ocs_167_2023',148,'15.1.9').
et_source_location('et_ocs_167_2023',148,pages([35])).
et_specification('et_ocs_167_2023',148,'notebook_supply_and_warranty','documented_item','15.1.9. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido nestas Especificações Técnicas.').
et_provenance('c167_2023_et_00148','et_ocs_167_2023',paragraphs([148])).
et_provenance_page('c167_2023_et_00148','et_ocs_167_2023',pages([35])).
et_clause_scope('c167_2023_et_00148','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00149','ET 15.1.10','15.1.10. Limitar o acesso às informações aos seus gerentes, diretores e outros profissionais que estejam desempenhando ou supervisionando os trabalhos decorrentes do Contrato.').
clause_of('c167_2023_et_00149','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',149,'15.1.10. Limitar o acesso às informações aos seus gerentes, diretores e outros profissionais que estejam desempenhando ou supervisionando os trabalhos decorrentes do Contrato.').
et_source_item('et_ocs_167_2023',149,'15.1.10').
et_source_location('et_ocs_167_2023',149,pages([35])).
et_specification('et_ocs_167_2023',149,'notebook_supply_and_warranty','documented_item','15.1.10. Limitar o acesso às informações aos seus gerentes, diretores e outros profissionais que estejam desempenhando ou supervisionando os trabalhos decorrentes do Contrato.').
et_provenance('c167_2023_et_00149','et_ocs_167_2023',paragraphs([149])).
et_provenance_page('c167_2023_et_00149','et_ocs_167_2023',pages([35])).
et_clause_scope('c167_2023_et_00149','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00150','ET 15.1.11','15.1.11. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude desta contratação, bem como a respeito da execução e resultados obtidos no Contrato, inclusive após o término do seu prazo de vigência, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e privados, e não divulgar ou utilizar quaisquer informações do BNDES junto a terceiros, das quais possa tomar conhecimento durante a execução do Contrato.').
clause_of('c167_2023_et_00150','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',150,'15.1.11. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude desta contratação, bem como a respeito da execução e resultados obtidos no Contrato, inclusive após o término do seu prazo de vigência, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e privados, e não divulgar ou utilizar quaisquer informações do BNDES junto a terceiros, das quais possa tomar conhecimento durante a execução do Contrato.').
et_source_item('et_ocs_167_2023',150,'15.1.11').
et_source_location('et_ocs_167_2023',150,pages([35])).
et_specification('et_ocs_167_2023',150,'notebook_supply_and_warranty','documented_item','15.1.11. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude desta contratação, bem como a respeito da execução e resultados obtidos no Contrato, inclusive após o término do seu prazo de vigência, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e privados, e não divulgar ou utilizar quaisquer informações do BNDES junto a terceiros, das quais possa tomar conhecimento durante a execução do Contrato.').
et_provenance('c167_2023_et_00150','et_ocs_167_2023',paragraphs([150])).
et_provenance_page('c167_2023_et_00150','et_ocs_167_2023',pages([35])).
et_clause_scope('c167_2023_et_00150','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00151','ET 15.1.12','15.1.12. Notificar prontamente ao BNDES qualquer divulgação ou uso não autorizado de informações que porventura tomar conhecimento, adotando todas as medidas recomendadas pelo BNDES para remediar qualquer divulgação ou uso.').
clause_of('c167_2023_et_00151','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',151,'15.1.12. Notificar prontamente ao BNDES qualquer divulgação ou uso não autorizado de informações que porventura tomar conhecimento, adotando todas as medidas recomendadas pelo BNDES para remediar qualquer divulgação ou uso.').
et_source_item('et_ocs_167_2023',151,'15.1.12').
et_source_location('et_ocs_167_2023',151,pages([35])).
et_specification('et_ocs_167_2023',151,'notebook_supply_and_warranty','documented_item','15.1.12. Notificar prontamente ao BNDES qualquer divulgação ou uso não autorizado de informações que porventura tomar conhecimento, adotando todas as medidas recomendadas pelo BNDES para remediar qualquer divulgação ou uso.').
et_provenance('c167_2023_et_00151','et_ocs_167_2023',paragraphs([151])).
et_provenance_page('c167_2023_et_00151','et_ocs_167_2023',pages([35])).
et_clause_scope('c167_2023_et_00151','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00152','ET 15.1.13','15.1.13. Informar ao BNDES toda e qualquer irregularidade observada no curso da execução contratual. Não usar, copiar, duplicar ou de alguma outra forma').
clause_of('c167_2023_et_00152','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',152,'15.1.13. Informar ao BNDES toda e qualquer irregularidade observada no curso da execução contratual. Não usar, copiar, duplicar ou de alguma outra forma').
et_source_item('et_ocs_167_2023',152,'15.1.13').
et_source_location('et_ocs_167_2023',152,pages([35])).
et_specification('et_ocs_167_2023',152,'notebook_supply_and_warranty','documented_item','15.1.13. Informar ao BNDES toda e qualquer irregularidade observada no curso da execução contratual. Não usar, copiar, duplicar ou de alguma outra forma').
et_provenance('c167_2023_et_00152','et_ocs_167_2023',paragraphs([152])).
et_provenance_page('c167_2023_et_00152','et_ocs_167_2023',pages([35])).
et_clause_scope('c167_2023_et_00152','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00153','ET 15.1.13','reproduzir ou reter todas ou quaisquer informações do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço.').
clause_of('c167_2023_et_00153','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',153,'reproduzir ou reter todas ou quaisquer informações do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço.').
et_source_item('et_ocs_167_2023',153,'pagina_36').
et_source_location('et_ocs_167_2023',153,pages([36])).
et_specification('et_ocs_167_2023',153,'notebook_supply_and_warranty','documented_item','reproduzir ou reter todas ou quaisquer informações do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço.').
et_provenance('c167_2023_et_00153','et_ocs_167_2023',paragraphs([153])).
et_provenance_page('c167_2023_et_00153','et_ocs_167_2023',pages([36])).
et_clause_scope('c167_2023_et_00153','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00154','ET 15.1.14','15.1.14. Identificar seus funcionários com crachás da empresa e informar os horários em que estes efetuarão serviços no BNDES.').
clause_of('c167_2023_et_00154','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',154,'15.1.14. Identificar seus funcionários com crachás da empresa e informar os horários em que estes efetuarão serviços no BNDES.').
et_source_item('et_ocs_167_2023',154,'15.1.14').
et_source_location('et_ocs_167_2023',154,pages([36])).
et_specification('et_ocs_167_2023',154,'notebook_supply_and_warranty','documented_item','15.1.14. Identificar seus funcionários com crachás da empresa e informar os horários em que estes efetuarão serviços no BNDES.').
et_provenance('c167_2023_et_00154','et_ocs_167_2023',paragraphs([154])).
et_provenance_page('c167_2023_et_00154','et_ocs_167_2023',pages([36])).
et_clause_scope('c167_2023_et_00154','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00155','ET 15.1.15','15.1.15. Garantir que as pessoas com acesso a qualquer parte das informações do BNDES estejam cientes de sua natureza sigilosa e da obrigação relacionada a este fato.').
clause_of('c167_2023_et_00155','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',155,'15.1.15. Garantir que as pessoas com acesso a qualquer parte das informações do BNDES estejam cientes de sua natureza sigilosa e da obrigação relacionada a este fato.').
et_source_item('et_ocs_167_2023',155,'15.1.15').
et_source_location('et_ocs_167_2023',155,pages([36])).
et_specification('et_ocs_167_2023',155,'notebook_supply_and_warranty','documented_item','15.1.15. Garantir que as pessoas com acesso a qualquer parte das informações do BNDES estejam cientes de sua natureza sigilosa e da obrigação relacionada a este fato.').
et_provenance('c167_2023_et_00155','et_ocs_167_2023',paragraphs([155])).
et_provenance_page('c167_2023_et_00155','et_ocs_167_2023',pages([36])).
et_clause_scope('c167_2023_et_00155','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00156','ET 15.1.16','15.1.16. Cumprir e obedecer a Política Corporativa de Segurança da Informação (PCSI) do BNDES, cuja cópia será disponibilizada para a Contratada após a assinatura do Contrato.').
clause_of('c167_2023_et_00156','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',156,'15.1.16. Cumprir e obedecer a Política Corporativa de Segurança da Informação (PCSI) do BNDES, cuja cópia será disponibilizada para a Contratada após a assinatura do Contrato.').
et_source_item('et_ocs_167_2023',156,'15.1.16').
et_source_location('et_ocs_167_2023',156,pages([36])).
et_specification('et_ocs_167_2023',156,'notebook_supply_and_warranty','documented_item','15.1.16. Cumprir e obedecer a Política Corporativa de Segurança da Informação (PCSI) do BNDES, cuja cópia será disponibilizada para a Contratada após a assinatura do Contrato.').
et_provenance('c167_2023_et_00156','et_ocs_167_2023',paragraphs([156])).
et_provenance_page('c167_2023_et_00156','et_ocs_167_2023',pages([36])).
et_clause_scope('c167_2023_et_00156','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00157','ET 15.1.17','15.1.17. Devolver, impreterivelmente, ao término do Contrato, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha lhe fornecido.').
clause_of('c167_2023_et_00157','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',157,'15.1.17. Devolver, impreterivelmente, ao término do Contrato, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha lhe fornecido.').
et_source_item('et_ocs_167_2023',157,'15.1.17').
et_source_location('et_ocs_167_2023',157,pages([36])).
et_specification('et_ocs_167_2023',157,'notebook_supply_and_warranty','documented_item','15.1.17. Devolver, impreterivelmente, ao término do Contrato, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha lhe fornecido.').
et_provenance('c167_2023_et_00157','et_ocs_167_2023',paragraphs([157])).
et_provenance_page('c167_2023_et_00157','et_ocs_167_2023',pages([36])).
et_clause_scope('c167_2023_et_00157','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00158','ET 15.1.18','15.1.18. Devolver ao final do Contrato recursos fornecidos pelo BNDES sob pena de indenização dos danificados ou perdidos.').
clause_of('c167_2023_et_00158','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',158,'15.1.18. Devolver ao final do Contrato recursos fornecidos pelo BNDES sob pena de indenização dos danificados ou perdidos.').
et_source_item('et_ocs_167_2023',158,'15.1.18').
et_source_location('et_ocs_167_2023',158,pages([36])).
et_specification('et_ocs_167_2023',158,'notebook_supply_and_warranty','documented_item','15.1.18. Devolver ao final do Contrato recursos fornecidos pelo BNDES sob pena de indenização dos danificados ou perdidos.').
et_provenance('c167_2023_et_00158','et_ocs_167_2023',paragraphs([158])).
et_provenance_page('c167_2023_et_00158','et_ocs_167_2023',pages([36])).
et_clause_scope('c167_2023_et_00158','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00159','ET 15.1.19','15.1.19. Manter durante a vigência do Contrato todas as condições exigidas na ocasião da contratação, comprovando-as sempre que solicitado pelo BNDES.').
clause_of('c167_2023_et_00159','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',159,'15.1.19. Manter durante a vigência do Contrato todas as condições exigidas na ocasião da contratação, comprovando-as sempre que solicitado pelo BNDES.').
et_source_item('et_ocs_167_2023',159,'15.1.19').
et_source_location('et_ocs_167_2023',159,pages([36])).
et_specification('et_ocs_167_2023',159,'notebook_supply_and_warranty','documented_item','15.1.19. Manter durante a vigência do Contrato todas as condições exigidas na ocasião da contratação, comprovando-as sempre que solicitado pelo BNDES.').
et_provenance('c167_2023_et_00159','et_ocs_167_2023',paragraphs([159])).
et_provenance_page('c167_2023_et_00159','et_ocs_167_2023',pages([36])).
et_clause_scope('c167_2023_et_00159','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00160','ET 15.1.20','15.1.20. Cumprir, durante a execução do Contrato, as leis federais, estaduais e municipais vigentes ou que entrarem em vigor, sendo a única responsável pelas infrações cometidas, convencionando-se, desde já, que o BNDES poderá descontar de qualquer crédito da Contratada a importância correspondente a eventuais pagamentos desta natureza que venha efetuar por imposição legal.').
clause_of('c167_2023_et_00160','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',160,'15.1.20. Cumprir, durante a execução do Contrato, as leis federais, estaduais e municipais vigentes ou que entrarem em vigor, sendo a única responsável pelas infrações cometidas, convencionando-se, desde já, que o BNDES poderá descontar de qualquer crédito da Contratada a importância correspondente a eventuais pagamentos desta natureza que venha efetuar por imposição legal.').
et_source_item('et_ocs_167_2023',160,'15.1.20').
et_source_location('et_ocs_167_2023',160,pages([36])).
et_specification('et_ocs_167_2023',160,'notebook_supply_and_warranty','documented_item','15.1.20. Cumprir, durante a execução do Contrato, as leis federais, estaduais e municipais vigentes ou que entrarem em vigor, sendo a única responsável pelas infrações cometidas, convencionando-se, desde já, que o BNDES poderá descontar de qualquer crédito da Contratada a importância correspondente a eventuais pagamentos desta natureza que venha efetuar por imposição legal.').
et_provenance('c167_2023_et_00160','et_ocs_167_2023',paragraphs([160])).
et_provenance_page('c167_2023_et_00160','et_ocs_167_2023',pages([36])).
et_clause_scope('c167_2023_et_00160','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00161','ET 15.1.21','15.1.21. Impedir a participação, direta ou indireta, de empregado ou dirigente do BNDES e suas subsidiárias na execução do objeto do Contrato.').
clause_of('c167_2023_et_00161','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',161,'15.1.21. Impedir a participação, direta ou indireta, de empregado ou dirigente do BNDES e suas subsidiárias na execução do objeto do Contrato.').
et_source_item('et_ocs_167_2023',161,'15.1.21').
et_source_location('et_ocs_167_2023',161,pages([36])).
et_specification('et_ocs_167_2023',161,'notebook_supply_and_warranty','documented_item','15.1.21. Impedir a participação, direta ou indireta, de empregado ou dirigente do BNDES e suas subsidiárias na execução do objeto do Contrato.').
et_provenance('c167_2023_et_00161','et_ocs_167_2023',paragraphs([161])).
et_provenance_page('c167_2023_et_00161','et_ocs_167_2023',pages([36])).
et_clause_scope('c167_2023_et_00161','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00162','ET 15.1.22','15.1.22. Adotar, sempre que cabível, na execução do Contrato, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição.').
clause_of('c167_2023_et_00162','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',162,'15.1.22. Adotar, sempre que cabível, na execução do Contrato, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição.').
et_source_item('et_ocs_167_2023',162,'15.1.22').
et_source_location('et_ocs_167_2023',162,pages([36])).
et_specification('et_ocs_167_2023',162,'notebook_supply_and_warranty','documented_item','15.1.22. Adotar, sempre que cabível, na execução do Contrato, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição.').
et_provenance('c167_2023_et_00162','et_ocs_167_2023',paragraphs([162])).
et_provenance_page('c167_2023_et_00162','et_ocs_167_2023',pages([36])).
et_clause_scope('c167_2023_et_00162','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00163','ET 15.1.23','15.1.23. Responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos seus profissionais alocados na execução do Contrato, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES.').
clause_of('c167_2023_et_00163','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',163,'15.1.23. Responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos seus profissionais alocados na execução do Contrato, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES.').
et_source_item('et_ocs_167_2023',163,'15.1.23').
et_source_location('et_ocs_167_2023',163,pages([36])).
et_specification('et_ocs_167_2023',163,'notebook_supply_and_warranty','documented_item','15.1.23. Responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos seus profissionais alocados na execução do Contrato, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES.').
et_provenance('c167_2023_et_00163','et_ocs_167_2023',paragraphs([163])).
et_provenance_page('c167_2023_et_00163','et_ocs_167_2023',pages([36])).
et_clause_scope('c167_2023_et_00163','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00164','ET 15.1.24','15.1.24. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços.').
clause_of('c167_2023_et_00164','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',164,'15.1.24. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços.').
et_source_item('et_ocs_167_2023',164,'15.1.24').
et_source_location('et_ocs_167_2023',164,pages([36])).
et_specification('et_ocs_167_2023',164,'notebook_supply_and_warranty','documented_item','15.1.24. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços.').
et_provenance('c167_2023_et_00164','et_ocs_167_2023',paragraphs([164])).
et_provenance_page('c167_2023_et_00164','et_ocs_167_2023',pages([36])).
et_clause_scope('c167_2023_et_00164','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00165','ET 15.1.25','15.1.25. Manter, durante a vigência do Contrato, todas as condições de habilitação exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES.').
clause_of('c167_2023_et_00165','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',165,'15.1.25. Manter, durante a vigência do Contrato, todas as condições de habilitação exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES.').
et_source_item('et_ocs_167_2023',165,'15.1.25').
et_source_location('et_ocs_167_2023',165,pages([37])).
et_specification('et_ocs_167_2023',165,'notebook_supply_and_warranty','documented_item','15.1.25. Manter, durante a vigência do Contrato, todas as condições de habilitação exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES.').
et_provenance('c167_2023_et_00165','et_ocs_167_2023',paragraphs([165])).
et_provenance_page('c167_2023_et_00165','et_ocs_167_2023',pages([37])).
et_clause_scope('c167_2023_et_00165','general').
contract_clause('contrato_ocs_167_2023','c167_2023_et_00166','ET 15.1.26','15.1.26. Apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada. a) As informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal.').
clause_of('c167_2023_et_00166','contrato_ocs_167_2023').
et_source_paragraph('et_ocs_167_2023',166,'15.1.26. Apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada. a) As informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal.').
et_source_item('et_ocs_167_2023',166,'15.1.26').
et_source_location('et_ocs_167_2023',166,pages([37])).
et_specification('et_ocs_167_2023',166,'notebook_supply_and_warranty','documented_item','15.1.26. Apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada. a) As informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal.').
et_provenance('c167_2023_et_00166','et_ocs_167_2023',paragraphs([166])).
et_provenance_page('c167_2023_et_00166','et_ocs_167_2023',pages([37])).
et_clause_scope('c167_2023_et_00166','general').
et_document('et_ocs_167_2023','Contrato_OCS_167_2023.pdf','bb514ff64dbf3846fecea309a8191bb762fe2081cb42d3a833d5e0857f42d251').
et_document_for_contract('et_ocs_167_2023','contrato_ocs_167_2023').
et_document_pdf_pages('et_ocs_167_2023',[20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37]).
et_document_link('et_ocs_167_2023','contrato_ocs_167_2023','c167_2023_main_00004').
annex_document_status('contrato_ocs_167_2023',2,'contract_annex_document').
annex_source_unit('doc_ocs_167_2023',2,'page_38',[38],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO II - Proposta 38').
annex_source_unit('doc_ocs_167_2023',2,'page_39',[39],'a contact@tycoit.com www.tycoit.com IT GROUP Ao BANCO NACIONAL DE DESENVOLVIMENTO ECONOMICO E SOCIAL - BNDES PREGAO ELETRONICO N2 004/2023 — BNDES Objeto: O presente Pregdo visa a aquisi¢ao de computadores portateis (notebooks), por menor prego global e modo de disputa aberto e fechado, conforme as especificagées deste Edital e de seus Anexos, observados os seguintes ITENS: ITEM | - 498 computadores portateis (notebooks) — livre concorréncia ITEM II — 165 computadores portateis (notebooks) — exclusivo ME/EPP Prezados Senhores, Apresentamos nossa proposta de comercial para os itens abaixo relacionados objetivando o fornecimento de produtos e servicos, de acordo com 0 disposto no edital e ordenamentos legais cabiveis. Razao Social: TYCO SERVICOS E COMERCIO DE INFORMATICA LTDA Nome Fantasia: TYCO IT GROUP CNPJ: 33.260.627/0001-30 Inscrigdo Estadual: 219.143.262.116 Inscrig¢éo Municipal: 019291 Data de Abertura: 05/04/2019 NIRE: 53202442091 Natureza Juridica: | Sociedade Empresaria Limitada Porte: EPP Endereco: Avenida Zelia de Lima Rosa,1089 Bairro: Portal Ville Azaleia Cidade: Boituva UF: SP CEP: 18552-320 Telefone/Fax: +55(15)3316-5766 E-mail: contact@tycoit.com Banco: 001 — Banco do Brasil Agéncia: 1231-9 Conta Corrente: 62.665-1 Representante Legal: Davi Vernon Carlos de Oliveira Cargo/ Fungao: Representante Legal Estado Civil ; Naturalidade: Lee! Nacionalidade: De Carteiradeldentidade: [x CPF: fs Telefone: +55(15)3316-5766 E-ma administracao@tycoit.com Endereco: CSC‘ Bairro: | Cidade: | Estado: Le CEP: Le! Declaramos que; Nos valores propostos, estado inclusos todos e quaisquer encargos inerentes ao fornecimento do objeto desta proposta, tais como: tributos, taxas, transportes, carregamento, descarregamento, encargos sociais, trabalhistas, frete, seguro, e outros que, direta e indiretamente, incidam sobre o perfeito e integral cumprimento da proposta apresentada. Os produtos ofertados sao novos, nao recondicionados, ndo remanufaturados ou reciclados. Cumprimos plenamente todos os requisitos para habilitagéo estabalecidos no edital e seus anexos do presente processo licitatério. Temos ciéncia de todas as solicitagdes e condigdes para habilitagdo e contratacdo prevista no presente processo e com elas concordamos. Que nao possuimos em nosso quadro de funcionarios, gerentes, diretores ou no quadro societario da empresa, empregado publico ou membro comissionado de orgao direto ou indireto da Administracao Publica de qualquer esfera ou que se enquadrem nas condicées referidas nos artigos 12 e 22 da Resolugdo n2 37/209 do Conselho Nacional do Ministério Publico. aT Avenida Zélia de Lima Rosa, 1089 Sala 2U - Portal Ville Azaleia - Boituva - SP - CEP: 18552-320').
annex_source_unit('doc_ocs_167_2023',2,'page_40',[40],'contact@tycoit.com www.tycoit.com IT GROUP Nos enquadramos na condi¢ao de empresa de pequeno porte nos termos do Art. 32 da LC 123, de 14 de dezembro de 2006, e nado estamos inseridos em nenhuma das excludentes hipdteses do § 42 do mesmo Artigo, estando apta a usufruir do tratamento favorecido em licitagdes, previsto na referida Lei Complementar. PLANILHA DE PRECOS ITEM _DESCRICAO MARCA: Positivo MODELO: Master N6440 QTD. PRECOUNITARIO PRECO TOTAL 165 RS 4.182,00 R$ 690.030,00 NOTEBOOK N6440 - CORE 13 -121SU- MEM 16GBSSD 256 - WIN 10 PRO + MOUSE + TECLADO + MALETA + TRANCA + 36 MESES ON-SITE VALOR GLOBAL DA PROPOSTA: R$ 690.030,00 CONDICOES GERIAS Validade da Proposta: 60 (sessenta) dias, a contar da abertura da sessdo. Prazo de Entrega: até 90 (noventa) dias corridos, a contar da sua convocacao pelo BNDES; Garantia do Produto: 36 (trinta e seis) meses on-site; Prazo de Pagamento: até 10 (dez) dias titeis, a contar da emissdo do respectivo Termo de Recebimento Definitivo. Boituva, 30 de maio de 2023, Assinado de forma digital TYCO SERVICOS E por TYCO SERVICOS E COMERCIO DE COMERCIO DE INFORMATICA IQFORMATICA LTDA:33260627000130 LTDA:33260627000130 Dados: 2023.05.30 14:37:39 -03''00'' Davi Vernon Carlos de Oliveira Sécio Administrador RG: FF; Avenida Zélia de Lima Rosa, 1089 Sala 2U - Portal Ville Azaleia - Boituva - SP - CEP: 18552-320').
annex_document_status('contrato_ocs_167_2023',3,'contract_annex_document').
annex_source_unit('doc_ocs_167_2023',3,'page_41',[41],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO III - Matriz de Risco Categoria do Descrição Consequência Medidas Alocação do Risco Mitigadoras Risco Atraso na execução Aumento do custo Diligência do Contratado do objeto contratual do produto e/ou do Contratado na por culpa do serviço. execução Contratado. contratual. Fatos retardadores ou Aumento do custo Planejamento Contratado impeditivos da do produto e/ou do empresarial. execução do Contrato serviço. próprios do risco ordinário da atividade empresarial ou da execução. Risco Atinente Ao Tempo da Fatos retardadores ou Aumento do custo Revisão de BNDES Execução impeditivos da do produto e/ou do preço. execução do Contrato serviço. que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço do Contratado. Alteração de Aumento ou Planejamento Contratado enquadramento diminuição do lucro tributário. tributário, em razão do do Contratado. resultado ou de mudança da atividade empresarial, bem como por erro do Contratado na Risco da avaliação da hipótese Atividade de incidência Empresarial tributária. Variação da taxa de Aumento ou Instrumentos Contratado câmbio. diminuição do financeiros de custo do produto proteção e/ou do serviço. cambial (hedge). Elevação dos custos Aumento do custo Planejamento Contratado operacionais para o do produto e/ou do empresarial. desenvolvimento da serviço. atividade empresarial em geral e para a execução do objeto em particular, tais como aumento de 41').
annex_source_unit('doc_ocs_167_2023',3,'page_42',[42],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 preços de insumos, prestadores de serviço e mão de obra. Responsabilização do Débito ou crédito Ressarcimento, Contratado BNDES por tributário ou fiscal pelo recolhimento indevido (não tributário). Contratado, em valor menor ou ou retenção de Risco maior que o pagamento e Tributário necessário, ou ainda compensação e Fiscal (não de ausência de com valores a tributário) recolhimento, quando este devidos, devido, sem que haja da quantia culpa do BNDES. despendida pelo BNDES. 42').
annex_document_status('contrato_ocs_167_2023',4,'named_term_signature_not_confirmed').
annex_source_unit('doc_ocs_167_2023',4,'page_43',[43],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO IV - Termo de Confidencialidade para Representante Legal TERMO DE CONFIDENCIALIDADE PARA CONTRATOS ADMINISTRATIVOS TYCO SERVIÇOS DE COMÉRCIO DE INFORMÁTICA LTDA, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 167/2023, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; 43').
annex_source_unit('doc_ocs_167_2023',4,'page_44',[44],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Dados pessoais, especialmente de pessoa natural, independentemente do objeto do contrato envolver ou não o processamento de tais dados nos termos da Lei Geral de Proteção de Dados; VI. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 167/2023. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº167/2023, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 167/2023, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação 44').
annex_source_unit('doc_ocs_167_2023',4,'page_45',[45],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 167/2023, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA OITAVA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada 45').
annex_source_unit('doc_ocs_167_2023',4,'page_46',[46],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 167/2023. DE ACORDO, _______________________________________ RESPONSÁVEL 46').
annex_document_status('contrato_ocs_167_2023',5,'template_only').
annex_source_unit('doc_ocs_167_2023',5,'page_47',[47],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO V - Termo de Confidencialidade para Profissionais TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS (identificação – Nome e CPF) , doravante designado simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 167/2023, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO SISTEMA BNDES; 47').
annex_source_unit('doc_ocs_167_2023',5,'page_48',[48],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Dados pessoais, especialmente de pessoa natural identificada ou identificável; VI. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 167/2023. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 167/2023, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 167/2023, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar 48').
annex_source_unit('doc_ocs_167_2023',5,'page_49',[49],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº 167/2023, e abrangem as informações presentes e futuras. DE ACORDO, Rio de Janeiro, de de 2023. RESPONSÁVEL 49').
document_unit_parent('c167_2023_norm_0001','c167_2023_main_00004').
contract_provenance('c167_2023_norm_0001','doc_ocs_167_2023',paragraphs([4])).
contract_provenance_page('c167_2023_norm_0001','doc_ocs_167_2023',pages([1])).
contract_clause('contrato_ocs_167_2023','c167_2023_norm_0001','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto o fornecimento de computadores portáteis (notebooks), conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 004/2023 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c167_2023_norm_0001','contrato_ocs_167_2023').
contract_legal_relation('c167_2023_norm_0001','duty_to_act','c167_2023_provider','perform_contracted_service','none','general').
contract_action_target('c167_2023_norm_0001','perform_contracted_service','notebook_supply_and_warranty').
action_type('perform_contracted_service').
action_label('perform_contracted_service','perform contracted service').
instance_of('c167_2023_lm_0001','duty_to_act').
instance_of('c167_2023_lm_0001','hsp_burden_or_lack').
legal_moment_source('c167_2023_lm_0001','c167_2023_norm_0001').
legal_moment_bearer('c167_2023_lm_0001','c167_2023_provider').
legal_moment_action('c167_2023_lm_0001','perform_contracted_service').
legal_moment_condition('c167_2023_lm_0001','none').
legal_moment_part_of_agreement('c167_2023_lm_0001','contrato_ocs_167_2023').
legal_relation_instance('c167_2023_norm_0001','duty_to_act','c167_2023_provider','perform_contracted_service').
document_unit_parent('c167_2023_norm_0002','c167_2023_main_00135').
contract_provenance('c167_2023_norm_0002','doc_ocs_167_2023',paragraphs([135])).
contract_provenance_page('c167_2023_norm_0002','doc_ocs_167_2023',pages([14])).
contract_clause('contrato_ocs_167_2023','c167_2023_norm_0002','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, Flávia Tacques do Rego Monteiro, que atualmente exerce a função de Gerente da ATI/DESET/GEAT, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c167_2023_norm_0002','contrato_ocs_167_2023').
contract_legal_relation('c167_2023_norm_0002','right_to_action','c167_2023_customer','audit_contract_execution','none','general').
contract_action_target('c167_2023_norm_0002','audit_contract_execution','contract_execution').
action_type('audit_contract_execution').
action_label('audit_contract_execution','audit contract execution').
instance_of('c167_2023_lm_0002','right_to_action').
instance_of('c167_2023_lm_0002','sc_entitlement').
legal_moment_source('c167_2023_lm_0002','c167_2023_norm_0002').
legal_moment_bearer('c167_2023_lm_0002','c167_2023_customer').
legal_moment_action('c167_2023_lm_0002','audit_contract_execution').
legal_moment_condition('c167_2023_lm_0002','none').
legal_moment_part_of_agreement('c167_2023_lm_0002','contrato_ocs_167_2023').
legal_relation_instance('c167_2023_norm_0002','right_to_action','c167_2023_customer','audit_contract_execution').
document_unit_parent('c167_2023_norm_0003','c167_2023_main_00110').
contract_provenance('c167_2023_norm_0003','doc_ocs_167_2023',paragraphs([110])).
contract_provenance_page('c167_2023_norm_0003','doc_ocs_167_2023',pages([11])).
contract_clause('contrato_ocs_167_2023','c167_2023_norm_0003','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','Caso o CONTRATADO venha a ter acesso a dados, materiais, documentos e informações de natureza sigilosa, direta ou indiretamente, em decorrência da execução do objeto contratual, deverá manter o sigilo dos mesmos, bem como orientar os profissionais envolvidos a cumprir esta obrigação, respeitando-se as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES.').
clause_of('c167_2023_norm_0003','contrato_ocs_167_2023').
contract_legal_relation('c167_2023_norm_0003','duty_to_act','c167_2023_provider','maintain_confidentiality_of_customer_information','if_access_to_confidential_information','general').
contract_action_target('c167_2023_norm_0003','maintain_confidentiality_of_customer_information','customer_confidential_information').
action_type('maintain_confidentiality_of_customer_information').
action_label('maintain_confidentiality_of_customer_information','maintain confidentiality of customer information').
instance_of('c167_2023_lm_0003','duty_to_act').
instance_of('c167_2023_lm_0003','hsp_burden_or_lack').
legal_moment_source('c167_2023_lm_0003','c167_2023_norm_0003').
legal_moment_bearer('c167_2023_lm_0003','c167_2023_provider').
legal_moment_action('c167_2023_lm_0003','maintain_confidentiality_of_customer_information').
legal_moment_condition('c167_2023_lm_0003','if_access_to_confidential_information').
legal_moment_part_of_agreement('c167_2023_lm_0003','contrato_ocs_167_2023').
document_unit_parent('c167_2023_norm_0004','c167_2023_main_00004').
contract_provenance('c167_2023_norm_0004','doc_ocs_167_2023',paragraphs([4])).
contract_provenance_page('c167_2023_norm_0004','doc_ocs_167_2023',pages([1])).
contract_clause('contrato_ocs_167_2023','c167_2023_norm_0004','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto o fornecimento de computadores portáteis (notebooks), conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 004/2023 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c167_2023_norm_0004','contrato_ocs_167_2023').
contract_legal_relation('c167_2023_norm_0004','duty_to_act','c167_2023_provider','supply_it_equipment','none','general').
contract_action_target('c167_2023_norm_0004','supply_it_equipment','customer_it_equipment').
action_type('supply_it_equipment').
action_label('supply_it_equipment','supply it equipment').
instance_of('c167_2023_lm_0004','duty_to_act').
instance_of('c167_2023_lm_0004','hsp_burden_or_lack').
legal_moment_source('c167_2023_lm_0004','c167_2023_norm_0004').
legal_moment_bearer('c167_2023_lm_0004','c167_2023_provider').
legal_moment_action('c167_2023_lm_0004','supply_it_equipment').
legal_moment_condition('c167_2023_lm_0004','none').
legal_moment_part_of_agreement('c167_2023_lm_0004','contrato_ocs_167_2023').
legal_relation_instance('c167_2023_norm_0004','duty_to_act','c167_2023_provider','supply_it_equipment').
document_unit_parent('c167_2023_norm_0005','c167_2023_et_00121').
et_provenance('c167_2023_norm_0005','et_ocs_167_2023',paragraphs([121])).
et_provenance_page('c167_2023_norm_0005','et_ocs_167_2023',pages([30])).
et_clause_scope('c167_2023_norm_0005','general').
contract_clause('contrato_ocs_167_2023','c167_2023_norm_0005','ET 7','7. Etiquetagem e Registro Eletrônico de Ativo A CONTRATADA DEVERÁ, PREVIAMENTE À ENTREGA DOS EQUIPAMENTOS, REALIZAR A ETIQUETAGEM FÍSICA DOS EQUIPAMENTOS E A GRAVAÇÃO ELETRÔNICA NA MEMÓRIA NÃO VOLÁTIL DO EQUIPAMENTO (BIOS) DO NÚMERO DE PATRIMÔNIO DO EQUIPAMENTO E DE SEU RESPECTIVO NÚMERO DE SÉRIE, ESTES EM CAMPOS DISTINTOS. O BNDES FORNECERÁ À CONTRATADA AS ETIQUETAS FÍSICAS COM A NUMERAÇÃO PATRIMONIAL E CÓDIGO DE BARRAS PARA A FIXAÇÃO NOS EQUIPAMENTOS. CASO A CONTRATADA JÁ DISPONHA DE ETIQUETAS QUE ATENDAM AOS REQUISITOS DE IDENTIFICAÇÃO DO BNDES, SERÁ FACULTADA À CONTRATADA A ADOÇÃO DESTES, DEVENDO A CONTRATADA APRESENTAR UMA AMOSTRA DA ETIQUETA PARA APROVAÇÃO PELA COMISSÃO DE RECEBIMENTO DO BNDES. A CONTRATADA DEVERÁ ARCAR COM OS CUSTOS DE COLETA DAS ETIQUETAS FÍSICAS QUE SERÃO FORNECIDAS PELO BNDES. AS ETIQUETAS SERÃO DISPONIBILIZADAS PARA COLETA NA LOCALIDADE DO BNDES NO RIO DE JANEIRO DESCRITA NO ITEM 9.7.1. AS ETIQUETAS FÍSICAS DEVERÃO SER FIXADAS EM LOCAL DE FÁCIL ACESSO PARA O USO DE LEITORES DE CÓDIGO DE BARRAS. A CONTRATADA DEVERÁ APRESENTAR E OBTER APROVAÇÃO DO BNDES DO LOCAL INDICADO PARA ESSA FIXAÇÃO. A CONTRATADA DEVERÁ PROVIDENCIAR E GARANTIR A EFETIVA COLAGEM DAS ETIQUETAS AOS CHASSIS DOS EQUIPAMENTOS, ADOTANDO OS MATERIAIS NECESSÁRIOS E EFETIVOS PARA ESSA AFIXAÇÃO, COMO COLAS ESPECIAIS E/OU ADICIONAIS PARA ESTE FIM. O BNDES DISPONIBILIZARÁ PARA A CONTRATADA DE FORMA ELETRÔNICA, NO FORMATO DE PLANILHA EXCEL OU LIBREOFFICE CALC, A RELAÇÃO DE TODOS OS NÚMEROS DE PATRIMÔNIO QUE DEVERÃO SER GRAVADOS E ETIQUETADOS PELA CONTRATADA NOS EQUIPAMENTOS. A CONTRATADA DEVERÁ DISPONIBILIZAR À COMISSÃO DE RECEBIMENTO DO BNDES, POR MEIO ELETRÔNICO, DE FORMA CONSOLIDADA, NO FORMATO DE PLANILHA EXCEL OU LIBREOFFICE CALC, A RELAÇÃO DE TODOS OS NÚMEROS DE SÉRIE COM SEUS RESPECTIVOS NÚMEROS DE PATRIMÔNIO E NOTAS FISCAIS E DATAS DE REMESSA DOS EQUIPAMENTOS FORNECIDOS AO BNDES. EM TODAS AS NOTAS FISCAIS DE REMESSA, A CONTRATADA TAMBÉM DEVERÁ ANEXAR A RELAÇÃO DOS NÚMEROS DE SÉRIE E SEUS RESPECTIVOS NÚMEROS DE PATRIMÔNIO PARA REFERÊNCIA DA COMISSÃO DE RECEBIMENTO DO BNDES NO MOMENTO DA ENTREGA DOS EQUIPAMENTOS. CASO OS NÚMEROS DE PATRIMÔNIO E DE SÉRIE REGISTRADOS NOS EQUIPAMENTOS NÃO SEJAM PASSÍVEIS DE COLETA ATRAVÉS DA INSTRUMENTAÇÃO DO WINDOWS (WINDOWS MANAGEMENT').
clause_of('c167_2023_norm_0005','contrato_ocs_167_2023').
et_legal_relation('c167_2023_norm_0005','duty_to_act','c167_2023_provider','tag_and_register_notebook_assets_before_delivery','none','general').
et_action_target('c167_2023_norm_0005','tag_and_register_notebook_assets_before_delivery','customer_notebooks').
action_type('tag_and_register_notebook_assets_before_delivery').
action_label('tag_and_register_notebook_assets_before_delivery','tag and register notebook assets before delivery').
instance_of('c167_2023_lm_0005','duty_to_act').
instance_of('c167_2023_lm_0005','hsp_burden_or_lack').
legal_moment_source('c167_2023_lm_0005','c167_2023_norm_0005').
legal_moment_bearer('c167_2023_lm_0005','c167_2023_provider').
legal_moment_action('c167_2023_lm_0005','tag_and_register_notebook_assets_before_delivery').
legal_moment_condition('c167_2023_lm_0005','none').
legal_moment_part_of_agreement('c167_2023_lm_0005','contrato_ocs_167_2023').
legal_relation_instance('c167_2023_norm_0005','duty_to_act','c167_2023_provider','tag_and_register_notebook_assets_before_delivery').
document_unit_parent('c167_2023_norm_0006','c167_2023_et_00121').
et_provenance('c167_2023_norm_0006','et_ocs_167_2023',paragraphs([121])).
et_provenance_page('c167_2023_norm_0006','et_ocs_167_2023',pages([30])).
et_clause_scope('c167_2023_norm_0006','general').
contract_clause('contrato_ocs_167_2023','c167_2023_norm_0006','ET 7','7. Etiquetagem e Registro Eletrônico de Ativo A CONTRATADA DEVERÁ, PREVIAMENTE À ENTREGA DOS EQUIPAMENTOS, REALIZAR A ETIQUETAGEM FÍSICA DOS EQUIPAMENTOS E A GRAVAÇÃO ELETRÔNICA NA MEMÓRIA NÃO VOLÁTIL DO EQUIPAMENTO (BIOS) DO NÚMERO DE PATRIMÔNIO DO EQUIPAMENTO E DE SEU RESPECTIVO NÚMERO DE SÉRIE, ESTES EM CAMPOS DISTINTOS. O BNDES FORNECERÁ À CONTRATADA AS ETIQUETAS FÍSICAS COM A NUMERAÇÃO PATRIMONIAL E CÓDIGO DE BARRAS PARA A FIXAÇÃO NOS EQUIPAMENTOS. CASO A CONTRATADA JÁ DISPONHA DE ETIQUETAS QUE ATENDAM AOS REQUISITOS DE IDENTIFICAÇÃO DO BNDES, SERÁ FACULTADA À CONTRATADA A ADOÇÃO DESTES, DEVENDO A CONTRATADA APRESENTAR UMA AMOSTRA DA ETIQUETA PARA APROVAÇÃO PELA COMISSÃO DE RECEBIMENTO DO BNDES. A CONTRATADA DEVERÁ ARCAR COM OS CUSTOS DE COLETA DAS ETIQUETAS FÍSICAS QUE SERÃO FORNECIDAS PELO BNDES. AS ETIQUETAS SERÃO DISPONIBILIZADAS PARA COLETA NA LOCALIDADE DO BNDES NO RIO DE JANEIRO DESCRITA NO ITEM 9.7.1. AS ETIQUETAS FÍSICAS DEVERÃO SER FIXADAS EM LOCAL DE FÁCIL ACESSO PARA O USO DE LEITORES DE CÓDIGO DE BARRAS. A CONTRATADA DEVERÁ APRESENTAR E OBTER APROVAÇÃO DO BNDES DO LOCAL INDICADO PARA ESSA FIXAÇÃO. A CONTRATADA DEVERÁ PROVIDENCIAR E GARANTIR A EFETIVA COLAGEM DAS ETIQUETAS AOS CHASSIS DOS EQUIPAMENTOS, ADOTANDO OS MATERIAIS NECESSÁRIOS E EFETIVOS PARA ESSA AFIXAÇÃO, COMO COLAS ESPECIAIS E/OU ADICIONAIS PARA ESTE FIM. O BNDES DISPONIBILIZARÁ PARA A CONTRATADA DE FORMA ELETRÔNICA, NO FORMATO DE PLANILHA EXCEL OU LIBREOFFICE CALC, A RELAÇÃO DE TODOS OS NÚMEROS DE PATRIMÔNIO QUE DEVERÃO SER GRAVADOS E ETIQUETADOS PELA CONTRATADA NOS EQUIPAMENTOS. A CONTRATADA DEVERÁ DISPONIBILIZAR À COMISSÃO DE RECEBIMENTO DO BNDES, POR MEIO ELETRÔNICO, DE FORMA CONSOLIDADA, NO FORMATO DE PLANILHA EXCEL OU LIBREOFFICE CALC, A RELAÇÃO DE TODOS OS NÚMEROS DE SÉRIE COM SEUS RESPECTIVOS NÚMEROS DE PATRIMÔNIO E NOTAS FISCAIS E DATAS DE REMESSA DOS EQUIPAMENTOS FORNECIDOS AO BNDES. EM TODAS AS NOTAS FISCAIS DE REMESSA, A CONTRATADA TAMBÉM DEVERÁ ANEXAR A RELAÇÃO DOS NÚMEROS DE SÉRIE E SEUS RESPECTIVOS NÚMEROS DE PATRIMÔNIO PARA REFERÊNCIA DA COMISSÃO DE RECEBIMENTO DO BNDES NO MOMENTO DA ENTREGA DOS EQUIPAMENTOS. CASO OS NÚMEROS DE PATRIMÔNIO E DE SÉRIE REGISTRADOS NOS EQUIPAMENTOS NÃO SEJAM PASSÍVEIS DE COLETA ATRAVÉS DA INSTRUMENTAÇÃO DO WINDOWS (WINDOWS MANAGEMENT').
clause_of('c167_2023_norm_0006','contrato_ocs_167_2023').
et_legal_relation('c167_2023_norm_0006','duty_to_act','c167_2023_customer','provide_asset_labels','none','general').
et_action_target('c167_2023_norm_0006','provide_asset_labels','customer_notebooks').
action_type('provide_asset_labels').
action_label('provide_asset_labels','provide asset labels').
instance_of('c167_2023_lm_0006','duty_to_act').
instance_of('c167_2023_lm_0006','sc_burden_or_lack').
legal_moment_source('c167_2023_lm_0006','c167_2023_norm_0006').
legal_moment_bearer('c167_2023_lm_0006','c167_2023_customer').
legal_moment_action('c167_2023_lm_0006','provide_asset_labels').
legal_moment_condition('c167_2023_lm_0006','none').
legal_moment_part_of_agreement('c167_2023_lm_0006','contrato_ocs_167_2023').
legal_relation_instance('c167_2023_norm_0006','duty_to_act','c167_2023_customer','provide_asset_labels').
document_unit_parent('c167_2023_norm_0007','c167_2023_et_00121').
et_provenance('c167_2023_norm_0007','et_ocs_167_2023',paragraphs([121])).
et_provenance_page('c167_2023_norm_0007','et_ocs_167_2023',pages([30])).
et_clause_scope('c167_2023_norm_0007','general').
contract_clause('contrato_ocs_167_2023','c167_2023_norm_0007','ET 7','7. Etiquetagem e Registro Eletrônico de Ativo A CONTRATADA DEVERÁ, PREVIAMENTE À ENTREGA DOS EQUIPAMENTOS, REALIZAR A ETIQUETAGEM FÍSICA DOS EQUIPAMENTOS E A GRAVAÇÃO ELETRÔNICA NA MEMÓRIA NÃO VOLÁTIL DO EQUIPAMENTO (BIOS) DO NÚMERO DE PATRIMÔNIO DO EQUIPAMENTO E DE SEU RESPECTIVO NÚMERO DE SÉRIE, ESTES EM CAMPOS DISTINTOS. O BNDES FORNECERÁ À CONTRATADA AS ETIQUETAS FÍSICAS COM A NUMERAÇÃO PATRIMONIAL E CÓDIGO DE BARRAS PARA A FIXAÇÃO NOS EQUIPAMENTOS. CASO A CONTRATADA JÁ DISPONHA DE ETIQUETAS QUE ATENDAM AOS REQUISITOS DE IDENTIFICAÇÃO DO BNDES, SERÁ FACULTADA À CONTRATADA A ADOÇÃO DESTES, DEVENDO A CONTRATADA APRESENTAR UMA AMOSTRA DA ETIQUETA PARA APROVAÇÃO PELA COMISSÃO DE RECEBIMENTO DO BNDES. A CONTRATADA DEVERÁ ARCAR COM OS CUSTOS DE COLETA DAS ETIQUETAS FÍSICAS QUE SERÃO FORNECIDAS PELO BNDES. AS ETIQUETAS SERÃO DISPONIBILIZADAS PARA COLETA NA LOCALIDADE DO BNDES NO RIO DE JANEIRO DESCRITA NO ITEM 9.7.1. AS ETIQUETAS FÍSICAS DEVERÃO SER FIXADAS EM LOCAL DE FÁCIL ACESSO PARA O USO DE LEITORES DE CÓDIGO DE BARRAS. A CONTRATADA DEVERÁ APRESENTAR E OBTER APROVAÇÃO DO BNDES DO LOCAL INDICADO PARA ESSA FIXAÇÃO. A CONTRATADA DEVERÁ PROVIDENCIAR E GARANTIR A EFETIVA COLAGEM DAS ETIQUETAS AOS CHASSIS DOS EQUIPAMENTOS, ADOTANDO OS MATERIAIS NECESSÁRIOS E EFETIVOS PARA ESSA AFIXAÇÃO, COMO COLAS ESPECIAIS E/OU ADICIONAIS PARA ESTE FIM. O BNDES DISPONIBILIZARÁ PARA A CONTRATADA DE FORMA ELETRÔNICA, NO FORMATO DE PLANILHA EXCEL OU LIBREOFFICE CALC, A RELAÇÃO DE TODOS OS NÚMEROS DE PATRIMÔNIO QUE DEVERÃO SER GRAVADOS E ETIQUETADOS PELA CONTRATADA NOS EQUIPAMENTOS. A CONTRATADA DEVERÁ DISPONIBILIZAR À COMISSÃO DE RECEBIMENTO DO BNDES, POR MEIO ELETRÔNICO, DE FORMA CONSOLIDADA, NO FORMATO DE PLANILHA EXCEL OU LIBREOFFICE CALC, A RELAÇÃO DE TODOS OS NÚMEROS DE SÉRIE COM SEUS RESPECTIVOS NÚMEROS DE PATRIMÔNIO E NOTAS FISCAIS E DATAS DE REMESSA DOS EQUIPAMENTOS FORNECIDOS AO BNDES. EM TODAS AS NOTAS FISCAIS DE REMESSA, A CONTRATADA TAMBÉM DEVERÁ ANEXAR A RELAÇÃO DOS NÚMEROS DE SÉRIE E SEUS RESPECTIVOS NÚMEROS DE PATRIMÔNIO PARA REFERÊNCIA DA COMISSÃO DE RECEBIMENTO DO BNDES NO MOMENTO DA ENTREGA DOS EQUIPAMENTOS. CASO OS NÚMEROS DE PATRIMÔNIO E DE SÉRIE REGISTRADOS NOS EQUIPAMENTOS NÃO SEJAM PASSÍVEIS DE COLETA ATRAVÉS DA INSTRUMENTAÇÃO DO WINDOWS (WINDOWS MANAGEMENT').
clause_of('c167_2023_norm_0007','contrato_ocs_167_2023').
et_legal_relation('c167_2023_norm_0007','duty_to_act','c167_2023_provider','provide_equipment_serial_and_asset_number_records','none','general').
et_action_target('c167_2023_norm_0007','provide_equipment_serial_and_asset_number_records','customer_notebooks').
action_type('provide_equipment_serial_and_asset_number_records').
action_label('provide_equipment_serial_and_asset_number_records','provide equipment serial and asset number records').
instance_of('c167_2023_lm_0007','duty_to_act').
instance_of('c167_2023_lm_0007','hsp_burden_or_lack').
legal_moment_source('c167_2023_lm_0007','c167_2023_norm_0007').
legal_moment_bearer('c167_2023_lm_0007','c167_2023_provider').
legal_moment_action('c167_2023_lm_0007','provide_equipment_serial_and_asset_number_records').
legal_moment_condition('c167_2023_lm_0007','none').
legal_moment_part_of_agreement('c167_2023_lm_0007','contrato_ocs_167_2023').
legal_relation_instance('c167_2023_norm_0007','duty_to_act','c167_2023_provider','provide_equipment_serial_and_asset_number_records').
document_unit_parent('c167_2023_norm_0008','c167_2023_et_00123').
document_unit_parent('c167_2023_norm_0008','c167_2023_et_00124').
et_provenance('c167_2023_norm_0008','et_ocs_167_2023',paragraphs([123,124])).
et_provenance_page('c167_2023_norm_0008','et_ocs_167_2023',pages([31])).
et_clause_scope('c167_2023_norm_0008','general').
contract_clause('contrato_ocs_167_2023','c167_2023_norm_0008','ET 8 / ET 8.2.1','8. GARANTIA DOS PRODUTOS A GARANTIA DEVERÁ SER FORNECIDA PELO FABRICANTE DO EQUIPAMENTO, PELO PERÍODO DE 36 (TRINTA E SEIS) MESES, CONTADOS A PARTIR DA DATA DE EMISSÃO DO TERMO DE RECEBIMENTO DEFINITIVO DOS EQUIPAMENTOS ENTREGUES, ABRANGENDO A REPOSIÇÃO TOTAL DE COMPONENTES E EQUIPAMENTOS EM CASO DE DEFEITO, INCLUINDO AS BATERIAS, DRIVERS E FIRMWARE, SEM CUSTO ADICIONAL PARA O BNDES. O SERVIÇO DE GARANTIA DEVE INCLUIR COBERTURA A DANOS ACIDENTAIS COMO QUEDAS, COLISÕES, DERRAMAMENTO DE LÍQUIDOS E SOBRECARGA ELÉTRICA. CADA EQUIPAMENTO COBERTO PELA GARANTIA PODERÁ ACIONAR ESSA COBERTURA, PELO MENOS, UMA VEZ AO ANO. 8.2.1. NA HIPÓTESE DE O FABRICANTE DO EQUIPAMENTO NÃO PRESTAR SERVIÇO DE GARANTIA COM COBERTURA A DANOS ACIDENTAIS, A CONTRATADA PODERÁ OFERTAR, COMO ALTERNATIVA À ESTA COBERTURA, UMA RESERVA TÉCNICA COMPOSTA POR 6% (SEIS POR CENTO) DO TOTAL DE NOTEBOOKS. A ENTREGA DOS NOTEBOOKS QUE COMPÕEM A RESERVA TÉCNICA DEVERÁ SER FEITA EM CONJUNTO COM A ENTREGA PRINCIPAL E DEVERÁ OBSERVAR AS MESMAS CONDIÇÕES E PRAZOS. O SERVIÇO DE GARANTIA SERÁ PRESTADO NAS INSTALAÇÕES DO BNDES (“ON SITE”) SITUADAS NO RIO DE JANEIRO, EM SÃO PAULO, EM BRASÍLIA E NO RECIFE, COM REPOSIÇÃO TOTAL DAS PEÇAS E/OU EQUIPAMENTOS EM CASO DE DEFEITOS. NA IMPOSSIBILIDADE DE REPOSIÇÃO DE PEÇAS E/OU COMPONENTES, ESTES DEVERÃO SER SUBSTITUÍDOS POR SOLUÇÕES COMPATÍVEIS QUE NÃO PREJUDIQUEM O DESEMPENHO DOS EQUIPAMENTOS, SEM CUSTO ADICIONAL PARA O BNDES E MEDIANTE SUA PRÉVIA APROVAÇÃO. O ATENDIMENTO DEVERÁ SER REALIZADO DE SEGUNDA A SEXTA-FEIRA, NO HORÁRIO DE 9 ÀS 19 HORAS, NOS LOCAIS ESPECIFICADOS NO ITEM 9.7. DEVERÁ SER DISPONIBILIZADO TELEFONE COM LIGAÇÃO GRATUITA (DO TIPO 0800) OU TELEFONE LOCAL DO MUNICÍPIO DO RIO DE JANEIRO, BEM COMO ENDEREÇO DE CORREIO ELETRÔNICO (E-MAIL) PARA REGISTRAR A ABERTURA DE CHAMADOS. O TEMPO DE RESOLUÇÃO DE PROBLEMAS, INCLUINDO EVENTUAIS REPAROS E/OU SUBSTITUIÇÃO DE COMPONENTES, NÃO DEVERÁ SER SUPERIOR A 5 (CINCO) DIAS ÚTEIS APÓS A ABERTURA DO CHAMADO. HAVENDO NECESSIDADE DE RETIRADA DE EQUIPAMENTO DAS DEPENDÊNCIAS DO BNDES, SUA SUBSTITUIÇÃO POR EQUIPAMENTO COM CONFIGURAÇÃO IGUAL OU SUPERIOR À ORIGINAL DEVERÁ OCORRER NO PRAZO MÁXIMO DE 5 (CINCO) DIAS ÚTEIS APÓS A RETIRADA DO EQUIPAMENTO. AS DESPESAS REFERENTES AOS EQUIPAMENTOS OU COMPONENTES SUBSTITUÍDOS, COMO TRANSPORTE, IMPOSTOS E SEGUROS, SÃO DE RESPONSABILIDADE DA CONTRATADA. A CADA ABERTURA DE CHAMADO TÉCNICO, DEVERÁ SER APRESENTADO AO SETOR DE MANUTENÇÃO DO BNDES UM RELATÓRIO DE ATENDIMENTO TÉCNICO (RAT), COM NUMERAÇÃO PARA CADA ATENDIMENTO, CONSTANDO DATA E HORA').
clause_of('c167_2023_norm_0008','contrato_ocs_167_2023').
et_legal_relation('c167_2023_norm_0008','duty_to_act','c167_2023_provider','provide_manufacturer_on_site_warranty','none','general').
et_action_target('c167_2023_norm_0008','provide_manufacturer_on_site_warranty','customer_notebooks').
action_type('provide_manufacturer_on_site_warranty').
action_label('provide_manufacturer_on_site_warranty','provide manufacturer on site warranty').
instance_of('c167_2023_lm_0008','duty_to_act').
instance_of('c167_2023_lm_0008','hsp_burden_or_lack').
legal_moment_source('c167_2023_lm_0008','c167_2023_norm_0008').
legal_moment_bearer('c167_2023_lm_0008','c167_2023_provider').
legal_moment_action('c167_2023_lm_0008','provide_manufacturer_on_site_warranty').
legal_moment_condition('c167_2023_lm_0008','none').
legal_moment_part_of_agreement('c167_2023_lm_0008','contrato_ocs_167_2023').
legal_relation_instance('c167_2023_norm_0008','duty_to_act','c167_2023_provider','provide_manufacturer_on_site_warranty').
contract_risk_allocation('contrato_ocs_167_2023','risk_167_2023_001','Risco Atinente ao Tempo da Execução','Atraso na execução do objeto contratual por culpa do Contratado.','Aumento do custo do produto e/ou do serviço.','Diligência do Contratado na execução contratual.','Contratado').
contract_risk_allocation_source('risk_167_2023_001','doc_ocs_167_2023',41,104).
contract_risk_allocation('contrato_ocs_167_2023','risk_167_2023_002','Risco Atinente ao Tempo da Execução','Fatos retardadores ou impeditivos da execução do Contrato próprios do risco ordinário da atividade empresarial ou da execução.','Aumento do custo do produto e/ou do serviço.','Planejamento empresarial.','Contratado').
contract_risk_allocation_source('risk_167_2023_002','doc_ocs_167_2023',41,109).
contract_risk_allocation('contrato_ocs_167_2023','risk_167_2023_003','Risco Atinente ao Tempo da Execução','Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço do Contratado.','Aumento do custo do produto e/ou do serviço.','Revisão de preço.','BNDES').
contract_risk_allocation_source('risk_167_2023_003','doc_ocs_167_2023',41,117).
contract_risk_allocation('contrato_ocs_167_2023','risk_167_2023_004','Risco da Atividade Empresarial','Alteração de enquadramento tributário, em razão do resultado ou de mudança da atividade empresarial, bem como por erro do Contratado na avaliação da hipótese de incidência tributária.','Aumento ou diminuição do lucro do Contratado.','Planejamento tributário.','Contratado').
contract_risk_allocation_source('risk_167_2023_004','doc_ocs_167_2023',41,120).
contract_risk_allocation('contrato_ocs_167_2023','risk_167_2023_005','Risco da Atividade Empresarial','Variação da taxa de câmbio.','Aumento ou diminuição do custo do produto e/ou do serviço.','Instrumentos financeiros de proteção cambial (hedge).','Contratado').
contract_risk_allocation_source('risk_167_2023_005','doc_ocs_167_2023',41,125).
contract_risk_allocation('contrato_ocs_167_2023','risk_167_2023_006','Risco da Atividade Empresarial','Elevação dos custos operacionais para o desenvolvimento da atividade empresarial em geral e para a execução do objeto em particular, tais como aumento de','Aumento do custo do produto e/ou do serviço.','Planejamento empresarial.','Contratado').
contract_risk_allocation_source('risk_167_2023_006','doc_ocs_167_2023',41,126).
contract_risk_allocation('contrato_ocs_167_2023','risk_167_2023_007','Risco Tributário e Fiscal (não tributário)','Responsabilização do BNDES por recolhimento indevido em valor menor ou maior que o necessário, ou ainda de ausência de recolhimento, quando devido, sem que haja culpa do BNDES.','Débito ou crédito tributário ou fiscal (não tributário).','Ressarcimento, pelo Contratado, ou retenção de pagamento e compensação com valores a este devidos, da quantia despendida pelo BNDES.','Contratado').
contract_risk_allocation_source('risk_167_2023_007','doc_ocs_167_2023',42,102).
