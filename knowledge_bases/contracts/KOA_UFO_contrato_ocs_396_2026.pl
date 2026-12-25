% KOA | FKM OCS 396/2026 | 2026-12-14
% Semantic Onboarding + Ontological Unpacking: TBox da Ontologia de Contratos de Servico (UFO_Service_Contract_Ontology.pl).
% ABox: fatos provenientes exclusivamente deste contrato e de seus anexos.
% Fonte: PDF integral; normas do corpo e do Anexo I individualizadas quando sustentadas.
% Acoes/alvos/condicoes sao valores documentais; sem novas classes, DM ou SBM.
% Termos assinados conforme indicacao no instrumento; sem verificacao criptografica.
% Propostas, matrizes prospectivas e minutas nao equivalem a fatos de execucao.
% Textos sao extratos da camada textual; tabelas e OCR sujeitos a revisao humana.
% A formalizacao de unidades nao normativas e dos anexos complementares nao e exaustiva.
:- encoding(utf8).
:- style_check(-discontiguous).

% TBox concreta: mesmas declaracoes da ontologia fornecida, exceto metapredicados livres e exemplo ilustrativo.
class(agent).
class(relator).
class(moment).
class(social_relator).
class(legal_relator).
subclass_of(social_relator, relator).
subclass_of(legal_relator, social_relator).
class(legal_moment).
class(legal_entitlement).
class(legal_burden_or_lack).
subclass_of(legal_entitlement, legal_moment).
subclass_of(legal_burden_or_lack, legal_moment).
class(simple_legal_relator).
class(complex_legal_relator).
subclass_of(simple_legal_relator, legal_relator).
subclass_of(complex_legal_relator, legal_relator).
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
class(power).
class(subjection).
subclass_of(power, legal_entitlement).
subclass_of(subjection, legal_burden_or_lack).
class(disability).
class(immunity).
subclass_of(disability, legal_burden_or_lack).
subclass_of(immunity, legal_entitlement).
class(liberty_relator).
subclass_of(liberty_relator, complex_legal_relator).
class(right_duty_relator).
class(noright_permission_relator).
class(power_subjection_relator).
class(disability_immunity_relator).
subclass_of(right_duty_relator, simple_legal_relator).
subclass_of(noright_permission_relator, simple_legal_relator).
subclass_of(power_subjection_relator, simple_legal_relator).
subclass_of(disability_immunity_relator, simple_legal_relator).
correlates(right_to_action,   duty_to_act).
correlates(duty_to_act,       right_to_action).
correlates(right_to_omission, duty_to_omit).
correlates(duty_to_omit,      right_to_omission).
correlates(permission_to_act,     no_right_to_action).
correlates(no_right_to_action,    permission_to_act).
correlates(permission_to_omit,    no_right_to_omission).
correlates(no_right_to_omission,  permission_to_omit).
correlates(power,      subjection).
correlates(subjection, power).
correlates(disability, immunity).
correlates(immunity,   disability).
class(service_relation).
class(service_agreement).
class(legal_service_agreement).
subclass_of(service_agreement, service_relation).
subclass_of(legal_service_agreement, service_agreement).
class(service_provider_role).
class(target_customer_role).
class(hired_service_provider_role).
class(service_customer_role).
subclass_of(hired_service_provider_role, service_provider_role).
subclass_of(service_customer_role,       target_customer_role).
class(hsp_entitlement).
class(hsp_burden_or_lack).
class(sc_entitlement).
class(sc_burden_or_lack).
subclass_of(hsp_entitlement, legal_entitlement).
subclass_of(sc_entitlement,  legal_entitlement).
subclass_of(hsp_burden_or_lack, legal_burden_or_lack).
subclass_of(sc_burden_or_lack,  legal_burden_or_lack).
relator_component(legal_service_agreement, hsp_entitlement).
relator_component(legal_service_agreement, hsp_burden_or_lack).
relator_component(legal_service_agreement, sc_entitlement).
relator_component(legal_service_agreement, sc_burden_or_lack).

% Regras auxiliares originais; hierarquia finita da TBox concreta.
subclass_of_trans(C,P) :- subclass_of(C,P).
subclass_of_trans(C,P) :- subclass_of(C,X), subclass_of_trans(X,P).
is_a(I,C) :- instance_of(I,C0), (C0=C ; subclass_of_trans(C0,C)).
is_entitlement(I) :- instance_of(I,C), subclass_of_trans(C,legal_entitlement).
is_burden_or_lack(I) :- instance_of(I,C), subclass_of_trans(C,legal_burden_or_lack).
correlative_class(C,K) :- correlates(C,K).


instance_of(contrato_ocs_396_2026,legal_service_agreement).
instance_of(tecnetworking_servicos_e_solucoes_em_ti_ltda,agent).
instance_of(banco_nacional_de_desenvolvimento_economico_e_social_bndes,agent).
contract(contrato_ocs_396_2026).
plays_role(tecnetworking_servicos_e_solucoes_em_ti_ltda,hired_service_provider_role,contrato_ocs_396_2026).
plays_role(banco_nacional_de_desenvolvimento_economico_e_social_bndes,service_customer_role,contrato_ocs_396_2026).
contract_metadata(contrato_ocs_396_2026,numero_ocs,'396/2026').
contract_metadata_source(contrato_ocs_396_2026,numero_ocs,doc_ocs_396_2026,1).
contract_metadata(contrato_ocs_396_2026,numero_sap,'440000396').
contract_metadata_source(contrato_ocs_396_2026,numero_sap,doc_ocs_396_2026,1).
contract_metadata(contrato_ocs_396_2026,tipo_contrato,'CONTRATO DE PRESTAÇÃO DE SERVIÇOS').
contract_metadata_source(contrato_ocs_396_2026,tipo_contrato,doc_ocs_396_2026,1).
contract_metadata(contrato_ocs_396_2026,contratante,'BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
contract_metadata_source(contrato_ocs_396_2026,contratante,doc_ocs_396_2026,1).
contract_metadata(contrato_ocs_396_2026,contratado,'TECNETWORKING SERVIÇOS E SOLUÇÕES EM TI LTDA').
contract_metadata_source(contrato_ocs_396_2026,contratado,doc_ocs_396_2026,1).
contract_metadata(contrato_ocs_396_2026,valor_maximo_centavos_brl,20099958).
contract_metadata_source(contrato_ocs_396_2026,valor_maximo_centavos_brl,doc_ocs_396_2026,2).
contract_metadata(contrato_ocs_396_2026,vigencia_meses,12).
contract_metadata_source(contrato_ocs_396_2026,vigencia_meses,doc_ocs_396_2026,1).
onboarding_source(doc_ocs_396_2026,'Contrato_OCS_396_2026.pdf','b49140367f5437c6c6269aaed6f72f2bcbc1bdb45d60fa19dd92ede90bf42568',40).
onboarding_ontology('UFO_Service_Contract_Ontology.pl','9c026a2b08221b0f7a5a6e9cab4d438016c91639de58498e6395eab2b2ccff61').
fkm_document_for_contract(doc_ocs_396_2026,contrato_ocs_396_2026).
source_page(doc_ocs_396_2026,1,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CONTRATO OCS Nº 396/2026 CONTRATO SAP Nº 440000396 CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E TECNETWORKING SERVIÇOS E SOLUÇÕES EM TI LTDA, NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e TECNETWORKING SERVIÇOS E SOLUÇÕES EM TI LTDA, com sede em Avenida Presidente Castelo Branco, nº 249, Bairro Timbó, Abreu e Lima/PE, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o nº 21.748.841/0001-51, doravante denominado simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 024/2026 - BNDES, autorizado em 19/08/2026, conforme previsão orçamentária sob a rubrica n° 3101700020, centro de custo nº BN00004000, código SAP 3010501, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes: CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto a prestação do serviço de subscrição de licenças Microsoft Teams Room, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 024/2026 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA SEGUNDA – VIGÊNCIA A vigência do Contrato se iniciará a partir da data de sua assinatura e se encerrará após decorridos 12 (doze) meses contados da data de disponibilização das licenças no tenant Microsoft 365 do BNDES, podendo ser prorrogada por mais 12 (doze) meses, a critério do BNDES. 1').
source_page(doc_ocs_396_2026,2,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato. Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual. Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando- se a assinatura do CONTRATADO Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato. CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO A execução do objeto contratado respeitará as especificações constantes das Especificações Técnicas (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA QUARTA – RECEBIMENTO DO OBJETO O BNDES efetuará o recebimento do objeto através do Gestor mencionado na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato. CLÁUSULA QUINTA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 200.999,58 (duzentos mil novecentos e noventa e nove reais e cinquenta e oito centavos), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento. Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato. 2').
source_page(doc_ocs_396_2026,3,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis. Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO. Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato. CLÁUSULA SEXTA – PAGAMENTO O BNDES efetuará o pagamento referente ao objeto deste Contrato, mensalmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento. Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de tributos, se a legislação tributária incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem. Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso. Parágrafo Terceiro O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento 3').
source_page(doc_ocs_396_2026,4,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior. Parágrafo Quarto Para toda efetivação de pagamento, o Contratado deverá protocolar o documento fiscal ou equivalente em meio digital em sistema eletrônico próprio do BNDES, observadas as orientações vigentes do Contratante. Documentos em meio físico não serão aceitos, salvo previsão expressa no instrumento convocatório ou no contrato. Parágrafo Quinto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações: I. número da Ordem de Compra/Serviço – OCS; II. número SAP do Contrato; III. número do pedido SAP, a ser informado pelo Gestor do Contrato; IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato; V. descrição detalhada do objeto executado e dos respectivos valores; VI. período de referência da execução do objeto; VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso; VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal; IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores; X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES; XI. CNPJ do tomador do serviço: 33.657.248/0001-89; XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso; XIII. código do serviço, nos termos da legislação vigente, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF; XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF. Parágrafo Sexto Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que 4').
source_page(doc_ocs_396_2026,5,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios. Parágrafo Sétimo O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação de onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento. Parágrafo Oitavo Ao documento fiscal ou equivalente legal deverão ser anexados: I. declaração assinada por um representante legal de que o CONTRATADO é optante do Simples Nacional, se for o caso; II. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e III. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado. Parágrafo Nono Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES. Parágrafo Décimo Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO. Parágrafo Décimo Primeiro Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação. Parágrafo Décimo Segundo Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade. 5').
source_page(doc_ocs_396_2026,6,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA SÉTIMA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços. Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 15/09/2026, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação (ICTI), divulgado pelo Instituto de Pesquisa Econômica Aplicada (IPEA), ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento. Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte: I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador; II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado. Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES. Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que: 6').
source_page(doc_ocs_396_2026,7,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços; II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços; III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se- á a renúncia a eventual direito ao reajuste e/ou à revisão. Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico-financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este: I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior. Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo. CLÁUSULA OITAVA – MATRIZ DE RISCOS O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato. 7').
source_page(doc_ocs_396_2026,8,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato. Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO. CLÁUSULA NONA – OBRIGAÇÕES DO CONTRATADO Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO: I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES; II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação; III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados; IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato; V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade; VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável; VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006; VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato; IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato; 8').
source_page(doc_ocs_396_2026,9,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento; XI. fornecer informações para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climático, relacionados ao objeto do contrato. XII. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal; XIII. atender às solicitações do BNDES relativas à transição contratual entre o CONTRATADO e o seu sucessor na execução dos serviços, prestando todo o suporte, a fim de que o objeto contratado não seja interrompido XIV. garantir que o objeto do Contrato não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo o CONTRATADO ser instado a intervir no processo; XV. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES; XVI. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato. CLÁUSULA DÉCIMA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental. Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a: I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo; 9').
source_page(doc_ocs_396_2026,10,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato; III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau; IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes; V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição; VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato. Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção. Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé. Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato. 10').
source_page(doc_ocs_396_2026,11,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307). CLÁUSULA DÉCIMA PRIMEIRA – SIGILO DAS INFORMAÇÕES Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços: I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações; II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito; III. sempre que tiver acesso às informações mencionadas no inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê-las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação; IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato; V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato. 11').
source_page(doc_ocs_396_2026,12,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA DÉCIMA SEGUNDA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que: I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular; II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO; V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação. 12').
source_page(doc_ocs_396_2026,13,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados. IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais; X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais. XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas. XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais. XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada. XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal. Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado 13').
source_page(doc_ocs_396_2026,14,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados. Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato. Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato. Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal. Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação). Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima. 14').
source_page(doc_ocs_396_2026,15,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA DÉCIMA TERCEIRA – OBRIGAÇÕES DO BNDES Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES: I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato; II. designar, como Gestor do Contrato, José Nogueira D’Almeida Junior, que atualmente exerce a função de coordenador de serviços da ATI/DESET/GEAT, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas; III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, Gustavo Medeiros Soares, que atualmente exerce a função de coordenador de serviços da ATI/DESET/GEAT; IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO; V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto; VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato; VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES; VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e IX. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato. CLÁUSULA DÉCIMA QUARTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça, etnia ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e/ou de sentença condenatória transitada 15').
source_page(doc_ocs_396_2026,16,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 em julgado, proferida em decorrência dos referidos atos, ou, ainda, de outros que caracterizem assédio moral ou sexual, violência contra a mulher, idoso ou pessoa com deficiência ou importem em crime contra o meio ambiente ou proveito criminoso da prostituição. Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso. Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação. CLÁUSULA DÉCIMA QUINTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo. Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos: I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e II. manutenção de todas as condições contratuais e requisitos de habilitação originais. Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo, por conseguinte, jus ao recebimento dos créditos dele decorrentes. Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato. 16').
source_page(doc_ocs_396_2026,17,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA DÉCIMA SEXTA – PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades: I. advertência; II. multa, de acordo com o Anexo I (Termo de Referência); e III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato. Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades. Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos. Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se-ão os termos da Lei nº 12.846/2013. Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência). 17').
source_page(doc_ocs_396_2026,18,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que: I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos; II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação; III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados. CLÁUSULA DÉCIMA SÉTIMA – ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que: I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato). Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar. Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente. Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar. CLÁUSULA DÉCIMA OITAVA – EXTINÇÃO DO CONTRATO O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda: I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, 18').
source_page(doc_ocs_396_2026,19,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão; II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos; III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais; IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo; V. quando for decretada a falência do CONTRATADO; VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação; VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação; VIII. caso o CONTRATADO seja declarado inidôneo pela União, por Estado ou pelo Distrito Federal; IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES; X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual; XI. em razão da dissolução do CONTRATADO; XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato. Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias. Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial. CLÁUSULA DÉCIMA NONA – DISPOSIÇÕES FINAIS Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto. 19').
source_page(doc_ocs_396_2026,20,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência do Pregão Eletrônico nº 024/2026 - BNDES Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Termo de Confidencialidade para Profissionais Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo. CLÁUSULA VIGÉSIMA – FORO É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento. As folhas deste contrato foram conferidas por Stella Marques Macedo, advogada do BNDES, por autorização do representante legal que o assina. _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES _____________________________________________________________________ TECNETWORKING SERVIÇOS E SOLUÇÕES EM TI LTDA Testemunhas: ___________________________________ __________________________________ 20').
source_page(doc_ocs_396_2026,21,'Classificação: Documento Controlado – Sigilo: Empresarial até a publicação do edital Restrição de Acesso: Empresas do Sistema BNDES Página Unidade Gestora: ATI/DESET. 21 ANEXO I – TERMO DE REFERÊNCIA (ESPECIFICAÇÕES TÉCNICAS) 1. OBJETO 1.1. A presente licitação tem por objeto a subscrição de até 87 (oitenta e sete) licenças Microsoft Teams Rooms Pro, pelo período de 12 (doze) meses, conforme o detalhamento previsto nestas Especificações Técnicas. 2. DESCRIÇÃO DO OBJETO 2.1. Subscrição de até 87 (oitenta e sete) licenças do software Microsoft Teams Rooms Pro, que ativa as funcionalidades técnicas requeridas ao adequado funcionamento das salas de videoconferência Microsoft Teams Rooms. 2.2. A finalidade deste componente é garantir que os equipamentos estejam licenciados, seguros, gerenciáveis e operacionais dentro do ecossistema Microsoft 365. 2.3. As licenças devem ser válidas por 12 (doze) meses a partir de sua inclusão no tenant Microsoft 365 do BNDES. 3. PROPOSTAS DE PREÇOS 3.1. A Licitante deverá cotar, em valores unitários e globais, as licenças objeto desta licitação, observando as seguintes premissas para a formação do preço: 3.2. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$). 3.3. A Proposta deverá ter prazo de validade não inferior a 60 (sessenta) dias corridos, a partir da data de abertura das propostas. 3.4. A Proposta deve considerar o valor total para a subscrição com vigência de 12 (doze) meses a partir de sua inclusão no tenant Microsoft 365 do BNDES. 3.5. Ao término da vigência inicial de 12 (doze) meses, a subscrição das licenças poderá ser prorrogada, mediante aditivo, até o limite total de 24 (vinte e quatro) meses. 3.6. A eventual prorrogação deste licenciamento, a critério do BNDES, será objeto de reajuste de valores, através da aplicação do Índice de Custo da Tecnologia da Informação (ICTI), como forma de manutenção do equilíbrio econômico-financeiro, conforme regras a serem definidas no Contrato. 4. REQUISITOS PARA ACEITAÇÃO DA PROPOSTA 4.1. A Licitante deverá ser parceira Microsoft autorizada a comercializar as licenças objeto desta licitação. Este requisito visa garantir a autenticidade das licenças e a conformidade com as regras de licenciamento da fabricante Microsoft. 5. PRAZO, LOCAL E CONDIÇÕES DE ENTREGA E RECEBIMENTO 5.1. O prazo máximo para disponibilização das licenças é de 30 (trinta) dias corridos a contar da data de solicitação do BNDES. 5.2. As licenças deverão ser disponibilizadas, pela contratada, no tenant Microsoft 365 do BNDES. 5.3. Após o provisionamento e a ativação das subscrições no tenant do BNDES, a equipe técnica do BNDES confirmará a quantidade e vigência das licenças disponibilizadas. Revisado por: Elaborado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT Matr. 10185-0 Matr. 104027').
source_page(doc_ocs_396_2026,22,'Classificação: Documento Controlado – Sigilo: Empresarial até a publicação do edital Restrição de Acesso: Empresas do Sistema BNDES Página Unidade Gestora: ATI/DESET. 22 5.4. A disponibilidade das licenças no tenant do BNDES é condição necessária para o pagamento (conforme Seção 6). 6. FORMA E CONDIÇÕES DE PAGAMENTO 6.1. O pagamento referente às licenças Microsoft Teams Rooms Pro ocorrerá mensalmente, após a comprovação da ativação e vigência das subscrições no tenant do BNDES e a apresentação da respectiva Nota Fiscal. 6.2. As faturas deverão ser remetidas ao BNDES com antecedência mínima de 10 (dez) dias úteis contados da data de seu vencimento. Notas fiscais/faturas com incorreções serão devolvidas, e a reapresentação será considerada nova solicitação para início do prazo de pagamento. O BNDES poderá deduzir do montante a pagar os valores correspondentes a multas, ajustes de pagamento ou indenizações devidas pela Contratada. 7. AJUSTE DE PAGAMENTO 7.1. Nos casos de atraso na entrega das licenças, a Contratada incorrerá em ajuste de pagamento de 0,5% (cinco décimos por cento) por dia útil de atraso, sobre o valor de fornecimento das licenças não entregues. 7.2. Após 30 (trinta) dias úteis de atraso, além do ajuste previsto no item anterior, aplicar-se- á glosa de 10% (dez por cento) sobre o valor de fornecimento das licenças não entregues, limitada a 30% (trinta por cento) do valor global do contrato. 8. PENALIDADES 8.1. Em caso de inexecução total ou parcial do Contrato, inclusive de inobservância de quaisquer obrigações contratuais ou legais, bem como em caso de mora, sem motivo justificado, a Contratada ficará sujeita às seguintes penalidades: 8.1.1. Advertência; 8.1.2. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor Global do respectivo Contrato, para o descumprimento de quaisquer obrigações contratuais; 8.1.3. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES por até 2 (dois) anos. 8.2. O valor total das multas aplicadas não poderá exceder a 30% (trinta por cento) do valor global do respectivo Contrato; 8.3. Em qualquer hipótese de aplicação de penalidades, serão assegurados à Contratada o contraditório e a ampla defesa. 9. PRAZO DE VIGÊNCIA DO CONTRATO 9.1. O contrato terá vigência a partir da data de sua assinatura até o término da vigência das licenças. As licenças MTR Pro terão vigência de 12 (doze) meses, contados da data de sua disponibilização no tenant Microsoft 365 do BNDES. 9.2. O contrato poderá ser prorrogado, por mais 12 (doze) meses, a critério do BNDES. 10. GARANTIA CONTRATUAL 10.1. Considerando os custos associados à emissão e gestão da garantia contratual e o valor global do contrato, é dispensada apresentação de garantia contratual, conforme estabelecido no inciso I do artigo 103 do Regulamento de Licitações e Contratos das Empresas Integrantes do Sistema BNDES (Resolução CA nº 02/2025 - BNDES). Revisado por: Elaborado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT Matr. 10185-0 Matr. 104027').
source_page(doc_ocs_396_2026,23,'Classificação: Documento Controlado – Sigilo: Empresarial até a publicação do edital Restrição de Acesso: Empresas do Sistema BNDES Página Unidade Gestora: ATI/DESET. 23 11. VALOR ESTIMADO 11.1. O valor estimado da presente contratação foi definido após pesquisa de preço realizada pela ATI/DEGAT/GCON. 12. OBRIGAÇÕES ESPECIAIS DA CONTRATADA 12.1. Caberá à Contratada cumprir as disposições regulamentares pertinentes a essas especificações técnicas, ficando ainda responsável, além de outras obrigações estipuladas no respectivo Contrato, por: 12.1.1. Indicar um profissional para a função de preposto da Contratada, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais, e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES. 12.1.2. Responder, em relação aos seus profissionais, por todas as despesas decorrentes da execução dos serviços, tais como: salários, seguros de acidente, taxas, impostos, contribuições, indenizações, vales-refeição, vales-transporte e outras que porventura venham a ser criadas e exigidas pelo Poder Público ou no instrumento coletivo da categoria. 12.1.3. Ser responsável por quaisquer encargos de natureza civil, tributária, comercial, trabalhista ou previdenciária, decorrentes da execução dos serviços contratados, cumprindo ao BNDES, tão somente, o pagamento do preço na forma ajustada. 12.1.4. Responder pelos danos comprovadamente causados à Administração ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto, quer sejam ocasionados por materiais, equipamentos ou mão-de-obra, em toda a área envolvida na execução dos serviços, bem como por erros ou falhas na execução ou administração dos serviços pertinentes ao objeto do contrato. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da Contratada. 12.1.5. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a terceiros a responsabilidade por problemas ou falhas, não estando vedada a continuidade do Contrato se sobrevier regular reorganização societária, tal como cisão, incorporação ou fusão. 12.1.6. Atender prontamente quaisquer exigências do representante do BNDES, no que diz respeito às suas necessidades. 12.1.7. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES. 12.1.8. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização do Contrato. 12.1.9. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido nestas Especificações Técnicas. 12.1.10. Limitar o acesso às informações aos seus gerentes, diretores e outros profissionais que estejam desempenhando ou supervisionando os trabalhos decorrentes do Contrato. 12.1.11. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude desta contratação, bem como a respeito da execução e resultados obtidos no Contrato, inclusive após o término do seu prazo de vigência, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e privados, e não divulgar Revisado por: Elaborado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT Matr. 10185-0 Matr. 104027').
source_page(doc_ocs_396_2026,24,'Classificação: Documento Controlado – Sigilo: Empresarial até a publicação do edital Restrição de Acesso: Empresas do Sistema BNDES Página Unidade Gestora: ATI/DESET. 24 ou utilizar quaisquer informações do BNDES junto a terceiros, das quais possa tomar conhecimento durante a execução do Contrato. 12.1.12. Notificar prontamente ao BNDES qualquer divulgação ou uso não autorizado de informações que porventura tomar conhecimento, adotando todas as medidas recomendadas pelo BNDES para remediar qualquer divulgação ou uso. 12.1.13. Informar ao BNDES toda e qualquer irregularidade observada no curso da execução contratual. Não usar, copiar, duplicar ou de alguma outra forma reproduzir ou reter todas ou quaisquer informações do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço. 12.1.14. Identificar seus funcionários e informar os horários em que estes efetuarão serviços no BNDES. 12.1.15. Garantir que as pessoas com acesso a qualquer parte das informações do BNDES estejam cientes de sua natureza sigilosa e da obrigação relacionada a este fato. 12.1.16. Manter, durante a vigência do Contrato, todas as condições exigidas na ocasião da contratação, comprovando-as sempre que solicitado pelo BNDES. 12.1.17. Cumprir, durante a execução do Contrato, as leis federais, estaduais e municipais vigentes ou que entrarem em vigor, sendo a única responsável pelas infrações cometidas, convencionando-se, desde já, que o BNDES poderá descontar de qualquer crédito da Contratada a importância correspondente a eventuais pagamentos desta natureza que venha efetuar por imposição legal. 12.1.18. Impedir a participação, direta ou indireta, de empregado ou dirigente do BNDES e suas subsidiárias na execução do objeto do Contrato. 12.1.19. Adotar, sempre que cabível, na execução do Contrato, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição. 12.1.20. Responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos seus profissionais alocados na execução do Contrato, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES. 12.1.21. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços. Revisado por: Elaborado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT Matr. 10185-0 Matr. 104027').
source_page(doc_ocs_396_2026,25,'ANEXO II: PROPOSTA 2026 15 de setembro').
source_page(doc_ocs_396_2026,26,'ANEXO II PROPOSTA DE PREÇOS Pregão Eletrônico N° 4/2026 PROPOSTA ORÇAMENTÁRIA Pregão Eletrônico N° 4/2026 Recife, 15 de setembro de 2026 Cliente: BNDES DADOS DA EMPRESA: RAZÃO SOCIAL: TECNETWORKING SERVICOS E SOLUCOES EM TI LTDA CNPJ Nº: 21.748.841/0001-51 INSCRIÇÃO ESTADUAL N°: 0608704-35 INSCRIÇÃO MUNICIPAL: 10961 ENDEREÇO: AV PRESIDENTE CASTELO BRANCO 249, A, Bairro Timbó CIDADE: ABREU E LIMA/PE ś CEP: 53.520-020 ENDEREÇO PARA CORRESPONDÊNCIA (Matriz): Avenida Presidente Castelo Branco, 249, Timbó CIDADE: Abreu e Lima/PE ś CEP: 53520-020 REPRESENTANTE LEGAL. NOME: ZAIMISON ANTONES RODRIGUES CARTAXO ESTADO CIVIL: SOLTEIRO IDENTIDADE: 7908028 SDS/PE CPF: 093.902.504-39 NACIONALIDADE: BRASILEIRO DADOS BANCÁRIOS: Banco Número Agência Conta Corrente BANCO DO BRASIL S.A. 001 3503-3 41023-3 Telefones: PE: (81) 4108-0823 | SP: (11) 3230-2592 |Email: sac@tecnetbr.com ͻ ^ŝƚĞ͗ ǁǁǁ͘ƚĞĐŶĞƚbr.com 2 de 6').
source_page(doc_ocs_396_2026,27,'PROPOSTA DE PREÇOS Pregão Eletrônico N° 4/2026 A empresa TECNETWORKING SERVICOS E SOLUCOES EM TI LTDA, estabelecida na AV PRESIDENTE CASTELO BRANCO 249, CEP Nº 53.520-020, Timbó, Abreu e Lima/PE, fone: (81) 4108-0823, inscrita no CNPJ sob o nº: 21.748.841/0001-51, vem apresentar proposta para os serviços abaixo especificados e de acordo com as condições estabelecidas no edital e seus anexos: Item Descrição Marca Qtd. Valor Unitário Valor Total 1 Licenças MTR Pro (12 meses) Microsoft 87 R$2.310,34 R$200.999,58 VALOR DUZENTOS MIL, NOVECENTOS E NOVENTA E R$200.999,58 TOTAL NOVE REAIS E CINQUENTA E OITO CENTAVOS Prazo de Validade da Proposta ( 90 ) dias O Licitante TECNETWORKING SERVICOS E SOLUCOES EM TI LTDA declara ter ciência e aceitar todas as exigências do Edital do Pregão em referência, bem como todas as condições de execução do objeto, propondo sua execução pelo valor global de R$ 200.999,58 (duzentos mil, novecentos e noventa e nove reais e cinquenta e oito centavos), observados os valores unitários cotados na tabela de preços a seguir. Declara, ainda, que o valor proposto inclui todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhistas, contribuições, transporte, viagens, seguro e insumos), necessários ao cumprimento integral do objeto. Por fim, o Licitante TECNETWORKING SERVICOS E SOLUCOES EM TI LTDA informa que a validade da presente proposta é de 90 (noventa) dias. DECLARAMOS QUE NÃO ESTAMOS IMPEDIDOS DE PARTICIPAR DE LICITAÇÃO EM QUALQUER ÓRGÃO OU ENTIDADE DA ADMINISTRAÇÃO PÚBLICA DIRETA OU INDIRETA DE QUALQUER DAS ESFERAS DE GOVERNO. DADOS DA LICITANTE: Nome Empresarial: TECNETWORKING SERVICOS E SOLUCOES EM TI LTDA Telefones: PE: (81) 4108-0823 | SP: (11) 3230-2592 |Email: sac@tecnetbr.com ͻ ^ŝƚĞ͗ ǁǁǁ͘ƚĞĐŶĞƚbr.com 3 de 6').
source_page(doc_ocs_396_2026,28,'PROPOSTA DE PREÇOS Pregão Eletrônico N° 4/2026 CNPJ: 21.748.841/0001-51 Endereço: AV PRESIDENTE CASTELO BRANCO , 249 CEP: 53520-020 Cidade: Abreu e Lima-PE UF:PE Tel/Fax: 81 4108-0823 DADOS DO REPRESENTANTE LEGAL DA LICITANTE PARA ASSINATURA DO CONTRATO: Nome: ZAIMISON ANTONES RODRIGUES CARTAXO Endereço: AV PRESIDENTE CASTELO BRANCO, 249 CEP: 53520-020 Cidade: Abreu e Lima UF:PE CPF: 093902504-39 Cargo/Função: CEO RG: 7908028 Órgão Expedidor: SDS/PE Naturalidade: Abreu e Nacionalidade: Brasileiro Lima Declarações A empresa TECNETWORKING SERVICOS E SOLUCOES EM TI LTDA, estabelecida na AV PRESIDENTE CASTELO BRANCO 249, CEP Nº 53.520-020, Timbó, Abreu e Lima/PE, fone: (81) 4108-0823, inscrita no CNPJ sob o nº: 21.748.841/0001-51, declara que: Conhecemos todas as informações e condições locais para o cumprimento das obrigações objeto da contratação. Para fins do disposto no inciso VI, do artigo 68, da Lei Federal nº 14.133/2021, sob as penas da legislação aplicável, que não emprega menores de 18 (dezoito) anos em trabalho noturno, perigoso ou insalubre e não emprega menor de dezesseis anos, salvo aqueles em contrato de aprendiz, maiores de quatorze anos. Sob as penas da legislação aplicável, que não se encontra em processo de falência, liquidação judicial ou extrajudicial, insolvência, administração especial temporária ou sob intervenção do órgão fiscalizador competente. Não foi declarada inidônea por qualquer esfera federativa, não estando proibida de licitar ou contratar com a ADMINISTRAÇÃO PÚBLICA por estar incluída no Cadastro Nacional de Empresas Punidas - CNEP e no Cadastro Nacional de Empresas Inidôneas e Suspensas ś CEIS; Se compromete a comunicar a ocorrência de quaisquer fatos supervenientes relacionados com o objeto desta declaração; Telefones: PE: (81) 4108-0823 | SP: (11) 3230-2592 |Email: sac@tecnetbr.com ͻ ^ŝƚĞ͗ ǁǁǁ͘ƚĞĐŶĞƚbr.com 4 de 6').
source_page(doc_ocs_396_2026,29,'PROPOSTA DE PREÇOS Pregão Eletrônico N° 4/2026 Não está condenada, por sentença transitada em julgado, à pena de interdição de direitos devido à prática de crimes ambientais, conforme disciplinado no artigo 10, da Lei Federal nº 9.605/1998. Declaramos conhecer e nos submeter integralmente a todas as cláusulas e condições do Edital de Licitação do qual esta proposta é parte integrante. Os preços mantidos na proposta escrita e naqueles que porventura vierem a ser ofertados através de lances verbais, estão incluídos todos os encargos trabalhistas, previdenciários, fiscais, comerciais, de transporte, entrega (frete) e outros de qualquer natureza que se fizerem indispensáveis à perfeita contratação do objeto da licitação. Declaro que estou ciente e concordo com as condições contidas no edital e seus anexos, bem como de que cumpro plenamente os requisitos de habilitação definidos no edital. Declaro sob as penas da lei, que até a presente data inexistem fatos impeditivos para a minha habilitação no presente processo licitatório, ciente da obrigatoriedade de declarar ocorrências posteriores. Declaro que a proposta apresentada para essa licitação foi elaborada de maneira independente, de acordo com o que é estabelecido na Instrução Normativa Nº 2 de 16 de setembro de 2009 da SLTI/MP. Declaro que não possuo, em minha cadeia produtiva, empregados executando trabalho degradante ou forçado, observando o disposto nos incisos III e IV do art.1º e no inciso III do art.5º da Constituição Federal. Declaro que, conforme disposto no art. 93 da Lei nº 8.213, de 24 de julho de 1991, estou ciente do cumprimento da reserva de cargos prevista em lei para pessoa com deficiência ou para reabilitado da Previdência Social e que, se aplicado ao número de funcionários da minha empresa, atendo às regras de acessibilidade previstas na legislação. Declaro sob as penas da Lei, que cumpro a cota de aprendizagem nos termos estabelecidos no art. 429 da CLT Que para a apresentação de proposta ao referido Edital, NÃO houve ocorrência de Š5HJLVWUR GH 2SRUWXQLGDGHš GH PRGR D garantir o princípio constitucional da isonomia e a seleção da proposta mais vantajosa para a Administração Pública Dados da Empresa: TECNETWORKING SERVICOS E SOLUCOES EM TI LTDA CNPJ Nº: 21.748.841/0001-51 Telefones: PE: (81) 4108-0823 | SP: (11) 3230-2592 |Email: sac@tecnetbr.com ͻ ^ŝƚĞ͗ ǁǁǁ͘ƚĞĐŶĞƚbr.com 5 de 6').
source_page(doc_ocs_396_2026,30,'PROPOSTA DE PREÇOS Pregão Eletrônico N° 4/2026 INSCRIÇÃO ESTADUAL N°: Isento INSCRIÇÃO MUNICIPAL: 10961 ENDEREÇO: AV PRESIDENTE CASTELO BRANCO 249, ANEXO: B, Bairro Timbó CIDADE: ABREU E LIMA/PE ś CEP: 53.520-020 ENDEREÇO PARA CORRESPONDÊNCIA: Avenida Presidente Castelo Branco, 249, Anexo B, Timbó CIDADE: Abreu e Lima/PE ś CEP: 53520-020 Telefone: (81) 4108-0823 E-mail:SAC@tecnetbr.com Dados do representante legal: Zaimison Antones Rodrigues Cartaxo CPF: 093.902.504-39 RG: 7908028 SDS/PE Estado Civil: Solteiro Cargo: Representante legal Atenciosamente, ZAIMISON ANTONES Assinado de forma digital por ZAIMISON ANTONES RODRIGUES RODRIGUES CARTAXO:09390250439 CARTAXO:09390250439 Dados: 2026.09.15 17:48:02 -03''00'' Telefones: PE: (81) 4108-0823 | SP: (11) 3230-2592 |Email: sac@tecnetbr.com ͻ ^ŝƚĞ͗ ǁǁǁ͘ƚĞĐŶĞƚbr.com 6 de 6').
source_page(doc_ocs_396_2026,31,'Classificação: Documento Controlado - Sigilo Empresarial até a data de publicação do edital Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET ANEXO III - MATRIZ DE RISCOS Categoria Descrição Consequência Medidas Mitigadoras Alocação do Risco do Risco Atraso no cronograma de Exigência de cronograma detalhado; Atraso na disponibilização das licenças no Risco modernização das salas e Aplicação de Glosa (0,5% ao dia) e tenant Microsoft 365 do BNDES por culpa da Contratada indisponibilidade do serviço para os Multas contratuais; Acompanhamento Atinente Ao Contratada. usuários. fiscalizatório rigoroso. Tempo da Fatos retardadores ou impeditivos da Execução Planejamento logístico da Contratada; execução próprios do risco ordinário (ex: Atraso na entrega e aumento do Previsão de prazos realistas no Edital (30 Contratada bloqueios comerciais ou políticos, sobretaxas custo operacional da contratada. dias). comerciais). Alteração de enquadramento tributário ou Planejamento tributário da empresa; erro na avaliação da hipótese de incidência Aumento ou diminuição do lucro da Exigência de regularidade fiscal para Contratada tributária (especialmente na importação de Contratada. pagamentos. Risco da TI). Atividade Diminuição da margem de lucro da Variação da taxa de câmbio (Dólar) afetando Instrumentos financeiros de proteção Empresarial Contratada (pois o preço é fixo em Contratada o custo das licenças Microsoft. cambial (hedge) por parte da Contratada; Reais). Elevação dos custos operacionais (mão de Desequilíbrio econômico-financeiro Previsão de repactuação/reajuste para a obra técnica, deslocamento, insumos) para a BNDES do contrato. renovação das licenças. disponibilização das licenças. Risco Técnico e Falha na ativação ou mau funcionamento das Inoperância das salas de reunião e Penalidades rigorosas por interrupção de Contratada licenças Microsoft Teams Rooms. prejuízo à atividade fim do BNDES. serviço. Operacional Risco Responsabilização do BNDES por Retenção de pagamento e compensação Débito ou crédito tributário ou Tributário e recolhimento indevido ou ausência de com valores devidos; Verificação rigorosa Contratada fiscal. Fiscal recolhimento tributário. das Notas Fiscais. 31').
source_page(doc_ocs_396_2026,32,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO IV – TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL TECNETWORKING SERVIÇOS E SOLUÇÕES EM TI LTDA, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 396/2026, celebrado, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; 32').
source_page(doc_ocs_396_2026,33,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 396/2026. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 396/2026, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 396/2026, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial, dado pessoal a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único 33').
source_page(doc_ocs_396_2026,34,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 396/2026, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais que tiver acesso em razão de seu relacionamento com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e 34').
source_page(doc_ocs_396_2026,35,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA NONA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 396/2026. DE ACORDO, RESPONSÁVEL 35').
source_page(doc_ocs_396_2026,36,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO V – TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS (identificação – Nome e CPF) , doravante designado simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 396/2026, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO SISTEMA BNDES; 36').
source_page(doc_ocs_396_2026,37,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 396/2026. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 396/2026, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 396/2026, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial e dados pessoais a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. 37').
source_page(doc_ocs_396_2026,38,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais a que tiver acesso em razão do Contrato OCS nº 396/2026, com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, as EMPRESAS DO SISTEMA BNDES, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. 38').
source_page(doc_ocs_396_2026,39,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº 396/2026, e abrangem as informações presentes e futuras. DE ACORDO, Rio de Janeiro, de de 20 . RESPONSÁVEL 39').
source_page(doc_ocs_396_2026,40,'Lista de Assinaturas Sistema SMD / Trâmite: 232381').
onboarding_scope(doc_ocs_396_2026,pages(1,20),contract_body).
onboarding_scope(doc_ocs_396_2026,pages(21,24),technical_specification).
onboarding_scope(doc_ocs_396_2026,pages(25,30),commercial_proposal).
onboarding_scope(doc_ocs_396_2026,pages(31,31),risk_matrix).
onboarding_scope(doc_ocs_396_2026,pages(32,35),representative_confidentiality_term).
onboarding_scope(doc_ocs_396_2026,pages(36,39),professional_confidentiality_template).
contract_annex(contrato_ocs_396_2026,1,'Termo de Referência / Especificações Técnicas',pages(21,24),onboarded).
contract_annex(contrato_ocs_396_2026,2,'Proposta',pages(25,30),supplementary_onboarding).
annex_document_status(contrato_ocs_396_2026,2,executed_contract_annex).
contract_annex(contrato_ocs_396_2026,3,'Matriz de Riscos',pages(31,31),supplementary_onboarding).
annex_document_status(contrato_ocs_396_2026,3,executed_contract_annex).
contract_annex(contrato_ocs_396_2026,4,'Termo de Confidencialidade para Representante Legal',pages(32,35),supplementary_onboarding).
annex_document_status(contrato_ocs_396_2026,4,signed_representative_term_as_indicated_in_pdf).
contract_annex(contrato_ocs_396_2026,5,'Minuta de Termo de Confidencialidade para Profissionais',pages(36,39),supplementary_onboarding).
annex_document_status(contrato_ocs_396_2026,5,unsigned_template).
contract_source_unit(doc_ocs_396_2026,1,'preamble','CONTRATO OCS Nº 396/2026 CONTRATO SAP Nº 440000396 CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E TECNETWORKING SERVIÇOS E SOLUÇÕES EM TI LTDA, NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e TECNETWORKING SERVIÇOS E SOLUÇÕES EM TI LTDA, com sede em Avenida Presidente Castelo Branco, nº 249, Bairro Timbó, Abreu e Lima/PE, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o nº 21.748.841/0001-51, doravante denominado simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 024/2026 - BNDES, autorizado em 19/08/2026, conforme previsão orçamentária sob a rubrica n° 3101700020, centro de custo nº BN00004000, código SAP 3010501, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
contract_source_location(doc_ocs_396_2026,1,[1]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_1,'Preâmbulo','CONTRATO OCS Nº 396/2026 CONTRATO SAP Nº 440000396 CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E TECNETWORKING SERVIÇOS E SOLUÇÕES EM TI LTDA, NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e TECNETWORKING SERVIÇOS E SOLUÇÕES EM TI LTDA, com sede em Avenida Presidente Castelo Branco, nº 249, Bairro Timbó, Abreu e Lima/PE, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o nº 21.748.841/0001-51, doravante denominado simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 024/2026 - BNDES, autorizado em 19/08/2026, conforme previsão orçamentária sob a rubrica n° 3101700020, centro de custo nº BN00004000, código SAP 3010501, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
clause_of(c396_2026_item_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_1,doc_ocs_396_2026,paragraphs([1])).
contract_provenance_page(c396_2026_item_1,doc_ocs_396_2026,pages([1])).
contract_source_unit(doc_ocs_396_2026,2,'1.cap','CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto a prestação do serviço de subscrição de licenças Microsoft Teams Room, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 024/2026 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location(doc_ocs_396_2026,2,[1]).
contract_clause(contrato_ocs_396_2026,clausula_01_objeto,'CLÁUSULA PRIMEIRA – OBJETO','CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto a prestação do serviço de subscrição de licenças Microsoft Teams Room, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 024/2026 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of(clausula_01_objeto,contrato_ocs_396_2026).
contract_provenance(clausula_01_objeto,doc_ocs_396_2026,paragraphs([2])).
contract_provenance_page(clausula_01_objeto,doc_ocs_396_2026,pages([1])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_2_1,'CLÁUSULA PRIMEIRA – OBJETO','CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto a prestação do serviço de subscrição de licenças Microsoft Teams Room, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 024/2026 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of(c396_2026_norm_2_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_2_1,doc_ocs_396_2026,paragraphs([2])).
contract_provenance_page(c396_2026_norm_2_1,doc_ocs_396_2026,pages([1])).
document_unit_parent(c396_2026_norm_2_1,clausula_01_objeto).
contract_legal_relation(c396_2026_norm_2_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,provide_teams_rooms_pro_license_subscriptions,none,general).
contract_action_target(c396_2026_norm_2_1,provide_teams_rooms_pro_license_subscriptions,microsoft_teams_rooms_pro_licenses).
instance_of(lm_c396_2026_norm_2_1,duty_to_act).
instance_of(lm_c396_2026_norm_2_1,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_2_1,c396_2026_norm_2_1).
legal_moment_bearer(lm_c396_2026_norm_2_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_2_1,provide_teams_rooms_pro_license_subscriptions).
legal_moment_condition(lm_c396_2026_norm_2_1,none).
legal_moment_part_of_agreement(lm_c396_2026_norm_2_1,contrato_ocs_396_2026).
legal_relation_instance(c396_2026_norm_2_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,provide_teams_rooms_pro_license_subscriptions).
contract_source_unit(doc_ocs_396_2026,3,'2.cap','CLÁUSULA SEGUNDA – VIGÊNCIA A vigência do Contrato se iniciará a partir da data de sua assinatura e se encerrará após decorridos 12 (doze) meses contados da data de disponibilização das licenças no tenant Microsoft 365 do BNDES, podendo ser prorrogada por mais 12 (doze) meses, a critério do BNDES.').
contract_source_location(doc_ocs_396_2026,3,[1]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_3,'CLÁUSULA SEGUNDA – VIGÊNCIA','CLÁUSULA SEGUNDA – VIGÊNCIA A vigência do Contrato se iniciará a partir da data de sua assinatura e se encerrará após decorridos 12 (doze) meses contados da data de disponibilização das licenças no tenant Microsoft 365 do BNDES, podendo ser prorrogada por mais 12 (doze) meses, a critério do BNDES.').
clause_of(c396_2026_item_3,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_3,doc_ocs_396_2026,paragraphs([3])).
contract_provenance_page(c396_2026_item_3,doc_ocs_396_2026,pages([1])).
contract_source_unit(doc_ocs_396_2026,4,'2.Parágrafo Primeiro','Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato.').
contract_source_location(doc_ocs_396_2026,4,[2]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_4,'CLÁUSULA SEGUNDA – VIGÊNCIA – Parágrafo Primeiro','Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato.').
clause_of(c396_2026_item_4,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_4,doc_ocs_396_2026,paragraphs([4])).
contract_provenance_page(c396_2026_item_4,doc_ocs_396_2026,pages([2])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_4_1,'CLÁUSULA SEGUNDA – VIGÊNCIA – Parágrafo Primeiro','Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato.').
clause_of(c396_2026_norm_4_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_4_1,doc_ocs_396_2026,paragraphs([4])).
contract_provenance_page(c396_2026_norm_4_1,doc_ocs_396_2026,pages([2])).
document_unit_parent(c396_2026_norm_4_1,c396_2026_item_4).
contract_legal_relation(c396_2026_norm_4_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,respond_to_extension_notice,within_five_working_days_after_notice,general).
contract_action_target(c396_2026_norm_4_1,respond_to_extension_notice,contract_extension).
instance_of(lm_c396_2026_norm_4_1,duty_to_act).
instance_of(lm_c396_2026_norm_4_1,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_4_1,c396_2026_norm_4_1).
legal_moment_bearer(lm_c396_2026_norm_4_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_4_1,respond_to_extension_notice).
legal_moment_condition(lm_c396_2026_norm_4_1,within_five_working_days_after_notice).
legal_moment_part_of_agreement(lm_c396_2026_norm_4_1,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,5,'2.Parágrafo Segundo','Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual.').
contract_source_location(doc_ocs_396_2026,5,[2]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_5,'CLÁUSULA SEGUNDA – VIGÊNCIA – Parágrafo Segundo','Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual.').
clause_of(c396_2026_item_5,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_5,doc_ocs_396_2026,paragraphs([5])).
contract_provenance_page(c396_2026_item_5,doc_ocs_396_2026,pages([2])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_5_1,'CLÁUSULA SEGUNDA – VIGÊNCIA – Parágrafo Segundo','Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual.').
clause_of(c396_2026_norm_5_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_5_1,doc_ocs_396_2026,paragraphs([5])).
contract_provenance_page(c396_2026_norm_5_1,doc_ocs_396_2026,pages([2])).
document_unit_parent(c396_2026_norm_5_1,c396_2026_item_5).
contract_legal_relation(c396_2026_norm_5_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,notify_extension_interest,ninety_days_before_each_term_end,general).
contract_action_target(c396_2026_norm_5_1,notify_extension_interest,contract_extension).
instance_of(lm_c396_2026_norm_5_1,duty_to_act).
instance_of(lm_c396_2026_norm_5_1,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_5_1,c396_2026_norm_5_1).
legal_moment_bearer(lm_c396_2026_norm_5_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_5_1,notify_extension_interest).
legal_moment_condition(lm_c396_2026_norm_5_1,ninety_days_before_each_term_end).
legal_moment_part_of_agreement(lm_c396_2026_norm_5_1,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,6,'2.Parágrafo Terceiro','Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando- se a assinatura do CONTRATADO').
contract_source_location(doc_ocs_396_2026,6,[2]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_6,'CLÁUSULA SEGUNDA – VIGÊNCIA – Parágrafo Terceiro','Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando- se a assinatura do CONTRATADO').
clause_of(c396_2026_item_6,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_6,doc_ocs_396_2026,paragraphs([6])).
contract_provenance_page(c396_2026_item_6,doc_ocs_396_2026,pages([2])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_6_1,'CLÁUSULA SEGUNDA – VIGÊNCIA – Parágrafo Terceiro','Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando- se a assinatura do CONTRATADO').
clause_of(c396_2026_norm_6_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_6_1,doc_ocs_396_2026,paragraphs([6])).
contract_provenance_page(c396_2026_norm_6_1,doc_ocs_396_2026,pages([2])).
document_unit_parent(c396_2026_norm_6_1,c396_2026_item_6).
contract_legal_relation(c396_2026_norm_6_1,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,formalize_extension_by_epistolary_addendum,if_extension,general).
contract_action_target(c396_2026_norm_6_1,formalize_extension_by_epistolary_addendum,contract_extension).
instance_of(lm_c396_2026_norm_6_1,duty_to_act).
instance_of(lm_c396_2026_norm_6_1,sc_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_6_1,c396_2026_norm_6_1).
legal_moment_bearer(lm_c396_2026_norm_6_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c396_2026_norm_6_1,formalize_extension_by_epistolary_addendum).
legal_moment_condition(lm_c396_2026_norm_6_1,if_extension).
legal_moment_part_of_agreement(lm_c396_2026_norm_6_1,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,7,'2.Parágrafo Quarto','Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato.').
contract_source_location(doc_ocs_396_2026,7,[2]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_7,'CLÁUSULA SEGUNDA – VIGÊNCIA – Parágrafo Quarto','Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato.').
clause_of(c396_2026_item_7,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_7,doc_ocs_396_2026,paragraphs([7])).
contract_provenance_page(c396_2026_item_7,doc_ocs_396_2026,pages([2])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_7_1,'CLÁUSULA SEGUNDA – VIGÊNCIA – Parágrafo Quarto','Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato.').
clause_of(c396_2026_norm_7_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_7_1,doc_ocs_396_2026,paragraphs([7])).
contract_provenance_page(c396_2026_norm_7_1,doc_ocs_396_2026,pages([2])).
document_unit_parent(c396_2026_norm_7_1,c396_2026_item_7).
contract_legal_relation(c396_2026_norm_7_1,subjection,tecnetworking_servicos_e_solucoes_em_ti_ltda,be_subject_to_refusal_penalties,if_refusal_after_interest_or_omission,general).
contract_action_target(c396_2026_norm_7_1,be_subject_to_refusal_penalties,contract_extension).
instance_of(lm_c396_2026_norm_7_1,subjection).
instance_of(lm_c396_2026_norm_7_1,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_7_1,c396_2026_norm_7_1).
legal_moment_bearer(lm_c396_2026_norm_7_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_7_1,be_subject_to_refusal_penalties).
legal_moment_condition(lm_c396_2026_norm_7_1,if_refusal_after_interest_or_omission).
legal_moment_part_of_agreement(lm_c396_2026_norm_7_1,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,8,'3.cap','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO A execução do objeto contratado respeitará as especificações constantes das Especificações Técnicas (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location(doc_ocs_396_2026,8,[2]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_8,'CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO A execução do objeto contratado respeitará as especificações constantes das Especificações Técnicas (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of(c396_2026_item_8,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_8,doc_ocs_396_2026,paragraphs([8])).
contract_provenance_page(c396_2026_item_8,doc_ocs_396_2026,pages([2])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_8_1,'CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO A execução do objeto contratado respeitará as especificações constantes das Especificações Técnicas (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of(c396_2026_norm_8_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_8_1,doc_ocs_396_2026,paragraphs([8])).
contract_provenance_page(c396_2026_norm_8_1,doc_ocs_396_2026,pages([2])).
document_unit_parent(c396_2026_norm_8_1,c396_2026_item_8).
contract_legal_relation(c396_2026_norm_8_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,execute_services_according_to_annexes,none,general).
contract_action_target(c396_2026_norm_8_1,execute_services_according_to_annexes,contracted_services).
instance_of(lm_c396_2026_norm_8_1,duty_to_act).
instance_of(lm_c396_2026_norm_8_1,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_8_1,c396_2026_norm_8_1).
legal_moment_bearer(lm_c396_2026_norm_8_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_8_1,execute_services_according_to_annexes).
legal_moment_condition(lm_c396_2026_norm_8_1,none).
legal_moment_part_of_agreement(lm_c396_2026_norm_8_1,contrato_ocs_396_2026).
legal_relation_instance(c396_2026_norm_8_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,execute_services_according_to_annexes).
contract_source_unit(doc_ocs_396_2026,9,'4.cap','CLÁUSULA QUARTA – RECEBIMENTO DO OBJETO O BNDES efetuará o recebimento do objeto através do Gestor mencionado na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location(doc_ocs_396_2026,9,[2]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_9,'CLÁUSULA QUARTA – RECEBIMENTO DO OBJETO','CLÁUSULA QUARTA – RECEBIMENTO DO OBJETO O BNDES efetuará o recebimento do objeto através do Gestor mencionado na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
clause_of(c396_2026_item_9,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_9,doc_ocs_396_2026,paragraphs([9])).
contract_provenance_page(c396_2026_item_9,doc_ocs_396_2026,pages([2])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_9_1,'CLÁUSULA QUARTA – RECEBIMENTO DO OBJETO','CLÁUSULA QUARTA – RECEBIMENTO DO OBJETO O BNDES efetuará o recebimento do objeto através do Gestor mencionado na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
clause_of(c396_2026_norm_9_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_9_1,doc_ocs_396_2026,paragraphs([9])).
contract_provenance_page(c396_2026_norm_9_1,doc_ocs_396_2026,pages([2])).
document_unit_parent(c396_2026_norm_9_1,c396_2026_item_9).
contract_legal_relation(c396_2026_norm_9_1,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,receive_contracted_object,according_to_annex_i,general).
contract_action_target(c396_2026_norm_9_1,receive_contracted_object,contracted_services).
instance_of(lm_c396_2026_norm_9_1,duty_to_act).
instance_of(lm_c396_2026_norm_9_1,sc_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_9_1,c396_2026_norm_9_1).
legal_moment_bearer(lm_c396_2026_norm_9_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c396_2026_norm_9_1,receive_contracted_object).
legal_moment_condition(lm_c396_2026_norm_9_1,according_to_annex_i).
legal_moment_part_of_agreement(lm_c396_2026_norm_9_1,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,10,'5.cap','CLÁUSULA QUINTA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 200.999,58 (duzentos mil novecentos e noventa e nove reais e cinquenta e oito centavos), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
contract_source_location(doc_ocs_396_2026,10,[2]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_10,'CLÁUSULA QUINTA – PREÇO','CLÁUSULA QUINTA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 200.999,58 (duzentos mil novecentos e noventa e nove reais e cinquenta e oito centavos), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
clause_of(c396_2026_item_10,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_10,doc_ocs_396_2026,paragraphs([10])).
contract_provenance_page(c396_2026_item_10,doc_ocs_396_2026,pages([2])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_10_1,'CLÁUSULA QUINTA – PREÇO','CLÁUSULA QUINTA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 200.999,58 (duzentos mil novecentos e noventa e nove reais e cinquenta e oito centavos), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
clause_of(c396_2026_norm_10_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_10_1,doc_ocs_396_2026,paragraphs([10])).
contract_provenance_page(c396_2026_norm_10_1,doc_ocs_396_2026,pages([2])).
document_unit_parent(c396_2026_norm_10_1,c396_2026_item_10).
contract_legal_relation(c396_2026_norm_10_1,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,pay_contracted_price,for_contracted_execution,general).
contract_action_target(c396_2026_norm_10_1,pay_contracted_price,contract_price).
instance_of(lm_c396_2026_norm_10_1,duty_to_act).
instance_of(lm_c396_2026_norm_10_1,sc_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_10_1,c396_2026_norm_10_1).
legal_moment_bearer(lm_c396_2026_norm_10_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c396_2026_norm_10_1,pay_contracted_price).
legal_moment_condition(lm_c396_2026_norm_10_1,for_contracted_execution).
legal_moment_part_of_agreement(lm_c396_2026_norm_10_1,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,11,'5.Parágrafo Primeiro','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
contract_source_location(doc_ocs_396_2026,11,[2]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_11,'CLÁUSULA QUINTA – PREÇO – Parágrafo Primeiro','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
clause_of(c396_2026_item_11,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_11,doc_ocs_396_2026,paragraphs([11])).
contract_provenance_page(c396_2026_item_11,doc_ocs_396_2026,pages([2])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_11_1,'CLÁUSULA QUINTA – PREÇO – Parágrafo Primeiro','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
clause_of(c396_2026_norm_11_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_11_1,doc_ocs_396_2026,paragraphs([11])).
contract_provenance_page(c396_2026_norm_11_1,doc_ocs_396_2026,pages([2])).
document_unit_parent(c396_2026_norm_11_1,c396_2026_item_11).
contract_legal_relation(c396_2026_norm_11_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,bear_execution_costs,none,general).
contract_action_target(c396_2026_norm_11_1,bear_execution_costs,contract_price).
instance_of(lm_c396_2026_norm_11_1,duty_to_act).
instance_of(lm_c396_2026_norm_11_1,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_11_1,c396_2026_norm_11_1).
legal_moment_bearer(lm_c396_2026_norm_11_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_11_1,bear_execution_costs).
legal_moment_condition(lm_c396_2026_norm_11_1,none).
legal_moment_part_of_agreement(lm_c396_2026_norm_11_1,contrato_ocs_396_2026).
legal_relation_instance(c396_2026_norm_11_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,bear_execution_costs).
contract_source_unit(doc_ocs_396_2026,12,'5.Parágrafo Segundo','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
contract_source_location(doc_ocs_396_2026,12,[3]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_12,'CLÁUSULA QUINTA – PREÇO – Parágrafo Segundo','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
clause_of(c396_2026_item_12,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_12,doc_ocs_396_2026,paragraphs([12])).
contract_provenance_page(c396_2026_item_12,doc_ocs_396_2026,pages([3])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_12_1,'CLÁUSULA QUINTA – PREÇO – Parágrafo Segundo','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
clause_of(c396_2026_norm_12_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_12_1,doc_ocs_396_2026,paragraphs([12])).
contract_provenance_page(c396_2026_norm_12_1,doc_ocs_396_2026,pages([3])).
document_unit_parent(c396_2026_norm_12_1,c396_2026_item_12).
contract_legal_relation(c396_2026_norm_12_1,power,banco_nacional_de_desenvolvimento_economico_e_social_bndes,reduce_price_proportionally,if_partial_execution_and_acceptance,general).
contract_action_target(c396_2026_norm_12_1,reduce_price_proportionally,contract_price).
instance_of(lm_c396_2026_norm_12_1,power).
instance_of(lm_c396_2026_norm_12_1,sc_entitlement).
legal_moment_source(lm_c396_2026_norm_12_1,c396_2026_norm_12_1).
legal_moment_bearer(lm_c396_2026_norm_12_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c396_2026_norm_12_1,reduce_price_proportionally).
legal_moment_condition(lm_c396_2026_norm_12_1,if_partial_execution_and_acceptance).
legal_moment_part_of_agreement(lm_c396_2026_norm_12_1,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,13,'5.Parágrafo Terceiro','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
contract_source_location(doc_ocs_396_2026,13,[3]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_13,'CLÁUSULA QUINTA – PREÇO – Parágrafo Terceiro','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
clause_of(c396_2026_item_13,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_13,doc_ocs_396_2026,paragraphs([13])).
contract_provenance_page(c396_2026_item_13,doc_ocs_396_2026,pages([3])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_13_1,'CLÁUSULA QUINTA – PREÇO – Parágrafo Terceiro','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
clause_of(c396_2026_norm_13_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_13_1,doc_ocs_396_2026,paragraphs([13])).
contract_provenance_page(c396_2026_norm_13_1,doc_ocs_396_2026,pages([3])).
document_unit_parent(c396_2026_norm_13_1,c396_2026_item_13).
contract_legal_relation(c396_2026_norm_13_1,no_right_to_action,tecnetworking_servicos_e_solucoes_em_ti_ltda,demand_indemnity_for_unused_volume,if_total_object_not_requested,general).
contract_action_target(c396_2026_norm_13_1,demand_indemnity_for_unused_volume,contract_price).
instance_of(lm_c396_2026_norm_13_1,no_right_to_action).
instance_of(lm_c396_2026_norm_13_1,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_13_1,c396_2026_norm_13_1).
legal_moment_bearer(lm_c396_2026_norm_13_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_13_1,demand_indemnity_for_unused_volume).
legal_moment_condition(lm_c396_2026_norm_13_1,if_total_object_not_requested).
legal_moment_part_of_agreement(lm_c396_2026_norm_13_1,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,14,'5.Parágrafo Quarto','Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
contract_source_location(doc_ocs_396_2026,14,[3]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_14,'CLÁUSULA QUINTA – PREÇO – Parágrafo Quarto','Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
clause_of(c396_2026_item_14,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_14,doc_ocs_396_2026,paragraphs([14])).
contract_provenance_page(c396_2026_item_14,doc_ocs_396_2026,pages([3])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_14_1,'CLÁUSULA QUINTA – PREÇO – Parágrafo Quarto','Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
clause_of(c396_2026_norm_14_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_14_1,doc_ocs_396_2026,paragraphs([14])).
contract_provenance_page(c396_2026_norm_14_1,doc_ocs_396_2026,pages([3])).
document_unit_parent(c396_2026_norm_14_1,c396_2026_item_14).
contract_legal_relation(c396_2026_norm_14_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,bear_proposal_quantity_errors,if_proposal_quantities_insufficient,general).
contract_action_target(c396_2026_norm_14_1,bear_proposal_quantity_errors,contract_price).
instance_of(lm_c396_2026_norm_14_1,duty_to_act).
instance_of(lm_c396_2026_norm_14_1,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_14_1,c396_2026_norm_14_1).
legal_moment_bearer(lm_c396_2026_norm_14_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_14_1,bear_proposal_quantity_errors).
legal_moment_condition(lm_c396_2026_norm_14_1,if_proposal_quantities_insufficient).
legal_moment_part_of_agreement(lm_c396_2026_norm_14_1,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,15,'6.cap','CLÁUSULA SEXTA – PAGAMENTO O BNDES efetuará o pagamento referente ao objeto deste Contrato, mensalmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
contract_source_location(doc_ocs_396_2026,15,[3]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_15,'CLÁUSULA SEXTA – PAGAMENTO','CLÁUSULA SEXTA – PAGAMENTO O BNDES efetuará o pagamento referente ao objeto deste Contrato, mensalmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
clause_of(c396_2026_item_15,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_15,doc_ocs_396_2026,paragraphs([15])).
contract_provenance_page(c396_2026_item_15,doc_ocs_396_2026,pages([3])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_15_1,'CLÁUSULA SEXTA – PAGAMENTO','CLÁUSULA SEXTA – PAGAMENTO O BNDES efetuará o pagamento referente ao objeto deste Contrato, mensalmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
clause_of(c396_2026_norm_15_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_15_1,doc_ocs_396_2026,paragraphs([15])).
contract_provenance_page(c396_2026_norm_15_1,doc_ocs_396_2026,pages([3])).
document_unit_parent(c396_2026_norm_15_1,c396_2026_item_15).
contract_legal_relation(c396_2026_norm_15_1,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,pay_invoice,after_contract_manager_attestation,general).
contract_action_target(c396_2026_norm_15_1,pay_invoice,contract_payment).
instance_of(lm_c396_2026_norm_15_1,duty_to_act).
instance_of(lm_c396_2026_norm_15_1,sc_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_15_1,c396_2026_norm_15_1).
legal_moment_bearer(lm_c396_2026_norm_15_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c396_2026_norm_15_1,pay_invoice).
legal_moment_condition(lm_c396_2026_norm_15_1,after_contract_manager_attestation).
legal_moment_part_of_agreement(lm_c396_2026_norm_15_1,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,16,'6.Parágrafo Primeiro','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de tributos, se a legislação tributária incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
contract_source_location(doc_ocs_396_2026,16,[3]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_16,'CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Primeiro','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de tributos, se a legislação tributária incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
clause_of(c396_2026_item_16,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_16,doc_ocs_396_2026,paragraphs([16])).
contract_provenance_page(c396_2026_item_16,doc_ocs_396_2026,pages([3])).
contract_source_unit(doc_ocs_396_2026,17,'6.Parágrafo Segundo','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
contract_source_location(doc_ocs_396_2026,17,[3]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_17,'CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Segundo','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
clause_of(c396_2026_item_17,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_17,doc_ocs_396_2026,paragraphs([17])).
contract_provenance_page(c396_2026_item_17,doc_ocs_396_2026,pages([3])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_17_1,'CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Segundo','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
clause_of(c396_2026_norm_17_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_17_1,doc_ocs_396_2026,paragraphs([17])).
contract_provenance_page(c396_2026_norm_17_1,doc_ocs_396_2026,pages([3])).
document_unit_parent(c396_2026_norm_17_1,c396_2026_item_17).
contract_legal_relation(c396_2026_norm_17_1,power,banco_nacional_de_desenvolvimento_economico_e_social_bndes,reject_late_invoice_or_recover_tax_penalty,if_late_invoice,general).
contract_action_target(c396_2026_norm_17_1,reject_late_invoice_or_recover_tax_penalty,invoice).
instance_of(lm_c396_2026_norm_17_1,power).
instance_of(lm_c396_2026_norm_17_1,sc_entitlement).
legal_moment_source(lm_c396_2026_norm_17_1,c396_2026_norm_17_1).
legal_moment_bearer(lm_c396_2026_norm_17_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c396_2026_norm_17_1,reject_late_invoice_or_recover_tax_penalty).
legal_moment_condition(lm_c396_2026_norm_17_1,if_late_invoice).
legal_moment_part_of_agreement(lm_c396_2026_norm_17_1,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,18,'6.Parágrafo Terceiro','Parágrafo Terceiro O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior.').
contract_source_location(doc_ocs_396_2026,18,[3,4]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_18,'CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Terceiro','Parágrafo Terceiro O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior.').
clause_of(c396_2026_item_18,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_18,doc_ocs_396_2026,paragraphs([18])).
contract_provenance_page(c396_2026_item_18,doc_ocs_396_2026,pages([3,4])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_18_1,'CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Terceiro','Parágrafo Terceiro O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior.').
clause_of(c396_2026_norm_18_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_18_1,doc_ocs_396_2026,paragraphs([18])).
contract_provenance_page(c396_2026_norm_18_1,doc_ocs_396_2026,pages([3,4])).
document_unit_parent(c396_2026_norm_18_1,c396_2026_item_18).
contract_legal_relation(c396_2026_norm_18_1,duty_to_omit,tecnetworking_servicos_e_solucoes_em_ti_ltda,issue_invoice_before_service_delivery,none,general).
contract_action_target(c396_2026_norm_18_1,issue_invoice_before_service_delivery,invoice).
instance_of(lm_c396_2026_norm_18_1,duty_to_omit).
instance_of(lm_c396_2026_norm_18_1,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_18_1,c396_2026_norm_18_1).
legal_moment_bearer(lm_c396_2026_norm_18_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_18_1,issue_invoice_before_service_delivery).
legal_moment_condition(lm_c396_2026_norm_18_1,none).
legal_moment_part_of_agreement(lm_c396_2026_norm_18_1,contrato_ocs_396_2026).
legal_relation_instance(c396_2026_norm_18_1,duty_to_omit,tecnetworking_servicos_e_solucoes_em_ti_ltda,issue_invoice_before_service_delivery).
contract_source_unit(doc_ocs_396_2026,19,'6.Parágrafo Quarto','Parágrafo Quarto Para toda efetivação de pagamento, o Contratado deverá protocolar o documento fiscal ou equivalente em meio digital em sistema eletrônico próprio do BNDES, observadas as orientações vigentes do Contratante. Documentos em meio físico não serão aceitos, salvo previsão expressa no instrumento convocatório ou no contrato.').
contract_source_location(doc_ocs_396_2026,19,[4]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_19,'CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Quarto','Parágrafo Quarto Para toda efetivação de pagamento, o Contratado deverá protocolar o documento fiscal ou equivalente em meio digital em sistema eletrônico próprio do BNDES, observadas as orientações vigentes do Contratante. Documentos em meio físico não serão aceitos, salvo previsão expressa no instrumento convocatório ou no contrato.').
clause_of(c396_2026_item_19,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_19,doc_ocs_396_2026,paragraphs([19])).
contract_provenance_page(c396_2026_item_19,doc_ocs_396_2026,pages([4])).
contract_source_unit(doc_ocs_396_2026,20,'6.Parágrafo Quinto','Parágrafo Quinto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
contract_source_location(doc_ocs_396_2026,20,[4]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_20,'CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Quinto','Parágrafo Quinto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
clause_of(c396_2026_item_20,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_20,doc_ocs_396_2026,paragraphs([20])).
contract_provenance_page(c396_2026_item_20,doc_ocs_396_2026,pages([4])).
contract_source_unit(doc_ocs_396_2026,21,'6.Parágrafo Quinto.I.','I. número da Ordem de Compra/Serviço – OCS;').
contract_source_location(doc_ocs_396_2026,21,[4]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_21,'CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Quinto – I.','I. número da Ordem de Compra/Serviço – OCS;').
clause_of(c396_2026_item_21,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_21,doc_ocs_396_2026,paragraphs([21])).
contract_provenance_page(c396_2026_item_21,doc_ocs_396_2026,pages([4])).
contract_source_unit(doc_ocs_396_2026,22,'6.Parágrafo Quinto.II.','II. número SAP do Contrato;').
contract_source_location(doc_ocs_396_2026,22,[4]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_22,'CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Quinto – II.','II. número SAP do Contrato;').
clause_of(c396_2026_item_22,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_22,doc_ocs_396_2026,paragraphs([22])).
contract_provenance_page(c396_2026_item_22,doc_ocs_396_2026,pages([4])).
contract_source_unit(doc_ocs_396_2026,23,'6.Parágrafo Quinto.III.','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
contract_source_location(doc_ocs_396_2026,23,[4]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_23,'CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Quinto – III.','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
clause_of(c396_2026_item_23,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_23,doc_ocs_396_2026,paragraphs([23])).
contract_provenance_page(c396_2026_item_23,doc_ocs_396_2026,pages([4])).
contract_source_unit(doc_ocs_396_2026,24,'6.Parágrafo Quinto.IV.','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
contract_source_location(doc_ocs_396_2026,24,[4]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_24,'CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Quinto – IV.','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
clause_of(c396_2026_item_24,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_24,doc_ocs_396_2026,paragraphs([24])).
contract_provenance_page(c396_2026_item_24,doc_ocs_396_2026,pages([4])).
contract_source_unit(doc_ocs_396_2026,25,'6.Parágrafo Quinto.V.','V. descrição detalhada do objeto executado e dos respectivos valores;').
contract_source_location(doc_ocs_396_2026,25,[4]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_25,'CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Quinto – V.','V. descrição detalhada do objeto executado e dos respectivos valores;').
clause_of(c396_2026_item_25,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_25,doc_ocs_396_2026,paragraphs([25])).
contract_provenance_page(c396_2026_item_25,doc_ocs_396_2026,pages([4])).
contract_source_unit(doc_ocs_396_2026,26,'6.Parágrafo Quinto.VI.','VI. período de referência da execução do objeto;').
contract_source_location(doc_ocs_396_2026,26,[4]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_26,'CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Quinto – VI.','VI. período de referência da execução do objeto;').
clause_of(c396_2026_item_26,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_26,doc_ocs_396_2026,paragraphs([26])).
contract_provenance_page(c396_2026_item_26,doc_ocs_396_2026,pages([4])).
contract_source_unit(doc_ocs_396_2026,27,'6.Parágrafo Quinto.VII.','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
contract_source_location(doc_ocs_396_2026,27,[4]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_27,'CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Quinto – VII.','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
clause_of(c396_2026_item_27,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_27,doc_ocs_396_2026,paragraphs([27])).
contract_provenance_page(c396_2026_item_27,doc_ocs_396_2026,pages([4])).
contract_source_unit(doc_ocs_396_2026,28,'6.Parágrafo Quinto.VIII.','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
contract_source_location(doc_ocs_396_2026,28,[4]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_28,'CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Quinto – VIII.','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
clause_of(c396_2026_item_28,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_28,doc_ocs_396_2026,paragraphs([28])).
contract_provenance_page(c396_2026_item_28,doc_ocs_396_2026,pages([4])).
contract_source_unit(doc_ocs_396_2026,29,'6.Parágrafo Quinto.IX.','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
contract_source_location(doc_ocs_396_2026,29,[4]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_29,'CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Quinto – IX.','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
clause_of(c396_2026_item_29,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_29,doc_ocs_396_2026,paragraphs([29])).
contract_provenance_page(c396_2026_item_29,doc_ocs_396_2026,pages([4])).
contract_source_unit(doc_ocs_396_2026,30,'6.Parágrafo Quinto.X.','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
contract_source_location(doc_ocs_396_2026,30,[4]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_30,'CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Quinto – X.','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
clause_of(c396_2026_item_30,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_30,doc_ocs_396_2026,paragraphs([30])).
contract_provenance_page(c396_2026_item_30,doc_ocs_396_2026,pages([4])).
contract_source_unit(doc_ocs_396_2026,31,'6.Parágrafo Quinto.XI.','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
contract_source_location(doc_ocs_396_2026,31,[4]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_31,'CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Quinto – XI.','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
clause_of(c396_2026_item_31,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_31,doc_ocs_396_2026,paragraphs([31])).
contract_provenance_page(c396_2026_item_31,doc_ocs_396_2026,pages([4])).
contract_source_unit(doc_ocs_396_2026,32,'6.Parágrafo Quinto.XII.','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
contract_source_location(doc_ocs_396_2026,32,[4]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_32,'CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Quinto – XII.','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
clause_of(c396_2026_item_32,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_32,doc_ocs_396_2026,paragraphs([32])).
contract_provenance_page(c396_2026_item_32,doc_ocs_396_2026,pages([4])).
contract_source_unit(doc_ocs_396_2026,33,'6.Parágrafo Quinto.XIII.','XIII. código do serviço, nos termos da legislação vigente, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
contract_source_location(doc_ocs_396_2026,33,[4]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_33,'CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Quinto – XIII.','XIII. código do serviço, nos termos da legislação vigente, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
clause_of(c396_2026_item_33,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_33,doc_ocs_396_2026,paragraphs([33])).
contract_provenance_page(c396_2026_item_33,doc_ocs_396_2026,pages([4])).
contract_source_unit(doc_ocs_396_2026,34,'6.Parágrafo Quinto.XIV.','XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
contract_source_location(doc_ocs_396_2026,34,[4]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_34,'CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Quinto – XIV.','XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
clause_of(c396_2026_item_34,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_34,doc_ocs_396_2026,paragraphs([34])).
contract_provenance_page(c396_2026_item_34,doc_ocs_396_2026,pages([4])).
contract_source_unit(doc_ocs_396_2026,35,'6.Parágrafo Quinto.XV.','XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
contract_source_location(doc_ocs_396_2026,35,[4]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_35,'CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Quinto – XV.','XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
clause_of(c396_2026_item_35,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_35,doc_ocs_396_2026,paragraphs([35])).
contract_provenance_page(c396_2026_item_35,doc_ocs_396_2026,pages([4])).
contract_source_unit(doc_ocs_396_2026,36,'6.Parágrafo Sexto','Parágrafo Sexto Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
contract_source_location(doc_ocs_396_2026,36,[4,5]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_36,'CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Sexto','Parágrafo Sexto Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
clause_of(c396_2026_item_36,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_36,doc_ocs_396_2026,paragraphs([36])).
contract_provenance_page(c396_2026_item_36,doc_ocs_396_2026,pages([4,5])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_36_1,'CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Sexto','Parágrafo Sexto Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
clause_of(c396_2026_norm_36_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_36_1,doc_ocs_396_2026,paragraphs([36])).
contract_provenance_page(c396_2026_norm_36_1,doc_ocs_396_2026,pages([4,5])).
document_unit_parent(c396_2026_norm_36_1,c396_2026_item_36).
contract_legal_relation(c396_2026_norm_36_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,supply_tax_benefit_proof,if_tax_benefit_or_exemption,general).
contract_action_target(c396_2026_norm_36_1,supply_tax_benefit_proof,tax_documentation).
instance_of(lm_c396_2026_norm_36_1,duty_to_act).
instance_of(lm_c396_2026_norm_36_1,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_36_1,c396_2026_norm_36_1).
legal_moment_bearer(lm_c396_2026_norm_36_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_36_1,supply_tax_benefit_proof).
legal_moment_condition(lm_c396_2026_norm_36_1,if_tax_benefit_or_exemption).
legal_moment_part_of_agreement(lm_c396_2026_norm_36_1,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,37,'6.Parágrafo Sétimo','Parágrafo Sétimo O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação de onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
contract_source_location(doc_ocs_396_2026,37,[5]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_37,'CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Sétimo','Parágrafo Sétimo O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação de onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
clause_of(c396_2026_item_37,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_37,doc_ocs_396_2026,paragraphs([37])).
contract_provenance_page(c396_2026_item_37,doc_ocs_396_2026,pages([5])).
contract_source_unit(doc_ocs_396_2026,38,'6.Parágrafo Oitavo','Parágrafo Oitavo Ao documento fiscal ou equivalente legal deverão ser anexados:').
contract_source_location(doc_ocs_396_2026,38,[5]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_38,'CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Oitavo','Parágrafo Oitavo Ao documento fiscal ou equivalente legal deverão ser anexados:').
clause_of(c396_2026_item_38,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_38,doc_ocs_396_2026,paragraphs([38])).
contract_provenance_page(c396_2026_item_38,doc_ocs_396_2026,pages([5])).
contract_source_unit(doc_ocs_396_2026,39,'6.Parágrafo Oitavo.I.','I. declaração assinada por um representante legal de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
contract_source_location(doc_ocs_396_2026,39,[5]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_39,'CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Oitavo – I.','I. declaração assinada por um representante legal de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
clause_of(c396_2026_item_39,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_39,doc_ocs_396_2026,paragraphs([39])).
contract_provenance_page(c396_2026_item_39,doc_ocs_396_2026,pages([5])).
contract_source_unit(doc_ocs_396_2026,40,'6.Parágrafo Oitavo.II.','II. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
contract_source_location(doc_ocs_396_2026,40,[5]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_40,'CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Oitavo – II.','II. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
clause_of(c396_2026_item_40,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_40,doc_ocs_396_2026,paragraphs([40])).
contract_provenance_page(c396_2026_item_40,doc_ocs_396_2026,pages([5])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_40_1,'CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Oitavo – II.','II. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
clause_of(c396_2026_norm_40_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_40_1,doc_ocs_396_2026,paragraphs([40])).
contract_provenance_page(c396_2026_norm_40_1,doc_ocs_396_2026,pages([5])).
document_unit_parent(c396_2026_norm_40_1,c396_2026_item_40).
contract_legal_relation(c396_2026_norm_40_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,attach_tax_exemption_proof,if_applicable,general).
contract_action_target(c396_2026_norm_40_1,attach_tax_exemption_proof,invoice).
instance_of(lm_c396_2026_norm_40_1,duty_to_act).
instance_of(lm_c396_2026_norm_40_1,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_40_1,c396_2026_norm_40_1).
legal_moment_bearer(lm_c396_2026_norm_40_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_40_1,attach_tax_exemption_proof).
legal_moment_condition(lm_c396_2026_norm_40_1,if_applicable).
legal_moment_part_of_agreement(lm_c396_2026_norm_40_1,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,41,'6.Parágrafo Oitavo.III.','III. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado.').
contract_source_location(doc_ocs_396_2026,41,[5]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_41,'CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Oitavo – III.','III. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado.').
clause_of(c396_2026_item_41,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_41,doc_ocs_396_2026,paragraphs([41])).
contract_provenance_page(c396_2026_item_41,doc_ocs_396_2026,pages([5])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_41_1,'CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Oitavo – III.','III. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado.').
clause_of(c396_2026_norm_41_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_41_1,doc_ocs_396_2026,paragraphs([41])).
contract_provenance_page(c396_2026_norm_41_1,doc_ocs_396_2026,pages([5])).
document_unit_parent(c396_2026_norm_41_1,c396_2026_item_41).
contract_legal_relation(c396_2026_norm_41_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,attach_additional_requested_payment_documents,if_requested,general).
contract_action_target(c396_2026_norm_41_1,attach_additional_requested_payment_documents,invoice).
instance_of(lm_c396_2026_norm_41_1,duty_to_act).
instance_of(lm_c396_2026_norm_41_1,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_41_1,c396_2026_norm_41_1).
legal_moment_bearer(lm_c396_2026_norm_41_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_41_1,attach_additional_requested_payment_documents).
legal_moment_condition(lm_c396_2026_norm_41_1,if_requested).
legal_moment_part_of_agreement(lm_c396_2026_norm_41_1,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,42,'6.Parágrafo Nono','Parágrafo Nono Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
contract_source_location(doc_ocs_396_2026,42,[5]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_42,'CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Nono','Parágrafo Nono Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
clause_of(c396_2026_item_42,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_42,doc_ocs_396_2026,paragraphs([42])).
contract_provenance_page(c396_2026_item_42,doc_ocs_396_2026,pages([5])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_42_1,'CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Nono','Parágrafo Nono Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
clause_of(c396_2026_norm_42_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_42_1,doc_ocs_396_2026,paragraphs([42])).
contract_provenance_page(c396_2026_norm_42_1,doc_ocs_396_2026,pages([5])).
document_unit_parent(c396_2026_norm_42_1,c396_2026_item_42).
contract_legal_relation(c396_2026_norm_42_1,power,banco_nacional_de_desenvolvimento_economico_e_social_bndes,return_invoice_or_request_correction,if_divergence,general).
contract_action_target(c396_2026_norm_42_1,return_invoice_or_request_correction,invoice).
instance_of(lm_c396_2026_norm_42_1,power).
instance_of(lm_c396_2026_norm_42_1,sc_entitlement).
legal_moment_source(lm_c396_2026_norm_42_1,c396_2026_norm_42_1).
legal_moment_bearer(lm_c396_2026_norm_42_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c396_2026_norm_42_1,return_invoice_or_request_correction).
legal_moment_condition(lm_c396_2026_norm_42_1,if_divergence).
legal_moment_part_of_agreement(lm_c396_2026_norm_42_1,contrato_ocs_396_2026).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_42_2,'CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Nono','Parágrafo Nono Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
clause_of(c396_2026_norm_42_2,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_42_2,doc_ocs_396_2026,paragraphs([42])).
contract_provenance_page(c396_2026_norm_42_2,doc_ocs_396_2026,pages([5])).
document_unit_parent(c396_2026_norm_42_2,c396_2026_item_42).
contract_legal_relation(c396_2026_norm_42_2,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,correct_or_prove_disputed_invoice,if_divergence,general).
contract_action_target(c396_2026_norm_42_2,correct_or_prove_disputed_invoice,invoice).
instance_of(lm_c396_2026_norm_42_2,duty_to_act).
instance_of(lm_c396_2026_norm_42_2,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_42_2,c396_2026_norm_42_2).
legal_moment_bearer(lm_c396_2026_norm_42_2,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_42_2,correct_or_prove_disputed_invoice).
legal_moment_condition(lm_c396_2026_norm_42_2,if_divergence).
legal_moment_part_of_agreement(lm_c396_2026_norm_42_2,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,43,'6.Parágrafo Décimo','Parágrafo Décimo Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
contract_source_location(doc_ocs_396_2026,43,[5]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_43,'CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Décimo','Parágrafo Décimo Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
clause_of(c396_2026_item_43,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_43,doc_ocs_396_2026,paragraphs([43])).
contract_provenance_page(c396_2026_item_43,doc_ocs_396_2026,pages([5])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_43_1,'CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Décimo','Parágrafo Décimo Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
clause_of(c396_2026_norm_43_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_43_1,doc_ocs_396_2026,paragraphs([43])).
contract_provenance_page(c396_2026_norm_43_1,doc_ocs_396_2026,pages([5])).
document_unit_parent(c396_2026_norm_43_1,c396_2026_item_43).
contract_legal_relation(c396_2026_norm_43_1,permission_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,deduct_penalties_compensation_and_legal_obligations,if_amount_due,general).
contract_action_target(c396_2026_norm_43_1,deduct_penalties_compensation_and_legal_obligations,invoice).
instance_of(lm_c396_2026_norm_43_1,permission_to_act).
instance_of(lm_c396_2026_norm_43_1,sc_entitlement).
legal_moment_source(lm_c396_2026_norm_43_1,c396_2026_norm_43_1).
legal_moment_bearer(lm_c396_2026_norm_43_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c396_2026_norm_43_1,deduct_penalties_compensation_and_legal_obligations).
legal_moment_condition(lm_c396_2026_norm_43_1,if_amount_due).
legal_moment_part_of_agreement(lm_c396_2026_norm_43_1,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,44,'6.Parágrafo Décimo Primeiro','Parágrafo Décimo Primeiro Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
contract_source_location(doc_ocs_396_2026,44,[5]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_44,'CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Décimo Primeiro','Parágrafo Décimo Primeiro Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
clause_of(c396_2026_item_44,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_44,doc_ocs_396_2026,paragraphs([44])).
contract_provenance_page(c396_2026_item_44,doc_ocs_396_2026,pages([5])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_44_1,'CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Décimo Primeiro','Parágrafo Décimo Primeiro Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
clause_of(c396_2026_norm_44_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_44_1,doc_ocs_396_2026,paragraphs([44])).
contract_provenance_page(c396_2026_norm_44_1,doc_ocs_396_2026,pages([5])).
document_unit_parent(c396_2026_norm_44_1,c396_2026_item_44).
contract_legal_relation(c396_2026_norm_44_1,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,pay_default_interest,if_late_payment_not_due_to_provider,general).
contract_action_target(c396_2026_norm_44_1,pay_default_interest,invoice).
instance_of(lm_c396_2026_norm_44_1,duty_to_act).
instance_of(lm_c396_2026_norm_44_1,sc_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_44_1,c396_2026_norm_44_1).
legal_moment_bearer(lm_c396_2026_norm_44_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c396_2026_norm_44_1,pay_default_interest).
legal_moment_condition(lm_c396_2026_norm_44_1,if_late_payment_not_due_to_provider).
legal_moment_part_of_agreement(lm_c396_2026_norm_44_1,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,45,'6.Parágrafo Décimo Segundo','Parágrafo Décimo Segundo Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
contract_source_location(doc_ocs_396_2026,45,[5]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_45,'CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Décimo Segundo','Parágrafo Décimo Segundo Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
clause_of(c396_2026_item_45,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_45,doc_ocs_396_2026,paragraphs([45])).
contract_provenance_page(c396_2026_item_45,doc_ocs_396_2026,pages([5])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_45_1,'CLÁUSULA SEXTA – PAGAMENTO – Parágrafo Décimo Segundo','Parágrafo Décimo Segundo Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
clause_of(c396_2026_norm_45_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_45_1,doc_ocs_396_2026,paragraphs([45])).
contract_provenance_page(c396_2026_norm_45_1,doc_ocs_396_2026,pages([5])).
document_unit_parent(c396_2026_norm_45_1,c396_2026_item_45).
contract_legal_relation(c396_2026_norm_45_1,right_to_action,banco_nacional_de_desenvolvimento_economico_e_social_bndes,deduct_duplicate_or_excess_payments,if_overpayment,general).
contract_action_target(c396_2026_norm_45_1,deduct_duplicate_or_excess_payments,invoice).
instance_of(lm_c396_2026_norm_45_1,right_to_action).
instance_of(lm_c396_2026_norm_45_1,sc_entitlement).
legal_moment_source(lm_c396_2026_norm_45_1,c396_2026_norm_45_1).
legal_moment_bearer(lm_c396_2026_norm_45_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c396_2026_norm_45_1,deduct_duplicate_or_excess_payments).
legal_moment_condition(lm_c396_2026_norm_45_1,if_overpayment).
legal_moment_part_of_agreement(lm_c396_2026_norm_45_1,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,46,'7.cap','CLÁUSULA SÉTIMA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
contract_source_location(doc_ocs_396_2026,46,[6]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_46,'CLÁUSULA SÉTIMA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','CLÁUSULA SÉTIMA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
clause_of(c396_2026_item_46,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_46,doc_ocs_396_2026,paragraphs([46])).
contract_provenance_page(c396_2026_item_46,doc_ocs_396_2026,pages([6])).
contract_source_unit(doc_ocs_396_2026,47,'7.Parágrafo Primeiro','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 15/09/2026, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação (ICTI), divulgado pelo Instituto de Pesquisa Econômica Aplicada (IPEA), ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento.').
contract_source_location(doc_ocs_396_2026,47,[6]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_47,'CLÁUSULA SÉTIMA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Primeiro','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 15/09/2026, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação (ICTI), divulgado pelo Instituto de Pesquisa Econômica Aplicada (IPEA), ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento.').
clause_of(c396_2026_item_47,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_47,doc_ocs_396_2026,paragraphs([47])).
contract_provenance_page(c396_2026_item_47,doc_ocs_396_2026,pages([6])).
contract_source_unit(doc_ocs_396_2026,48,'7.Parágrafo Segundo','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
contract_source_location(doc_ocs_396_2026,48,[6]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_48,'CLÁUSULA SÉTIMA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Segundo','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
clause_of(c396_2026_item_48,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_48,doc_ocs_396_2026,paragraphs([48])).
contract_provenance_page(c396_2026_item_48,doc_ocs_396_2026,pages([6])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_48_1,'CLÁUSULA SÉTIMA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Segundo','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
clause_of(c396_2026_norm_48_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_48_1,doc_ocs_396_2026,paragraphs([48])).
contract_provenance_page(c396_2026_norm_48_1,doc_ocs_396_2026,pages([6])).
document_unit_parent(c396_2026_norm_48_1,c396_2026_item_48).
contract_legal_relation(c396_2026_norm_48_1,permission_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,initiate_extraordinary_price_review,if_extraordinary_event_not_allocated_to_provider,general).
contract_action_target(c396_2026_norm_48_1,initiate_extraordinary_price_review,contract_price).
instance_of(lm_c396_2026_norm_48_1,permission_to_act).
instance_of(lm_c396_2026_norm_48_1,hsp_entitlement).
legal_moment_source(lm_c396_2026_norm_48_1,c396_2026_norm_48_1).
legal_moment_bearer(lm_c396_2026_norm_48_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_48_1,initiate_extraordinary_price_review).
legal_moment_condition(lm_c396_2026_norm_48_1,if_extraordinary_event_not_allocated_to_provider).
legal_moment_part_of_agreement(lm_c396_2026_norm_48_1,contrato_ocs_396_2026).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_48_2,'CLÁUSULA SÉTIMA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Segundo','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
clause_of(c396_2026_norm_48_2,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_48_2,doc_ocs_396_2026,paragraphs([48])).
contract_provenance_page(c396_2026_norm_48_2,doc_ocs_396_2026,pages([6])).
document_unit_parent(c396_2026_norm_48_2,c396_2026_item_48).
contract_legal_relation(c396_2026_norm_48_2,permission_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,initiate_extraordinary_price_review,if_extraordinary_event_not_allocated_to_provider,general).
contract_action_target(c396_2026_norm_48_2,initiate_extraordinary_price_review,contract_price).
instance_of(lm_c396_2026_norm_48_2,permission_to_act).
instance_of(lm_c396_2026_norm_48_2,sc_entitlement).
legal_moment_source(lm_c396_2026_norm_48_2,c396_2026_norm_48_2).
legal_moment_bearer(lm_c396_2026_norm_48_2,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c396_2026_norm_48_2,initiate_extraordinary_price_review).
legal_moment_condition(lm_c396_2026_norm_48_2,if_extraordinary_event_not_allocated_to_provider).
legal_moment_part_of_agreement(lm_c396_2026_norm_48_2,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,49,'7.Parágrafo Segundo.I.','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
contract_source_location(doc_ocs_396_2026,49,[6]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_49,'CLÁUSULA SÉTIMA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Segundo – I.','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
clause_of(c396_2026_item_49,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_49,doc_ocs_396_2026,paragraphs([49])).
contract_provenance_page(c396_2026_item_49,doc_ocs_396_2026,pages([6])).
contract_source_unit(doc_ocs_396_2026,50,'7.Parágrafo Segundo.II.','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
contract_source_location(doc_ocs_396_2026,50,[6]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_50,'CLÁUSULA SÉTIMA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Segundo – II.','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
clause_of(c396_2026_item_50,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_50,doc_ocs_396_2026,paragraphs([50])).
contract_provenance_page(c396_2026_item_50,doc_ocs_396_2026,pages([6])).
contract_source_unit(doc_ocs_396_2026,51,'7.Parágrafo Segundo.III.','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
contract_source_location(doc_ocs_396_2026,51,[6]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_51,'CLÁUSULA SÉTIMA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Segundo – III.','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
clause_of(c396_2026_item_51,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_51,doc_ocs_396_2026,paragraphs([51])).
contract_provenance_page(c396_2026_item_51,doc_ocs_396_2026,pages([6])).
contract_source_unit(doc_ocs_396_2026,52,'7.Parágrafo Terceiro','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
contract_source_location(doc_ocs_396_2026,52,[6]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_52,'CLÁUSULA SÉTIMA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Terceiro','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
clause_of(c396_2026_item_52,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_52,doc_ocs_396_2026,paragraphs([52])).
contract_provenance_page(c396_2026_item_52,doc_ocs_396_2026,pages([6])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_52_1,'CLÁUSULA SÉTIMA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Terceiro','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
clause_of(c396_2026_norm_52_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_52_1,doc_ocs_396_2026,paragraphs([52])).
contract_provenance_page(c396_2026_norm_52_1,doc_ocs_396_2026,pages([6])).
document_unit_parent(c396_2026_norm_52_1,c396_2026_item_52).
contract_legal_relation(c396_2026_norm_52_1,permission_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,convene_price_reduction_negotiation,if_market_price_reduction,general).
contract_action_target(c396_2026_norm_52_1,convene_price_reduction_negotiation,contract_price).
instance_of(lm_c396_2026_norm_52_1,permission_to_act).
instance_of(lm_c396_2026_norm_52_1,sc_entitlement).
legal_moment_source(lm_c396_2026_norm_52_1,c396_2026_norm_52_1).
legal_moment_bearer(lm_c396_2026_norm_52_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c396_2026_norm_52_1,convene_price_reduction_negotiation).
legal_moment_condition(lm_c396_2026_norm_52_1,if_market_price_reduction).
legal_moment_part_of_agreement(lm_c396_2026_norm_52_1,contrato_ocs_396_2026).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_52_2,'CLÁUSULA SÉTIMA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Terceiro','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
clause_of(c396_2026_norm_52_2,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_52_2,doc_ocs_396_2026,paragraphs([52])).
contract_provenance_page(c396_2026_norm_52_2,doc_ocs_396_2026,pages([6])).
document_unit_parent(c396_2026_norm_52_2,c396_2026_item_52).
contract_legal_relation(c396_2026_norm_52_2,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,provide_price_negotiation_information,if_customer_requests,general).
contract_action_target(c396_2026_norm_52_2,provide_price_negotiation_information,contract_price).
instance_of(lm_c396_2026_norm_52_2,duty_to_act).
instance_of(lm_c396_2026_norm_52_2,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_52_2,c396_2026_norm_52_2).
legal_moment_bearer(lm_c396_2026_norm_52_2,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_52_2,provide_price_negotiation_information).
legal_moment_condition(lm_c396_2026_norm_52_2,if_customer_requests).
legal_moment_part_of_agreement(lm_c396_2026_norm_52_2,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,53,'7.Parágrafo Quarto','Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
contract_source_location(doc_ocs_396_2026,53,[6]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_53,'CLÁUSULA SÉTIMA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Quarto','Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
clause_of(c396_2026_item_53,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_53,doc_ocs_396_2026,paragraphs([53])).
contract_provenance_page(c396_2026_item_53,doc_ocs_396_2026,pages([6])).
contract_source_unit(doc_ocs_396_2026,54,'7.Parágrafo Quarto.I.','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
contract_source_location(doc_ocs_396_2026,54,[7]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_54,'CLÁUSULA SÉTIMA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Quarto – I.','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
clause_of(c396_2026_item_54,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_54,doc_ocs_396_2026,paragraphs([54])).
contract_provenance_page(c396_2026_item_54,doc_ocs_396_2026,pages([7])).
contract_source_unit(doc_ocs_396_2026,55,'7.Parágrafo Quarto.II.','II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
contract_source_location(doc_ocs_396_2026,55,[7]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_55,'CLÁUSULA SÉTIMA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Quarto – II.','II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
clause_of(c396_2026_item_55,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_55,doc_ocs_396_2026,paragraphs([55])).
contract_provenance_page(c396_2026_item_55,doc_ocs_396_2026,pages([7])).
contract_source_unit(doc_ocs_396_2026,56,'7.Parágrafo Quarto.III.','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
contract_source_location(doc_ocs_396_2026,56,[7]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_56,'CLÁUSULA SÉTIMA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Quarto – III.','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
clause_of(c396_2026_item_56,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_56,doc_ocs_396_2026,paragraphs([56])).
contract_provenance_page(c396_2026_item_56,doc_ocs_396_2026,pages([7])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_56_1,'CLÁUSULA SÉTIMA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Quarto – III.','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
clause_of(c396_2026_norm_56_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_56_1,doc_ocs_396_2026,paragraphs([56])).
contract_provenance_page(c396_2026_norm_56_1,doc_ocs_396_2026,pages([7])).
document_unit_parent(c396_2026_norm_56_1,c396_2026_item_56).
contract_legal_relation(c396_2026_norm_56_1,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,analyze_price_adjustment_request,within_sixty_days_after_request_and_proof,general).
contract_action_target(c396_2026_norm_56_1,analyze_price_adjustment_request,contract_price).
instance_of(lm_c396_2026_norm_56_1,duty_to_act).
instance_of(lm_c396_2026_norm_56_1,sc_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_56_1,c396_2026_norm_56_1).
legal_moment_bearer(lm_c396_2026_norm_56_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c396_2026_norm_56_1,analyze_price_adjustment_request).
legal_moment_condition(lm_c396_2026_norm_56_1,within_sixty_days_after_request_and_proof).
legal_moment_part_of_agreement(lm_c396_2026_norm_56_1,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,57,'7.Parágrafo Quarto.IV.','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se- á a renúncia a eventual direito ao reajuste e/ou à revisão.').
contract_source_location(doc_ocs_396_2026,57,[7]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_57,'CLÁUSULA SÉTIMA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Quarto – IV.','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se- á a renúncia a eventual direito ao reajuste e/ou à revisão.').
clause_of(c396_2026_item_57,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_57,doc_ocs_396_2026,paragraphs([57])).
contract_provenance_page(c396_2026_item_57,doc_ocs_396_2026,pages([7])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_57_1,'CLÁUSULA SÉTIMA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Quarto – IV.','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se- á a renúncia a eventual direito ao reajuste e/ou à revisão.').
clause_of(c396_2026_norm_57_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_57_1,doc_ocs_396_2026,paragraphs([57])).
contract_provenance_page(c396_2026_norm_57_1,doc_ocs_396_2026,pages([7])).
document_unit_parent(c396_2026_norm_57_1,c396_2026_item_57).
contract_legal_relation(c396_2026_norm_57_1,subjection,tecnetworking_servicos_e_solucoes_em_ti_ltda,lose_retroactive_adjustment_or_waive_review,if_missed_request_deadline,general).
contract_action_target(c396_2026_norm_57_1,lose_retroactive_adjustment_or_waive_review,contract_price).
instance_of(lm_c396_2026_norm_57_1,subjection).
instance_of(lm_c396_2026_norm_57_1,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_57_1,c396_2026_norm_57_1).
legal_moment_bearer(lm_c396_2026_norm_57_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_57_1,lose_retroactive_adjustment_or_waive_review).
legal_moment_condition(lm_c396_2026_norm_57_1,if_missed_request_deadline).
legal_moment_part_of_agreement(lm_c396_2026_norm_57_1,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,58,'7.Parágrafo Quinto','Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico-financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este:').
contract_source_location(doc_ocs_396_2026,58,[7]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_58,'CLÁUSULA SÉTIMA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Quinto','Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico-financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este:').
clause_of(c396_2026_item_58,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_58,doc_ocs_396_2026,paragraphs([58])).
contract_provenance_page(c396_2026_item_58,doc_ocs_396_2026,pages([7])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_58_1,'CLÁUSULA SÉTIMA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Quinto','Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico-financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este:').
clause_of(c396_2026_norm_58_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_58_1,doc_ocs_396_2026,paragraphs([58])).
contract_provenance_page(c396_2026_norm_58_1,doc_ocs_396_2026,pages([7])).
document_unit_parent(c396_2026_norm_58_1,c396_2026_item_58).
contract_legal_relation(c396_2026_norm_58_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,continue_price_review_after_extension,if_review_not_concluded_and_contract_extended,general).
contract_action_target(c396_2026_norm_58_1,continue_price_review_after_extension,contract_price).
instance_of(lm_c396_2026_norm_58_1,duty_to_act).
instance_of(lm_c396_2026_norm_58_1,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_58_1,c396_2026_norm_58_1).
legal_moment_bearer(lm_c396_2026_norm_58_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_58_1,continue_price_review_after_extension).
legal_moment_condition(lm_c396_2026_norm_58_1,if_review_not_concluded_and_contract_extended).
legal_moment_part_of_agreement(lm_c396_2026_norm_58_1,contrato_ocs_396_2026).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_58_2,'CLÁUSULA SÉTIMA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Quinto','Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico-financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este:').
clause_of(c396_2026_norm_58_2,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_58_2,doc_ocs_396_2026,paragraphs([58])).
contract_provenance_page(c396_2026_norm_58_2,doc_ocs_396_2026,pages([7])).
document_unit_parent(c396_2026_norm_58_2,c396_2026_item_58).
contract_legal_relation(c396_2026_norm_58_2,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,continue_price_review_after_extension,if_review_not_concluded_and_contract_extended,general).
contract_action_target(c396_2026_norm_58_2,continue_price_review_after_extension,contract_price).
instance_of(lm_c396_2026_norm_58_2,duty_to_act).
instance_of(lm_c396_2026_norm_58_2,sc_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_58_2,c396_2026_norm_58_2).
legal_moment_bearer(lm_c396_2026_norm_58_2,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c396_2026_norm_58_2,continue_price_review_after_extension).
legal_moment_condition(lm_c396_2026_norm_58_2,if_review_not_concluded_and_contract_extended).
legal_moment_part_of_agreement(lm_c396_2026_norm_58_2,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,59,'7.Parágrafo Quinto.I.','I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou').
contract_source_location(doc_ocs_396_2026,59,[7]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_59,'CLÁUSULA SÉTIMA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Quinto – I.','I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou').
clause_of(c396_2026_item_59,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_59,doc_ocs_396_2026,paragraphs([59])).
contract_provenance_page(c396_2026_item_59,doc_ocs_396_2026,pages([7])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_59_1,'CLÁUSULA SÉTIMA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Quinto – I.','I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou').
clause_of(c396_2026_norm_59_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_59_1,doc_ocs_396_2026,paragraphs([59])).
contract_provenance_page(c396_2026_norm_59_1,doc_ocs_396_2026,pages([7])).
document_unit_parent(c396_2026_norm_59_1,c396_2026_item_59).
contract_legal_relation(c396_2026_norm_59_1,permission_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,negotiate_price_after_review,if_extension_and_above_market,general).
contract_action_target(c396_2026_norm_59_1,negotiate_price_after_review,contract_price).
instance_of(lm_c396_2026_norm_59_1,permission_to_act).
instance_of(lm_c396_2026_norm_59_1,sc_entitlement).
legal_moment_source(lm_c396_2026_norm_59_1,c396_2026_norm_59_1).
legal_moment_bearer(lm_c396_2026_norm_59_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c396_2026_norm_59_1,negotiate_price_after_review).
legal_moment_condition(lm_c396_2026_norm_59_1,if_extension_and_above_market).
legal_moment_part_of_agreement(lm_c396_2026_norm_59_1,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,60,'7.Parágrafo Quinto.II.','II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior.').
contract_source_location(doc_ocs_396_2026,60,[7]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_60,'CLÁUSULA SÉTIMA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Quinto – II.','II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior.').
clause_of(c396_2026_item_60,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_60,doc_ocs_396_2026,paragraphs([60])).
contract_provenance_page(c396_2026_item_60,doc_ocs_396_2026,pages([7])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_60_1,'CLÁUSULA SÉTIMA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Quinto – II.','II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior.').
clause_of(c396_2026_norm_60_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_60_1,doc_ocs_396_2026,paragraphs([60])).
contract_provenance_page(c396_2026_norm_60_1,doc_ocs_396_2026,pages([7])).
document_unit_parent(c396_2026_norm_60_1,c396_2026_item_60).
contract_legal_relation(c396_2026_norm_60_1,power,banco_nacional_de_desenvolvimento_economico_e_social_bndes,terminate_after_failed_price_negotiation,if_failed_negotiation_with_notice,general).
contract_action_target(c396_2026_norm_60_1,terminate_after_failed_price_negotiation,contract).
instance_of(lm_c396_2026_norm_60_1,power).
instance_of(lm_c396_2026_norm_60_1,sc_entitlement).
legal_moment_source(lm_c396_2026_norm_60_1,c396_2026_norm_60_1).
legal_moment_bearer(lm_c396_2026_norm_60_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c396_2026_norm_60_1,terminate_after_failed_price_negotiation).
legal_moment_condition(lm_c396_2026_norm_60_1,if_failed_negotiation_with_notice).
legal_moment_part_of_agreement(lm_c396_2026_norm_60_1,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,61,'7.Parágrafo Sexto','Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo.').
contract_source_location(doc_ocs_396_2026,61,[7]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_61,'CLÁUSULA SÉTIMA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Sexto','Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo.').
clause_of(c396_2026_item_61,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_61,doc_ocs_396_2026,paragraphs([61])).
contract_provenance_page(c396_2026_item_61,doc_ocs_396_2026,pages([7])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_61_1,'CLÁUSULA SÉTIMA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Sexto','Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo.').
clause_of(c396_2026_norm_61_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_61_1,doc_ocs_396_2026,paragraphs([61])).
contract_provenance_page(c396_2026_norm_61_1,doc_ocs_396_2026,pages([7])).
document_unit_parent(c396_2026_norm_61_1,c396_2026_item_61).
contract_legal_relation(c396_2026_norm_61_1,right_to_action,tecnetworking_servicos_e_solucoes_em_ti_ltda,receive_adjusted_amounts_until_termination,if_termination_after_failed_negotiation,general).
contract_action_target(c396_2026_norm_61_1,receive_adjusted_amounts_until_termination,contract_price).
instance_of(lm_c396_2026_norm_61_1,right_to_action).
instance_of(lm_c396_2026_norm_61_1,hsp_entitlement).
legal_moment_source(lm_c396_2026_norm_61_1,c396_2026_norm_61_1).
legal_moment_bearer(lm_c396_2026_norm_61_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_61_1,receive_adjusted_amounts_until_termination).
legal_moment_condition(lm_c396_2026_norm_61_1,if_termination_after_failed_negotiation).
legal_moment_part_of_agreement(lm_c396_2026_norm_61_1,contrato_ocs_396_2026).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_61_2,'CLÁUSULA SÉTIMA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Sexto','Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo.').
clause_of(c396_2026_norm_61_2,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_61_2,doc_ocs_396_2026,paragraphs([61])).
contract_provenance_page(c396_2026_norm_61_2,doc_ocs_396_2026,pages([7])).
document_unit_parent(c396_2026_norm_61_2,c396_2026_item_61).
contract_legal_relation(c396_2026_norm_61_2,no_right_to_action,tecnetworking_servicos_e_solucoes_em_ti_ltda,claim_termination_indemnity,if_termination_after_failed_negotiation,general).
contract_action_target(c396_2026_norm_61_2,claim_termination_indemnity,contract_price).
instance_of(lm_c396_2026_norm_61_2,no_right_to_action).
instance_of(lm_c396_2026_norm_61_2,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_61_2,c396_2026_norm_61_2).
legal_moment_bearer(lm_c396_2026_norm_61_2,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_61_2,claim_termination_indemnity).
legal_moment_condition(lm_c396_2026_norm_61_2,if_termination_after_failed_negotiation).
legal_moment_part_of_agreement(lm_c396_2026_norm_61_2,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,62,'8.cap','CLÁUSULA OITAVA – MATRIZ DE RISCOS O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
contract_source_location(doc_ocs_396_2026,62,[7]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_62,'CLÁUSULA OITAVA – MATRIZ DE RISCOS','CLÁUSULA OITAVA – MATRIZ DE RISCOS O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
clause_of(c396_2026_item_62,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_62,doc_ocs_396_2026,paragraphs([62])).
contract_provenance_page(c396_2026_item_62,doc_ocs_396_2026,pages([7])).
contract_source_unit(doc_ocs_396_2026,63,'8.Parágrafo Primeiro','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
contract_source_location(doc_ocs_396_2026,63,[8]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_63,'CLÁUSULA OITAVA – MATRIZ DE RISCOS – Parágrafo Primeiro','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
clause_of(c396_2026_item_63,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_63,doc_ocs_396_2026,paragraphs([63])).
contract_provenance_page(c396_2026_item_63,doc_ocs_396_2026,pages([8])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_63_1,'CLÁUSULA OITAVA – MATRIZ DE RISCOS – Parágrafo Primeiro','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
clause_of(c396_2026_norm_63_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_63_1,doc_ocs_396_2026,paragraphs([63])).
contract_provenance_page(c396_2026_norm_63_1,doc_ocs_396_2026,pages([8])).
document_unit_parent(c396_2026_norm_63_1,c396_2026_item_63).
contract_legal_relation(c396_2026_norm_63_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,respect_price_adjustment_rules,none,general).
contract_action_target(c396_2026_norm_63_1,respect_price_adjustment_rules,contract_price).
instance_of(lm_c396_2026_norm_63_1,duty_to_act).
instance_of(lm_c396_2026_norm_63_1,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_63_1,c396_2026_norm_63_1).
legal_moment_bearer(lm_c396_2026_norm_63_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_63_1,respect_price_adjustment_rules).
legal_moment_condition(lm_c396_2026_norm_63_1,none).
legal_moment_part_of_agreement(lm_c396_2026_norm_63_1,contrato_ocs_396_2026).
legal_relation_instance(c396_2026_norm_63_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,respect_price_adjustment_rules).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_63_2,'CLÁUSULA OITAVA – MATRIZ DE RISCOS – Parágrafo Primeiro','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
clause_of(c396_2026_norm_63_2,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_63_2,doc_ocs_396_2026,paragraphs([63])).
contract_provenance_page(c396_2026_norm_63_2,doc_ocs_396_2026,pages([8])).
document_unit_parent(c396_2026_norm_63_2,c396_2026_item_63).
contract_legal_relation(c396_2026_norm_63_2,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,respect_price_adjustment_rules,none,general).
contract_action_target(c396_2026_norm_63_2,respect_price_adjustment_rules,contract_price).
instance_of(lm_c396_2026_norm_63_2,duty_to_act).
instance_of(lm_c396_2026_norm_63_2,sc_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_63_2,c396_2026_norm_63_2).
legal_moment_bearer(lm_c396_2026_norm_63_2,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c396_2026_norm_63_2,respect_price_adjustment_rules).
legal_moment_condition(lm_c396_2026_norm_63_2,none).
legal_moment_part_of_agreement(lm_c396_2026_norm_63_2,contrato_ocs_396_2026).
legal_relation_instance(c396_2026_norm_63_2,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,respect_price_adjustment_rules).
contract_source_unit(doc_ocs_396_2026,64,'8.Parágrafo Segundo','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
contract_source_location(doc_ocs_396_2026,64,[8]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_64,'CLÁUSULA OITAVA – MATRIZ DE RISCOS – Parágrafo Segundo','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
clause_of(c396_2026_item_64,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_64,doc_ocs_396_2026,paragraphs([64])).
contract_provenance_page(c396_2026_item_64,doc_ocs_396_2026,pages([8])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_64_1,'CLÁUSULA OITAVA – MATRIZ DE RISCOS – Parágrafo Segundo','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
clause_of(c396_2026_norm_64_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_64_1,doc_ocs_396_2026,paragraphs([64])).
contract_provenance_page(c396_2026_norm_64_1,doc_ocs_396_2026,pages([8])).
document_unit_parent(c396_2026_norm_64_1,c396_2026_item_64).
contract_legal_relation(c396_2026_norm_64_1,duty_to_omit,tecnetworking_servicos_e_solucoes_em_ti_ltda,formalize_addendum_for_provider_allocated_risk,if_supervening_provider_allocated_event,general).
contract_action_target(c396_2026_norm_64_1,formalize_addendum_for_provider_allocated_risk,contract).
instance_of(lm_c396_2026_norm_64_1,duty_to_omit).
instance_of(lm_c396_2026_norm_64_1,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_64_1,c396_2026_norm_64_1).
legal_moment_bearer(lm_c396_2026_norm_64_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_64_1,formalize_addendum_for_provider_allocated_risk).
legal_moment_condition(lm_c396_2026_norm_64_1,if_supervening_provider_allocated_event).
legal_moment_part_of_agreement(lm_c396_2026_norm_64_1,contrato_ocs_396_2026).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_64_2,'CLÁUSULA OITAVA – MATRIZ DE RISCOS – Parágrafo Segundo','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
clause_of(c396_2026_norm_64_2,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_64_2,doc_ocs_396_2026,paragraphs([64])).
contract_provenance_page(c396_2026_norm_64_2,doc_ocs_396_2026,pages([8])).
document_unit_parent(c396_2026_norm_64_2,c396_2026_item_64).
contract_legal_relation(c396_2026_norm_64_2,duty_to_omit,banco_nacional_de_desenvolvimento_economico_e_social_bndes,formalize_addendum_for_provider_allocated_risk,if_supervening_provider_allocated_event,general).
contract_action_target(c396_2026_norm_64_2,formalize_addendum_for_provider_allocated_risk,contract).
instance_of(lm_c396_2026_norm_64_2,duty_to_omit).
instance_of(lm_c396_2026_norm_64_2,sc_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_64_2,c396_2026_norm_64_2).
legal_moment_bearer(lm_c396_2026_norm_64_2,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c396_2026_norm_64_2,formalize_addendum_for_provider_allocated_risk).
legal_moment_condition(lm_c396_2026_norm_64_2,if_supervening_provider_allocated_event).
legal_moment_part_of_agreement(lm_c396_2026_norm_64_2,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,65,'9.cap','CLÁUSULA NONA – OBRIGAÇÕES DO CONTRATADO Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
contract_source_location(doc_ocs_396_2026,65,[8]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_65,'CLÁUSULA NONA – OBRIGAÇÕES DO CONTRATADO','CLÁUSULA NONA – OBRIGAÇÕES DO CONTRATADO Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
clause_of(c396_2026_item_65,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_65,doc_ocs_396_2026,paragraphs([65])).
contract_provenance_page(c396_2026_item_65,doc_ocs_396_2026,pages([8])).
contract_source_unit(doc_ocs_396_2026,66,'9.cap.I.','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
contract_source_location(doc_ocs_396_2026,66,[8]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_66,'CLÁUSULA NONA – OBRIGAÇÕES DO CONTRATADO – cap – I.','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of(c396_2026_item_66,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_66,doc_ocs_396_2026,paragraphs([66])).
contract_provenance_page(c396_2026_item_66,doc_ocs_396_2026,pages([8])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_66_1,'CLÁUSULA NONA – OBRIGAÇÕES DO CONTRATADO – cap – I.','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of(c396_2026_norm_66_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_66_1,doc_ocs_396_2026,paragraphs([66])).
contract_provenance_page(c396_2026_norm_66_1,doc_ocs_396_2026,pages([8])).
document_unit_parent(c396_2026_norm_66_1,c396_2026_item_66).
contract_legal_relation(c396_2026_norm_66_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,maintain_qualification_conditions,none,general).
contract_action_target(c396_2026_norm_66_1,maintain_qualification_conditions,qualification).
instance_of(lm_c396_2026_norm_66_1,duty_to_act).
instance_of(lm_c396_2026_norm_66_1,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_66_1,c396_2026_norm_66_1).
legal_moment_bearer(lm_c396_2026_norm_66_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_66_1,maintain_qualification_conditions).
legal_moment_condition(lm_c396_2026_norm_66_1,none).
legal_moment_part_of_agreement(lm_c396_2026_norm_66_1,contrato_ocs_396_2026).
legal_relation_instance(c396_2026_norm_66_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,maintain_qualification_conditions).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_66_2,'CLÁUSULA NONA – OBRIGAÇÕES DO CONTRATADO – cap – I.','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of(c396_2026_norm_66_2,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_66_2,doc_ocs_396_2026,paragraphs([66])).
contract_provenance_page(c396_2026_norm_66_2,doc_ocs_396_2026,pages([8])).
document_unit_parent(c396_2026_norm_66_2,c396_2026_item_66).
contract_legal_relation(c396_2026_norm_66_2,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,prove_qualification_conditions,if_customer_requests,general).
contract_action_target(c396_2026_norm_66_2,prove_qualification_conditions,qualification).
instance_of(lm_c396_2026_norm_66_2,duty_to_act).
instance_of(lm_c396_2026_norm_66_2,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_66_2,c396_2026_norm_66_2).
legal_moment_bearer(lm_c396_2026_norm_66_2,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_66_2,prove_qualification_conditions).
legal_moment_condition(lm_c396_2026_norm_66_2,if_customer_requests).
legal_moment_part_of_agreement(lm_c396_2026_norm_66_2,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,67,'9.cap.II.','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
contract_source_location(doc_ocs_396_2026,67,[8]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_67,'CLÁUSULA NONA – OBRIGAÇÕES DO CONTRATADO – cap – II.','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
clause_of(c396_2026_item_67,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_67,doc_ocs_396_2026,paragraphs([67])).
contract_provenance_page(c396_2026_item_67,doc_ocs_396_2026,pages([8])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_67_1,'CLÁUSULA NONA – OBRIGAÇÕES DO CONTRATADO – cap – II.','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
clause_of(c396_2026_norm_67_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_67_1,doc_ocs_396_2026,paragraphs([67])).
contract_provenance_page(c396_2026_norm_67_1,doc_ocs_396_2026,pages([8])).
document_unit_parent(c396_2026_norm_67_1,c396_2026_item_67).
contract_legal_relation(c396_2026_norm_67_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,notify_disqualification_or_sanction,if_disqualification_or_sanction,general).
contract_action_target(c396_2026_norm_67_1,notify_disqualification_or_sanction,qualification).
instance_of(lm_c396_2026_norm_67_1,duty_to_act).
instance_of(lm_c396_2026_norm_67_1,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_67_1,c396_2026_norm_67_1).
legal_moment_bearer(lm_c396_2026_norm_67_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_67_1,notify_disqualification_or_sanction).
legal_moment_condition(lm_c396_2026_norm_67_1,if_disqualification_or_sanction).
legal_moment_part_of_agreement(lm_c396_2026_norm_67_1,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,68,'9.cap.III.','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
contract_source_location(doc_ocs_396_2026,68,[8]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_68,'CLÁUSULA NONA – OBRIGAÇÕES DO CONTRATADO – cap – III.','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
clause_of(c396_2026_item_68,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_68,doc_ocs_396_2026,paragraphs([68])).
contract_provenance_page(c396_2026_item_68,doc_ocs_396_2026,pages([8])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_68_1,'CLÁUSULA NONA – OBRIGAÇÕES DO CONTRATADO – cap – III.','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
clause_of(c396_2026_norm_68_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_68_1,doc_ocs_396_2026,paragraphs([68])).
contract_provenance_page(c396_2026_norm_68_1,doc_ocs_396_2026,pages([8])).
document_unit_parent(c396_2026_norm_68_1,c396_2026_item_68).
contract_legal_relation(c396_2026_norm_68_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,repair_or_replace_defective_object,if_defect,general).
contract_action_target(c396_2026_norm_68_1,repair_or_replace_defective_object,contracted_services).
instance_of(lm_c396_2026_norm_68_1,duty_to_act).
instance_of(lm_c396_2026_norm_68_1,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_68_1,c396_2026_norm_68_1).
legal_moment_bearer(lm_c396_2026_norm_68_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_68_1,repair_or_replace_defective_object).
legal_moment_condition(lm_c396_2026_norm_68_1,if_defect).
legal_moment_part_of_agreement(lm_c396_2026_norm_68_1,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,69,'9.cap.IV.','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
contract_source_location(doc_ocs_396_2026,69,[8]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_69,'CLÁUSULA NONA – OBRIGAÇÕES DO CONTRATADO – cap – IV.','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
clause_of(c396_2026_item_69,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_69,doc_ocs_396_2026,paragraphs([69])).
contract_provenance_page(c396_2026_item_69,doc_ocs_396_2026,pages([8])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_69_1,'CLÁUSULA NONA – OBRIGAÇÕES DO CONTRATADO – cap – IV.','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
clause_of(c396_2026_norm_69_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_69_1,doc_ocs_396_2026,paragraphs([69])).
contract_provenance_page(c396_2026_norm_69_1,doc_ocs_396_2026,pages([8])).
document_unit_parent(c396_2026_norm_69_1,c396_2026_item_69).
contract_legal_relation(c396_2026_norm_69_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,repair_damages,if_damage_caused,general).
contract_action_target(c396_2026_norm_69_1,repair_damages,customer_or_third_party).
instance_of(lm_c396_2026_norm_69_1,duty_to_act).
instance_of(lm_c396_2026_norm_69_1,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_69_1,c396_2026_norm_69_1).
legal_moment_bearer(lm_c396_2026_norm_69_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_69_1,repair_damages).
legal_moment_condition(lm_c396_2026_norm_69_1,if_damage_caused).
legal_moment_part_of_agreement(lm_c396_2026_norm_69_1,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,70,'9.cap.V.','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
contract_source_location(doc_ocs_396_2026,70,[8]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_70,'CLÁUSULA NONA – OBRIGAÇÕES DO CONTRATADO – cap – V.','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
clause_of(c396_2026_item_70,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_70,doc_ocs_396_2026,paragraphs([70])).
contract_provenance_page(c396_2026_item_70,doc_ocs_396_2026,pages([8])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_70_1,'CLÁUSULA NONA – OBRIGAÇÕES DO CONTRATADO – cap – V.','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
clause_of(c396_2026_norm_70_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_70_1,doc_ocs_396_2026,paragraphs([70])).
contract_provenance_page(c396_2026_norm_70_1,doc_ocs_396_2026,pages([8])).
document_unit_parent(c396_2026_norm_70_1,c396_2026_item_70).
contract_legal_relation(c396_2026_norm_70_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,pay_taxes_and_charges,none,general).
contract_action_target(c396_2026_norm_70_1,pay_taxes_and_charges,contracted_services).
instance_of(lm_c396_2026_norm_70_1,duty_to_act).
instance_of(lm_c396_2026_norm_70_1,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_70_1,c396_2026_norm_70_1).
legal_moment_bearer(lm_c396_2026_norm_70_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_70_1,pay_taxes_and_charges).
legal_moment_condition(lm_c396_2026_norm_70_1,none).
legal_moment_part_of_agreement(lm_c396_2026_norm_70_1,contrato_ocs_396_2026).
legal_relation_instance(c396_2026_norm_70_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,pay_taxes_and_charges).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_70_2,'CLÁUSULA NONA – OBRIGAÇÕES DO CONTRATADO – cap – V.','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
clause_of(c396_2026_norm_70_2,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_70_2,doc_ocs_396_2026,paragraphs([70])).
contract_provenance_page(c396_2026_norm_70_2,doc_ocs_396_2026,pages([8])).
document_unit_parent(c396_2026_norm_70_2,c396_2026_item_70).
contract_legal_relation(c396_2026_norm_70_2,right_to_action,banco_nacional_de_desenvolvimento_economico_e_social_bndes,request_proof_of_tax_regularization,none,general).
contract_action_target(c396_2026_norm_70_2,request_proof_of_tax_regularization,tax_documentation).
instance_of(lm_c396_2026_norm_70_2,right_to_action).
instance_of(lm_c396_2026_norm_70_2,sc_entitlement).
legal_moment_source(lm_c396_2026_norm_70_2,c396_2026_norm_70_2).
legal_moment_bearer(lm_c396_2026_norm_70_2,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c396_2026_norm_70_2,request_proof_of_tax_regularization).
legal_moment_condition(lm_c396_2026_norm_70_2,none).
legal_moment_part_of_agreement(lm_c396_2026_norm_70_2,contrato_ocs_396_2026).
legal_relation_instance(c396_2026_norm_70_2,right_to_action,banco_nacional_de_desenvolvimento_economico_e_social_bndes,request_proof_of_tax_regularization).
contract_source_unit(doc_ocs_396_2026,71,'9.cap.VI.','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
contract_source_location(doc_ocs_396_2026,71,[8]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_71,'CLÁUSULA NONA – OBRIGAÇÕES DO CONTRATADO – cap – VI.','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
clause_of(c396_2026_item_71,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_71,doc_ocs_396_2026,paragraphs([71])).
contract_provenance_page(c396_2026_item_71,doc_ocs_396_2026,pages([8])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_71_1,'CLÁUSULA NONA – OBRIGAÇÕES DO CONTRATADO – cap – VI.','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
clause_of(c396_2026_norm_71_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_71_1,doc_ocs_396_2026,paragraphs([71])).
contract_provenance_page(c396_2026_norm_71_1,doc_ocs_396_2026,pages([8])).
document_unit_parent(c396_2026_norm_71_1,c396_2026_item_71).
contract_legal_relation(c396_2026_norm_71_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,bear_costs_of_noncompliant_invoice,if_noncompliant_invoice,general).
contract_action_target(c396_2026_norm_71_1,bear_costs_of_noncompliant_invoice,invoice).
instance_of(lm_c396_2026_norm_71_1,duty_to_act).
instance_of(lm_c396_2026_norm_71_1,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_71_1,c396_2026_norm_71_1).
legal_moment_bearer(lm_c396_2026_norm_71_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_71_1,bear_costs_of_noncompliant_invoice).
legal_moment_condition(lm_c396_2026_norm_71_1,if_noncompliant_invoice).
legal_moment_part_of_agreement(lm_c396_2026_norm_71_1,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,72,'9.cap.VII.','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante:').
contract_source_location(doc_ocs_396_2026,72,[8]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_72,'CLÁUSULA NONA – OBRIGAÇÕES DO CONTRATADO – cap – VII.','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante:').
clause_of(c396_2026_item_72,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_72,doc_ocs_396_2026,paragraphs([72])).
contract_provenance_page(c396_2026_item_72,doc_ocs_396_2026,pages([8])).
contract_source_unit(doc_ocs_396_2026,73,'9.cap.8','a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou').
contract_source_location(doc_ocs_396_2026,73,[8]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_73,'CLÁUSULA NONA – OBRIGAÇÕES DO CONTRATADO – cap – a)','a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou').
clause_of(c396_2026_item_73,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_73,doc_ocs_396_2026,paragraphs([73])).
contract_provenance_page(c396_2026_item_73,doc_ocs_396_2026,pages([8])).
contract_source_unit(doc_ocs_396_2026,74,'9.cap.9','b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
contract_source_location(doc_ocs_396_2026,74,[8]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_74,'CLÁUSULA NONA – OBRIGAÇÕES DO CONTRATADO – cap – b)','b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
clause_of(c396_2026_item_74,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_74,doc_ocs_396_2026,paragraphs([74])).
contract_provenance_page(c396_2026_item_74,doc_ocs_396_2026,pages([8])).
contract_source_unit(doc_ocs_396_2026,75,'9.cap.VIII.','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
contract_source_location(doc_ocs_396_2026,75,[8]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_75,'CLÁUSULA NONA – OBRIGAÇÕES DO CONTRATADO – cap – VIII.','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
clause_of(c396_2026_item_75,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_75,doc_ocs_396_2026,paragraphs([75])).
contract_provenance_page(c396_2026_item_75,doc_ocs_396_2026,pages([8])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_75_1,'CLÁUSULA NONA – OBRIGAÇÕES DO CONTRATADO – cap – VIII.','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
clause_of(c396_2026_norm_75_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_75_1,doc_ocs_396_2026,paragraphs([75])).
contract_provenance_page(c396_2026_norm_75_1,doc_ocs_396_2026,pages([8])).
document_unit_parent(c396_2026_norm_75_1,c396_2026_item_75).
contract_legal_relation(c396_2026_norm_75_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,allow_inspection_and_monitoring,none,general).
contract_action_target(c396_2026_norm_75_1,allow_inspection_and_monitoring,contract_execution).
instance_of(lm_c396_2026_norm_75_1,duty_to_act).
instance_of(lm_c396_2026_norm_75_1,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_75_1,c396_2026_norm_75_1).
legal_moment_bearer(lm_c396_2026_norm_75_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_75_1,allow_inspection_and_monitoring).
legal_moment_condition(lm_c396_2026_norm_75_1,none).
legal_moment_part_of_agreement(lm_c396_2026_norm_75_1,contrato_ocs_396_2026).
legal_relation_instance(c396_2026_norm_75_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,allow_inspection_and_monitoring).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_75_2,'CLÁUSULA NONA – OBRIGAÇÕES DO CONTRATADO – cap – VIII.','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
clause_of(c396_2026_norm_75_2,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_75_2,doc_ocs_396_2026,paragraphs([75])).
contract_provenance_page(c396_2026_norm_75_2,doc_ocs_396_2026,pages([8])).
document_unit_parent(c396_2026_norm_75_2,c396_2026_item_75).
contract_legal_relation(c396_2026_norm_75_2,right_to_action,banco_nacional_de_desenvolvimento_economico_e_social_bndes,inspect_and_monitor_contract_execution,none,general).
contract_action_target(c396_2026_norm_75_2,inspect_and_monitor_contract_execution,contract_execution).
instance_of(lm_c396_2026_norm_75_2,right_to_action).
instance_of(lm_c396_2026_norm_75_2,sc_entitlement).
legal_moment_source(lm_c396_2026_norm_75_2,c396_2026_norm_75_2).
legal_moment_bearer(lm_c396_2026_norm_75_2,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c396_2026_norm_75_2,inspect_and_monitor_contract_execution).
legal_moment_condition(lm_c396_2026_norm_75_2,none).
legal_moment_part_of_agreement(lm_c396_2026_norm_75_2,contrato_ocs_396_2026).
legal_relation_instance(c396_2026_norm_75_2,right_to_action,banco_nacional_de_desenvolvimento_economico_e_social_bndes,inspect_and_monitor_contract_execution).
contract_source_unit(doc_ocs_396_2026,76,'9.cap.IX.','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
contract_source_location(doc_ocs_396_2026,76,[8]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_76,'CLÁUSULA NONA – OBRIGAÇÕES DO CONTRATADO – cap – IX.','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
clause_of(c396_2026_item_76,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_76,doc_ocs_396_2026,paragraphs([76])).
contract_provenance_page(c396_2026_item_76,doc_ocs_396_2026,pages([8])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_76_1,'CLÁUSULA NONA – OBRIGAÇÕES DO CONTRATADO – cap – IX.','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
clause_of(c396_2026_norm_76_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_76_1,doc_ocs_396_2026,paragraphs([76])).
contract_provenance_page(c396_2026_norm_76_1,doc_ocs_396_2026,pages([8])).
document_unit_parent(c396_2026_norm_76_1,c396_2026_item_76).
contract_legal_relation(c396_2026_norm_76_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,comply_with_customer_instructions,none,general).
contract_action_target(c396_2026_norm_76_1,comply_with_customer_instructions,contract_execution).
instance_of(lm_c396_2026_norm_76_1,duty_to_act).
instance_of(lm_c396_2026_norm_76_1,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_76_1,c396_2026_norm_76_1).
legal_moment_bearer(lm_c396_2026_norm_76_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_76_1,comply_with_customer_instructions).
legal_moment_condition(lm_c396_2026_norm_76_1,none).
legal_moment_part_of_agreement(lm_c396_2026_norm_76_1,contrato_ocs_396_2026).
legal_relation_instance(c396_2026_norm_76_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,comply_with_customer_instructions).
contract_source_unit(doc_ocs_396_2026,77,'9.cap.X.','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
contract_source_location(doc_ocs_396_2026,77,[9]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_77,'CLÁUSULA NONA – OBRIGAÇÕES DO CONTRATADO – cap – X.','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
clause_of(c396_2026_item_77,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_77,doc_ocs_396_2026,paragraphs([77])).
contract_provenance_page(c396_2026_item_77,doc_ocs_396_2026,pages([9])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_77_1,'CLÁUSULA NONA – OBRIGAÇÕES DO CONTRATADO – cap – X.','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
clause_of(c396_2026_norm_77_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_77_1,doc_ocs_396_2026,paragraphs([77])).
contract_provenance_page(c396_2026_norm_77_1,doc_ocs_396_2026,pages([9])).
document_unit_parent(c396_2026_norm_77_1,c396_2026_item_77).
contract_legal_relation(c396_2026_norm_77_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,designate_contract_representative,none,general).
contract_action_target(c396_2026_norm_77_1,designate_contract_representative,contract_management).
instance_of(lm_c396_2026_norm_77_1,duty_to_act).
instance_of(lm_c396_2026_norm_77_1,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_77_1,c396_2026_norm_77_1).
legal_moment_bearer(lm_c396_2026_norm_77_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_77_1,designate_contract_representative).
legal_moment_condition(lm_c396_2026_norm_77_1,none).
legal_moment_part_of_agreement(lm_c396_2026_norm_77_1,contrato_ocs_396_2026).
legal_relation_instance(c396_2026_norm_77_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,designate_contract_representative).
contract_source_unit(doc_ocs_396_2026,78,'9.cap.XI.','XI. fornecer informações para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climático, relacionados ao objeto do contrato.').
contract_source_location(doc_ocs_396_2026,78,[9]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_78,'CLÁUSULA NONA – OBRIGAÇÕES DO CONTRATADO – cap – XI.','XI. fornecer informações para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climático, relacionados ao objeto do contrato.').
clause_of(c396_2026_item_78,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_78,doc_ocs_396_2026,paragraphs([78])).
contract_provenance_page(c396_2026_item_78,doc_ocs_396_2026,pages([9])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_78_1,'CLÁUSULA NONA – OBRIGAÇÕES DO CONTRATADO – cap – XI.','XI. fornecer informações para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climático, relacionados ao objeto do contrato.').
clause_of(c396_2026_norm_78_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_78_1,doc_ocs_396_2026,paragraphs([78])).
contract_provenance_page(c396_2026_norm_78_1,doc_ocs_396_2026,pages([9])).
document_unit_parent(c396_2026_norm_78_1,c396_2026_item_78).
contract_legal_relation(c396_2026_norm_78_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,supply_social_environmental_climate_risk_information,none,general).
contract_action_target(c396_2026_norm_78_1,supply_social_environmental_climate_risk_information,contracted_services).
instance_of(lm_c396_2026_norm_78_1,duty_to_act).
instance_of(lm_c396_2026_norm_78_1,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_78_1,c396_2026_norm_78_1).
legal_moment_bearer(lm_c396_2026_norm_78_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_78_1,supply_social_environmental_climate_risk_information).
legal_moment_condition(lm_c396_2026_norm_78_1,none).
legal_moment_part_of_agreement(lm_c396_2026_norm_78_1,contrato_ocs_396_2026).
legal_relation_instance(c396_2026_norm_78_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,supply_social_environmental_climate_risk_information).
contract_source_unit(doc_ocs_396_2026,79,'9.cap.XII.','XII. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada;').
contract_source_location(doc_ocs_396_2026,79,[9]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_79,'CLÁUSULA NONA – OBRIGAÇÕES DO CONTRATADO – cap – XII.','XII. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada;').
clause_of(c396_2026_item_79,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_79,doc_ocs_396_2026,paragraphs([79])).
contract_provenance_page(c396_2026_item_79,doc_ocs_396_2026,pages([9])).
contract_source_unit(doc_ocs_396_2026,80,'9.cap.15','a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
contract_source_location(doc_ocs_396_2026,80,[9]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_80,'CLÁUSULA NONA – OBRIGAÇÕES DO CONTRATADO – cap – a)','a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
clause_of(c396_2026_item_80,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_80,doc_ocs_396_2026,paragraphs([80])).
contract_provenance_page(c396_2026_item_80,doc_ocs_396_2026,pages([9])).
contract_source_unit(doc_ocs_396_2026,81,'9.cap.XIII.','XIII. atender às solicitações do BNDES relativas à transição contratual entre o CONTRATADO e o seu sucessor na execução dos serviços, prestando todo o suporte, a fim de que o objeto contratado não seja interrompido').
contract_source_location(doc_ocs_396_2026,81,[9]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_81,'CLÁUSULA NONA – OBRIGAÇÕES DO CONTRATADO – cap – XIII.','XIII. atender às solicitações do BNDES relativas à transição contratual entre o CONTRATADO e o seu sucessor na execução dos serviços, prestando todo o suporte, a fim de que o objeto contratado não seja interrompido').
clause_of(c396_2026_item_81,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_81,doc_ocs_396_2026,paragraphs([81])).
contract_provenance_page(c396_2026_item_81,doc_ocs_396_2026,pages([9])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_81_1,'CLÁUSULA NONA – OBRIGAÇÕES DO CONTRATADO – cap – XIII.','XIII. atender às solicitações do BNDES relativas à transição contratual entre o CONTRATADO e o seu sucessor na execução dos serviços, prestando todo o suporte, a fim de que o objeto contratado não seja interrompido').
clause_of(c396_2026_norm_81_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_81_1,doc_ocs_396_2026,paragraphs([81])).
contract_provenance_page(c396_2026_norm_81_1,doc_ocs_396_2026,pages([9])).
document_unit_parent(c396_2026_norm_81_1,c396_2026_item_81).
contract_legal_relation(c396_2026_norm_81_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,support_service_transition,if_customer_requests_transition,general).
contract_action_target(c396_2026_norm_81_1,support_service_transition,contracted_services).
instance_of(lm_c396_2026_norm_81_1,duty_to_act).
instance_of(lm_c396_2026_norm_81_1,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_81_1,c396_2026_norm_81_1).
legal_moment_bearer(lm_c396_2026_norm_81_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_81_1,support_service_transition).
legal_moment_condition(lm_c396_2026_norm_81_1,if_customer_requests_transition).
legal_moment_part_of_agreement(lm_c396_2026_norm_81_1,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,82,'9.cap.XIV.','XIV. garantir que o objeto do Contrato não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo o CONTRATADO ser instado a intervir no processo;').
contract_source_location(doc_ocs_396_2026,82,[9]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_82,'CLÁUSULA NONA – OBRIGAÇÕES DO CONTRATADO – cap – XIV.','XIV. garantir que o objeto do Contrato não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo o CONTRATADO ser instado a intervir no processo;').
clause_of(c396_2026_item_82,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_82,doc_ocs_396_2026,paragraphs([82])).
contract_provenance_page(c396_2026_item_82,doc_ocs_396_2026,pages([9])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_82_1,'CLÁUSULA NONA – OBRIGAÇÕES DO CONTRATADO – cap – XIV.','XIV. garantir que o objeto do Contrato não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo o CONTRATADO ser instado a intervir no processo;').
clause_of(c396_2026_norm_82_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_82_1,doc_ocs_396_2026,paragraphs([82])).
contract_provenance_page(c396_2026_norm_82_1,doc_ocs_396_2026,pages([9])).
document_unit_parent(c396_2026_norm_82_1,c396_2026_item_82).
contract_legal_relation(c396_2026_norm_82_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,ensure_no_intellectual_property_infringement,none,general).
contract_action_target(c396_2026_norm_82_1,ensure_no_intellectual_property_infringement,contracted_services).
instance_of(lm_c396_2026_norm_82_1,duty_to_act).
instance_of(lm_c396_2026_norm_82_1,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_82_1,c396_2026_norm_82_1).
legal_moment_bearer(lm_c396_2026_norm_82_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_82_1,ensure_no_intellectual_property_infringement).
legal_moment_condition(lm_c396_2026_norm_82_1,none).
legal_moment_part_of_agreement(lm_c396_2026_norm_82_1,contrato_ocs_396_2026).
legal_relation_instance(c396_2026_norm_82_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,ensure_no_intellectual_property_infringement).
contract_source_unit(doc_ocs_396_2026,83,'9.cap.XV.','XV. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES;').
contract_source_location(doc_ocs_396_2026,83,[9]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_83,'CLÁUSULA NONA – OBRIGAÇÕES DO CONTRATADO – cap – XV.','XV. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES;').
clause_of(c396_2026_item_83,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_83,doc_ocs_396_2026,paragraphs([83])).
contract_provenance_page(c396_2026_item_83,doc_ocs_396_2026,pages([9])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_83_1,'CLÁUSULA NONA – OBRIGAÇÕES DO CONTRATADO – cap – XV.','XV. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES;').
clause_of(c396_2026_norm_83_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_83_1,doc_ocs_396_2026,paragraphs([83])).
contract_provenance_page(c396_2026_norm_83_1,doc_ocs_396_2026,pages([9])).
document_unit_parent(c396_2026_norm_83_1,c396_2026_item_83).
contract_legal_relation(c396_2026_norm_83_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,ensure_staff_complies_with_facility_security_identification_and_access_rules,if_staff_allocated,general).
contract_action_target(c396_2026_norm_83_1,ensure_staff_complies_with_facility_security_identification_and_access_rules,customer_facilities).
instance_of(lm_c396_2026_norm_83_1,duty_to_act).
instance_of(lm_c396_2026_norm_83_1,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_83_1,c396_2026_norm_83_1).
legal_moment_bearer(lm_c396_2026_norm_83_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_83_1,ensure_staff_complies_with_facility_security_identification_and_access_rules).
legal_moment_condition(lm_c396_2026_norm_83_1,if_staff_allocated).
legal_moment_part_of_agreement(lm_c396_2026_norm_83_1,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,84,'9.cap.XVI.','XVI. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato.').
contract_source_location(doc_ocs_396_2026,84,[9]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_84,'CLÁUSULA NONA – OBRIGAÇÕES DO CONTRATADO – cap – XVI.','XVI. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato.').
clause_of(c396_2026_item_84,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_84,doc_ocs_396_2026,paragraphs([84])).
contract_provenance_page(c396_2026_item_84,doc_ocs_396_2026,pages([9])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_84_1,'CLÁUSULA NONA – OBRIGAÇÕES DO CONTRATADO – cap – XVI.','XVI. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato.').
clause_of(c396_2026_norm_84_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_84_1,doc_ocs_396_2026,paragraphs([84])).
contract_provenance_page(c396_2026_norm_84_1,doc_ocs_396_2026,pages([9])).
document_unit_parent(c396_2026_norm_84_1,c396_2026_item_84).
contract_legal_relation(c396_2026_norm_84_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,return_customer_resources,at_contract_end_if_provided,general).
contract_action_target(c396_2026_norm_84_1,return_customer_resources,customer_resources).
instance_of(lm_c396_2026_norm_84_1,duty_to_act).
instance_of(lm_c396_2026_norm_84_1,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_84_1,c396_2026_norm_84_1).
legal_moment_bearer(lm_c396_2026_norm_84_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_84_1,return_customer_resources).
legal_moment_condition(lm_c396_2026_norm_84_1,at_contract_end_if_provided).
legal_moment_part_of_agreement(lm_c396_2026_norm_84_1,contrato_ocs_396_2026).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_84_2,'CLÁUSULA NONA – OBRIGAÇÕES DO CONTRATADO – cap – XVI.','XVI. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato.').
clause_of(c396_2026_norm_84_2,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_84_2,doc_ocs_396_2026,paragraphs([84])).
contract_provenance_page(c396_2026_norm_84_2,doc_ocs_396_2026,pages([9])).
document_unit_parent(c396_2026_norm_84_2,c396_2026_item_84).
contract_legal_relation(c396_2026_norm_84_2,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,revoke_professional_access_profiles,at_contract_end_if_existing,general).
contract_action_target(c396_2026_norm_84_2,revoke_professional_access_profiles,provider_staff_access_profiles).
instance_of(lm_c396_2026_norm_84_2,duty_to_act).
instance_of(lm_c396_2026_norm_84_2,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_84_2,c396_2026_norm_84_2).
legal_moment_bearer(lm_c396_2026_norm_84_2,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_84_2,revoke_professional_access_profiles).
legal_moment_condition(lm_c396_2026_norm_84_2,at_contract_end_if_existing).
legal_moment_part_of_agreement(lm_c396_2026_norm_84_2,contrato_ocs_396_2026).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_84_3,'CLÁUSULA NONA – OBRIGAÇÕES DO CONTRATADO – cap – XVI.','XVI. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato.').
clause_of(c396_2026_norm_84_3,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_84_3,doc_ocs_396_2026,paragraphs([84])).
contract_provenance_page(c396_2026_norm_84_3,doc_ocs_396_2026,pages([9])).
document_unit_parent(c396_2026_norm_84_3,c396_2026_item_84).
contract_legal_relation(c396_2026_norm_84_3,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,delete_professional_mailboxes,at_contract_end_if_existing,general).
contract_action_target(c396_2026_norm_84_3,delete_professional_mailboxes,provider_staff_mailboxes).
instance_of(lm_c396_2026_norm_84_3,duty_to_act).
instance_of(lm_c396_2026_norm_84_3,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_84_3,c396_2026_norm_84_3).
legal_moment_bearer(lm_c396_2026_norm_84_3,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_84_3,delete_professional_mailboxes).
legal_moment_condition(lm_c396_2026_norm_84_3,at_contract_end_if_existing).
legal_moment_part_of_agreement(lm_c396_2026_norm_84_3,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,85,'10.cap','CLÁUSULA DÉCIMA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
contract_source_location(doc_ocs_396_2026,85,[9]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_85,'CLÁUSULA DÉCIMA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','CLÁUSULA DÉCIMA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
clause_of(c396_2026_item_85,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_85,doc_ocs_396_2026,paragraphs([85])).
contract_provenance_page(c396_2026_item_85,doc_ocs_396_2026,pages([9])).
contract_source_unit(doc_ocs_396_2026,86,'10.Parágrafo Primeiro','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
contract_source_location(doc_ocs_396_2026,86,[9]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_86,'CLÁUSULA DÉCIMA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES – Parágrafo Primeiro','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
clause_of(c396_2026_item_86,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_86,doc_ocs_396_2026,paragraphs([86])).
contract_provenance_page(c396_2026_item_86,doc_ocs_396_2026,pages([9])).
contract_source_unit(doc_ocs_396_2026,87,'10.Parágrafo Primeiro.I.','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
contract_source_location(doc_ocs_396_2026,87,[9]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_87,'CLÁUSULA DÉCIMA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES – Parágrafo Primeiro – I.','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
clause_of(c396_2026_item_87,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_87,doc_ocs_396_2026,paragraphs([87])).
contract_provenance_page(c396_2026_item_87,doc_ocs_396_2026,pages([9])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_87_1,'CLÁUSULA DÉCIMA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES – Parágrafo Primeiro – I.','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
clause_of(c396_2026_norm_87_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_87_1,doc_ocs_396_2026,paragraphs([87])).
contract_provenance_page(c396_2026_norm_87_1,doc_ocs_396_2026,pages([9])).
document_unit_parent(c396_2026_norm_87_1,c396_2026_item_87).
contract_legal_relation(c396_2026_norm_87_1,duty_to_omit,tecnetworking_servicos_e_solucoes_em_ti_ltda,offer_or_accept_improper_advantage,none,general).
contract_action_target(c396_2026_norm_87_1,offer_or_accept_improper_advantage,contract_execution).
instance_of(lm_c396_2026_norm_87_1,duty_to_omit).
instance_of(lm_c396_2026_norm_87_1,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_87_1,c396_2026_norm_87_1).
legal_moment_bearer(lm_c396_2026_norm_87_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_87_1,offer_or_accept_improper_advantage).
legal_moment_condition(lm_c396_2026_norm_87_1,none).
legal_moment_part_of_agreement(lm_c396_2026_norm_87_1,contrato_ocs_396_2026).
legal_relation_instance(c396_2026_norm_87_1,duty_to_omit,tecnetworking_servicos_e_solucoes_em_ti_ltda,offer_or_accept_improper_advantage).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_87_2,'CLÁUSULA DÉCIMA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES – Parágrafo Primeiro – I.','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
clause_of(c396_2026_norm_87_2,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_87_2,doc_ocs_396_2026,paragraphs([87])).
contract_provenance_page(c396_2026_norm_87_2,doc_ocs_396_2026,pages([9])).
document_unit_parent(c396_2026_norm_87_2,c396_2026_item_87).
contract_legal_relation(c396_2026_norm_87_2,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,prevent_corruption_by_representatives_and_related_parties,none,general).
contract_action_target(c396_2026_norm_87_2,prevent_corruption_by_representatives_and_related_parties,contract_execution).
instance_of(lm_c396_2026_norm_87_2,duty_to_act).
instance_of(lm_c396_2026_norm_87_2,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_87_2,c396_2026_norm_87_2).
legal_moment_bearer(lm_c396_2026_norm_87_2,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_87_2,prevent_corruption_by_representatives_and_related_parties).
legal_moment_condition(lm_c396_2026_norm_87_2,none).
legal_moment_part_of_agreement(lm_c396_2026_norm_87_2,contrato_ocs_396_2026).
legal_relation_instance(c396_2026_norm_87_2,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,prevent_corruption_by_representatives_and_related_parties).
contract_source_unit(doc_ocs_396_2026,88,'10.Parágrafo Primeiro.II.','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
contract_source_location(doc_ocs_396_2026,88,[10]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_88,'CLÁUSULA DÉCIMA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES – Parágrafo Primeiro – II.','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
clause_of(c396_2026_item_88,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_88,doc_ocs_396_2026,paragraphs([88])).
contract_provenance_page(c396_2026_item_88,doc_ocs_396_2026,pages([10])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_88_1,'CLÁUSULA DÉCIMA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES – Parágrafo Primeiro – II.','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
clause_of(c396_2026_norm_88_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_88_1,doc_ocs_396_2026,paragraphs([88])).
contract_provenance_page(c396_2026_norm_88_1,doc_ocs_396_2026,pages([10])).
document_unit_parent(c396_2026_norm_88_1,c396_2026_item_88).
contract_legal_relation(c396_2026_norm_88_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,prevent_customer_employee_participation_or_favoritism,none,general).
contract_action_target(c396_2026_norm_88_1,prevent_customer_employee_participation_or_favoritism,contract_execution).
instance_of(lm_c396_2026_norm_88_1,duty_to_act).
instance_of(lm_c396_2026_norm_88_1,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_88_1,c396_2026_norm_88_1).
legal_moment_bearer(lm_c396_2026_norm_88_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_88_1,prevent_customer_employee_participation_or_favoritism).
legal_moment_condition(lm_c396_2026_norm_88_1,none).
legal_moment_part_of_agreement(lm_c396_2026_norm_88_1,contrato_ocs_396_2026).
legal_relation_instance(c396_2026_norm_88_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,prevent_customer_employee_participation_or_favoritism).
contract_source_unit(doc_ocs_396_2026,89,'10.Parágrafo Primeiro.III.','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
contract_source_location(doc_ocs_396_2026,89,[10]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_89,'CLÁUSULA DÉCIMA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES – Parágrafo Primeiro – III.','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
clause_of(c396_2026_item_89,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_89,doc_ocs_396_2026,paragraphs([89])).
contract_provenance_page(c396_2026_item_89,doc_ocs_396_2026,pages([10])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_89_1,'CLÁUSULA DÉCIMA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES – Parágrafo Primeiro – III.','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
clause_of(c396_2026_norm_89_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_89_1,doc_ocs_396_2026,paragraphs([89])).
contract_provenance_page(c396_2026_norm_89_1,doc_ocs_396_2026,pages([10])).
document_unit_parent(c396_2026_norm_89_1,c396_2026_item_89).
contract_legal_relation(c396_2026_norm_89_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,prevent_allocation_of_customer_employee_relatives,none,general).
contract_action_target(c396_2026_norm_89_1,prevent_allocation_of_customer_employee_relatives,contract_execution).
instance_of(lm_c396_2026_norm_89_1,duty_to_act).
instance_of(lm_c396_2026_norm_89_1,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_89_1,c396_2026_norm_89_1).
legal_moment_bearer(lm_c396_2026_norm_89_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_89_1,prevent_allocation_of_customer_employee_relatives).
legal_moment_condition(lm_c396_2026_norm_89_1,none).
legal_moment_part_of_agreement(lm_c396_2026_norm_89_1,contrato_ocs_396_2026).
legal_relation_instance(c396_2026_norm_89_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,prevent_allocation_of_customer_employee_relatives).
contract_source_unit(doc_ocs_396_2026,90,'10.Parágrafo Primeiro.IV.','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes;').
contract_source_location(doc_ocs_396_2026,90,[10]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_90,'CLÁUSULA DÉCIMA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES – Parágrafo Primeiro – IV.','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes;').
clause_of(c396_2026_item_90,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_90,doc_ocs_396_2026,paragraphs([90])).
contract_provenance_page(c396_2026_item_90,doc_ocs_396_2026,pages([10])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_90_1,'CLÁUSULA DÉCIMA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES – Parágrafo Primeiro – IV.','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes;').
clause_of(c396_2026_norm_90_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_90_1,doc_ocs_396_2026,paragraphs([90])).
contract_provenance_page(c396_2026_norm_90_1,doc_ocs_396_2026,pages([10])).
document_unit_parent(c396_2026_norm_90_1,c396_2026_item_90).
contract_legal_relation(c396_2026_norm_90_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,comply_with_related_party_ethics_integrity_policies,none,general).
contract_action_target(c396_2026_norm_90_1,comply_with_related_party_ethics_integrity_policies,contract_execution).
instance_of(lm_c396_2026_norm_90_1,duty_to_act).
instance_of(lm_c396_2026_norm_90_1,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_90_1,c396_2026_norm_90_1).
legal_moment_bearer(lm_c396_2026_norm_90_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_90_1,comply_with_related_party_ethics_integrity_policies).
legal_moment_condition(lm_c396_2026_norm_90_1,none).
legal_moment_part_of_agreement(lm_c396_2026_norm_90_1,contrato_ocs_396_2026).
legal_relation_instance(c396_2026_norm_90_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,comply_with_related_party_ethics_integrity_policies).
contract_source_unit(doc_ocs_396_2026,91,'10.Parágrafo Primeiro.V.','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição;').
contract_source_location(doc_ocs_396_2026,91,[10]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_91,'CLÁUSULA DÉCIMA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES – Parágrafo Primeiro – V.','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição;').
clause_of(c396_2026_item_91,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_91,doc_ocs_396_2026,paragraphs([91])).
contract_provenance_page(c396_2026_item_91,doc_ocs_396_2026,pages([10])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_91_1,'CLÁUSULA DÉCIMA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES – Parágrafo Primeiro – V.','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição;').
clause_of(c396_2026_norm_91_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_91_1,doc_ocs_396_2026,paragraphs([91])).
contract_provenance_page(c396_2026_norm_91_1,doc_ocs_396_2026,pages([10])).
document_unit_parent(c396_2026_norm_91_1,c396_2026_item_91).
contract_legal_relation(c396_2026_norm_91_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,adopt_sustainable_practices,none,general).
contract_action_target(c396_2026_norm_91_1,adopt_sustainable_practices,contract_execution).
instance_of(lm_c396_2026_norm_91_1,duty_to_act).
instance_of(lm_c396_2026_norm_91_1,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_91_1,c396_2026_norm_91_1).
legal_moment_bearer(lm_c396_2026_norm_91_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_91_1,adopt_sustainable_practices).
legal_moment_condition(lm_c396_2026_norm_91_1,none).
legal_moment_part_of_agreement(lm_c396_2026_norm_91_1,contrato_ocs_396_2026).
legal_relation_instance(c396_2026_norm_91_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,adopt_sustainable_practices).
contract_source_unit(doc_ocs_396_2026,92,'10.Parágrafo Primeiro.VI.','VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e').
contract_source_location(doc_ocs_396_2026,92,[10]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_92,'CLÁUSULA DÉCIMA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES – Parágrafo Primeiro – VI.','VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e').
clause_of(c396_2026_item_92,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_92,doc_ocs_396_2026,paragraphs([92])).
contract_provenance_page(c396_2026_item_92,doc_ocs_396_2026,pages([10])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_92_1,'CLÁUSULA DÉCIMA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES – Parágrafo Primeiro – VI.','VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e').
clause_of(c396_2026_norm_92_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_92_1,doc_ocs_396_2026,paragraphs([92])).
contract_provenance_page(c396_2026_norm_92_1,doc_ocs_396_2026,pages([10])).
document_unit_parent(c396_2026_norm_92_1,c396_2026_item_92).
contract_legal_relation(c396_2026_norm_92_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,inform_customer_of_potential_conflict_and_mitigation,if_potential_conflict,general).
contract_action_target(c396_2026_norm_92_1,inform_customer_of_potential_conflict_and_mitigation,contract_execution).
instance_of(lm_c396_2026_norm_92_1,duty_to_act).
instance_of(lm_c396_2026_norm_92_1,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_92_1,c396_2026_norm_92_1).
legal_moment_bearer(lm_c396_2026_norm_92_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_92_1,inform_customer_of_potential_conflict_and_mitigation).
legal_moment_condition(lm_c396_2026_norm_92_1,if_potential_conflict).
legal_moment_part_of_agreement(lm_c396_2026_norm_92_1,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,93,'10.Parágrafo Primeiro.VII.','VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato.').
contract_source_location(doc_ocs_396_2026,93,[10]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_93,'CLÁUSULA DÉCIMA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES – Parágrafo Primeiro – VII.','VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato.').
clause_of(c396_2026_item_93,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_93,doc_ocs_396_2026,paragraphs([93])).
contract_provenance_page(c396_2026_item_93,doc_ocs_396_2026,pages([10])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_93_1,'CLÁUSULA DÉCIMA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES – Parágrafo Primeiro – VII.','VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato.').
clause_of(c396_2026_norm_93_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_93_1,doc_ocs_396_2026,paragraphs([93])).
contract_provenance_page(c396_2026_norm_93_1,doc_ocs_396_2026,pages([10])).
document_unit_parent(c396_2026_norm_93_1,c396_2026_item_93).
contract_legal_relation(c396_2026_norm_93_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,notify_customer_of_anticorruption_investigation,if_investigation_or_proceeding,general).
contract_action_target(c396_2026_norm_93_1,notify_customer_of_anticorruption_investigation,contract_execution).
instance_of(lm_c396_2026_norm_93_1,duty_to_act).
instance_of(lm_c396_2026_norm_93_1,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_93_1,c396_2026_norm_93_1).
legal_moment_bearer(lm_c396_2026_norm_93_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_93_1,notify_customer_of_anticorruption_investigation).
legal_moment_condition(lm_c396_2026_norm_93_1,if_investigation_or_proceeding).
legal_moment_part_of_agreement(lm_c396_2026_norm_93_1,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,94,'10.Parágrafo Segundo','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
contract_source_location(doc_ocs_396_2026,94,[10]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_94,'CLÁUSULA DÉCIMA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES – Parágrafo Segundo','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
clause_of(c396_2026_item_94,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_94,doc_ocs_396_2026,paragraphs([94])).
contract_provenance_page(c396_2026_item_94,doc_ocs_396_2026,pages([10])).
contract_source_unit(doc_ocs_396_2026,95,'10.Parágrafo Terceiro','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
contract_source_location(doc_ocs_396_2026,95,[10]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_95,'CLÁUSULA DÉCIMA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES – Parágrafo Terceiro','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
clause_of(c396_2026_item_95,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_95,doc_ocs_396_2026,paragraphs([95])).
contract_provenance_page(c396_2026_item_95,doc_ocs_396_2026,pages([10])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_95_1,'CLÁUSULA DÉCIMA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES – Parágrafo Terceiro','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
clause_of(c396_2026_norm_95_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_95_1,doc_ocs_396_2026,paragraphs([95])).
contract_provenance_page(c396_2026_norm_95_1,doc_ocs_396_2026,pages([10])).
document_unit_parent(c396_2026_norm_95_1,c396_2026_item_95).
contract_legal_relation(c396_2026_norm_95_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,remove_disqualified_workers_and_notify_customer,if_prohibited_participation_detected,general).
contract_action_target(c396_2026_norm_95_1,remove_disqualified_workers_and_notify_customer,contract_execution).
instance_of(lm_c396_2026_norm_95_1,duty_to_act).
instance_of(lm_c396_2026_norm_95_1,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_95_1,c396_2026_norm_95_1).
legal_moment_bearer(lm_c396_2026_norm_95_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_95_1,remove_disqualified_workers_and_notify_customer).
legal_moment_condition(lm_c396_2026_norm_95_1,if_prohibited_participation_detected).
legal_moment_part_of_agreement(lm_c396_2026_norm_95_1,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,96,'10.Parágrafo Quarto','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
contract_source_location(doc_ocs_396_2026,96,[10]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_96,'CLÁUSULA DÉCIMA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES – Parágrafo Quarto','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
clause_of(c396_2026_item_96,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_96,doc_ocs_396_2026,paragraphs([96])).
contract_provenance_page(c396_2026_item_96,doc_ocs_396_2026,pages([10])).
contract_source_unit(doc_ocs_396_2026,97,'10.Parágrafo Quinto','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
contract_source_location(doc_ocs_396_2026,97,[11]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_97,'CLÁUSULA DÉCIMA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES – Parágrafo Quinto','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
clause_of(c396_2026_item_97,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_97,doc_ocs_396_2026,paragraphs([97])).
contract_provenance_page(c396_2026_item_97,doc_ocs_396_2026,pages([11])).
contract_source_unit(doc_ocs_396_2026,98,'11.cap','CLÁUSULA DÉCIMA PRIMEIRA – SIGILO DAS INFORMAÇÕES Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
contract_source_location(doc_ocs_396_2026,98,[11]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_98,'CLÁUSULA DÉCIMA PRIMEIRA – SIGILO DAS INFORMAÇÕES','CLÁUSULA DÉCIMA PRIMEIRA – SIGILO DAS INFORMAÇÕES Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
clause_of(c396_2026_item_98,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_98,doc_ocs_396_2026,paragraphs([98])).
contract_provenance_page(c396_2026_item_98,doc_ocs_396_2026,pages([11])).
contract_source_unit(doc_ocs_396_2026,99,'11.cap.I.','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
contract_source_location(doc_ocs_396_2026,99,[11]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_99,'CLÁUSULA DÉCIMA PRIMEIRA – SIGILO DAS INFORMAÇÕES – cap – I.','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
clause_of(c396_2026_item_99,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_99,doc_ocs_396_2026,paragraphs([99])).
contract_provenance_page(c396_2026_item_99,doc_ocs_396_2026,pages([11])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_99_1,'CLÁUSULA DÉCIMA PRIMEIRA – SIGILO DAS INFORMAÇÕES – cap – I.','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
clause_of(c396_2026_norm_99_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_99_1,doc_ocs_396_2026,paragraphs([99])).
contract_provenance_page(c396_2026_norm_99_1,doc_ocs_396_2026,pages([11])).
document_unit_parent(c396_2026_norm_99_1,c396_2026_item_99).
contract_legal_relation(c396_2026_norm_99_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,comply_with_information_security_policy,none,general).
contract_action_target(c396_2026_norm_99_1,comply_with_information_security_policy,customer_information).
instance_of(lm_c396_2026_norm_99_1,duty_to_act).
instance_of(lm_c396_2026_norm_99_1,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_99_1,c396_2026_norm_99_1).
legal_moment_bearer(lm_c396_2026_norm_99_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_99_1,comply_with_information_security_policy).
legal_moment_condition(lm_c396_2026_norm_99_1,none).
legal_moment_part_of_agreement(lm_c396_2026_norm_99_1,contrato_ocs_396_2026).
legal_relation_instance(c396_2026_norm_99_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,comply_with_information_security_policy).
contract_source_unit(doc_ocs_396_2026,100,'11.cap.II.','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
contract_source_location(doc_ocs_396_2026,100,[11]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_100,'CLÁUSULA DÉCIMA PRIMEIRA – SIGILO DAS INFORMAÇÕES – cap – II.','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
clause_of(c396_2026_item_100,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_100,doc_ocs_396_2026,paragraphs([100])).
contract_provenance_page(c396_2026_item_100,doc_ocs_396_2026,pages([11])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_100_1,'CLÁUSULA DÉCIMA PRIMEIRA – SIGILO DAS INFORMAÇÕES – cap – II.','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
clause_of(c396_2026_norm_100_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_100_1,doc_ocs_396_2026,paragraphs([100])).
contract_provenance_page(c396_2026_norm_100_1,doc_ocs_396_2026,pages([11])).
document_unit_parent(c396_2026_norm_100_1,c396_2026_item_100).
contract_legal_relation(c396_2026_norm_100_1,duty_to_omit,tecnetworking_servicos_e_solucoes_em_ti_ltda,access_confidential_information_without_written_authorization,none,general).
contract_action_target(c396_2026_norm_100_1,access_confidential_information_without_written_authorization,customer_confidential_information).
instance_of(lm_c396_2026_norm_100_1,duty_to_omit).
instance_of(lm_c396_2026_norm_100_1,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_100_1,c396_2026_norm_100_1).
legal_moment_bearer(lm_c396_2026_norm_100_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_100_1,access_confidential_information_without_written_authorization).
legal_moment_condition(lm_c396_2026_norm_100_1,none).
legal_moment_part_of_agreement(lm_c396_2026_norm_100_1,contrato_ocs_396_2026).
legal_relation_instance(c396_2026_norm_100_1,duty_to_omit,tecnetworking_servicos_e_solucoes_em_ti_ltda,access_confidential_information_without_written_authorization).
contract_source_unit(doc_ocs_396_2026,101,'11.cap.III.','III. sempre que tiver acesso às informações mencionadas no inciso anterior:').
contract_source_location(doc_ocs_396_2026,101,[11]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_101,'CLÁUSULA DÉCIMA PRIMEIRA – SIGILO DAS INFORMAÇÕES – cap – III.','III. sempre que tiver acesso às informações mencionadas no inciso anterior:').
clause_of(c396_2026_item_101,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_101,doc_ocs_396_2026,paragraphs([101])).
contract_provenance_page(c396_2026_item_101,doc_ocs_396_2026,pages([11])).
contract_source_unit(doc_ocs_396_2026,102,'11.cap.4','a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê-las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato;').
contract_source_location(doc_ocs_396_2026,102,[11]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_102,'CLÁUSULA DÉCIMA PRIMEIRA – SIGILO DAS INFORMAÇÕES – cap – a)','a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê-las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato;').
clause_of(c396_2026_item_102,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_102,doc_ocs_396_2026,paragraphs([102])).
contract_provenance_page(c396_2026_item_102,doc_ocs_396_2026,pages([11])).
contract_source_unit(doc_ocs_396_2026,103,'11.cap.5','b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e').
contract_source_location(doc_ocs_396_2026,103,[11]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_103,'CLÁUSULA DÉCIMA PRIMEIRA – SIGILO DAS INFORMAÇÕES – cap – b)','b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e').
clause_of(c396_2026_item_103,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_103,doc_ocs_396_2026,paragraphs([103])).
contract_provenance_page(c396_2026_item_103,doc_ocs_396_2026,pages([11])).
contract_source_unit(doc_ocs_396_2026,104,'11.cap.6','c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
contract_source_location(doc_ocs_396_2026,104,[11]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_104,'CLÁUSULA DÉCIMA PRIMEIRA – SIGILO DAS INFORMAÇÕES – cap – c)','c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
clause_of(c396_2026_item_104,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_104,doc_ocs_396_2026,paragraphs([104])).
contract_provenance_page(c396_2026_item_104,doc_ocs_396_2026,pages([11])).
contract_source_unit(doc_ocs_396_2026,105,'11.cap.IV.','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
contract_source_location(doc_ocs_396_2026,105,[11]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_105,'CLÁUSULA DÉCIMA PRIMEIRA – SIGILO DAS INFORMAÇÕES – cap – IV.','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
clause_of(c396_2026_item_105,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_105,doc_ocs_396_2026,paragraphs([105])).
contract_provenance_page(c396_2026_item_105,doc_ocs_396_2026,pages([11])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_105_1,'CLÁUSULA DÉCIMA PRIMEIRA – SIGILO DAS INFORMAÇÕES – cap – IV.','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
clause_of(c396_2026_norm_105_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_105_1,doc_ocs_396_2026,paragraphs([105])).
contract_provenance_page(c396_2026_norm_105_1,doc_ocs_396_2026,pages([11])).
document_unit_parent(c396_2026_norm_105_1,c396_2026_item_105).
contract_legal_relation(c396_2026_norm_105_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,return_customer_material,at_contract_end,general).
contract_action_target(c396_2026_norm_105_1,return_customer_material,customer_material).
instance_of(lm_c396_2026_norm_105_1,duty_to_act).
instance_of(lm_c396_2026_norm_105_1,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_105_1,c396_2026_norm_105_1).
legal_moment_bearer(lm_c396_2026_norm_105_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_105_1,return_customer_material).
legal_moment_condition(lm_c396_2026_norm_105_1,at_contract_end).
legal_moment_part_of_agreement(lm_c396_2026_norm_105_1,contrato_ocs_396_2026).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_105_2,'CLÁUSULA DÉCIMA PRIMEIRA – SIGILO DAS INFORMAÇÕES – cap – IV.','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
clause_of(c396_2026_norm_105_2,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_105_2,doc_ocs_396_2026,paragraphs([105])).
contract_provenance_page(c396_2026_norm_105_2,doc_ocs_396_2026,pages([11])).
document_unit_parent(c396_2026_norm_105_2,c396_2026_item_105).
contract_legal_relation(c396_2026_norm_105_2,duty_to_omit,tecnetworking_servicos_e_solucoes_em_ti_ltda,use_confidential_information_after_contract_end,if_accessed,general).
contract_action_target(c396_2026_norm_105_2,use_confidential_information_after_contract_end,customer_confidential_information).
instance_of(lm_c396_2026_norm_105_2,duty_to_omit).
instance_of(lm_c396_2026_norm_105_2,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_105_2,c396_2026_norm_105_2).
legal_moment_bearer(lm_c396_2026_norm_105_2,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_105_2,use_confidential_information_after_contract_end).
legal_moment_condition(lm_c396_2026_norm_105_2,if_accessed).
legal_moment_part_of_agreement(lm_c396_2026_norm_105_2,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,106,'11.cap.V.','V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
contract_source_location(doc_ocs_396_2026,106,[11]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_106,'CLÁUSULA DÉCIMA PRIMEIRA – SIGILO DAS INFORMAÇÕES – cap – V.','V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
clause_of(c396_2026_item_106,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_106,doc_ocs_396_2026,paragraphs([106])).
contract_provenance_page(c396_2026_item_106,doc_ocs_396_2026,pages([11])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_106_1,'CLÁUSULA DÉCIMA PRIMEIRA – SIGILO DAS INFORMAÇÕES – cap – V.','V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
clause_of(c396_2026_norm_106_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_106_1,doc_ocs_396_2026,paragraphs([106])).
contract_provenance_page(c396_2026_norm_106_1,doc_ocs_396_2026,pages([11])).
document_unit_parent(c396_2026_norm_106_1,c396_2026_item_106).
contract_legal_relation(c396_2026_norm_106_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,present_staff_confidentiality_terms,before_service_if_staff_will_access_confidential_information_or_replaced,general).
contract_action_target(c396_2026_norm_106_1,present_staff_confidentiality_terms,provider_staff).
instance_of(lm_c396_2026_norm_106_1,duty_to_act).
instance_of(lm_c396_2026_norm_106_1,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_106_1,c396_2026_norm_106_1).
legal_moment_bearer(lm_c396_2026_norm_106_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_106_1,present_staff_confidentiality_terms).
legal_moment_condition(lm_c396_2026_norm_106_1,before_service_if_staff_will_access_confidential_information_or_replaced).
legal_moment_part_of_agreement(lm_c396_2026_norm_106_1,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,107,'11.cap.VI.','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
contract_source_location(doc_ocs_396_2026,107,[11]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_107,'CLÁUSULA DÉCIMA PRIMEIRA – SIGILO DAS INFORMAÇÕES – cap – VI.','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of(c396_2026_item_107,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_107,doc_ocs_396_2026,paragraphs([107])).
contract_provenance_page(c396_2026_item_107,doc_ocs_396_2026,pages([11])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_107_1,'CLÁUSULA DÉCIMA PRIMEIRA – SIGILO DAS INFORMAÇÕES – cap – VI.','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of(c396_2026_norm_107_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_107_1,doc_ocs_396_2026,paragraphs([107])).
contract_provenance_page(c396_2026_norm_107_1,doc_ocs_396_2026,pages([11])).
document_unit_parent(c396_2026_norm_107_1,c396_2026_item_107).
contract_legal_relation(c396_2026_norm_107_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,observe_signed_representative_confidentiality_term,none,general).
contract_action_target(c396_2026_norm_107_1,observe_signed_representative_confidentiality_term,customer_confidential_information).
instance_of(lm_c396_2026_norm_107_1,duty_to_act).
instance_of(lm_c396_2026_norm_107_1,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_107_1,c396_2026_norm_107_1).
legal_moment_bearer(lm_c396_2026_norm_107_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_107_1,observe_signed_representative_confidentiality_term).
legal_moment_condition(lm_c396_2026_norm_107_1,none).
legal_moment_part_of_agreement(lm_c396_2026_norm_107_1,contrato_ocs_396_2026).
legal_relation_instance(c396_2026_norm_107_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,observe_signed_representative_confidentiality_term).
contract_source_unit(doc_ocs_396_2026,108,'12.cap','CLÁUSULA DÉCIMA SEGUNDA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que: I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular; II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO; V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação. VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados. IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais; X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais. XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas. XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais. XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada. XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
contract_source_location(doc_ocs_396_2026,108,[12,13]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_108,'CLÁUSULA DÉCIMA SEGUNDA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','CLÁUSULA DÉCIMA SEGUNDA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que: I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular; II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO; V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação. VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados. IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais; X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais. XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas. XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais. XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada. XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
clause_of(c396_2026_item_108,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_108,doc_ocs_396_2026,paragraphs([108])).
contract_provenance_page(c396_2026_item_108,doc_ocs_396_2026,pages([12,13])).
contract_source_unit(doc_ocs_396_2026,109,'12.Parágrafo Primeiro','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
contract_source_location(doc_ocs_396_2026,109,[13,14]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_109,'CLÁUSULA DÉCIMA SEGUNDA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Primeiro','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
clause_of(c396_2026_item_109,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_109,doc_ocs_396_2026,paragraphs([109])).
contract_provenance_page(c396_2026_item_109,doc_ocs_396_2026,pages([13,14])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_109_1,'CLÁUSULA DÉCIMA SEGUNDA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Primeiro','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
clause_of(c396_2026_norm_109_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_109_1,doc_ocs_396_2026,paragraphs([109])).
contract_provenance_page(c396_2026_norm_109_1,doc_ocs_396_2026,pages([13,14])).
document_unit_parent(c396_2026_norm_109_1,c396_2026_item_109).
contract_legal_relation(c396_2026_norm_109_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,assume_processor_responsibility,if_processing_and_no_exception,general).
contract_action_target(c396_2026_norm_109_1,assume_processor_responsibility,personal_data).
instance_of(lm_c396_2026_norm_109_1,duty_to_act).
instance_of(lm_c396_2026_norm_109_1,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_109_1,c396_2026_norm_109_1).
legal_moment_bearer(lm_c396_2026_norm_109_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_109_1,assume_processor_responsibility).
legal_moment_condition(lm_c396_2026_norm_109_1,if_processing_and_no_exception).
legal_moment_part_of_agreement(lm_c396_2026_norm_109_1,contrato_ocs_396_2026).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_109_2,'CLÁUSULA DÉCIMA SEGUNDA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Primeiro','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
clause_of(c396_2026_norm_109_2,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_109_2,doc_ocs_396_2026,paragraphs([109])).
contract_provenance_page(c396_2026_norm_109_2,doc_ocs_396_2026,pages([13,14])).
document_unit_parent(c396_2026_norm_109_2,c396_2026_item_109).
contract_legal_relation(c396_2026_norm_109_2,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,assume_controller_responsibility,if_processing_and_no_exception,general).
contract_action_target(c396_2026_norm_109_2,assume_controller_responsibility,personal_data).
instance_of(lm_c396_2026_norm_109_2,duty_to_act).
instance_of(lm_c396_2026_norm_109_2,sc_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_109_2,c396_2026_norm_109_2).
legal_moment_bearer(lm_c396_2026_norm_109_2,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c396_2026_norm_109_2,assume_controller_responsibility).
legal_moment_condition(lm_c396_2026_norm_109_2,if_processing_and_no_exception).
legal_moment_part_of_agreement(lm_c396_2026_norm_109_2,contrato_ocs_396_2026).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_109_3,'CLÁUSULA DÉCIMA SEGUNDA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Primeiro','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
clause_of(c396_2026_norm_109_3,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_109_3,doc_ocs_396_2026,paragraphs([109])).
contract_provenance_page(c396_2026_norm_109_3,doc_ocs_396_2026,pages([13,14])).
document_unit_parent(c396_2026_norm_109_3,c396_2026_item_109).
contract_legal_relation(c396_2026_norm_109_3,subjection,tecnetworking_servicos_e_solucoes_em_ti_ltda,be_equated_to_data_controller,if_privacy_law_or_instruction_breach,general).
contract_action_target(c396_2026_norm_109_3,be_equated_to_data_controller,personal_data).
instance_of(lm_c396_2026_norm_109_3,subjection).
instance_of(lm_c396_2026_norm_109_3,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_109_3,c396_2026_norm_109_3).
legal_moment_bearer(lm_c396_2026_norm_109_3,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_109_3,be_equated_to_data_controller).
legal_moment_condition(lm_c396_2026_norm_109_3,if_privacy_law_or_instruction_breach).
legal_moment_part_of_agreement(lm_c396_2026_norm_109_3,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,110,'12.Parágrafo Segundo','Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato.').
contract_source_location(doc_ocs_396_2026,110,[14]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_110,'CLÁUSULA DÉCIMA SEGUNDA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Segundo','Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato.').
clause_of(c396_2026_item_110,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_110,doc_ocs_396_2026,paragraphs([110])).
contract_provenance_page(c396_2026_item_110,doc_ocs_396_2026,pages([14])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_110_1,'CLÁUSULA DÉCIMA SEGUNDA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Segundo','Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato.').
clause_of(c396_2026_norm_110_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_110_1,doc_ocs_396_2026,paragraphs([110])).
contract_provenance_page(c396_2026_norm_110_1,doc_ocs_396_2026,pages([14])).
document_unit_parent(c396_2026_norm_110_1,c396_2026_item_110).
contract_legal_relation(c396_2026_norm_110_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,define_own_processing_legal_bases,if_independent_controller_for_listed_data,general).
contract_action_target(c396_2026_norm_110_1,define_own_processing_legal_bases,personal_data).
instance_of(lm_c396_2026_norm_110_1,duty_to_act).
instance_of(lm_c396_2026_norm_110_1,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_110_1,c396_2026_norm_110_1).
legal_moment_bearer(lm_c396_2026_norm_110_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_110_1,define_own_processing_legal_bases).
legal_moment_condition(lm_c396_2026_norm_110_1,if_independent_controller_for_listed_data).
legal_moment_part_of_agreement(lm_c396_2026_norm_110_1,contrato_ocs_396_2026).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_110_2,'CLÁUSULA DÉCIMA SEGUNDA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Segundo','Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato.').
clause_of(c396_2026_norm_110_2,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_110_2,doc_ocs_396_2026,paragraphs([110])).
contract_provenance_page(c396_2026_norm_110_2,doc_ocs_396_2026,pages([14])).
document_unit_parent(c396_2026_norm_110_2,c396_2026_item_110).
contract_legal_relation(c396_2026_norm_110_2,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,define_own_processing_legal_bases,if_independent_controller_for_listed_data,general).
contract_action_target(c396_2026_norm_110_2,define_own_processing_legal_bases,personal_data).
instance_of(lm_c396_2026_norm_110_2,duty_to_act).
instance_of(lm_c396_2026_norm_110_2,sc_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_110_2,c396_2026_norm_110_2).
legal_moment_bearer(lm_c396_2026_norm_110_2,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c396_2026_norm_110_2,define_own_processing_legal_bases).
legal_moment_condition(lm_c396_2026_norm_110_2,if_independent_controller_for_listed_data).
legal_moment_part_of_agreement(lm_c396_2026_norm_110_2,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,111,'12.Parágrafo Terceiro','Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato.').
contract_source_location(doc_ocs_396_2026,111,[14]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_111,'CLÁUSULA DÉCIMA SEGUNDA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Terceiro','Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato.').
clause_of(c396_2026_item_111,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_111,doc_ocs_396_2026,paragraphs([111])).
contract_provenance_page(c396_2026_item_111,doc_ocs_396_2026,pages([14])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_111_1,'CLÁUSULA DÉCIMA SEGUNDA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Terceiro','Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato.').
clause_of(c396_2026_norm_111_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_111_1,doc_ocs_396_2026,paragraphs([111])).
contract_provenance_page(c396_2026_norm_111_1,doc_ocs_396_2026,pages([14])).
document_unit_parent(c396_2026_norm_111_1,c396_2026_item_111).
contract_legal_relation(c396_2026_norm_111_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,assume_liability_for_third_party_data_misuse,if_third_party_data_provided_and_breach_proven,general).
contract_action_target(c396_2026_norm_111_1,assume_liability_for_third_party_data_misuse,personal_data).
instance_of(lm_c396_2026_norm_111_1,duty_to_act).
instance_of(lm_c396_2026_norm_111_1,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_111_1,c396_2026_norm_111_1).
legal_moment_bearer(lm_c396_2026_norm_111_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_111_1,assume_liability_for_third_party_data_misuse).
legal_moment_condition(lm_c396_2026_norm_111_1,if_third_party_data_provided_and_breach_proven).
legal_moment_part_of_agreement(lm_c396_2026_norm_111_1,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,112,'12.Parágrafo Quarto','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
contract_source_location(doc_ocs_396_2026,112,[14]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_112,'CLÁUSULA DÉCIMA SEGUNDA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Quarto','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
clause_of(c396_2026_item_112,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_112,doc_ocs_396_2026,paragraphs([112])).
contract_provenance_page(c396_2026_item_112,doc_ocs_396_2026,pages([14])).
contract_source_unit(doc_ocs_396_2026,113,'12.Parágrafo Quinto','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
contract_source_location(doc_ocs_396_2026,113,[14]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_113,'CLÁUSULA DÉCIMA SEGUNDA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Quinto','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
clause_of(c396_2026_item_113,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_113,doc_ocs_396_2026,paragraphs([113])).
contract_provenance_page(c396_2026_item_113,doc_ocs_396_2026,pages([14])).
contract_source_unit(doc_ocs_396_2026,114,'12.Parágrafo Sexto','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
contract_source_location(doc_ocs_396_2026,114,[14]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_114,'CLÁUSULA DÉCIMA SEGUNDA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Sexto','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
clause_of(c396_2026_item_114,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_114,doc_ocs_396_2026,paragraphs([114])).
contract_provenance_page(c396_2026_item_114,doc_ocs_396_2026,pages([14])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_114_1,'CLÁUSULA DÉCIMA SEGUNDA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Sexto','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
clause_of(c396_2026_norm_114_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_114_1,doc_ocs_396_2026,paragraphs([114])).
contract_provenance_page(c396_2026_norm_114_1,doc_ocs_396_2026,pages([14])).
document_unit_parent(c396_2026_norm_114_1,c396_2026_item_114).
contract_legal_relation(c396_2026_norm_114_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,obtain_consent_and_inform_data_subjects,if_consent_required,general).
contract_action_target(c396_2026_norm_114_1,obtain_consent_and_inform_data_subjects,personal_data).
instance_of(lm_c396_2026_norm_114_1,duty_to_act).
instance_of(lm_c396_2026_norm_114_1,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_114_1,c396_2026_norm_114_1).
legal_moment_bearer(lm_c396_2026_norm_114_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_114_1,obtain_consent_and_inform_data_subjects).
legal_moment_condition(lm_c396_2026_norm_114_1,if_consent_required).
legal_moment_part_of_agreement(lm_c396_2026_norm_114_1,contrato_ocs_396_2026).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_114_2,'CLÁUSULA DÉCIMA SEGUNDA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Sexto','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
clause_of(c396_2026_norm_114_2,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_114_2,doc_ocs_396_2026,paragraphs([114])).
contract_provenance_page(c396_2026_norm_114_2,doc_ocs_396_2026,pages([14])).
document_unit_parent(c396_2026_norm_114_2,c396_2026_item_114).
contract_legal_relation(c396_2026_norm_114_2,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,obtain_consent_and_inform_data_subjects,if_consent_required,general).
contract_action_target(c396_2026_norm_114_2,obtain_consent_and_inform_data_subjects,personal_data).
instance_of(lm_c396_2026_norm_114_2,duty_to_act).
instance_of(lm_c396_2026_norm_114_2,sc_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_114_2,c396_2026_norm_114_2).
legal_moment_bearer(lm_c396_2026_norm_114_2,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c396_2026_norm_114_2,obtain_consent_and_inform_data_subjects).
legal_moment_condition(lm_c396_2026_norm_114_2,if_consent_required).
legal_moment_part_of_agreement(lm_c396_2026_norm_114_2,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,115,'13.cap','CLÁUSULA DÉCIMA TERCEIRA – OBRIGAÇÕES DO BNDES Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
contract_source_location(doc_ocs_396_2026,115,[15]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_115,'CLÁUSULA DÉCIMA TERCEIRA – OBRIGAÇÕES DO BNDES','CLÁUSULA DÉCIMA TERCEIRA – OBRIGAÇÕES DO BNDES Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
clause_of(c396_2026_item_115,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_115,doc_ocs_396_2026,paragraphs([115])).
contract_provenance_page(c396_2026_item_115,doc_ocs_396_2026,pages([15])).
contract_source_unit(doc_ocs_396_2026,116,'13.cap.I.','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
contract_source_location(doc_ocs_396_2026,116,[15]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_116,'CLÁUSULA DÉCIMA TERCEIRA – OBRIGAÇÕES DO BNDES – cap – I.','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
clause_of(c396_2026_item_116,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_116,doc_ocs_396_2026,paragraphs([116])).
contract_provenance_page(c396_2026_item_116,doc_ocs_396_2026,pages([15])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_116_1,'CLÁUSULA DÉCIMA TERCEIRA – OBRIGAÇÕES DO BNDES – cap – I.','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
clause_of(c396_2026_norm_116_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_116_1,doc_ocs_396_2026,paragraphs([116])).
contract_provenance_page(c396_2026_norm_116_1,doc_ocs_396_2026,pages([15])).
document_unit_parent(c396_2026_norm_116_1,c396_2026_item_116).
contract_legal_relation(c396_2026_norm_116_1,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,pay_contracted_amounts,subject_to_payment_conditions,general).
contract_action_target(c396_2026_norm_116_1,pay_contracted_amounts,contract_price).
instance_of(lm_c396_2026_norm_116_1,duty_to_act).
instance_of(lm_c396_2026_norm_116_1,sc_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_116_1,c396_2026_norm_116_1).
legal_moment_bearer(lm_c396_2026_norm_116_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c396_2026_norm_116_1,pay_contracted_amounts).
legal_moment_condition(lm_c396_2026_norm_116_1,subject_to_payment_conditions).
legal_moment_part_of_agreement(lm_c396_2026_norm_116_1,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,117,'13.cap.II.','II. designar, como Gestor do Contrato, José Nogueira D’Almeida Junior, que atualmente exerce a função de coordenador de serviços da ATI/DESET/GEAT, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
contract_source_location(doc_ocs_396_2026,117,[15]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_117,'CLÁUSULA DÉCIMA TERCEIRA – OBRIGAÇÕES DO BNDES – cap – II.','II. designar, como Gestor do Contrato, José Nogueira D’Almeida Junior, que atualmente exerce a função de coordenador de serviços da ATI/DESET/GEAT, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of(c396_2026_item_117,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_117,doc_ocs_396_2026,paragraphs([117])).
contract_provenance_page(c396_2026_item_117,doc_ocs_396_2026,pages([15])).
contract_source_unit(doc_ocs_396_2026,118,'13.cap.III.','III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, Gustavo Medeiros Soares, que atualmente exerce a função de coordenador de serviços da ATI/DESET/GEAT;').
contract_source_location(doc_ocs_396_2026,118,[15]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_118,'CLÁUSULA DÉCIMA TERCEIRA – OBRIGAÇÕES DO BNDES – cap – III.','III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, Gustavo Medeiros Soares, que atualmente exerce a função de coordenador de serviços da ATI/DESET/GEAT;').
clause_of(c396_2026_item_118,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_118,doc_ocs_396_2026,paragraphs([118])).
contract_provenance_page(c396_2026_item_118,doc_ocs_396_2026,pages([15])).
contract_source_unit(doc_ocs_396_2026,119,'13.cap.IV.','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
contract_source_location(doc_ocs_396_2026,119,[15]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_119,'CLÁUSULA DÉCIMA TERCEIRA – OBRIGAÇÕES DO BNDES – cap – IV.','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
clause_of(c396_2026_item_119,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_119,doc_ocs_396_2026,paragraphs([119])).
contract_provenance_page(c396_2026_item_119,doc_ocs_396_2026,pages([15])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_119_1,'CLÁUSULA DÉCIMA TERCEIRA – OBRIGAÇÕES DO BNDES – cap – IV.','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
clause_of(c396_2026_norm_119_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_119_1,doc_ocs_396_2026,paragraphs([119])).
contract_provenance_page(c396_2026_norm_119_1,doc_ocs_396_2026,pages([15])).
document_unit_parent(c396_2026_norm_119_1,c396_2026_item_119).
contract_legal_relation(c396_2026_norm_119_1,permission_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,change_contract_manager,with_written_notice,general).
contract_action_target(c396_2026_norm_119_1,change_contract_manager,contract_management).
instance_of(lm_c396_2026_norm_119_1,permission_to_act).
instance_of(lm_c396_2026_norm_119_1,sc_entitlement).
legal_moment_source(lm_c396_2026_norm_119_1,c396_2026_norm_119_1).
legal_moment_bearer(lm_c396_2026_norm_119_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c396_2026_norm_119_1,change_contract_manager).
legal_moment_condition(lm_c396_2026_norm_119_1,with_written_notice).
legal_moment_part_of_agreement(lm_c396_2026_norm_119_1,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,120,'13.cap.V.','V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto;').
contract_source_location(doc_ocs_396_2026,120,[15]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_120,'CLÁUSULA DÉCIMA TERCEIRA – OBRIGAÇÕES DO BNDES – cap – V.','V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto;').
clause_of(c396_2026_item_120,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_120,doc_ocs_396_2026,paragraphs([120])).
contract_provenance_page(c396_2026_item_120,doc_ocs_396_2026,pages([15])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_120_1,'CLÁUSULA DÉCIMA TERCEIRA – OBRIGAÇÕES DO BNDES – cap – V.','V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto;').
clause_of(c396_2026_norm_120_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_120_1,doc_ocs_396_2026,paragraphs([120])).
contract_provenance_page(c396_2026_norm_120_1,doc_ocs_396_2026,pages([15])).
document_unit_parent(c396_2026_norm_120_1,c396_2026_item_120).
contract_legal_relation(c396_2026_norm_120_1,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,designate_inspector,none,general).
contract_action_target(c396_2026_norm_120_1,designate_inspector,contract_management).
instance_of(lm_c396_2026_norm_120_1,duty_to_act).
instance_of(lm_c396_2026_norm_120_1,sc_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_120_1,c396_2026_norm_120_1).
legal_moment_bearer(lm_c396_2026_norm_120_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c396_2026_norm_120_1,designate_inspector).
legal_moment_condition(lm_c396_2026_norm_120_1,none).
legal_moment_part_of_agreement(lm_c396_2026_norm_120_1,contrato_ocs_396_2026).
legal_relation_instance(c396_2026_norm_120_1,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,designate_inspector).
contract_source_unit(doc_ocs_396_2026,121,'13.cap.VI.','VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato;').
contract_source_location(doc_ocs_396_2026,121,[15]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_121,'CLÁUSULA DÉCIMA TERCEIRA – OBRIGAÇÕES DO BNDES – cap – VI.','VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato;').
clause_of(c396_2026_item_121,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_121,doc_ocs_396_2026,paragraphs([121])).
contract_provenance_page(c396_2026_item_121,doc_ocs_396_2026,pages([15])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_121_1,'CLÁUSULA DÉCIMA TERCEIRA – OBRIGAÇÕES DO BNDES – cap – VI.','VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato;').
clause_of(c396_2026_norm_121_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_121_1,doc_ocs_396_2026,paragraphs([121])).
contract_provenance_page(c396_2026_norm_121_1,doc_ocs_396_2026,pages([15])).
document_unit_parent(c396_2026_norm_121_1,c396_2026_item_121).
contract_legal_relation(c396_2026_norm_121_1,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,designate_acceptance_committee,none,general).
contract_action_target(c396_2026_norm_121_1,designate_acceptance_committee,contract_management).
instance_of(lm_c396_2026_norm_121_1,duty_to_act).
instance_of(lm_c396_2026_norm_121_1,sc_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_121_1,c396_2026_norm_121_1).
legal_moment_bearer(lm_c396_2026_norm_121_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c396_2026_norm_121_1,designate_acceptance_committee).
legal_moment_condition(lm_c396_2026_norm_121_1,none).
legal_moment_part_of_agreement(lm_c396_2026_norm_121_1,contrato_ocs_396_2026).
legal_relation_instance(c396_2026_norm_121_1,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,designate_acceptance_committee).
contract_source_unit(doc_ocs_396_2026,122,'13.cap.VII.','VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
contract_source_location(doc_ocs_396_2026,122,[15]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_122,'CLÁUSULA DÉCIMA TERCEIRA – OBRIGAÇÕES DO BNDES – cap – VII.','VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
clause_of(c396_2026_item_122,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_122,doc_ocs_396_2026,paragraphs([122])).
contract_provenance_page(c396_2026_item_122,doc_ocs_396_2026,pages([15])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_122_1,'CLÁUSULA DÉCIMA TERCEIRA – OBRIGAÇÕES DO BNDES – cap – VII.','VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
clause_of(c396_2026_norm_122_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_122_1,doc_ocs_396_2026,paragraphs([122])).
contract_provenance_page(c396_2026_norm_122_1,doc_ocs_396_2026,pages([15])).
document_unit_parent(c396_2026_norm_122_1,c396_2026_item_122).
contract_legal_relation(c396_2026_norm_122_1,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,provide_access_to_ethics_integrity_and_security_policies,if_customer_manager_requested,general).
contract_action_target(c396_2026_norm_122_1,provide_access_to_ethics_integrity_and_security_policies,customer_policies).
instance_of(lm_c396_2026_norm_122_1,duty_to_act).
instance_of(lm_c396_2026_norm_122_1,sc_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_122_1,c396_2026_norm_122_1).
legal_moment_bearer(lm_c396_2026_norm_122_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c396_2026_norm_122_1,provide_access_to_ethics_integrity_and_security_policies).
legal_moment_condition(lm_c396_2026_norm_122_1,if_customer_manager_requested).
legal_moment_part_of_agreement(lm_c396_2026_norm_122_1,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,123,'13.cap.VIII.','VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
contract_source_location(doc_ocs_396_2026,123,[15]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_123,'CLÁUSULA DÉCIMA TERCEIRA – OBRIGAÇÕES DO BNDES – cap – VIII.','VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
clause_of(c396_2026_item_123,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_123,doc_ocs_396_2026,paragraphs([123])).
contract_provenance_page(c396_2026_item_123,doc_ocs_396_2026,pages([15])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_123_1,'CLÁUSULA DÉCIMA TERCEIRA – OBRIGAÇÕES DO BNDES – cap – VIII.','VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
clause_of(c396_2026_norm_123_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_123_1,doc_ocs_396_2026,paragraphs([123])).
contract_provenance_page(c396_2026_norm_123_1,doc_ocs_396_2026,pages([15])).
document_unit_parent(c396_2026_norm_123_1,c396_2026_item_123).
contract_legal_relation(c396_2026_norm_123_1,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,provide_information_needed_for_services,none,general).
contract_action_target(c396_2026_norm_123_1,provide_information_needed_for_services,contract_execution).
instance_of(lm_c396_2026_norm_123_1,duty_to_act).
instance_of(lm_c396_2026_norm_123_1,sc_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_123_1,c396_2026_norm_123_1).
legal_moment_bearer(lm_c396_2026_norm_123_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c396_2026_norm_123_1,provide_information_needed_for_services).
legal_moment_condition(lm_c396_2026_norm_123_1,none).
legal_moment_part_of_agreement(lm_c396_2026_norm_123_1,contrato_ocs_396_2026).
legal_relation_instance(c396_2026_norm_123_1,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,provide_information_needed_for_services).
contract_source_unit(doc_ocs_396_2026,124,'13.cap.IX.','IX. comunicar ao CONTRATADO, por escrito:').
contract_source_location(doc_ocs_396_2026,124,[15]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_124,'CLÁUSULA DÉCIMA TERCEIRA – OBRIGAÇÕES DO BNDES – cap – IX.','IX. comunicar ao CONTRATADO, por escrito:').
clause_of(c396_2026_item_124,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_124,doc_ocs_396_2026,paragraphs([124])).
contract_provenance_page(c396_2026_item_124,doc_ocs_396_2026,pages([15])).
contract_source_unit(doc_ocs_396_2026,125,'13.cap.10','a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato;').
contract_source_location(doc_ocs_396_2026,125,[15]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_125,'CLÁUSULA DÉCIMA TERCEIRA – OBRIGAÇÕES DO BNDES – cap – a)','a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato;').
clause_of(c396_2026_item_125,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_125,doc_ocs_396_2026,paragraphs([125])).
contract_provenance_page(c396_2026_item_125,doc_ocs_396_2026,pages([15])).
contract_source_unit(doc_ocs_396_2026,126,'13.cap.11','b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e').
contract_source_location(doc_ocs_396_2026,126,[15]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_126,'CLÁUSULA DÉCIMA TERCEIRA – OBRIGAÇÕES DO BNDES – cap – b)','b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e').
clause_of(c396_2026_item_126,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_126,doc_ocs_396_2026,paragraphs([126])).
contract_provenance_page(c396_2026_item_126,doc_ocs_396_2026,pages([15])).
contract_source_unit(doc_ocs_396_2026,127,'13.cap.12','c) a aplicação de eventual penalidade, nos termos deste Contrato.').
contract_source_location(doc_ocs_396_2026,127,[15]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_127,'CLÁUSULA DÉCIMA TERCEIRA – OBRIGAÇÕES DO BNDES – cap – c)','c) a aplicação de eventual penalidade, nos termos deste Contrato.').
clause_of(c396_2026_item_127,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_127,doc_ocs_396_2026,paragraphs([127])).
contract_provenance_page(c396_2026_item_127,doc_ocs_396_2026,pages([15])).
contract_source_unit(doc_ocs_396_2026,128,'14.cap','CLÁUSULA DÉCIMA QUARTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça, etnia ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e/ou de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, ou, ainda, de outros que caracterizem assédio moral ou sexual, violência contra a mulher, idoso ou pessoa com deficiência ou importem em crime contra o meio ambiente ou proveito criminoso da prostituição.').
contract_source_location(doc_ocs_396_2026,128,[15,16]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_128,'CLÁUSULA DÉCIMA QUARTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','CLÁUSULA DÉCIMA QUARTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça, etnia ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e/ou de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, ou, ainda, de outros que caracterizem assédio moral ou sexual, violência contra a mulher, idoso ou pessoa com deficiência ou importem em crime contra o meio ambiente ou proveito criminoso da prostituição.').
clause_of(c396_2026_item_128,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_128,doc_ocs_396_2026,paragraphs([128])).
contract_provenance_page(c396_2026_item_128,doc_ocs_396_2026,pages([15,16])).
contract_source_unit(doc_ocs_396_2026,129,'14.Parágrafo Primeiro','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
contract_source_location(doc_ocs_396_2026,129,[16]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_129,'CLÁUSULA DÉCIMA QUARTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA – Parágrafo Primeiro','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
clause_of(c396_2026_item_129,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_129,doc_ocs_396_2026,paragraphs([129])).
contract_provenance_page(c396_2026_item_129,doc_ocs_396_2026,pages([16])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_129_1,'CLÁUSULA DÉCIMA QUARTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA – Parágrafo Primeiro','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
clause_of(c396_2026_norm_129_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_129_1,doc_ocs_396_2026,paragraphs([129])).
contract_provenance_page(c396_2026_norm_129_1,doc_ocs_396_2026,pages([16])).
document_unit_parent(c396_2026_norm_129_1,c396_2026_item_129).
contract_legal_relation(c396_2026_norm_129_1,power,banco_nacional_de_desenvolvimento_economico_e_social_bndes,suspend_execution_pending_reparation_or_rehabilitation,if_sanction_or_conviction,general).
contract_action_target(c396_2026_norm_129_1,suspend_execution_pending_reparation_or_rehabilitation,contract_execution).
instance_of(lm_c396_2026_norm_129_1,power).
instance_of(lm_c396_2026_norm_129_1,sc_entitlement).
legal_moment_source(lm_c396_2026_norm_129_1,c396_2026_norm_129_1).
legal_moment_bearer(lm_c396_2026_norm_129_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c396_2026_norm_129_1,suspend_execution_pending_reparation_or_rehabilitation).
legal_moment_condition(lm_c396_2026_norm_129_1,if_sanction_or_conviction).
legal_moment_part_of_agreement(lm_c396_2026_norm_129_1,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,130,'14.Parágrafo Segundo','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
contract_source_location(doc_ocs_396_2026,130,[16]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_130,'CLÁUSULA DÉCIMA QUARTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA – Parágrafo Segundo','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
clause_of(c396_2026_item_130,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_130,doc_ocs_396_2026,paragraphs([130])).
contract_provenance_page(c396_2026_item_130,doc_ocs_396_2026,pages([16])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_130_1,'CLÁUSULA DÉCIMA QUARTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA – Parágrafo Segundo','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
clause_of(c396_2026_norm_130_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_130_1,doc_ocs_396_2026,paragraphs([130])).
contract_provenance_page(c396_2026_norm_130_1,doc_ocs_396_2026,pages([16])).
document_unit_parent(c396_2026_norm_130_1,c396_2026_item_130).
contract_legal_relation(c396_2026_norm_130_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,provide_declaration_of_qualification,if_requested,general).
contract_action_target(c396_2026_norm_130_1,provide_declaration_of_qualification,qualification).
instance_of(lm_c396_2026_norm_130_1,duty_to_act).
instance_of(lm_c396_2026_norm_130_1,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_130_1,c396_2026_norm_130_1).
legal_moment_bearer(lm_c396_2026_norm_130_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_130_1,provide_declaration_of_qualification).
legal_moment_condition(lm_c396_2026_norm_130_1,if_requested).
legal_moment_part_of_agreement(lm_c396_2026_norm_130_1,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,131,'15.cap','CLÁUSULA DÉCIMA QUINTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
contract_source_location(doc_ocs_396_2026,131,[16]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_131,'CLÁUSULA DÉCIMA QUINTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','CLÁUSULA DÉCIMA QUINTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
clause_of(c396_2026_item_131,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_131,doc_ocs_396_2026,paragraphs([131])).
contract_provenance_page(c396_2026_item_131,doc_ocs_396_2026,pages([16])).
contract_source_unit(doc_ocs_396_2026,132,'15.Parágrafo Primeiro','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
contract_source_location(doc_ocs_396_2026,132,[16]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_132,'CLÁUSULA DÉCIMA QUINTA – CESSÃO DE CONTRATO OU DE CRÉDITO, – Parágrafo Primeiro','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
clause_of(c396_2026_item_132,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_132,doc_ocs_396_2026,paragraphs([132])).
contract_provenance_page(c396_2026_item_132,doc_ocs_396_2026,pages([16])).
contract_source_unit(doc_ocs_396_2026,133,'15.Parágrafo Primeiro.I.','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
contract_source_location(doc_ocs_396_2026,133,[16]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_133,'CLÁUSULA DÉCIMA QUINTA – CESSÃO DE CONTRATO OU DE CRÉDITO, – Parágrafo Primeiro – I.','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
clause_of(c396_2026_item_133,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_133,doc_ocs_396_2026,paragraphs([133])).
contract_provenance_page(c396_2026_item_133,doc_ocs_396_2026,pages([16])).
contract_source_unit(doc_ocs_396_2026,134,'15.Parágrafo Primeiro.II.','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
contract_source_location(doc_ocs_396_2026,134,[16]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_134,'CLÁUSULA DÉCIMA QUINTA – CESSÃO DE CONTRATO OU DE CRÉDITO, – Parágrafo Primeiro – II.','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
clause_of(c396_2026_item_134,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_134,doc_ocs_396_2026,paragraphs([134])).
contract_provenance_page(c396_2026_item_134,doc_ocs_396_2026,pages([16])).
contract_source_unit(doc_ocs_396_2026,135,'15.Parágrafo Segundo','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo, por conseguinte, jus ao recebimento dos créditos dele decorrentes.').
contract_source_location(doc_ocs_396_2026,135,[16]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_135,'CLÁUSULA DÉCIMA QUINTA – CESSÃO DE CONTRATO OU DE CRÉDITO, – Parágrafo Segundo','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo, por conseguinte, jus ao recebimento dos créditos dele decorrentes.').
clause_of(c396_2026_item_135,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_135,doc_ocs_396_2026,paragraphs([135])).
contract_provenance_page(c396_2026_item_135,doc_ocs_396_2026,pages([16])).
contract_source_unit(doc_ocs_396_2026,136,'15.Parágrafo Terceiro','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
contract_source_location(doc_ocs_396_2026,136,[16]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_136,'CLÁUSULA DÉCIMA QUINTA – CESSÃO DE CONTRATO OU DE CRÉDITO, – Parágrafo Terceiro','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
clause_of(c396_2026_item_136,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_136,doc_ocs_396_2026,paragraphs([136])).
contract_provenance_page(c396_2026_item_136,doc_ocs_396_2026,pages([16])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_136_1,'CLÁUSULA DÉCIMA QUINTA – CESSÃO DE CONTRATO OU DE CRÉDITO, – Parágrafo Terceiro','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
clause_of(c396_2026_norm_136_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_136_1,doc_ocs_396_2026,paragraphs([136])).
contract_provenance_page(c396_2026_norm_136_1,doc_ocs_396_2026,pages([16])).
document_unit_parent(c396_2026_norm_136_1,c396_2026_item_136).
contract_legal_relation(c396_2026_norm_136_1,duty_to_omit,tecnetworking_servicos_e_solucoes_em_ti_ltda,subcontract_contract_object,none,general).
contract_action_target(c396_2026_norm_136_1,subcontract_contract_object,contracted_services).
instance_of(lm_c396_2026_norm_136_1,duty_to_omit).
instance_of(lm_c396_2026_norm_136_1,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_136_1,c396_2026_norm_136_1).
legal_moment_bearer(lm_c396_2026_norm_136_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_136_1,subcontract_contract_object).
legal_moment_condition(lm_c396_2026_norm_136_1,none).
legal_moment_part_of_agreement(lm_c396_2026_norm_136_1,contrato_ocs_396_2026).
legal_relation_instance(c396_2026_norm_136_1,duty_to_omit,tecnetworking_servicos_e_solucoes_em_ti_ltda,subcontract_contract_object).
contract_source_unit(doc_ocs_396_2026,137,'16.cap','CLÁUSULA DÉCIMA SEXTA – PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
contract_source_location(doc_ocs_396_2026,137,[17]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_137,'CLÁUSULA DÉCIMA SEXTA – PENALIDADES','CLÁUSULA DÉCIMA SEXTA – PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
clause_of(c396_2026_item_137,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_137,doc_ocs_396_2026,paragraphs([137])).
contract_provenance_page(c396_2026_item_137,doc_ocs_396_2026,pages([17])).
contract_source_unit(doc_ocs_396_2026,138,'16.cap.I.','I. advertência;').
contract_source_location(doc_ocs_396_2026,138,[17]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_138,'CLÁUSULA DÉCIMA SEXTA – PENALIDADES – cap – I.','I. advertência;').
clause_of(c396_2026_item_138,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_138,doc_ocs_396_2026,paragraphs([138])).
contract_provenance_page(c396_2026_item_138,doc_ocs_396_2026,pages([17])).
contract_source_unit(doc_ocs_396_2026,139,'16.cap.II.','II. multa, de acordo com o Anexo I (Termo de Referência); e').
contract_source_location(doc_ocs_396_2026,139,[17]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_139,'CLÁUSULA DÉCIMA SEXTA – PENALIDADES – cap – II.','II. multa, de acordo com o Anexo I (Termo de Referência); e').
clause_of(c396_2026_item_139,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_139,doc_ocs_396_2026,paragraphs([139])).
contract_provenance_page(c396_2026_item_139,doc_ocs_396_2026,pages([17])).
contract_source_unit(doc_ocs_396_2026,140,'16.cap.III.','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
contract_source_location(doc_ocs_396_2026,140,[17]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_140,'CLÁUSULA DÉCIMA SEXTA – PENALIDADES – cap – III.','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
clause_of(c396_2026_item_140,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_140,doc_ocs_396_2026,paragraphs([140])).
contract_provenance_page(c396_2026_item_140,doc_ocs_396_2026,pages([17])).
contract_source_unit(doc_ocs_396_2026,141,'16.Parágrafo Primeiro','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location(doc_ocs_396_2026,141,[17]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_141,'CLÁUSULA DÉCIMA SEXTA – PENALIDADES – Parágrafo Primeiro','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of(c396_2026_item_141,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_141,doc_ocs_396_2026,paragraphs([141])).
contract_provenance_page(c396_2026_item_141,doc_ocs_396_2026,pages([17])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_141_1,'CLÁUSULA DÉCIMA SEXTA – PENALIDADES – Parágrafo Primeiro','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of(c396_2026_norm_141_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_141_1,doc_ocs_396_2026,paragraphs([141])).
contract_provenance_page(c396_2026_norm_141_1,doc_ocs_396_2026,pages([17])).
document_unit_parent(c396_2026_norm_141_1,c396_2026_item_141).
contract_legal_relation(c396_2026_norm_141_1,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,apply_penalties_according_to_regulation,if_penalty_applied,general).
contract_action_target(c396_2026_norm_141_1,apply_penalties_according_to_regulation,contract_execution).
instance_of(lm_c396_2026_norm_141_1,duty_to_act).
instance_of(lm_c396_2026_norm_141_1,sc_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_141_1,c396_2026_norm_141_1).
legal_moment_bearer(lm_c396_2026_norm_141_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c396_2026_norm_141_1,apply_penalties_according_to_regulation).
legal_moment_condition(lm_c396_2026_norm_141_1,if_penalty_applied).
legal_moment_part_of_agreement(lm_c396_2026_norm_141_1,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,142,'16.Parágrafo Segundo','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location(doc_ocs_396_2026,142,[17]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_142,'CLÁUSULA DÉCIMA SEXTA – PENALIDADES – Parágrafo Segundo','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of(c396_2026_item_142,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_142,doc_ocs_396_2026,paragraphs([142])).
contract_provenance_page(c396_2026_item_142,doc_ocs_396_2026,pages([17])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_142_1,'CLÁUSULA DÉCIMA SEXTA – PENALIDADES – Parágrafo Segundo','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of(c396_2026_norm_142_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_142_1,doc_ocs_396_2026,paragraphs([142])).
contract_provenance_page(c396_2026_norm_142_1,doc_ocs_396_2026,pages([17])).
document_unit_parent(c396_2026_norm_142_1,c396_2026_item_142).
contract_legal_relation(c396_2026_norm_142_1,permission_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,request_reconsideration_or_appeal,if_penalty_applied,general).
contract_action_target(c396_2026_norm_142_1,request_reconsideration_or_appeal,administrative_penalty).
instance_of(lm_c396_2026_norm_142_1,permission_to_act).
instance_of(lm_c396_2026_norm_142_1,hsp_entitlement).
legal_moment_source(lm_c396_2026_norm_142_1,c396_2026_norm_142_1).
legal_moment_bearer(lm_c396_2026_norm_142_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_142_1,request_reconsideration_or_appeal).
legal_moment_condition(lm_c396_2026_norm_142_1,if_penalty_applied).
legal_moment_part_of_agreement(lm_c396_2026_norm_142_1,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,143,'16.Parágrafo Terceiro','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
contract_source_location(doc_ocs_396_2026,143,[17]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_143,'CLÁUSULA DÉCIMA SEXTA – PENALIDADES – Parágrafo Terceiro','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
clause_of(c396_2026_item_143,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_143,doc_ocs_396_2026,paragraphs([143])).
contract_provenance_page(c396_2026_item_143,doc_ocs_396_2026,pages([17])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_143_1,'CLÁUSULA DÉCIMA SEXTA – PENALIDADES – Parágrafo Terceiro','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
clause_of(c396_2026_norm_143_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_143_1,doc_ocs_396_2026,paragraphs([143])).
contract_provenance_page(c396_2026_norm_143_1,doc_ocs_396_2026,pages([17])).
document_unit_parent(c396_2026_norm_143_1,c396_2026_item_143).
contract_legal_relation(c396_2026_norm_143_1,power,banco_nacional_de_desenvolvimento_economico_e_social_bndes,terminate_despite_penalty,if_termination_requirements,general).
contract_action_target(c396_2026_norm_143_1,terminate_despite_penalty,contract).
instance_of(lm_c396_2026_norm_143_1,power).
instance_of(lm_c396_2026_norm_143_1,sc_entitlement).
legal_moment_source(lm_c396_2026_norm_143_1,c396_2026_norm_143_1).
legal_moment_bearer(lm_c396_2026_norm_143_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c396_2026_norm_143_1,terminate_despite_penalty).
legal_moment_condition(lm_c396_2026_norm_143_1,if_termination_requirements).
legal_moment_part_of_agreement(lm_c396_2026_norm_143_1,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,144,'16.Parágrafo Quarto','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
contract_source_location(doc_ocs_396_2026,144,[17]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_144,'CLÁUSULA DÉCIMA SEXTA – PENALIDADES – Parágrafo Quarto','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
clause_of(c396_2026_item_144,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_144,doc_ocs_396_2026,paragraphs([144])).
contract_provenance_page(c396_2026_item_144,doc_ocs_396_2026,pages([17])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_144_1,'CLÁUSULA DÉCIMA SEXTA – PENALIDADES – Parágrafo Quarto','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
clause_of(c396_2026_norm_144_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_144_1,doc_ocs_396_2026,paragraphs([144])).
contract_provenance_page(c396_2026_norm_144_1,doc_ocs_396_2026,pages([17])).
document_unit_parent(c396_2026_norm_144_1,c396_2026_item_144).
contract_legal_relation(c396_2026_norm_144_1,permission_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,combine_fine_with_other_penalties,if_penalties_applied,general).
contract_action_target(c396_2026_norm_144_1,combine_fine_with_other_penalties,administrative_penalty).
instance_of(lm_c396_2026_norm_144_1,permission_to_act).
instance_of(lm_c396_2026_norm_144_1,sc_entitlement).
legal_moment_source(lm_c396_2026_norm_144_1,c396_2026_norm_144_1).
legal_moment_bearer(lm_c396_2026_norm_144_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c396_2026_norm_144_1,combine_fine_with_other_penalties).
legal_moment_condition(lm_c396_2026_norm_144_1,if_penalties_applied).
legal_moment_part_of_agreement(lm_c396_2026_norm_144_1,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,145,'16.Parágrafo Quinto','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
contract_source_location(doc_ocs_396_2026,145,[17]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_145,'CLÁUSULA DÉCIMA SEXTA – PENALIDADES – Parágrafo Quinto','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
clause_of(c396_2026_item_145,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_145,doc_ocs_396_2026,paragraphs([145])).
contract_provenance_page(c396_2026_item_145,doc_ocs_396_2026,pages([17])).
contract_source_unit(doc_ocs_396_2026,146,'16.Parágrafo Sexto','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se-ão os termos da Lei nº 12.846/2013.').
contract_source_location(doc_ocs_396_2026,146,[17]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_146,'CLÁUSULA DÉCIMA SEXTA – PENALIDADES – Parágrafo Sexto','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se-ão os termos da Lei nº 12.846/2013.').
clause_of(c396_2026_item_146,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_146,doc_ocs_396_2026,paragraphs([146])).
contract_provenance_page(c396_2026_item_146,doc_ocs_396_2026,pages([17])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_146_1,'CLÁUSULA DÉCIMA SEXTA – PENALIDADES – Parágrafo Sexto','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se-ão os termos da Lei nº 12.846/2013.').
clause_of(c396_2026_norm_146_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_146_1,doc_ocs_396_2026,paragraphs([146])).
contract_provenance_page(c396_2026_norm_146_1,doc_ocs_396_2026,pages([17])).
document_unit_parent(c396_2026_norm_146_1,c396_2026_item_146).
contract_legal_relation(c396_2026_norm_146_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,observe_anticorruption_law,if_harmful_act,general).
contract_action_target(c396_2026_norm_146_1,observe_anticorruption_law,contract_execution).
instance_of(lm_c396_2026_norm_146_1,duty_to_act).
instance_of(lm_c396_2026_norm_146_1,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_146_1,c396_2026_norm_146_1).
legal_moment_bearer(lm_c396_2026_norm_146_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_146_1,observe_anticorruption_law).
legal_moment_condition(lm_c396_2026_norm_146_1,if_harmful_act).
legal_moment_part_of_agreement(lm_c396_2026_norm_146_1,contrato_ocs_396_2026).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_146_2,'CLÁUSULA DÉCIMA SEXTA – PENALIDADES – Parágrafo Sexto','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se-ão os termos da Lei nº 12.846/2013.').
clause_of(c396_2026_norm_146_2,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_146_2,doc_ocs_396_2026,paragraphs([146])).
contract_provenance_page(c396_2026_norm_146_2,doc_ocs_396_2026,pages([17])).
document_unit_parent(c396_2026_norm_146_2,c396_2026_item_146).
contract_legal_relation(c396_2026_norm_146_2,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,observe_anticorruption_law,if_harmful_act,general).
contract_action_target(c396_2026_norm_146_2,observe_anticorruption_law,contract_execution).
instance_of(lm_c396_2026_norm_146_2,duty_to_act).
instance_of(lm_c396_2026_norm_146_2,sc_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_146_2,c396_2026_norm_146_2).
legal_moment_bearer(lm_c396_2026_norm_146_2,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c396_2026_norm_146_2,observe_anticorruption_law).
legal_moment_condition(lm_c396_2026_norm_146_2,if_harmful_act).
legal_moment_part_of_agreement(lm_c396_2026_norm_146_2,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,147,'16.Parágrafo Sétimo','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
contract_source_location(doc_ocs_396_2026,147,[17]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_147,'CLÁUSULA DÉCIMA SEXTA – PENALIDADES – Parágrafo Sétimo','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
clause_of(c396_2026_item_147,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_147,doc_ocs_396_2026,paragraphs([147])).
contract_provenance_page(c396_2026_item_147,doc_ocs_396_2026,pages([17])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_147_1,'CLÁUSULA DÉCIMA SEXTA – PENALIDADES – Parágrafo Sétimo','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
clause_of(c396_2026_norm_147_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_147_1,doc_ocs_396_2026,paragraphs([147])).
contract_provenance_page(c396_2026_norm_147_1,doc_ocs_396_2026,pages([17])).
document_unit_parent(c396_2026_norm_147_1,c396_2026_item_147).
contract_legal_relation(c396_2026_norm_147_1,permission_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,apply_penalties_despite_conduct_adjustment_agreement,if_applicable_penalties,general).
contract_action_target(c396_2026_norm_147_1,apply_penalties_despite_conduct_adjustment_agreement,administrative_penalty).
instance_of(lm_c396_2026_norm_147_1,permission_to_act).
instance_of(lm_c396_2026_norm_147_1,sc_entitlement).
legal_moment_source(lm_c396_2026_norm_147_1,c396_2026_norm_147_1).
legal_moment_bearer(lm_c396_2026_norm_147_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c396_2026_norm_147_1,apply_penalties_despite_conduct_adjustment_agreement).
legal_moment_condition(lm_c396_2026_norm_147_1,if_applicable_penalties).
legal_moment_part_of_agreement(lm_c396_2026_norm_147_1,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,148,'16.Parágrafo Oitavo','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
contract_source_location(doc_ocs_396_2026,148,[18]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_148,'CLÁUSULA DÉCIMA SEXTA – PENALIDADES – Parágrafo Oitavo','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
clause_of(c396_2026_item_148,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_148,doc_ocs_396_2026,paragraphs([148])).
contract_provenance_page(c396_2026_item_148,doc_ocs_396_2026,pages([18])).
contract_source_unit(doc_ocs_396_2026,149,'16.Parágrafo Oitavo.I.','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
contract_source_location(doc_ocs_396_2026,149,[18]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_149,'CLÁUSULA DÉCIMA SEXTA – PENALIDADES – Parágrafo Oitavo – I.','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
clause_of(c396_2026_item_149,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_149,doc_ocs_396_2026,paragraphs([149])).
contract_provenance_page(c396_2026_item_149,doc_ocs_396_2026,pages([18])).
contract_source_unit(doc_ocs_396_2026,150,'16.Parágrafo Oitavo.II.','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
contract_source_location(doc_ocs_396_2026,150,[18]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_150,'CLÁUSULA DÉCIMA SEXTA – PENALIDADES – Parágrafo Oitavo – II.','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
clause_of(c396_2026_item_150,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_150,doc_ocs_396_2026,paragraphs([150])).
contract_provenance_page(c396_2026_item_150,doc_ocs_396_2026,pages([18])).
contract_source_unit(doc_ocs_396_2026,151,'16.Parágrafo Oitavo.III.','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
contract_source_location(doc_ocs_396_2026,151,[18]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_151,'CLÁUSULA DÉCIMA SEXTA – PENALIDADES – Parágrafo Oitavo – III.','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
clause_of(c396_2026_item_151,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_151,doc_ocs_396_2026,paragraphs([151])).
contract_provenance_page(c396_2026_item_151,doc_ocs_396_2026,pages([18])).
contract_source_unit(doc_ocs_396_2026,152,'17.cap','CLÁUSULA DÉCIMA SÉTIMA – ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
contract_source_location(doc_ocs_396_2026,152,[18]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_152,'CLÁUSULA DÉCIMA SÉTIMA – ALTERAÇÕES CONTRATUAIS','CLÁUSULA DÉCIMA SÉTIMA – ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
clause_of(c396_2026_item_152,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_152,doc_ocs_396_2026,paragraphs([152])).
contract_provenance_page(c396_2026_item_152,doc_ocs_396_2026,pages([18])).
contract_source_unit(doc_ocs_396_2026,153,'17.cap.I.','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
contract_source_location(doc_ocs_396_2026,153,[18]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_153,'CLÁUSULA DÉCIMA SÉTIMA – ALTERAÇÕES CONTRATUAIS – cap – I.','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
clause_of(c396_2026_item_153,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_153,doc_ocs_396_2026,paragraphs([153])).
contract_provenance_page(c396_2026_item_153,doc_ocs_396_2026,pages([18])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_153_1,'CLÁUSULA DÉCIMA SÉTIMA – ALTERAÇÕES CONTRATUAIS – cap – I.','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
clause_of(c396_2026_norm_153_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_153_1,doc_ocs_396_2026,paragraphs([153])).
contract_provenance_page(c396_2026_norm_153_1,doc_ocs_396_2026,pages([18])).
document_unit_parent(c396_2026_norm_153_1,c396_2026_item_153).
contract_legal_relation(c396_2026_norm_153_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,preserve_economic_financial_balance_on_amendment,if_amendment,general).
contract_action_target(c396_2026_norm_153_1,preserve_economic_financial_balance_on_amendment,contract).
instance_of(lm_c396_2026_norm_153_1,duty_to_act).
instance_of(lm_c396_2026_norm_153_1,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_153_1,c396_2026_norm_153_1).
legal_moment_bearer(lm_c396_2026_norm_153_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_153_1,preserve_economic_financial_balance_on_amendment).
legal_moment_condition(lm_c396_2026_norm_153_1,if_amendment).
legal_moment_part_of_agreement(lm_c396_2026_norm_153_1,contrato_ocs_396_2026).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_153_2,'CLÁUSULA DÉCIMA SÉTIMA – ALTERAÇÕES CONTRATUAIS – cap – I.','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
clause_of(c396_2026_norm_153_2,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_153_2,doc_ocs_396_2026,paragraphs([153])).
contract_provenance_page(c396_2026_norm_153_2,doc_ocs_396_2026,pages([18])).
document_unit_parent(c396_2026_norm_153_2,c396_2026_item_153).
contract_legal_relation(c396_2026_norm_153_2,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,preserve_economic_financial_balance_on_amendment,if_amendment,general).
contract_action_target(c396_2026_norm_153_2,preserve_economic_financial_balance_on_amendment,contract).
instance_of(lm_c396_2026_norm_153_2,duty_to_act).
instance_of(lm_c396_2026_norm_153_2,sc_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_153_2,c396_2026_norm_153_2).
legal_moment_bearer(lm_c396_2026_norm_153_2,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c396_2026_norm_153_2,preserve_economic_financial_balance_on_amendment).
legal_moment_condition(lm_c396_2026_norm_153_2,if_amendment).
legal_moment_part_of_agreement(lm_c396_2026_norm_153_2,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,154,'17.cap.II.','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
contract_source_location(doc_ocs_396_2026,154,[18]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_154,'CLÁUSULA DÉCIMA SÉTIMA – ALTERAÇÕES CONTRATUAIS – cap – II.','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
clause_of(c396_2026_item_154,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_154,doc_ocs_396_2026,paragraphs([154])).
contract_provenance_page(c396_2026_item_154,doc_ocs_396_2026,pages([18])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_154_1,'CLÁUSULA DÉCIMA SÉTIMA – ALTERAÇÕES CONTRATUAIS – cap – II.','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
clause_of(c396_2026_norm_154_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_154_1,doc_ocs_396_2026,paragraphs([154])).
contract_provenance_page(c396_2026_norm_154_1,doc_ocs_396_2026,pages([18])).
document_unit_parent(c396_2026_norm_154_1,c396_2026_item_154).
contract_legal_relation(c396_2026_norm_154_1,duty_to_omit,tecnetworking_servicos_e_solucoes_em_ti_ltda,modify_essential_object_or_conditions,none,general).
contract_action_target(c396_2026_norm_154_1,modify_essential_object_or_conditions,contract).
instance_of(lm_c396_2026_norm_154_1,duty_to_omit).
instance_of(lm_c396_2026_norm_154_1,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_154_1,c396_2026_norm_154_1).
legal_moment_bearer(lm_c396_2026_norm_154_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_154_1,modify_essential_object_or_conditions).
legal_moment_condition(lm_c396_2026_norm_154_1,none).
legal_moment_part_of_agreement(lm_c396_2026_norm_154_1,contrato_ocs_396_2026).
legal_relation_instance(c396_2026_norm_154_1,duty_to_omit,tecnetworking_servicos_e_solucoes_em_ti_ltda,modify_essential_object_or_conditions).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_154_2,'CLÁUSULA DÉCIMA SÉTIMA – ALTERAÇÕES CONTRATUAIS – cap – II.','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
clause_of(c396_2026_norm_154_2,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_154_2,doc_ocs_396_2026,paragraphs([154])).
contract_provenance_page(c396_2026_norm_154_2,doc_ocs_396_2026,pages([18])).
document_unit_parent(c396_2026_norm_154_2,c396_2026_item_154).
contract_legal_relation(c396_2026_norm_154_2,duty_to_omit,banco_nacional_de_desenvolvimento_economico_e_social_bndes,modify_essential_object_or_conditions,none,general).
contract_action_target(c396_2026_norm_154_2,modify_essential_object_or_conditions,contract).
instance_of(lm_c396_2026_norm_154_2,duty_to_omit).
instance_of(lm_c396_2026_norm_154_2,sc_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_154_2,c396_2026_norm_154_2).
legal_moment_bearer(lm_c396_2026_norm_154_2,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c396_2026_norm_154_2,modify_essential_object_or_conditions).
legal_moment_condition(lm_c396_2026_norm_154_2,none).
legal_moment_part_of_agreement(lm_c396_2026_norm_154_2,contrato_ocs_396_2026).
legal_relation_instance(c396_2026_norm_154_2,duty_to_omit,banco_nacional_de_desenvolvimento_economico_e_social_bndes,modify_essential_object_or_conditions).
contract_source_unit(doc_ocs_396_2026,155,'17.Parágrafo Primeiro','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
contract_source_location(doc_ocs_396_2026,155,[18]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_155,'CLÁUSULA DÉCIMA SÉTIMA – ALTERAÇÕES CONTRATUAIS – Parágrafo Primeiro','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
clause_of(c396_2026_item_155,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_155,doc_ocs_396_2026,paragraphs([155])).
contract_provenance_page(c396_2026_item_155,doc_ocs_396_2026,pages([18])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_155_1,'CLÁUSULA DÉCIMA SÉTIMA – ALTERAÇÕES CONTRATUAIS – Parágrafo Primeiro','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
clause_of(c396_2026_norm_155_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_155_1,doc_ocs_396_2026,paragraphs([155])).
contract_provenance_page(c396_2026_norm_155_1,doc_ocs_396_2026,pages([18])).
document_unit_parent(c396_2026_norm_155_1,c396_2026_item_155).
contract_legal_relation(c396_2026_norm_155_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,formalize_necessary_amendment,if_essential_for_execution_unless_justified_refusal,general).
contract_action_target(c396_2026_norm_155_1,formalize_necessary_amendment,contract).
instance_of(lm_c396_2026_norm_155_1,duty_to_act).
instance_of(lm_c396_2026_norm_155_1,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_155_1,c396_2026_norm_155_1).
legal_moment_bearer(lm_c396_2026_norm_155_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_155_1,formalize_necessary_amendment).
legal_moment_condition(lm_c396_2026_norm_155_1,if_essential_for_execution_unless_justified_refusal).
legal_moment_part_of_agreement(lm_c396_2026_norm_155_1,contrato_ocs_396_2026).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_155_2,'CLÁUSULA DÉCIMA SÉTIMA – ALTERAÇÕES CONTRATUAIS – Parágrafo Primeiro','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
clause_of(c396_2026_norm_155_2,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_155_2,doc_ocs_396_2026,paragraphs([155])).
contract_provenance_page(c396_2026_norm_155_2,doc_ocs_396_2026,pages([18])).
document_unit_parent(c396_2026_norm_155_2,c396_2026_item_155).
contract_legal_relation(c396_2026_norm_155_2,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,formalize_necessary_amendment,if_essential_for_execution_unless_justified_refusal,general).
contract_action_target(c396_2026_norm_155_2,formalize_necessary_amendment,contract).
instance_of(lm_c396_2026_norm_155_2,duty_to_act).
instance_of(lm_c396_2026_norm_155_2,sc_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_155_2,c396_2026_norm_155_2).
legal_moment_bearer(lm_c396_2026_norm_155_2,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c396_2026_norm_155_2,formalize_necessary_amendment).
legal_moment_condition(lm_c396_2026_norm_155_2,if_essential_for_execution_unless_justified_refusal).
legal_moment_part_of_agreement(lm_c396_2026_norm_155_2,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,156,'17.Parágrafo Segundo','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
contract_source_location(doc_ocs_396_2026,156,[18]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_156,'CLÁUSULA DÉCIMA SÉTIMA – ALTERAÇÕES CONTRATUAIS – Parágrafo Segundo','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
clause_of(c396_2026_item_156,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_156,doc_ocs_396_2026,paragraphs([156])).
contract_provenance_page(c396_2026_item_156,doc_ocs_396_2026,pages([18])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_156_1,'CLÁUSULA DÉCIMA SÉTIMA – ALTERAÇÕES CONTRATUAIS – Parágrafo Segundo','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
clause_of(c396_2026_norm_156_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_156_1,doc_ocs_396_2026,paragraphs([156])).
contract_provenance_page(c396_2026_norm_156_1,doc_ocs_396_2026,pages([18])).
document_unit_parent(c396_2026_norm_156_1,c396_2026_item_156).
contract_legal_relation(c396_2026_norm_156_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,compensate_damage_from_unjustified_refusal,if_damage_caused_by_unjustified_refusal,general).
contract_action_target(c396_2026_norm_156_1,compensate_damage_from_unjustified_refusal,contract).
instance_of(lm_c396_2026_norm_156_1,duty_to_act).
instance_of(lm_c396_2026_norm_156_1,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_156_1,c396_2026_norm_156_1).
legal_moment_bearer(lm_c396_2026_norm_156_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_156_1,compensate_damage_from_unjustified_refusal).
legal_moment_condition(lm_c396_2026_norm_156_1,if_damage_caused_by_unjustified_refusal).
legal_moment_part_of_agreement(lm_c396_2026_norm_156_1,contrato_ocs_396_2026).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_156_2,'CLÁUSULA DÉCIMA SÉTIMA – ALTERAÇÕES CONTRATUAIS – Parágrafo Segundo','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
clause_of(c396_2026_norm_156_2,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_156_2,doc_ocs_396_2026,paragraphs([156])).
contract_provenance_page(c396_2026_norm_156_2,doc_ocs_396_2026,pages([18])).
document_unit_parent(c396_2026_norm_156_2,c396_2026_item_156).
contract_legal_relation(c396_2026_norm_156_2,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,compensate_damage_from_unjustified_refusal,if_damage_caused_by_unjustified_refusal,general).
contract_action_target(c396_2026_norm_156_2,compensate_damage_from_unjustified_refusal,contract).
instance_of(lm_c396_2026_norm_156_2,duty_to_act).
instance_of(lm_c396_2026_norm_156_2,sc_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_156_2,c396_2026_norm_156_2).
legal_moment_bearer(lm_c396_2026_norm_156_2,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c396_2026_norm_156_2,compensate_damage_from_unjustified_refusal).
legal_moment_condition(lm_c396_2026_norm_156_2,if_damage_caused_by_unjustified_refusal).
legal_moment_part_of_agreement(lm_c396_2026_norm_156_2,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,157,'17.Parágrafo Terceiro','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
contract_source_location(doc_ocs_396_2026,157,[18]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_157,'CLÁUSULA DÉCIMA SÉTIMA – ALTERAÇÕES CONTRATUAIS – Parágrafo Terceiro','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
clause_of(c396_2026_item_157,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_157,doc_ocs_396_2026,paragraphs([157])).
contract_provenance_page(c396_2026_item_157,doc_ocs_396_2026,pages([18])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_157_1,'CLÁUSULA DÉCIMA SÉTIMA – ALTERAÇÕES CONTRATUAIS – Parágrafo Terceiro','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
clause_of(c396_2026_norm_157_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_157_1,doc_ocs_396_2026,paragraphs([157])).
contract_provenance_page(c396_2026_norm_157_1,doc_ocs_396_2026,pages([18])).
document_unit_parent(c396_2026_norm_157_1,c396_2026_item_157).
contract_legal_relation(c396_2026_norm_157_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,formalize_changes_by_addendum,if_amendment_except_permitted_alternatives,general).
contract_action_target(c396_2026_norm_157_1,formalize_changes_by_addendum,contract).
instance_of(lm_c396_2026_norm_157_1,duty_to_act).
instance_of(lm_c396_2026_norm_157_1,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_157_1,c396_2026_norm_157_1).
legal_moment_bearer(lm_c396_2026_norm_157_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_157_1,formalize_changes_by_addendum).
legal_moment_condition(lm_c396_2026_norm_157_1,if_amendment_except_permitted_alternatives).
legal_moment_part_of_agreement(lm_c396_2026_norm_157_1,contrato_ocs_396_2026).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_157_2,'CLÁUSULA DÉCIMA SÉTIMA – ALTERAÇÕES CONTRATUAIS – Parágrafo Terceiro','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
clause_of(c396_2026_norm_157_2,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_157_2,doc_ocs_396_2026,paragraphs([157])).
contract_provenance_page(c396_2026_norm_157_2,doc_ocs_396_2026,pages([18])).
document_unit_parent(c396_2026_norm_157_2,c396_2026_item_157).
contract_legal_relation(c396_2026_norm_157_2,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,formalize_changes_by_addendum,if_amendment_except_permitted_alternatives,general).
contract_action_target(c396_2026_norm_157_2,formalize_changes_by_addendum,contract).
instance_of(lm_c396_2026_norm_157_2,duty_to_act).
instance_of(lm_c396_2026_norm_157_2,sc_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_157_2,c396_2026_norm_157_2).
legal_moment_bearer(lm_c396_2026_norm_157_2,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c396_2026_norm_157_2,formalize_changes_by_addendum).
legal_moment_condition(lm_c396_2026_norm_157_2,if_amendment_except_permitted_alternatives).
legal_moment_part_of_agreement(lm_c396_2026_norm_157_2,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,158,'18.cap','CLÁUSULA DÉCIMA OITAVA – EXTINÇÃO DO CONTRATO O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
contract_source_location(doc_ocs_396_2026,158,[18]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_158,'CLÁUSULA DÉCIMA OITAVA – EXTINÇÃO DO CONTRATO','CLÁUSULA DÉCIMA OITAVA – EXTINÇÃO DO CONTRATO O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
clause_of(c396_2026_item_158,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_158,doc_ocs_396_2026,paragraphs([158])).
contract_provenance_page(c396_2026_item_158,doc_ocs_396_2026,pages([18])).
contract_source_unit(doc_ocs_396_2026,159,'18.cap.I.','I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
contract_source_location(doc_ocs_396_2026,159,[18,19]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_159,'CLÁUSULA DÉCIMA OITAVA – EXTINÇÃO DO CONTRATO – cap – I.','I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
clause_of(c396_2026_item_159,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_159,doc_ocs_396_2026,paragraphs([159])).
contract_provenance_page(c396_2026_item_159,doc_ocs_396_2026,pages([18,19])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_159_1,'CLÁUSULA DÉCIMA OITAVA – EXTINÇÃO DO CONTRATO – cap – I.','I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
clause_of(c396_2026_norm_159_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_159_1,doc_ocs_396_2026,paragraphs([159])).
contract_provenance_page(c396_2026_norm_159_1,doc_ocs_396_2026,pages([18,19])).
document_unit_parent(c396_2026_norm_159_1,c396_2026_item_159).
contract_legal_relation(c396_2026_norm_159_1,permission_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,terminate_by_mutual_agreement,if_written_customer_authorization_and_notice,general).
contract_action_target(c396_2026_norm_159_1,terminate_by_mutual_agreement,contract).
instance_of(lm_c396_2026_norm_159_1,permission_to_act).
instance_of(lm_c396_2026_norm_159_1,hsp_entitlement).
legal_moment_source(lm_c396_2026_norm_159_1,c396_2026_norm_159_1).
legal_moment_bearer(lm_c396_2026_norm_159_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_159_1,terminate_by_mutual_agreement).
legal_moment_condition(lm_c396_2026_norm_159_1,if_written_customer_authorization_and_notice).
legal_moment_part_of_agreement(lm_c396_2026_norm_159_1,contrato_ocs_396_2026).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_159_2,'CLÁUSULA DÉCIMA OITAVA – EXTINÇÃO DO CONTRATO – cap – I.','I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
clause_of(c396_2026_norm_159_2,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_159_2,doc_ocs_396_2026,paragraphs([159])).
contract_provenance_page(c396_2026_norm_159_2,doc_ocs_396_2026,pages([18,19])).
document_unit_parent(c396_2026_norm_159_2,c396_2026_item_159).
contract_legal_relation(c396_2026_norm_159_2,permission_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,terminate_by_mutual_agreement,if_written_customer_authorization_and_notice,general).
contract_action_target(c396_2026_norm_159_2,terminate_by_mutual_agreement,contract).
instance_of(lm_c396_2026_norm_159_2,permission_to_act).
instance_of(lm_c396_2026_norm_159_2,sc_entitlement).
legal_moment_source(lm_c396_2026_norm_159_2,c396_2026_norm_159_2).
legal_moment_bearer(lm_c396_2026_norm_159_2,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c396_2026_norm_159_2,terminate_by_mutual_agreement).
legal_moment_condition(lm_c396_2026_norm_159_2,if_written_customer_authorization_and_notice).
legal_moment_part_of_agreement(lm_c396_2026_norm_159_2,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,160,'18.cap.II.','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
contract_source_location(doc_ocs_396_2026,160,[19]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_160,'CLÁUSULA DÉCIMA OITAVA – EXTINÇÃO DO CONTRATO – cap – II.','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
clause_of(c396_2026_item_160,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_160,doc_ocs_396_2026,paragraphs([160])).
contract_provenance_page(c396_2026_item_160,doc_ocs_396_2026,pages([19])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_160_1,'CLÁUSULA DÉCIMA OITAVA – EXTINÇÃO DO CONTRATO – cap – II.','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
clause_of(c396_2026_norm_160_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_160_1,doc_ocs_396_2026,paragraphs([160])).
contract_provenance_page(c396_2026_norm_160_1,doc_ocs_396_2026,pages([19])).
document_unit_parent(c396_2026_norm_160_1,c396_2026_item_160).
contract_legal_relation(c396_2026_norm_160_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,notify_defaulting_party_and_set_reasonable_deadline,if_default_and_no_fixed_deadline,general).
contract_action_target(c396_2026_norm_160_1,notify_defaulting_party_and_set_reasonable_deadline,contract).
instance_of(lm_c396_2026_norm_160_1,duty_to_act).
instance_of(lm_c396_2026_norm_160_1,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_160_1,c396_2026_norm_160_1).
legal_moment_bearer(lm_c396_2026_norm_160_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_160_1,notify_defaulting_party_and_set_reasonable_deadline).
legal_moment_condition(lm_c396_2026_norm_160_1,if_default_and_no_fixed_deadline).
legal_moment_part_of_agreement(lm_c396_2026_norm_160_1,contrato_ocs_396_2026).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_160_2,'CLÁUSULA DÉCIMA OITAVA – EXTINÇÃO DO CONTRATO – cap – II.','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
clause_of(c396_2026_norm_160_2,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_160_2,doc_ocs_396_2026,paragraphs([160])).
contract_provenance_page(c396_2026_norm_160_2,doc_ocs_396_2026,pages([19])).
document_unit_parent(c396_2026_norm_160_2,c396_2026_item_160).
contract_legal_relation(c396_2026_norm_160_2,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,notify_defaulting_party_and_set_reasonable_deadline,if_default_and_no_fixed_deadline,general).
contract_action_target(c396_2026_norm_160_2,notify_defaulting_party_and_set_reasonable_deadline,contract).
instance_of(lm_c396_2026_norm_160_2,duty_to_act).
instance_of(lm_c396_2026_norm_160_2,sc_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_160_2,c396_2026_norm_160_2).
legal_moment_bearer(lm_c396_2026_norm_160_2,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c396_2026_norm_160_2,notify_defaulting_party_and_set_reasonable_deadline).
legal_moment_condition(lm_c396_2026_norm_160_2,if_default_and_no_fixed_deadline).
legal_moment_part_of_agreement(lm_c396_2026_norm_160_2,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,161,'18.cap.III.','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
contract_source_location(doc_ocs_396_2026,161,[19]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_161,'CLÁUSULA DÉCIMA OITAVA – EXTINÇÃO DO CONTRATO – cap – III.','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
clause_of(c396_2026_item_161,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_161,doc_ocs_396_2026,paragraphs([161])).
contract_provenance_page(c396_2026_item_161,doc_ocs_396_2026,pages([19])).
contract_source_unit(doc_ocs_396_2026,162,'18.cap.IV.','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
contract_source_location(doc_ocs_396_2026,162,[19]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_162,'CLÁUSULA DÉCIMA OITAVA – EXTINÇÃO DO CONTRATO – cap – IV.','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
clause_of(c396_2026_item_162,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_162,doc_ocs_396_2026,paragraphs([162])).
contract_provenance_page(c396_2026_item_162,doc_ocs_396_2026,pages([19])).
contract_source_unit(doc_ocs_396_2026,163,'18.cap.V.','V. quando for decretada a falência do CONTRATADO;').
contract_source_location(doc_ocs_396_2026,163,[19]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_163,'CLÁUSULA DÉCIMA OITAVA – EXTINÇÃO DO CONTRATO – cap – V.','V. quando for decretada a falência do CONTRATADO;').
clause_of(c396_2026_item_163,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_163,doc_ocs_396_2026,paragraphs([163])).
contract_provenance_page(c396_2026_item_163,doc_ocs_396_2026,pages([19])).
contract_source_unit(doc_ocs_396_2026,164,'18.cap.VI.','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
contract_source_location(doc_ocs_396_2026,164,[19]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_164,'CLÁUSULA DÉCIMA OITAVA – EXTINÇÃO DO CONTRATO – cap – VI.','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
clause_of(c396_2026_item_164,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_164,doc_ocs_396_2026,paragraphs([164])).
contract_provenance_page(c396_2026_item_164,doc_ocs_396_2026,pages([19])).
contract_source_unit(doc_ocs_396_2026,165,'18.cap.VII.','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
contract_source_location(doc_ocs_396_2026,165,[19]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_165,'CLÁUSULA DÉCIMA OITAVA – EXTINÇÃO DO CONTRATO – cap – VII.','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
clause_of(c396_2026_item_165,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_165,doc_ocs_396_2026,paragraphs([165])).
contract_provenance_page(c396_2026_item_165,doc_ocs_396_2026,pages([19])).
contract_source_unit(doc_ocs_396_2026,166,'18.cap.VIII.','VIII. caso o CONTRATADO seja declarado inidôneo pela União, por Estado ou pelo Distrito Federal;').
contract_source_location(doc_ocs_396_2026,166,[19]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_166,'CLÁUSULA DÉCIMA OITAVA – EXTINÇÃO DO CONTRATO – cap – VIII.','VIII. caso o CONTRATADO seja declarado inidôneo pela União, por Estado ou pelo Distrito Federal;').
clause_of(c396_2026_item_166,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_166,doc_ocs_396_2026,paragraphs([166])).
contract_provenance_page(c396_2026_item_166,doc_ocs_396_2026,pages([19])).
contract_source_unit(doc_ocs_396_2026,167,'18.cap.IX.','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
contract_source_location(doc_ocs_396_2026,167,[19]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_167,'CLÁUSULA DÉCIMA OITAVA – EXTINÇÃO DO CONTRATO – cap – IX.','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
clause_of(c396_2026_item_167,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_167,doc_ocs_396_2026,paragraphs([167])).
contract_provenance_page(c396_2026_item_167,doc_ocs_396_2026,pages([19])).
contract_source_unit(doc_ocs_396_2026,168,'18.cap.X.','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
contract_source_location(doc_ocs_396_2026,168,[19]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_168,'CLÁUSULA DÉCIMA OITAVA – EXTINÇÃO DO CONTRATO – cap – X.','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
clause_of(c396_2026_item_168,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_168,doc_ocs_396_2026,paragraphs([168])).
contract_provenance_page(c396_2026_item_168,doc_ocs_396_2026,pages([19])).
contract_source_unit(doc_ocs_396_2026,169,'18.cap.XI.','XI. em razão da dissolução do CONTRATADO;').
contract_source_location(doc_ocs_396_2026,169,[19]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_169,'CLÁUSULA DÉCIMA OITAVA – EXTINÇÃO DO CONTRATO – cap – XI.','XI. em razão da dissolução do CONTRATADO;').
clause_of(c396_2026_item_169,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_169,doc_ocs_396_2026,paragraphs([169])).
contract_provenance_page(c396_2026_item_169,doc_ocs_396_2026,pages([19])).
contract_source_unit(doc_ocs_396_2026,170,'18.cap.XII.','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
contract_source_location(doc_ocs_396_2026,170,[19]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_170,'CLÁUSULA DÉCIMA OITAVA – EXTINÇÃO DO CONTRATO – cap – XII.','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
clause_of(c396_2026_item_170,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_170,doc_ocs_396_2026,paragraphs([170])).
contract_provenance_page(c396_2026_item_170,doc_ocs_396_2026,pages([19])).
contract_source_unit(doc_ocs_396_2026,171,'18.Parágrafo Primeiro','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
contract_source_location(doc_ocs_396_2026,171,[19]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_171,'CLÁUSULA DÉCIMA OITAVA – EXTINÇÃO DO CONTRATO – Parágrafo Primeiro','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
clause_of(c396_2026_item_171,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_171,doc_ocs_396_2026,paragraphs([171])).
contract_provenance_page(c396_2026_item_171,doc_ocs_396_2026,pages([19])).
contract_source_unit(doc_ocs_396_2026,172,'18.Parágrafo Segundo','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
contract_source_location(doc_ocs_396_2026,172,[19]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_172,'CLÁUSULA DÉCIMA OITAVA – EXTINÇÃO DO CONTRATO – Parágrafo Segundo','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
clause_of(c396_2026_item_172,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_172,doc_ocs_396_2026,paragraphs([172])).
contract_provenance_page(c396_2026_item_172,doc_ocs_396_2026,pages([19])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_172_1,'CLÁUSULA DÉCIMA OITAVA – EXTINÇÃO DO CONTRATO – Parágrafo Segundo','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
clause_of(c396_2026_norm_172_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_172_1,doc_ocs_396_2026,paragraphs([172])).
contract_provenance_page(c396_2026_norm_172_1,doc_ocs_396_2026,pages([19])).
document_unit_parent(c396_2026_norm_172_1,c396_2026_item_172).
contract_legal_relation(c396_2026_norm_172_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,notify_other_party_and_allow_defense_before_termination,if_termination_under_caput,general).
contract_action_target(c396_2026_norm_172_1,notify_other_party_and_allow_defense_before_termination,contract).
instance_of(lm_c396_2026_norm_172_1,duty_to_act).
instance_of(lm_c396_2026_norm_172_1,hsp_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_172_1,c396_2026_norm_172_1).
legal_moment_bearer(lm_c396_2026_norm_172_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_172_1,notify_other_party_and_allow_defense_before_termination).
legal_moment_condition(lm_c396_2026_norm_172_1,if_termination_under_caput).
legal_moment_part_of_agreement(lm_c396_2026_norm_172_1,contrato_ocs_396_2026).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_172_2,'CLÁUSULA DÉCIMA OITAVA – EXTINÇÃO DO CONTRATO – Parágrafo Segundo','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
clause_of(c396_2026_norm_172_2,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_172_2,doc_ocs_396_2026,paragraphs([172])).
contract_provenance_page(c396_2026_norm_172_2,doc_ocs_396_2026,pages([19])).
document_unit_parent(c396_2026_norm_172_2,c396_2026_item_172).
contract_legal_relation(c396_2026_norm_172_2,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,notify_other_party_and_allow_defense_before_termination,if_termination_under_caput,general).
contract_action_target(c396_2026_norm_172_2,notify_other_party_and_allow_defense_before_termination,contract).
instance_of(lm_c396_2026_norm_172_2,duty_to_act).
instance_of(lm_c396_2026_norm_172_2,sc_burden_or_lack).
legal_moment_source(lm_c396_2026_norm_172_2,c396_2026_norm_172_2).
legal_moment_bearer(lm_c396_2026_norm_172_2,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c396_2026_norm_172_2,notify_other_party_and_allow_defense_before_termination).
legal_moment_condition(lm_c396_2026_norm_172_2,if_termination_under_caput).
legal_moment_part_of_agreement(lm_c396_2026_norm_172_2,contrato_ocs_396_2026).
contract_source_unit(doc_ocs_396_2026,173,'19.cap','CLÁUSULA DÉCIMA NONA – DISPOSIÇÕES FINAIS Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
contract_source_location(doc_ocs_396_2026,173,[19]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_173,'CLÁUSULA DÉCIMA NONA – DISPOSIÇÕES FINAIS','CLÁUSULA DÉCIMA NONA – DISPOSIÇÕES FINAIS Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
clause_of(c396_2026_item_173,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_173,doc_ocs_396_2026,paragraphs([173])).
contract_provenance_page(c396_2026_item_173,doc_ocs_396_2026,pages([19])).
contract_source_unit(doc_ocs_396_2026,174,'19.Parágrafo Primeiro','Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência do Pregão Eletrônico nº 024/2026 - BNDES Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Termo de Confidencialidade para Profissionais').
contract_source_location(doc_ocs_396_2026,174,[20]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_174,'CLÁUSULA DÉCIMA NONA – DISPOSIÇÕES FINAIS – Parágrafo Primeiro','Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência do Pregão Eletrônico nº 024/2026 - BNDES Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Termo de Confidencialidade para Profissionais').
clause_of(c396_2026_item_174,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_174,doc_ocs_396_2026,paragraphs([174])).
contract_provenance_page(c396_2026_item_174,doc_ocs_396_2026,pages([20])).
contract_source_unit(doc_ocs_396_2026,175,'19.Parágrafo Segundo','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
contract_source_location(doc_ocs_396_2026,175,[20]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_175,'CLÁUSULA DÉCIMA NONA – DISPOSIÇÕES FINAIS – Parágrafo Segundo','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
clause_of(c396_2026_item_175,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_175,doc_ocs_396_2026,paragraphs([175])).
contract_provenance_page(c396_2026_item_175,doc_ocs_396_2026,pages([20])).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_175_1,'CLÁUSULA DÉCIMA NONA – DISPOSIÇÕES FINAIS – Parágrafo Segundo','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
clause_of(c396_2026_norm_175_1,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_175_1,doc_ocs_396_2026,paragraphs([175])).
contract_provenance_page(c396_2026_norm_175_1,doc_ocs_396_2026,pages([20])).
document_unit_parent(c396_2026_norm_175_1,c396_2026_item_175).
contract_legal_relation(c396_2026_norm_175_1,right_to_action,tecnetworking_servicos_e_solucoes_em_ti_ltda,exercise_rights_despite_prior_tolerance,none,general).
contract_action_target(c396_2026_norm_175_1,exercise_rights_despite_prior_tolerance,contract).
instance_of(lm_c396_2026_norm_175_1,right_to_action).
instance_of(lm_c396_2026_norm_175_1,hsp_entitlement).
legal_moment_source(lm_c396_2026_norm_175_1,c396_2026_norm_175_1).
legal_moment_bearer(lm_c396_2026_norm_175_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_c396_2026_norm_175_1,exercise_rights_despite_prior_tolerance).
legal_moment_condition(lm_c396_2026_norm_175_1,none).
legal_moment_part_of_agreement(lm_c396_2026_norm_175_1,contrato_ocs_396_2026).
legal_relation_instance(c396_2026_norm_175_1,right_to_action,tecnetworking_servicos_e_solucoes_em_ti_ltda,exercise_rights_despite_prior_tolerance).
contract_clause(contrato_ocs_396_2026,c396_2026_norm_175_2,'CLÁUSULA DÉCIMA NONA – DISPOSIÇÕES FINAIS – Parágrafo Segundo','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
clause_of(c396_2026_norm_175_2,contrato_ocs_396_2026).
contract_provenance(c396_2026_norm_175_2,doc_ocs_396_2026,paragraphs([175])).
contract_provenance_page(c396_2026_norm_175_2,doc_ocs_396_2026,pages([20])).
document_unit_parent(c396_2026_norm_175_2,c396_2026_item_175).
contract_legal_relation(c396_2026_norm_175_2,right_to_action,banco_nacional_de_desenvolvimento_economico_e_social_bndes,exercise_rights_despite_prior_tolerance,none,general).
contract_action_target(c396_2026_norm_175_2,exercise_rights_despite_prior_tolerance,contract).
instance_of(lm_c396_2026_norm_175_2,right_to_action).
instance_of(lm_c396_2026_norm_175_2,sc_entitlement).
legal_moment_source(lm_c396_2026_norm_175_2,c396_2026_norm_175_2).
legal_moment_bearer(lm_c396_2026_norm_175_2,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c396_2026_norm_175_2,exercise_rights_despite_prior_tolerance).
legal_moment_condition(lm_c396_2026_norm_175_2,none).
legal_moment_part_of_agreement(lm_c396_2026_norm_175_2,contrato_ocs_396_2026).
legal_relation_instance(c396_2026_norm_175_2,right_to_action,banco_nacional_de_desenvolvimento_economico_e_social_bndes,exercise_rights_despite_prior_tolerance).
contract_source_unit(doc_ocs_396_2026,176,'20.cap','CLÁUSULA VIGÉSIMA – FORO É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento. As folhas deste contrato foram conferidas por Stella Marques Macedo, advogada do BNDES, por autorização do representante legal que o assina. _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES _____________________________________________________________________ TECNETWORKING SERVIÇOS E SOLUÇÕES EM TI LTDA Testemunhas: ___________________________________ __________________________________').
contract_source_location(doc_ocs_396_2026,176,[20]).
contract_clause(contrato_ocs_396_2026,c396_2026_item_176,'CLÁUSULA VIGÉSIMA – FORO','CLÁUSULA VIGÉSIMA – FORO É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento. As folhas deste contrato foram conferidas por Stella Marques Macedo, advogada do BNDES, por autorização do representante legal que o assina. _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES _____________________________________________________________________ TECNETWORKING SERVIÇOS E SOLUÇÕES EM TI LTDA Testemunhas: ___________________________________ __________________________________').
clause_of(c396_2026_item_176,contrato_ocs_396_2026).
contract_provenance(c396_2026_item_176,doc_ocs_396_2026,paragraphs([176])).
contract_provenance_page(c396_2026_item_176,doc_ocs_396_2026,pages([20])).
et_document(et_ocs_396_2026,'Contrato_OCS_396_2026.pdf','b49140367f5437c6c6269aaed6f72f2bcbc1bdb45d60fa19dd92ede90bf42568').
et_document_title(et_ocs_396_2026,'ANEXO I – TERMO DE REFERÊNCIA / ESPECIFICAÇÕES TÉCNICAS').
et_document_for_contract(et_ocs_396_2026,contrato_ocs_396_2026).
et_document_origin(et_ocs_396_2026,user_supplied_contract_pdf_annex).
et_document_pdf_pages(et_ocs_396_2026,[21,22,23,24]).
et_document_link(et_ocs_396_2026,contrato_ocs_396_2026,clausula_01_objeto).
et_source_item(et_ocs_396_2026,1,'preamble').
et_source_paragraph(et_ocs_396_2026,1,'ANEXO I – TERMO DE REFERÊNCIA (ESPECIFICAÇÕES TÉCNICAS)').
et_source_location(et_ocs_396_2026,1,pages([21])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_1,'Anexo I – item preamble','ANEXO I – TERMO DE REFERÊNCIA (ESPECIFICAÇÕES TÉCNICAS)').
clause_of(et396_2026_item_1,contrato_ocs_396_2026).
et_provenance(et396_2026_item_1,et_ocs_396_2026,paragraphs([1])).
et_provenance_page(et396_2026_item_1,et_ocs_396_2026,pages([21])).
et_specification(et_ocs_396_2026,1,contracted_object,documented_item,'ANEXO I – TERMO DE REFERÊNCIA (ESPECIFICAÇÕES TÉCNICAS)').
et_source_item(et_ocs_396_2026,2,'1').
et_source_paragraph(et_ocs_396_2026,2,'1. OBJETO').
et_source_location(et_ocs_396_2026,2,pages([21])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_2,'Anexo I – item 1','1. OBJETO').
clause_of(et396_2026_item_2,contrato_ocs_396_2026).
et_provenance(et396_2026_item_2,et_ocs_396_2026,paragraphs([2])).
et_provenance_page(et396_2026_item_2,et_ocs_396_2026,pages([21])).
et_specification(et_ocs_396_2026,2,contracted_object,documented_item,'1. OBJETO').
et_source_item(et_ocs_396_2026,3,'1.1').
et_source_paragraph(et_ocs_396_2026,3,'1.1. A presente licitação tem por objeto a subscrição de até 87 (oitenta e sete) licenças Microsoft Teams Rooms Pro, pelo período de 12 (doze) meses, conforme o detalhamento previsto nestas Especificações Técnicas.').
et_source_location(et_ocs_396_2026,3,pages([21])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_3,'Anexo I – item 1.1','1.1. A presente licitação tem por objeto a subscrição de até 87 (oitenta e sete) licenças Microsoft Teams Rooms Pro, pelo período de 12 (doze) meses, conforme o detalhamento previsto nestas Especificações Técnicas.').
clause_of(et396_2026_item_3,contrato_ocs_396_2026).
et_provenance(et396_2026_item_3,et_ocs_396_2026,paragraphs([3])).
et_provenance_page(et396_2026_item_3,et_ocs_396_2026,pages([21])).
et_specification(et_ocs_396_2026,3,microsoft_teams_rooms_pro_licenses,documented_item,'1.1. A presente licitação tem por objeto a subscrição de até 87 (oitenta e sete) licenças Microsoft Teams Rooms Pro, pelo período de 12 (doze) meses, conforme o detalhamento previsto nestas Especificações Técnicas.').
contract_clause(contrato_ocs_396_2026,et396_2026_norm_3_1,'Anexo I – item 1.1','1.1. A presente licitação tem por objeto a subscrição de até 87 (oitenta e sete) licenças Microsoft Teams Rooms Pro, pelo período de 12 (doze) meses, conforme o detalhamento previsto nestas Especificações Técnicas.').
clause_of(et396_2026_norm_3_1,contrato_ocs_396_2026).
et_provenance(et396_2026_norm_3_1,et_ocs_396_2026,paragraphs([3])).
et_provenance_page(et396_2026_norm_3_1,et_ocs_396_2026,pages([21])).
document_unit_parent(et396_2026_norm_3_1,et396_2026_item_3).
et_clause_scope(et396_2026_norm_3_1,general).
et_legal_relation(et396_2026_norm_3_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,provide_teams_rooms_pro_license_subscriptions,none,general).
et_action_target(et396_2026_norm_3_1,provide_teams_rooms_pro_license_subscriptions,microsoft_teams_rooms_pro_licenses).
instance_of(lm_et396_2026_norm_3_1,duty_to_act).
instance_of(lm_et396_2026_norm_3_1,hsp_burden_or_lack).
legal_moment_source(lm_et396_2026_norm_3_1,et396_2026_norm_3_1).
legal_moment_bearer(lm_et396_2026_norm_3_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_et396_2026_norm_3_1,provide_teams_rooms_pro_license_subscriptions).
legal_moment_condition(lm_et396_2026_norm_3_1,none).
legal_moment_part_of_agreement(lm_et396_2026_norm_3_1,contrato_ocs_396_2026).
legal_relation_instance(et396_2026_norm_3_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,provide_teams_rooms_pro_license_subscriptions).
et_source_item(et_ocs_396_2026,4,'2').
et_source_paragraph(et_ocs_396_2026,4,'2. DESCRIÇÃO DO OBJETO').
et_source_location(et_ocs_396_2026,4,pages([21])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_4,'Anexo I – item 2','2. DESCRIÇÃO DO OBJETO').
clause_of(et396_2026_item_4,contrato_ocs_396_2026).
et_provenance(et396_2026_item_4,et_ocs_396_2026,paragraphs([4])).
et_provenance_page(et396_2026_item_4,et_ocs_396_2026,pages([21])).
et_specification(et_ocs_396_2026,4,contracted_object,documented_item,'2. DESCRIÇÃO DO OBJETO').
et_source_item(et_ocs_396_2026,5,'2.1').
et_source_paragraph(et_ocs_396_2026,5,'2.1. Subscrição de até 87 (oitenta e sete) licenças do software Microsoft Teams Rooms Pro, que ativa as funcionalidades técnicas requeridas ao adequado funcionamento das salas de videoconferência Microsoft Teams Rooms.').
et_source_location(et_ocs_396_2026,5,pages([21])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_5,'Anexo I – item 2.1','2.1. Subscrição de até 87 (oitenta e sete) licenças do software Microsoft Teams Rooms Pro, que ativa as funcionalidades técnicas requeridas ao adequado funcionamento das salas de videoconferência Microsoft Teams Rooms.').
clause_of(et396_2026_item_5,contrato_ocs_396_2026).
et_provenance(et396_2026_item_5,et_ocs_396_2026,paragraphs([5])).
et_provenance_page(et396_2026_item_5,et_ocs_396_2026,pages([21])).
et_specification(et_ocs_396_2026,5,microsoft_teams_rooms_pro_licenses,documented_item,'2.1. Subscrição de até 87 (oitenta e sete) licenças do software Microsoft Teams Rooms Pro, que ativa as funcionalidades técnicas requeridas ao adequado funcionamento das salas de videoconferência Microsoft Teams Rooms.').
contract_clause(contrato_ocs_396_2026,et396_2026_norm_5_1,'Anexo I – item 2.1','2.1. Subscrição de até 87 (oitenta e sete) licenças do software Microsoft Teams Rooms Pro, que ativa as funcionalidades técnicas requeridas ao adequado funcionamento das salas de videoconferência Microsoft Teams Rooms.').
clause_of(et396_2026_norm_5_1,contrato_ocs_396_2026).
et_provenance(et396_2026_norm_5_1,et_ocs_396_2026,paragraphs([5])).
et_provenance_page(et396_2026_norm_5_1,et_ocs_396_2026,pages([21])).
document_unit_parent(et396_2026_norm_5_1,et396_2026_item_5).
et_clause_scope(et396_2026_norm_5_1,general).
et_legal_relation(et396_2026_norm_5_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,provide_teams_rooms_pro_license_subscriptions,none,general).
et_action_target(et396_2026_norm_5_1,provide_teams_rooms_pro_license_subscriptions,microsoft_teams_rooms_pro_licenses).
instance_of(lm_et396_2026_norm_5_1,duty_to_act).
instance_of(lm_et396_2026_norm_5_1,hsp_burden_or_lack).
legal_moment_source(lm_et396_2026_norm_5_1,et396_2026_norm_5_1).
legal_moment_bearer(lm_et396_2026_norm_5_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_et396_2026_norm_5_1,provide_teams_rooms_pro_license_subscriptions).
legal_moment_condition(lm_et396_2026_norm_5_1,none).
legal_moment_part_of_agreement(lm_et396_2026_norm_5_1,contrato_ocs_396_2026).
legal_relation_instance(et396_2026_norm_5_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,provide_teams_rooms_pro_license_subscriptions).
et_source_item(et_ocs_396_2026,6,'2.2').
et_source_paragraph(et_ocs_396_2026,6,'2.2. A finalidade deste componente é garantir que os equipamentos estejam licenciados, seguros, gerenciáveis e operacionais dentro do ecossistema Microsoft 365.').
et_source_location(et_ocs_396_2026,6,pages([21])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_6,'Anexo I – item 2.2','2.2. A finalidade deste componente é garantir que os equipamentos estejam licenciados, seguros, gerenciáveis e operacionais dentro do ecossistema Microsoft 365.').
clause_of(et396_2026_item_6,contrato_ocs_396_2026).
et_provenance(et396_2026_item_6,et_ocs_396_2026,paragraphs([6])).
et_provenance_page(et396_2026_item_6,et_ocs_396_2026,pages([21])).
et_specification(et_ocs_396_2026,6,contracted_object,documented_item,'2.2. A finalidade deste componente é garantir que os equipamentos estejam licenciados, seguros, gerenciáveis e operacionais dentro do ecossistema Microsoft 365.').
et_source_item(et_ocs_396_2026,7,'2.3').
et_source_paragraph(et_ocs_396_2026,7,'2.3. As licenças devem ser válidas por 12 (doze) meses a partir de sua inclusão no tenant Microsoft 365 do BNDES.').
et_source_location(et_ocs_396_2026,7,pages([21])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_7,'Anexo I – item 2.3','2.3. As licenças devem ser válidas por 12 (doze) meses a partir de sua inclusão no tenant Microsoft 365 do BNDES.').
clause_of(et396_2026_item_7,contrato_ocs_396_2026).
et_provenance(et396_2026_item_7,et_ocs_396_2026,paragraphs([7])).
et_provenance_page(et396_2026_item_7,et_ocs_396_2026,pages([21])).
et_specification(et_ocs_396_2026,7,microsoft_teams_rooms_pro_licenses,documented_item,'2.3. As licenças devem ser válidas por 12 (doze) meses a partir de sua inclusão no tenant Microsoft 365 do BNDES.').
contract_clause(contrato_ocs_396_2026,et396_2026_norm_7_1,'Anexo I – item 2.3','2.3. As licenças devem ser válidas por 12 (doze) meses a partir de sua inclusão no tenant Microsoft 365 do BNDES.').
clause_of(et396_2026_norm_7_1,contrato_ocs_396_2026).
et_provenance(et396_2026_norm_7_1,et_ocs_396_2026,paragraphs([7])).
et_provenance_page(et396_2026_norm_7_1,et_ocs_396_2026,pages([21])).
document_unit_parent(et396_2026_norm_7_1,et396_2026_item_7).
et_clause_scope(et396_2026_norm_7_1,general).
et_legal_relation(et396_2026_norm_7_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,ensure_license_validity_for_twelve_months,from_inclusion_in_customer_tenant,general).
et_action_target(et396_2026_norm_7_1,ensure_license_validity_for_twelve_months,microsoft_teams_rooms_pro_licenses).
instance_of(lm_et396_2026_norm_7_1,duty_to_act).
instance_of(lm_et396_2026_norm_7_1,hsp_burden_or_lack).
legal_moment_source(lm_et396_2026_norm_7_1,et396_2026_norm_7_1).
legal_moment_bearer(lm_et396_2026_norm_7_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_et396_2026_norm_7_1,ensure_license_validity_for_twelve_months).
legal_moment_condition(lm_et396_2026_norm_7_1,from_inclusion_in_customer_tenant).
legal_moment_part_of_agreement(lm_et396_2026_norm_7_1,contrato_ocs_396_2026).
et_source_item(et_ocs_396_2026,8,'3').
et_source_paragraph(et_ocs_396_2026,8,'3. PROPOSTAS DE PREÇOS').
et_source_location(et_ocs_396_2026,8,pages([21])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_8,'Anexo I – item 3','3. PROPOSTAS DE PREÇOS').
clause_of(et396_2026_item_8,contrato_ocs_396_2026).
et_provenance(et396_2026_item_8,et_ocs_396_2026,paragraphs([8])).
et_provenance_page(et396_2026_item_8,et_ocs_396_2026,pages([21])).
et_specification(et_ocs_396_2026,8,contracted_object,documented_item,'3. PROPOSTAS DE PREÇOS').
et_source_item(et_ocs_396_2026,9,'3.1').
et_source_paragraph(et_ocs_396_2026,9,'3.1. A Licitante deverá cotar, em valores unitários e globais, as licenças objeto desta licitação, observando as seguintes premissas para a formação do preço:').
et_source_location(et_ocs_396_2026,9,pages([21])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_9,'Anexo I – item 3.1','3.1. A Licitante deverá cotar, em valores unitários e globais, as licenças objeto desta licitação, observando as seguintes premissas para a formação do preço:').
clause_of(et396_2026_item_9,contrato_ocs_396_2026).
et_provenance(et396_2026_item_9,et_ocs_396_2026,paragraphs([9])).
et_provenance_page(et396_2026_item_9,et_ocs_396_2026,pages([21])).
et_tender_requirement(et_ocs_396_2026,9,'3.1. A Licitante deverá cotar, em valores unitários e globais, as licenças objeto desta licitação, observando as seguintes premissas para a formação do preço:').
et_source_item(et_ocs_396_2026,10,'3.2').
et_source_paragraph(et_ocs_396_2026,10,'3.2. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$).').
et_source_location(et_ocs_396_2026,10,pages([21])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_10,'Anexo I – item 3.2','3.2. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$).').
clause_of(et396_2026_item_10,contrato_ocs_396_2026).
et_provenance(et396_2026_item_10,et_ocs_396_2026,paragraphs([10])).
et_provenance_page(et396_2026_item_10,et_ocs_396_2026,pages([21])).
et_tender_requirement(et_ocs_396_2026,10,'3.2. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$).').
et_source_item(et_ocs_396_2026,11,'3.3').
et_source_paragraph(et_ocs_396_2026,11,'3.3. A Proposta deverá ter prazo de validade não inferior a 60 (sessenta) dias corridos, a partir da data de abertura das propostas.').
et_source_location(et_ocs_396_2026,11,pages([21])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_11,'Anexo I – item 3.3','3.3. A Proposta deverá ter prazo de validade não inferior a 60 (sessenta) dias corridos, a partir da data de abertura das propostas.').
clause_of(et396_2026_item_11,contrato_ocs_396_2026).
et_provenance(et396_2026_item_11,et_ocs_396_2026,paragraphs([11])).
et_provenance_page(et396_2026_item_11,et_ocs_396_2026,pages([21])).
et_tender_requirement(et_ocs_396_2026,11,'3.3. A Proposta deverá ter prazo de validade não inferior a 60 (sessenta) dias corridos, a partir da data de abertura das propostas.').
et_source_item(et_ocs_396_2026,12,'3.4').
et_source_paragraph(et_ocs_396_2026,12,'3.4. A Proposta deve considerar o valor total para a subscrição com vigência de 12 (doze) meses a partir de sua inclusão no tenant Microsoft 365 do BNDES.').
et_source_location(et_ocs_396_2026,12,pages([21])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_12,'Anexo I – item 3.4','3.4. A Proposta deve considerar o valor total para a subscrição com vigência de 12 (doze) meses a partir de sua inclusão no tenant Microsoft 365 do BNDES.').
clause_of(et396_2026_item_12,contrato_ocs_396_2026).
et_provenance(et396_2026_item_12,et_ocs_396_2026,paragraphs([12])).
et_provenance_page(et396_2026_item_12,et_ocs_396_2026,pages([21])).
et_tender_requirement(et_ocs_396_2026,12,'3.4. A Proposta deve considerar o valor total para a subscrição com vigência de 12 (doze) meses a partir de sua inclusão no tenant Microsoft 365 do BNDES.').
et_source_item(et_ocs_396_2026,13,'3.5').
et_source_paragraph(et_ocs_396_2026,13,'3.5. Ao término da vigência inicial de 12 (doze) meses, a subscrição das licenças poderá ser prorrogada, mediante aditivo, até o limite total de 24 (vinte e quatro) meses.').
et_source_location(et_ocs_396_2026,13,pages([21])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_13,'Anexo I – item 3.5','3.5. Ao término da vigência inicial de 12 (doze) meses, a subscrição das licenças poderá ser prorrogada, mediante aditivo, até o limite total de 24 (vinte e quatro) meses.').
clause_of(et396_2026_item_13,contrato_ocs_396_2026).
et_provenance(et396_2026_item_13,et_ocs_396_2026,paragraphs([13])).
et_provenance_page(et396_2026_item_13,et_ocs_396_2026,pages([21])).
et_specification(et_ocs_396_2026,13,contracted_object,documented_item,'3.5. Ao término da vigência inicial de 12 (doze) meses, a subscrição das licenças poderá ser prorrogada, mediante aditivo, até o limite total de 24 (vinte e quatro) meses.').
et_source_item(et_ocs_396_2026,14,'3.6').
et_source_paragraph(et_ocs_396_2026,14,'3.6. A eventual prorrogação deste licenciamento, a critério do BNDES, será objeto de reajuste de valores, através da aplicação do Índice de Custo da Tecnologia da Informação (ICTI), como forma de manutenção do equilíbrio econômico-financeiro, conforme regras a serem definidas no Contrato.').
et_source_location(et_ocs_396_2026,14,pages([21])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_14,'Anexo I – item 3.6','3.6. A eventual prorrogação deste licenciamento, a critério do BNDES, será objeto de reajuste de valores, através da aplicação do Índice de Custo da Tecnologia da Informação (ICTI), como forma de manutenção do equilíbrio econômico-financeiro, conforme regras a serem definidas no Contrato.').
clause_of(et396_2026_item_14,contrato_ocs_396_2026).
et_provenance(et396_2026_item_14,et_ocs_396_2026,paragraphs([14])).
et_provenance_page(et396_2026_item_14,et_ocs_396_2026,pages([21])).
et_specification(et_ocs_396_2026,14,contracted_object,documented_item,'3.6. A eventual prorrogação deste licenciamento, a critério do BNDES, será objeto de reajuste de valores, através da aplicação do Índice de Custo da Tecnologia da Informação (ICTI), como forma de manutenção do equilíbrio econômico-financeiro, conforme regras a serem definidas no Contrato.').
et_source_item(et_ocs_396_2026,15,'4').
et_source_paragraph(et_ocs_396_2026,15,'4. REQUISITOS PARA ACEITAÇÃO DA PROPOSTA').
et_source_location(et_ocs_396_2026,15,pages([21])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_15,'Anexo I – item 4','4. REQUISITOS PARA ACEITAÇÃO DA PROPOSTA').
clause_of(et396_2026_item_15,contrato_ocs_396_2026).
et_provenance(et396_2026_item_15,et_ocs_396_2026,paragraphs([15])).
et_provenance_page(et396_2026_item_15,et_ocs_396_2026,pages([21])).
et_specification(et_ocs_396_2026,15,contracted_object,documented_item,'4. REQUISITOS PARA ACEITAÇÃO DA PROPOSTA').
et_source_item(et_ocs_396_2026,16,'4.1').
et_source_paragraph(et_ocs_396_2026,16,'4.1. A Licitante deverá ser parceira Microsoft autorizada a comercializar as licenças objeto desta licitação. Este requisito visa garantir a autenticidade das licenças e a conformidade com as regras de licenciamento da fabricante Microsoft.').
et_source_location(et_ocs_396_2026,16,pages([21])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_16,'Anexo I – item 4.1','4.1. A Licitante deverá ser parceira Microsoft autorizada a comercializar as licenças objeto desta licitação. Este requisito visa garantir a autenticidade das licenças e a conformidade com as regras de licenciamento da fabricante Microsoft.').
clause_of(et396_2026_item_16,contrato_ocs_396_2026).
et_provenance(et396_2026_item_16,et_ocs_396_2026,paragraphs([16])).
et_provenance_page(et396_2026_item_16,et_ocs_396_2026,pages([21])).
et_tender_requirement(et_ocs_396_2026,16,'4.1. A Licitante deverá ser parceira Microsoft autorizada a comercializar as licenças objeto desta licitação. Este requisito visa garantir a autenticidade das licenças e a conformidade com as regras de licenciamento da fabricante Microsoft.').
et_source_item(et_ocs_396_2026,17,'5').
et_source_paragraph(et_ocs_396_2026,17,'5. PRAZO, LOCAL E CONDIÇÕES DE ENTREGA E RECEBIMENTO').
et_source_location(et_ocs_396_2026,17,pages([21])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_17,'Anexo I – item 5','5. PRAZO, LOCAL E CONDIÇÕES DE ENTREGA E RECEBIMENTO').
clause_of(et396_2026_item_17,contrato_ocs_396_2026).
et_provenance(et396_2026_item_17,et_ocs_396_2026,paragraphs([17])).
et_provenance_page(et396_2026_item_17,et_ocs_396_2026,pages([21])).
et_specification(et_ocs_396_2026,17,contracted_object,documented_item,'5. PRAZO, LOCAL E CONDIÇÕES DE ENTREGA E RECEBIMENTO').
et_source_item(et_ocs_396_2026,18,'5.1').
et_source_paragraph(et_ocs_396_2026,18,'5.1. O prazo máximo para disponibilização das licenças é de 30 (trinta) dias corridos a contar da data de solicitação do BNDES.').
et_source_location(et_ocs_396_2026,18,pages([21])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_18,'Anexo I – item 5.1','5.1. O prazo máximo para disponibilização das licenças é de 30 (trinta) dias corridos a contar da data de solicitação do BNDES.').
clause_of(et396_2026_item_18,contrato_ocs_396_2026).
et_provenance(et396_2026_item_18,et_ocs_396_2026,paragraphs([18])).
et_provenance_page(et396_2026_item_18,et_ocs_396_2026,pages([21])).
et_specification(et_ocs_396_2026,18,microsoft_teams_rooms_pro_licenses,documented_item,'5.1. O prazo máximo para disponibilização das licenças é de 30 (trinta) dias corridos a contar da data de solicitação do BNDES.').
contract_clause(contrato_ocs_396_2026,et396_2026_norm_18_1,'Anexo I – item 5.1','5.1. O prazo máximo para disponibilização das licenças é de 30 (trinta) dias corridos a contar da data de solicitação do BNDES.').
clause_of(et396_2026_norm_18_1,contrato_ocs_396_2026).
et_provenance(et396_2026_norm_18_1,et_ocs_396_2026,paragraphs([18])).
et_provenance_page(et396_2026_norm_18_1,et_ocs_396_2026,pages([21])).
document_unit_parent(et396_2026_norm_18_1,et396_2026_item_18).
et_clause_scope(et396_2026_norm_18_1,general).
et_legal_relation(et396_2026_norm_18_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,make_licenses_available,within_thirty_calendar_days_after_customer_request,general).
et_action_target(et396_2026_norm_18_1,make_licenses_available,microsoft_teams_rooms_pro_licenses).
instance_of(lm_et396_2026_norm_18_1,duty_to_act).
instance_of(lm_et396_2026_norm_18_1,hsp_burden_or_lack).
legal_moment_source(lm_et396_2026_norm_18_1,et396_2026_norm_18_1).
legal_moment_bearer(lm_et396_2026_norm_18_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_et396_2026_norm_18_1,make_licenses_available).
legal_moment_condition(lm_et396_2026_norm_18_1,within_thirty_calendar_days_after_customer_request).
legal_moment_part_of_agreement(lm_et396_2026_norm_18_1,contrato_ocs_396_2026).
et_source_item(et_ocs_396_2026,19,'5.2').
et_source_paragraph(et_ocs_396_2026,19,'5.2. As licenças deverão ser disponibilizadas, pela contratada, no tenant Microsoft 365 do BNDES.').
et_source_location(et_ocs_396_2026,19,pages([21])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_19,'Anexo I – item 5.2','5.2. As licenças deverão ser disponibilizadas, pela contratada, no tenant Microsoft 365 do BNDES.').
clause_of(et396_2026_item_19,contrato_ocs_396_2026).
et_provenance(et396_2026_item_19,et_ocs_396_2026,paragraphs([19])).
et_provenance_page(et396_2026_item_19,et_ocs_396_2026,pages([21])).
et_specification(et_ocs_396_2026,19,customer_microsoft_365_tenant,documented_item,'5.2. As licenças deverão ser disponibilizadas, pela contratada, no tenant Microsoft 365 do BNDES.').
contract_clause(contrato_ocs_396_2026,et396_2026_norm_19_1,'Anexo I – item 5.2','5.2. As licenças deverão ser disponibilizadas, pela contratada, no tenant Microsoft 365 do BNDES.').
clause_of(et396_2026_norm_19_1,contrato_ocs_396_2026).
et_provenance(et396_2026_norm_19_1,et_ocs_396_2026,paragraphs([19])).
et_provenance_page(et396_2026_norm_19_1,et_ocs_396_2026,pages([21])).
document_unit_parent(et396_2026_norm_19_1,et396_2026_item_19).
et_clause_scope(et396_2026_norm_19_1,general).
et_legal_relation(et396_2026_norm_19_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,make_licenses_available_in_customer_tenant,none,general).
et_action_target(et396_2026_norm_19_1,make_licenses_available_in_customer_tenant,customer_microsoft_365_tenant).
instance_of(lm_et396_2026_norm_19_1,duty_to_act).
instance_of(lm_et396_2026_norm_19_1,hsp_burden_or_lack).
legal_moment_source(lm_et396_2026_norm_19_1,et396_2026_norm_19_1).
legal_moment_bearer(lm_et396_2026_norm_19_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_et396_2026_norm_19_1,make_licenses_available_in_customer_tenant).
legal_moment_condition(lm_et396_2026_norm_19_1,none).
legal_moment_part_of_agreement(lm_et396_2026_norm_19_1,contrato_ocs_396_2026).
legal_relation_instance(et396_2026_norm_19_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,make_licenses_available_in_customer_tenant).
et_source_item(et_ocs_396_2026,20,'5.3').
et_source_paragraph(et_ocs_396_2026,20,'5.3. Após o provisionamento e a ativação das subscrições no tenant do BNDES, a equipe técnica do BNDES confirmará a quantidade e vigência das licenças disponibilizadas. Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
et_source_location(et_ocs_396_2026,20,pages([21])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_20,'Anexo I – item 5.3','5.3. Após o provisionamento e a ativação das subscrições no tenant do BNDES, a equipe técnica do BNDES confirmará a quantidade e vigência das licenças disponibilizadas. Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
clause_of(et396_2026_item_20,contrato_ocs_396_2026).
et_provenance(et396_2026_item_20,et_ocs_396_2026,paragraphs([20])).
et_provenance_page(et396_2026_item_20,et_ocs_396_2026,pages([21])).
et_specification(et_ocs_396_2026,20,microsoft_teams_rooms_pro_licenses,documented_item,'5.3. Após o provisionamento e a ativação das subscrições no tenant do BNDES, a equipe técnica do BNDES confirmará a quantidade e vigência das licenças disponibilizadas. Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
contract_clause(contrato_ocs_396_2026,et396_2026_norm_20_1,'Anexo I – item 5.3','5.3. Após o provisionamento e a ativação das subscrições no tenant do BNDES, a equipe técnica do BNDES confirmará a quantidade e vigência das licenças disponibilizadas. Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
clause_of(et396_2026_norm_20_1,contrato_ocs_396_2026).
et_provenance(et396_2026_norm_20_1,et_ocs_396_2026,paragraphs([20])).
et_provenance_page(et396_2026_norm_20_1,et_ocs_396_2026,pages([21])).
document_unit_parent(et396_2026_norm_20_1,et396_2026_item_20).
et_clause_scope(et396_2026_norm_20_1,general).
et_legal_relation(et396_2026_norm_20_1,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,confirm_license_quantity_and_validity,after_provisioning_and_activation,general).
et_action_target(et396_2026_norm_20_1,confirm_license_quantity_and_validity,microsoft_teams_rooms_pro_licenses).
instance_of(lm_et396_2026_norm_20_1,duty_to_act).
instance_of(lm_et396_2026_norm_20_1,sc_burden_or_lack).
legal_moment_source(lm_et396_2026_norm_20_1,et396_2026_norm_20_1).
legal_moment_bearer(lm_et396_2026_norm_20_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_et396_2026_norm_20_1,confirm_license_quantity_and_validity).
legal_moment_condition(lm_et396_2026_norm_20_1,after_provisioning_and_activation).
legal_moment_part_of_agreement(lm_et396_2026_norm_20_1,contrato_ocs_396_2026).
et_source_item(et_ocs_396_2026,21,'5.4').
et_source_paragraph(et_ocs_396_2026,21,'5.4. A disponibilidade das licenças no tenant do BNDES é condição necessária para o pagamento (conforme Seção 6).').
et_source_location(et_ocs_396_2026,21,pages([22])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_21,'Anexo I – item 5.4','5.4. A disponibilidade das licenças no tenant do BNDES é condição necessária para o pagamento (conforme Seção 6).').
clause_of(et396_2026_item_21,contrato_ocs_396_2026).
et_provenance(et396_2026_item_21,et_ocs_396_2026,paragraphs([21])).
et_provenance_page(et396_2026_item_21,et_ocs_396_2026,pages([22])).
et_specification(et_ocs_396_2026,21,license_payment,documented_item,'5.4. A disponibilidade das licenças no tenant do BNDES é condição necessária para o pagamento (conforme Seção 6).').
contract_clause(contrato_ocs_396_2026,et396_2026_norm_21_1,'Anexo I – item 5.4','5.4. A disponibilidade das licenças no tenant do BNDES é condição necessária para o pagamento (conforme Seção 6).').
clause_of(et396_2026_norm_21_1,contrato_ocs_396_2026).
et_provenance(et396_2026_norm_21_1,et_ocs_396_2026,paragraphs([21])).
et_provenance_page(et396_2026_norm_21_1,et_ocs_396_2026,pages([22])).
document_unit_parent(et396_2026_norm_21_1,et396_2026_item_21).
et_clause_scope(et396_2026_norm_21_1,general).
et_legal_relation(et396_2026_norm_21_1,duty_to_omit,banco_nacional_de_desenvolvimento_economico_e_social_bndes,pay_before_license_availability,until_license_available_in_customer_tenant,general).
et_action_target(et396_2026_norm_21_1,pay_before_license_availability,license_payment).
instance_of(lm_et396_2026_norm_21_1,duty_to_omit).
instance_of(lm_et396_2026_norm_21_1,sc_burden_or_lack).
legal_moment_source(lm_et396_2026_norm_21_1,et396_2026_norm_21_1).
legal_moment_bearer(lm_et396_2026_norm_21_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_et396_2026_norm_21_1,pay_before_license_availability).
legal_moment_condition(lm_et396_2026_norm_21_1,until_license_available_in_customer_tenant).
legal_moment_part_of_agreement(lm_et396_2026_norm_21_1,contrato_ocs_396_2026).
et_source_item(et_ocs_396_2026,22,'6').
et_source_paragraph(et_ocs_396_2026,22,'6. FORMA E CONDIÇÕES DE PAGAMENTO').
et_source_location(et_ocs_396_2026,22,pages([22])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_22,'Anexo I – item 6','6. FORMA E CONDIÇÕES DE PAGAMENTO').
clause_of(et396_2026_item_22,contrato_ocs_396_2026).
et_provenance(et396_2026_item_22,et_ocs_396_2026,paragraphs([22])).
et_provenance_page(et396_2026_item_22,et_ocs_396_2026,pages([22])).
et_specification(et_ocs_396_2026,22,contracted_object,documented_item,'6. FORMA E CONDIÇÕES DE PAGAMENTO').
et_source_item(et_ocs_396_2026,23,'6.1').
et_source_paragraph(et_ocs_396_2026,23,'6.1. O pagamento referente às licenças Microsoft Teams Rooms Pro ocorrerá mensalmente, após a comprovação da ativação e vigência das subscrições no tenant do BNDES e a apresentação da respectiva Nota Fiscal.').
et_source_location(et_ocs_396_2026,23,pages([22])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_23,'Anexo I – item 6.1','6.1. O pagamento referente às licenças Microsoft Teams Rooms Pro ocorrerá mensalmente, após a comprovação da ativação e vigência das subscrições no tenant do BNDES e a apresentação da respectiva Nota Fiscal.').
clause_of(et396_2026_item_23,contrato_ocs_396_2026).
et_provenance(et396_2026_item_23,et_ocs_396_2026,paragraphs([23])).
et_provenance_page(et396_2026_item_23,et_ocs_396_2026,pages([22])).
et_specification(et_ocs_396_2026,23,license_payment,documented_item,'6.1. O pagamento referente às licenças Microsoft Teams Rooms Pro ocorrerá mensalmente, após a comprovação da ativação e vigência das subscrições no tenant do BNDES e a apresentação da respectiva Nota Fiscal.').
contract_clause(contrato_ocs_396_2026,et396_2026_norm_23_1,'Anexo I – item 6.1','6.1. O pagamento referente às licenças Microsoft Teams Rooms Pro ocorrerá mensalmente, após a comprovação da ativação e vigência das subscrições no tenant do BNDES e a apresentação da respectiva Nota Fiscal.').
clause_of(et396_2026_norm_23_1,contrato_ocs_396_2026).
et_provenance(et396_2026_norm_23_1,et_ocs_396_2026,paragraphs([23])).
et_provenance_page(et396_2026_norm_23_1,et_ocs_396_2026,pages([22])).
document_unit_parent(et396_2026_norm_23_1,et396_2026_item_23).
et_clause_scope(et396_2026_norm_23_1,general).
et_legal_relation(et396_2026_norm_23_1,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,pay_monthly_license_subscription,after_activation_proof_and_invoice,general).
et_action_target(et396_2026_norm_23_1,pay_monthly_license_subscription,license_payment).
instance_of(lm_et396_2026_norm_23_1,duty_to_act).
instance_of(lm_et396_2026_norm_23_1,sc_burden_or_lack).
legal_moment_source(lm_et396_2026_norm_23_1,et396_2026_norm_23_1).
legal_moment_bearer(lm_et396_2026_norm_23_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_et396_2026_norm_23_1,pay_monthly_license_subscription).
legal_moment_condition(lm_et396_2026_norm_23_1,after_activation_proof_and_invoice).
legal_moment_part_of_agreement(lm_et396_2026_norm_23_1,contrato_ocs_396_2026).
et_source_item(et_ocs_396_2026,24,'6.2').
et_source_paragraph(et_ocs_396_2026,24,'6.2. As faturas deverão ser remetidas ao BNDES com antecedência mínima de 10 (dez) dias úteis contados da data de seu vencimento. Notas fiscais/faturas com incorreções serão devolvidas, e a reapresentação será considerada nova solicitação para início do prazo de pagamento. O BNDES poderá deduzir do montante a pagar os valores correspondentes a multas, ajustes de pagamento ou indenizações devidas pela Contratada.').
et_source_location(et_ocs_396_2026,24,pages([22])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_24,'Anexo I – item 6.2','6.2. As faturas deverão ser remetidas ao BNDES com antecedência mínima de 10 (dez) dias úteis contados da data de seu vencimento. Notas fiscais/faturas com incorreções serão devolvidas, e a reapresentação será considerada nova solicitação para início do prazo de pagamento. O BNDES poderá deduzir do montante a pagar os valores correspondentes a multas, ajustes de pagamento ou indenizações devidas pela Contratada.').
clause_of(et396_2026_item_24,contrato_ocs_396_2026).
et_provenance(et396_2026_item_24,et_ocs_396_2026,paragraphs([24])).
et_provenance_page(et396_2026_item_24,et_ocs_396_2026,pages([22])).
et_specification(et_ocs_396_2026,24,invoice,documented_item,'6.2. As faturas deverão ser remetidas ao BNDES com antecedência mínima de 10 (dez) dias úteis contados da data de seu vencimento. Notas fiscais/faturas com incorreções serão devolvidas, e a reapresentação será considerada nova solicitação para início do prazo de pagamento. O BNDES poderá deduzir do montante a pagar os valores correspondentes a multas, ajustes de pagamento ou indenizações devidas pela Contratada.').
contract_clause(contrato_ocs_396_2026,et396_2026_norm_24_1,'Anexo I – item 6.2','6.2. As faturas deverão ser remetidas ao BNDES com antecedência mínima de 10 (dez) dias úteis contados da data de seu vencimento. Notas fiscais/faturas com incorreções serão devolvidas, e a reapresentação será considerada nova solicitação para início do prazo de pagamento. O BNDES poderá deduzir do montante a pagar os valores correspondentes a multas, ajustes de pagamento ou indenizações devidas pela Contratada.').
clause_of(et396_2026_norm_24_1,contrato_ocs_396_2026).
et_provenance(et396_2026_norm_24_1,et_ocs_396_2026,paragraphs([24])).
et_provenance_page(et396_2026_norm_24_1,et_ocs_396_2026,pages([22])).
document_unit_parent(et396_2026_norm_24_1,et396_2026_item_24).
et_clause_scope(et396_2026_norm_24_1,general).
et_legal_relation(et396_2026_norm_24_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,submit_invoice_ten_working_days_before_due_date,none,general).
et_action_target(et396_2026_norm_24_1,submit_invoice_ten_working_days_before_due_date,invoice).
instance_of(lm_et396_2026_norm_24_1,duty_to_act).
instance_of(lm_et396_2026_norm_24_1,hsp_burden_or_lack).
legal_moment_source(lm_et396_2026_norm_24_1,et396_2026_norm_24_1).
legal_moment_bearer(lm_et396_2026_norm_24_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_et396_2026_norm_24_1,submit_invoice_ten_working_days_before_due_date).
legal_moment_condition(lm_et396_2026_norm_24_1,none).
legal_moment_part_of_agreement(lm_et396_2026_norm_24_1,contrato_ocs_396_2026).
legal_relation_instance(et396_2026_norm_24_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,submit_invoice_ten_working_days_before_due_date).
contract_clause(contrato_ocs_396_2026,et396_2026_norm_24_2,'Anexo I – item 6.2','6.2. As faturas deverão ser remetidas ao BNDES com antecedência mínima de 10 (dez) dias úteis contados da data de seu vencimento. Notas fiscais/faturas com incorreções serão devolvidas, e a reapresentação será considerada nova solicitação para início do prazo de pagamento. O BNDES poderá deduzir do montante a pagar os valores correspondentes a multas, ajustes de pagamento ou indenizações devidas pela Contratada.').
clause_of(et396_2026_norm_24_2,contrato_ocs_396_2026).
et_provenance(et396_2026_norm_24_2,et_ocs_396_2026,paragraphs([24])).
et_provenance_page(et396_2026_norm_24_2,et_ocs_396_2026,pages([22])).
document_unit_parent(et396_2026_norm_24_2,et396_2026_item_24).
et_clause_scope(et396_2026_norm_24_2,general).
et_legal_relation(et396_2026_norm_24_2,power,banco_nacional_de_desenvolvimento_economico_e_social_bndes,return_incorrect_invoice,if_invoice_incorrect,general).
et_action_target(et396_2026_norm_24_2,return_incorrect_invoice,invoice).
instance_of(lm_et396_2026_norm_24_2,power).
instance_of(lm_et396_2026_norm_24_2,sc_entitlement).
legal_moment_source(lm_et396_2026_norm_24_2,et396_2026_norm_24_2).
legal_moment_bearer(lm_et396_2026_norm_24_2,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_et396_2026_norm_24_2,return_incorrect_invoice).
legal_moment_condition(lm_et396_2026_norm_24_2,if_invoice_incorrect).
legal_moment_part_of_agreement(lm_et396_2026_norm_24_2,contrato_ocs_396_2026).
contract_clause(contrato_ocs_396_2026,et396_2026_norm_24_3,'Anexo I – item 6.2','6.2. As faturas deverão ser remetidas ao BNDES com antecedência mínima de 10 (dez) dias úteis contados da data de seu vencimento. Notas fiscais/faturas com incorreções serão devolvidas, e a reapresentação será considerada nova solicitação para início do prazo de pagamento. O BNDES poderá deduzir do montante a pagar os valores correspondentes a multas, ajustes de pagamento ou indenizações devidas pela Contratada.').
clause_of(et396_2026_norm_24_3,contrato_ocs_396_2026).
et_provenance(et396_2026_norm_24_3,et_ocs_396_2026,paragraphs([24])).
et_provenance_page(et396_2026_norm_24_3,et_ocs_396_2026,pages([22])).
document_unit_parent(et396_2026_norm_24_3,et396_2026_item_24).
et_clause_scope(et396_2026_norm_24_3,general).
et_legal_relation(et396_2026_norm_24_3,permission_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,deduct_penalties_compensation_and_adjustments,if_amount_due,general).
et_action_target(et396_2026_norm_24_3,deduct_penalties_compensation_and_adjustments,invoice).
instance_of(lm_et396_2026_norm_24_3,permission_to_act).
instance_of(lm_et396_2026_norm_24_3,sc_entitlement).
legal_moment_source(lm_et396_2026_norm_24_3,et396_2026_norm_24_3).
legal_moment_bearer(lm_et396_2026_norm_24_3,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_et396_2026_norm_24_3,deduct_penalties_compensation_and_adjustments).
legal_moment_condition(lm_et396_2026_norm_24_3,if_amount_due).
legal_moment_part_of_agreement(lm_et396_2026_norm_24_3,contrato_ocs_396_2026).
et_source_item(et_ocs_396_2026,25,'7').
et_source_paragraph(et_ocs_396_2026,25,'7. AJUSTE DE PAGAMENTO').
et_source_location(et_ocs_396_2026,25,pages([22])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_25,'Anexo I – item 7','7. AJUSTE DE PAGAMENTO').
clause_of(et396_2026_item_25,contrato_ocs_396_2026).
et_provenance(et396_2026_item_25,et_ocs_396_2026,paragraphs([25])).
et_provenance_page(et396_2026_item_25,et_ocs_396_2026,pages([22])).
et_specification(et_ocs_396_2026,25,contracted_object,documented_item,'7. AJUSTE DE PAGAMENTO').
et_source_item(et_ocs_396_2026,26,'7.1').
et_source_paragraph(et_ocs_396_2026,26,'7.1. Nos casos de atraso na entrega das licenças, a Contratada incorrerá em ajuste de pagamento de 0,5% (cinco décimos por cento) por dia útil de atraso, sobre o valor de fornecimento das licenças não entregues.').
et_source_location(et_ocs_396_2026,26,pages([22])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_26,'Anexo I – item 7.1','7.1. Nos casos de atraso na entrega das licenças, a Contratada incorrerá em ajuste de pagamento de 0,5% (cinco décimos por cento) por dia útil de atraso, sobre o valor de fornecimento das licenças não entregues.').
clause_of(et396_2026_item_26,contrato_ocs_396_2026).
et_provenance(et396_2026_item_26,et_ocs_396_2026,paragraphs([26])).
et_provenance_page(et396_2026_item_26,et_ocs_396_2026,pages([22])).
et_specification(et_ocs_396_2026,26,license_payment,documented_item,'7.1. Nos casos de atraso na entrega das licenças, a Contratada incorrerá em ajuste de pagamento de 0,5% (cinco décimos por cento) por dia útil de atraso, sobre o valor de fornecimento das licenças não entregues.').
contract_clause(contrato_ocs_396_2026,et396_2026_norm_26_1,'Anexo I – item 7.1','7.1. Nos casos de atraso na entrega das licenças, a Contratada incorrerá em ajuste de pagamento de 0,5% (cinco décimos por cento) por dia útil de atraso, sobre o valor de fornecimento das licenças não entregues.').
clause_of(et396_2026_norm_26_1,contrato_ocs_396_2026).
et_provenance(et396_2026_norm_26_1,et_ocs_396_2026,paragraphs([26])).
et_provenance_page(et396_2026_norm_26_1,et_ocs_396_2026,pages([22])).
document_unit_parent(et396_2026_norm_26_1,et396_2026_item_26).
et_clause_scope(et396_2026_norm_26_1,general).
et_legal_relation(et396_2026_norm_26_1,subjection,tecnetworking_servicos_e_solucoes_em_ti_ltda,be_subject_to_late_delivery_payment_adjustment,if_license_delivery_late,general).
et_action_target(et396_2026_norm_26_1,be_subject_to_late_delivery_payment_adjustment,license_payment).
instance_of(lm_et396_2026_norm_26_1,subjection).
instance_of(lm_et396_2026_norm_26_1,hsp_burden_or_lack).
legal_moment_source(lm_et396_2026_norm_26_1,et396_2026_norm_26_1).
legal_moment_bearer(lm_et396_2026_norm_26_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_et396_2026_norm_26_1,be_subject_to_late_delivery_payment_adjustment).
legal_moment_condition(lm_et396_2026_norm_26_1,if_license_delivery_late).
legal_moment_part_of_agreement(lm_et396_2026_norm_26_1,contrato_ocs_396_2026).
et_source_item(et_ocs_396_2026,27,'7.2').
et_source_paragraph(et_ocs_396_2026,27,'7.2. Após 30 (trinta) dias úteis de atraso, além do ajuste previsto no item anterior, aplicar-se- á glosa de 10% (dez por cento) sobre o valor de fornecimento das licenças não entregues, limitada a 30% (trinta por cento) do valor global do contrato.').
et_source_location(et_ocs_396_2026,27,pages([22])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_27,'Anexo I – item 7.2','7.2. Após 30 (trinta) dias úteis de atraso, além do ajuste previsto no item anterior, aplicar-se- á glosa de 10% (dez por cento) sobre o valor de fornecimento das licenças não entregues, limitada a 30% (trinta por cento) do valor global do contrato.').
clause_of(et396_2026_item_27,contrato_ocs_396_2026).
et_provenance(et396_2026_item_27,et_ocs_396_2026,paragraphs([27])).
et_provenance_page(et396_2026_item_27,et_ocs_396_2026,pages([22])).
et_specification(et_ocs_396_2026,27,license_payment,documented_item,'7.2. Após 30 (trinta) dias úteis de atraso, além do ajuste previsto no item anterior, aplicar-se- á glosa de 10% (dez por cento) sobre o valor de fornecimento das licenças não entregues, limitada a 30% (trinta por cento) do valor global do contrato.').
contract_clause(contrato_ocs_396_2026,et396_2026_norm_27_1,'Anexo I – item 7.2','7.2. Após 30 (trinta) dias úteis de atraso, além do ajuste previsto no item anterior, aplicar-se- á glosa de 10% (dez por cento) sobre o valor de fornecimento das licenças não entregues, limitada a 30% (trinta por cento) do valor global do contrato.').
clause_of(et396_2026_norm_27_1,contrato_ocs_396_2026).
et_provenance(et396_2026_norm_27_1,et_ocs_396_2026,paragraphs([27])).
et_provenance_page(et396_2026_norm_27_1,et_ocs_396_2026,pages([22])).
document_unit_parent(et396_2026_norm_27_1,et396_2026_item_27).
et_clause_scope(et396_2026_norm_27_1,general).
et_legal_relation(et396_2026_norm_27_1,subjection,tecnetworking_servicos_e_solucoes_em_ti_ltda,be_subject_to_late_delivery_deduction,after_thirty_working_days_of_delay,general).
et_action_target(et396_2026_norm_27_1,be_subject_to_late_delivery_deduction,license_payment).
instance_of(lm_et396_2026_norm_27_1,subjection).
instance_of(lm_et396_2026_norm_27_1,hsp_burden_or_lack).
legal_moment_source(lm_et396_2026_norm_27_1,et396_2026_norm_27_1).
legal_moment_bearer(lm_et396_2026_norm_27_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_et396_2026_norm_27_1,be_subject_to_late_delivery_deduction).
legal_moment_condition(lm_et396_2026_norm_27_1,after_thirty_working_days_of_delay).
legal_moment_part_of_agreement(lm_et396_2026_norm_27_1,contrato_ocs_396_2026).
et_source_item(et_ocs_396_2026,28,'8').
et_source_paragraph(et_ocs_396_2026,28,'8. PENALIDADES').
et_source_location(et_ocs_396_2026,28,pages([22])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_28,'Anexo I – item 8','8. PENALIDADES').
clause_of(et396_2026_item_28,contrato_ocs_396_2026).
et_provenance(et396_2026_item_28,et_ocs_396_2026,paragraphs([28])).
et_provenance_page(et396_2026_item_28,et_ocs_396_2026,pages([22])).
et_specification(et_ocs_396_2026,28,contracted_object,documented_item,'8. PENALIDADES').
et_source_item(et_ocs_396_2026,29,'8.1').
et_source_paragraph(et_ocs_396_2026,29,'8.1. Em caso de inexecução total ou parcial do Contrato, inclusive de inobservância de quaisquer obrigações contratuais ou legais, bem como em caso de mora, sem motivo justificado, a Contratada ficará sujeita às seguintes penalidades:').
et_source_location(et_ocs_396_2026,29,pages([22])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_29,'Anexo I – item 8.1','8.1. Em caso de inexecução total ou parcial do Contrato, inclusive de inobservância de quaisquer obrigações contratuais ou legais, bem como em caso de mora, sem motivo justificado, a Contratada ficará sujeita às seguintes penalidades:').
clause_of(et396_2026_item_29,contrato_ocs_396_2026).
et_provenance(et396_2026_item_29,et_ocs_396_2026,paragraphs([29])).
et_provenance_page(et396_2026_item_29,et_ocs_396_2026,pages([22])).
et_specification(et_ocs_396_2026,29,contracted_scope,documented_item,'8.1. Em caso de inexecução total ou parcial do Contrato, inclusive de inobservância de quaisquer obrigações contratuais ou legais, bem como em caso de mora, sem motivo justificado, a Contratada ficará sujeita às seguintes penalidades:').
contract_clause(contrato_ocs_396_2026,et396_2026_norm_29_1,'Anexo I – item 8.1','8.1. Em caso de inexecução total ou parcial do Contrato, inclusive de inobservância de quaisquer obrigações contratuais ou legais, bem como em caso de mora, sem motivo justificado, a Contratada ficará sujeita às seguintes penalidades:').
clause_of(et396_2026_norm_29_1,contrato_ocs_396_2026).
et_provenance(et396_2026_norm_29_1,et_ocs_396_2026,paragraphs([29])).
et_provenance_page(et396_2026_norm_29_1,et_ocs_396_2026,pages([22])).
document_unit_parent(et396_2026_norm_29_1,et396_2026_item_29).
et_clause_scope(et396_2026_norm_29_1,general).
et_legal_relation(et396_2026_norm_29_1,subjection,tecnetworking_servicos_e_solucoes_em_ti_ltda,be_subject_to_contractual_penalties,if_unjustified_breach_or_delay,general).
et_action_target(et396_2026_norm_29_1,be_subject_to_contractual_penalties,contracted_scope).
instance_of(lm_et396_2026_norm_29_1,subjection).
instance_of(lm_et396_2026_norm_29_1,hsp_burden_or_lack).
legal_moment_source(lm_et396_2026_norm_29_1,et396_2026_norm_29_1).
legal_moment_bearer(lm_et396_2026_norm_29_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_et396_2026_norm_29_1,be_subject_to_contractual_penalties).
legal_moment_condition(lm_et396_2026_norm_29_1,if_unjustified_breach_or_delay).
legal_moment_part_of_agreement(lm_et396_2026_norm_29_1,contrato_ocs_396_2026).
et_source_item(et_ocs_396_2026,30,'8.1.1').
et_source_paragraph(et_ocs_396_2026,30,'8.1.1. Advertência;').
et_source_location(et_ocs_396_2026,30,pages([22])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_30,'Anexo I – item 8.1.1','8.1.1. Advertência;').
clause_of(et396_2026_item_30,contrato_ocs_396_2026).
et_provenance(et396_2026_item_30,et_ocs_396_2026,paragraphs([30])).
et_provenance_page(et396_2026_item_30,et_ocs_396_2026,pages([22])).
et_specification(et_ocs_396_2026,30,contractual_penalties,documented_item,'8.1.1. Advertência;').
contract_clause(contrato_ocs_396_2026,et396_2026_norm_30_1,'Anexo I – item 8.1.1','8.1.1. Advertência;').
clause_of(et396_2026_norm_30_1,contrato_ocs_396_2026).
et_provenance(et396_2026_norm_30_1,et_ocs_396_2026,paragraphs([30])).
et_provenance_page(et396_2026_norm_30_1,et_ocs_396_2026,pages([22])).
document_unit_parent(et396_2026_norm_30_1,et396_2026_item_30).
et_clause_scope(et396_2026_norm_30_1,general).
et_legal_relation(et396_2026_norm_30_1,subjection,tecnetworking_servicos_e_solucoes_em_ti_ltda,be_subject_to_warning,if_unjustified_breach_or_delay,general).
et_action_target(et396_2026_norm_30_1,be_subject_to_warning,contractual_penalties).
instance_of(lm_et396_2026_norm_30_1,subjection).
instance_of(lm_et396_2026_norm_30_1,hsp_burden_or_lack).
legal_moment_source(lm_et396_2026_norm_30_1,et396_2026_norm_30_1).
legal_moment_bearer(lm_et396_2026_norm_30_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_et396_2026_norm_30_1,be_subject_to_warning).
legal_moment_condition(lm_et396_2026_norm_30_1,if_unjustified_breach_or_delay).
legal_moment_part_of_agreement(lm_et396_2026_norm_30_1,contrato_ocs_396_2026).
et_source_item(et_ocs_396_2026,31,'8.1.2').
et_source_paragraph(et_ocs_396_2026,31,'8.1.2. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor Global do respectivo Contrato, para o descumprimento de quaisquer obrigações contratuais;').
et_source_location(et_ocs_396_2026,31,pages([22])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_31,'Anexo I – item 8.1.2','8.1.2. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor Global do respectivo Contrato, para o descumprimento de quaisquer obrigações contratuais;').
clause_of(et396_2026_item_31,contrato_ocs_396_2026).
et_provenance(et396_2026_item_31,et_ocs_396_2026,paragraphs([31])).
et_provenance_page(et396_2026_item_31,et_ocs_396_2026,pages([22])).
et_specification(et_ocs_396_2026,31,contractual_penalties,documented_item,'8.1.2. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor Global do respectivo Contrato, para o descumprimento de quaisquer obrigações contratuais;').
contract_clause(contrato_ocs_396_2026,et396_2026_norm_31_1,'Anexo I – item 8.1.2','8.1.2. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor Global do respectivo Contrato, para o descumprimento de quaisquer obrigações contratuais;').
clause_of(et396_2026_norm_31_1,contrato_ocs_396_2026).
et_provenance(et396_2026_norm_31_1,et_ocs_396_2026,paragraphs([31])).
et_provenance_page(et396_2026_norm_31_1,et_ocs_396_2026,pages([22])).
document_unit_parent(et396_2026_norm_31_1,et396_2026_item_31).
et_clause_scope(et396_2026_norm_31_1,general).
et_legal_relation(et396_2026_norm_31_1,subjection,tecnetworking_servicos_e_solucoes_em_ti_ltda,be_subject_to_fine_up_to_ten_percent,if_unjustified_breach_or_delay,general).
et_action_target(et396_2026_norm_31_1,be_subject_to_fine_up_to_ten_percent,contractual_penalties).
instance_of(lm_et396_2026_norm_31_1,subjection).
instance_of(lm_et396_2026_norm_31_1,hsp_burden_or_lack).
legal_moment_source(lm_et396_2026_norm_31_1,et396_2026_norm_31_1).
legal_moment_bearer(lm_et396_2026_norm_31_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_et396_2026_norm_31_1,be_subject_to_fine_up_to_ten_percent).
legal_moment_condition(lm_et396_2026_norm_31_1,if_unjustified_breach_or_delay).
legal_moment_part_of_agreement(lm_et396_2026_norm_31_1,contrato_ocs_396_2026).
et_source_item(et_ocs_396_2026,32,'8.1.3').
et_source_paragraph(et_ocs_396_2026,32,'8.1.3. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES por até 2 (dois) anos.').
et_source_location(et_ocs_396_2026,32,pages([22])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_32,'Anexo I – item 8.1.3','8.1.3. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES por até 2 (dois) anos.').
clause_of(et396_2026_item_32,contrato_ocs_396_2026).
et_provenance(et396_2026_item_32,et_ocs_396_2026,paragraphs([32])).
et_provenance_page(et396_2026_item_32,et_ocs_396_2026,pages([22])).
et_specification(et_ocs_396_2026,32,contractual_penalties,documented_item,'8.1.3. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES por até 2 (dois) anos.').
contract_clause(contrato_ocs_396_2026,et396_2026_norm_32_1,'Anexo I – item 8.1.3','8.1.3. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES por até 2 (dois) anos.').
clause_of(et396_2026_norm_32_1,contrato_ocs_396_2026).
et_provenance(et396_2026_norm_32_1,et_ocs_396_2026,paragraphs([32])).
et_provenance_page(et396_2026_norm_32_1,et_ocs_396_2026,pages([22])).
document_unit_parent(et396_2026_norm_32_1,et396_2026_item_32).
et_clause_scope(et396_2026_norm_32_1,general).
et_legal_relation(et396_2026_norm_32_1,subjection,tecnetworking_servicos_e_solucoes_em_ti_ltda,be_subject_to_temporary_procurement_suspension,if_unjustified_breach_or_delay,general).
et_action_target(et396_2026_norm_32_1,be_subject_to_temporary_procurement_suspension,contractual_penalties).
instance_of(lm_et396_2026_norm_32_1,subjection).
instance_of(lm_et396_2026_norm_32_1,hsp_burden_or_lack).
legal_moment_source(lm_et396_2026_norm_32_1,et396_2026_norm_32_1).
legal_moment_bearer(lm_et396_2026_norm_32_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_et396_2026_norm_32_1,be_subject_to_temporary_procurement_suspension).
legal_moment_condition(lm_et396_2026_norm_32_1,if_unjustified_breach_or_delay).
legal_moment_part_of_agreement(lm_et396_2026_norm_32_1,contrato_ocs_396_2026).
et_source_item(et_ocs_396_2026,33,'8.2').
et_source_paragraph(et_ocs_396_2026,33,'8.2. O valor total das multas aplicadas não poderá exceder a 30% (trinta por cento) do valor global do respectivo Contrato;').
et_source_location(et_ocs_396_2026,33,pages([22])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_33,'Anexo I – item 8.2','8.2. O valor total das multas aplicadas não poderá exceder a 30% (trinta por cento) do valor global do respectivo Contrato;').
clause_of(et396_2026_item_33,contrato_ocs_396_2026).
et_provenance(et396_2026_item_33,et_ocs_396_2026,paragraphs([33])).
et_provenance_page(et396_2026_item_33,et_ocs_396_2026,pages([22])).
et_specification(et_ocs_396_2026,33,contractual_penalties,documented_item,'8.2. O valor total das multas aplicadas não poderá exceder a 30% (trinta por cento) do valor global do respectivo Contrato;').
contract_clause(contrato_ocs_396_2026,et396_2026_norm_33_1,'Anexo I – item 8.2','8.2. O valor total das multas aplicadas não poderá exceder a 30% (trinta por cento) do valor global do respectivo Contrato;').
clause_of(et396_2026_norm_33_1,contrato_ocs_396_2026).
et_provenance(et396_2026_norm_33_1,et_ocs_396_2026,paragraphs([33])).
et_provenance_page(et396_2026_norm_33_1,et_ocs_396_2026,pages([22])).
document_unit_parent(et396_2026_norm_33_1,et396_2026_item_33).
et_clause_scope(et396_2026_norm_33_1,general).
et_legal_relation(et396_2026_norm_33_1,immunity,tecnetworking_servicos_e_solucoes_em_ti_ltda,be_protected_by_total_fine_cap,if_fines_applied,general).
et_action_target(et396_2026_norm_33_1,be_protected_by_total_fine_cap,contractual_penalties).
instance_of(lm_et396_2026_norm_33_1,immunity).
instance_of(lm_et396_2026_norm_33_1,hsp_entitlement).
legal_moment_source(lm_et396_2026_norm_33_1,et396_2026_norm_33_1).
legal_moment_bearer(lm_et396_2026_norm_33_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_et396_2026_norm_33_1,be_protected_by_total_fine_cap).
legal_moment_condition(lm_et396_2026_norm_33_1,if_fines_applied).
legal_moment_part_of_agreement(lm_et396_2026_norm_33_1,contrato_ocs_396_2026).
et_source_item(et_ocs_396_2026,34,'8.3').
et_source_paragraph(et_ocs_396_2026,34,'8.3. Em qualquer hipótese de aplicação de penalidades, serão assegurados à Contratada o contraditório e a ampla defesa.').
et_source_location(et_ocs_396_2026,34,pages([22])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_34,'Anexo I – item 8.3','8.3. Em qualquer hipótese de aplicação de penalidades, serão assegurados à Contratada o contraditório e a ampla defesa.').
clause_of(et396_2026_item_34,contrato_ocs_396_2026).
et_provenance(et396_2026_item_34,et_ocs_396_2026,paragraphs([34])).
et_provenance_page(et396_2026_item_34,et_ocs_396_2026,pages([22])).
et_specification(et_ocs_396_2026,34,contractual_penalties,documented_item,'8.3. Em qualquer hipótese de aplicação de penalidades, serão assegurados à Contratada o contraditório e a ampla defesa.').
contract_clause(contrato_ocs_396_2026,et396_2026_norm_34_1,'Anexo I – item 8.3','8.3. Em qualquer hipótese de aplicação de penalidades, serão assegurados à Contratada o contraditório e a ampla defesa.').
clause_of(et396_2026_norm_34_1,contrato_ocs_396_2026).
et_provenance(et396_2026_norm_34_1,et_ocs_396_2026,paragraphs([34])).
et_provenance_page(et396_2026_norm_34_1,et_ocs_396_2026,pages([22])).
document_unit_parent(et396_2026_norm_34_1,et396_2026_item_34).
et_clause_scope(et396_2026_norm_34_1,general).
et_legal_relation(et396_2026_norm_34_1,right_to_action,tecnetworking_servicos_e_solucoes_em_ti_ltda,exercise_right_to_defense_and_adversarial_proceeding,if_sanction_applied,general).
et_action_target(et396_2026_norm_34_1,exercise_right_to_defense_and_adversarial_proceeding,contractual_penalties).
instance_of(lm_et396_2026_norm_34_1,right_to_action).
instance_of(lm_et396_2026_norm_34_1,hsp_entitlement).
legal_moment_source(lm_et396_2026_norm_34_1,et396_2026_norm_34_1).
legal_moment_bearer(lm_et396_2026_norm_34_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_et396_2026_norm_34_1,exercise_right_to_defense_and_adversarial_proceeding).
legal_moment_condition(lm_et396_2026_norm_34_1,if_sanction_applied).
legal_moment_part_of_agreement(lm_et396_2026_norm_34_1,contrato_ocs_396_2026).
et_source_item(et_ocs_396_2026,35,'9').
et_source_paragraph(et_ocs_396_2026,35,'9. PRAZO DE VIGÊNCIA DO CONTRATO').
et_source_location(et_ocs_396_2026,35,pages([22])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_35,'Anexo I – item 9','9. PRAZO DE VIGÊNCIA DO CONTRATO').
clause_of(et396_2026_item_35,contrato_ocs_396_2026).
et_provenance(et396_2026_item_35,et_ocs_396_2026,paragraphs([35])).
et_provenance_page(et396_2026_item_35,et_ocs_396_2026,pages([22])).
et_specification(et_ocs_396_2026,35,contracted_object,documented_item,'9. PRAZO DE VIGÊNCIA DO CONTRATO').
et_source_item(et_ocs_396_2026,36,'9.1').
et_source_paragraph(et_ocs_396_2026,36,'9.1. O contrato terá vigência a partir da data de sua assinatura até o término da vigência das licenças. As licenças MTR Pro terão vigência de 12 (doze) meses, contados da data de sua disponibilização no tenant Microsoft 365 do BNDES.').
et_source_location(et_ocs_396_2026,36,pages([22])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_36,'Anexo I – item 9.1','9.1. O contrato terá vigência a partir da data de sua assinatura até o término da vigência das licenças. As licenças MTR Pro terão vigência de 12 (doze) meses, contados da data de sua disponibilização no tenant Microsoft 365 do BNDES.').
clause_of(et396_2026_item_36,contrato_ocs_396_2026).
et_provenance(et396_2026_item_36,et_ocs_396_2026,paragraphs([36])).
et_provenance_page(et396_2026_item_36,et_ocs_396_2026,pages([22])).
et_specification(et_ocs_396_2026,36,microsoft_teams_rooms_pro_licenses,documented_item,'9.1. O contrato terá vigência a partir da data de sua assinatura até o término da vigência das licenças. As licenças MTR Pro terão vigência de 12 (doze) meses, contados da data de sua disponibilização no tenant Microsoft 365 do BNDES.').
contract_clause(contrato_ocs_396_2026,et396_2026_norm_36_1,'Anexo I – item 9.1','9.1. O contrato terá vigência a partir da data de sua assinatura até o término da vigência das licenças. As licenças MTR Pro terão vigência de 12 (doze) meses, contados da data de sua disponibilização no tenant Microsoft 365 do BNDES.').
clause_of(et396_2026_norm_36_1,contrato_ocs_396_2026).
et_provenance(et396_2026_norm_36_1,et_ocs_396_2026,paragraphs([36])).
et_provenance_page(et396_2026_norm_36_1,et_ocs_396_2026,pages([22])).
document_unit_parent(et396_2026_norm_36_1,et396_2026_item_36).
et_clause_scope(et396_2026_norm_36_1,general).
et_legal_relation(et396_2026_norm_36_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,ensure_license_validity_for_twelve_months,from_availability_in_customer_tenant,general).
et_action_target(et396_2026_norm_36_1,ensure_license_validity_for_twelve_months,microsoft_teams_rooms_pro_licenses).
instance_of(lm_et396_2026_norm_36_1,duty_to_act).
instance_of(lm_et396_2026_norm_36_1,hsp_burden_or_lack).
legal_moment_source(lm_et396_2026_norm_36_1,et396_2026_norm_36_1).
legal_moment_bearer(lm_et396_2026_norm_36_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_et396_2026_norm_36_1,ensure_license_validity_for_twelve_months).
legal_moment_condition(lm_et396_2026_norm_36_1,from_availability_in_customer_tenant).
legal_moment_part_of_agreement(lm_et396_2026_norm_36_1,contrato_ocs_396_2026).
et_source_item(et_ocs_396_2026,37,'9.2').
et_source_paragraph(et_ocs_396_2026,37,'9.2. O contrato poderá ser prorrogado, por mais 12 (doze) meses, a critério do BNDES.').
et_source_location(et_ocs_396_2026,37,pages([22])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_37,'Anexo I – item 9.2','9.2. O contrato poderá ser prorrogado, por mais 12 (doze) meses, a critério do BNDES.').
clause_of(et396_2026_item_37,contrato_ocs_396_2026).
et_provenance(et396_2026_item_37,et_ocs_396_2026,paragraphs([37])).
et_provenance_page(et396_2026_item_37,et_ocs_396_2026,pages([22])).
et_specification(et_ocs_396_2026,37,contract_term,documented_item,'9.2. O contrato poderá ser prorrogado, por mais 12 (doze) meses, a critério do BNDES.').
contract_clause(contrato_ocs_396_2026,et396_2026_norm_37_1,'Anexo I – item 9.2','9.2. O contrato poderá ser prorrogado, por mais 12 (doze) meses, a critério do BNDES.').
clause_of(et396_2026_norm_37_1,contrato_ocs_396_2026).
et_provenance(et396_2026_norm_37_1,et_ocs_396_2026,paragraphs([37])).
et_provenance_page(et396_2026_norm_37_1,et_ocs_396_2026,pages([22])).
document_unit_parent(et396_2026_norm_37_1,et396_2026_item_37).
et_clause_scope(et396_2026_norm_37_1,general).
et_legal_relation(et396_2026_norm_37_1,power,banco_nacional_de_desenvolvimento_economico_e_social_bndes,extend_contract_twelve_months,at_customer_discretion,general).
et_action_target(et396_2026_norm_37_1,extend_contract_twelve_months,contract_term).
instance_of(lm_et396_2026_norm_37_1,power).
instance_of(lm_et396_2026_norm_37_1,sc_entitlement).
legal_moment_source(lm_et396_2026_norm_37_1,et396_2026_norm_37_1).
legal_moment_bearer(lm_et396_2026_norm_37_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_et396_2026_norm_37_1,extend_contract_twelve_months).
legal_moment_condition(lm_et396_2026_norm_37_1,at_customer_discretion).
legal_moment_part_of_agreement(lm_et396_2026_norm_37_1,contrato_ocs_396_2026).
et_source_item(et_ocs_396_2026,38,'10').
et_source_paragraph(et_ocs_396_2026,38,'10. GARANTIA CONTRATUAL').
et_source_location(et_ocs_396_2026,38,pages([22])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_38,'Anexo I – item 10','10. GARANTIA CONTRATUAL').
clause_of(et396_2026_item_38,contrato_ocs_396_2026).
et_provenance(et396_2026_item_38,et_ocs_396_2026,paragraphs([38])).
et_provenance_page(et396_2026_item_38,et_ocs_396_2026,pages([22])).
et_specification(et_ocs_396_2026,38,contracted_object,documented_item,'10. GARANTIA CONTRATUAL').
et_source_item(et_ocs_396_2026,39,'10.1').
et_source_paragraph(et_ocs_396_2026,39,'10.1. Considerando os custos associados à emissão e gestão da garantia contratual e o valor global do contrato, é dispensada apresentação de garantia contratual, conforme estabelecido no inciso I do artigo 103 do Regulamento de Licitações e Contratos das Empresas Integrantes do Sistema BNDES (Resolução CA nº 02/2025 - BNDES). Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
et_source_location(et_ocs_396_2026,39,pages([22])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_39,'Anexo I – item 10.1','10.1. Considerando os custos associados à emissão e gestão da garantia contratual e o valor global do contrato, é dispensada apresentação de garantia contratual, conforme estabelecido no inciso I do artigo 103 do Regulamento de Licitações e Contratos das Empresas Integrantes do Sistema BNDES (Resolução CA nº 02/2025 - BNDES). Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
clause_of(et396_2026_item_39,contrato_ocs_396_2026).
et_provenance(et396_2026_item_39,et_ocs_396_2026,paragraphs([39])).
et_provenance_page(et396_2026_item_39,et_ocs_396_2026,pages([22])).
et_specification(et_ocs_396_2026,39,contractual_guarantee,documented_item,'10.1. Considerando os custos associados à emissão e gestão da garantia contratual e o valor global do contrato, é dispensada apresentação de garantia contratual, conforme estabelecido no inciso I do artigo 103 do Regulamento de Licitações e Contratos das Empresas Integrantes do Sistema BNDES (Resolução CA nº 02/2025 - BNDES). Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
contract_clause(contrato_ocs_396_2026,et396_2026_norm_39_1,'Anexo I – item 10.1','10.1. Considerando os custos associados à emissão e gestão da garantia contratual e o valor global do contrato, é dispensada apresentação de garantia contratual, conforme estabelecido no inciso I do artigo 103 do Regulamento de Licitações e Contratos das Empresas Integrantes do Sistema BNDES (Resolução CA nº 02/2025 - BNDES). Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
clause_of(et396_2026_norm_39_1,contrato_ocs_396_2026).
et_provenance(et396_2026_norm_39_1,et_ocs_396_2026,paragraphs([39])).
et_provenance_page(et396_2026_norm_39_1,et_ocs_396_2026,pages([22])).
document_unit_parent(et396_2026_norm_39_1,et396_2026_item_39).
et_clause_scope(et396_2026_norm_39_1,general).
et_legal_relation(et396_2026_norm_39_1,permission_to_omit,tecnetworking_servicos_e_solucoes_em_ti_ltda,omit_contractual_guarantee,none,general).
et_action_target(et396_2026_norm_39_1,omit_contractual_guarantee,contractual_guarantee).
instance_of(lm_et396_2026_norm_39_1,permission_to_omit).
instance_of(lm_et396_2026_norm_39_1,hsp_entitlement).
legal_moment_source(lm_et396_2026_norm_39_1,et396_2026_norm_39_1).
legal_moment_bearer(lm_et396_2026_norm_39_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_et396_2026_norm_39_1,omit_contractual_guarantee).
legal_moment_condition(lm_et396_2026_norm_39_1,none).
legal_moment_part_of_agreement(lm_et396_2026_norm_39_1,contrato_ocs_396_2026).
legal_relation_instance(et396_2026_norm_39_1,permission_to_omit,tecnetworking_servicos_e_solucoes_em_ti_ltda,omit_contractual_guarantee).
et_source_item(et_ocs_396_2026,40,'11').
et_source_paragraph(et_ocs_396_2026,40,'11. VALOR ESTIMADO').
et_source_location(et_ocs_396_2026,40,pages([23])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_40,'Anexo I – item 11','11. VALOR ESTIMADO').
clause_of(et396_2026_item_40,contrato_ocs_396_2026).
et_provenance(et396_2026_item_40,et_ocs_396_2026,paragraphs([40])).
et_provenance_page(et396_2026_item_40,et_ocs_396_2026,pages([23])).
et_specification(et_ocs_396_2026,40,contracted_object,documented_item,'11. VALOR ESTIMADO').
et_source_item(et_ocs_396_2026,41,'11.1').
et_source_paragraph(et_ocs_396_2026,41,'11.1. O valor estimado da presente contratação foi definido após pesquisa de preço realizada pela ATI/DEGAT/GCON.').
et_source_location(et_ocs_396_2026,41,pages([23])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_41,'Anexo I – item 11.1','11.1. O valor estimado da presente contratação foi definido após pesquisa de preço realizada pela ATI/DEGAT/GCON.').
clause_of(et396_2026_item_41,contrato_ocs_396_2026).
et_provenance(et396_2026_item_41,et_ocs_396_2026,paragraphs([41])).
et_provenance_page(et396_2026_item_41,et_ocs_396_2026,pages([23])).
et_specification(et_ocs_396_2026,41,contracted_object,documented_item,'11.1. O valor estimado da presente contratação foi definido após pesquisa de preço realizada pela ATI/DEGAT/GCON.').
et_source_item(et_ocs_396_2026,42,'12').
et_source_paragraph(et_ocs_396_2026,42,'12. OBRIGAÇÕES ESPECIAIS DA CONTRATADA').
et_source_location(et_ocs_396_2026,42,pages([23])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_42,'Anexo I – item 12','12. OBRIGAÇÕES ESPECIAIS DA CONTRATADA').
clause_of(et396_2026_item_42,contrato_ocs_396_2026).
et_provenance(et396_2026_item_42,et_ocs_396_2026,paragraphs([42])).
et_provenance_page(et396_2026_item_42,et_ocs_396_2026,pages([23])).
et_specification(et_ocs_396_2026,42,contracted_object,documented_item,'12. OBRIGAÇÕES ESPECIAIS DA CONTRATADA').
et_source_item(et_ocs_396_2026,43,'12.1').
et_source_paragraph(et_ocs_396_2026,43,'12.1. Caberá à Contratada cumprir as disposições regulamentares pertinentes a essas especificações técnicas, ficando ainda responsável, além de outras obrigações estipuladas no respectivo Contrato, por:').
et_source_location(et_ocs_396_2026,43,pages([23])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_43,'Anexo I – item 12.1','12.1. Caberá à Contratada cumprir as disposições regulamentares pertinentes a essas especificações técnicas, ficando ainda responsável, além de outras obrigações estipuladas no respectivo Contrato, por:').
clause_of(et396_2026_item_43,contrato_ocs_396_2026).
et_provenance(et396_2026_item_43,et_ocs_396_2026,paragraphs([43])).
et_provenance_page(et396_2026_item_43,et_ocs_396_2026,pages([23])).
et_specification(et_ocs_396_2026,43,contracted_object,documented_item,'12.1. Caberá à Contratada cumprir as disposições regulamentares pertinentes a essas especificações técnicas, ficando ainda responsável, além de outras obrigações estipuladas no respectivo Contrato, por:').
et_source_item(et_ocs_396_2026,44,'12.1.1').
et_source_paragraph(et_ocs_396_2026,44,'12.1.1. Indicar um profissional para a função de preposto da Contratada, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais, e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES.').
et_source_location(et_ocs_396_2026,44,pages([23])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_44,'Anexo I – item 12.1.1','12.1.1. Indicar um profissional para a função de preposto da Contratada, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais, e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES.').
clause_of(et396_2026_item_44,contrato_ocs_396_2026).
et_provenance(et396_2026_item_44,et_ocs_396_2026,paragraphs([44])).
et_provenance_page(et396_2026_item_44,et_ocs_396_2026,pages([23])).
et_specification(et_ocs_396_2026,44,contract_management,documented_item,'12.1.1. Indicar um profissional para a função de preposto da Contratada, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais, e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES.').
contract_clause(contrato_ocs_396_2026,et396_2026_norm_44_1,'Anexo I – item 12.1.1','12.1.1. Indicar um profissional para a função de preposto da Contratada, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais, e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES.').
clause_of(et396_2026_norm_44_1,contrato_ocs_396_2026).
et_provenance(et396_2026_norm_44_1,et_ocs_396_2026,paragraphs([44])).
et_provenance_page(et396_2026_norm_44_1,et_ocs_396_2026,pages([23])).
document_unit_parent(et396_2026_norm_44_1,et396_2026_item_44).
et_clause_scope(et396_2026_norm_44_1,general).
et_legal_relation(et396_2026_norm_44_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,appoint_contract_representative,none,general).
et_action_target(et396_2026_norm_44_1,appoint_contract_representative,contract_management).
instance_of(lm_et396_2026_norm_44_1,duty_to_act).
instance_of(lm_et396_2026_norm_44_1,hsp_burden_or_lack).
legal_moment_source(lm_et396_2026_norm_44_1,et396_2026_norm_44_1).
legal_moment_bearer(lm_et396_2026_norm_44_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_et396_2026_norm_44_1,appoint_contract_representative).
legal_moment_condition(lm_et396_2026_norm_44_1,none).
legal_moment_part_of_agreement(lm_et396_2026_norm_44_1,contrato_ocs_396_2026).
legal_relation_instance(et396_2026_norm_44_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,appoint_contract_representative).
contract_clause(contrato_ocs_396_2026,et396_2026_norm_44_2,'Anexo I – item 12.1.1','12.1.1. Indicar um profissional para a função de preposto da Contratada, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais, e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES.').
clause_of(et396_2026_norm_44_2,contrato_ocs_396_2026).
et_provenance(et396_2026_norm_44_2,et_ocs_396_2026,paragraphs([44])).
et_provenance_page(et396_2026_norm_44_2,et_ocs_396_2026,pages([23])).
document_unit_parent(et396_2026_norm_44_2,et396_2026_item_44).
et_clause_scope(et396_2026_norm_44_2,general).
et_legal_relation(et396_2026_norm_44_2,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,attend_followup_meetings,if_customer_requests,general).
et_action_target(et396_2026_norm_44_2,attend_followup_meetings,contract_management).
instance_of(lm_et396_2026_norm_44_2,duty_to_act).
instance_of(lm_et396_2026_norm_44_2,hsp_burden_or_lack).
legal_moment_source(lm_et396_2026_norm_44_2,et396_2026_norm_44_2).
legal_moment_bearer(lm_et396_2026_norm_44_2,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_et396_2026_norm_44_2,attend_followup_meetings).
legal_moment_condition(lm_et396_2026_norm_44_2,if_customer_requests).
legal_moment_part_of_agreement(lm_et396_2026_norm_44_2,contrato_ocs_396_2026).
et_source_item(et_ocs_396_2026,45,'12.1.2').
et_source_paragraph(et_ocs_396_2026,45,'12.1.2. Responder, em relação aos seus profissionais, por todas as despesas decorrentes da execução dos serviços, tais como: salários, seguros de acidente, taxas, impostos, contribuições, indenizações, vales-refeição, vales-transporte e outras que porventura venham a ser criadas e exigidas pelo Poder Público ou no instrumento coletivo da categoria.').
et_source_location(et_ocs_396_2026,45,pages([23])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_45,'Anexo I – item 12.1.2','12.1.2. Responder, em relação aos seus profissionais, por todas as despesas decorrentes da execução dos serviços, tais como: salários, seguros de acidente, taxas, impostos, contribuições, indenizações, vales-refeição, vales-transporte e outras que porventura venham a ser criadas e exigidas pelo Poder Público ou no instrumento coletivo da categoria.').
clause_of(et396_2026_item_45,contrato_ocs_396_2026).
et_provenance(et396_2026_item_45,et_ocs_396_2026,paragraphs([45])).
et_provenance_page(et396_2026_item_45,et_ocs_396_2026,pages([23])).
et_specification(et_ocs_396_2026,45,provider_staff,documented_item,'12.1.2. Responder, em relação aos seus profissionais, por todas as despesas decorrentes da execução dos serviços, tais como: salários, seguros de acidente, taxas, impostos, contribuições, indenizações, vales-refeição, vales-transporte e outras que porventura venham a ser criadas e exigidas pelo Poder Público ou no instrumento coletivo da categoria.').
contract_clause(contrato_ocs_396_2026,et396_2026_norm_45_1,'Anexo I – item 12.1.2','12.1.2. Responder, em relação aos seus profissionais, por todas as despesas decorrentes da execução dos serviços, tais como: salários, seguros de acidente, taxas, impostos, contribuições, indenizações, vales-refeição, vales-transporte e outras que porventura venham a ser criadas e exigidas pelo Poder Público ou no instrumento coletivo da categoria.').
clause_of(et396_2026_norm_45_1,contrato_ocs_396_2026).
et_provenance(et396_2026_norm_45_1,et_ocs_396_2026,paragraphs([45])).
et_provenance_page(et396_2026_norm_45_1,et_ocs_396_2026,pages([23])).
document_unit_parent(et396_2026_norm_45_1,et396_2026_item_45).
et_clause_scope(et396_2026_norm_45_1,general).
et_legal_relation(et396_2026_norm_45_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,bear_personnel_expenses,none,general).
et_action_target(et396_2026_norm_45_1,bear_personnel_expenses,provider_staff).
instance_of(lm_et396_2026_norm_45_1,duty_to_act).
instance_of(lm_et396_2026_norm_45_1,hsp_burden_or_lack).
legal_moment_source(lm_et396_2026_norm_45_1,et396_2026_norm_45_1).
legal_moment_bearer(lm_et396_2026_norm_45_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_et396_2026_norm_45_1,bear_personnel_expenses).
legal_moment_condition(lm_et396_2026_norm_45_1,none).
legal_moment_part_of_agreement(lm_et396_2026_norm_45_1,contrato_ocs_396_2026).
legal_relation_instance(et396_2026_norm_45_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,bear_personnel_expenses).
et_source_item(et_ocs_396_2026,46,'12.1.3').
et_source_paragraph(et_ocs_396_2026,46,'12.1.3. Ser responsável por quaisquer encargos de natureza civil, tributária, comercial, trabalhista ou previdenciária, decorrentes da execução dos serviços contratados, cumprindo ao BNDES, tão somente, o pagamento do preço na forma ajustada.').
et_source_location(et_ocs_396_2026,46,pages([23])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_46,'Anexo I – item 12.1.3','12.1.3. Ser responsável por quaisquer encargos de natureza civil, tributária, comercial, trabalhista ou previdenciária, decorrentes da execução dos serviços contratados, cumprindo ao BNDES, tão somente, o pagamento do preço na forma ajustada.').
clause_of(et396_2026_item_46,contrato_ocs_396_2026).
et_provenance(et396_2026_item_46,et_ocs_396_2026,paragraphs([46])).
et_provenance_page(et396_2026_item_46,et_ocs_396_2026,pages([23])).
et_specification(et_ocs_396_2026,46,contracted_services,documented_item,'12.1.3. Ser responsável por quaisquer encargos de natureza civil, tributária, comercial, trabalhista ou previdenciária, decorrentes da execução dos serviços contratados, cumprindo ao BNDES, tão somente, o pagamento do preço na forma ajustada.').
contract_clause(contrato_ocs_396_2026,et396_2026_norm_46_1,'Anexo I – item 12.1.3','12.1.3. Ser responsável por quaisquer encargos de natureza civil, tributária, comercial, trabalhista ou previdenciária, decorrentes da execução dos serviços contratados, cumprindo ao BNDES, tão somente, o pagamento do preço na forma ajustada.').
clause_of(et396_2026_norm_46_1,contrato_ocs_396_2026).
et_provenance(et396_2026_norm_46_1,et_ocs_396_2026,paragraphs([46])).
et_provenance_page(et396_2026_norm_46_1,et_ocs_396_2026,pages([23])).
document_unit_parent(et396_2026_norm_46_1,et396_2026_item_46).
et_clause_scope(et396_2026_norm_46_1,general).
et_legal_relation(et396_2026_norm_46_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,bear_legal_and_employment_charges,none,general).
et_action_target(et396_2026_norm_46_1,bear_legal_and_employment_charges,contracted_services).
instance_of(lm_et396_2026_norm_46_1,duty_to_act).
instance_of(lm_et396_2026_norm_46_1,hsp_burden_or_lack).
legal_moment_source(lm_et396_2026_norm_46_1,et396_2026_norm_46_1).
legal_moment_bearer(lm_et396_2026_norm_46_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_et396_2026_norm_46_1,bear_legal_and_employment_charges).
legal_moment_condition(lm_et396_2026_norm_46_1,none).
legal_moment_part_of_agreement(lm_et396_2026_norm_46_1,contrato_ocs_396_2026).
legal_relation_instance(et396_2026_norm_46_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,bear_legal_and_employment_charges).
et_source_item(et_ocs_396_2026,47,'12.1.4').
et_source_paragraph(et_ocs_396_2026,47,'12.1.4. Responder pelos danos comprovadamente causados à Administração ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto, quer sejam ocasionados por materiais, equipamentos ou mão-de-obra, em toda a área envolvida na execução dos serviços, bem como por erros ou falhas na execução ou administração dos serviços pertinentes ao objeto do contrato. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da Contratada.').
et_source_location(et_ocs_396_2026,47,pages([23])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_47,'Anexo I – item 12.1.4','12.1.4. Responder pelos danos comprovadamente causados à Administração ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto, quer sejam ocasionados por materiais, equipamentos ou mão-de-obra, em toda a área envolvida na execução dos serviços, bem como por erros ou falhas na execução ou administração dos serviços pertinentes ao objeto do contrato. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da Contratada.').
clause_of(et396_2026_item_47,contrato_ocs_396_2026).
et_provenance(et396_2026_item_47,et_ocs_396_2026,paragraphs([47])).
et_provenance_page(et396_2026_item_47,et_ocs_396_2026,pages([23])).
et_specification(et_ocs_396_2026,47,contracted_services,documented_item,'12.1.4. Responder pelos danos comprovadamente causados à Administração ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto, quer sejam ocasionados por materiais, equipamentos ou mão-de-obra, em toda a área envolvida na execução dos serviços, bem como por erros ou falhas na execução ou administração dos serviços pertinentes ao objeto do contrato. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da Contratada.').
contract_clause(contrato_ocs_396_2026,et396_2026_norm_47_1,'Anexo I – item 12.1.4','12.1.4. Responder pelos danos comprovadamente causados à Administração ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto, quer sejam ocasionados por materiais, equipamentos ou mão-de-obra, em toda a área envolvida na execução dos serviços, bem como por erros ou falhas na execução ou administração dos serviços pertinentes ao objeto do contrato. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da Contratada.').
clause_of(et396_2026_norm_47_1,contrato_ocs_396_2026).
et_provenance(et396_2026_norm_47_1,et_ocs_396_2026,paragraphs([47])).
et_provenance_page(et396_2026_norm_47_1,et_ocs_396_2026,pages([23])).
document_unit_parent(et396_2026_norm_47_1,et396_2026_item_47).
et_clause_scope(et396_2026_norm_47_1,general).
et_legal_relation(et396_2026_norm_47_1,subjection,tecnetworking_servicos_e_solucoes_em_ti_ltda,be_liable_for_proven_damage,if_provider_fault_or_intent,general).
et_action_target(et396_2026_norm_47_1,be_liable_for_proven_damage,contracted_services).
instance_of(lm_et396_2026_norm_47_1,subjection).
instance_of(lm_et396_2026_norm_47_1,hsp_burden_or_lack).
legal_moment_source(lm_et396_2026_norm_47_1,et396_2026_norm_47_1).
legal_moment_bearer(lm_et396_2026_norm_47_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_et396_2026_norm_47_1,be_liable_for_proven_damage).
legal_moment_condition(lm_et396_2026_norm_47_1,if_provider_fault_or_intent).
legal_moment_part_of_agreement(lm_et396_2026_norm_47_1,contrato_ocs_396_2026).
et_source_item(et_ocs_396_2026,48,'12.1.5').
et_source_paragraph(et_ocs_396_2026,48,'12.1.5. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a terceiros a responsabilidade por problemas ou falhas, não estando vedada a continuidade do Contrato se sobrevier regular reorganização societária, tal como cisão, incorporação ou fusão.').
et_source_location(et_ocs_396_2026,48,pages([23])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_48,'Anexo I – item 12.1.5','12.1.5. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a terceiros a responsabilidade por problemas ou falhas, não estando vedada a continuidade do Contrato se sobrevier regular reorganização societária, tal como cisão, incorporação ou fusão.').
clause_of(et396_2026_item_48,contrato_ocs_396_2026).
et_provenance(et396_2026_item_48,et_ocs_396_2026,paragraphs([48])).
et_provenance_page(et396_2026_item_48,et_ocs_396_2026,pages([23])).
et_specification(et_ocs_396_2026,48,contracted_scope,documented_item,'12.1.5. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a terceiros a responsabilidade por problemas ou falhas, não estando vedada a continuidade do Contrato se sobrevier regular reorganização societária, tal como cisão, incorporação ou fusão.').
contract_clause(contrato_ocs_396_2026,et396_2026_norm_48_1,'Anexo I – item 12.1.5','12.1.5. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a terceiros a responsabilidade por problemas ou falhas, não estando vedada a continuidade do Contrato se sobrevier regular reorganização societária, tal como cisão, incorporação ou fusão.').
clause_of(et396_2026_norm_48_1,contrato_ocs_396_2026).
et_provenance(et396_2026_norm_48_1,et_ocs_396_2026,paragraphs([48])).
et_provenance_page(et396_2026_norm_48_1,et_ocs_396_2026,pages([23])).
document_unit_parent(et396_2026_norm_48_1,et396_2026_item_48).
et_clause_scope(et396_2026_norm_48_1,general).
et_legal_relation(et396_2026_norm_48_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,assume_technical_and_administrative_responsibility,none,general).
et_action_target(et396_2026_norm_48_1,assume_technical_and_administrative_responsibility,contracted_scope).
instance_of(lm_et396_2026_norm_48_1,duty_to_act).
instance_of(lm_et396_2026_norm_48_1,hsp_burden_or_lack).
legal_moment_source(lm_et396_2026_norm_48_1,et396_2026_norm_48_1).
legal_moment_bearer(lm_et396_2026_norm_48_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_et396_2026_norm_48_1,assume_technical_and_administrative_responsibility).
legal_moment_condition(lm_et396_2026_norm_48_1,none).
legal_moment_part_of_agreement(lm_et396_2026_norm_48_1,contrato_ocs_396_2026).
legal_relation_instance(et396_2026_norm_48_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,assume_technical_and_administrative_responsibility).
et_source_item(et_ocs_396_2026,49,'12.1.6').
et_source_paragraph(et_ocs_396_2026,49,'12.1.6. Atender prontamente quaisquer exigências do representante do BNDES, no que diz respeito às suas necessidades.').
et_source_location(et_ocs_396_2026,49,pages([23])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_49,'Anexo I – item 12.1.6','12.1.6. Atender prontamente quaisquer exigências do representante do BNDES, no que diz respeito às suas necessidades.').
clause_of(et396_2026_item_49,contrato_ocs_396_2026).
et_provenance(et396_2026_item_49,et_ocs_396_2026,paragraphs([49])).
et_provenance_page(et396_2026_item_49,et_ocs_396_2026,pages([23])).
et_specification(et_ocs_396_2026,49,contracted_scope,documented_item,'12.1.6. Atender prontamente quaisquer exigências do representante do BNDES, no que diz respeito às suas necessidades.').
contract_clause(contrato_ocs_396_2026,et396_2026_norm_49_1,'Anexo I – item 12.1.6','12.1.6. Atender prontamente quaisquer exigências do representante do BNDES, no que diz respeito às suas necessidades.').
clause_of(et396_2026_norm_49_1,contrato_ocs_396_2026).
et_provenance(et396_2026_norm_49_1,et_ocs_396_2026,paragraphs([49])).
et_provenance_page(et396_2026_norm_49_1,et_ocs_396_2026,pages([23])).
document_unit_parent(et396_2026_norm_49_1,et396_2026_item_49).
et_clause_scope(et396_2026_norm_49_1,general).
et_legal_relation(et396_2026_norm_49_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,meet_customer_representative_demands,if_requested,general).
et_action_target(et396_2026_norm_49_1,meet_customer_representative_demands,contracted_scope).
instance_of(lm_et396_2026_norm_49_1,duty_to_act).
instance_of(lm_et396_2026_norm_49_1,hsp_burden_or_lack).
legal_moment_source(lm_et396_2026_norm_49_1,et396_2026_norm_49_1).
legal_moment_bearer(lm_et396_2026_norm_49_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_et396_2026_norm_49_1,meet_customer_representative_demands).
legal_moment_condition(lm_et396_2026_norm_49_1,if_requested).
legal_moment_part_of_agreement(lm_et396_2026_norm_49_1,contrato_ocs_396_2026).
et_source_item(et_ocs_396_2026,50,'12.1.7').
et_source_paragraph(et_ocs_396_2026,50,'12.1.7. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES.').
et_source_location(et_ocs_396_2026,50,pages([23])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_50,'Anexo I – item 12.1.7','12.1.7. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES.').
clause_of(et396_2026_item_50,contrato_ocs_396_2026).
et_provenance(et396_2026_item_50,et_ocs_396_2026,paragraphs([50])).
et_provenance_page(et396_2026_item_50,et_ocs_396_2026,pages([23])).
et_specification(et_ocs_396_2026,50,contracted_scope,documented_item,'12.1.7. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES.').
contract_clause(contrato_ocs_396_2026,et396_2026_norm_50_1,'Anexo I – item 12.1.7','12.1.7. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES.').
clause_of(et396_2026_norm_50_1,contrato_ocs_396_2026).
et_provenance(et396_2026_norm_50_1,et_ocs_396_2026,paragraphs([50])).
et_provenance_page(et396_2026_norm_50_1,et_ocs_396_2026,pages([23])).
document_unit_parent(et396_2026_norm_50_1,et396_2026_item_50).
et_clause_scope(et396_2026_norm_50_1,general).
et_legal_relation(et396_2026_norm_50_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,provide_requested_clarifications,if_requested,general).
et_action_target(et396_2026_norm_50_1,provide_requested_clarifications,contracted_scope).
instance_of(lm_et396_2026_norm_50_1,duty_to_act).
instance_of(lm_et396_2026_norm_50_1,hsp_burden_or_lack).
legal_moment_source(lm_et396_2026_norm_50_1,et396_2026_norm_50_1).
legal_moment_bearer(lm_et396_2026_norm_50_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_et396_2026_norm_50_1,provide_requested_clarifications).
legal_moment_condition(lm_et396_2026_norm_50_1,if_requested).
legal_moment_part_of_agreement(lm_et396_2026_norm_50_1,contrato_ocs_396_2026).
et_source_item(et_ocs_396_2026,51,'12.1.8').
et_source_paragraph(et_ocs_396_2026,51,'12.1.8. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização do Contrato.').
et_source_location(et_ocs_396_2026,51,pages([23])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_51,'Anexo I – item 12.1.8','12.1.8. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização do Contrato.').
clause_of(et396_2026_item_51,contrato_ocs_396_2026).
et_provenance(et396_2026_item_51,et_ocs_396_2026,paragraphs([51])).
et_provenance_page(et396_2026_item_51,et_ocs_396_2026,pages([23])).
et_specification(et_ocs_396_2026,51,contract_execution,documented_item,'12.1.8. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização do Contrato.').
contract_clause(contrato_ocs_396_2026,et396_2026_norm_51_1,'Anexo I – item 12.1.8','12.1.8. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização do Contrato.').
clause_of(et396_2026_norm_51_1,contrato_ocs_396_2026).
et_provenance(et396_2026_norm_51_1,et_ocs_396_2026,paragraphs([51])).
et_provenance_page(et396_2026_norm_51_1,et_ocs_396_2026,pages([23])).
document_unit_parent(et396_2026_norm_51_1,et396_2026_item_51).
et_clause_scope(et396_2026_norm_51_1,general).
et_legal_relation(et396_2026_norm_51_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,accept_customer_contract_inspection,none,general).
et_action_target(et396_2026_norm_51_1,accept_customer_contract_inspection,contract_execution).
instance_of(lm_et396_2026_norm_51_1,duty_to_act).
instance_of(lm_et396_2026_norm_51_1,hsp_burden_or_lack).
legal_moment_source(lm_et396_2026_norm_51_1,et396_2026_norm_51_1).
legal_moment_bearer(lm_et396_2026_norm_51_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_et396_2026_norm_51_1,accept_customer_contract_inspection).
legal_moment_condition(lm_et396_2026_norm_51_1,none).
legal_moment_part_of_agreement(lm_et396_2026_norm_51_1,contrato_ocs_396_2026).
legal_relation_instance(et396_2026_norm_51_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,accept_customer_contract_inspection).
et_source_item(et_ocs_396_2026,52,'12.1.9').
et_source_paragraph(et_ocs_396_2026,52,'12.1.9. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido nestas Especificações Técnicas.').
et_source_location(et_ocs_396_2026,52,pages([23])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_52,'Anexo I – item 12.1.9','12.1.9. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido nestas Especificações Técnicas.').
clause_of(et396_2026_item_52,contrato_ocs_396_2026).
et_provenance(et396_2026_item_52,et_ocs_396_2026,paragraphs([52])).
et_provenance_page(et396_2026_item_52,et_ocs_396_2026,pages([23])).
et_specification(et_ocs_396_2026,52,activities_under_provider_control,documented_item,'12.1.9. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido nestas Especificações Técnicas.').
contract_clause(contrato_ocs_396_2026,et396_2026_norm_52_1,'Anexo I – item 12.1.9','12.1.9. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido nestas Especificações Técnicas.').
clause_of(et396_2026_norm_52_1,contrato_ocs_396_2026).
et_provenance(et396_2026_norm_52_1,et_ocs_396_2026,paragraphs([52])).
et_provenance_page(et396_2026_norm_52_1,et_ocs_396_2026,pages([23])).
document_unit_parent(et396_2026_norm_52_1,et396_2026_item_52).
et_clause_scope(et396_2026_norm_52_1,general).
et_legal_relation(et396_2026_norm_52_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,adopt_security_measures_for_confidentiality,none,general).
et_action_target(et396_2026_norm_52_1,adopt_security_measures_for_confidentiality,activities_under_provider_control).
instance_of(lm_et396_2026_norm_52_1,duty_to_act).
instance_of(lm_et396_2026_norm_52_1,hsp_burden_or_lack).
legal_moment_source(lm_et396_2026_norm_52_1,et396_2026_norm_52_1).
legal_moment_bearer(lm_et396_2026_norm_52_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_et396_2026_norm_52_1,adopt_security_measures_for_confidentiality).
legal_moment_condition(lm_et396_2026_norm_52_1,none).
legal_moment_part_of_agreement(lm_et396_2026_norm_52_1,contrato_ocs_396_2026).
legal_relation_instance(et396_2026_norm_52_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,adopt_security_measures_for_confidentiality).
et_source_item(et_ocs_396_2026,53,'12.1.10').
et_source_paragraph(et_ocs_396_2026,53,'12.1.10. Limitar o acesso às informações aos seus gerentes, diretores e outros profissionais que estejam desempenhando ou supervisionando os trabalhos decorrentes do Contrato.').
et_source_location(et_ocs_396_2026,53,pages([23])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_53,'Anexo I – item 12.1.10','12.1.10. Limitar o acesso às informações aos seus gerentes, diretores e outros profissionais que estejam desempenhando ou supervisionando os trabalhos decorrentes do Contrato.').
clause_of(et396_2026_item_53,contrato_ocs_396_2026).
et_provenance(et396_2026_item_53,et_ocs_396_2026,paragraphs([53])).
et_provenance_page(et396_2026_item_53,et_ocs_396_2026,pages([23])).
et_specification(et_ocs_396_2026,53,customer_information,documented_item,'12.1.10. Limitar o acesso às informações aos seus gerentes, diretores e outros profissionais que estejam desempenhando ou supervisionando os trabalhos decorrentes do Contrato.').
contract_clause(contrato_ocs_396_2026,et396_2026_norm_53_1,'Anexo I – item 12.1.10','12.1.10. Limitar o acesso às informações aos seus gerentes, diretores e outros profissionais que estejam desempenhando ou supervisionando os trabalhos decorrentes do Contrato.').
clause_of(et396_2026_norm_53_1,contrato_ocs_396_2026).
et_provenance(et396_2026_norm_53_1,et_ocs_396_2026,paragraphs([53])).
et_provenance_page(et396_2026_norm_53_1,et_ocs_396_2026,pages([23])).
document_unit_parent(et396_2026_norm_53_1,et396_2026_item_53).
et_clause_scope(et396_2026_norm_53_1,general).
et_legal_relation(et396_2026_norm_53_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,limit_information_access_to_involved_staff,none,general).
et_action_target(et396_2026_norm_53_1,limit_information_access_to_involved_staff,customer_information).
instance_of(lm_et396_2026_norm_53_1,duty_to_act).
instance_of(lm_et396_2026_norm_53_1,hsp_burden_or_lack).
legal_moment_source(lm_et396_2026_norm_53_1,et396_2026_norm_53_1).
legal_moment_bearer(lm_et396_2026_norm_53_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_et396_2026_norm_53_1,limit_information_access_to_involved_staff).
legal_moment_condition(lm_et396_2026_norm_53_1,none).
legal_moment_part_of_agreement(lm_et396_2026_norm_53_1,contrato_ocs_396_2026).
legal_relation_instance(et396_2026_norm_53_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,limit_information_access_to_involved_staff).
et_source_item(et_ocs_396_2026,54,'12.1.11').
et_source_paragraph(et_ocs_396_2026,54,'12.1.11. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude desta contratação, bem como a respeito da execução e resultados obtidos no Contrato, inclusive após o término do seu prazo de vigência, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e privados, e não divulgar Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT ou utilizar quaisquer informações do BNDES junto a terceiros, das quais possa tomar conhecimento durante a execução do Contrato.').
et_source_location(et_ocs_396_2026,54,pages([23,24])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_54,'Anexo I – item 12.1.11','12.1.11. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude desta contratação, bem como a respeito da execução e resultados obtidos no Contrato, inclusive após o término do seu prazo de vigência, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e privados, e não divulgar Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT ou utilizar quaisquer informações do BNDES junto a terceiros, das quais possa tomar conhecimento durante a execução do Contrato.').
clause_of(et396_2026_item_54,contrato_ocs_396_2026).
et_provenance(et396_2026_item_54,et_ocs_396_2026,paragraphs([54])).
et_provenance_page(et396_2026_item_54,et_ocs_396_2026,pages([23,24])).
et_specification(et_ocs_396_2026,54,nonpublic_information_obtained,documented_item,'12.1.11. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude desta contratação, bem como a respeito da execução e resultados obtidos no Contrato, inclusive após o término do seu prazo de vigência, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e privados, e não divulgar Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT ou utilizar quaisquer informações do BNDES junto a terceiros, das quais possa tomar conhecimento durante a execução do Contrato.').
contract_clause(contrato_ocs_396_2026,et396_2026_norm_54_1,'Anexo I – item 12.1.11','12.1.11. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude desta contratação, bem como a respeito da execução e resultados obtidos no Contrato, inclusive após o término do seu prazo de vigência, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e privados, e não divulgar Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT ou utilizar quaisquer informações do BNDES junto a terceiros, das quais possa tomar conhecimento durante a execução do Contrato.').
clause_of(et396_2026_norm_54_1,contrato_ocs_396_2026).
et_provenance(et396_2026_norm_54_1,et_ocs_396_2026,paragraphs([54])).
et_provenance_page(et396_2026_norm_54_1,et_ocs_396_2026,pages([23,24])).
document_unit_parent(et396_2026_norm_54_1,et396_2026_item_54).
et_clause_scope(et396_2026_norm_54_1,general).
et_legal_relation(et396_2026_norm_54_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,maintain_confidentiality_of_nonpublic_information_obtained,if_information_obtained_in_contract_execution,general).
et_action_target(et396_2026_norm_54_1,maintain_confidentiality_of_nonpublic_information_obtained,nonpublic_information_obtained).
instance_of(lm_et396_2026_norm_54_1,duty_to_act).
instance_of(lm_et396_2026_norm_54_1,hsp_burden_or_lack).
legal_moment_source(lm_et396_2026_norm_54_1,et396_2026_norm_54_1).
legal_moment_bearer(lm_et396_2026_norm_54_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_et396_2026_norm_54_1,maintain_confidentiality_of_nonpublic_information_obtained).
legal_moment_condition(lm_et396_2026_norm_54_1,if_information_obtained_in_contract_execution).
legal_moment_part_of_agreement(lm_et396_2026_norm_54_1,contrato_ocs_396_2026).
et_source_item(et_ocs_396_2026,55,'12.1.12').
et_source_paragraph(et_ocs_396_2026,55,'12.1.12. Notificar prontamente ao BNDES qualquer divulgação ou uso não autorizado de informações que porventura tomar conhecimento, adotando todas as medidas recomendadas pelo BNDES para remediar qualquer divulgação ou uso.').
et_source_location(et_ocs_396_2026,55,pages([24])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_55,'Anexo I – item 12.1.12','12.1.12. Notificar prontamente ao BNDES qualquer divulgação ou uso não autorizado de informações que porventura tomar conhecimento, adotando todas as medidas recomendadas pelo BNDES para remediar qualquer divulgação ou uso.').
clause_of(et396_2026_item_55,contrato_ocs_396_2026).
et_provenance(et396_2026_item_55,et_ocs_396_2026,paragraphs([55])).
et_provenance_page(et396_2026_item_55,et_ocs_396_2026,pages([24])).
et_specification(et_ocs_396_2026,55,customer_information,documented_item,'12.1.12. Notificar prontamente ao BNDES qualquer divulgação ou uso não autorizado de informações que porventura tomar conhecimento, adotando todas as medidas recomendadas pelo BNDES para remediar qualquer divulgação ou uso.').
contract_clause(contrato_ocs_396_2026,et396_2026_norm_55_1,'Anexo I – item 12.1.12','12.1.12. Notificar prontamente ao BNDES qualquer divulgação ou uso não autorizado de informações que porventura tomar conhecimento, adotando todas as medidas recomendadas pelo BNDES para remediar qualquer divulgação ou uso.').
clause_of(et396_2026_norm_55_1,contrato_ocs_396_2026).
et_provenance(et396_2026_norm_55_1,et_ocs_396_2026,paragraphs([55])).
et_provenance_page(et396_2026_norm_55_1,et_ocs_396_2026,pages([24])).
document_unit_parent(et396_2026_norm_55_1,et396_2026_item_55).
et_clause_scope(et396_2026_norm_55_1,general).
et_legal_relation(et396_2026_norm_55_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,notify_unauthorized_disclosure_and_remediate,if_unauthorized_disclosure_known,general).
et_action_target(et396_2026_norm_55_1,notify_unauthorized_disclosure_and_remediate,customer_information).
instance_of(lm_et396_2026_norm_55_1,duty_to_act).
instance_of(lm_et396_2026_norm_55_1,hsp_burden_or_lack).
legal_moment_source(lm_et396_2026_norm_55_1,et396_2026_norm_55_1).
legal_moment_bearer(lm_et396_2026_norm_55_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_et396_2026_norm_55_1,notify_unauthorized_disclosure_and_remediate).
legal_moment_condition(lm_et396_2026_norm_55_1,if_unauthorized_disclosure_known).
legal_moment_part_of_agreement(lm_et396_2026_norm_55_1,contrato_ocs_396_2026).
et_source_item(et_ocs_396_2026,56,'12.1.13').
et_source_paragraph(et_ocs_396_2026,56,'12.1.13. Informar ao BNDES toda e qualquer irregularidade observada no curso da execução contratual. Não usar, copiar, duplicar ou de alguma outra forma reproduzir ou reter todas ou quaisquer informações do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço.').
et_source_location(et_ocs_396_2026,56,pages([24])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_56,'Anexo I – item 12.1.13','12.1.13. Informar ao BNDES toda e qualquer irregularidade observada no curso da execução contratual. Não usar, copiar, duplicar ou de alguma outra forma reproduzir ou reter todas ou quaisquer informações do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço.').
clause_of(et396_2026_item_56,contrato_ocs_396_2026).
et_provenance(et396_2026_item_56,et_ocs_396_2026,paragraphs([56])).
et_provenance_page(et396_2026_item_56,et_ocs_396_2026,pages([24])).
et_specification(et_ocs_396_2026,56,accessible_software,documented_item,'12.1.13. Informar ao BNDES toda e qualquer irregularidade observada no curso da execução contratual. Não usar, copiar, duplicar ou de alguma outra forma reproduzir ou reter todas ou quaisquer informações do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço.').
et_specification(et_ocs_396_2026,56,contract_execution,documented_item,'12.1.13. Informar ao BNDES toda e qualquer irregularidade observada no curso da execução contratual. Não usar, copiar, duplicar ou de alguma outra forma reproduzir ou reter todas ou quaisquer informações do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço.').
et_specification(et_ocs_396_2026,56,customer_information,documented_item,'12.1.13. Informar ao BNDES toda e qualquer irregularidade observada no curso da execução contratual. Não usar, copiar, duplicar ou de alguma outra forma reproduzir ou reter todas ou quaisquer informações do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço.').
contract_clause(contrato_ocs_396_2026,et396_2026_norm_56_1,'Anexo I – item 12.1.13','12.1.13. Informar ao BNDES toda e qualquer irregularidade observada no curso da execução contratual. Não usar, copiar, duplicar ou de alguma outra forma reproduzir ou reter todas ou quaisquer informações do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço.').
clause_of(et396_2026_norm_56_1,contrato_ocs_396_2026).
et_provenance(et396_2026_norm_56_1,et_ocs_396_2026,paragraphs([56])).
et_provenance_page(et396_2026_norm_56_1,et_ocs_396_2026,pages([24])).
document_unit_parent(et396_2026_norm_56_1,et396_2026_item_56).
et_clause_scope(et396_2026_norm_56_1,general).
et_legal_relation(et396_2026_norm_56_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,report_contract_irregularities,if_irregularity_observed,general).
et_action_target(et396_2026_norm_56_1,report_contract_irregularities,contract_execution).
instance_of(lm_et396_2026_norm_56_1,duty_to_act).
instance_of(lm_et396_2026_norm_56_1,hsp_burden_or_lack).
legal_moment_source(lm_et396_2026_norm_56_1,et396_2026_norm_56_1).
legal_moment_bearer(lm_et396_2026_norm_56_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_et396_2026_norm_56_1,report_contract_irregularities).
legal_moment_condition(lm_et396_2026_norm_56_1,if_irregularity_observed).
legal_moment_part_of_agreement(lm_et396_2026_norm_56_1,contrato_ocs_396_2026).
contract_clause(contrato_ocs_396_2026,et396_2026_norm_56_2,'Anexo I – item 12.1.13','12.1.13. Informar ao BNDES toda e qualquer irregularidade observada no curso da execução contratual. Não usar, copiar, duplicar ou de alguma outra forma reproduzir ou reter todas ou quaisquer informações do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço.').
clause_of(et396_2026_norm_56_2,contrato_ocs_396_2026).
et_provenance(et396_2026_norm_56_2,et_ocs_396_2026,paragraphs([56])).
et_provenance_page(et396_2026_norm_56_2,et_ocs_396_2026,pages([24])).
document_unit_parent(et396_2026_norm_56_2,et396_2026_item_56).
et_clause_scope(et396_2026_norm_56_2,general).
et_legal_relation(et396_2026_norm_56_2,duty_to_omit,tecnetworking_servicos_e_solucoes_em_ti_ltda,copy_reproduce_retain_customer_information,unless_prior_written_authorization,general).
et_action_target(et396_2026_norm_56_2,copy_reproduce_retain_customer_information,customer_information).
instance_of(lm_et396_2026_norm_56_2,duty_to_omit).
instance_of(lm_et396_2026_norm_56_2,hsp_burden_or_lack).
legal_moment_source(lm_et396_2026_norm_56_2,et396_2026_norm_56_2).
legal_moment_bearer(lm_et396_2026_norm_56_2,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_et396_2026_norm_56_2,copy_reproduce_retain_customer_information).
legal_moment_condition(lm_et396_2026_norm_56_2,unless_prior_written_authorization).
legal_moment_part_of_agreement(lm_et396_2026_norm_56_2,contrato_ocs_396_2026).
contract_clause(contrato_ocs_396_2026,et396_2026_norm_56_3,'Anexo I – item 12.1.13','12.1.13. Informar ao BNDES toda e qualquer irregularidade observada no curso da execução contratual. Não usar, copiar, duplicar ou de alguma outra forma reproduzir ou reter todas ou quaisquer informações do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço.').
clause_of(et396_2026_norm_56_3,contrato_ocs_396_2026).
et_provenance(et396_2026_norm_56_3,et_ocs_396_2026,paragraphs([56])).
et_provenance_page(et396_2026_norm_56_3,et_ocs_396_2026,pages([24])).
document_unit_parent(et396_2026_norm_56_3,et396_2026_item_56).
et_clause_scope(et396_2026_norm_56_3,general).
et_legal_relation(et396_2026_norm_56_3,duty_to_omit,tecnetworking_servicos_e_solucoes_em_ti_ltda,reverse_engineer_customer_or_third_party_software,if_accessed_in_service,general).
et_action_target(et396_2026_norm_56_3,reverse_engineer_customer_or_third_party_software,accessible_software).
instance_of(lm_et396_2026_norm_56_3,duty_to_omit).
instance_of(lm_et396_2026_norm_56_3,hsp_burden_or_lack).
legal_moment_source(lm_et396_2026_norm_56_3,et396_2026_norm_56_3).
legal_moment_bearer(lm_et396_2026_norm_56_3,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_et396_2026_norm_56_3,reverse_engineer_customer_or_third_party_software).
legal_moment_condition(lm_et396_2026_norm_56_3,if_accessed_in_service).
legal_moment_part_of_agreement(lm_et396_2026_norm_56_3,contrato_ocs_396_2026).
et_source_item(et_ocs_396_2026,57,'12.1.14').
et_source_paragraph(et_ocs_396_2026,57,'12.1.14. Identificar seus funcionários e informar os horários em que estes efetuarão serviços no BNDES.').
et_source_location(et_ocs_396_2026,57,pages([24])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_57,'Anexo I – item 12.1.14','12.1.14. Identificar seus funcionários e informar os horários em que estes efetuarão serviços no BNDES.').
clause_of(et396_2026_item_57,contrato_ocs_396_2026).
et_provenance(et396_2026_item_57,et_ocs_396_2026,paragraphs([57])).
et_provenance_page(et396_2026_item_57,et_ocs_396_2026,pages([24])).
et_specification(et_ocs_396_2026,57,customer_facilities,documented_item,'12.1.14. Identificar seus funcionários e informar os horários em que estes efetuarão serviços no BNDES.').
contract_clause(contrato_ocs_396_2026,et396_2026_norm_57_1,'Anexo I – item 12.1.14','12.1.14. Identificar seus funcionários e informar os horários em que estes efetuarão serviços no BNDES.').
clause_of(et396_2026_norm_57_1,contrato_ocs_396_2026).
et_provenance(et396_2026_norm_57_1,et_ocs_396_2026,paragraphs([57])).
et_provenance_page(et396_2026_norm_57_1,et_ocs_396_2026,pages([24])).
document_unit_parent(et396_2026_norm_57_1,et396_2026_item_57).
et_clause_scope(et396_2026_norm_57_1,general).
et_legal_relation(et396_2026_norm_57_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,identify_staff_and_report_service_hours,if_staff_perform_services_at_customer,general).
et_action_target(et396_2026_norm_57_1,identify_staff_and_report_service_hours,customer_facilities).
instance_of(lm_et396_2026_norm_57_1,duty_to_act).
instance_of(lm_et396_2026_norm_57_1,hsp_burden_or_lack).
legal_moment_source(lm_et396_2026_norm_57_1,et396_2026_norm_57_1).
legal_moment_bearer(lm_et396_2026_norm_57_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_et396_2026_norm_57_1,identify_staff_and_report_service_hours).
legal_moment_condition(lm_et396_2026_norm_57_1,if_staff_perform_services_at_customer).
legal_moment_part_of_agreement(lm_et396_2026_norm_57_1,contrato_ocs_396_2026).
et_source_item(et_ocs_396_2026,58,'12.1.15').
et_source_paragraph(et_ocs_396_2026,58,'12.1.15. Garantir que as pessoas com acesso a qualquer parte das informações do BNDES estejam cientes de sua natureza sigilosa e da obrigação relacionada a este fato.').
et_source_location(et_ocs_396_2026,58,pages([24])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_58,'Anexo I – item 12.1.15','12.1.15. Garantir que as pessoas com acesso a qualquer parte das informações do BNDES estejam cientes de sua natureza sigilosa e da obrigação relacionada a este fato.').
clause_of(et396_2026_item_58,contrato_ocs_396_2026).
et_provenance(et396_2026_item_58,et_ocs_396_2026,paragraphs([58])).
et_provenance_page(et396_2026_item_58,et_ocs_396_2026,pages([24])).
et_specification(et_ocs_396_2026,58,customer_information,documented_item,'12.1.15. Garantir que as pessoas com acesso a qualquer parte das informações do BNDES estejam cientes de sua natureza sigilosa e da obrigação relacionada a este fato.').
contract_clause(contrato_ocs_396_2026,et396_2026_norm_58_1,'Anexo I – item 12.1.15','12.1.15. Garantir que as pessoas com acesso a qualquer parte das informações do BNDES estejam cientes de sua natureza sigilosa e da obrigação relacionada a este fato.').
clause_of(et396_2026_norm_58_1,contrato_ocs_396_2026).
et_provenance(et396_2026_norm_58_1,et_ocs_396_2026,paragraphs([58])).
et_provenance_page(et396_2026_norm_58_1,et_ocs_396_2026,pages([24])).
document_unit_parent(et396_2026_norm_58_1,et396_2026_item_58).
et_clause_scope(et396_2026_norm_58_1,general).
et_legal_relation(et396_2026_norm_58_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,ensure_staff_awareness_of_confidentiality,if_staff_have_access,general).
et_action_target(et396_2026_norm_58_1,ensure_staff_awareness_of_confidentiality,customer_information).
instance_of(lm_et396_2026_norm_58_1,duty_to_act).
instance_of(lm_et396_2026_norm_58_1,hsp_burden_or_lack).
legal_moment_source(lm_et396_2026_norm_58_1,et396_2026_norm_58_1).
legal_moment_bearer(lm_et396_2026_norm_58_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_et396_2026_norm_58_1,ensure_staff_awareness_of_confidentiality).
legal_moment_condition(lm_et396_2026_norm_58_1,if_staff_have_access).
legal_moment_part_of_agreement(lm_et396_2026_norm_58_1,contrato_ocs_396_2026).
et_source_item(et_ocs_396_2026,59,'12.1.16').
et_source_paragraph(et_ocs_396_2026,59,'12.1.16. Manter, durante a vigência do Contrato, todas as condições exigidas na ocasião da contratação, comprovando-as sempre que solicitado pelo BNDES.').
et_source_location(et_ocs_396_2026,59,pages([24])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_59,'Anexo I – item 12.1.16','12.1.16. Manter, durante a vigência do Contrato, todas as condições exigidas na ocasião da contratação, comprovando-as sempre que solicitado pelo BNDES.').
clause_of(et396_2026_item_59,contrato_ocs_396_2026).
et_provenance(et396_2026_item_59,et_ocs_396_2026,paragraphs([59])).
et_provenance_page(et396_2026_item_59,et_ocs_396_2026,pages([24])).
et_specification(et_ocs_396_2026,59,qualification,documented_item,'12.1.16. Manter, durante a vigência do Contrato, todas as condições exigidas na ocasião da contratação, comprovando-as sempre que solicitado pelo BNDES.').
contract_clause(contrato_ocs_396_2026,et396_2026_norm_59_1,'Anexo I – item 12.1.16','12.1.16. Manter, durante a vigência do Contrato, todas as condições exigidas na ocasião da contratação, comprovando-as sempre que solicitado pelo BNDES.').
clause_of(et396_2026_norm_59_1,contrato_ocs_396_2026).
et_provenance(et396_2026_norm_59_1,et_ocs_396_2026,paragraphs([59])).
et_provenance_page(et396_2026_norm_59_1,et_ocs_396_2026,pages([24])).
document_unit_parent(et396_2026_norm_59_1,et396_2026_item_59).
et_clause_scope(et396_2026_norm_59_1,general).
et_legal_relation(et396_2026_norm_59_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,maintain_qualification_requirements,throughout_contract_term,general).
et_action_target(et396_2026_norm_59_1,maintain_qualification_requirements,qualification).
instance_of(lm_et396_2026_norm_59_1,duty_to_act).
instance_of(lm_et396_2026_norm_59_1,hsp_burden_or_lack).
legal_moment_source(lm_et396_2026_norm_59_1,et396_2026_norm_59_1).
legal_moment_bearer(lm_et396_2026_norm_59_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_et396_2026_norm_59_1,maintain_qualification_requirements).
legal_moment_condition(lm_et396_2026_norm_59_1,throughout_contract_term).
legal_moment_part_of_agreement(lm_et396_2026_norm_59_1,contrato_ocs_396_2026).
contract_clause(contrato_ocs_396_2026,et396_2026_norm_59_2,'Anexo I – item 12.1.16','12.1.16. Manter, durante a vigência do Contrato, todas as condições exigidas na ocasião da contratação, comprovando-as sempre que solicitado pelo BNDES.').
clause_of(et396_2026_norm_59_2,contrato_ocs_396_2026).
et_provenance(et396_2026_norm_59_2,et_ocs_396_2026,paragraphs([59])).
et_provenance_page(et396_2026_norm_59_2,et_ocs_396_2026,pages([24])).
document_unit_parent(et396_2026_norm_59_2,et396_2026_item_59).
et_clause_scope(et396_2026_norm_59_2,general).
et_legal_relation(et396_2026_norm_59_2,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,prove_qualification_requirements,if_customer_requests,general).
et_action_target(et396_2026_norm_59_2,prove_qualification_requirements,qualification).
instance_of(lm_et396_2026_norm_59_2,duty_to_act).
instance_of(lm_et396_2026_norm_59_2,hsp_burden_or_lack).
legal_moment_source(lm_et396_2026_norm_59_2,et396_2026_norm_59_2).
legal_moment_bearer(lm_et396_2026_norm_59_2,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_et396_2026_norm_59_2,prove_qualification_requirements).
legal_moment_condition(lm_et396_2026_norm_59_2,if_customer_requests).
legal_moment_part_of_agreement(lm_et396_2026_norm_59_2,contrato_ocs_396_2026).
et_source_item(et_ocs_396_2026,60,'12.1.17').
et_source_paragraph(et_ocs_396_2026,60,'12.1.17. Cumprir, durante a execução do Contrato, as leis federais, estaduais e municipais vigentes ou que entrarem em vigor, sendo a única responsável pelas infrações cometidas, convencionando-se, desde já, que o BNDES poderá descontar de qualquer crédito da Contratada a importância correspondente a eventuais pagamentos desta natureza que venha efetuar por imposição legal.').
et_source_location(et_ocs_396_2026,60,pages([24])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_60,'Anexo I – item 12.1.17','12.1.17. Cumprir, durante a execução do Contrato, as leis federais, estaduais e municipais vigentes ou que entrarem em vigor, sendo a única responsável pelas infrações cometidas, convencionando-se, desde já, que o BNDES poderá descontar de qualquer crédito da Contratada a importância correspondente a eventuais pagamentos desta natureza que venha efetuar por imposição legal.').
clause_of(et396_2026_item_60,contrato_ocs_396_2026).
et_provenance(et396_2026_item_60,et_ocs_396_2026,paragraphs([60])).
et_provenance_page(et396_2026_item_60,et_ocs_396_2026,pages([24])).
et_specification(et_ocs_396_2026,60,contracted_scope,documented_item,'12.1.17. Cumprir, durante a execução do Contrato, as leis federais, estaduais e municipais vigentes ou que entrarem em vigor, sendo a única responsável pelas infrações cometidas, convencionando-se, desde já, que o BNDES poderá descontar de qualquer crédito da Contratada a importância correspondente a eventuais pagamentos desta natureza que venha efetuar por imposição legal.').
contract_clause(contrato_ocs_396_2026,et396_2026_norm_60_1,'Anexo I – item 12.1.17','12.1.17. Cumprir, durante a execução do Contrato, as leis federais, estaduais e municipais vigentes ou que entrarem em vigor, sendo a única responsável pelas infrações cometidas, convencionando-se, desde já, que o BNDES poderá descontar de qualquer crédito da Contratada a importância correspondente a eventuais pagamentos desta natureza que venha efetuar por imposição legal.').
clause_of(et396_2026_norm_60_1,contrato_ocs_396_2026).
et_provenance(et396_2026_norm_60_1,et_ocs_396_2026,paragraphs([60])).
et_provenance_page(et396_2026_norm_60_1,et_ocs_396_2026,pages([24])).
document_unit_parent(et396_2026_norm_60_1,et396_2026_item_60).
et_clause_scope(et396_2026_norm_60_1,general).
et_legal_relation(et396_2026_norm_60_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,comply_with_applicable_law,none,general).
et_action_target(et396_2026_norm_60_1,comply_with_applicable_law,contracted_scope).
instance_of(lm_et396_2026_norm_60_1,duty_to_act).
instance_of(lm_et396_2026_norm_60_1,hsp_burden_or_lack).
legal_moment_source(lm_et396_2026_norm_60_1,et396_2026_norm_60_1).
legal_moment_bearer(lm_et396_2026_norm_60_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_et396_2026_norm_60_1,comply_with_applicable_law).
legal_moment_condition(lm_et396_2026_norm_60_1,none).
legal_moment_part_of_agreement(lm_et396_2026_norm_60_1,contrato_ocs_396_2026).
legal_relation_instance(et396_2026_norm_60_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,comply_with_applicable_law).
et_source_item(et_ocs_396_2026,61,'12.1.18').
et_source_paragraph(et_ocs_396_2026,61,'12.1.18. Impedir a participação, direta ou indireta, de empregado ou dirigente do BNDES e suas subsidiárias na execução do objeto do Contrato.').
et_source_location(et_ocs_396_2026,61,pages([24])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_61,'Anexo I – item 12.1.18','12.1.18. Impedir a participação, direta ou indireta, de empregado ou dirigente do BNDES e suas subsidiárias na execução do objeto do Contrato.').
clause_of(et396_2026_item_61,contrato_ocs_396_2026).
et_provenance(et396_2026_item_61,et_ocs_396_2026,paragraphs([61])).
et_provenance_page(et396_2026_item_61,et_ocs_396_2026,pages([24])).
et_specification(et_ocs_396_2026,61,contract_execution,documented_item,'12.1.18. Impedir a participação, direta ou indireta, de empregado ou dirigente do BNDES e suas subsidiárias na execução do objeto do Contrato.').
contract_clause(contrato_ocs_396_2026,et396_2026_norm_61_1,'Anexo I – item 12.1.18','12.1.18. Impedir a participação, direta ou indireta, de empregado ou dirigente do BNDES e suas subsidiárias na execução do objeto do Contrato.').
clause_of(et396_2026_norm_61_1,contrato_ocs_396_2026).
et_provenance(et396_2026_norm_61_1,et_ocs_396_2026,paragraphs([61])).
et_provenance_page(et396_2026_norm_61_1,et_ocs_396_2026,pages([24])).
document_unit_parent(et396_2026_norm_61_1,et396_2026_item_61).
et_clause_scope(et396_2026_norm_61_1,general).
et_legal_relation(et396_2026_norm_61_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,prevent_customer_employee_participation_or_favoritism,none,general).
et_action_target(et396_2026_norm_61_1,prevent_customer_employee_participation_or_favoritism,contract_execution).
instance_of(lm_et396_2026_norm_61_1,duty_to_act).
instance_of(lm_et396_2026_norm_61_1,hsp_burden_or_lack).
legal_moment_source(lm_et396_2026_norm_61_1,et396_2026_norm_61_1).
legal_moment_bearer(lm_et396_2026_norm_61_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_et396_2026_norm_61_1,prevent_customer_employee_participation_or_favoritism).
legal_moment_condition(lm_et396_2026_norm_61_1,none).
legal_moment_part_of_agreement(lm_et396_2026_norm_61_1,contrato_ocs_396_2026).
legal_relation_instance(et396_2026_norm_61_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,prevent_customer_employee_participation_or_favoritism).
et_source_item(et_ocs_396_2026,62,'12.1.19').
et_source_paragraph(et_ocs_396_2026,62,'12.1.19. Adotar, sempre que cabível, na execução do Contrato, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição.').
et_source_location(et_ocs_396_2026,62,pages([24])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_62,'Anexo I – item 12.1.19','12.1.19. Adotar, sempre que cabível, na execução do Contrato, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição.').
clause_of(et396_2026_item_62,contrato_ocs_396_2026).
et_provenance(et396_2026_item_62,et_ocs_396_2026,paragraphs([62])).
et_provenance_page(et396_2026_item_62,et_ocs_396_2026,pages([24])).
et_specification(et_ocs_396_2026,62,contract_execution,documented_item,'12.1.19. Adotar, sempre que cabível, na execução do Contrato, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição.').
contract_clause(contrato_ocs_396_2026,et396_2026_norm_62_1,'Anexo I – item 12.1.19','12.1.19. Adotar, sempre que cabível, na execução do Contrato, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição.').
clause_of(et396_2026_norm_62_1,contrato_ocs_396_2026).
et_provenance(et396_2026_norm_62_1,et_ocs_396_2026,paragraphs([62])).
et_provenance_page(et396_2026_norm_62_1,et_ocs_396_2026,pages([24])).
document_unit_parent(et396_2026_norm_62_1,et396_2026_item_62).
et_clause_scope(et396_2026_norm_62_1,general).
et_legal_relation(et396_2026_norm_62_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,adopt_environmental_sustainability_practices,as_applicable,general).
et_action_target(et396_2026_norm_62_1,adopt_environmental_sustainability_practices,contract_execution).
instance_of(lm_et396_2026_norm_62_1,duty_to_act).
instance_of(lm_et396_2026_norm_62_1,hsp_burden_or_lack).
legal_moment_source(lm_et396_2026_norm_62_1,et396_2026_norm_62_1).
legal_moment_bearer(lm_et396_2026_norm_62_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_et396_2026_norm_62_1,adopt_environmental_sustainability_practices).
legal_moment_condition(lm_et396_2026_norm_62_1,as_applicable).
legal_moment_part_of_agreement(lm_et396_2026_norm_62_1,contrato_ocs_396_2026).
et_source_item(et_ocs_396_2026,63,'12.1.20').
et_source_paragraph(et_ocs_396_2026,63,'12.1.20. Responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos seus profissionais alocados na execução do Contrato, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES.').
et_source_location(et_ocs_396_2026,63,pages([24])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_63,'Anexo I – item 12.1.20','12.1.20. Responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos seus profissionais alocados na execução do Contrato, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES.').
clause_of(et396_2026_item_63,contrato_ocs_396_2026).
et_provenance(et396_2026_item_63,et_ocs_396_2026,paragraphs([63])).
et_provenance_page(et396_2026_item_63,et_ocs_396_2026,pages([24])).
et_specification(et_ocs_396_2026,63,customer_facilities,documented_item,'12.1.20. Responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos seus profissionais alocados na execução do Contrato, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES.').
contract_clause(contrato_ocs_396_2026,et396_2026_norm_63_1,'Anexo I – item 12.1.20','12.1.20. Responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos seus profissionais alocados na execução do Contrato, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES.').
clause_of(et396_2026_norm_63_1,contrato_ocs_396_2026).
et_provenance(et396_2026_norm_63_1,et_ocs_396_2026,paragraphs([63])).
et_provenance_page(et396_2026_norm_63_1,et_ocs_396_2026,pages([24])).
document_unit_parent(et396_2026_norm_63_1,et396_2026_item_63).
et_clause_scope(et396_2026_norm_63_1,general).
et_legal_relation(et396_2026_norm_63_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,ensure_staff_complies_with_facility_security_identification_and_access_rules,if_staff_allocated,general).
et_action_target(et396_2026_norm_63_1,ensure_staff_complies_with_facility_security_identification_and_access_rules,customer_facilities).
instance_of(lm_et396_2026_norm_63_1,duty_to_act).
instance_of(lm_et396_2026_norm_63_1,hsp_burden_or_lack).
legal_moment_source(lm_et396_2026_norm_63_1,et396_2026_norm_63_1).
legal_moment_bearer(lm_et396_2026_norm_63_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_et396_2026_norm_63_1,ensure_staff_complies_with_facility_security_identification_and_access_rules).
legal_moment_condition(lm_et396_2026_norm_63_1,if_staff_allocated).
legal_moment_part_of_agreement(lm_et396_2026_norm_63_1,contrato_ocs_396_2026).
et_source_item(et_ocs_396_2026,64,'12.1.21').
et_source_paragraph(et_ocs_396_2026,64,'12.1.21. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços. Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
et_source_location(et_ocs_396_2026,64,pages([24])).
contract_clause(contrato_ocs_396_2026,et396_2026_item_64,'Anexo I – item 12.1.21','12.1.21. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços. Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
clause_of(et396_2026_item_64,contrato_ocs_396_2026).
et_provenance(et396_2026_item_64,et_ocs_396_2026,paragraphs([64])).
et_provenance_page(et396_2026_item_64,et_ocs_396_2026,pages([24])).
et_specification(et_ocs_396_2026,64,contracted_scope,documented_item,'12.1.21. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços. Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
contract_clause(contrato_ocs_396_2026,et396_2026_norm_64_1,'Anexo I – item 12.1.21','12.1.21. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços. Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
clause_of(et396_2026_norm_64_1,contrato_ocs_396_2026).
et_provenance(et396_2026_norm_64_1,et_ocs_396_2026,paragraphs([64])).
et_provenance_page(et396_2026_norm_64_1,et_ocs_396_2026,pages([24])).
document_unit_parent(et396_2026_norm_64_1,et396_2026_item_64).
et_clause_scope(et396_2026_norm_64_1,general).
et_legal_relation(et396_2026_norm_64_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,assume_technical_and_administrative_responsibility,none,general).
et_action_target(et396_2026_norm_64_1,assume_technical_and_administrative_responsibility,contracted_scope).
instance_of(lm_et396_2026_norm_64_1,duty_to_act).
instance_of(lm_et396_2026_norm_64_1,hsp_burden_or_lack).
legal_moment_source(lm_et396_2026_norm_64_1,et396_2026_norm_64_1).
legal_moment_bearer(lm_et396_2026_norm_64_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_et396_2026_norm_64_1,assume_technical_and_administrative_responsibility).
legal_moment_condition(lm_et396_2026_norm_64_1,none).
legal_moment_part_of_agreement(lm_et396_2026_norm_64_1,contrato_ocs_396_2026).
legal_relation_instance(et396_2026_norm_64_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,assume_technical_and_administrative_responsibility).
annex_source_unit(doc_ocs_396_2026,2,annex2_396_2026_page_25,[25],'ANEXO II: PROPOSTA 15 de setembro').
annex_source_unit(doc_ocs_396_2026,2,annex2_396_2026_page_26,[26],'ANEXO II PROPOSTA DE PREÇOS Pregão Eletrônico N° 4/2026 PROPOSTA ORÇAMENTÁRIA Pregão Eletrônico N° 4/2026 Recife, 15 de setembro de 2026 Cliente: BNDES DADOS DA EMPRESA: RAZÃO SOCIAL: TECNETWORKING SERVICOS E SOLUCOES EM TI LTDA CNPJ Nº: 21.748.841/0001-51 INSCRIÇÃO ESTADUAL N°: 0608704-35 INSCRIÇÃO MUNICIPAL: 10961 ENDEREÇO: AV PRESIDENTE CASTELO BRANCO 249, A, Bairro Timbó CIDADE: ABREU E LIMA/PE ś CEP: 53.520-020 ENDEREÇO PARA CORRESPONDÊNCIA (Matriz): Avenida Presidente Castelo Branco, 249, Timbó CIDADE: Abreu e Lima/PE ś CEP: 53520-020 REPRESENTANTE LEGAL. NOME: ZAIMISON ANTONES RODRIGUES CARTAXO ESTADO CIVIL: SOLTEIRO IDENTIDADE: 7908028 SDS/PE CPF: 093.902.504-39 NACIONALIDADE: BRASILEIRO DADOS BANCÁRIOS: Banco Número Agência Conta Corrente BANCO DO BRASIL S.A. 001 3503-3 41023-3 Telefones: PE: (81) 4108-0823 | SP: (11) 3230-2592 |Email: sac@tecnetbr.com ͻ ^ŝƚĞ͗ ǁǁǁ͘ƚĞĐŶĞƚbr.com 2 de 6').
annex_source_unit(doc_ocs_396_2026,2,annex2_396_2026_page_27,[27],'PROPOSTA DE PREÇOS Pregão Eletrônico N° 4/2026 A empresa TECNETWORKING SERVICOS E SOLUCOES EM TI LTDA, estabelecida na AV PRESIDENTE CASTELO BRANCO 249, CEP Nº 53.520-020, Timbó, Abreu e Lima/PE, fone: (81) 4108-0823, inscrita no CNPJ sob o nº: 21.748.841/0001-51, vem apresentar proposta para os serviços abaixo especificados e de acordo com as condições estabelecidas no edital e seus anexos: Item Descrição Marca Qtd. Valor Unitário Valor Total 1 Licenças MTR Pro (12 meses) Microsoft 87 R$2.310,34 R$200.999,58 VALOR DUZENTOS MIL, NOVECENTOS E NOVENTA E R$200.999,58 TOTAL NOVE REAIS E CINQUENTA E OITO CENTAVOS Prazo de Validade da Proposta ( 90 ) dias O Licitante TECNETWORKING SERVICOS E SOLUCOES EM TI LTDA declara ter ciência e aceitar todas as exigências do Edital do Pregão em referência, bem como todas as condições de execução do objeto, propondo sua execução pelo valor global de R$ 200.999,58 (duzentos mil, novecentos e noventa e nove reais e cinquenta e oito centavos), observados os valores unitários cotados na tabela de preços a seguir. Declara, ainda, que o valor proposto inclui todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhistas, contribuições, transporte, viagens, seguro e insumos), necessários ao cumprimento integral do objeto. Por fim, o Licitante TECNETWORKING SERVICOS E SOLUCOES EM TI LTDA informa que a validade da presente proposta é de 90 (noventa) dias. DECLARAMOS QUE NÃO ESTAMOS IMPEDIDOS DE PARTICIPAR DE LICITAÇÃO EM QUALQUER ÓRGÃO OU ENTIDADE DA ADMINISTRAÇÃO PÚBLICA DIRETA OU INDIRETA DE QUALQUER DAS ESFERAS DE GOVERNO. DADOS DA LICITANTE: Nome Empresarial: TECNETWORKING SERVICOS E SOLUCOES EM TI LTDA Telefones: PE: (81) 4108-0823 | SP: (11) 3230-2592 |Email: sac@tecnetbr.com ͻ ^ŝƚĞ͗ ǁǁǁ͘ƚĞĐŶĞƚbr.com 3 de 6').
annex_source_unit(doc_ocs_396_2026,2,annex2_396_2026_page_28,[28],'PROPOSTA DE PREÇOS Pregão Eletrônico N° 4/2026 CNPJ: 21.748.841/0001-51 Endereço: AV PRESIDENTE CASTELO BRANCO , 249 CEP: 53520-020 Cidade: Abreu e Lima-PE UF:PE Tel/Fax: 81 4108-0823 DADOS DO REPRESENTANTE LEGAL DA LICITANTE PARA ASSINATURA DO CONTRATO: Nome: ZAIMISON ANTONES RODRIGUES CARTAXO Endereço: AV PRESIDENTE CASTELO BRANCO, 249 CEP: 53520-020 Cidade: Abreu e Lima UF:PE CPF: 093902504-39 Cargo/Função: CEO RG: 7908028 Órgão Expedidor: SDS/PE Naturalidade: Abreu e Nacionalidade: Brasileiro Lima Declarações A empresa TECNETWORKING SERVICOS E SOLUCOES EM TI LTDA, estabelecida na AV PRESIDENTE CASTELO BRANCO 249, CEP Nº 53.520-020, Timbó, Abreu e Lima/PE, fone: (81) 4108-0823, inscrita no CNPJ sob o nº: 21.748.841/0001-51, declara que: Conhecemos todas as informações e condições locais para o cumprimento das obrigações objeto da contratação. Para fins do disposto no inciso VI, do artigo 68, da Lei Federal nº 14.133/2021, sob as penas da legislação aplicável, que não emprega menores de 18 (dezoito) anos em trabalho noturno, perigoso ou insalubre e não emprega menor de dezesseis anos, salvo aqueles em contrato de aprendiz, maiores de quatorze anos. Sob as penas da legislação aplicável, que não se encontra em processo de falência, liquidação judicial ou extrajudicial, insolvência, administração especial temporária ou sob intervenção do órgão fiscalizador competente. Não foi declarada inidônea por qualquer esfera federativa, não estando proibida de licitar ou contratar com a ADMINISTRAÇÃO PÚBLICA por estar incluída no Cadastro Nacional de Empresas Punidas - CNEP e no Cadastro Nacional de Empresas Inidôneas e Suspensas ś CEIS; Se compromete a comunicar a ocorrência de quaisquer fatos supervenientes relacionados com o objeto desta declaração; Telefones: PE: (81) 4108-0823 | SP: (11) 3230-2592 |Email: sac@tecnetbr.com ͻ ^ŝƚĞ͗ ǁǁǁ͘ƚĞĐŶĞƚbr.com 4 de 6').
annex_source_unit(doc_ocs_396_2026,2,annex2_396_2026_page_29,[29],'PROPOSTA DE PREÇOS Pregão Eletrônico N° 4/2026 Não está condenada, por sentença transitada em julgado, à pena de interdição de direitos devido à prática de crimes ambientais, conforme disciplinado no artigo 10, da Lei Federal nº 9.605/1998. Declaramos conhecer e nos submeter integralmente a todas as cláusulas e condições do Edital de Licitação do qual esta proposta é parte integrante. Os preços mantidos na proposta escrita e naqueles que porventura vierem a ser ofertados através de lances verbais, estão incluídos todos os encargos trabalhistas, previdenciários, fiscais, comerciais, de transporte, entrega (frete) e outros de qualquer natureza que se fizerem indispensáveis à perfeita contratação do objeto da licitação. Declaro que estou ciente e concordo com as condições contidas no edital e seus anexos, bem como de que cumpro plenamente os requisitos de habilitação definidos no edital. Declaro sob as penas da lei, que até a presente data inexistem fatos impeditivos para a minha habilitação no presente processo licitatório, ciente da obrigatoriedade de declarar ocorrências posteriores. Declaro que a proposta apresentada para essa licitação foi elaborada de maneira independente, de acordo com o que é estabelecido na Instrução Normativa Nº 2 de 16 de setembro de 2009 da SLTI/MP. Declaro que não possuo, em minha cadeia produtiva, empregados executando trabalho degradante ou forçado, observando o disposto nos incisos III e IV do art.1º e no inciso III do art.5º da Constituição Federal. Declaro que, conforme disposto no art. 93 da Lei nº 8.213, de 24 de julho de 1991, estou ciente do cumprimento da reserva de cargos prevista em lei para pessoa com deficiência ou para reabilitado da Previdência Social e que, se aplicado ao número de funcionários da minha empresa, atendo às regras de acessibilidade previstas na legislação. Declaro sob as penas da Lei, que cumpro a cota de aprendizagem nos termos estabelecidos no art. 429 da CLT Que para a apresentação de proposta ao referido Edital, NÃO houve ocorrência de Š5HJLVWUR GH 2SRUWXQLGDGHš GH PRGR D garantir o princípio constitucional da isonomia e a seleção da proposta mais vantajosa para a Administração Pública Dados da Empresa: TECNETWORKING SERVICOS E SOLUCOES EM TI LTDA CNPJ Nº: 21.748.841/0001-51 Telefones: PE: (81) 4108-0823 | SP: (11) 3230-2592 |Email: sac@tecnetbr.com ͻ ^ŝƚĞ͗ ǁǁǁ͘ƚĞĐŶĞƚbr.com 5 de 6').
annex_source_unit(doc_ocs_396_2026,2,annex2_396_2026_page_30,[30],'PROPOSTA DE PREÇOS Pregão Eletrônico N° 4/2026 INSCRIÇÃO ESTADUAL N°: Isento INSCRIÇÃO MUNICIPAL: 10961 ENDEREÇO: AV PRESIDENTE CASTELO BRANCO 249, ANEXO: B, Bairro Timbó CIDADE: ABREU E LIMA/PE ś CEP: 53.520-020 ENDEREÇO PARA CORRESPONDÊNCIA: Avenida Presidente Castelo Branco, 249, Anexo B, Timbó CIDADE: Abreu e Lima/PE ś CEP: 53520-020 Telefone: (81) 4108-0823 E-mail:SAC@tecnetbr.com Dados do representante legal: Zaimison Antones Rodrigues Cartaxo CPF: 093.902.504-39 RG: 7908028 SDS/PE Estado Civil: Solteiro Cargo: Representante legal Atenciosamente, ZAIMISON ANTONES Assinado de forma digital por ZAIMISON ANTONES RODRIGUES RODRIGUES CARTAXO:09390250439 CARTAXO:09390250439 Dados: 2026.09.15 17:48:02 -03''00'' Telefones: PE: (81) 4108-0823 | SP: (11) 3230-2592 |Email: sac@tecnetbr.com ͻ ^ŝƚĞ͗ ǁǁǁ͘ƚĞĐŶĞƚbr.com 6 de 6').
annex_source_unit(doc_ocs_396_2026,3,annex3_396_2026_page_31,[31],'ANEXO III - MATRIZ DE RISCOS Categoria Descrição Consequência Medidas Mitigadoras Alocação do Risco do Risco Atraso no cronograma de Exigência de cronograma detalhado; Atraso na disponibilização das licenças no Risco modernização das salas e Aplicação de Glosa (0,5% ao dia) e tenant Microsoft 365 do BNDES por culpa da Contratada indisponibilidade do serviço para os Multas contratuais; Acompanhamento Atinente Ao Contratada. usuários. fiscalizatório rigoroso. Tempo da Fatos retardadores ou impeditivos da Execução Planejamento logístico da Contratada; execução próprios do risco ordinário (ex: Atraso na entrega e aumento do Previsão de prazos realistas no Edital (30 Contratada bloqueios comerciais ou políticos, sobretaxas custo operacional da contratada. dias). comerciais). Alteração de enquadramento tributário ou Planejamento tributário da empresa; erro na avaliação da hipótese de incidência Aumento ou diminuição do lucro da Exigência de regularidade fiscal para Contratada tributária (especialmente na importação de Contratada. pagamentos. Risco da TI). Atividade Diminuição da margem de lucro da Variação da taxa de câmbio (Dólar) afetando Instrumentos financeiros de proteção Empresarial Contratada (pois o preço é fixo em Contratada o custo das licenças Microsoft. cambial (hedge) por parte da Contratada; Reais). Elevação dos custos operacionais (mão de Desequilíbrio econômico-financeiro Previsão de repactuação/reajuste para a obra técnica, deslocamento, insumos) para a BNDES do contrato. renovação das licenças. disponibilização das licenças. Risco Técnico e Falha na ativação ou mau funcionamento das Inoperância das salas de reunião e Penalidades rigorosas por interrupção de Contratada licenças Microsoft Teams Rooms. prejuízo à atividade fim do BNDES. serviço. Operacional Risco Responsabilização do BNDES por Retenção de pagamento e compensação Débito ou crédito tributário ou Tributário e recolhimento indevido ou ausência de com valores devidos; Verificação rigorosa Contratada fiscal. Fiscal recolhimento tributário. das Notas Fiscais.').
annex_source_unit(doc_ocs_396_2026,4,annex4_396_2026_page_32,[32],'ANEXO IV – TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL TECNETWORKING SERVIÇOS E SOLUÇÕES EM TI LTDA, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 396/2026, celebrado, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas;').
annex_source_unit(doc_ocs_396_2026,4,annex4_396_2026_page_33,[33],'III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 396/2026. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 396/2026, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 396/2026, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial, dado pessoal a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único').
annex_source_unit(doc_ocs_396_2026,4,annex4_396_2026_page_34,[34],'O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 396/2026, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais que tiver acesso em razão de seu relacionamento com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e').
annex_source_unit(doc_ocs_396_2026,4,annex4_396_2026_page_35,[35],'b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA NONA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 396/2026. DE ACORDO, RESPONSÁVEL').
annex_source_unit(doc_ocs_396_2026,5,annex5_396_2026_page_36,[36],'ANEXO V – TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS (identificação – Nome e CPF) , doravante designado simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 396/2026, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO SISTEMA BNDES;').
annex_source_unit(doc_ocs_396_2026,5,annex5_396_2026_page_37,[37],'II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 396/2026. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 396/2026, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 396/2026, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial e dados pessoais a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES.').
annex_source_unit(doc_ocs_396_2026,5,annex5_396_2026_page_38,[38],'Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais a que tiver acesso em razão do Contrato OCS nº 396/2026, com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, as EMPRESAS DO SISTEMA BNDES, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais.').
annex_source_unit(doc_ocs_396_2026,5,annex5_396_2026_page_39,[39],'CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº 396/2026, e abrangem as informações presentes e futuras. DE ACORDO, Rio de Janeiro, de de 20 . RESPONSÁVEL').
annex_source_unit(doc_ocs_396_2026,4,annex4_396_2026_preamble,[32],'ANEXO IV – TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL TECNETWORKING SERVIÇOS E SOLUÇÕES EM TI LTDA, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições:').
annex_source_unit(doc_ocs_396_2026,4,annex4_396_2026_primeira,[32],'CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 396/2026, celebrado, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
annex_documentary_assertion(contrato_ocs_396_2026,4,annex4_396_2026_primeira,tecnetworking_servicos_e_solucoes_em_ti_ltda,acknowledges_contact_with_bndes_system_private_information).
contract_clause(contrato_ocs_396_2026,annex4_396_2026_norm_1_1,'Anexo IV – PRIMEIRA','CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 396/2026, celebrado, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
clause_of(annex4_396_2026_norm_1_1,contrato_ocs_396_2026).
annex_provenance(annex4_396_2026_norm_1_1,doc_ocs_396_2026,4,annex4_396_2026_primeira,[32]).
annex_legal_relation(annex4_396_2026_norm_1_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,maintain_confidentiality_of_private_bndes_system_information,none,general).
annex_action_target(annex4_396_2026_norm_1_1,maintain_confidentiality_of_private_bndes_system_information,bndes_system_private_information).
instance_of(lm_annex4_396_2026_norm_1_1,duty_to_act).
instance_of(lm_annex4_396_2026_norm_1_1,hsp_burden_or_lack).
legal_moment_source(lm_annex4_396_2026_norm_1_1,annex4_396_2026_norm_1_1).
legal_moment_bearer(lm_annex4_396_2026_norm_1_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_annex4_396_2026_norm_1_1,maintain_confidentiality_of_private_bndes_system_information).
legal_moment_condition(lm_annex4_396_2026_norm_1_1,none).
legal_moment_part_of_agreement(lm_annex4_396_2026_norm_1_1,contrato_ocs_396_2026).
legal_relation_instance(annex4_396_2026_norm_1_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,maintain_confidentiality_of_private_bndes_system_information).
contract_clause(contrato_ocs_396_2026,annex4_396_2026_norm_1_2,'Anexo IV – PRIMEIRA','CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 396/2026, celebrado, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
clause_of(annex4_396_2026_norm_1_2,contrato_ocs_396_2026).
annex_provenance(annex4_396_2026_norm_1_2,doc_ocs_396_2026,4,annex4_396_2026_primeira,[32]).
annex_legal_relation(annex4_396_2026_norm_1_2,duty_to_omit,tecnetworking_servicos_e_solucoes_em_ti_ltda,disclose_private_information_without_written_authorization,none,general).
annex_action_target(annex4_396_2026_norm_1_2,disclose_private_information_without_written_authorization,bndes_system_private_information).
instance_of(lm_annex4_396_2026_norm_1_2,duty_to_omit).
instance_of(lm_annex4_396_2026_norm_1_2,hsp_burden_or_lack).
legal_moment_source(lm_annex4_396_2026_norm_1_2,annex4_396_2026_norm_1_2).
legal_moment_bearer(lm_annex4_396_2026_norm_1_2,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_annex4_396_2026_norm_1_2,disclose_private_information_without_written_authorization).
legal_moment_condition(lm_annex4_396_2026_norm_1_2,none).
legal_moment_part_of_agreement(lm_annex4_396_2026_norm_1_2,contrato_ocs_396_2026).
legal_relation_instance(annex4_396_2026_norm_1_2,duty_to_omit,tecnetworking_servicos_e_solucoes_em_ti_ltda,disclose_private_information_without_written_authorization).
annex_source_unit(doc_ocs_396_2026,4,annex4_396_2026_segunda,[32,33],'CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 396/2026.').
annex_source_unit(doc_ocs_396_2026,4,annex4_396_2026_terceira,[33],'CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 396/2026, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos.').
contract_clause(contrato_ocs_396_2026,annex4_396_2026_norm_3_1,'Anexo IV – TERCEIRA','CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 396/2026, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos.').
clause_of(annex4_396_2026_norm_3_1,contrato_ocs_396_2026).
annex_provenance(annex4_396_2026_norm_3_1,doc_ocs_396_2026,4,annex4_396_2026_terceira,[33]).
annex_legal_relation(annex4_396_2026_norm_3_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,maintain_confidentiality_of_other_defined_confidential_information,none,general).
annex_action_target(annex4_396_2026_norm_3_1,maintain_confidentiality_of_other_defined_confidential_information,customer_confidential_information).
instance_of(lm_annex4_396_2026_norm_3_1,duty_to_act).
instance_of(lm_annex4_396_2026_norm_3_1,hsp_burden_or_lack).
legal_moment_source(lm_annex4_396_2026_norm_3_1,annex4_396_2026_norm_3_1).
legal_moment_bearer(lm_annex4_396_2026_norm_3_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_annex4_396_2026_norm_3_1,maintain_confidentiality_of_other_defined_confidential_information).
legal_moment_condition(lm_annex4_396_2026_norm_3_1,none).
legal_moment_part_of_agreement(lm_annex4_396_2026_norm_3_1,contrato_ocs_396_2026).
legal_relation_instance(annex4_396_2026_norm_3_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,maintain_confidentiality_of_other_defined_confidential_information).
contract_clause(contrato_ocs_396_2026,annex4_396_2026_norm_3_2,'Anexo IV – TERCEIRA','CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 396/2026, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos.').
clause_of(annex4_396_2026_norm_3_2,contrato_ocs_396_2026).
annex_provenance(annex4_396_2026_norm_3_2,doc_ocs_396_2026,4,annex4_396_2026_terceira,[33]).
annex_legal_relation(annex4_396_2026_norm_3_2,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,maintain_confidentiality_when_in_doubt,until_express_authorization,general).
annex_action_target(annex4_396_2026_norm_3_2,maintain_confidentiality_when_in_doubt,customer_confidential_information).
instance_of(lm_annex4_396_2026_norm_3_2,duty_to_act).
instance_of(lm_annex4_396_2026_norm_3_2,hsp_burden_or_lack).
legal_moment_source(lm_annex4_396_2026_norm_3_2,annex4_396_2026_norm_3_2).
legal_moment_bearer(lm_annex4_396_2026_norm_3_2,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_annex4_396_2026_norm_3_2,maintain_confidentiality_when_in_doubt).
legal_moment_condition(lm_annex4_396_2026_norm_3_2,until_express_authorization).
legal_moment_part_of_agreement(lm_annex4_396_2026_norm_3_2,contrato_ocs_396_2026).
annex_source_unit(doc_ocs_396_2026,4,annex4_396_2026_quarta,[33,34],'CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 396/2026, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial, dado pessoal a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 396/2026, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas.').
contract_clause(contrato_ocs_396_2026,annex4_396_2026_norm_4_1,'Anexo IV – QUARTA','CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 396/2026, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial, dado pessoal a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 396/2026, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas.').
clause_of(annex4_396_2026_norm_4_1,contrato_ocs_396_2026).
annex_provenance(annex4_396_2026_norm_4_1,doc_ocs_396_2026,4,annex4_396_2026_quarta,[33,34]).
annex_legal_relation(annex4_396_2026_norm_4_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,return_customer_material_and_personal_data,at_contract_end,general).
annex_action_target(annex4_396_2026_norm_4_1,return_customer_material_and_personal_data,customer_material_and_personal_data).
instance_of(lm_annex4_396_2026_norm_4_1,duty_to_act).
instance_of(lm_annex4_396_2026_norm_4_1,hsp_burden_or_lack).
legal_moment_source(lm_annex4_396_2026_norm_4_1,annex4_396_2026_norm_4_1).
legal_moment_bearer(lm_annex4_396_2026_norm_4_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_annex4_396_2026_norm_4_1,return_customer_material_and_personal_data).
legal_moment_condition(lm_annex4_396_2026_norm_4_1,at_contract_end).
legal_moment_part_of_agreement(lm_annex4_396_2026_norm_4_1,contrato_ocs_396_2026).
contract_clause(contrato_ocs_396_2026,annex4_396_2026_norm_4_2,'Anexo IV – QUARTA','CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 396/2026, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial, dado pessoal a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 396/2026, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas.').
clause_of(annex4_396_2026_norm_4_2,contrato_ocs_396_2026).
annex_provenance(annex4_396_2026_norm_4_2,doc_ocs_396_2026,4,annex4_396_2026_quarta,[33,34]).
annex_legal_relation(annex4_396_2026_norm_4_2,duty_to_omit,tecnetworking_servicos_e_solucoes_em_ti_ltda,use_confidential_information_or_personal_data_after_end,if_accessed,general).
annex_action_target(annex4_396_2026_norm_4_2,use_confidential_information_or_personal_data_after_end,customer_confidential_information).
instance_of(lm_annex4_396_2026_norm_4_2,duty_to_omit).
instance_of(lm_annex4_396_2026_norm_4_2,hsp_burden_or_lack).
legal_moment_source(lm_annex4_396_2026_norm_4_2,annex4_396_2026_norm_4_2).
legal_moment_bearer(lm_annex4_396_2026_norm_4_2,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_annex4_396_2026_norm_4_2,use_confidential_information_or_personal_data_after_end).
legal_moment_condition(lm_annex4_396_2026_norm_4_2,if_accessed).
legal_moment_part_of_agreement(lm_annex4_396_2026_norm_4_2,contrato_ocs_396_2026).
contract_clause(contrato_ocs_396_2026,annex4_396_2026_norm_4_3,'Anexo IV – QUARTA','CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 396/2026, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial, dado pessoal a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 396/2026, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas.').
clause_of(annex4_396_2026_norm_4_3,contrato_ocs_396_2026).
annex_provenance(annex4_396_2026_norm_4_3,doc_ocs_396_2026,4,annex4_396_2026_quarta,[33,34]).
annex_legal_relation(annex4_396_2026_norm_4_3,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,ensure_staff_compliance_with_confidentiality_term,none,general).
annex_action_target(annex4_396_2026_norm_4_3,ensure_staff_compliance_with_confidentiality_term,provider_staff).
instance_of(lm_annex4_396_2026_norm_4_3,duty_to_act).
instance_of(lm_annex4_396_2026_norm_4_3,hsp_burden_or_lack).
legal_moment_source(lm_annex4_396_2026_norm_4_3,annex4_396_2026_norm_4_3).
legal_moment_bearer(lm_annex4_396_2026_norm_4_3,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_annex4_396_2026_norm_4_3,ensure_staff_compliance_with_confidentiality_term).
legal_moment_condition(lm_annex4_396_2026_norm_4_3,none).
legal_moment_part_of_agreement(lm_annex4_396_2026_norm_4_3,contrato_ocs_396_2026).
legal_relation_instance(annex4_396_2026_norm_4_3,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,ensure_staff_compliance_with_confidentiality_term).
annex_source_unit(doc_ocs_396_2026,4,annex4_396_2026_quinta,[34],'CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço.').
contract_clause(contrato_ocs_396_2026,annex4_396_2026_norm_5_1,'Anexo IV – QUINTA','CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço.').
clause_of(annex4_396_2026_norm_5_1,contrato_ocs_396_2026).
annex_provenance(annex4_396_2026_norm_5_1,doc_ocs_396_2026,4,annex4_396_2026_quinta,[34]).
annex_legal_relation(annex4_396_2026_norm_5_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,notify_confidentiality_rule_violation_immediately,if_violation,general).
annex_action_target(annex4_396_2026_norm_5_1,notify_confidentiality_rule_violation_immediately,customer_confidential_information).
instance_of(lm_annex4_396_2026_norm_5_1,duty_to_act).
instance_of(lm_annex4_396_2026_norm_5_1,hsp_burden_or_lack).
legal_moment_source(lm_annex4_396_2026_norm_5_1,annex4_396_2026_norm_5_1).
legal_moment_bearer(lm_annex4_396_2026_norm_5_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_annex4_396_2026_norm_5_1,notify_confidentiality_rule_violation_immediately).
legal_moment_condition(lm_annex4_396_2026_norm_5_1,if_violation).
legal_moment_part_of_agreement(lm_annex4_396_2026_norm_5_1,contrato_ocs_396_2026).
annex_source_unit(doc_ocs_396_2026,4,annex4_396_2026_sexta,[34,35],'CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais que tiver acesso em razão de seu relacionamento com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais.').
contract_clause(contrato_ocs_396_2026,annex4_396_2026_norm_6_1,'Anexo IV – SEXTA','CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais que tiver acesso em razão de seu relacionamento com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais.').
clause_of(annex4_396_2026_norm_6_1,contrato_ocs_396_2026).
annex_provenance(annex4_396_2026_norm_6_1,doc_ocs_396_2026,4,annex4_396_2026_sexta,[34,35]).
annex_legal_relation(annex4_396_2026_norm_6_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,process_personal_data_only_for_authorized_purposes_and_legal_basis,if_accessed,general).
annex_action_target(annex4_396_2026_norm_6_1,process_personal_data_only_for_authorized_purposes_and_legal_basis,personal_data).
instance_of(lm_annex4_396_2026_norm_6_1,duty_to_act).
instance_of(lm_annex4_396_2026_norm_6_1,hsp_burden_or_lack).
legal_moment_source(lm_annex4_396_2026_norm_6_1,annex4_396_2026_norm_6_1).
legal_moment_bearer(lm_annex4_396_2026_norm_6_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_annex4_396_2026_norm_6_1,process_personal_data_only_for_authorized_purposes_and_legal_basis).
legal_moment_condition(lm_annex4_396_2026_norm_6_1,if_accessed).
legal_moment_part_of_agreement(lm_annex4_396_2026_norm_6_1,contrato_ocs_396_2026).
contract_clause(contrato_ocs_396_2026,annex4_396_2026_norm_6_2,'Anexo IV – SEXTA','CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais que tiver acesso em razão de seu relacionamento com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais.').
clause_of(annex4_396_2026_norm_6_2,contrato_ocs_396_2026).
annex_provenance(annex4_396_2026_norm_6_2,doc_ocs_396_2026,4,annex4_396_2026_sexta,[34,35]).
annex_legal_relation(annex4_396_2026_norm_6_2,duty_to_omit,tecnetworking_servicos_e_solucoes_em_ti_ltda,share_sensitive_personal_data_outside_legal_hypotheses,if_accessed_and_no_legal_basis,general).
annex_action_target(annex4_396_2026_norm_6_2,share_sensitive_personal_data_outside_legal_hypotheses,sensitive_personal_data).
instance_of(lm_annex4_396_2026_norm_6_2,duty_to_omit).
instance_of(lm_annex4_396_2026_norm_6_2,hsp_burden_or_lack).
legal_moment_source(lm_annex4_396_2026_norm_6_2,annex4_396_2026_norm_6_2).
legal_moment_bearer(lm_annex4_396_2026_norm_6_2,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_annex4_396_2026_norm_6_2,share_sensitive_personal_data_outside_legal_hypotheses).
legal_moment_condition(lm_annex4_396_2026_norm_6_2,if_accessed_and_no_legal_basis).
legal_moment_part_of_agreement(lm_annex4_396_2026_norm_6_2,contrato_ocs_396_2026).
contract_clause(contrato_ocs_396_2026,annex4_396_2026_norm_6_3,'Anexo IV – SEXTA','CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais que tiver acesso em razão de seu relacionamento com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais.').
clause_of(annex4_396_2026_norm_6_3,contrato_ocs_396_2026).
annex_provenance(annex4_396_2026_norm_6_3,doc_ocs_396_2026,4,annex4_396_2026_sexta,[34,35]).
annex_legal_relation(annex4_396_2026_norm_6_3,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,notify_personal_data_incident_promptly,if_incident,general).
annex_action_target(annex4_396_2026_norm_6_3,notify_personal_data_incident_promptly,personal_data).
instance_of(lm_annex4_396_2026_norm_6_3,duty_to_act).
instance_of(lm_annex4_396_2026_norm_6_3,hsp_burden_or_lack).
legal_moment_source(lm_annex4_396_2026_norm_6_3,annex4_396_2026_norm_6_3).
legal_moment_bearer(lm_annex4_396_2026_norm_6_3,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_annex4_396_2026_norm_6_3,notify_personal_data_incident_promptly).
legal_moment_condition(lm_annex4_396_2026_norm_6_3,if_incident).
legal_moment_part_of_agreement(lm_annex4_396_2026_norm_6_3,contrato_ocs_396_2026).
annex_source_unit(doc_ocs_396_2026,4,annex4_396_2026_setima,[35],'CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível.').
contract_clause(contrato_ocs_396_2026,annex4_396_2026_norm_7_1,'Anexo IV – SÉTIMA','CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível.').
clause_of(annex4_396_2026_norm_7_1,contrato_ocs_396_2026).
annex_provenance(annex4_396_2026_norm_7_1,doc_ocs_396_2026,4,annex4_396_2026_setima,[35]).
annex_legal_relation(annex4_396_2026_norm_7_1,subjection,tecnetworking_servicos_e_solucoes_em_ti_ltda,be_subject_to_civil_and_criminal_responsibility,if_proven_breach_and_applicable,general).
annex_action_target(annex4_396_2026_norm_7_1,be_subject_to_civil_and_criminal_responsibility,confidentiality_term).
instance_of(lm_annex4_396_2026_norm_7_1,subjection).
instance_of(lm_annex4_396_2026_norm_7_1,hsp_burden_or_lack).
legal_moment_source(lm_annex4_396_2026_norm_7_1,annex4_396_2026_norm_7_1).
legal_moment_bearer(lm_annex4_396_2026_norm_7_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_annex4_396_2026_norm_7_1,be_subject_to_civil_and_criminal_responsibility).
legal_moment_condition(lm_annex4_396_2026_norm_7_1,if_proven_breach_and_applicable).
legal_moment_part_of_agreement(lm_annex4_396_2026_norm_7_1,contrato_ocs_396_2026).
annex_source_unit(doc_ocs_396_2026,4,annex4_396_2026_oitava,[35],'CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras.').
contract_clause(contrato_ocs_396_2026,annex4_396_2026_norm_8_1,'Anexo IV – OITAVA','CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras.').
clause_of(annex4_396_2026_norm_8_1,contrato_ocs_396_2026).
annex_provenance(annex4_396_2026_norm_8_1,doc_ocs_396_2026,4,annex4_396_2026_oitava,[35]).
annex_legal_relation(annex4_396_2026_norm_8_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,maintain_confidentiality_after_end,after_contract_end,general).
annex_action_target(annex4_396_2026_norm_8_1,maintain_confidentiality_after_end,customer_confidential_information).
instance_of(lm_annex4_396_2026_norm_8_1,duty_to_act).
instance_of(lm_annex4_396_2026_norm_8_1,hsp_burden_or_lack).
legal_moment_source(lm_annex4_396_2026_norm_8_1,annex4_396_2026_norm_8_1).
legal_moment_bearer(lm_annex4_396_2026_norm_8_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_annex4_396_2026_norm_8_1,maintain_confidentiality_after_end).
legal_moment_condition(lm_annex4_396_2026_norm_8_1,after_contract_end).
legal_moment_part_of_agreement(lm_annex4_396_2026_norm_8_1,contrato_ocs_396_2026).
annex_source_unit(doc_ocs_396_2026,4,annex4_396_2026_nona,[35],'CLÁUSULA NONA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 396/2026. DE ACORDO, RESPONSÁVEL').
contract_clause(contrato_ocs_396_2026,annex4_396_2026_norm_9_1,'Anexo IV – NONA','CLÁUSULA NONA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 396/2026. DE ACORDO, RESPONSÁVEL').
clause_of(annex4_396_2026_norm_9_1,contrato_ocs_396_2026).
annex_provenance(annex4_396_2026_norm_9_1,doc_ocs_396_2026,4,annex4_396_2026_nona,[35]).
annex_legal_relation(annex4_396_2026_norm_9_1,duty_to_act,tecnetworking_servicos_e_solucoes_em_ti_ltda,present_individual_staff_confidentiality_acceptances,for_each_team_member,general).
annex_action_target(annex4_396_2026_norm_9_1,present_individual_staff_confidentiality_acceptances,provider_staff).
instance_of(lm_annex4_396_2026_norm_9_1,duty_to_act).
instance_of(lm_annex4_396_2026_norm_9_1,hsp_burden_or_lack).
legal_moment_source(lm_annex4_396_2026_norm_9_1,annex4_396_2026_norm_9_1).
legal_moment_bearer(lm_annex4_396_2026_norm_9_1,tecnetworking_servicos_e_solucoes_em_ti_ltda).
legal_moment_action(lm_annex4_396_2026_norm_9_1,present_individual_staff_confidentiality_acceptances).
legal_moment_condition(lm_annex4_396_2026_norm_9_1,for_each_team_member).
legal_moment_part_of_agreement(lm_annex4_396_2026_norm_9_1,contrato_ocs_396_2026).
contract_risk_allocation(contrato_ocs_396_2026,risk_alloc_396_2026_1,execution_time,'Atraso na disponibilização das licenças no tenant Microsoft 365 do BNDES por culpa da Contratada.','Atraso no cronograma de modernização das salas e indisponibilidade do serviço para os usuários.','Exigência de cronograma detalhado; Aplicação de Glosa (0,5% ao dia) e Multas contratuais; Acompanhamento fiscalizatório rigoroso.',tecnetworking_servicos_e_solucoes_em_ti_ltda).
contract_risk_allocation_source(risk_alloc_396_2026_1,doc_ocs_396_2026,31,3).
annex_source_unit(doc_ocs_396_2026,3,annex3_396_2026_row_1,[31],'Atraso na disponibilização das licenças no tenant Microsoft 365 do BNDES por culpa da Contratada. | Atraso no cronograma de modernização das salas e indisponibilidade do serviço para os usuários. | Exigência de cronograma detalhado; Aplicação de Glosa (0,5% ao dia) e Multas contratuais; Acompanhamento fiscalizatório rigoroso. | Contratada').
contract_risk_allocation(contrato_ocs_396_2026,risk_alloc_396_2026_2,execution_time,'Fatos retardadores ou impeditivos da execução próprios do risco ordinário (ex: bloqueios comerciais ou políticos, sobretaxas comerciais).','Atraso na entrega e aumento do custo operacional da contratada.','Planejamento logístico da Contratada; Previsão de prazos realistas no Edital (30 dias).',tecnetworking_servicos_e_solucoes_em_ti_ltda).
contract_risk_allocation_source(risk_alloc_396_2026_2,doc_ocs_396_2026,31,4).
annex_source_unit(doc_ocs_396_2026,3,annex3_396_2026_row_2,[31],'Fatos retardadores ou impeditivos da execução próprios do risco ordinário (ex: bloqueios comerciais ou políticos, sobretaxas comerciais). | Atraso na entrega e aumento do custo operacional da contratada. | Planejamento logístico da Contratada; Previsão de prazos realistas no Edital (30 dias). | Contratada').
contract_risk_allocation(contrato_ocs_396_2026,risk_alloc_396_2026_3,business_activity,'Alteração de enquadramento tributário ou erro na avaliação da hipótese de incidência tributária (especialmente na importação de TI).','Aumento ou diminuição do lucro da Contratada.','Planejamento tributário da empresa; Exigência de regularidade fiscal para pagamentos.',tecnetworking_servicos_e_solucoes_em_ti_ltda).
contract_risk_allocation_source(risk_alloc_396_2026_3,doc_ocs_396_2026,31,5).
annex_source_unit(doc_ocs_396_2026,3,annex3_396_2026_row_3,[31],'Alteração de enquadramento tributário ou erro na avaliação da hipótese de incidência tributária (especialmente na importação de TI). | Aumento ou diminuição do lucro da Contratada. | Planejamento tributário da empresa; Exigência de regularidade fiscal para pagamentos. | Contratada').
contract_risk_allocation(contrato_ocs_396_2026,risk_alloc_396_2026_4,business_activity,'Variação da taxa de câmbio (Dólar) afetando o custo das licenças Microsoft.','Diminuição da margem de lucro da Contratada (pois o preço é fixo em Reais).','Instrumentos financeiros de proteção cambial (hedge) por parte da Contratada;',tecnetworking_servicos_e_solucoes_em_ti_ltda).
contract_risk_allocation_source(risk_alloc_396_2026_4,doc_ocs_396_2026,31,6).
annex_source_unit(doc_ocs_396_2026,3,annex3_396_2026_row_4,[31],'Variação da taxa de câmbio (Dólar) afetando o custo das licenças Microsoft. | Diminuição da margem de lucro da Contratada (pois o preço é fixo em Reais). | Instrumentos financeiros de proteção cambial (hedge) por parte da Contratada; | Contratada').
contract_risk_allocation(contrato_ocs_396_2026,risk_alloc_396_2026_5,business_activity,'Elevação dos custos operacionais (mão de obra técnica, deslocamento, insumos) para a disponibilização das licenças.','Desequilíbrio econômico-financeiro do contrato.','Previsão de repactuação/reajuste para a renovação das licenças.',banco_nacional_de_desenvolvimento_economico_e_social_bndes).
contract_risk_allocation_source(risk_alloc_396_2026_5,doc_ocs_396_2026,31,7).
annex_source_unit(doc_ocs_396_2026,3,annex3_396_2026_row_5,[31],'Elevação dos custos operacionais (mão de obra técnica, deslocamento, insumos) para a disponibilização das licenças. | Desequilíbrio econômico-financeiro do contrato. | Previsão de repactuação/reajuste para a renovação das licenças. | BNDES').
contract_risk_allocation(contrato_ocs_396_2026,risk_alloc_396_2026_6,technical_operational,'Falha na ativação ou mau funcionamento das licenças Microsoft Teams Rooms.','Inoperância das salas de reunião e prejuízo à atividade fim do BNDES.','Penalidades rigorosas por interrupção de serviço.',tecnetworking_servicos_e_solucoes_em_ti_ltda).
contract_risk_allocation_source(risk_alloc_396_2026_6,doc_ocs_396_2026,31,8).
annex_source_unit(doc_ocs_396_2026,3,annex3_396_2026_row_6,[31],'Falha na ativação ou mau funcionamento das licenças Microsoft Teams Rooms. | Inoperância das salas de reunião e prejuízo à atividade fim do BNDES. | Penalidades rigorosas por interrupção de serviço. | Contratada').
contract_risk_allocation(contrato_ocs_396_2026,risk_alloc_396_2026_7,tax_fiscal,'Responsabilização do BNDES por recolhimento indevido ou ausência de recolhimento tributário.','Débito ou crédito tributário ou fiscal.','Retenção de pagamento e compensação com valores devidos; Verificação rigorosa das Notas Fiscais.',tecnetworking_servicos_e_solucoes_em_ti_ltda).
contract_risk_allocation_source(risk_alloc_396_2026_7,doc_ocs_396_2026,31,11).
annex_source_unit(doc_ocs_396_2026,3,annex3_396_2026_row_7,[31],'Responsabilização do BNDES por recolhimento indevido ou ausência de recolhimento tributário. | Débito ou crédito tributário ou fiscal. | Retenção de pagamento e compensação com valores devidos; Verificação rigorosa das Notas Fiscais. | Contratada').
action_type(accept_customer_contract_inspection).
action_label(accept_customer_contract_inspection,'accept customer contract inspection').
action_type(access_confidential_information_without_written_authorization).
action_label(access_confidential_information_without_written_authorization,'access confidential information without written authorization').
action_type(adopt_environmental_sustainability_practices).
action_label(adopt_environmental_sustainability_practices,'adopt environmental sustainability practices').
action_type(adopt_security_measures_for_confidentiality).
action_label(adopt_security_measures_for_confidentiality,'adopt security measures for confidentiality').
action_type(adopt_sustainable_practices).
action_label(adopt_sustainable_practices,'adopt sustainable practices').
action_type(allow_inspection_and_monitoring).
action_label(allow_inspection_and_monitoring,'allow inspection and monitoring').
action_type(analyze_price_adjustment_request).
action_label(analyze_price_adjustment_request,'analyze price adjustment request').
action_type(apply_penalties_according_to_regulation).
action_label(apply_penalties_according_to_regulation,'apply penalties according to regulation').
action_type(apply_penalties_despite_conduct_adjustment_agreement).
action_label(apply_penalties_despite_conduct_adjustment_agreement,'apply penalties despite conduct adjustment agreement').
action_type(appoint_contract_representative).
action_label(appoint_contract_representative,'appoint contract representative').
action_type(assume_controller_responsibility).
action_label(assume_controller_responsibility,'assume controller responsibility').
action_type(assume_liability_for_third_party_data_misuse).
action_label(assume_liability_for_third_party_data_misuse,'assume liability for third party data misuse').
action_type(assume_processor_responsibility).
action_label(assume_processor_responsibility,'assume processor responsibility').
action_type(assume_technical_and_administrative_responsibility).
action_label(assume_technical_and_administrative_responsibility,'assume technical and administrative responsibility').
action_type(attach_additional_requested_payment_documents).
action_label(attach_additional_requested_payment_documents,'attach additional requested payment documents').
action_type(attach_tax_exemption_proof).
action_label(attach_tax_exemption_proof,'attach tax exemption proof').
action_type(attend_followup_meetings).
action_label(attend_followup_meetings,'attend followup meetings').
action_type(be_equated_to_data_controller).
action_label(be_equated_to_data_controller,'be equated to data controller').
action_type(be_liable_for_proven_damage).
action_label(be_liable_for_proven_damage,'be liable for proven damage').
action_type(be_protected_by_total_fine_cap).
action_label(be_protected_by_total_fine_cap,'be protected by total fine cap').
action_type(be_subject_to_civil_and_criminal_responsibility).
action_label(be_subject_to_civil_and_criminal_responsibility,'be subject to civil and criminal responsibility').
action_type(be_subject_to_contractual_penalties).
action_label(be_subject_to_contractual_penalties,'be subject to contractual penalties').
action_type(be_subject_to_fine_up_to_ten_percent).
action_label(be_subject_to_fine_up_to_ten_percent,'be subject to fine up to ten percent').
action_type(be_subject_to_late_delivery_deduction).
action_label(be_subject_to_late_delivery_deduction,'be subject to late delivery deduction').
action_type(be_subject_to_late_delivery_payment_adjustment).
action_label(be_subject_to_late_delivery_payment_adjustment,'be subject to late delivery payment adjustment').
action_type(be_subject_to_refusal_penalties).
action_label(be_subject_to_refusal_penalties,'be subject to refusal penalties').
action_type(be_subject_to_temporary_procurement_suspension).
action_label(be_subject_to_temporary_procurement_suspension,'be subject to temporary procurement suspension').
action_type(be_subject_to_warning).
action_label(be_subject_to_warning,'be subject to warning').
action_type(bear_costs_of_noncompliant_invoice).
action_label(bear_costs_of_noncompliant_invoice,'bear costs of noncompliant invoice').
action_type(bear_execution_costs).
action_label(bear_execution_costs,'bear execution costs').
action_type(bear_legal_and_employment_charges).
action_label(bear_legal_and_employment_charges,'bear legal and employment charges').
action_type(bear_personnel_expenses).
action_label(bear_personnel_expenses,'bear personnel expenses').
action_type(bear_proposal_quantity_errors).
action_label(bear_proposal_quantity_errors,'bear proposal quantity errors').
action_type(change_contract_manager).
action_label(change_contract_manager,'change contract manager').
action_type(claim_termination_indemnity).
action_label(claim_termination_indemnity,'claim termination indemnity').
action_type(combine_fine_with_other_penalties).
action_label(combine_fine_with_other_penalties,'combine fine with other penalties').
action_type(compensate_damage_from_unjustified_refusal).
action_label(compensate_damage_from_unjustified_refusal,'compensate damage from unjustified refusal').
action_type(comply_with_applicable_law).
action_label(comply_with_applicable_law,'comply with applicable law').
action_type(comply_with_customer_instructions).
action_label(comply_with_customer_instructions,'comply with customer instructions').
action_type(comply_with_information_security_policy).
action_label(comply_with_information_security_policy,'comply with information security policy').
action_type(comply_with_related_party_ethics_integrity_policies).
action_label(comply_with_related_party_ethics_integrity_policies,'comply with related party ethics integrity policies').
action_type(confirm_license_quantity_and_validity).
action_label(confirm_license_quantity_and_validity,'confirm license quantity and validity').
action_type(continue_price_review_after_extension).
action_label(continue_price_review_after_extension,'continue price review after extension').
action_type(convene_price_reduction_negotiation).
action_label(convene_price_reduction_negotiation,'convene price reduction negotiation').
action_type(copy_reproduce_retain_customer_information).
action_label(copy_reproduce_retain_customer_information,'copy reproduce retain customer information').
action_type(correct_or_prove_disputed_invoice).
action_label(correct_or_prove_disputed_invoice,'correct or prove disputed invoice').
action_type(deduct_duplicate_or_excess_payments).
action_label(deduct_duplicate_or_excess_payments,'deduct duplicate or excess payments').
action_type(deduct_penalties_compensation_and_adjustments).
action_label(deduct_penalties_compensation_and_adjustments,'deduct penalties compensation and adjustments').
action_type(deduct_penalties_compensation_and_legal_obligations).
action_label(deduct_penalties_compensation_and_legal_obligations,'deduct penalties compensation and legal obligations').
action_type(define_own_processing_legal_bases).
action_label(define_own_processing_legal_bases,'define own processing legal bases').
action_type(delete_professional_mailboxes).
action_label(delete_professional_mailboxes,'delete professional mailboxes').
action_type(demand_indemnity_for_unused_volume).
action_label(demand_indemnity_for_unused_volume,'demand indemnity for unused volume').
action_type(designate_acceptance_committee).
action_label(designate_acceptance_committee,'designate acceptance committee').
action_type(designate_contract_representative).
action_label(designate_contract_representative,'designate contract representative').
action_type(designate_inspector).
action_label(designate_inspector,'designate inspector').
action_type(disclose_private_information_without_written_authorization).
action_label(disclose_private_information_without_written_authorization,'disclose private information without written authorization').
action_type(ensure_license_validity_for_twelve_months).
action_label(ensure_license_validity_for_twelve_months,'ensure license validity for twelve months').
action_type(ensure_no_intellectual_property_infringement).
action_label(ensure_no_intellectual_property_infringement,'ensure no intellectual property infringement').
action_type(ensure_staff_awareness_of_confidentiality).
action_label(ensure_staff_awareness_of_confidentiality,'ensure staff awareness of confidentiality').
action_type(ensure_staff_compliance_with_confidentiality_term).
action_label(ensure_staff_compliance_with_confidentiality_term,'ensure staff compliance with confidentiality term').
action_type(ensure_staff_complies_with_facility_security_identification_and_access_rules).
action_label(ensure_staff_complies_with_facility_security_identification_and_access_rules,'ensure staff complies with facility security identification and access rules').
action_type(execute_services_according_to_annexes).
action_label(execute_services_according_to_annexes,'execute services according to annexes').
action_type(exercise_right_to_defense_and_adversarial_proceeding).
action_label(exercise_right_to_defense_and_adversarial_proceeding,'exercise right to defense and adversarial proceeding').
action_type(exercise_rights_despite_prior_tolerance).
action_label(exercise_rights_despite_prior_tolerance,'exercise rights despite prior tolerance').
action_type(extend_contract_twelve_months).
action_label(extend_contract_twelve_months,'extend contract twelve months').
action_type(formalize_addendum_for_provider_allocated_risk).
action_label(formalize_addendum_for_provider_allocated_risk,'formalize addendum for provider allocated risk').
action_type(formalize_changes_by_addendum).
action_label(formalize_changes_by_addendum,'formalize changes by addendum').
action_type(formalize_extension_by_epistolary_addendum).
action_label(formalize_extension_by_epistolary_addendum,'formalize extension by epistolary addendum').
action_type(formalize_necessary_amendment).
action_label(formalize_necessary_amendment,'formalize necessary amendment').
action_type(identify_staff_and_report_service_hours).
action_label(identify_staff_and_report_service_hours,'identify staff and report service hours').
action_type(inform_customer_of_potential_conflict_and_mitigation).
action_label(inform_customer_of_potential_conflict_and_mitigation,'inform customer of potential conflict and mitigation').
action_type(initiate_extraordinary_price_review).
action_label(initiate_extraordinary_price_review,'initiate extraordinary price review').
action_type(inspect_and_monitor_contract_execution).
action_label(inspect_and_monitor_contract_execution,'inspect and monitor contract execution').
action_type(issue_invoice_before_service_delivery).
action_label(issue_invoice_before_service_delivery,'issue invoice before service delivery').
action_type(limit_information_access_to_involved_staff).
action_label(limit_information_access_to_involved_staff,'limit information access to involved staff').
action_type(lose_retroactive_adjustment_or_waive_review).
action_label(lose_retroactive_adjustment_or_waive_review,'lose retroactive adjustment or waive review').
action_type(maintain_confidentiality_after_end).
action_label(maintain_confidentiality_after_end,'maintain confidentiality after end').
action_type(maintain_confidentiality_of_nonpublic_information_obtained).
action_label(maintain_confidentiality_of_nonpublic_information_obtained,'maintain confidentiality of nonpublic information obtained').
action_type(maintain_confidentiality_of_other_defined_confidential_information).
action_label(maintain_confidentiality_of_other_defined_confidential_information,'maintain confidentiality of other defined confidential information').
action_type(maintain_confidentiality_of_private_bndes_system_information).
action_label(maintain_confidentiality_of_private_bndes_system_information,'maintain confidentiality of private bndes system information').
action_type(maintain_confidentiality_when_in_doubt).
action_label(maintain_confidentiality_when_in_doubt,'maintain confidentiality when in doubt').
action_type(maintain_qualification_conditions).
action_label(maintain_qualification_conditions,'maintain qualification conditions').
action_type(maintain_qualification_requirements).
action_label(maintain_qualification_requirements,'maintain qualification requirements').
action_type(make_licenses_available).
action_label(make_licenses_available,'make licenses available').
action_type(make_licenses_available_in_customer_tenant).
action_label(make_licenses_available_in_customer_tenant,'make licenses available in customer tenant').
action_type(meet_customer_representative_demands).
action_label(meet_customer_representative_demands,'meet customer representative demands').
action_type(modify_essential_object_or_conditions).
action_label(modify_essential_object_or_conditions,'modify essential object or conditions').
action_type(negotiate_price_after_review).
action_label(negotiate_price_after_review,'negotiate price after review').
action_type(notify_confidentiality_rule_violation_immediately).
action_label(notify_confidentiality_rule_violation_immediately,'notify confidentiality rule violation immediately').
action_type(notify_customer_of_anticorruption_investigation).
action_label(notify_customer_of_anticorruption_investigation,'notify customer of anticorruption investigation').
action_type(notify_defaulting_party_and_set_reasonable_deadline).
action_label(notify_defaulting_party_and_set_reasonable_deadline,'notify defaulting party and set reasonable deadline').
action_type(notify_disqualification_or_sanction).
action_label(notify_disqualification_or_sanction,'notify disqualification or sanction').
action_type(notify_extension_interest).
action_label(notify_extension_interest,'notify extension interest').
action_type(notify_other_party_and_allow_defense_before_termination).
action_label(notify_other_party_and_allow_defense_before_termination,'notify other party and allow defense before termination').
action_type(notify_personal_data_incident_promptly).
action_label(notify_personal_data_incident_promptly,'notify personal data incident promptly').
action_type(notify_unauthorized_disclosure_and_remediate).
action_label(notify_unauthorized_disclosure_and_remediate,'notify unauthorized disclosure and remediate').
action_type(observe_anticorruption_law).
action_label(observe_anticorruption_law,'observe anticorruption law').
action_type(observe_signed_representative_confidentiality_term).
action_label(observe_signed_representative_confidentiality_term,'observe signed representative confidentiality term').
action_type(obtain_consent_and_inform_data_subjects).
action_label(obtain_consent_and_inform_data_subjects,'obtain consent and inform data subjects').
action_type(offer_or_accept_improper_advantage).
action_label(offer_or_accept_improper_advantage,'offer or accept improper advantage').
action_type(omit_contractual_guarantee).
action_label(omit_contractual_guarantee,'omit contractual guarantee').
action_type(pay_before_license_availability).
action_label(pay_before_license_availability,'pay before license availability').
action_type(pay_contracted_amounts).
action_label(pay_contracted_amounts,'pay contracted amounts').
action_type(pay_contracted_price).
action_label(pay_contracted_price,'pay contracted price').
action_type(pay_default_interest).
action_label(pay_default_interest,'pay default interest').
action_type(pay_invoice).
action_label(pay_invoice,'pay invoice').
action_type(pay_monthly_license_subscription).
action_label(pay_monthly_license_subscription,'pay monthly license subscription').
action_type(pay_taxes_and_charges).
action_label(pay_taxes_and_charges,'pay taxes and charges').
action_type(present_individual_staff_confidentiality_acceptances).
action_label(present_individual_staff_confidentiality_acceptances,'present individual staff confidentiality acceptances').
action_type(present_staff_confidentiality_terms).
action_label(present_staff_confidentiality_terms,'present staff confidentiality terms').
action_type(preserve_economic_financial_balance_on_amendment).
action_label(preserve_economic_financial_balance_on_amendment,'preserve economic financial balance on amendment').
action_type(prevent_allocation_of_customer_employee_relatives).
action_label(prevent_allocation_of_customer_employee_relatives,'prevent allocation of customer employee relatives').
action_type(prevent_corruption_by_representatives_and_related_parties).
action_label(prevent_corruption_by_representatives_and_related_parties,'prevent corruption by representatives and related parties').
action_type(prevent_customer_employee_participation_or_favoritism).
action_label(prevent_customer_employee_participation_or_favoritism,'prevent customer employee participation or favoritism').
action_type(process_personal_data_only_for_authorized_purposes_and_legal_basis).
action_label(process_personal_data_only_for_authorized_purposes_and_legal_basis,'process personal data only for authorized purposes and legal basis').
action_type(prove_qualification_conditions).
action_label(prove_qualification_conditions,'prove qualification conditions').
action_type(prove_qualification_requirements).
action_label(prove_qualification_requirements,'prove qualification requirements').
action_type(provide_access_to_ethics_integrity_and_security_policies).
action_label(provide_access_to_ethics_integrity_and_security_policies,'provide access to ethics integrity and security policies').
action_type(provide_declaration_of_qualification).
action_label(provide_declaration_of_qualification,'provide declaration of qualification').
action_type(provide_information_needed_for_services).
action_label(provide_information_needed_for_services,'provide information needed for services').
action_type(provide_price_negotiation_information).
action_label(provide_price_negotiation_information,'provide price negotiation information').
action_type(provide_requested_clarifications).
action_label(provide_requested_clarifications,'provide requested clarifications').
action_type(provide_teams_rooms_pro_license_subscriptions).
action_label(provide_teams_rooms_pro_license_subscriptions,'provide teams rooms pro license subscriptions').
action_type(receive_adjusted_amounts_until_termination).
action_label(receive_adjusted_amounts_until_termination,'receive adjusted amounts until termination').
action_type(receive_contracted_object).
action_label(receive_contracted_object,'receive contracted object').
action_type(reduce_price_proportionally).
action_label(reduce_price_proportionally,'reduce price proportionally').
action_type(reject_late_invoice_or_recover_tax_penalty).
action_label(reject_late_invoice_or_recover_tax_penalty,'reject late invoice or recover tax penalty').
action_type(remove_disqualified_workers_and_notify_customer).
action_label(remove_disqualified_workers_and_notify_customer,'remove disqualified workers and notify customer').
action_type(repair_damages).
action_label(repair_damages,'repair damages').
action_type(repair_or_replace_defective_object).
action_label(repair_or_replace_defective_object,'repair or replace defective object').
action_type(report_contract_irregularities).
action_label(report_contract_irregularities,'report contract irregularities').
action_type(request_proof_of_tax_regularization).
action_label(request_proof_of_tax_regularization,'request proof of tax regularization').
action_type(request_reconsideration_or_appeal).
action_label(request_reconsideration_or_appeal,'request reconsideration or appeal').
action_type(respect_price_adjustment_rules).
action_label(respect_price_adjustment_rules,'respect price adjustment rules').
action_type(respond_to_extension_notice).
action_label(respond_to_extension_notice,'respond to extension notice').
action_type(return_customer_material).
action_label(return_customer_material,'return customer material').
action_type(return_customer_material_and_personal_data).
action_label(return_customer_material_and_personal_data,'return customer material and personal data').
action_type(return_customer_resources).
action_label(return_customer_resources,'return customer resources').
action_type(return_incorrect_invoice).
action_label(return_incorrect_invoice,'return incorrect invoice').
action_type(return_invoice_or_request_correction).
action_label(return_invoice_or_request_correction,'return invoice or request correction').
action_type(reverse_engineer_customer_or_third_party_software).
action_label(reverse_engineer_customer_or_third_party_software,'reverse engineer customer or third party software').
action_type(revoke_professional_access_profiles).
action_label(revoke_professional_access_profiles,'revoke professional access profiles').
action_type(share_sensitive_personal_data_outside_legal_hypotheses).
action_label(share_sensitive_personal_data_outside_legal_hypotheses,'share sensitive personal data outside legal hypotheses').
action_type(subcontract_contract_object).
action_label(subcontract_contract_object,'subcontract contract object').
action_type(submit_invoice_ten_working_days_before_due_date).
action_label(submit_invoice_ten_working_days_before_due_date,'submit invoice ten working days before due date').
action_type(supply_social_environmental_climate_risk_information).
action_label(supply_social_environmental_climate_risk_information,'supply social environmental climate risk information').
action_type(supply_tax_benefit_proof).
action_label(supply_tax_benefit_proof,'supply tax benefit proof').
action_type(support_service_transition).
action_label(support_service_transition,'support service transition').
action_type(suspend_execution_pending_reparation_or_rehabilitation).
action_label(suspend_execution_pending_reparation_or_rehabilitation,'suspend execution pending reparation or rehabilitation').
action_type(terminate_after_failed_price_negotiation).
action_label(terminate_after_failed_price_negotiation,'terminate after failed price negotiation').
action_type(terminate_by_mutual_agreement).
action_label(terminate_by_mutual_agreement,'terminate by mutual agreement').
action_type(terminate_despite_penalty).
action_label(terminate_despite_penalty,'terminate despite penalty').
action_type(use_confidential_information_after_contract_end).
action_label(use_confidential_information_after_contract_end,'use confidential information after contract end').
action_type(use_confidential_information_or_personal_data_after_end).
action_label(use_confidential_information_or_personal_data_after_end,'use confidential information or personal data after end').
% Fim do modelo. Nenhuma regra de avaliacao foi incorporada.
