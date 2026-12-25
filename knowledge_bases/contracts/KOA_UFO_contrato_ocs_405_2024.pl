% KOA | FKM OCS 405/2024 | 2026-12-14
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


instance_of(contrato_ocs_405_2024,legal_service_agreement).
instance_of(amm_tecnologia_e_servicos_de_informatica_sa,agent).
instance_of(banco_nacional_de_desenvolvimento_economico_e_social_bndes,agent).
contract(contrato_ocs_405_2024).
plays_role(amm_tecnologia_e_servicos_de_informatica_sa,hired_service_provider_role,contrato_ocs_405_2024).
plays_role(banco_nacional_de_desenvolvimento_economico_e_social_bndes,service_customer_role,contrato_ocs_405_2024).
contract_metadata(contrato_ocs_405_2024,numero_ocs,'405/2024').
contract_metadata_source(contrato_ocs_405_2024,numero_ocs,doc_ocs_405_2024,1).
contract_metadata(contrato_ocs_405_2024,numero_sap,'4400006191').
contract_metadata_source(contrato_ocs_405_2024,numero_sap,doc_ocs_405_2024,1).
contract_metadata(contrato_ocs_405_2024,tipo_contrato,'CONTRATO DE PRESTAÇÃO DE SERVIÇOS').
contract_metadata_source(contrato_ocs_405_2024,tipo_contrato,doc_ocs_405_2024,1).
contract_metadata(contrato_ocs_405_2024,contratante,'BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
contract_metadata_source(contrato_ocs_405_2024,contratante,doc_ocs_405_2024,1).
contract_metadata(contrato_ocs_405_2024,contratado,'AMM TECNOLOGIA E SERVIÇOS DE INFORMÁTICA S/A').
contract_metadata_source(contrato_ocs_405_2024,contratado,doc_ocs_405_2024,1).
contract_metadata(contrato_ocs_405_2024,valor_maximo_centavos_brl,691397436).
contract_metadata_source(contrato_ocs_405_2024,valor_maximo_centavos_brl,doc_ocs_405_2024,3).
contract_metadata(contrato_ocs_405_2024,vigencia_meses,37).
contract_metadata_source(contrato_ocs_405_2024,vigencia_meses,doc_ocs_405_2024,2).
onboarding_source(doc_ocs_405_2024,'Contrato_OCS_405_2024.pdf','5bf491d54e572b54eb1c1cecb55444d081d168ff050fb2afd8e01da5447768d8',51).
onboarding_ontology('UFO_Service_Contract_Ontology.pl','9c026a2b08221b0f7a5a6e9cab4d438016c91639de58498e6395eab2b2ccff61').
fkm_document_for_contract(doc_ocs_405_2024,contrato_ocs_405_2024).
source_page(doc_ocs_405_2024,1,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CONTRATO OCS Nº 405/2024 CONTRATO SAP Nº 4400006191 CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E AMM TECNOLOGIA E SERVIÇOS DE INFORMÁTICA S/A, NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e AMM TECNOLOGIA E SERVIÇOS DE INFORMÁTICA S/A, com sede na Avenida Alameda Grajau, 129 – 12 º andar, salas 1209 a 1212 - Edifício Murano - Sítio Alphaville, Centro Industrial e Empresarial - CEP 06.454-050 - Barueri - São Paulo, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 07.192.480/0002-60, doravante denominada simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 027/2024 - BNDES, autorizado em 11/10/2024, por intermédio da IP ATI/DESET nº 015/2024, de 08/10/2024, conforme previsão orçamentária sob rubrica n° 3101700020, centro de custo nº BN00004000 – CCTI1, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes: 1').
source_page(doc_ocs_405_2024,2,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto a aquisição de subscrições da plataforma de virtualização VMware, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 027/2024 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA SEGUNDA – VIGÊNCIA O presente Contrato terá duração de até 37 (trinta e sete) meses, considerando o prazo inicial de até 1 (um) mês para a entrega e validação das subscrições iniciais, a contar da assinatura do contrato e o prazo efetivo de 36 (trinta e seis) meses das subscrições a serem adquiridas a contar da data de ativação das subscrições entregues inicialmente. CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato. Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis. CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO O BNDES efetuará o recebimento do objeto, através da Comissão de Recebimento, mencionada na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato. 2').
source_page(doc_ocs_405_2024,3,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA SEXTA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 6.913.974,36 (Seis milhões, novecentos e treze mil, novecentos e setenta e quatro reais e trinta e seis centavos), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento. Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato. Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis. Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO. Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato. CLÁUSULA SÉTIMA – PAGAMENTO O BNDES efetuará o pagamento referente ao objeto deste Contrato, antecipadamente de forma anual, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido emitido o Termo de Recebimento Definitivo, conforme o disposto no Anexo I (Termo de Referência) deste Instrumento. 3').
source_page(doc_ocs_405_2024,4,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem. Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso. Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento. Parágrafo Quarto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento. Parágrafo Quinto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações: I. número da Ordem de Compra/Serviço – OCS; II. número SAP do Contrato; III. número do pedido SAP, a ser informado pelo Gestor do Contrato; IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato; 4').
source_page(doc_ocs_405_2024,5,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 V. descrição detalhada do objeto executado e dos respectivos valores; VI. período de referência da execução do objeto; VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso; VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal; IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores; X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES; XI. CNPJ do tomador do serviço: 33.657.248/0001-89; XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso; XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF; XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF. Parágrafo Sexto Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios. Parágrafo Sétimo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na 5').
source_page(doc_ocs_405_2024,6,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável. Parágrafo Oitavo O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento. Parágrafo Nono Ao documento fiscal ou equivalente legal deverão ser anexados: I. certidões de regularidade fiscal exigidas na fase de habilitação; II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso; III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado. Parágrafo Décimo Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES. Parágrafo Décimo Primeiro Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO. Parágrafo Décimo Segundo Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação. 6').
source_page(doc_ocs_405_2024,7,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Décimo Terceiro No caso de inadimplemento total ou parcial do presente Contrato, o BNDES enviará e- mail ao CONTRATADO, solicitando, conforme o caso, a devolução total ou proporcional dos valores antecipados, que deverá ocorrer no prazo de até 10 (dez) dias corridos, contados da data da solicitação, sob pena de pagamento de multa de 1% (um por cento) sobre os valores antecipados, por dia de atraso, até o limite de 30 % (trinta por cento). Parágrafo Décimo Quarto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade. CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços. Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 07/11/2024, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação – ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento. Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte: 7').
source_page(doc_ocs_405_2024,8,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador; II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado. Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES. Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que: I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços; II. caso a divulgação do índice de reajuste ocorra após o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar da data de divulgação do índice, para solicitar o reajuste de preços; III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão. 8').
source_page(doc_ocs_405_2024,9,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA NONA – MATRIZ DE RISCOS O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato. Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato. Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO. CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 691.397,44 (seiscentos e noventa e um mil, trezentos e noventa e sete reais e quarenta e quatro centavos), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais. I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação; II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da 9').
source_page(doc_ocs_405_2024,10,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes. III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes. Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES. Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES. Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou 10').
source_page(doc_ocs_405_2024,11,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES. Parágrafo Quinto A garantia contratual deverá cobrir: I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento; II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral; III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes; IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato; V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO; VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva. Parágrafo Sexto Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual. Parágrafo Sétimo Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber. CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO: 11').
source_page(doc_ocs_405_2024,12,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES; II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação; III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução; IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato; V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade; VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável; VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006; VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato; IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato; X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento; XI. fornecer informações para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climático, relacionados ao objeto do contrato; XII. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; 12').
source_page(doc_ocs_405_2024,13,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal; XIII. Informar, em até 10 (dez) dias úteis após a convocação do BNDES, o número de telefone com tarifação reversa (tipo 0800) para abertura de chamados referentes ao suporte técnico e atualização; XIV. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, sendo vedada a divulgação das informações obtidas a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados; XV. Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade – Modelo A (Representante), cuja minuta é apresentada no Edital, assinado por seus representantes legais; XVI. Apresentar, antes do início da prestação dos serviços e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade – Modelo B (Profissionais), cuja minuta é apresentada no Edital, assinado pelos profissionais; XVII. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior desta Cláusula. CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental. Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a: I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo; 13').
source_page(doc_ocs_405_2024,14,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato; III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau; IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes; V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição; VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato. Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção. Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé. 14').
source_page(doc_ocs_405_2024,15,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato. Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307). CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços: I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações; II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito; III. sempre que tiver acesso às informações mencionadas no inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação; IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob 15').
source_page(doc_ocs_405_2024,16,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato; V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato. CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que: I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular; II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO; V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros 16').
source_page(doc_ocs_405_2024,17,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação; VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados; IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais; X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais; XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas; XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais; XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO 17').
source_page(doc_ocs_405_2024,18,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada; XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal. Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados. Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato. Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato. Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, 18').
source_page(doc_ocs_405_2024,19,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal. Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação). Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima. CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES: I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato; II. designar, como Gestor do Contrato, Eduardo Carneiro da Cunha, que atualmente exerce a função de Coordenador de Serviços da ATI/DESET/GINF, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas; III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, Carlos Frederico Liberato Lopes, Danilo Michalczuk Taveira, Gedir Fabiano de Moraes Gonçalves; IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO; V. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato; 19').
source_page(doc_ocs_405_2024,20,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 VI. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES; VII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e VIII. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato. CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente. Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso. Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação. 20').
source_page(doc_ocs_405_2024,21,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo. Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos: I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e II. manutenção de todas as condições contratuais e requisitos de habilitação originais. Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes. Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato. CLÁUSULA DÉCIMA OITAVA – PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades: I. advertência; II. multa, de acordo com o Anexo I (Termo de Referência); e III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. 21').
source_page(doc_ocs_405_2024,22,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato. Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades. Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos. Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013. Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência). Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que: I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos; 22').
source_page(doc_ocs_405_2024,23,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação; III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados. CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que: I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato). Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar. Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente. Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar. CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda: 23').
source_page(doc_ocs_405_2024,24,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão; II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos; III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais; IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo; V. quando for decretada a falência do CONTRATADO; VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação; VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação; VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal; IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES; X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual; XI. em razão da dissolução do CONTRATADO; XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato. Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias. Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial. 24').
source_page(doc_ocs_405_2024,25,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto. Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo. CLÁUSULA VIGÉSIMA SEGUNDA – FORO É competente o foro da cidade do Rio de janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento. As folhas deste contrato foram conferidas por Márcio Oliveira da Rocha, advogado do BNDES, por autorização do representante legal que o assina. _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES _____________________________________________________________________ AMM TECNOLOGIA E SERVIÇOS DE INFORMÁTICA S/A Testemunhas: __________________________________ _________________________________ 25').
source_page(doc_ocs_405_2024,26,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO I – ESPECIFICAÇÕES TÉCNICAS 1. OBJETO 1.1. Contratação de subscrições da plataforma de virtualização VMware por 36 (trinta e seis) meses, nas quantidades e especificações descritas na tabela a seguir: Tipo de Subscrição Unidade Quantidade VMware vSphere Foundation Núcleo 2.464 (VVF) (Core) VMware Live Recovery Add-On VM 500 protegida 2. DESCRIÇÃO DO OBJETO 2.1. A subscrição VMware vSphere Foundation deve permitir no mínimo a utilização das funcionalidades a seguir: 2.1.1. Cada subscrição deve permitir, no mínimo, o correto licenciamento de um core do servidor físico independente da quantidade de memória RAM, número de placas de rede e espaço de armazenamento; 2.1.2. Permitir a utilização do software Aria Operations Standard em sua última versão com, no mínimo, as funcionalidades descritas a seguir: 2.1.2.1. Monitoração e análise de desempenho de máquinas virtuais; 2.1.2.2. Relatórios de máquinas virtuais com excesso e desperdício de recursos; 2.1.3. Permitir a utilização do software Aria Operations for Logs em sua última versão com no mínimo as funcionalidades descritas a seguir: 2.1.3.1. Suportar a coleta de logs do ambiente VMware e sistema operacional de máquinas com os sistemas operacionais Windows e Linux; 2.1.3.2. Encaminhamento de logs para outras ferramentas; 2.1.3.3. Criação de alertas com base em regras. 2.1.4. Permitir a utilização do software vCenter Standard em sua última versão com, no mínimo, as funcionalidades descritas a seguir: 2.1.4.1. Lifecycle Manager: Controle e automatização de correções (patches) e atualizações de hospedeiros (hosts) e serviços do sistema de virtualização; 2.1.4.2. vCenter Server Profiles: Permitir a definição de configurações que possam ser aplicadas em múltiplos vCenters; 26').
source_page(doc_ocs_405_2024,27,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 2.1.4.3. Content Library: Gerenciamento centralizado de templates de máquinas virtuais e imagens ISO; 2.1.5. Permitir a utilização do software vSphere Enterprise Plus em sua última versão com, no mínimo, as funcionalidades descritas a seguir: 2.1.5.1. Distributed Switch: Chaveador (switch) virtual distribuído com configuração, administração e monitoração centralizada de todos os clusters e máquinas físicas; 2.1.5.2. Virtual TPM: Permitir o uso de dispositivos TPM 2.0 virtuais pelas máquinas virtuais; 2.1.5.3. Virtual Machine Encryption: Permitir criptografia dos dados de máquinas virtuais; 2.1.5.4. High Availability: Clusters de alta disponibilidade, para falhas de hardware e software, e movimentação e reinício das máquinas virtuais para outro nó disponível, de forma automatizada; 2.1.5.5. Fault Tolerance: Clusters de alta disponibilidade com replicação contínua das máquinas virtuais de até 8 vCPUs entre máquinas físicas, de forma a não ocorrer disrupção em caso de falhas de hardware e software, de forma automatizada; 2.1.5.6. vMotion e Storage vMotion: Movimentação online e sem disrupção de máquinas virtuais entre máquinas físicas e áreas de armazenamento de dados; 2.1.5.7. Storage APIs for Multipathing: Utilização de uma mesma área de armazenamento de dados através de vários caminhos, de forma a garantir redundância e alta disponibilidade, sem disrupção em caso de falha de um ou mais caminhos; 2.1.5.8. Distributed Resources Scheduler (DRS) e Distributed Power Management (DPM): Movimentação online, automática e sem disrupção de máquinas virtuais entre máquinas físicas, de forma a permitir a distribuição de processamento e redução no uso de energia elétrica; 2.1.5.9. Storage DRS: Movimentação online, automática e sem disrupção de máquinas virtuais entre áreas de armazenamento de dados, de forma a permitir a distribuição com base em capacidade utilizada e operações leitura e escrita; 2.1.5.10. Single Root I/O Virtualization (SR-IOV): Permitir que um adaptador PCI Express seja apresentado a múltiplas máquinas virtuais como dispositivos lógicos diferentes; 2.1.5.11. Storage I/O Control, Network I/O Control e controle de recursos: Priorização, alocação e controle no uso de recursos como CPU, memória, área de armazenamento de dados e tráfego de rede, por máquina virtual, de forma a permitir 27').
source_page(doc_ocs_405_2024,28,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 controles que impeçam a indisponibilidade de recursos devido a uso excessivo por uma ou mais máquinas virtuais; 2.2. A subscrição VMware Live Recovery Add-on deve permitir, no mínimo, a utilização das funcionalidades a seguir: 2.2.1. Permitir a criação de ilimitados planos de recuperação de máquinas virtuais; 2.2.2. Permitir a execução dos planos de recuperação em modo de teste, sem interromper o funcionamento das máquinas virtuais no site original; 2.2.3. Suportar a replicação de máquinas virtuais através de rede Ethernet e replicação do subsistema de dados (Storage); e 2.2.4. A limitação do número de máquinas virtuais protegidas deve ser apenas por conta do número de subscrições adquiridas. 2.3. As subscrições devem ser elegíveis para o uso em Nuvem. 2.4. As subscrições adquiridas devem permitir a utilização de todas as funcionalidades da solução durante toda a validade do contrato. 2.5. Caso as condições de subscrição do produto sejam alteradas, as funcionalidades e os quantitativos definidos na tabela do subitem 1.1 não deverão ser prejudicados, devendo a CONTRATADA comunicar ao BNDES e proceder com a atualização das subscrições, preservando os direitos decorrentes da relação contratual firmada; 2.6. Serviço de Suporte Técnico e Atualização 2.6.1. A subscrição da plataforma de virtualização VMware deve incluir serviço de suporte técnico oficial do fabricante Broadcom e o serviço de atualização da plataforma de virtualização, bem como acesso às bases de conhecimento do produto. 2.6.2. A CONTRATADA deve disponibilizar ao BNDES acesso ao site oficial do fabricante Broadcom para download das versões dos softwares inclusos nas subscrições, pacotes, atualizações e documentação, bem como o registro de atendimentos, gerenciamento das subscrições contratadas e acesso a base de conhecimento. 2.6.3. O serviço de suporte técnico para abertura e acompanhamento dos chamados técnicos deve ser prestado em regime de 24 horas por 7 dias (24x7), inclusive em feriados e finais de semana. 2.6.4. O serviço de suporte técnico compreende, no mínimo, o suporte técnico do fabricante, prestado de modo remoto por telefone através de um número de tarifação reversa (tipo 0800) disponibilizado pela CONTRATADA e através da Internet para tratar incidentes e investigações de problemas relacionados aos respectivos softwares. 2.6.5. O serviço de suporte envolverá, ainda, a prestação das seguintes atividades necessárias para garantir a operação contínua do software: 2.6.5.1. Resolução de incidentes e problemas; 28').
source_page(doc_ocs_405_2024,29,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 2.6.5.2. Resolução de problemas de desempenho; 2.6.5.3. Resolução de problemas que limitem ou impeçam o desenvolvimento e/ou execução das aplicações do BNDES que façam uso efetivo das funcionalidades da plataforma de virtualização. 2.6.5.4. Esclarecimentos relativos à utilização e configuração de funcionalidades; 2.6.5.5. Esclarecimentos relativos à subscrição do software e conformidade do ambiente do BNDES em relação às regras definidas pelo fabricante; 2.6.5.6. Comunicado sobre a descoberta de erros (bugs) no software, seus possíveis impactos e respectivas correções (patches); 2.6.6. O atendimento deverá ser prestado em idioma português do Brasil ou Inglês. 2.6.7. Não será permitido acesso remoto a partir de redes externas ao BNDES para a execução do serviço de suporte técnico. Entretanto, em situações excepcionais onde haja o interesse e a autorização do BNDES, poderá ser utilizado este recurso, estando este condicionado ao uso de ferramentas homologadas pelo BNDES e de controles por este estabelecidos. 2.6.8. O BNDES pode efetuar um número ilimitado de chamados de suporte durante a vigência do contrato para suprir suas necessidades de utilização do software. 2.6.9. O serviço de atualização compreende, no mínimo, a disponibilização dos conjuntos de correções de software, aprimoramentos funcionais (patches e fixes), novas versões e releases dos softwares, bem como a respectiva documentação. 3. VIGÊNCIA E PRAZOS E CONDIÇÕES DE ENTREGA 3.1. A CONTRADADA deverá entregar as subscrições especificadas no subitem 1.1 em até 20 (vinte) dias a partir da data de assinatura do contrato. 3.2. Todas as subscrições de serviços de atualização e suporte e componentes do objeto deverão ser fornecidas com a documentação comprobatória do direito de utilização em nome do BNDES. 3.3. A CONTRATADA deverá comprovar a autenticidade das subscrições por meio de Nota Fiscal ou Guia de Importação, ficando a critério do BNDES a comprovação junto ao fabricante. 3.4. A Comissão de Recebimento terá o prazo de até 10 (dez) dias corridos após a ativação das subscrições, para verificação da adequação da solução aos critérios definidos nestas Especificações Técnicas, podendo solicitar ao Contratado as correções que se fizerem necessárias. 29').
source_page(doc_ocs_405_2024,30,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 3.5. Após a verificação da conformidade das subscrições, será emitido o “Termo de Recebimento Definitivo – Primeiro Período” pelo primeiro período de 1 (um) ano referente as quantidades de subscrições solicitadas e ativadas. 3.6. Após 1 (um) ano da data de ativação inicial das licenças a Comissão de Recebimento irá realizar as mesmas validações detalhadas nos itens 3.2, 3.3 e 3.4 para, em caso de conformidade das subscrições, emitir o “Termo de Recebimento Definitivo – Segundo Período”. 3.7. Após 2 (dois) anos da data de ativação inicial das licenças a Comissão de Recebimento irá realizar as mesmas validações detalhadas nos itens 3.2, 3.3 e 3.4 para, em caso de conformidade das subscrições, emitir o “Termo de Recebimento Definitivo – Terceiro Período”. 3.8. A vigência das subscrições será de 36 (trinta e seis) meses, a contar da data de ativação das subscrições. 3.9. A vigência total do contrato será de até 37 (trinta e sete) meses, considerando: (i) até 1 (um) mês, a contar da assinatura do contrato, para a entrega e validação das subscrições e (ii) até 36 (trinta e seis) meses para o serviço de subscrição. 4. ACORDO DE NÍVEL DE SERVIÇO 4.1. Ao abrir um chamado, o BNDES deve classificá-lo de acordo com o seu nível de severidade, conforme apresentado na tabela a seguir: Severidade e Descrição Severidade 1 - Crítica Um problema que afeta gravemente o uso do software em um ambiente de produção (tal como a perda de dados de produção ou o não funcionamento dos sistemas de produção). A situação interrompe suas operações comerciais e não existe nenhuma solução alternativa. Severidade 2 - Alta Um problema em que o software continua funcionando, mas seu uso em um ambiente de produção está severamente reduzido. A situação está causando um alto impacto em algumas partes das suas operações comerciais e não existe nenhuma solução alternativa. 30').
source_page(doc_ocs_405_2024,31,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Severidade e Descrição Severidade 3 - Média Um problema que envolve a perda parcial e não crítica do uso do software. O problema caracteriza-se quando há um impacto médio ou baixo nos seus negócios, mas suas atividades continuam em funcionamento, inclusive por meio do uso de uma solução alternativa. Severidade 4 - Baixa Questões de uso geral, notificações de um erro de documentação ou recomendações para um futuro aperfeiçoamento ou modificação de produto. 4.2. A CONTRATADA deve garantir os Níveis Mínimos de Serviço definidos na tabela abaixo, que serão apurados pelo BNDES durante a prestação do serviço de Suporte técnico: Severidade Regime Tempo para início de atendimento Urgente 24x7 30 minutos Alta 9x5 4 horas Média 9x5 8 horas Baixa 9x5 12 horas 4.3. No Regime 24x7, o tempo para início do atendimento é contabilizado de forma ininterrupta, ou seja, os tempos serão computados normalmente, mesmo fora do horário comercial e em fins de semana e feriados. 4.4. No Regime 9x5, o tempo para início do atendimento compreende apenas o horário entre 9h e 18h, no horário de Brasília, em dias úteis. Desta forma, por exemplo, um chamado de severidade Alta aberto às 17h de uma segunda-feira, deverá ter seu atendimento iniciado até às 12h do dia seguinte. 4.5. O tempo de início do atendimento é considerado como o tempo entre a abertura do chamado pelo BNDES e a resposta de um técnico da contratada ou do fabricante, desconsiderando qualquer mensagem automática. 4.6. E-mails automáticos, mensagens telefônicas gravadas ou qualquer outro tipo de comunicação automática não serão contados como tempo de início de atendimento. 4.7. A CONTRATADA deve seguir a classificação inicial realizada pelo BNDES, devendo observar os tempos de início de atendimento anteriormente elencados. 31').
source_page(doc_ocs_405_2024,32,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 4.7.1. No decorrer do seu ciclo de vida, ou seja, até a sua resolução, o chamado poderá sofrer reclassificação pelo BNDES quanto à sua severidade no processo de diagnóstico. 4.7.2. A CONTRATADA poderá pleitear a reclassificação com base em evidências técnicas que justifiquem esta alteração, que deverão ser analisadas e aprovadas ou não pela equipe técnica do BNDES. 5. CONDIÇÕES DE PAGAMENTO 5.1. O BNDES efetuará o pagamento referente as subscrições, conforme abaixo: 5.1.1. Após a emissão do “Termo de Recebimento Definitivo – Primeiro Período” de acordo com o item 3.5, será pago o valor de 1 (um) ano da quantidade de subscrições solicitadas; 5.1.2. Após a emissão do “Termo de Recebimento Definitivo – Segundo Período” de acordo com item 3.6, será pago o valor de 1 (um) ano da quantidade de subscrições solicitadas; 5.1.3. Após a emissão do “Termo de Recebimento Definitivo – Terceiro Período” de acordo com item 3.7, será pago o valor de 1 (um) ano da quantidade de subscrições solicitadas; 5.2. O BNDES realizará pagamento apenas das subscrições ativas cujo respectivo Termo de Recebimento Definitivo tenha sido emitido. 6. AJUSTES DE PAGAMENTO 6.1. O BNDES avaliará, no momento do pagamento correspondente aos termos de recebimento definitivos dos itens 5.1.2 e 5.1.3, o cumprimento pela CONTRATADA dos níveis de serviço definidos na Seção 4 do período do último ano que se passou. O não cumprimento desses níveis ensejará aplicação de desconto à CONTRATADA, podendo atingir até 10% sobre o valor total da fatura, sendo calculados da seguinte maneira: 6.1.1. Para cada hora de atraso nas solicitações de Severidade crítica será aplicado desconto de 0,5% sobre o valor da fatura do ano correspondente; 6.1.2. Para cada hora de atraso nas solicitações de Severidade alta será aplicado desconto de 0,1% sobre o valor da fatura do ano correspondente; 6.1.3. Para cada hora comercial de atraso nas solicitações de Severidade média será aplicado desconto de 0,05% sobre o valor da fatura do ano correspondente; 6.1.4. Para cada hora comercial de atraso nas solicitações de Severidade baixa será aplicado desconto de 0,005% sobre o valor da fatura do ano correspondente; 6.1.5. Para cada solicitação, independente da Severidade, será aplicado no máximo o desconto de 2,5%. 32').
source_page(doc_ocs_405_2024,33,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 6.1.6. O desconto, caso o atraso se constitua em fração de hora, será aplicado conforme a seguinte tabela: Intervalo (em Fração de hora a ser minutos de atraso) considerada no desconto De 0 a 15 0,25 De 16 a 30 0,50 De 31 a 45 0,75 De 46 a 60 1 6.2. Após o pagamento corresponde ao último termo de recebimento definitivo definido no item 5.1.3, os descumprimentos dos níveis mínimos de serviço serão passíveis única e exclusivamente de multa contratual, prevista na seção de penalidades, observado o devido processo legal. 7. PENALIDADES 7.1. Em descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer obrigações contratuais e/ou legais, sem motivo justificado, a CONTRATADA ficará sujeita às seguintes penalidades: 7.1.1. Advertência; 7.1.2. Multa de 0,5% por dia corrido de atraso na ativação das subscrições junto ao fabricante, aplicada sobre o valor da parcela contratual descumprida, limitada a 10% do valor global do contrato; 7.1.3. Multa de até 10%, apurada de acordo com a gravidade da infração, incidente sobre o valor global do Contrato; e 7.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a dois anos, apurado em razão da natureza e gravidade da infração cometida. 7.2. O valor da multa poderá ser descontado da Nota Fiscal/fatura ou de crédito existente em favor do BNDES em relação à CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei. 7.3. Em qualquer hipótese de aplicação de sanções serão assegurados à CONTRATADA o contraditório e a ampla defesa. 7.4. O total das multas aplicadas não poderá exceder a 30% do valor global do contrato. 33').
source_page(doc_ocs_405_2024,34,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 7.5. A aplicação das sanções previstas não impede a extinção do Contrato pelo BNDES nas hipóteses legalmente previstas e conforme estabelecido naquele instrumento. 8. REAJUSTE 8.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI. 9. DOCUMENTAÇÃO PARA ACEITAÇÃO DA PROPOSTA DE PREÇO 9.1. Os Licitantes deverão apresentar Planilha de Preços, observando o modelo a seguir, contendo valores unitários e totais. Valor Tipo de Subscrição Unidade Quantidade Anual Valor Anual Unitário VMware vSphere Núcleo (C) = 2.464 x 2.464 (A) Foundation (VVF) (Core) (A) VMware Live VM 500 (B) (D) = 500 x (B) Recovery Add-On protegida Valor Global (36 meses) 3x(C) + 3x(D) 9.2. Nos preços cotados devem estar incluídas todas as despesas com encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis, necessários ao integral cumprimento do objeto contratado. 9.3. Caso a LICITANTE VENCEDORA não seja o próprio fabricante da solução, deverá ser apresentada declaração da própria LICITANTE de que está autorizada pelo fabricante para comercializar as subscrições da solução integrante do objeto destas Especificações Técnicas, e de que não obteve vantagens comerciais junto ao fabricante (registro de oportunidade). 10. VALOR ESTIMADO DA LICITAÇÃO 10.1. O valor global máximo estimado para a contratação é de até R$ 8.251.173,30 (oito milhões, duzentos e cinquenta e um mil, cento e setenta e três reais e trinta centavos) para 34').
source_page(doc_ocs_405_2024,35,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 o período de 3 anos, sendo respeitados os seguintes valores unitários anuais máximos, respectivamente, para o VVF e o Live Recovery: Estimativa Contrato BNDES Valor Unitário Estimativa Quantidade Valor Anual Anual VVF R$ 768,65 2464 R$ 1.893.953,60 Live Recovery R$ 1.712,88 500 R$ 856.437,50 Total TOTAL 3 ANOS R$ 8.251.173,30 11. GARANTIA CONTRATUAL 11.1. A LICITANTE vencedora deverá prestar garantia contratual no valor equivalente a 5% (cinco por cento) sobre o valor do Contrato, na modalidade que vier a escolher, dentre as previstas no parágrafo primeiro do artigo 70, da Lei nº 13.303/2016, no prazo máximo de até 10 (dez) dias úteis, prorrogável por igual período, a critério do BNDES, contado a partir da convocação do BNDES. 12. OBRIGAÇÕES ESPECIAIS DA CONTRATADA 12.1. Além das demais obrigações estipuladas no Contrato ou estabelecidas em lei, constituem, ainda, obrigações da Contratada: 12.1.1. Informar, em até 10 (dez) dias úteis após a convocação do BNDES, o número de telefone com tarifação reversa (tipo 0800) para abertura de chamados referentes ao suporte técnico e atualização. 12.1.2. Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, não podendo, em qualquer hipótese, transferir a outras empresas a responsabilidade por problemas ocorridos na execução do serviço. 12.1.3. Indicar um profissional para a função de preposto da CONTRATADA, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais, e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES. 12.1.4. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, sendo vedada a divulgação das informações obtidas a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados; 35').
source_page(doc_ocs_405_2024,36,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 12.1.5. Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade – Modelo A (Representante), cuja minuta é apresentada no Edital, assinado por seus representantes legais; 12.1.6. Apresentar, antes do início da prestação dos serviços e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade – Modelo B (Profissionais), cuja minuta é apresentada no Edital, assinado pelos profissionais; 12.1.7. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior desta Cláusula; 12.1.8. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES; 12.1.9. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado; 12.1.10. Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto contratado. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da CONTRATADA. 36').
source_page(doc_ocs_405_2024,37,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO II – PROPOSTA 37').
source_page(doc_ocs_405_2024,38,'WZKWK^d KD Z / > K E K E /KE > ^ EsK>s/D EdK KEND/ K ^K / > ʹ E ^ WZ '' K > dZNE/ K EǑ ϮϳͬϮϬϮϰ DD d EK>K''/ ^ Zs/ K^ /E&KZD d/ ^ͬ ʹ EW:͗ Ϭϳ͘ϭϵϮ͘ϰϴϬͬϬϬϬϮͲϲϬ /ŶƐĐƌŝĕĆŽ ƐƚĂĚƵĂů͗ ϵϬϯϮϴϬϰϰͲϭϵ Ͳ /ŶƐĐƌŝĕĆŽ DƵŶŝĐŝƉĂů͗ ϭϬϱϵϲϳ ŶĚĞƌĞĕŽ͗ ǀĞŶŝĚĂ ůĂŵĞĚĂ ''ƌĂũĂƵ͕ ϭϮϵ ʹ ϭϮ Ǒ ĂŶĚĂƌ͕ ƐĂůĂƐ ϭϮϬϵ Ă ϭϮϭϮ Ͳ ĚŝİĐŝŽ DƵƌĂŶŽͲ ^şƟŽ ůƉŚĂǀŝůůĞ͕ ĞŶƚƌŽ /ŶĚƵƐƚƌŝĂů Ğ ŵƉƌĞƐĂƌŝĂů Ͳ &ŽŶĞ ϰϰ ϯϬϮϲͲϭϭϮϮ Ͳ W Ϭϲ͘ϰϱϰͲϬϱϬ Ͳ ĂƌƵĞƌŝ Ͳ ^ĆŽ WĂƵůŽ >ƵĐŝŽ ĂƐƐŝŶŝ ʹ ΛĂŵŵƚĞĐ͘ĐŽŵ͘ďƌ Ͳ dĞů͗ нϱϱ Z WZ ^ Ed Ed > '' > EŽŵĞ͗ ŶĚƌĠ >Ƶŝǌ ĚŽ EĂƐĐŝŵĞŶƚŽ ''ſĞƐ ĂƌŐŽ͗ ^ſĐŝŽͬƉƌŽƉƌŝĞƚĄƌŝŽ W&͗ Ͳ Z''͗ ͲŵĂŝů ŝŶƐƟƚƵĐŝŽŶĂů ΛĂŵŵƚĞĐ͘ĐŽŵ͘ďƌ ^d > /D EdK^ s/E h> K^ y h K KEdZ dh > DD d EK>K''/ ^ Zs/ K^ /E&KZD d/ ^ͬ ʹ EW:͗ Ϭϳ͘ϭϵϮ͘ϰϴϬͬϬϬϬϮͲϲϬ /ŶƐĐƌŝĕĆŽ ƐƚĂĚƵĂů͗ ϵϬϯϮϴϬϰϰͲϭϵ Ͳ /ŶƐĐƌŝĕĆŽ DƵŶŝĐŝƉĂů͗ ϭϬϱϵϲϳ ŶĚĞƌĞĕŽ͗ ǀĞŶŝĚĂ ůĂŵĞĚĂ ''ƌĂũĂƵ͕ ϭϮϵ ʹ ϭϮ Ǒ ĂŶĚĂƌ͕ ƐĂůĂƐ ϭϮϬϵ Ă ϭϮϭϮ Ͳ ĚŝİĐŝŽ DƵƌĂŶŽͲ ^şƟŽ ůƉŚĂǀŝůůĞ͕ ĞŶƚƌŽ /ŶĚƵƐƚƌŝĂů Ğ ŵƉƌĞƐĂƌŝĂů Ͳ &ŽŶĞ ϰϰ ϯϬϮϲͲϭϭϮϮ Ͳ W Ϭϲ͘ϰϱϰͲϬϱϬ Ͳ ĂƌƵĞƌŝ Ͳ ^ĆŽ WĂƵůŽ ƉƌĞƐĞŶƚĞ ƉƌŽƉŽƐƚĂ ƚĞŵ ĐŽŵŽ ŽďũĞƚŽ Ă ĂƋƵŝƐŝĕĆŽ ĚŽ ŝƚĞŵ ĂďĂŝǆŽ ĚŝƐĐƌŝŵŝŶĂĚŽ͕ Ğŵ ĐŽŶĨŽƌŵŝĚĂĚĞ ĐŽŵ ĂƐ ĞƐƉĞĐŝĮĐĂĕƁĞƐ͕ ƋƵĂŶƟĚĂĚĞƐ Ğ ĚĞŵĂŝƐ ĐŽŶĚŝĕƁĞƐ ĚĞĮŶŝĚĂƐ ŶŽ ĞĚŝƚĂů Ğ ƐĞƵƐ ĂŶĞǆŽƐ͘ /ƚĞŵ ĞƐĐƌŝĕĆŽ YƵĂŶƚ sĂůŽƌ hŶŝƚ sĂůŽƌ dŽƚĂů Ϭϭ sDǁĂƌĞ ǀ^ƉŚĞƌĞ &ŽƵŶĚĂƟŽŶ Ϯϰϲϰ EƷĐůĞŽ ; ŽƌĞͿ ZΨ ϲϰϰ͕Ϭϴ ZΨ ϭ͘ϱϴϳ͘Ϭϭϯ͕ϭϮ ;ss&Ϳ ϬϮ sDǁĂƌĞ >ŝǀĞ ZĞĐŽǀĞƌǇ ĚĚͲKŶ ϱϬϬ sD ƉƌŽƚĞŐŝĚĂ ZΨ ϭ͘ϰϯϱ͕Ϯϵ ZΨ ϳϭϳ͘ϲϰϱ͕ϬϬ sĂůŽƌ ƚŽƚĂů ĚĂ ƉƌŽƉŽƐƚĂ ;ϯϲ ŵĞƐĞƐͿ͗ ƐĞŝƐ ŵŝůŚƁĞƐ͕ ŶŽǀĞĐĞŶƚŽƐ Ğ ƚƌĞǌĞ ŵŝů͕ ŶŽǀĞĐĞŶƚŽƐ Ğ ZΨ ϲ͘ϵϭϯ͘ϵϳϰ͕ϯϲ ƐĞƚĞŶƚĂ Ğ ƋƵĂƚƌŽ ƌĞĂŝƐ Ğ ƚƌŝŶƚĂ Ğ ƐĞŝƐ ĐĞŶƚĂǀŽƐ K >ŝĐŝƚĂŶƚĞ DD d EK>K''/ ^ Zs/ K^ /E&KZD d/ ^ͬ ͕ ĚĞĐůĂƌĂ ƚĞƌ ĐŝġŶĐŝĂ Ğ ĂĐĞŝƚĂƌ ƚŽĚĂƐ ĂƐ ĞǆŝŐġŶĐŝĂƐ ĚŽ ĚŝƚĂů ĚŽ WƌĞŐĆŽ Ğŵ ƌĞĨĞƌġŶĐŝĂ͕ ďĞŵ ĐŽŵŽ ƚŽĚĂƐ ĂƐ ĐŽŶĚŝĕƁĞƐ ĚĞ ĞǆĞĐƵĕĆŽ ĚŽ ŽďũĞƚŽ͕ ƉƌŽƉŽŶĚŽ ƐƵĂ ĞǆĞĐƵĕĆŽ ƉĞůŽ ǀĂůŽƌ ŐůŽďĂů ĚĞ ZΨ ϲ͘ϵϭϯ͘ϵϳϰ͕ϯϲ ;^ĞŝƐ ŵŝůŚƁĞƐ͕ ŶŽǀĞĐĞŶƚŽƐ Ğ ƚƌĞǌĞ ŵŝů͕ ŶŽǀĞĐĞŶƚŽƐ Ğ ƐĞƚĞŶƚĂ Ğ ƋƵĂƚƌŽ ƌĞĂŝƐ Ğ ƚƌŝŶƚĂ Ğ ƐĞŝƐ ĐĞŶƚĂǀŽƐͿ͕ ŽďƐĞƌǀĂĚŽƐ ŽƐ ǀĂůŽƌĞƐ ƵŶŝƚĄƌŝŽƐ ĐŽƚĂĚŽƐ ŶĂƐ ƉůĂŶŝůŚĂƐ ĂĐŝŵĂ͘ ĞĐůĂƌĂ ĂŝŶĚĂ͕ ĐŽŶĨŽƌŵĞ ĚŝƐƉŽƐƚŽ ŶŽ ŶĞǆŽ / ĚĂ /ŶƐƚƌƵĕĆŽ EŽƌŵĂƟǀĂ ^'' ͬD ŶǑ ϬϭͬϮϬϭϵ͕ ďĂƐĞĂĚĂ ŶŽ ĐſƌĚĆŽ ŶǑ Ϯ͘ϱϲϵͬϮϬϭϴ ĚŽ WůĞŶĄƌŝŽ ĚŽ d h͕ Ă ŶĆŽ ŽĐŽƌƌġŶĐŝĂ ĚĞ ƌĞŐŝƐƚƌŽ ĚĞ ŽƉŽƌƚƵŶŝĚĂĚĞ͕ Ğŵ ĂƚĞŶĕĆŽ ă ŐĂƌĂŶƟĂ ĚŽƐ ƉƌŝŶĐşƉŝŽƐ ĚĂ ŝƐŽŶŽŵŝĂ Ğ ĚĂ ƐĞůĞĕĆŽ ĚĂ ƉƌŽƉŽƐƚĂ ŵĂŝƐ ǀĂŶƚĂũŽƐĂ͘ aaϙ ( bi[i@I ͐ ãĺϙ ÍŪīĺϡϙ īÍıôîÍϙ@ŘÍĤÍūϠϙ͐͑͘ϙ ÍīÍϙ͐͑͏͘ϙϱϙ(îĖċĘèĖĺϙaŪŘÍĲĺϙϱϙ ÍŘŪôŘĖϯ ϙϳϙ ôīϟϙϼ͐͐Ͻϙ͒͐͑͘ϱ͖͖͗͒ aÍŘĖĲČÎϙϱϙaÍťŘĖƏϡϙ Žϟϙ îŽĺČÍîĺϙFĺŘÎèĖĺϙ ÍèèÍĲôīīĺϙ>ĖīēĺϠϙ͔͔͖͏ϙ¾ĺĲÍϙ͏͖ϙϱϙaÍŘĖĲČÎϯ ϙϳϙ ôīϟϙϼ͓͓Ͻϙ͒͏͕͑ϱ͐͐͑͑ ôèĖċôϡϙ ŪÍϙ ĲťĽĲĖĺϙ[ŪıÍèħϙîĺϙaĺĲťôϠϙ͕͘ϙϳϙ ÍīÍϙ͑͏͒ϙϱϙ ĺÍϙ«ĖÍČôıϙϱϙ ôèĖċôϯ (ϙϳϙ ôīϟϙϼ͗͐Ͻϙ͑͏͐͐ϱ͓͑͑͑ "ôıÍĖŜϙ ôČĖœôŜϡϙ>ĺŘťÍīôƏÍϙиϙ ÍīŽÍîĺŘϙиϙ«ĖťĻŘĖÍϙиϙ ĖĺϙîôϙVÍĲôĖŘĺϙиϙ ŘÍŜĘīĖÍϙиϙ ĺŘťĺϙ īôČŘôϙиϙ( ϙϙϙϙϙϙϙϙϙϙϙſſſϟÍıı èĺıϟæŘ').
source_page(doc_ocs_405_2024,39,'').
source_page(doc_ocs_405_2024,40,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO III – MATRIZ DE RISCOS A. Riscos atinentes ao tempo da execução Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Atraso na execução do Período sem cobertura dos 01. Diligência da Contratada objeto contratual por culpa serviços de suporte e na execução contratual. da Contratada. orientação técnica e 02. O pagamento referente aplicação de penalidades. ao período de 1 ano só é efetuado após a comprovação da subscrição no sistema de licenciamento do fabricante. Fatos retardadores ou Período sem cobertura dos 01. Planejamento impeditivos da execução do serviços de suporte e empresarial. Contrato próprios do risco orientação técnica. ordinário da atividade empresarial ou da execução. Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Atraso na execução do Período sem cobertura dos 01. Cumprimento pelo objeto contratual por culpa serviços de suporte e BNDES das atividades do BNDES orientação técnica. necessárias a regular execução contratual. 02. O pagamento só é iniciado após o início da comprovação da prestação do serviço. Fatos retardadores ou Aumento do custo do 01. Revisão de preço. impeditivos da execução do produto e/ou do serviço. Contrato que não estejam 40').
source_page(doc_ocs_405_2024,41,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Descrição Consequência Medidas Mitigadoras na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. B. Riscos da Atividade Empresarial Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Alteração de Aumento ou diminuição do 01. Planejamento tributário. enquadramento tributário, lucro da Contratada. em razão do resultado ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária. Variação da inflação Aumento do custo do 01. Reajuste pelo ICTI. produto e/ou do serviço. Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Perda da condição de Período sem cobertura dos 01. Negociação com parceira comercial do serviços de suporte e fabricante para manter a fabricante por parte da orientação técnica. prestação do serviço. Contratada 02. Convocação do segundo colocado no certame. 41').
source_page(doc_ocs_405_2024,42,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 C. Riscos Técnicos e Operacionais Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Impossibilidade de Problemas na operação do 01. Mapeamento de instalação de atualização software customizações e e/ou correção fornecida nos planejamento na termos dos serviços de implementação de suporte, em decorrência de melhorias do software customização realizada pelo BNDES e/ou terceiro a seu serviço D. Riscos Tributários e Fiscais Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Responsabilização do Débito ou crédito tributário 01. Ressarcimento, pela BNDES por recolhimento ou fiscal (não tributário). Contratada, ou retenção de indevido em valor menor ou pagamento e compensação maior que o necessário, ou com valores a esta devidos, ainda de ausência de da quantia despendida pelo recolhimento, quando BNDES. devido, sem que haja culpa do BNDES. 42').
source_page(doc_ocs_405_2024,43,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO IV – TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL AMM TECNOLOGIA E SERVIÇOS DE INFORMÁTICA S/A, com sede na Avenida Alameda Grajau, 129 – 12 º andar, salas 1209 a 1212 - Edifício Murano - Sítio Alphaville, Centro Industrial e Empresarial - Fone 44 3026-1122 - CEP 06.454-050 - Barueri - São Paulo, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 07.192.480/0002-60, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 405/2024, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; 43').
source_page(doc_ocs_405_2024,44,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 405/2024. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 405/2024, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 405/2024, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não 44').
source_page(doc_ocs_405_2024,45,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 utilizar qualquer informação sigilosa ou confidencial, dado pessoal a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 405/2024, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais que tiver acesso em razão de seu relacionamento com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e 45').
source_page(doc_ocs_405_2024,46,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA NONA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 405/2024. DE ACORDO, RESPONSÁVEL 46').
source_page(doc_ocs_405_2024,47,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO V – MINUTA DE TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS (identificação – Nome e CPF) , doravante designado simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 405/2024, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO SISTEMA BNDES; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; 47').
source_page(doc_ocs_405_2024,48,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 405/2024. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 405/2024, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 405/2024, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial e dados pessoais a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. 48').
source_page(doc_ocs_405_2024,49,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais a que tiver acesso em razão do Contrato OCS nº 405/2024, com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, as EMPRESAS DO SISTEMA BNDES, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. 49').
source_page(doc_ocs_405_2024,50,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº 405/2024, e abrangem as informações presentes e futuras. DE ACORDO, Rio de Janeiro, de de ____ RESPONSÁVEL 50').
source_page(doc_ocs_405_2024,51,'Lista de Assinaturas Sistema SMD / Trâmite: 155895').
onboarding_scope(doc_ocs_405_2024,pages(1,25),contract_body).
onboarding_scope(doc_ocs_405_2024,pages(26,36),technical_specification).
onboarding_scope(doc_ocs_405_2024,pages(37,39),commercial_proposal).
onboarding_scope(doc_ocs_405_2024,pages(40,42),risk_matrix).
onboarding_scope(doc_ocs_405_2024,pages(43,46),representative_confidentiality_term).
onboarding_scope(doc_ocs_405_2024,pages(47,50),professional_confidentiality_template).
contract_annex(contrato_ocs_405_2024,1,'Termo de Referência / Especificações Técnicas',pages(26,36),onboarded).
contract_annex(contrato_ocs_405_2024,2,'Proposta',pages(37,39),supplementary_onboarding).
annex_document_status(contrato_ocs_405_2024,2,executed_contract_annex).
contract_annex(contrato_ocs_405_2024,3,'Matriz de Riscos',pages(40,42),supplementary_onboarding).
annex_document_status(contrato_ocs_405_2024,3,executed_contract_annex).
contract_annex(contrato_ocs_405_2024,4,'Termo de Confidencialidade para Representante Legal',pages(43,46),supplementary_onboarding).
annex_document_status(contrato_ocs_405_2024,4,signed_representative_term_as_indicated_in_pdf).
contract_annex(contrato_ocs_405_2024,5,'Minuta de Termo de Confidencialidade para Profissionais',pages(47,50),supplementary_onboarding).
annex_document_status(contrato_ocs_405_2024,5,unsigned_template).
contract_source_unit(doc_ocs_405_2024,1,'preamble','CONTRATO OCS Nº 405/2024 CONTRATO SAP Nº 4400006191 CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E AMM TECNOLOGIA E SERVIÇOS DE INFORMÁTICA S/A, NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e AMM TECNOLOGIA E SERVIÇOS DE INFORMÁTICA S/A, com sede na Avenida Alameda Grajau, 129 – 12 º andar, salas 1209 a 1212 - Edifício Murano - Sítio Alphaville, Centro Industrial e Empresarial - CEP 06.454-050 - Barueri - São Paulo, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 07.192.480/0002-60, doravante denominada simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 027/2024 - BNDES, autorizado em 11/10/2024, por intermédio da IP ATI/DESET nº 015/2024, de 08/10/2024, conforme previsão orçamentária sob rubrica n° 3101700020, centro de custo nº BN00004000 – CCTI1, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
contract_source_location(doc_ocs_405_2024,1,[1]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_1,'Preâmbulo','CONTRATO OCS Nº 405/2024 CONTRATO SAP Nº 4400006191 CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E AMM TECNOLOGIA E SERVIÇOS DE INFORMÁTICA S/A, NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e AMM TECNOLOGIA E SERVIÇOS DE INFORMÁTICA S/A, com sede na Avenida Alameda Grajau, 129 – 12 º andar, salas 1209 a 1212 - Edifício Murano - Sítio Alphaville, Centro Industrial e Empresarial - CEP 06.454-050 - Barueri - São Paulo, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 07.192.480/0002-60, doravante denominada simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 027/2024 - BNDES, autorizado em 11/10/2024, por intermédio da IP ATI/DESET nº 015/2024, de 08/10/2024, conforme previsão orçamentária sob rubrica n° 3101700020, centro de custo nº BN00004000 – CCTI1, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
clause_of(c405_2024_item_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_1,doc_ocs_405_2024,paragraphs([1])).
contract_provenance_page(c405_2024_item_1,doc_ocs_405_2024,pages([1])).
contract_source_unit(doc_ocs_405_2024,2,'1.cap','CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto a aquisição de subscrições da plataforma de virtualização VMware, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 027/2024 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location(doc_ocs_405_2024,2,[2]).
contract_clause(contrato_ocs_405_2024,clausula_01_objeto,'CLÁUSULA PRIMEIRA – OBJETO','CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto a aquisição de subscrições da plataforma de virtualização VMware, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 027/2024 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of(clausula_01_objeto,contrato_ocs_405_2024).
contract_provenance(clausula_01_objeto,doc_ocs_405_2024,paragraphs([2])).
contract_provenance_page(clausula_01_objeto,doc_ocs_405_2024,pages([2])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_2_1,'CLÁUSULA PRIMEIRA – OBJETO','CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto a aquisição de subscrições da plataforma de virtualização VMware, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 027/2024 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of(c405_2024_norm_2_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_2_1,doc_ocs_405_2024,paragraphs([2])).
contract_provenance_page(c405_2024_norm_2_1,doc_ocs_405_2024,pages([2])).
document_unit_parent(c405_2024_norm_2_1,clausula_01_objeto).
contract_legal_relation(c405_2024_norm_2_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_virtualization_platform_subscriptions,none,general).
contract_action_target(c405_2024_norm_2_1,provide_virtualization_platform_subscriptions,vmware_virtualization_subscriptions).
instance_of(lm_c405_2024_norm_2_1,duty_to_act).
instance_of(lm_c405_2024_norm_2_1,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_2_1,c405_2024_norm_2_1).
legal_moment_bearer(lm_c405_2024_norm_2_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_2_1,provide_virtualization_platform_subscriptions).
legal_moment_condition(lm_c405_2024_norm_2_1,none).
legal_moment_part_of_agreement(lm_c405_2024_norm_2_1,contrato_ocs_405_2024).
legal_relation_instance(c405_2024_norm_2_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_virtualization_platform_subscriptions).
contract_source_unit(doc_ocs_405_2024,3,'2.cap','CLÁUSULA SEGUNDA – VIGÊNCIA O presente Contrato terá duração de até 37 (trinta e sete) meses, considerando o prazo inicial de até 1 (um) mês para a entrega e validação das subscrições iniciais, a contar da assinatura do contrato e o prazo efetivo de 36 (trinta e seis) meses das subscrições a serem adquiridas a contar da data de ativação das subscrições entregues inicialmente.').
contract_source_location(doc_ocs_405_2024,3,[2]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_3,'CLÁUSULA SEGUNDA – VIGÊNCIA','CLÁUSULA SEGUNDA – VIGÊNCIA O presente Contrato terá duração de até 37 (trinta e sete) meses, considerando o prazo inicial de até 1 (um) mês para a entrega e validação das subscrições iniciais, a contar da assinatura do contrato e o prazo efetivo de 36 (trinta e seis) meses das subscrições a serem adquiridas a contar da data de ativação das subscrições entregues inicialmente.').
clause_of(c405_2024_item_3,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_3,doc_ocs_405_2024,paragraphs([3])).
contract_provenance_page(c405_2024_item_3,doc_ocs_405_2024,pages([2])).
contract_source_unit(doc_ocs_405_2024,4,'3.cap','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location(doc_ocs_405_2024,4,[2]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_4,'CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of(c405_2024_item_4,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_4,doc_ocs_405_2024,paragraphs([4])).
contract_provenance_page(c405_2024_item_4,doc_ocs_405_2024,pages([2])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_4_1,'CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of(c405_2024_norm_4_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_4_1,doc_ocs_405_2024,paragraphs([4])).
contract_provenance_page(c405_2024_norm_4_1,doc_ocs_405_2024,pages([2])).
document_unit_parent(c405_2024_norm_4_1,c405_2024_item_4).
contract_legal_relation(c405_2024_norm_4_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,execute_services_according_to_annexes,none,general).
contract_action_target(c405_2024_norm_4_1,execute_services_according_to_annexes,contracted_services).
instance_of(lm_c405_2024_norm_4_1,duty_to_act).
instance_of(lm_c405_2024_norm_4_1,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_4_1,c405_2024_norm_4_1).
legal_moment_bearer(lm_c405_2024_norm_4_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_4_1,execute_services_according_to_annexes).
legal_moment_condition(lm_c405_2024_norm_4_1,none).
legal_moment_part_of_agreement(lm_c405_2024_norm_4_1,contrato_ocs_405_2024).
legal_relation_instance(c405_2024_norm_4_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,execute_services_according_to_annexes).
contract_source_unit(doc_ocs_405_2024,5,'4.cap','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location(doc_ocs_405_2024,5,[2]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_5,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
clause_of(c405_2024_item_5,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_5,doc_ocs_405_2024,paragraphs([5])).
contract_provenance_page(c405_2024_item_5,doc_ocs_405_2024,pages([2])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_5_1,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
clause_of(c405_2024_norm_5_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_5_1,doc_ocs_405_2024,paragraphs([5])).
contract_provenance_page(c405_2024_norm_5_1,doc_ocs_405_2024,pages([2])).
document_unit_parent(c405_2024_norm_5_1,c405_2024_item_5).
contract_legal_relation(c405_2024_norm_5_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,meet_service_levels,none,general).
contract_action_target(c405_2024_norm_5_1,meet_service_levels,contracted_services).
instance_of(lm_c405_2024_norm_5_1,duty_to_act).
instance_of(lm_c405_2024_norm_5_1,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_5_1,c405_2024_norm_5_1).
legal_moment_bearer(lm_c405_2024_norm_5_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_5_1,meet_service_levels).
legal_moment_condition(lm_c405_2024_norm_5_1,none).
legal_moment_part_of_agreement(lm_c405_2024_norm_5_1,contrato_ocs_405_2024).
legal_relation_instance(c405_2024_norm_5_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,meet_service_levels).
contract_source_unit(doc_ocs_405_2024,6,'4.Parágrafo Único','Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
contract_source_location(doc_ocs_405_2024,6,[2]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_6,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO – Parágrafo Único','Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
clause_of(c405_2024_item_6,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_6,doc_ocs_405_2024,paragraphs([6])).
contract_provenance_page(c405_2024_item_6,doc_ocs_405_2024,pages([2])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_6_1,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO – Parágrafo Único','Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
clause_of(c405_2024_norm_6_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_6_1,doc_ocs_405_2024,paragraphs([6])).
contract_provenance_page(c405_2024_norm_6_1,doc_ocs_405_2024,pages([2])).
document_unit_parent(c405_2024_norm_6_1,c405_2024_item_6).
contract_legal_relation(c405_2024_norm_6_1,power,banco_nacional_de_desenvolvimento_economico_e_social_bndes,apply_price_reduction,if_sla_breach,general).
contract_action_target(c405_2024_norm_6_1,apply_price_reduction,service_level_noncompliance).
instance_of(lm_c405_2024_norm_6_1,power).
instance_of(lm_c405_2024_norm_6_1,sc_entitlement).
legal_moment_source(lm_c405_2024_norm_6_1,c405_2024_norm_6_1).
legal_moment_bearer(lm_c405_2024_norm_6_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c405_2024_norm_6_1,apply_price_reduction).
legal_moment_condition(lm_c405_2024_norm_6_1,if_sla_breach).
legal_moment_part_of_agreement(lm_c405_2024_norm_6_1,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,7,'5.cap','CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO O BNDES efetuará o recebimento do objeto, através da Comissão de Recebimento, mencionada na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location(doc_ocs_405_2024,7,[2]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_7,'CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO O BNDES efetuará o recebimento do objeto, através da Comissão de Recebimento, mencionada na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
clause_of(c405_2024_item_7,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_7,doc_ocs_405_2024,paragraphs([7])).
contract_provenance_page(c405_2024_item_7,doc_ocs_405_2024,pages([2])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_7_1,'CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO O BNDES efetuará o recebimento do objeto, através da Comissão de Recebimento, mencionada na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
clause_of(c405_2024_norm_7_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_7_1,doc_ocs_405_2024,paragraphs([7])).
contract_provenance_page(c405_2024_norm_7_1,doc_ocs_405_2024,pages([2])).
document_unit_parent(c405_2024_norm_7_1,c405_2024_item_7).
contract_legal_relation(c405_2024_norm_7_1,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,receive_contracted_object,according_to_annex_i,general).
contract_action_target(c405_2024_norm_7_1,receive_contracted_object,contracted_services).
instance_of(lm_c405_2024_norm_7_1,duty_to_act).
instance_of(lm_c405_2024_norm_7_1,sc_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_7_1,c405_2024_norm_7_1).
legal_moment_bearer(lm_c405_2024_norm_7_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c405_2024_norm_7_1,receive_contracted_object).
legal_moment_condition(lm_c405_2024_norm_7_1,according_to_annex_i).
legal_moment_part_of_agreement(lm_c405_2024_norm_7_1,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,8,'6.cap','CLÁUSULA SEXTA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 6.913.974,36 (Seis milhões, novecentos e treze mil, novecentos e setenta e quatro reais e trinta e seis centavos), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
contract_source_location(doc_ocs_405_2024,8,[3]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_8,'CLÁUSULA SEXTA – PREÇO','CLÁUSULA SEXTA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 6.913.974,36 (Seis milhões, novecentos e treze mil, novecentos e setenta e quatro reais e trinta e seis centavos), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
clause_of(c405_2024_item_8,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_8,doc_ocs_405_2024,paragraphs([8])).
contract_provenance_page(c405_2024_item_8,doc_ocs_405_2024,pages([3])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_8_1,'CLÁUSULA SEXTA – PREÇO','CLÁUSULA SEXTA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 6.913.974,36 (Seis milhões, novecentos e treze mil, novecentos e setenta e quatro reais e trinta e seis centavos), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
clause_of(c405_2024_norm_8_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_8_1,doc_ocs_405_2024,paragraphs([8])).
contract_provenance_page(c405_2024_norm_8_1,doc_ocs_405_2024,pages([3])).
document_unit_parent(c405_2024_norm_8_1,c405_2024_item_8).
contract_legal_relation(c405_2024_norm_8_1,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,pay_contracted_price,for_contracted_execution,general).
contract_action_target(c405_2024_norm_8_1,pay_contracted_price,contract_price).
instance_of(lm_c405_2024_norm_8_1,duty_to_act).
instance_of(lm_c405_2024_norm_8_1,sc_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_8_1,c405_2024_norm_8_1).
legal_moment_bearer(lm_c405_2024_norm_8_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c405_2024_norm_8_1,pay_contracted_price).
legal_moment_condition(lm_c405_2024_norm_8_1,for_contracted_execution).
legal_moment_part_of_agreement(lm_c405_2024_norm_8_1,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,9,'6.Parágrafo Primeiro','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
contract_source_location(doc_ocs_405_2024,9,[3]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_9,'CLÁUSULA SEXTA – PREÇO – Parágrafo Primeiro','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
clause_of(c405_2024_item_9,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_9,doc_ocs_405_2024,paragraphs([9])).
contract_provenance_page(c405_2024_item_9,doc_ocs_405_2024,pages([3])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_9_1,'CLÁUSULA SEXTA – PREÇO – Parágrafo Primeiro','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
clause_of(c405_2024_norm_9_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_9_1,doc_ocs_405_2024,paragraphs([9])).
contract_provenance_page(c405_2024_norm_9_1,doc_ocs_405_2024,pages([3])).
document_unit_parent(c405_2024_norm_9_1,c405_2024_item_9).
contract_legal_relation(c405_2024_norm_9_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,bear_execution_costs,none,general).
contract_action_target(c405_2024_norm_9_1,bear_execution_costs,contract_price).
instance_of(lm_c405_2024_norm_9_1,duty_to_act).
instance_of(lm_c405_2024_norm_9_1,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_9_1,c405_2024_norm_9_1).
legal_moment_bearer(lm_c405_2024_norm_9_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_9_1,bear_execution_costs).
legal_moment_condition(lm_c405_2024_norm_9_1,none).
legal_moment_part_of_agreement(lm_c405_2024_norm_9_1,contrato_ocs_405_2024).
legal_relation_instance(c405_2024_norm_9_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,bear_execution_costs).
contract_source_unit(doc_ocs_405_2024,10,'6.Parágrafo Segundo','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
contract_source_location(doc_ocs_405_2024,10,[3]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_10,'CLÁUSULA SEXTA – PREÇO – Parágrafo Segundo','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
clause_of(c405_2024_item_10,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_10,doc_ocs_405_2024,paragraphs([10])).
contract_provenance_page(c405_2024_item_10,doc_ocs_405_2024,pages([3])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_10_1,'CLÁUSULA SEXTA – PREÇO – Parágrafo Segundo','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
clause_of(c405_2024_norm_10_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_10_1,doc_ocs_405_2024,paragraphs([10])).
contract_provenance_page(c405_2024_norm_10_1,doc_ocs_405_2024,pages([3])).
document_unit_parent(c405_2024_norm_10_1,c405_2024_item_10).
contract_legal_relation(c405_2024_norm_10_1,power,banco_nacional_de_desenvolvimento_economico_e_social_bndes,reduce_price_proportionally,if_partial_execution_and_acceptance,general).
contract_action_target(c405_2024_norm_10_1,reduce_price_proportionally,contract_price).
instance_of(lm_c405_2024_norm_10_1,power).
instance_of(lm_c405_2024_norm_10_1,sc_entitlement).
legal_moment_source(lm_c405_2024_norm_10_1,c405_2024_norm_10_1).
legal_moment_bearer(lm_c405_2024_norm_10_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c405_2024_norm_10_1,reduce_price_proportionally).
legal_moment_condition(lm_c405_2024_norm_10_1,if_partial_execution_and_acceptance).
legal_moment_part_of_agreement(lm_c405_2024_norm_10_1,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,11,'6.Parágrafo Terceiro','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
contract_source_location(doc_ocs_405_2024,11,[3]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_11,'CLÁUSULA SEXTA – PREÇO – Parágrafo Terceiro','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
clause_of(c405_2024_item_11,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_11,doc_ocs_405_2024,paragraphs([11])).
contract_provenance_page(c405_2024_item_11,doc_ocs_405_2024,pages([3])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_11_1,'CLÁUSULA SEXTA – PREÇO – Parágrafo Terceiro','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
clause_of(c405_2024_norm_11_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_11_1,doc_ocs_405_2024,paragraphs([11])).
contract_provenance_page(c405_2024_norm_11_1,doc_ocs_405_2024,pages([3])).
document_unit_parent(c405_2024_norm_11_1,c405_2024_item_11).
contract_legal_relation(c405_2024_norm_11_1,no_right_to_action,amm_tecnologia_e_servicos_de_informatica_sa,demand_indemnity_for_unused_volume,if_total_object_not_requested,general).
contract_action_target(c405_2024_norm_11_1,demand_indemnity_for_unused_volume,contract_price).
instance_of(lm_c405_2024_norm_11_1,no_right_to_action).
instance_of(lm_c405_2024_norm_11_1,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_11_1,c405_2024_norm_11_1).
legal_moment_bearer(lm_c405_2024_norm_11_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_11_1,demand_indemnity_for_unused_volume).
legal_moment_condition(lm_c405_2024_norm_11_1,if_total_object_not_requested).
legal_moment_part_of_agreement(lm_c405_2024_norm_11_1,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,12,'6.Parágrafo Quarto','Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
contract_source_location(doc_ocs_405_2024,12,[3]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_12,'CLÁUSULA SEXTA – PREÇO – Parágrafo Quarto','Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
clause_of(c405_2024_item_12,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_12,doc_ocs_405_2024,paragraphs([12])).
contract_provenance_page(c405_2024_item_12,doc_ocs_405_2024,pages([3])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_12_1,'CLÁUSULA SEXTA – PREÇO – Parágrafo Quarto','Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
clause_of(c405_2024_norm_12_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_12_1,doc_ocs_405_2024,paragraphs([12])).
contract_provenance_page(c405_2024_norm_12_1,doc_ocs_405_2024,pages([3])).
document_unit_parent(c405_2024_norm_12_1,c405_2024_item_12).
contract_legal_relation(c405_2024_norm_12_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,bear_proposal_quantity_errors,if_proposal_quantities_insufficient,general).
contract_action_target(c405_2024_norm_12_1,bear_proposal_quantity_errors,contract_price).
instance_of(lm_c405_2024_norm_12_1,duty_to_act).
instance_of(lm_c405_2024_norm_12_1,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_12_1,c405_2024_norm_12_1).
legal_moment_bearer(lm_c405_2024_norm_12_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_12_1,bear_proposal_quantity_errors).
legal_moment_condition(lm_c405_2024_norm_12_1,if_proposal_quantities_insufficient).
legal_moment_part_of_agreement(lm_c405_2024_norm_12_1,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,13,'7.cap','CLÁUSULA SÉTIMA – PAGAMENTO O BNDES efetuará o pagamento referente ao objeto deste Contrato, antecipadamente de forma anual, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido emitido o Termo de Recebimento Definitivo, conforme o disposto no Anexo I (Termo de Referência) deste Instrumento.').
contract_source_location(doc_ocs_405_2024,13,[3]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_13,'CLÁUSULA SÉTIMA – PAGAMENTO','CLÁUSULA SÉTIMA – PAGAMENTO O BNDES efetuará o pagamento referente ao objeto deste Contrato, antecipadamente de forma anual, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido emitido o Termo de Recebimento Definitivo, conforme o disposto no Anexo I (Termo de Referência) deste Instrumento.').
clause_of(c405_2024_item_13,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_13,doc_ocs_405_2024,paragraphs([13])).
contract_provenance_page(c405_2024_item_13,doc_ocs_405_2024,pages([3])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_13_1,'CLÁUSULA SÉTIMA – PAGAMENTO','CLÁUSULA SÉTIMA – PAGAMENTO O BNDES efetuará o pagamento referente ao objeto deste Contrato, antecipadamente de forma anual, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido emitido o Termo de Recebimento Definitivo, conforme o disposto no Anexo I (Termo de Referência) deste Instrumento.').
clause_of(c405_2024_norm_13_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_13_1,doc_ocs_405_2024,paragraphs([13])).
contract_provenance_page(c405_2024_norm_13_1,doc_ocs_405_2024,pages([3])).
document_unit_parent(c405_2024_norm_13_1,c405_2024_item_13).
contract_legal_relation(c405_2024_norm_13_1,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,pay_invoice,after_contract_manager_attestation,general).
contract_action_target(c405_2024_norm_13_1,pay_invoice,contract_payment).
instance_of(lm_c405_2024_norm_13_1,duty_to_act).
instance_of(lm_c405_2024_norm_13_1,sc_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_13_1,c405_2024_norm_13_1).
legal_moment_bearer(lm_c405_2024_norm_13_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c405_2024_norm_13_1,pay_invoice).
legal_moment_condition(lm_c405_2024_norm_13_1,after_contract_manager_attestation).
legal_moment_part_of_agreement(lm_c405_2024_norm_13_1,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,14,'7.Parágrafo Primeiro','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
contract_source_location(doc_ocs_405_2024,14,[4]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_14,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Primeiro','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
clause_of(c405_2024_item_14,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_14,doc_ocs_405_2024,paragraphs([14])).
contract_provenance_page(c405_2024_item_14,doc_ocs_405_2024,pages([4])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_14_1,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Primeiro','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
clause_of(c405_2024_norm_14_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_14_1,doc_ocs_405_2024,paragraphs([14])).
contract_provenance_page(c405_2024_norm_14_1,doc_ocs_405_2024,pages([4])).
document_unit_parent(c405_2024_norm_14_1,c405_2024_item_14).
contract_legal_relation(c405_2024_norm_14_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,submit_invoice_within_fiscal_deadline,monthly,general).
contract_action_target(c405_2024_norm_14_1,submit_invoice_within_fiscal_deadline,invoice).
instance_of(lm_c405_2024_norm_14_1,duty_to_act).
instance_of(lm_c405_2024_norm_14_1,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_14_1,c405_2024_norm_14_1).
legal_moment_bearer(lm_c405_2024_norm_14_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_14_1,submit_invoice_within_fiscal_deadline).
legal_moment_condition(lm_c405_2024_norm_14_1,monthly).
legal_moment_part_of_agreement(lm_c405_2024_norm_14_1,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,15,'7.Parágrafo Segundo','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
contract_source_location(doc_ocs_405_2024,15,[4]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_15,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Segundo','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
clause_of(c405_2024_item_15,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_15,doc_ocs_405_2024,paragraphs([15])).
contract_provenance_page(c405_2024_item_15,doc_ocs_405_2024,pages([4])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_15_1,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Segundo','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
clause_of(c405_2024_norm_15_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_15_1,doc_ocs_405_2024,paragraphs([15])).
contract_provenance_page(c405_2024_norm_15_1,doc_ocs_405_2024,pages([4])).
document_unit_parent(c405_2024_norm_15_1,c405_2024_item_15).
contract_legal_relation(c405_2024_norm_15_1,power,banco_nacional_de_desenvolvimento_economico_e_social_bndes,reject_late_invoice_or_recover_tax_penalty,if_late_invoice,general).
contract_action_target(c405_2024_norm_15_1,reject_late_invoice_or_recover_tax_penalty,invoice).
instance_of(lm_c405_2024_norm_15_1,power).
instance_of(lm_c405_2024_norm_15_1,sc_entitlement).
legal_moment_source(lm_c405_2024_norm_15_1,c405_2024_norm_15_1).
legal_moment_bearer(lm_c405_2024_norm_15_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c405_2024_norm_15_1,reject_late_invoice_or_recover_tax_penalty).
legal_moment_condition(lm_c405_2024_norm_15_1,if_late_invoice).
legal_moment_part_of_agreement(lm_c405_2024_norm_15_1,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,16,'7.Parágrafo Terceiro','Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
contract_source_location(doc_ocs_405_2024,16,[4]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_16,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Terceiro','Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
clause_of(c405_2024_item_16,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_16,doc_ocs_405_2024,paragraphs([16])).
contract_provenance_page(c405_2024_item_16,doc_ocs_405_2024,pages([4])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_16_1,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Terceiro','Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
clause_of(c405_2024_norm_16_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_16_1,doc_ocs_405_2024,paragraphs([16])).
contract_provenance_page(c405_2024_norm_16_1,doc_ocs_405_2024,pages([4])).
document_unit_parent(c405_2024_norm_16_1,c405_2024_item_16).
contract_legal_relation(c405_2024_norm_16_1,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,pay_after_definitive_acceptance,if_acceptance_after_invoice_submission,general).
contract_action_target(c405_2024_norm_16_1,pay_after_definitive_acceptance,invoice).
instance_of(lm_c405_2024_norm_16_1,duty_to_act).
instance_of(lm_c405_2024_norm_16_1,sc_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_16_1,c405_2024_norm_16_1).
legal_moment_bearer(lm_c405_2024_norm_16_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c405_2024_norm_16_1,pay_after_definitive_acceptance).
legal_moment_condition(lm_c405_2024_norm_16_1,if_acceptance_after_invoice_submission).
legal_moment_part_of_agreement(lm_c405_2024_norm_16_1,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,17,'7.Parágrafo Quarto','Parágrafo Quarto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
contract_source_location(doc_ocs_405_2024,17,[4]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_17,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Quarto','Parágrafo Quarto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
clause_of(c405_2024_item_17,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_17,doc_ocs_405_2024,paragraphs([17])).
contract_provenance_page(c405_2024_item_17,doc_ocs_405_2024,pages([4])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_17_1,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Quarto','Parágrafo Quarto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
clause_of(c405_2024_norm_17_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_17_1,doc_ocs_405_2024,paragraphs([17])).
contract_provenance_page(c405_2024_norm_17_1,doc_ocs_405_2024,pages([4])).
document_unit_parent(c405_2024_norm_17_1,c405_2024_item_17).
contract_legal_relation(c405_2024_norm_17_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,submit_invoice_to_customer_protocol,none,general).
contract_action_target(c405_2024_norm_17_1,submit_invoice_to_customer_protocol,invoice).
instance_of(lm_c405_2024_norm_17_1,duty_to_act).
instance_of(lm_c405_2024_norm_17_1,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_17_1,c405_2024_norm_17_1).
legal_moment_bearer(lm_c405_2024_norm_17_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_17_1,submit_invoice_to_customer_protocol).
legal_moment_condition(lm_c405_2024_norm_17_1,none).
legal_moment_part_of_agreement(lm_c405_2024_norm_17_1,contrato_ocs_405_2024).
legal_relation_instance(c405_2024_norm_17_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,submit_invoice_to_customer_protocol).
contract_source_unit(doc_ocs_405_2024,18,'7.Parágrafo Quinto','Parágrafo Quinto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
contract_source_location(doc_ocs_405_2024,18,[4]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_18,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Quinto','Parágrafo Quinto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
clause_of(c405_2024_item_18,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_18,doc_ocs_405_2024,paragraphs([18])).
contract_provenance_page(c405_2024_item_18,doc_ocs_405_2024,pages([4])).
contract_source_unit(doc_ocs_405_2024,19,'7.Parágrafo Quinto.I.','I. número da Ordem de Compra/Serviço – OCS;').
contract_source_location(doc_ocs_405_2024,19,[4]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_19,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Quinto – I.','I. número da Ordem de Compra/Serviço – OCS;').
clause_of(c405_2024_item_19,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_19,doc_ocs_405_2024,paragraphs([19])).
contract_provenance_page(c405_2024_item_19,doc_ocs_405_2024,pages([4])).
contract_source_unit(doc_ocs_405_2024,20,'7.Parágrafo Quinto.II.','II. número SAP do Contrato;').
contract_source_location(doc_ocs_405_2024,20,[4]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_20,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Quinto – II.','II. número SAP do Contrato;').
clause_of(c405_2024_item_20,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_20,doc_ocs_405_2024,paragraphs([20])).
contract_provenance_page(c405_2024_item_20,doc_ocs_405_2024,pages([4])).
contract_source_unit(doc_ocs_405_2024,21,'7.Parágrafo Quinto.III.','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
contract_source_location(doc_ocs_405_2024,21,[4]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_21,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Quinto – III.','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
clause_of(c405_2024_item_21,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_21,doc_ocs_405_2024,paragraphs([21])).
contract_provenance_page(c405_2024_item_21,doc_ocs_405_2024,pages([4])).
contract_source_unit(doc_ocs_405_2024,22,'7.Parágrafo Quinto.IV.','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
contract_source_location(doc_ocs_405_2024,22,[4]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_22,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Quinto – IV.','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
clause_of(c405_2024_item_22,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_22,doc_ocs_405_2024,paragraphs([22])).
contract_provenance_page(c405_2024_item_22,doc_ocs_405_2024,pages([4])).
contract_source_unit(doc_ocs_405_2024,23,'7.Parágrafo Quinto.V.','V. descrição detalhada do objeto executado e dos respectivos valores;').
contract_source_location(doc_ocs_405_2024,23,[5]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_23,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Quinto – V.','V. descrição detalhada do objeto executado e dos respectivos valores;').
clause_of(c405_2024_item_23,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_23,doc_ocs_405_2024,paragraphs([23])).
contract_provenance_page(c405_2024_item_23,doc_ocs_405_2024,pages([5])).
contract_source_unit(doc_ocs_405_2024,24,'7.Parágrafo Quinto.VI.','VI. período de referência da execução do objeto;').
contract_source_location(doc_ocs_405_2024,24,[5]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_24,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Quinto – VI.','VI. período de referência da execução do objeto;').
clause_of(c405_2024_item_24,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_24,doc_ocs_405_2024,paragraphs([24])).
contract_provenance_page(c405_2024_item_24,doc_ocs_405_2024,pages([5])).
contract_source_unit(doc_ocs_405_2024,25,'7.Parágrafo Quinto.VII.','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
contract_source_location(doc_ocs_405_2024,25,[5]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_25,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Quinto – VII.','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
clause_of(c405_2024_item_25,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_25,doc_ocs_405_2024,paragraphs([25])).
contract_provenance_page(c405_2024_item_25,doc_ocs_405_2024,pages([5])).
contract_source_unit(doc_ocs_405_2024,26,'7.Parágrafo Quinto.VIII.','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
contract_source_location(doc_ocs_405_2024,26,[5]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_26,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Quinto – VIII.','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
clause_of(c405_2024_item_26,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_26,doc_ocs_405_2024,paragraphs([26])).
contract_provenance_page(c405_2024_item_26,doc_ocs_405_2024,pages([5])).
contract_source_unit(doc_ocs_405_2024,27,'7.Parágrafo Quinto.IX.','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
contract_source_location(doc_ocs_405_2024,27,[5]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_27,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Quinto – IX.','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
clause_of(c405_2024_item_27,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_27,doc_ocs_405_2024,paragraphs([27])).
contract_provenance_page(c405_2024_item_27,doc_ocs_405_2024,pages([5])).
contract_source_unit(doc_ocs_405_2024,28,'7.Parágrafo Quinto.X.','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
contract_source_location(doc_ocs_405_2024,28,[5]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_28,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Quinto – X.','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
clause_of(c405_2024_item_28,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_28,doc_ocs_405_2024,paragraphs([28])).
contract_provenance_page(c405_2024_item_28,doc_ocs_405_2024,pages([5])).
contract_source_unit(doc_ocs_405_2024,29,'7.Parágrafo Quinto.XI.','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
contract_source_location(doc_ocs_405_2024,29,[5]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_29,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Quinto – XI.','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
clause_of(c405_2024_item_29,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_29,doc_ocs_405_2024,paragraphs([29])).
contract_provenance_page(c405_2024_item_29,doc_ocs_405_2024,pages([5])).
contract_source_unit(doc_ocs_405_2024,30,'7.Parágrafo Quinto.XII.','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
contract_source_location(doc_ocs_405_2024,30,[5]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_30,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Quinto – XII.','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
clause_of(c405_2024_item_30,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_30,doc_ocs_405_2024,paragraphs([30])).
contract_provenance_page(c405_2024_item_30,doc_ocs_405_2024,pages([5])).
contract_source_unit(doc_ocs_405_2024,31,'7.Parágrafo Quinto.XIII.','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
contract_source_location(doc_ocs_405_2024,31,[5]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_31,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Quinto – XIII.','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
clause_of(c405_2024_item_31,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_31,doc_ocs_405_2024,paragraphs([31])).
contract_provenance_page(c405_2024_item_31,doc_ocs_405_2024,pages([5])).
contract_source_unit(doc_ocs_405_2024,32,'7.Parágrafo Quinto.XIV.','XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
contract_source_location(doc_ocs_405_2024,32,[5]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_32,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Quinto – XIV.','XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
clause_of(c405_2024_item_32,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_32,doc_ocs_405_2024,paragraphs([32])).
contract_provenance_page(c405_2024_item_32,doc_ocs_405_2024,pages([5])).
contract_source_unit(doc_ocs_405_2024,33,'7.Parágrafo Quinto.XV.','XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
contract_source_location(doc_ocs_405_2024,33,[5]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_33,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Quinto – XV.','XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
clause_of(c405_2024_item_33,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_33,doc_ocs_405_2024,paragraphs([33])).
contract_provenance_page(c405_2024_item_33,doc_ocs_405_2024,pages([5])).
contract_source_unit(doc_ocs_405_2024,34,'7.Parágrafo Sexto','Parágrafo Sexto Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
contract_source_location(doc_ocs_405_2024,34,[5]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_34,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Sexto','Parágrafo Sexto Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
clause_of(c405_2024_item_34,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_34,doc_ocs_405_2024,paragraphs([34])).
contract_provenance_page(c405_2024_item_34,doc_ocs_405_2024,pages([5])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_34_1,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Sexto','Parágrafo Sexto Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
clause_of(c405_2024_norm_34_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_34_1,doc_ocs_405_2024,paragraphs([34])).
contract_provenance_page(c405_2024_norm_34_1,doc_ocs_405_2024,pages([5])).
document_unit_parent(c405_2024_norm_34_1,c405_2024_item_34).
contract_legal_relation(c405_2024_norm_34_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,supply_tax_benefit_proof,if_tax_benefit_or_exemption,general).
contract_action_target(c405_2024_norm_34_1,supply_tax_benefit_proof,tax_documentation).
instance_of(lm_c405_2024_norm_34_1,duty_to_act).
instance_of(lm_c405_2024_norm_34_1,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_34_1,c405_2024_norm_34_1).
legal_moment_bearer(lm_c405_2024_norm_34_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_34_1,supply_tax_benefit_proof).
legal_moment_condition(lm_c405_2024_norm_34_1,if_tax_benefit_or_exemption).
legal_moment_part_of_agreement(lm_c405_2024_norm_34_1,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,35,'7.Parágrafo Sétimo','Parágrafo Sétimo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
contract_source_location(doc_ocs_405_2024,35,[5,6]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_35,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Sétimo','Parágrafo Sétimo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
clause_of(c405_2024_item_35,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_35,doc_ocs_405_2024,paragraphs([35])).
contract_provenance_page(c405_2024_item_35,doc_ocs_405_2024,pages([5,6])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_35_1,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Sétimo','Parágrafo Sétimo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
clause_of(c405_2024_norm_35_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_35_1,doc_ocs_405_2024,paragraphs([35])).
contract_provenance_page(c405_2024_norm_35_1,doc_ocs_405_2024,pages([5,6])).
document_unit_parent(c405_2024_norm_35_1,c405_2024_item_35).
contract_legal_relation(c405_2024_norm_35_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,register_with_customer_municipal_tax_authority,if_different_municipality_and_no_exception,general).
contract_action_target(c405_2024_norm_35_1,register_with_customer_municipal_tax_authority,tax_registration).
instance_of(lm_c405_2024_norm_35_1,duty_to_act).
instance_of(lm_c405_2024_norm_35_1,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_35_1,c405_2024_norm_35_1).
legal_moment_bearer(lm_c405_2024_norm_35_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_35_1,register_with_customer_municipal_tax_authority).
legal_moment_condition(lm_c405_2024_norm_35_1,if_different_municipality_and_no_exception).
legal_moment_part_of_agreement(lm_c405_2024_norm_35_1,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,36,'7.Parágrafo Oitavo','Parágrafo Oitavo O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
contract_source_location(doc_ocs_405_2024,36,[6]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_36,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Oitavo','Parágrafo Oitavo O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
clause_of(c405_2024_item_36,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_36,doc_ocs_405_2024,paragraphs([36])).
contract_provenance_page(c405_2024_item_36,doc_ocs_405_2024,pages([6])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_36_1,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Oitavo','Parágrafo Oitavo O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
clause_of(c405_2024_norm_36_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_36_1,doc_ocs_405_2024,paragraphs([36])).
contract_provenance_page(c405_2024_norm_36_1,doc_ocs_405_2024,pages([6])).
document_unit_parent(c405_2024_norm_36_1,c405_2024_item_36).
contract_legal_relation(c405_2024_norm_36_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,comply_with_invoice_tax_regulations,none,general).
contract_action_target(c405_2024_norm_36_1,comply_with_invoice_tax_regulations,invoice).
instance_of(lm_c405_2024_norm_36_1,duty_to_act).
instance_of(lm_c405_2024_norm_36_1,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_36_1,c405_2024_norm_36_1).
legal_moment_bearer(lm_c405_2024_norm_36_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_36_1,comply_with_invoice_tax_regulations).
legal_moment_condition(lm_c405_2024_norm_36_1,none).
legal_moment_part_of_agreement(lm_c405_2024_norm_36_1,contrato_ocs_405_2024).
legal_relation_instance(c405_2024_norm_36_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,comply_with_invoice_tax_regulations).
contract_source_unit(doc_ocs_405_2024,37,'7.Parágrafo Nono','Parágrafo Nono Ao documento fiscal ou equivalente legal deverão ser anexados:').
contract_source_location(doc_ocs_405_2024,37,[6]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_37,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Nono','Parágrafo Nono Ao documento fiscal ou equivalente legal deverão ser anexados:').
clause_of(c405_2024_item_37,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_37,doc_ocs_405_2024,paragraphs([37])).
contract_provenance_page(c405_2024_item_37,doc_ocs_405_2024,pages([6])).
contract_source_unit(doc_ocs_405_2024,38,'7.Parágrafo Nono.I.','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
contract_source_location(doc_ocs_405_2024,38,[6]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_38,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Nono – I.','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
clause_of(c405_2024_item_38,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_38,doc_ocs_405_2024,paragraphs([38])).
contract_provenance_page(c405_2024_item_38,doc_ocs_405_2024,pages([6])).
contract_source_unit(doc_ocs_405_2024,39,'7.Parágrafo Nono.II.','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
contract_source_location(doc_ocs_405_2024,39,[6]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_39,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Nono – II.','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
clause_of(c405_2024_item_39,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_39,doc_ocs_405_2024,paragraphs([39])).
contract_provenance_page(c405_2024_item_39,doc_ocs_405_2024,pages([6])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_39_1,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Nono – II.','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
clause_of(c405_2024_norm_39_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_39_1,doc_ocs_405_2024,paragraphs([39])).
contract_provenance_page(c405_2024_norm_39_1,doc_ocs_405_2024,pages([6])).
document_unit_parent(c405_2024_norm_39_1,c405_2024_item_39).
contract_legal_relation(c405_2024_norm_39_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,attach_simples_nacional_proof,if_applicable,general).
contract_action_target(c405_2024_norm_39_1,attach_simples_nacional_proof,invoice).
instance_of(lm_c405_2024_norm_39_1,duty_to_act).
instance_of(lm_c405_2024_norm_39_1,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_39_1,c405_2024_norm_39_1).
legal_moment_bearer(lm_c405_2024_norm_39_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_39_1,attach_simples_nacional_proof).
legal_moment_condition(lm_c405_2024_norm_39_1,if_applicable).
legal_moment_part_of_agreement(lm_c405_2024_norm_39_1,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,40,'7.Parágrafo Nono.III.','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
contract_source_location(doc_ocs_405_2024,40,[6]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_40,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Nono – III.','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
clause_of(c405_2024_item_40,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_40,doc_ocs_405_2024,paragraphs([40])).
contract_provenance_page(c405_2024_item_40,doc_ocs_405_2024,pages([6])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_40_1,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Nono – III.','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
clause_of(c405_2024_norm_40_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_40_1,doc_ocs_405_2024,paragraphs([40])).
contract_provenance_page(c405_2024_norm_40_1,doc_ocs_405_2024,pages([6])).
document_unit_parent(c405_2024_norm_40_1,c405_2024_item_40).
contract_legal_relation(c405_2024_norm_40_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,attach_tax_exemption_proof,if_applicable,general).
contract_action_target(c405_2024_norm_40_1,attach_tax_exemption_proof,invoice).
instance_of(lm_c405_2024_norm_40_1,duty_to_act).
instance_of(lm_c405_2024_norm_40_1,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_40_1,c405_2024_norm_40_1).
legal_moment_bearer(lm_c405_2024_norm_40_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_40_1,attach_tax_exemption_proof).
legal_moment_condition(lm_c405_2024_norm_40_1,if_applicable).
legal_moment_part_of_agreement(lm_c405_2024_norm_40_1,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,41,'7.Parágrafo Nono.IV.','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado.').
contract_source_location(doc_ocs_405_2024,41,[6]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_41,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Nono – IV.','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado.').
clause_of(c405_2024_item_41,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_41,doc_ocs_405_2024,paragraphs([41])).
contract_provenance_page(c405_2024_item_41,doc_ocs_405_2024,pages([6])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_41_1,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Nono – IV.','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado.').
clause_of(c405_2024_norm_41_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_41_1,doc_ocs_405_2024,paragraphs([41])).
contract_provenance_page(c405_2024_norm_41_1,doc_ocs_405_2024,pages([6])).
document_unit_parent(c405_2024_norm_41_1,c405_2024_item_41).
contract_legal_relation(c405_2024_norm_41_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,attach_additional_requested_payment_documents,if_requested,general).
contract_action_target(c405_2024_norm_41_1,attach_additional_requested_payment_documents,invoice).
instance_of(lm_c405_2024_norm_41_1,duty_to_act).
instance_of(lm_c405_2024_norm_41_1,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_41_1,c405_2024_norm_41_1).
legal_moment_bearer(lm_c405_2024_norm_41_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_41_1,attach_additional_requested_payment_documents).
legal_moment_condition(lm_c405_2024_norm_41_1,if_requested).
legal_moment_part_of_agreement(lm_c405_2024_norm_41_1,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,42,'7.Parágrafo Décimo','Parágrafo Décimo Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
contract_source_location(doc_ocs_405_2024,42,[6]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_42,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Décimo','Parágrafo Décimo Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
clause_of(c405_2024_item_42,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_42,doc_ocs_405_2024,paragraphs([42])).
contract_provenance_page(c405_2024_item_42,doc_ocs_405_2024,pages([6])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_42_1,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Décimo','Parágrafo Décimo Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
clause_of(c405_2024_norm_42_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_42_1,doc_ocs_405_2024,paragraphs([42])).
contract_provenance_page(c405_2024_norm_42_1,doc_ocs_405_2024,pages([6])).
document_unit_parent(c405_2024_norm_42_1,c405_2024_item_42).
contract_legal_relation(c405_2024_norm_42_1,power,banco_nacional_de_desenvolvimento_economico_e_social_bndes,return_invoice_or_request_correction,if_divergence,general).
contract_action_target(c405_2024_norm_42_1,return_invoice_or_request_correction,invoice).
instance_of(lm_c405_2024_norm_42_1,power).
instance_of(lm_c405_2024_norm_42_1,sc_entitlement).
legal_moment_source(lm_c405_2024_norm_42_1,c405_2024_norm_42_1).
legal_moment_bearer(lm_c405_2024_norm_42_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c405_2024_norm_42_1,return_invoice_or_request_correction).
legal_moment_condition(lm_c405_2024_norm_42_1,if_divergence).
legal_moment_part_of_agreement(lm_c405_2024_norm_42_1,contrato_ocs_405_2024).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_42_2,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Décimo','Parágrafo Décimo Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
clause_of(c405_2024_norm_42_2,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_42_2,doc_ocs_405_2024,paragraphs([42])).
contract_provenance_page(c405_2024_norm_42_2,doc_ocs_405_2024,pages([6])).
document_unit_parent(c405_2024_norm_42_2,c405_2024_item_42).
contract_legal_relation(c405_2024_norm_42_2,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,correct_or_prove_disputed_invoice,if_divergence,general).
contract_action_target(c405_2024_norm_42_2,correct_or_prove_disputed_invoice,invoice).
instance_of(lm_c405_2024_norm_42_2,duty_to_act).
instance_of(lm_c405_2024_norm_42_2,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_42_2,c405_2024_norm_42_2).
legal_moment_bearer(lm_c405_2024_norm_42_2,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_42_2,correct_or_prove_disputed_invoice).
legal_moment_condition(lm_c405_2024_norm_42_2,if_divergence).
legal_moment_part_of_agreement(lm_c405_2024_norm_42_2,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,43,'7.Parágrafo Décimo Primeiro','Parágrafo Décimo Primeiro Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
contract_source_location(doc_ocs_405_2024,43,[6]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_43,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Décimo Primeiro','Parágrafo Décimo Primeiro Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
clause_of(c405_2024_item_43,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_43,doc_ocs_405_2024,paragraphs([43])).
contract_provenance_page(c405_2024_item_43,doc_ocs_405_2024,pages([6])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_43_1,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Décimo Primeiro','Parágrafo Décimo Primeiro Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
clause_of(c405_2024_norm_43_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_43_1,doc_ocs_405_2024,paragraphs([43])).
contract_provenance_page(c405_2024_norm_43_1,doc_ocs_405_2024,pages([6])).
document_unit_parent(c405_2024_norm_43_1,c405_2024_item_43).
contract_legal_relation(c405_2024_norm_43_1,permission_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,deduct_penalties_compensation_and_legal_obligations,if_amount_due,general).
contract_action_target(c405_2024_norm_43_1,deduct_penalties_compensation_and_legal_obligations,invoice).
instance_of(lm_c405_2024_norm_43_1,permission_to_act).
instance_of(lm_c405_2024_norm_43_1,sc_entitlement).
legal_moment_source(lm_c405_2024_norm_43_1,c405_2024_norm_43_1).
legal_moment_bearer(lm_c405_2024_norm_43_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c405_2024_norm_43_1,deduct_penalties_compensation_and_legal_obligations).
legal_moment_condition(lm_c405_2024_norm_43_1,if_amount_due).
legal_moment_part_of_agreement(lm_c405_2024_norm_43_1,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,44,'7.Parágrafo Décimo Segundo','Parágrafo Décimo Segundo Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
contract_source_location(doc_ocs_405_2024,44,[6]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_44,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Décimo Segundo','Parágrafo Décimo Segundo Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
clause_of(c405_2024_item_44,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_44,doc_ocs_405_2024,paragraphs([44])).
contract_provenance_page(c405_2024_item_44,doc_ocs_405_2024,pages([6])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_44_1,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Décimo Segundo','Parágrafo Décimo Segundo Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
clause_of(c405_2024_norm_44_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_44_1,doc_ocs_405_2024,paragraphs([44])).
contract_provenance_page(c405_2024_norm_44_1,doc_ocs_405_2024,pages([6])).
document_unit_parent(c405_2024_norm_44_1,c405_2024_item_44).
contract_legal_relation(c405_2024_norm_44_1,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,pay_default_interest,if_late_payment_not_due_to_provider,general).
contract_action_target(c405_2024_norm_44_1,pay_default_interest,invoice).
instance_of(lm_c405_2024_norm_44_1,duty_to_act).
instance_of(lm_c405_2024_norm_44_1,sc_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_44_1,c405_2024_norm_44_1).
legal_moment_bearer(lm_c405_2024_norm_44_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c405_2024_norm_44_1,pay_default_interest).
legal_moment_condition(lm_c405_2024_norm_44_1,if_late_payment_not_due_to_provider).
legal_moment_part_of_agreement(lm_c405_2024_norm_44_1,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,45,'7.Parágrafo Décimo Terceiro','Parágrafo Décimo Terceiro No caso de inadimplemento total ou parcial do presente Contrato, o BNDES enviará e- mail ao CONTRATADO, solicitando, conforme o caso, a devolução total ou proporcional dos valores antecipados, que deverá ocorrer no prazo de até 10 (dez) dias corridos, contados da data da solicitação, sob pena de pagamento de multa de 1% (um por cento) sobre os valores antecipados, por dia de atraso, até o limite de 30 % (trinta por cento).').
contract_source_location(doc_ocs_405_2024,45,[7]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_45,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Décimo Terceiro','Parágrafo Décimo Terceiro No caso de inadimplemento total ou parcial do presente Contrato, o BNDES enviará e- mail ao CONTRATADO, solicitando, conforme o caso, a devolução total ou proporcional dos valores antecipados, que deverá ocorrer no prazo de até 10 (dez) dias corridos, contados da data da solicitação, sob pena de pagamento de multa de 1% (um por cento) sobre os valores antecipados, por dia de atraso, até o limite de 30 % (trinta por cento).').
clause_of(c405_2024_item_45,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_45,doc_ocs_405_2024,paragraphs([45])).
contract_provenance_page(c405_2024_item_45,doc_ocs_405_2024,pages([7])).
contract_source_unit(doc_ocs_405_2024,46,'7.Parágrafo Décimo Quarto','Parágrafo Décimo Quarto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
contract_source_location(doc_ocs_405_2024,46,[7]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_46,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Décimo Quarto','Parágrafo Décimo Quarto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
clause_of(c405_2024_item_46,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_46,doc_ocs_405_2024,paragraphs([46])).
contract_provenance_page(c405_2024_item_46,doc_ocs_405_2024,pages([7])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_46_1,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Décimo Quarto','Parágrafo Décimo Quarto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
clause_of(c405_2024_norm_46_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_46_1,doc_ocs_405_2024,paragraphs([46])).
contract_provenance_page(c405_2024_norm_46_1,doc_ocs_405_2024,pages([7])).
document_unit_parent(c405_2024_norm_46_1,c405_2024_item_46).
contract_legal_relation(c405_2024_norm_46_1,right_to_action,banco_nacional_de_desenvolvimento_economico_e_social_bndes,deduct_duplicate_or_excess_payments,if_overpayment,general).
contract_action_target(c405_2024_norm_46_1,deduct_duplicate_or_excess_payments,invoice).
instance_of(lm_c405_2024_norm_46_1,right_to_action).
instance_of(lm_c405_2024_norm_46_1,sc_entitlement).
legal_moment_source(lm_c405_2024_norm_46_1,c405_2024_norm_46_1).
legal_moment_bearer(lm_c405_2024_norm_46_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c405_2024_norm_46_1,deduct_duplicate_or_excess_payments).
legal_moment_condition(lm_c405_2024_norm_46_1,if_overpayment).
legal_moment_part_of_agreement(lm_c405_2024_norm_46_1,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,47,'8.cap','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
contract_source_location(doc_ocs_405_2024,47,[7]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_47,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
clause_of(c405_2024_item_47,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_47,doc_ocs_405_2024,paragraphs([47])).
contract_provenance_page(c405_2024_item_47,doc_ocs_405_2024,pages([7])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_47_1,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
clause_of(c405_2024_norm_47_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_47_1,doc_ocs_405_2024,paragraphs([47])).
contract_provenance_page(c405_2024_norm_47_1,doc_ocs_405_2024,pages([7])).
document_unit_parent(c405_2024_norm_47_1,c405_2024_item_47).
contract_legal_relation(c405_2024_norm_47_1,right_to_action,amm_tecnologia_e_servicos_de_informatica_sa,maintain_economic_financial_balance,none,general).
contract_action_target(c405_2024_norm_47_1,maintain_economic_financial_balance,contract_price).
instance_of(lm_c405_2024_norm_47_1,right_to_action).
instance_of(lm_c405_2024_norm_47_1,hsp_entitlement).
legal_moment_source(lm_c405_2024_norm_47_1,c405_2024_norm_47_1).
legal_moment_bearer(lm_c405_2024_norm_47_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_47_1,maintain_economic_financial_balance).
legal_moment_condition(lm_c405_2024_norm_47_1,none).
legal_moment_part_of_agreement(lm_c405_2024_norm_47_1,contrato_ocs_405_2024).
legal_relation_instance(c405_2024_norm_47_1,right_to_action,amm_tecnologia_e_servicos_de_informatica_sa,maintain_economic_financial_balance).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_47_2,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
clause_of(c405_2024_norm_47_2,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_47_2,doc_ocs_405_2024,paragraphs([47])).
contract_provenance_page(c405_2024_norm_47_2,doc_ocs_405_2024,pages([7])).
document_unit_parent(c405_2024_norm_47_2,c405_2024_item_47).
contract_legal_relation(c405_2024_norm_47_2,right_to_action,banco_nacional_de_desenvolvimento_economico_e_social_bndes,maintain_economic_financial_balance,none,general).
contract_action_target(c405_2024_norm_47_2,maintain_economic_financial_balance,contract_price).
instance_of(lm_c405_2024_norm_47_2,right_to_action).
instance_of(lm_c405_2024_norm_47_2,sc_entitlement).
legal_moment_source(lm_c405_2024_norm_47_2,c405_2024_norm_47_2).
legal_moment_bearer(lm_c405_2024_norm_47_2,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c405_2024_norm_47_2,maintain_economic_financial_balance).
legal_moment_condition(lm_c405_2024_norm_47_2,none).
legal_moment_part_of_agreement(lm_c405_2024_norm_47_2,contrato_ocs_405_2024).
legal_relation_instance(c405_2024_norm_47_2,right_to_action,banco_nacional_de_desenvolvimento_economico_e_social_bndes,maintain_economic_financial_balance).
contract_source_unit(doc_ocs_405_2024,48,'8.Parágrafo Primeiro','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 07/11/2024, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação – ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento.').
contract_source_location(doc_ocs_405_2024,48,[7]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_48,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Primeiro','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 07/11/2024, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação – ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento.').
clause_of(c405_2024_item_48,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_48,doc_ocs_405_2024,paragraphs([48])).
contract_provenance_page(c405_2024_item_48,doc_ocs_405_2024,pages([7])).
contract_source_unit(doc_ocs_405_2024,49,'8.Parágrafo Segundo','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
contract_source_location(doc_ocs_405_2024,49,[7]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_49,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Segundo','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
clause_of(c405_2024_item_49,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_49,doc_ocs_405_2024,paragraphs([49])).
contract_provenance_page(c405_2024_item_49,doc_ocs_405_2024,pages([7])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_49_1,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Segundo','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
clause_of(c405_2024_norm_49_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_49_1,doc_ocs_405_2024,paragraphs([49])).
contract_provenance_page(c405_2024_norm_49_1,doc_ocs_405_2024,pages([7])).
document_unit_parent(c405_2024_norm_49_1,c405_2024_item_49).
contract_legal_relation(c405_2024_norm_49_1,permission_to_act,amm_tecnologia_e_servicos_de_informatica_sa,initiate_extraordinary_price_review,if_extraordinary_event_not_allocated_to_provider,general).
contract_action_target(c405_2024_norm_49_1,initiate_extraordinary_price_review,contract_price).
instance_of(lm_c405_2024_norm_49_1,permission_to_act).
instance_of(lm_c405_2024_norm_49_1,hsp_entitlement).
legal_moment_source(lm_c405_2024_norm_49_1,c405_2024_norm_49_1).
legal_moment_bearer(lm_c405_2024_norm_49_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_49_1,initiate_extraordinary_price_review).
legal_moment_condition(lm_c405_2024_norm_49_1,if_extraordinary_event_not_allocated_to_provider).
legal_moment_part_of_agreement(lm_c405_2024_norm_49_1,contrato_ocs_405_2024).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_49_2,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Segundo','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
clause_of(c405_2024_norm_49_2,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_49_2,doc_ocs_405_2024,paragraphs([49])).
contract_provenance_page(c405_2024_norm_49_2,doc_ocs_405_2024,pages([7])).
document_unit_parent(c405_2024_norm_49_2,c405_2024_item_49).
contract_legal_relation(c405_2024_norm_49_2,permission_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,initiate_extraordinary_price_review,if_extraordinary_event_not_allocated_to_provider,general).
contract_action_target(c405_2024_norm_49_2,initiate_extraordinary_price_review,contract_price).
instance_of(lm_c405_2024_norm_49_2,permission_to_act).
instance_of(lm_c405_2024_norm_49_2,sc_entitlement).
legal_moment_source(lm_c405_2024_norm_49_2,c405_2024_norm_49_2).
legal_moment_bearer(lm_c405_2024_norm_49_2,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c405_2024_norm_49_2,initiate_extraordinary_price_review).
legal_moment_condition(lm_c405_2024_norm_49_2,if_extraordinary_event_not_allocated_to_provider).
legal_moment_part_of_agreement(lm_c405_2024_norm_49_2,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,50,'8.Parágrafo Segundo.I.','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
contract_source_location(doc_ocs_405_2024,50,[8]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_50,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Segundo – I.','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
clause_of(c405_2024_item_50,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_50,doc_ocs_405_2024,paragraphs([50])).
contract_provenance_page(c405_2024_item_50,doc_ocs_405_2024,pages([8])).
contract_source_unit(doc_ocs_405_2024,51,'8.Parágrafo Segundo.II.','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
contract_source_location(doc_ocs_405_2024,51,[8]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_51,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Segundo – II.','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
clause_of(c405_2024_item_51,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_51,doc_ocs_405_2024,paragraphs([51])).
contract_provenance_page(c405_2024_item_51,doc_ocs_405_2024,pages([8])).
contract_source_unit(doc_ocs_405_2024,52,'8.Parágrafo Segundo.III.','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
contract_source_location(doc_ocs_405_2024,52,[8]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_52,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Segundo – III.','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
clause_of(c405_2024_item_52,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_52,doc_ocs_405_2024,paragraphs([52])).
contract_provenance_page(c405_2024_item_52,doc_ocs_405_2024,pages([8])).
contract_source_unit(doc_ocs_405_2024,53,'8.Parágrafo Terceiro','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
contract_source_location(doc_ocs_405_2024,53,[8]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_53,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Terceiro','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
clause_of(c405_2024_item_53,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_53,doc_ocs_405_2024,paragraphs([53])).
contract_provenance_page(c405_2024_item_53,doc_ocs_405_2024,pages([8])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_53_1,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Terceiro','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
clause_of(c405_2024_norm_53_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_53_1,doc_ocs_405_2024,paragraphs([53])).
contract_provenance_page(c405_2024_norm_53_1,doc_ocs_405_2024,pages([8])).
document_unit_parent(c405_2024_norm_53_1,c405_2024_item_53).
contract_legal_relation(c405_2024_norm_53_1,permission_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,convene_price_reduction_negotiation,if_market_price_reduction,general).
contract_action_target(c405_2024_norm_53_1,convene_price_reduction_negotiation,contract_price).
instance_of(lm_c405_2024_norm_53_1,permission_to_act).
instance_of(lm_c405_2024_norm_53_1,sc_entitlement).
legal_moment_source(lm_c405_2024_norm_53_1,c405_2024_norm_53_1).
legal_moment_bearer(lm_c405_2024_norm_53_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c405_2024_norm_53_1,convene_price_reduction_negotiation).
legal_moment_condition(lm_c405_2024_norm_53_1,if_market_price_reduction).
legal_moment_part_of_agreement(lm_c405_2024_norm_53_1,contrato_ocs_405_2024).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_53_2,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Terceiro','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
clause_of(c405_2024_norm_53_2,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_53_2,doc_ocs_405_2024,paragraphs([53])).
contract_provenance_page(c405_2024_norm_53_2,doc_ocs_405_2024,pages([8])).
document_unit_parent(c405_2024_norm_53_2,c405_2024_item_53).
contract_legal_relation(c405_2024_norm_53_2,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_price_negotiation_information,if_customer_requests,general).
contract_action_target(c405_2024_norm_53_2,provide_price_negotiation_information,contract_price).
instance_of(lm_c405_2024_norm_53_2,duty_to_act).
instance_of(lm_c405_2024_norm_53_2,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_53_2,c405_2024_norm_53_2).
legal_moment_bearer(lm_c405_2024_norm_53_2,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_53_2,provide_price_negotiation_information).
legal_moment_condition(lm_c405_2024_norm_53_2,if_customer_requests).
legal_moment_part_of_agreement(lm_c405_2024_norm_53_2,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,54,'8.Parágrafo Quarto','Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
contract_source_location(doc_ocs_405_2024,54,[8]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_54,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Quarto','Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
clause_of(c405_2024_item_54,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_54,doc_ocs_405_2024,paragraphs([54])).
contract_provenance_page(c405_2024_item_54,doc_ocs_405_2024,pages([8])).
contract_source_unit(doc_ocs_405_2024,55,'8.Parágrafo Quarto.I.','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
contract_source_location(doc_ocs_405_2024,55,[8]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_55,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Quarto – I.','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
clause_of(c405_2024_item_55,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_55,doc_ocs_405_2024,paragraphs([55])).
contract_provenance_page(c405_2024_item_55,doc_ocs_405_2024,pages([8])).
contract_source_unit(doc_ocs_405_2024,56,'8.Parágrafo Quarto.II.','II. caso a divulgação do índice de reajuste ocorra após o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar da data de divulgação do índice, para solicitar o reajuste de preços;').
contract_source_location(doc_ocs_405_2024,56,[8]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_56,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Quarto – II.','II. caso a divulgação do índice de reajuste ocorra após o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar da data de divulgação do índice, para solicitar o reajuste de preços;').
clause_of(c405_2024_item_56,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_56,doc_ocs_405_2024,paragraphs([56])).
contract_provenance_page(c405_2024_item_56,doc_ocs_405_2024,pages([8])).
contract_source_unit(doc_ocs_405_2024,57,'8.Parágrafo Quarto.III.','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
contract_source_location(doc_ocs_405_2024,57,[8]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_57,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Quarto – III.','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
clause_of(c405_2024_item_57,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_57,doc_ocs_405_2024,paragraphs([57])).
contract_provenance_page(c405_2024_item_57,doc_ocs_405_2024,pages([8])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_57_1,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Quarto – III.','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
clause_of(c405_2024_norm_57_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_57_1,doc_ocs_405_2024,paragraphs([57])).
contract_provenance_page(c405_2024_norm_57_1,doc_ocs_405_2024,pages([8])).
document_unit_parent(c405_2024_norm_57_1,c405_2024_item_57).
contract_legal_relation(c405_2024_norm_57_1,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,analyze_price_adjustment_request,within_sixty_days_after_request_and_proof,general).
contract_action_target(c405_2024_norm_57_1,analyze_price_adjustment_request,contract_price).
instance_of(lm_c405_2024_norm_57_1,duty_to_act).
instance_of(lm_c405_2024_norm_57_1,sc_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_57_1,c405_2024_norm_57_1).
legal_moment_bearer(lm_c405_2024_norm_57_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c405_2024_norm_57_1,analyze_price_adjustment_request).
legal_moment_condition(lm_c405_2024_norm_57_1,within_sixty_days_after_request_and_proof).
legal_moment_part_of_agreement(lm_c405_2024_norm_57_1,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,58,'8.Parágrafo Quarto.IV.','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
contract_source_location(doc_ocs_405_2024,58,[8]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_58,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Quarto – IV.','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
clause_of(c405_2024_item_58,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_58,doc_ocs_405_2024,paragraphs([58])).
contract_provenance_page(c405_2024_item_58,doc_ocs_405_2024,pages([8])).
contract_source_unit(doc_ocs_405_2024,59,'9.cap','CLÁUSULA NONA – MATRIZ DE RISCOS O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
contract_source_location(doc_ocs_405_2024,59,[9]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_59,'CLÁUSULA NONA – MATRIZ DE RISCOS','CLÁUSULA NONA – MATRIZ DE RISCOS O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
clause_of(c405_2024_item_59,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_59,doc_ocs_405_2024,paragraphs([59])).
contract_provenance_page(c405_2024_item_59,doc_ocs_405_2024,pages([9])).
contract_source_unit(doc_ocs_405_2024,60,'9.Parágrafo Primeiro','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
contract_source_location(doc_ocs_405_2024,60,[9]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_60,'CLÁUSULA NONA – MATRIZ DE RISCOS – Parágrafo Primeiro','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
clause_of(c405_2024_item_60,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_60,doc_ocs_405_2024,paragraphs([60])).
contract_provenance_page(c405_2024_item_60,doc_ocs_405_2024,pages([9])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_60_1,'CLÁUSULA NONA – MATRIZ DE RISCOS – Parágrafo Primeiro','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
clause_of(c405_2024_norm_60_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_60_1,doc_ocs_405_2024,paragraphs([60])).
contract_provenance_page(c405_2024_norm_60_1,doc_ocs_405_2024,pages([9])).
document_unit_parent(c405_2024_norm_60_1,c405_2024_item_60).
contract_legal_relation(c405_2024_norm_60_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,respect_price_adjustment_rules,none,general).
contract_action_target(c405_2024_norm_60_1,respect_price_adjustment_rules,contract_price).
instance_of(lm_c405_2024_norm_60_1,duty_to_act).
instance_of(lm_c405_2024_norm_60_1,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_60_1,c405_2024_norm_60_1).
legal_moment_bearer(lm_c405_2024_norm_60_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_60_1,respect_price_adjustment_rules).
legal_moment_condition(lm_c405_2024_norm_60_1,none).
legal_moment_part_of_agreement(lm_c405_2024_norm_60_1,contrato_ocs_405_2024).
legal_relation_instance(c405_2024_norm_60_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,respect_price_adjustment_rules).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_60_2,'CLÁUSULA NONA – MATRIZ DE RISCOS – Parágrafo Primeiro','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
clause_of(c405_2024_norm_60_2,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_60_2,doc_ocs_405_2024,paragraphs([60])).
contract_provenance_page(c405_2024_norm_60_2,doc_ocs_405_2024,pages([9])).
document_unit_parent(c405_2024_norm_60_2,c405_2024_item_60).
contract_legal_relation(c405_2024_norm_60_2,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,respect_price_adjustment_rules,none,general).
contract_action_target(c405_2024_norm_60_2,respect_price_adjustment_rules,contract_price).
instance_of(lm_c405_2024_norm_60_2,duty_to_act).
instance_of(lm_c405_2024_norm_60_2,sc_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_60_2,c405_2024_norm_60_2).
legal_moment_bearer(lm_c405_2024_norm_60_2,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c405_2024_norm_60_2,respect_price_adjustment_rules).
legal_moment_condition(lm_c405_2024_norm_60_2,none).
legal_moment_part_of_agreement(lm_c405_2024_norm_60_2,contrato_ocs_405_2024).
legal_relation_instance(c405_2024_norm_60_2,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,respect_price_adjustment_rules).
contract_source_unit(doc_ocs_405_2024,61,'9.Parágrafo Segundo','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
contract_source_location(doc_ocs_405_2024,61,[9]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_61,'CLÁUSULA NONA – MATRIZ DE RISCOS – Parágrafo Segundo','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
clause_of(c405_2024_item_61,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_61,doc_ocs_405_2024,paragraphs([61])).
contract_provenance_page(c405_2024_item_61,doc_ocs_405_2024,pages([9])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_61_1,'CLÁUSULA NONA – MATRIZ DE RISCOS – Parágrafo Segundo','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
clause_of(c405_2024_norm_61_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_61_1,doc_ocs_405_2024,paragraphs([61])).
contract_provenance_page(c405_2024_norm_61_1,doc_ocs_405_2024,pages([9])).
document_unit_parent(c405_2024_norm_61_1,c405_2024_item_61).
contract_legal_relation(c405_2024_norm_61_1,duty_to_omit,amm_tecnologia_e_servicos_de_informatica_sa,formalize_addendum_for_provider_allocated_risk,if_supervening_provider_allocated_event,general).
contract_action_target(c405_2024_norm_61_1,formalize_addendum_for_provider_allocated_risk,contract).
instance_of(lm_c405_2024_norm_61_1,duty_to_omit).
instance_of(lm_c405_2024_norm_61_1,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_61_1,c405_2024_norm_61_1).
legal_moment_bearer(lm_c405_2024_norm_61_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_61_1,formalize_addendum_for_provider_allocated_risk).
legal_moment_condition(lm_c405_2024_norm_61_1,if_supervening_provider_allocated_event).
legal_moment_part_of_agreement(lm_c405_2024_norm_61_1,contrato_ocs_405_2024).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_61_2,'CLÁUSULA NONA – MATRIZ DE RISCOS – Parágrafo Segundo','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
clause_of(c405_2024_norm_61_2,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_61_2,doc_ocs_405_2024,paragraphs([61])).
contract_provenance_page(c405_2024_norm_61_2,doc_ocs_405_2024,pages([9])).
document_unit_parent(c405_2024_norm_61_2,c405_2024_item_61).
contract_legal_relation(c405_2024_norm_61_2,duty_to_omit,banco_nacional_de_desenvolvimento_economico_e_social_bndes,formalize_addendum_for_provider_allocated_risk,if_supervening_provider_allocated_event,general).
contract_action_target(c405_2024_norm_61_2,formalize_addendum_for_provider_allocated_risk,contract).
instance_of(lm_c405_2024_norm_61_2,duty_to_omit).
instance_of(lm_c405_2024_norm_61_2,sc_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_61_2,c405_2024_norm_61_2).
legal_moment_bearer(lm_c405_2024_norm_61_2,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c405_2024_norm_61_2,formalize_addendum_for_provider_allocated_risk).
legal_moment_condition(lm_c405_2024_norm_61_2,if_supervening_provider_allocated_event).
legal_moment_part_of_agreement(lm_c405_2024_norm_61_2,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,62,'10.cap','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 691.397,44 (seiscentos e noventa e um mil, trezentos e noventa e sete reais e quarenta e quatro centavos), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
contract_source_location(doc_ocs_405_2024,62,[9]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_62,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 691.397,44 (seiscentos e noventa e um mil, trezentos e noventa e sete reais e quarenta e quatro centavos), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
clause_of(c405_2024_item_62,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_62,doc_ocs_405_2024,paragraphs([62])).
contract_provenance_page(c405_2024_item_62,doc_ocs_405_2024,pages([9])).
contract_source_unit(doc_ocs_405_2024,63,'10.cap.I.','I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação;').
contract_source_location(doc_ocs_405_2024,63,[9]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_63,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – cap – I.','I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação;').
clause_of(c405_2024_item_63,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_63,doc_ocs_405_2024,paragraphs([63])).
contract_provenance_page(c405_2024_item_63,doc_ocs_405_2024,pages([9])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_63_1,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – cap – I.','I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação;').
clause_of(c405_2024_norm_63_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_63_1,doc_ocs_405_2024,paragraphs([63])).
contract_provenance_page(c405_2024_norm_63_1,doc_ocs_405_2024,pages([9])).
document_unit_parent(c405_2024_norm_63_1,c405_2024_item_63).
contract_legal_relation(c405_2024_norm_63_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,deposit_cash_guarantee,if_cash_guarantee_selected,general).
contract_action_target(c405_2024_norm_63_1,deposit_cash_guarantee,performance_guarantee).
instance_of(lm_c405_2024_norm_63_1,duty_to_act).
instance_of(lm_c405_2024_norm_63_1,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_63_1,c405_2024_norm_63_1).
legal_moment_bearer(lm_c405_2024_norm_63_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_63_1,deposit_cash_guarantee).
legal_moment_condition(lm_c405_2024_norm_63_1,if_cash_guarantee_selected).
legal_moment_part_of_agreement(lm_c405_2024_norm_63_1,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,64,'10.cap.II.','II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP;').
contract_source_location(doc_ocs_405_2024,64,[9]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_64,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – cap – II.','II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP;').
clause_of(c405_2024_item_64,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_64,doc_ocs_405_2024,paragraphs([64])).
contract_provenance_page(c405_2024_item_64,doc_ocs_405_2024,pages([9])).
contract_source_unit(doc_ocs_405_2024,65,'10.cap.3','a) O Instrumento de Apólice de Seguro deve prever expressamente:').
contract_source_location(doc_ocs_405_2024,65,[9]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_65,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – cap – a)','a) O Instrumento de Apólice de Seguro deve prever expressamente:').
clause_of(c405_2024_item_65,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_65,doc_ocs_405_2024,paragraphs([65])).
contract_provenance_page(c405_2024_item_65,doc_ocs_405_2024,pages([9])).
contract_source_unit(doc_ocs_405_2024,66,'10.cap.4','a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO;').
contract_source_location(doc_ocs_405_2024,66,[9]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_66,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – cap – a.1)','a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO;').
clause_of(c405_2024_item_66,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_66,doc_ocs_405_2024,paragraphs([66])).
contract_provenance_page(c405_2024_item_66,doc_ocs_405_2024,pages([9])).
contract_source_unit(doc_ocs_405_2024,67,'10.cap.5','a.2) vigência pelo prazo contratual;').
contract_source_location(doc_ocs_405_2024,67,[9]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_67,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – cap – a.2)','a.2) vigência pelo prazo contratual;').
clause_of(c405_2024_item_67,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_67,doc_ocs_405_2024,paragraphs([67])).
contract_provenance_page(c405_2024_item_67,doc_ocs_405_2024,pages([9])).
contract_source_unit(doc_ocs_405_2024,68,'10.cap.6','a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes.').
contract_source_location(doc_ocs_405_2024,68,[9,10]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_68,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – cap – a.3)','a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes.').
clause_of(c405_2024_item_68,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_68,doc_ocs_405_2024,paragraphs([68])).
contract_provenance_page(c405_2024_item_68,doc_ocs_405_2024,pages([9,10])).
contract_source_unit(doc_ocs_405_2024,69,'10.cap.III.','III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN.').
contract_source_location(doc_ocs_405_2024,69,[10]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_69,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – cap – III.','III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN.').
clause_of(c405_2024_item_69,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_69,doc_ocs_405_2024,paragraphs([69])).
contract_provenance_page(c405_2024_item_69,doc_ocs_405_2024,pages([10])).
contract_source_unit(doc_ocs_405_2024,70,'10.cap.8','a) O Instrumento de Fiança deve prever expressamente:').
contract_source_location(doc_ocs_405_2024,70,[10]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_70,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – cap – a)','a) O Instrumento de Fiança deve prever expressamente:').
clause_of(c405_2024_item_70,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_70,doc_ocs_405_2024,paragraphs([70])).
contract_provenance_page(c405_2024_item_70,doc_ocs_405_2024,pages([10])).
contract_source_unit(doc_ocs_405_2024,71,'10.cap.9','a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil;').
contract_source_location(doc_ocs_405_2024,71,[10]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_71,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – cap – a.1)','a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil;').
clause_of(c405_2024_item_71,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_71,doc_ocs_405_2024,paragraphs([71])).
contract_provenance_page(c405_2024_item_71,doc_ocs_405_2024,pages([10])).
contract_source_unit(doc_ocs_405_2024,72,'10.cap.10','a.2) vigência pelo prazo contratual;').
contract_source_location(doc_ocs_405_2024,72,[10]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_72,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – cap – a.2)','a.2) vigência pelo prazo contratual;').
clause_of(c405_2024_item_72,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_72,doc_ocs_405_2024,paragraphs([72])).
contract_provenance_page(c405_2024_item_72,doc_ocs_405_2024,pages([10])).
contract_source_unit(doc_ocs_405_2024,73,'10.cap.11','a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
contract_source_location(doc_ocs_405_2024,73,[10]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_73,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – cap – a.3)','a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
clause_of(c405_2024_item_73,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_73,doc_ocs_405_2024,paragraphs([73])).
contract_provenance_page(c405_2024_item_73,doc_ocs_405_2024,pages([10])).
contract_source_unit(doc_ocs_405_2024,74,'10.Parágrafo Primeiro','Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
contract_source_location(doc_ocs_405_2024,74,[10]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_74,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Primeiro','Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
clause_of(c405_2024_item_74,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_74,doc_ocs_405_2024,paragraphs([74])).
contract_provenance_page(c405_2024_item_74,doc_ocs_405_2024,pages([10])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_74_1,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Primeiro','Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
clause_of(c405_2024_norm_74_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_74_1,doc_ocs_405_2024,paragraphs([74])).
contract_provenance_page(c405_2024_norm_74_1,doc_ocs_405_2024,pages([10])).
document_unit_parent(c405_2024_norm_74_1,c405_2024_item_74).
contract_legal_relation(c405_2024_norm_74_1,permission_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,extend_guarantee_submission_deadline,if_justified_request_accepted,general).
contract_action_target(c405_2024_norm_74_1,extend_guarantee_submission_deadline,performance_guarantee).
instance_of(lm_c405_2024_norm_74_1,permission_to_act).
instance_of(lm_c405_2024_norm_74_1,sc_entitlement).
legal_moment_source(lm_c405_2024_norm_74_1,c405_2024_norm_74_1).
legal_moment_bearer(lm_c405_2024_norm_74_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c405_2024_norm_74_1,extend_guarantee_submission_deadline).
legal_moment_condition(lm_c405_2024_norm_74_1,if_justified_request_accepted).
legal_moment_part_of_agreement(lm_c405_2024_norm_74_1,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,75,'10.Parágrafo Segundo','Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location(doc_ocs_405_2024,75,[10]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_75,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Segundo','Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of(c405_2024_item_75,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_75,doc_ocs_405_2024,paragraphs([75])).
contract_provenance_page(c405_2024_item_75,doc_ocs_405_2024,pages([10])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_75_1,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Segundo','Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of(c405_2024_norm_75_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_75_1,doc_ocs_405_2024,paragraphs([75])).
contract_provenance_page(c405_2024_norm_75_1,doc_ocs_405_2024,pages([10])).
document_unit_parent(c405_2024_norm_75_1,c405_2024_item_75).
contract_legal_relation(c405_2024_norm_75_1,permission_to_omit,amm_tecnologia_e_servicos_de_informatica_sa,update_guarantee_after_price_increase,if_below_regulatory_threshold,general).
contract_action_target(c405_2024_norm_75_1,update_guarantee_after_price_increase,performance_guarantee).
instance_of(lm_c405_2024_norm_75_1,permission_to_omit).
instance_of(lm_c405_2024_norm_75_1,hsp_entitlement).
legal_moment_source(lm_c405_2024_norm_75_1,c405_2024_norm_75_1).
legal_moment_bearer(lm_c405_2024_norm_75_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_75_1,update_guarantee_after_price_increase).
legal_moment_condition(lm_c405_2024_norm_75_1,if_below_regulatory_threshold).
legal_moment_part_of_agreement(lm_c405_2024_norm_75_1,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,76,'10.Parágrafo Terceiro','Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES.').
contract_source_location(doc_ocs_405_2024,76,[10]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_76,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Terceiro','Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES.').
clause_of(c405_2024_item_76,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_76,doc_ocs_405_2024,paragraphs([76])).
contract_provenance_page(c405_2024_item_76,doc_ocs_405_2024,pages([10])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_76_1,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Terceiro','Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES.').
clause_of(c405_2024_norm_76_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_76_1,doc_ocs_405_2024,paragraphs([76])).
contract_provenance_page(c405_2024_norm_76_1,doc_ocs_405_2024,pages([10])).
document_unit_parent(c405_2024_norm_76_1,c405_2024_item_76).
contract_legal_relation(c405_2024_norm_76_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,supplement_or_renew_guarantee,if_contract_change_requires_guarantee,general).
contract_action_target(c405_2024_norm_76_1,supplement_or_renew_guarantee,performance_guarantee).
instance_of(lm_c405_2024_norm_76_1,duty_to_act).
instance_of(lm_c405_2024_norm_76_1,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_76_1,c405_2024_norm_76_1).
legal_moment_bearer(lm_c405_2024_norm_76_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_76_1,supplement_or_renew_guarantee).
legal_moment_condition(lm_c405_2024_norm_76_1,if_contract_change_requires_guarantee).
legal_moment_part_of_agreement(lm_c405_2024_norm_76_1,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,77,'10.Parágrafo Quarto','Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.').
contract_source_location(doc_ocs_405_2024,77,[10,11]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_77,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Quarto','Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.').
clause_of(c405_2024_item_77,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_77,doc_ocs_405_2024,paragraphs([77])).
contract_provenance_page(c405_2024_item_77,doc_ocs_405_2024,pages([10,11])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_77_1,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Quarto','Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.').
clause_of(c405_2024_norm_77_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_77_1,doc_ocs_405_2024,paragraphs([77])).
contract_provenance_page(c405_2024_norm_77_1,doc_ocs_405_2024,pages([10,11])).
document_unit_parent(c405_2024_norm_77_1,c405_2024_item_77).
contract_legal_relation(c405_2024_norm_77_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,obtain_guarantor_consent_or_replace_guarantee,if_guaranteed_by_bank_or_insurance_and_addendum,general).
contract_action_target(c405_2024_norm_77_1,obtain_guarantor_consent_or_replace_guarantee,performance_guarantee).
instance_of(lm_c405_2024_norm_77_1,duty_to_act).
instance_of(lm_c405_2024_norm_77_1,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_77_1,c405_2024_norm_77_1).
legal_moment_bearer(lm_c405_2024_norm_77_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_77_1,obtain_guarantor_consent_or_replace_guarantee).
legal_moment_condition(lm_c405_2024_norm_77_1,if_guaranteed_by_bank_or_insurance_and_addendum).
legal_moment_part_of_agreement(lm_c405_2024_norm_77_1,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,78,'10.Parágrafo Quinto','Parágrafo Quinto A garantia contratual deverá cobrir:').
contract_source_location(doc_ocs_405_2024,78,[11]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_78,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Quinto','Parágrafo Quinto A garantia contratual deverá cobrir:').
clause_of(c405_2024_item_78,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_78,doc_ocs_405_2024,paragraphs([78])).
contract_provenance_page(c405_2024_item_78,doc_ocs_405_2024,pages([11])).
contract_source_unit(doc_ocs_405_2024,79,'10.Parágrafo Quinto.I.','I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento;').
contract_source_location(doc_ocs_405_2024,79,[11]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_79,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Quinto – I.','I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento;').
clause_of(c405_2024_item_79,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_79,doc_ocs_405_2024,paragraphs([79])).
contract_provenance_page(c405_2024_item_79,doc_ocs_405_2024,pages([11])).
contract_source_unit(doc_ocs_405_2024,80,'10.Parágrafo Quinto.II.','II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral;').
contract_source_location(doc_ocs_405_2024,80,[11]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_80,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Quinto – II.','II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral;').
clause_of(c405_2024_item_80,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_80,doc_ocs_405_2024,paragraphs([80])).
contract_provenance_page(c405_2024_item_80,doc_ocs_405_2024,pages([11])).
contract_source_unit(doc_ocs_405_2024,81,'10.Parágrafo Quinto.III.','III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes;').
contract_source_location(doc_ocs_405_2024,81,[11]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_81,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Quinto – III.','III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes;').
clause_of(c405_2024_item_81,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_81,doc_ocs_405_2024,paragraphs([81])).
contract_provenance_page(c405_2024_item_81,doc_ocs_405_2024,pages([11])).
contract_source_unit(doc_ocs_405_2024,82,'10.Parágrafo Quinto.IV.','IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato;').
contract_source_location(doc_ocs_405_2024,82,[11]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_82,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Quinto – IV.','IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato;').
clause_of(c405_2024_item_82,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_82,doc_ocs_405_2024,paragraphs([82])).
contract_provenance_page(c405_2024_item_82,doc_ocs_405_2024,pages([11])).
contract_source_unit(doc_ocs_405_2024,83,'10.Parágrafo Quinto.V.','V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO;').
contract_source_location(doc_ocs_405_2024,83,[11]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_83,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Quinto – V.','V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO;').
clause_of(c405_2024_item_83,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_83,doc_ocs_405_2024,paragraphs([83])).
contract_provenance_page(c405_2024_item_83,doc_ocs_405_2024,pages([11])).
contract_source_unit(doc_ocs_405_2024,84,'10.Parágrafo Quinto.VI.','VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva.').
contract_source_location(doc_ocs_405_2024,84,[11]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_84,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Quinto – VI.','VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva.').
clause_of(c405_2024_item_84,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_84,doc_ocs_405_2024,paragraphs([84])).
contract_provenance_page(c405_2024_item_84,doc_ocs_405_2024,pages([11])).
contract_source_unit(doc_ocs_405_2024,85,'10.Parágrafo Sexto','Parágrafo Sexto Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual.').
contract_source_location(doc_ocs_405_2024,85,[11]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_85,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Sexto','Parágrafo Sexto Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual.').
clause_of(c405_2024_item_85,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_85,doc_ocs_405_2024,paragraphs([85])).
contract_provenance_page(c405_2024_item_85,doc_ocs_405_2024,pages([11])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_85_1,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Sexto','Parágrafo Sexto Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual.').
clause_of(c405_2024_norm_85_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_85_1,doc_ocs_405_2024,paragraphs([85])).
contract_provenance_page(c405_2024_norm_85_1,doc_ocs_405_2024,pages([11])).
document_unit_parent(c405_2024_norm_85_1,c405_2024_item_85).
contract_legal_relation(c405_2024_norm_85_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,notify_guarantor_of_contract_change,if_extension_or_object_change,general).
contract_action_target(c405_2024_norm_85_1,notify_guarantor_of_contract_change,performance_guarantee).
instance_of(lm_c405_2024_norm_85_1,duty_to_act).
instance_of(lm_c405_2024_norm_85_1,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_85_1,c405_2024_norm_85_1).
legal_moment_bearer(lm_c405_2024_norm_85_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_85_1,notify_guarantor_of_contract_change).
legal_moment_condition(lm_c405_2024_norm_85_1,if_extension_or_object_change).
legal_moment_part_of_agreement(lm_c405_2024_norm_85_1,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,86,'10.Parágrafo Sétimo','Parágrafo Sétimo Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber.').
contract_source_location(doc_ocs_405_2024,86,[11]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_86,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Sétimo','Parágrafo Sétimo Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber.').
clause_of(c405_2024_item_86,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_86,doc_ocs_405_2024,paragraphs([86])).
contract_provenance_page(c405_2024_item_86,doc_ocs_405_2024,pages([11])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_86_1,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Sétimo','Parágrafo Sétimo Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber.').
clause_of(c405_2024_norm_86_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_86_1,doc_ocs_405_2024,paragraphs([86])).
contract_provenance_page(c405_2024_norm_86_1,doc_ocs_405_2024,pages([11])).
document_unit_parent(c405_2024_norm_86_1,c405_2024_item_86).
contract_legal_relation(c405_2024_norm_86_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,ensure_guarantee_respects_state_owned_enterprise_contract_terms,if_documents_reference_other_law,general).
contract_action_target(c405_2024_norm_86_1,ensure_guarantee_respects_state_owned_enterprise_contract_terms,performance_guarantee).
instance_of(lm_c405_2024_norm_86_1,duty_to_act).
instance_of(lm_c405_2024_norm_86_1,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_86_1,c405_2024_norm_86_1).
legal_moment_bearer(lm_c405_2024_norm_86_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_86_1,ensure_guarantee_respects_state_owned_enterprise_contract_terms).
legal_moment_condition(lm_c405_2024_norm_86_1,if_documents_reference_other_law).
legal_moment_part_of_agreement(lm_c405_2024_norm_86_1,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,87,'11.cap','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
contract_source_location(doc_ocs_405_2024,87,[11]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_87,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
clause_of(c405_2024_item_87,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_87,doc_ocs_405_2024,paragraphs([87])).
contract_provenance_page(c405_2024_item_87,doc_ocs_405_2024,pages([11])).
contract_source_unit(doc_ocs_405_2024,88,'11.cap.I.','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
contract_source_location(doc_ocs_405_2024,88,[12]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_88,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – I.','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of(c405_2024_item_88,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_88,doc_ocs_405_2024,paragraphs([88])).
contract_provenance_page(c405_2024_item_88,doc_ocs_405_2024,pages([12])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_88_1,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – I.','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of(c405_2024_norm_88_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_88_1,doc_ocs_405_2024,paragraphs([88])).
contract_provenance_page(c405_2024_norm_88_1,doc_ocs_405_2024,pages([12])).
document_unit_parent(c405_2024_norm_88_1,c405_2024_item_88).
contract_legal_relation(c405_2024_norm_88_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,maintain_qualification_conditions,none,general).
contract_action_target(c405_2024_norm_88_1,maintain_qualification_conditions,qualification).
instance_of(lm_c405_2024_norm_88_1,duty_to_act).
instance_of(lm_c405_2024_norm_88_1,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_88_1,c405_2024_norm_88_1).
legal_moment_bearer(lm_c405_2024_norm_88_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_88_1,maintain_qualification_conditions).
legal_moment_condition(lm_c405_2024_norm_88_1,none).
legal_moment_part_of_agreement(lm_c405_2024_norm_88_1,contrato_ocs_405_2024).
legal_relation_instance(c405_2024_norm_88_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,maintain_qualification_conditions).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_88_2,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – I.','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of(c405_2024_norm_88_2,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_88_2,doc_ocs_405_2024,paragraphs([88])).
contract_provenance_page(c405_2024_norm_88_2,doc_ocs_405_2024,pages([12])).
document_unit_parent(c405_2024_norm_88_2,c405_2024_item_88).
contract_legal_relation(c405_2024_norm_88_2,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,prove_qualification_conditions,if_customer_requests,general).
contract_action_target(c405_2024_norm_88_2,prove_qualification_conditions,qualification).
instance_of(lm_c405_2024_norm_88_2,duty_to_act).
instance_of(lm_c405_2024_norm_88_2,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_88_2,c405_2024_norm_88_2).
legal_moment_bearer(lm_c405_2024_norm_88_2,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_88_2,prove_qualification_conditions).
legal_moment_condition(lm_c405_2024_norm_88_2,if_customer_requests).
legal_moment_part_of_agreement(lm_c405_2024_norm_88_2,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,89,'11.cap.II.','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
contract_source_location(doc_ocs_405_2024,89,[12]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_89,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – II.','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
clause_of(c405_2024_item_89,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_89,doc_ocs_405_2024,paragraphs([89])).
contract_provenance_page(c405_2024_item_89,doc_ocs_405_2024,pages([12])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_89_1,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – II.','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
clause_of(c405_2024_norm_89_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_89_1,doc_ocs_405_2024,paragraphs([89])).
contract_provenance_page(c405_2024_norm_89_1,doc_ocs_405_2024,pages([12])).
document_unit_parent(c405_2024_norm_89_1,c405_2024_item_89).
contract_legal_relation(c405_2024_norm_89_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,notify_disqualification_or_sanction,if_disqualification_or_sanction,general).
contract_action_target(c405_2024_norm_89_1,notify_disqualification_or_sanction,qualification).
instance_of(lm_c405_2024_norm_89_1,duty_to_act).
instance_of(lm_c405_2024_norm_89_1,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_89_1,c405_2024_norm_89_1).
legal_moment_bearer(lm_c405_2024_norm_89_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_89_1,notify_disqualification_or_sanction).
legal_moment_condition(lm_c405_2024_norm_89_1,if_disqualification_or_sanction).
legal_moment_part_of_agreement(lm_c405_2024_norm_89_1,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,90,'11.cap.III.','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução;').
contract_source_location(doc_ocs_405_2024,90,[12]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_90,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – III.','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução;').
clause_of(c405_2024_item_90,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_90,doc_ocs_405_2024,paragraphs([90])).
contract_provenance_page(c405_2024_item_90,doc_ocs_405_2024,pages([12])).
contract_source_unit(doc_ocs_405_2024,91,'11.cap.IV.','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
contract_source_location(doc_ocs_405_2024,91,[12]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_91,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – IV.','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
clause_of(c405_2024_item_91,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_91,doc_ocs_405_2024,paragraphs([91])).
contract_provenance_page(c405_2024_item_91,doc_ocs_405_2024,pages([12])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_91_1,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – IV.','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
clause_of(c405_2024_norm_91_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_91_1,doc_ocs_405_2024,paragraphs([91])).
contract_provenance_page(c405_2024_norm_91_1,doc_ocs_405_2024,pages([12])).
document_unit_parent(c405_2024_norm_91_1,c405_2024_item_91).
contract_legal_relation(c405_2024_norm_91_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,repair_damages,if_damage_caused,general).
contract_action_target(c405_2024_norm_91_1,repair_damages,customer_or_third_party).
instance_of(lm_c405_2024_norm_91_1,duty_to_act).
instance_of(lm_c405_2024_norm_91_1,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_91_1,c405_2024_norm_91_1).
legal_moment_bearer(lm_c405_2024_norm_91_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_91_1,repair_damages).
legal_moment_condition(lm_c405_2024_norm_91_1,if_damage_caused).
legal_moment_part_of_agreement(lm_c405_2024_norm_91_1,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,92,'11.cap.V.','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
contract_source_location(doc_ocs_405_2024,92,[12]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_92,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – V.','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
clause_of(c405_2024_item_92,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_92,doc_ocs_405_2024,paragraphs([92])).
contract_provenance_page(c405_2024_item_92,doc_ocs_405_2024,pages([12])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_92_1,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – V.','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
clause_of(c405_2024_norm_92_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_92_1,doc_ocs_405_2024,paragraphs([92])).
contract_provenance_page(c405_2024_norm_92_1,doc_ocs_405_2024,pages([12])).
document_unit_parent(c405_2024_norm_92_1,c405_2024_item_92).
contract_legal_relation(c405_2024_norm_92_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,pay_taxes_and_charges,none,general).
contract_action_target(c405_2024_norm_92_1,pay_taxes_and_charges,contracted_services).
instance_of(lm_c405_2024_norm_92_1,duty_to_act).
instance_of(lm_c405_2024_norm_92_1,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_92_1,c405_2024_norm_92_1).
legal_moment_bearer(lm_c405_2024_norm_92_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_92_1,pay_taxes_and_charges).
legal_moment_condition(lm_c405_2024_norm_92_1,none).
legal_moment_part_of_agreement(lm_c405_2024_norm_92_1,contrato_ocs_405_2024).
legal_relation_instance(c405_2024_norm_92_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,pay_taxes_and_charges).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_92_2,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – V.','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
clause_of(c405_2024_norm_92_2,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_92_2,doc_ocs_405_2024,paragraphs([92])).
contract_provenance_page(c405_2024_norm_92_2,doc_ocs_405_2024,pages([12])).
document_unit_parent(c405_2024_norm_92_2,c405_2024_item_92).
contract_legal_relation(c405_2024_norm_92_2,right_to_action,banco_nacional_de_desenvolvimento_economico_e_social_bndes,request_proof_of_tax_regularization,none,general).
contract_action_target(c405_2024_norm_92_2,request_proof_of_tax_regularization,tax_documentation).
instance_of(lm_c405_2024_norm_92_2,right_to_action).
instance_of(lm_c405_2024_norm_92_2,sc_entitlement).
legal_moment_source(lm_c405_2024_norm_92_2,c405_2024_norm_92_2).
legal_moment_bearer(lm_c405_2024_norm_92_2,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c405_2024_norm_92_2,request_proof_of_tax_regularization).
legal_moment_condition(lm_c405_2024_norm_92_2,none).
legal_moment_part_of_agreement(lm_c405_2024_norm_92_2,contrato_ocs_405_2024).
legal_relation_instance(c405_2024_norm_92_2,right_to_action,banco_nacional_de_desenvolvimento_economico_e_social_bndes,request_proof_of_tax_regularization).
contract_source_unit(doc_ocs_405_2024,93,'11.cap.VI.','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
contract_source_location(doc_ocs_405_2024,93,[12]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_93,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – VI.','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
clause_of(c405_2024_item_93,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_93,doc_ocs_405_2024,paragraphs([93])).
contract_provenance_page(c405_2024_item_93,doc_ocs_405_2024,pages([12])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_93_1,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – VI.','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
clause_of(c405_2024_norm_93_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_93_1,doc_ocs_405_2024,paragraphs([93])).
contract_provenance_page(c405_2024_norm_93_1,doc_ocs_405_2024,pages([12])).
document_unit_parent(c405_2024_norm_93_1,c405_2024_item_93).
contract_legal_relation(c405_2024_norm_93_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,bear_costs_of_noncompliant_invoice,if_noncompliant_invoice,general).
contract_action_target(c405_2024_norm_93_1,bear_costs_of_noncompliant_invoice,invoice).
instance_of(lm_c405_2024_norm_93_1,duty_to_act).
instance_of(lm_c405_2024_norm_93_1,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_93_1,c405_2024_norm_93_1).
legal_moment_bearer(lm_c405_2024_norm_93_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_93_1,bear_costs_of_noncompliant_invoice).
legal_moment_condition(lm_c405_2024_norm_93_1,if_noncompliant_invoice).
legal_moment_part_of_agreement(lm_c405_2024_norm_93_1,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,94,'11.cap.VII.','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante:').
contract_source_location(doc_ocs_405_2024,94,[12]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_94,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – VII.','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante:').
clause_of(c405_2024_item_94,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_94,doc_ocs_405_2024,paragraphs([94])).
contract_provenance_page(c405_2024_item_94,doc_ocs_405_2024,pages([12])).
contract_source_unit(doc_ocs_405_2024,95,'11.cap.8','a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou').
contract_source_location(doc_ocs_405_2024,95,[12]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_95,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – a)','a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou').
clause_of(c405_2024_item_95,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_95,doc_ocs_405_2024,paragraphs([95])).
contract_provenance_page(c405_2024_item_95,doc_ocs_405_2024,pages([12])).
contract_source_unit(doc_ocs_405_2024,96,'11.cap.9','b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
contract_source_location(doc_ocs_405_2024,96,[12]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_96,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – b)','b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
clause_of(c405_2024_item_96,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_96,doc_ocs_405_2024,paragraphs([96])).
contract_provenance_page(c405_2024_item_96,doc_ocs_405_2024,pages([12])).
contract_source_unit(doc_ocs_405_2024,97,'11.cap.VIII.','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
contract_source_location(doc_ocs_405_2024,97,[12]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_97,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – VIII.','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
clause_of(c405_2024_item_97,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_97,doc_ocs_405_2024,paragraphs([97])).
contract_provenance_page(c405_2024_item_97,doc_ocs_405_2024,pages([12])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_97_1,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – VIII.','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
clause_of(c405_2024_norm_97_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_97_1,doc_ocs_405_2024,paragraphs([97])).
contract_provenance_page(c405_2024_norm_97_1,doc_ocs_405_2024,pages([12])).
document_unit_parent(c405_2024_norm_97_1,c405_2024_item_97).
contract_legal_relation(c405_2024_norm_97_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,allow_inspection_and_monitoring,none,general).
contract_action_target(c405_2024_norm_97_1,allow_inspection_and_monitoring,contract_execution).
instance_of(lm_c405_2024_norm_97_1,duty_to_act).
instance_of(lm_c405_2024_norm_97_1,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_97_1,c405_2024_norm_97_1).
legal_moment_bearer(lm_c405_2024_norm_97_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_97_1,allow_inspection_and_monitoring).
legal_moment_condition(lm_c405_2024_norm_97_1,none).
legal_moment_part_of_agreement(lm_c405_2024_norm_97_1,contrato_ocs_405_2024).
legal_relation_instance(c405_2024_norm_97_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,allow_inspection_and_monitoring).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_97_2,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – VIII.','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
clause_of(c405_2024_norm_97_2,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_97_2,doc_ocs_405_2024,paragraphs([97])).
contract_provenance_page(c405_2024_norm_97_2,doc_ocs_405_2024,pages([12])).
document_unit_parent(c405_2024_norm_97_2,c405_2024_item_97).
contract_legal_relation(c405_2024_norm_97_2,right_to_action,banco_nacional_de_desenvolvimento_economico_e_social_bndes,inspect_and_monitor_contract_execution,none,general).
contract_action_target(c405_2024_norm_97_2,inspect_and_monitor_contract_execution,contract_execution).
instance_of(lm_c405_2024_norm_97_2,right_to_action).
instance_of(lm_c405_2024_norm_97_2,sc_entitlement).
legal_moment_source(lm_c405_2024_norm_97_2,c405_2024_norm_97_2).
legal_moment_bearer(lm_c405_2024_norm_97_2,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c405_2024_norm_97_2,inspect_and_monitor_contract_execution).
legal_moment_condition(lm_c405_2024_norm_97_2,none).
legal_moment_part_of_agreement(lm_c405_2024_norm_97_2,contrato_ocs_405_2024).
legal_relation_instance(c405_2024_norm_97_2,right_to_action,banco_nacional_de_desenvolvimento_economico_e_social_bndes,inspect_and_monitor_contract_execution).
contract_source_unit(doc_ocs_405_2024,98,'11.cap.IX.','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
contract_source_location(doc_ocs_405_2024,98,[12]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_98,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – IX.','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
clause_of(c405_2024_item_98,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_98,doc_ocs_405_2024,paragraphs([98])).
contract_provenance_page(c405_2024_item_98,doc_ocs_405_2024,pages([12])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_98_1,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – IX.','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
clause_of(c405_2024_norm_98_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_98_1,doc_ocs_405_2024,paragraphs([98])).
contract_provenance_page(c405_2024_norm_98_1,doc_ocs_405_2024,pages([12])).
document_unit_parent(c405_2024_norm_98_1,c405_2024_item_98).
contract_legal_relation(c405_2024_norm_98_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,comply_with_customer_instructions,none,general).
contract_action_target(c405_2024_norm_98_1,comply_with_customer_instructions,contract_execution).
instance_of(lm_c405_2024_norm_98_1,duty_to_act).
instance_of(lm_c405_2024_norm_98_1,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_98_1,c405_2024_norm_98_1).
legal_moment_bearer(lm_c405_2024_norm_98_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_98_1,comply_with_customer_instructions).
legal_moment_condition(lm_c405_2024_norm_98_1,none).
legal_moment_part_of_agreement(lm_c405_2024_norm_98_1,contrato_ocs_405_2024).
legal_relation_instance(c405_2024_norm_98_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,comply_with_customer_instructions).
contract_source_unit(doc_ocs_405_2024,99,'11.cap.X.','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
contract_source_location(doc_ocs_405_2024,99,[12]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_99,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – X.','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
clause_of(c405_2024_item_99,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_99,doc_ocs_405_2024,paragraphs([99])).
contract_provenance_page(c405_2024_item_99,doc_ocs_405_2024,pages([12])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_99_1,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – X.','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
clause_of(c405_2024_norm_99_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_99_1,doc_ocs_405_2024,paragraphs([99])).
contract_provenance_page(c405_2024_norm_99_1,doc_ocs_405_2024,pages([12])).
document_unit_parent(c405_2024_norm_99_1,c405_2024_item_99).
contract_legal_relation(c405_2024_norm_99_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,designate_contract_representative,none,general).
contract_action_target(c405_2024_norm_99_1,designate_contract_representative,contract_management).
instance_of(lm_c405_2024_norm_99_1,duty_to_act).
instance_of(lm_c405_2024_norm_99_1,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_99_1,c405_2024_norm_99_1).
legal_moment_bearer(lm_c405_2024_norm_99_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_99_1,designate_contract_representative).
legal_moment_condition(lm_c405_2024_norm_99_1,none).
legal_moment_part_of_agreement(lm_c405_2024_norm_99_1,contrato_ocs_405_2024).
legal_relation_instance(c405_2024_norm_99_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,designate_contract_representative).
contract_source_unit(doc_ocs_405_2024,100,'11.cap.XI.','XI. fornecer informações para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climático, relacionados ao objeto do contrato;').
contract_source_location(doc_ocs_405_2024,100,[12]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_100,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – XI.','XI. fornecer informações para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climático, relacionados ao objeto do contrato;').
clause_of(c405_2024_item_100,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_100,doc_ocs_405_2024,paragraphs([100])).
contract_provenance_page(c405_2024_item_100,doc_ocs_405_2024,pages([12])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_100_1,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – XI.','XI. fornecer informações para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climático, relacionados ao objeto do contrato;').
clause_of(c405_2024_norm_100_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_100_1,doc_ocs_405_2024,paragraphs([100])).
contract_provenance_page(c405_2024_norm_100_1,doc_ocs_405_2024,pages([12])).
document_unit_parent(c405_2024_norm_100_1,c405_2024_item_100).
contract_legal_relation(c405_2024_norm_100_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,supply_social_environmental_climate_risk_information,none,general).
contract_action_target(c405_2024_norm_100_1,supply_social_environmental_climate_risk_information,contracted_services).
instance_of(lm_c405_2024_norm_100_1,duty_to_act).
instance_of(lm_c405_2024_norm_100_1,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_100_1,c405_2024_norm_100_1).
legal_moment_bearer(lm_c405_2024_norm_100_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_100_1,supply_social_environmental_climate_risk_information).
legal_moment_condition(lm_c405_2024_norm_100_1,none).
legal_moment_part_of_agreement(lm_c405_2024_norm_100_1,contrato_ocs_405_2024).
legal_relation_instance(c405_2024_norm_100_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,supply_social_environmental_climate_risk_information).
contract_source_unit(doc_ocs_405_2024,101,'11.cap.XII.','XII. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada;').
contract_source_location(doc_ocs_405_2024,101,[12]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_101,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – XII.','XII. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada;').
clause_of(c405_2024_item_101,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_101,doc_ocs_405_2024,paragraphs([101])).
contract_provenance_page(c405_2024_item_101,doc_ocs_405_2024,pages([12])).
contract_source_unit(doc_ocs_405_2024,102,'11.cap.15','a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
contract_source_location(doc_ocs_405_2024,102,[13]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_102,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – a)','a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
clause_of(c405_2024_item_102,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_102,doc_ocs_405_2024,paragraphs([102])).
contract_provenance_page(c405_2024_item_102,doc_ocs_405_2024,pages([13])).
contract_source_unit(doc_ocs_405_2024,103,'11.cap.XIII.','XIII. Informar, em até 10 (dez) dias úteis após a convocação do BNDES, o número de telefone com tarifação reversa (tipo 0800) para abertura de chamados referentes ao suporte técnico e atualização;').
contract_source_location(doc_ocs_405_2024,103,[13]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_103,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – XIII.','XIII. Informar, em até 10 (dez) dias úteis após a convocação do BNDES, o número de telefone com tarifação reversa (tipo 0800) para abertura de chamados referentes ao suporte técnico e atualização;').
clause_of(c405_2024_item_103,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_103,doc_ocs_405_2024,paragraphs([103])).
contract_provenance_page(c405_2024_item_103,doc_ocs_405_2024,pages([13])).
contract_source_unit(doc_ocs_405_2024,104,'11.cap.XIV.','XIV. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, sendo vedada a divulgação das informações obtidas a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
contract_source_location(doc_ocs_405_2024,104,[13]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_104,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – XIV.','XIV. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, sendo vedada a divulgação das informações obtidas a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
clause_of(c405_2024_item_104,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_104,doc_ocs_405_2024,paragraphs([104])).
contract_provenance_page(c405_2024_item_104,doc_ocs_405_2024,pages([13])).
contract_source_unit(doc_ocs_405_2024,105,'11.cap.XV.','XV. Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade – Modelo A (Representante), cuja minuta é apresentada no Edital, assinado por seus representantes legais;').
contract_source_location(doc_ocs_405_2024,105,[13]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_105,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – XV.','XV. Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade – Modelo A (Representante), cuja minuta é apresentada no Edital, assinado por seus representantes legais;').
clause_of(c405_2024_item_105,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_105,doc_ocs_405_2024,paragraphs([105])).
contract_provenance_page(c405_2024_item_105,doc_ocs_405_2024,pages([13])).
contract_source_unit(doc_ocs_405_2024,106,'11.cap.XVI.','XVI. Apresentar, antes do início da prestação dos serviços e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade – Modelo B (Profissionais), cuja minuta é apresentada no Edital, assinado pelos profissionais;').
contract_source_location(doc_ocs_405_2024,106,[13]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_106,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – XVI.','XVI. Apresentar, antes do início da prestação dos serviços e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade – Modelo B (Profissionais), cuja minuta é apresentada no Edital, assinado pelos profissionais;').
clause_of(c405_2024_item_106,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_106,doc_ocs_405_2024,paragraphs([106])).
contract_provenance_page(c405_2024_item_106,doc_ocs_405_2024,pages([13])).
contract_source_unit(doc_ocs_405_2024,107,'11.cap.XVII.','XVII. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior desta Cláusula.').
contract_source_location(doc_ocs_405_2024,107,[13]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_107,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – XVII.','XVII. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior desta Cláusula.').
clause_of(c405_2024_item_107,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_107,doc_ocs_405_2024,paragraphs([107])).
contract_provenance_page(c405_2024_item_107,doc_ocs_405_2024,pages([13])).
contract_source_unit(doc_ocs_405_2024,108,'12.cap','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
contract_source_location(doc_ocs_405_2024,108,[13]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_108,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
clause_of(c405_2024_item_108,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_108,doc_ocs_405_2024,paragraphs([108])).
contract_provenance_page(c405_2024_item_108,doc_ocs_405_2024,pages([13])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_108_1,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
clause_of(c405_2024_norm_108_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_108_1,doc_ocs_405_2024,paragraphs([108])).
contract_provenance_page(c405_2024_norm_108_1,doc_ocs_405_2024,pages([13])).
document_unit_parent(c405_2024_norm_108_1,c405_2024_item_108).
contract_legal_relation(c405_2024_norm_108_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,act_with_integrity_and_good_faith,none,general).
contract_action_target(c405_2024_norm_108_1,act_with_integrity_and_good_faith,contract_execution).
instance_of(lm_c405_2024_norm_108_1,duty_to_act).
instance_of(lm_c405_2024_norm_108_1,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_108_1,c405_2024_norm_108_1).
legal_moment_bearer(lm_c405_2024_norm_108_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_108_1,act_with_integrity_and_good_faith).
legal_moment_condition(lm_c405_2024_norm_108_1,none).
legal_moment_part_of_agreement(lm_c405_2024_norm_108_1,contrato_ocs_405_2024).
legal_relation_instance(c405_2024_norm_108_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,act_with_integrity_and_good_faith).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_108_2,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
clause_of(c405_2024_norm_108_2,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_108_2,doc_ocs_405_2024,paragraphs([108])).
contract_provenance_page(c405_2024_norm_108_2,doc_ocs_405_2024,pages([13])).
document_unit_parent(c405_2024_norm_108_2,c405_2024_item_108).
contract_legal_relation(c405_2024_norm_108_2,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,act_with_integrity_and_good_faith,none,general).
contract_action_target(c405_2024_norm_108_2,act_with_integrity_and_good_faith,contract_execution).
instance_of(lm_c405_2024_norm_108_2,duty_to_act).
instance_of(lm_c405_2024_norm_108_2,sc_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_108_2,c405_2024_norm_108_2).
legal_moment_bearer(lm_c405_2024_norm_108_2,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c405_2024_norm_108_2,act_with_integrity_and_good_faith).
legal_moment_condition(lm_c405_2024_norm_108_2,none).
legal_moment_part_of_agreement(lm_c405_2024_norm_108_2,contrato_ocs_405_2024).
legal_relation_instance(c405_2024_norm_108_2,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,act_with_integrity_and_good_faith).
contract_source_unit(doc_ocs_405_2024,109,'12.Parágrafo Primeiro','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
contract_source_location(doc_ocs_405_2024,109,[13]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_109,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
clause_of(c405_2024_item_109,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_109,doc_ocs_405_2024,paragraphs([109])).
contract_provenance_page(c405_2024_item_109,doc_ocs_405_2024,pages([13])).
contract_source_unit(doc_ocs_405_2024,110,'12.Parágrafo Primeiro.I.','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
contract_source_location(doc_ocs_405_2024,110,[13]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_110,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro – I.','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
clause_of(c405_2024_item_110,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_110,doc_ocs_405_2024,paragraphs([110])).
contract_provenance_page(c405_2024_item_110,doc_ocs_405_2024,pages([13])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_110_1,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro – I.','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
clause_of(c405_2024_norm_110_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_110_1,doc_ocs_405_2024,paragraphs([110])).
contract_provenance_page(c405_2024_norm_110_1,doc_ocs_405_2024,pages([13])).
document_unit_parent(c405_2024_norm_110_1,c405_2024_item_110).
contract_legal_relation(c405_2024_norm_110_1,duty_to_omit,amm_tecnologia_e_servicos_de_informatica_sa,offer_or_accept_improper_advantage,none,general).
contract_action_target(c405_2024_norm_110_1,offer_or_accept_improper_advantage,contract_execution).
instance_of(lm_c405_2024_norm_110_1,duty_to_omit).
instance_of(lm_c405_2024_norm_110_1,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_110_1,c405_2024_norm_110_1).
legal_moment_bearer(lm_c405_2024_norm_110_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_110_1,offer_or_accept_improper_advantage).
legal_moment_condition(lm_c405_2024_norm_110_1,none).
legal_moment_part_of_agreement(lm_c405_2024_norm_110_1,contrato_ocs_405_2024).
legal_relation_instance(c405_2024_norm_110_1,duty_to_omit,amm_tecnologia_e_servicos_de_informatica_sa,offer_or_accept_improper_advantage).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_110_2,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro – I.','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
clause_of(c405_2024_norm_110_2,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_110_2,doc_ocs_405_2024,paragraphs([110])).
contract_provenance_page(c405_2024_norm_110_2,doc_ocs_405_2024,pages([13])).
document_unit_parent(c405_2024_norm_110_2,c405_2024_item_110).
contract_legal_relation(c405_2024_norm_110_2,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,prevent_corruption_by_representatives_and_related_parties,none,general).
contract_action_target(c405_2024_norm_110_2,prevent_corruption_by_representatives_and_related_parties,contract_execution).
instance_of(lm_c405_2024_norm_110_2,duty_to_act).
instance_of(lm_c405_2024_norm_110_2,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_110_2,c405_2024_norm_110_2).
legal_moment_bearer(lm_c405_2024_norm_110_2,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_110_2,prevent_corruption_by_representatives_and_related_parties).
legal_moment_condition(lm_c405_2024_norm_110_2,none).
legal_moment_part_of_agreement(lm_c405_2024_norm_110_2,contrato_ocs_405_2024).
legal_relation_instance(c405_2024_norm_110_2,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,prevent_corruption_by_representatives_and_related_parties).
contract_source_unit(doc_ocs_405_2024,111,'12.Parágrafo Primeiro.II.','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
contract_source_location(doc_ocs_405_2024,111,[14]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_111,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro – II.','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
clause_of(c405_2024_item_111,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_111,doc_ocs_405_2024,paragraphs([111])).
contract_provenance_page(c405_2024_item_111,doc_ocs_405_2024,pages([14])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_111_1,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro – II.','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
clause_of(c405_2024_norm_111_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_111_1,doc_ocs_405_2024,paragraphs([111])).
contract_provenance_page(c405_2024_norm_111_1,doc_ocs_405_2024,pages([14])).
document_unit_parent(c405_2024_norm_111_1,c405_2024_item_111).
contract_legal_relation(c405_2024_norm_111_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,prevent_customer_employee_participation_or_favoritism,none,general).
contract_action_target(c405_2024_norm_111_1,prevent_customer_employee_participation_or_favoritism,contract_execution).
instance_of(lm_c405_2024_norm_111_1,duty_to_act).
instance_of(lm_c405_2024_norm_111_1,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_111_1,c405_2024_norm_111_1).
legal_moment_bearer(lm_c405_2024_norm_111_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_111_1,prevent_customer_employee_participation_or_favoritism).
legal_moment_condition(lm_c405_2024_norm_111_1,none).
legal_moment_part_of_agreement(lm_c405_2024_norm_111_1,contrato_ocs_405_2024).
legal_relation_instance(c405_2024_norm_111_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,prevent_customer_employee_participation_or_favoritism).
contract_source_unit(doc_ocs_405_2024,112,'12.Parágrafo Primeiro.III.','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
contract_source_location(doc_ocs_405_2024,112,[14]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_112,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro – III.','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
clause_of(c405_2024_item_112,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_112,doc_ocs_405_2024,paragraphs([112])).
contract_provenance_page(c405_2024_item_112,doc_ocs_405_2024,pages([14])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_112_1,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro – III.','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
clause_of(c405_2024_norm_112_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_112_1,doc_ocs_405_2024,paragraphs([112])).
contract_provenance_page(c405_2024_norm_112_1,doc_ocs_405_2024,pages([14])).
document_unit_parent(c405_2024_norm_112_1,c405_2024_item_112).
contract_legal_relation(c405_2024_norm_112_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,prevent_allocation_of_customer_employee_relatives,none,general).
contract_action_target(c405_2024_norm_112_1,prevent_allocation_of_customer_employee_relatives,contract_execution).
instance_of(lm_c405_2024_norm_112_1,duty_to_act).
instance_of(lm_c405_2024_norm_112_1,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_112_1,c405_2024_norm_112_1).
legal_moment_bearer(lm_c405_2024_norm_112_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_112_1,prevent_allocation_of_customer_employee_relatives).
legal_moment_condition(lm_c405_2024_norm_112_1,none).
legal_moment_part_of_agreement(lm_c405_2024_norm_112_1,contrato_ocs_405_2024).
legal_relation_instance(c405_2024_norm_112_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,prevent_allocation_of_customer_employee_relatives).
contract_source_unit(doc_ocs_405_2024,113,'12.Parágrafo Primeiro.IV.','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes;').
contract_source_location(doc_ocs_405_2024,113,[14]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_113,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro – IV.','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes;').
clause_of(c405_2024_item_113,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_113,doc_ocs_405_2024,paragraphs([113])).
contract_provenance_page(c405_2024_item_113,doc_ocs_405_2024,pages([14])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_113_1,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro – IV.','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes;').
clause_of(c405_2024_norm_113_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_113_1,doc_ocs_405_2024,paragraphs([113])).
contract_provenance_page(c405_2024_norm_113_1,doc_ocs_405_2024,pages([14])).
document_unit_parent(c405_2024_norm_113_1,c405_2024_item_113).
contract_legal_relation(c405_2024_norm_113_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,comply_with_related_party_ethics_integrity_policies,none,general).
contract_action_target(c405_2024_norm_113_1,comply_with_related_party_ethics_integrity_policies,contract_execution).
instance_of(lm_c405_2024_norm_113_1,duty_to_act).
instance_of(lm_c405_2024_norm_113_1,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_113_1,c405_2024_norm_113_1).
legal_moment_bearer(lm_c405_2024_norm_113_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_113_1,comply_with_related_party_ethics_integrity_policies).
legal_moment_condition(lm_c405_2024_norm_113_1,none).
legal_moment_part_of_agreement(lm_c405_2024_norm_113_1,contrato_ocs_405_2024).
legal_relation_instance(c405_2024_norm_113_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,comply_with_related_party_ethics_integrity_policies).
contract_source_unit(doc_ocs_405_2024,114,'12.Parágrafo Primeiro.V.','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição;').
contract_source_location(doc_ocs_405_2024,114,[14]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_114,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro – V.','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição;').
clause_of(c405_2024_item_114,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_114,doc_ocs_405_2024,paragraphs([114])).
contract_provenance_page(c405_2024_item_114,doc_ocs_405_2024,pages([14])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_114_1,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro – V.','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição;').
clause_of(c405_2024_norm_114_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_114_1,doc_ocs_405_2024,paragraphs([114])).
contract_provenance_page(c405_2024_norm_114_1,doc_ocs_405_2024,pages([14])).
document_unit_parent(c405_2024_norm_114_1,c405_2024_item_114).
contract_legal_relation(c405_2024_norm_114_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,adopt_sustainable_practices,none,general).
contract_action_target(c405_2024_norm_114_1,adopt_sustainable_practices,contract_execution).
instance_of(lm_c405_2024_norm_114_1,duty_to_act).
instance_of(lm_c405_2024_norm_114_1,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_114_1,c405_2024_norm_114_1).
legal_moment_bearer(lm_c405_2024_norm_114_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_114_1,adopt_sustainable_practices).
legal_moment_condition(lm_c405_2024_norm_114_1,none).
legal_moment_part_of_agreement(lm_c405_2024_norm_114_1,contrato_ocs_405_2024).
legal_relation_instance(c405_2024_norm_114_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,adopt_sustainable_practices).
contract_source_unit(doc_ocs_405_2024,115,'12.Parágrafo Primeiro.VI.','VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e').
contract_source_location(doc_ocs_405_2024,115,[14]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_115,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro – VI.','VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e').
clause_of(c405_2024_item_115,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_115,doc_ocs_405_2024,paragraphs([115])).
contract_provenance_page(c405_2024_item_115,doc_ocs_405_2024,pages([14])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_115_1,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro – VI.','VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e').
clause_of(c405_2024_norm_115_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_115_1,doc_ocs_405_2024,paragraphs([115])).
contract_provenance_page(c405_2024_norm_115_1,doc_ocs_405_2024,pages([14])).
document_unit_parent(c405_2024_norm_115_1,c405_2024_item_115).
contract_legal_relation(c405_2024_norm_115_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,inform_customer_of_potential_conflict_and_mitigation,if_potential_conflict,general).
contract_action_target(c405_2024_norm_115_1,inform_customer_of_potential_conflict_and_mitigation,contract_execution).
instance_of(lm_c405_2024_norm_115_1,duty_to_act).
instance_of(lm_c405_2024_norm_115_1,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_115_1,c405_2024_norm_115_1).
legal_moment_bearer(lm_c405_2024_norm_115_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_115_1,inform_customer_of_potential_conflict_and_mitigation).
legal_moment_condition(lm_c405_2024_norm_115_1,if_potential_conflict).
legal_moment_part_of_agreement(lm_c405_2024_norm_115_1,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,116,'12.Parágrafo Primeiro.VII.','VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato.').
contract_source_location(doc_ocs_405_2024,116,[14]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_116,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro – VII.','VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato.').
clause_of(c405_2024_item_116,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_116,doc_ocs_405_2024,paragraphs([116])).
contract_provenance_page(c405_2024_item_116,doc_ocs_405_2024,pages([14])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_116_1,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro – VII.','VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato.').
clause_of(c405_2024_norm_116_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_116_1,doc_ocs_405_2024,paragraphs([116])).
contract_provenance_page(c405_2024_norm_116_1,doc_ocs_405_2024,pages([14])).
document_unit_parent(c405_2024_norm_116_1,c405_2024_item_116).
contract_legal_relation(c405_2024_norm_116_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,notify_customer_of_anticorruption_investigation,if_investigation_or_proceeding,general).
contract_action_target(c405_2024_norm_116_1,notify_customer_of_anticorruption_investigation,contract_execution).
instance_of(lm_c405_2024_norm_116_1,duty_to_act).
instance_of(lm_c405_2024_norm_116_1,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_116_1,c405_2024_norm_116_1).
legal_moment_bearer(lm_c405_2024_norm_116_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_116_1,notify_customer_of_anticorruption_investigation).
legal_moment_condition(lm_c405_2024_norm_116_1,if_investigation_or_proceeding).
legal_moment_part_of_agreement(lm_c405_2024_norm_116_1,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,117,'12.Parágrafo Segundo','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
contract_source_location(doc_ocs_405_2024,117,[14]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_117,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Segundo','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
clause_of(c405_2024_item_117,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_117,doc_ocs_405_2024,paragraphs([117])).
contract_provenance_page(c405_2024_item_117,doc_ocs_405_2024,pages([14])).
contract_source_unit(doc_ocs_405_2024,118,'12.Parágrafo Terceiro','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
contract_source_location(doc_ocs_405_2024,118,[14]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_118,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Terceiro','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
clause_of(c405_2024_item_118,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_118,doc_ocs_405_2024,paragraphs([118])).
contract_provenance_page(c405_2024_item_118,doc_ocs_405_2024,pages([14])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_118_1,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Terceiro','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
clause_of(c405_2024_norm_118_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_118_1,doc_ocs_405_2024,paragraphs([118])).
contract_provenance_page(c405_2024_norm_118_1,doc_ocs_405_2024,pages([14])).
document_unit_parent(c405_2024_norm_118_1,c405_2024_item_118).
contract_legal_relation(c405_2024_norm_118_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,remove_disqualified_workers_and_notify_customer,if_prohibited_participation_detected,general).
contract_action_target(c405_2024_norm_118_1,remove_disqualified_workers_and_notify_customer,contract_execution).
instance_of(lm_c405_2024_norm_118_1,duty_to_act).
instance_of(lm_c405_2024_norm_118_1,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_118_1,c405_2024_norm_118_1).
legal_moment_bearer(lm_c405_2024_norm_118_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_118_1,remove_disqualified_workers_and_notify_customer).
legal_moment_condition(lm_c405_2024_norm_118_1,if_prohibited_participation_detected).
legal_moment_part_of_agreement(lm_c405_2024_norm_118_1,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,119,'12.Parágrafo Quarto','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
contract_source_location(doc_ocs_405_2024,119,[15]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_119,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Quarto','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
clause_of(c405_2024_item_119,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_119,doc_ocs_405_2024,paragraphs([119])).
contract_provenance_page(c405_2024_item_119,doc_ocs_405_2024,pages([15])).
contract_source_unit(doc_ocs_405_2024,120,'12.Parágrafo Quinto','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
contract_source_location(doc_ocs_405_2024,120,[15]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_120,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Quinto','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
clause_of(c405_2024_item_120,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_120,doc_ocs_405_2024,paragraphs([120])).
contract_provenance_page(c405_2024_item_120,doc_ocs_405_2024,pages([15])).
contract_source_unit(doc_ocs_405_2024,121,'13.cap','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
contract_source_location(doc_ocs_405_2024,121,[15]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_121,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
clause_of(c405_2024_item_121,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_121,doc_ocs_405_2024,paragraphs([121])).
contract_provenance_page(c405_2024_item_121,doc_ocs_405_2024,pages([15])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_121_1,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
clause_of(c405_2024_norm_121_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_121_1,doc_ocs_405_2024,paragraphs([121])).
contract_provenance_page(c405_2024_norm_121_1,doc_ocs_405_2024,pages([15])).
document_unit_parent(c405_2024_norm_121_1,c405_2024_item_121).
contract_legal_relation(c405_2024_norm_121_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,ensure_staff_confidentiality_adherence,none,general).
contract_action_target(c405_2024_norm_121_1,ensure_staff_confidentiality_adherence,contract_execution).
instance_of(lm_c405_2024_norm_121_1,duty_to_act).
instance_of(lm_c405_2024_norm_121_1,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_121_1,c405_2024_norm_121_1).
legal_moment_bearer(lm_c405_2024_norm_121_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_121_1,ensure_staff_confidentiality_adherence).
legal_moment_condition(lm_c405_2024_norm_121_1,none).
legal_moment_part_of_agreement(lm_c405_2024_norm_121_1,contrato_ocs_405_2024).
legal_relation_instance(c405_2024_norm_121_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,ensure_staff_confidentiality_adherence).
contract_source_unit(doc_ocs_405_2024,122,'13.cap.I.','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
contract_source_location(doc_ocs_405_2024,122,[15]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_122,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – I.','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
clause_of(c405_2024_item_122,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_122,doc_ocs_405_2024,paragraphs([122])).
contract_provenance_page(c405_2024_item_122,doc_ocs_405_2024,pages([15])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_122_1,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – I.','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
clause_of(c405_2024_norm_122_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_122_1,doc_ocs_405_2024,paragraphs([122])).
contract_provenance_page(c405_2024_norm_122_1,doc_ocs_405_2024,pages([15])).
document_unit_parent(c405_2024_norm_122_1,c405_2024_item_122).
contract_legal_relation(c405_2024_norm_122_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,comply_with_information_security_policy,none,general).
contract_action_target(c405_2024_norm_122_1,comply_with_information_security_policy,customer_information).
instance_of(lm_c405_2024_norm_122_1,duty_to_act).
instance_of(lm_c405_2024_norm_122_1,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_122_1,c405_2024_norm_122_1).
legal_moment_bearer(lm_c405_2024_norm_122_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_122_1,comply_with_information_security_policy).
legal_moment_condition(lm_c405_2024_norm_122_1,none).
legal_moment_part_of_agreement(lm_c405_2024_norm_122_1,contrato_ocs_405_2024).
legal_relation_instance(c405_2024_norm_122_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,comply_with_information_security_policy).
contract_source_unit(doc_ocs_405_2024,123,'13.cap.II.','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
contract_source_location(doc_ocs_405_2024,123,[15]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_123,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – II.','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
clause_of(c405_2024_item_123,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_123,doc_ocs_405_2024,paragraphs([123])).
contract_provenance_page(c405_2024_item_123,doc_ocs_405_2024,pages([15])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_123_1,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – II.','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
clause_of(c405_2024_norm_123_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_123_1,doc_ocs_405_2024,paragraphs([123])).
contract_provenance_page(c405_2024_norm_123_1,doc_ocs_405_2024,pages([15])).
document_unit_parent(c405_2024_norm_123_1,c405_2024_item_123).
contract_legal_relation(c405_2024_norm_123_1,duty_to_omit,amm_tecnologia_e_servicos_de_informatica_sa,access_confidential_information_without_written_authorization,none,general).
contract_action_target(c405_2024_norm_123_1,access_confidential_information_without_written_authorization,customer_confidential_information).
instance_of(lm_c405_2024_norm_123_1,duty_to_omit).
instance_of(lm_c405_2024_norm_123_1,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_123_1,c405_2024_norm_123_1).
legal_moment_bearer(lm_c405_2024_norm_123_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_123_1,access_confidential_information_without_written_authorization).
legal_moment_condition(lm_c405_2024_norm_123_1,none).
legal_moment_part_of_agreement(lm_c405_2024_norm_123_1,contrato_ocs_405_2024).
legal_relation_instance(c405_2024_norm_123_1,duty_to_omit,amm_tecnologia_e_servicos_de_informatica_sa,access_confidential_information_without_written_authorization).
contract_source_unit(doc_ocs_405_2024,124,'13.cap.III.','III. sempre que tiver acesso às informações mencionadas no inciso anterior:').
contract_source_location(doc_ocs_405_2024,124,[15]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_124,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – III.','III. sempre que tiver acesso às informações mencionadas no inciso anterior:').
clause_of(c405_2024_item_124,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_124,doc_ocs_405_2024,paragraphs([124])).
contract_provenance_page(c405_2024_item_124,doc_ocs_405_2024,pages([15])).
contract_source_unit(doc_ocs_405_2024,125,'13.cap.4','a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato;').
contract_source_location(doc_ocs_405_2024,125,[15]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_125,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – a)','a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato;').
clause_of(c405_2024_item_125,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_125,doc_ocs_405_2024,paragraphs([125])).
contract_provenance_page(c405_2024_item_125,doc_ocs_405_2024,pages([15])).
contract_source_unit(doc_ocs_405_2024,126,'13.cap.5','b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e').
contract_source_location(doc_ocs_405_2024,126,[15]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_126,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – b)','b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e').
clause_of(c405_2024_item_126,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_126,doc_ocs_405_2024,paragraphs([126])).
contract_provenance_page(c405_2024_item_126,doc_ocs_405_2024,pages([15])).
contract_source_unit(doc_ocs_405_2024,127,'13.cap.6','c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
contract_source_location(doc_ocs_405_2024,127,[15]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_127,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – c)','c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
clause_of(c405_2024_item_127,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_127,doc_ocs_405_2024,paragraphs([127])).
contract_provenance_page(c405_2024_item_127,doc_ocs_405_2024,pages([15])).
contract_source_unit(doc_ocs_405_2024,128,'13.cap.IV.','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
contract_source_location(doc_ocs_405_2024,128,[15,16]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_128,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – IV.','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
clause_of(c405_2024_item_128,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_128,doc_ocs_405_2024,paragraphs([128])).
contract_provenance_page(c405_2024_item_128,doc_ocs_405_2024,pages([15,16])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_128_1,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – IV.','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
clause_of(c405_2024_norm_128_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_128_1,doc_ocs_405_2024,paragraphs([128])).
contract_provenance_page(c405_2024_norm_128_1,doc_ocs_405_2024,pages([15,16])).
document_unit_parent(c405_2024_norm_128_1,c405_2024_item_128).
contract_legal_relation(c405_2024_norm_128_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,return_customer_material,at_contract_end,general).
contract_action_target(c405_2024_norm_128_1,return_customer_material,customer_material).
instance_of(lm_c405_2024_norm_128_1,duty_to_act).
instance_of(lm_c405_2024_norm_128_1,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_128_1,c405_2024_norm_128_1).
legal_moment_bearer(lm_c405_2024_norm_128_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_128_1,return_customer_material).
legal_moment_condition(lm_c405_2024_norm_128_1,at_contract_end).
legal_moment_part_of_agreement(lm_c405_2024_norm_128_1,contrato_ocs_405_2024).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_128_2,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – IV.','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
clause_of(c405_2024_norm_128_2,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_128_2,doc_ocs_405_2024,paragraphs([128])).
contract_provenance_page(c405_2024_norm_128_2,doc_ocs_405_2024,pages([15,16])).
document_unit_parent(c405_2024_norm_128_2,c405_2024_item_128).
contract_legal_relation(c405_2024_norm_128_2,duty_to_omit,amm_tecnologia_e_servicos_de_informatica_sa,use_confidential_information_after_contract_end,if_accessed,general).
contract_action_target(c405_2024_norm_128_2,use_confidential_information_after_contract_end,customer_confidential_information).
instance_of(lm_c405_2024_norm_128_2,duty_to_omit).
instance_of(lm_c405_2024_norm_128_2,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_128_2,c405_2024_norm_128_2).
legal_moment_bearer(lm_c405_2024_norm_128_2,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_128_2,use_confidential_information_after_contract_end).
legal_moment_condition(lm_c405_2024_norm_128_2,if_accessed).
legal_moment_part_of_agreement(lm_c405_2024_norm_128_2,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,129,'13.cap.V.','V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
contract_source_location(doc_ocs_405_2024,129,[16]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_129,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – V.','V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
clause_of(c405_2024_item_129,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_129,doc_ocs_405_2024,paragraphs([129])).
contract_provenance_page(c405_2024_item_129,doc_ocs_405_2024,pages([16])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_129_1,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – V.','V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
clause_of(c405_2024_norm_129_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_129_1,doc_ocs_405_2024,paragraphs([129])).
contract_provenance_page(c405_2024_norm_129_1,doc_ocs_405_2024,pages([16])).
document_unit_parent(c405_2024_norm_129_1,c405_2024_item_129).
contract_legal_relation(c405_2024_norm_129_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,present_staff_confidentiality_terms,before_service_if_staff_will_access_confidential_information_or_replaced,general).
contract_action_target(c405_2024_norm_129_1,present_staff_confidentiality_terms,provider_staff).
instance_of(lm_c405_2024_norm_129_1,duty_to_act).
instance_of(lm_c405_2024_norm_129_1,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_129_1,c405_2024_norm_129_1).
legal_moment_bearer(lm_c405_2024_norm_129_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_129_1,present_staff_confidentiality_terms).
legal_moment_condition(lm_c405_2024_norm_129_1,before_service_if_staff_will_access_confidential_information_or_replaced).
legal_moment_part_of_agreement(lm_c405_2024_norm_129_1,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,130,'13.cap.VI.','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
contract_source_location(doc_ocs_405_2024,130,[16]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_130,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – VI.','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of(c405_2024_item_130,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_130,doc_ocs_405_2024,paragraphs([130])).
contract_provenance_page(c405_2024_item_130,doc_ocs_405_2024,pages([16])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_130_1,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – VI.','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of(c405_2024_norm_130_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_130_1,doc_ocs_405_2024,paragraphs([130])).
contract_provenance_page(c405_2024_norm_130_1,doc_ocs_405_2024,pages([16])).
document_unit_parent(c405_2024_norm_130_1,c405_2024_item_130).
contract_legal_relation(c405_2024_norm_130_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,observe_signed_representative_confidentiality_term,none,general).
contract_action_target(c405_2024_norm_130_1,observe_signed_representative_confidentiality_term,customer_confidential_information).
instance_of(lm_c405_2024_norm_130_1,duty_to_act).
instance_of(lm_c405_2024_norm_130_1,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_130_1,c405_2024_norm_130_1).
legal_moment_bearer(lm_c405_2024_norm_130_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_130_1,observe_signed_representative_confidentiality_term).
legal_moment_condition(lm_c405_2024_norm_130_1,none).
legal_moment_part_of_agreement(lm_c405_2024_norm_130_1,contrato_ocs_405_2024).
legal_relation_instance(c405_2024_norm_130_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,observe_signed_representative_confidentiality_term).
contract_source_unit(doc_ocs_405_2024,131,'14.cap','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que: I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular; II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO; V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação; VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados; IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais; X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais; XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas; XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais; XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada; XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
contract_source_location(doc_ocs_405_2024,131,[16,17,18]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_131,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que: I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular; II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO; V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação; VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados; IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais; X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais; XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas; XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais; XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada; XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
clause_of(c405_2024_item_131,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_131,doc_ocs_405_2024,paragraphs([131])).
contract_provenance_page(c405_2024_item_131,doc_ocs_405_2024,pages([16,17,18])).
contract_source_unit(doc_ocs_405_2024,132,'14.Parágrafo Primeiro','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
contract_source_location(doc_ocs_405_2024,132,[18]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_132,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Primeiro','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
clause_of(c405_2024_item_132,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_132,doc_ocs_405_2024,paragraphs([132])).
contract_provenance_page(c405_2024_item_132,doc_ocs_405_2024,pages([18])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_132_1,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Primeiro','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
clause_of(c405_2024_norm_132_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_132_1,doc_ocs_405_2024,paragraphs([132])).
contract_provenance_page(c405_2024_norm_132_1,doc_ocs_405_2024,pages([18])).
document_unit_parent(c405_2024_norm_132_1,c405_2024_item_132).
contract_legal_relation(c405_2024_norm_132_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,assume_processor_responsibility,if_processing_and_no_exception,general).
contract_action_target(c405_2024_norm_132_1,assume_processor_responsibility,personal_data).
instance_of(lm_c405_2024_norm_132_1,duty_to_act).
instance_of(lm_c405_2024_norm_132_1,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_132_1,c405_2024_norm_132_1).
legal_moment_bearer(lm_c405_2024_norm_132_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_132_1,assume_processor_responsibility).
legal_moment_condition(lm_c405_2024_norm_132_1,if_processing_and_no_exception).
legal_moment_part_of_agreement(lm_c405_2024_norm_132_1,contrato_ocs_405_2024).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_132_2,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Primeiro','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
clause_of(c405_2024_norm_132_2,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_132_2,doc_ocs_405_2024,paragraphs([132])).
contract_provenance_page(c405_2024_norm_132_2,doc_ocs_405_2024,pages([18])).
document_unit_parent(c405_2024_norm_132_2,c405_2024_item_132).
contract_legal_relation(c405_2024_norm_132_2,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,assume_controller_responsibility,if_processing_and_no_exception,general).
contract_action_target(c405_2024_norm_132_2,assume_controller_responsibility,personal_data).
instance_of(lm_c405_2024_norm_132_2,duty_to_act).
instance_of(lm_c405_2024_norm_132_2,sc_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_132_2,c405_2024_norm_132_2).
legal_moment_bearer(lm_c405_2024_norm_132_2,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c405_2024_norm_132_2,assume_controller_responsibility).
legal_moment_condition(lm_c405_2024_norm_132_2,if_processing_and_no_exception).
legal_moment_part_of_agreement(lm_c405_2024_norm_132_2,contrato_ocs_405_2024).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_132_3,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Primeiro','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
clause_of(c405_2024_norm_132_3,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_132_3,doc_ocs_405_2024,paragraphs([132])).
contract_provenance_page(c405_2024_norm_132_3,doc_ocs_405_2024,pages([18])).
document_unit_parent(c405_2024_norm_132_3,c405_2024_item_132).
contract_legal_relation(c405_2024_norm_132_3,subjection,amm_tecnologia_e_servicos_de_informatica_sa,be_equated_to_data_controller,if_privacy_law_or_instruction_breach,general).
contract_action_target(c405_2024_norm_132_3,be_equated_to_data_controller,personal_data).
instance_of(lm_c405_2024_norm_132_3,subjection).
instance_of(lm_c405_2024_norm_132_3,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_132_3,c405_2024_norm_132_3).
legal_moment_bearer(lm_c405_2024_norm_132_3,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_132_3,be_equated_to_data_controller).
legal_moment_condition(lm_c405_2024_norm_132_3,if_privacy_law_or_instruction_breach).
legal_moment_part_of_agreement(lm_c405_2024_norm_132_3,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,133,'14.Parágrafo Segundo','Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato.').
contract_source_location(doc_ocs_405_2024,133,[18]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_133,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Segundo','Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato.').
clause_of(c405_2024_item_133,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_133,doc_ocs_405_2024,paragraphs([133])).
contract_provenance_page(c405_2024_item_133,doc_ocs_405_2024,pages([18])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_133_1,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Segundo','Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato.').
clause_of(c405_2024_norm_133_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_133_1,doc_ocs_405_2024,paragraphs([133])).
contract_provenance_page(c405_2024_norm_133_1,doc_ocs_405_2024,pages([18])).
document_unit_parent(c405_2024_norm_133_1,c405_2024_item_133).
contract_legal_relation(c405_2024_norm_133_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,define_own_processing_legal_bases,if_independent_controller_for_listed_data,general).
contract_action_target(c405_2024_norm_133_1,define_own_processing_legal_bases,personal_data).
instance_of(lm_c405_2024_norm_133_1,duty_to_act).
instance_of(lm_c405_2024_norm_133_1,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_133_1,c405_2024_norm_133_1).
legal_moment_bearer(lm_c405_2024_norm_133_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_133_1,define_own_processing_legal_bases).
legal_moment_condition(lm_c405_2024_norm_133_1,if_independent_controller_for_listed_data).
legal_moment_part_of_agreement(lm_c405_2024_norm_133_1,contrato_ocs_405_2024).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_133_2,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Segundo','Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato.').
clause_of(c405_2024_norm_133_2,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_133_2,doc_ocs_405_2024,paragraphs([133])).
contract_provenance_page(c405_2024_norm_133_2,doc_ocs_405_2024,pages([18])).
document_unit_parent(c405_2024_norm_133_2,c405_2024_item_133).
contract_legal_relation(c405_2024_norm_133_2,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,define_own_processing_legal_bases,if_independent_controller_for_listed_data,general).
contract_action_target(c405_2024_norm_133_2,define_own_processing_legal_bases,personal_data).
instance_of(lm_c405_2024_norm_133_2,duty_to_act).
instance_of(lm_c405_2024_norm_133_2,sc_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_133_2,c405_2024_norm_133_2).
legal_moment_bearer(lm_c405_2024_norm_133_2,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c405_2024_norm_133_2,define_own_processing_legal_bases).
legal_moment_condition(lm_c405_2024_norm_133_2,if_independent_controller_for_listed_data).
legal_moment_part_of_agreement(lm_c405_2024_norm_133_2,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,134,'14.Parágrafo Terceiro','Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato.').
contract_source_location(doc_ocs_405_2024,134,[18]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_134,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Terceiro','Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato.').
clause_of(c405_2024_item_134,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_134,doc_ocs_405_2024,paragraphs([134])).
contract_provenance_page(c405_2024_item_134,doc_ocs_405_2024,pages([18])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_134_1,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Terceiro','Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato.').
clause_of(c405_2024_norm_134_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_134_1,doc_ocs_405_2024,paragraphs([134])).
contract_provenance_page(c405_2024_norm_134_1,doc_ocs_405_2024,pages([18])).
document_unit_parent(c405_2024_norm_134_1,c405_2024_item_134).
contract_legal_relation(c405_2024_norm_134_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,assume_liability_for_third_party_data_misuse,if_third_party_data_provided_and_breach_proven,general).
contract_action_target(c405_2024_norm_134_1,assume_liability_for_third_party_data_misuse,personal_data).
instance_of(lm_c405_2024_norm_134_1,duty_to_act).
instance_of(lm_c405_2024_norm_134_1,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_134_1,c405_2024_norm_134_1).
legal_moment_bearer(lm_c405_2024_norm_134_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_134_1,assume_liability_for_third_party_data_misuse).
legal_moment_condition(lm_c405_2024_norm_134_1,if_third_party_data_provided_and_breach_proven).
legal_moment_part_of_agreement(lm_c405_2024_norm_134_1,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,135,'14.Parágrafo Quarto','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
contract_source_location(doc_ocs_405_2024,135,[18,19]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_135,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Quarto','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
clause_of(c405_2024_item_135,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_135,doc_ocs_405_2024,paragraphs([135])).
contract_provenance_page(c405_2024_item_135,doc_ocs_405_2024,pages([18,19])).
contract_source_unit(doc_ocs_405_2024,136,'14.Parágrafo Quinto','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
contract_source_location(doc_ocs_405_2024,136,[19]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_136,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Quinto','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
clause_of(c405_2024_item_136,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_136,doc_ocs_405_2024,paragraphs([136])).
contract_provenance_page(c405_2024_item_136,doc_ocs_405_2024,pages([19])).
contract_source_unit(doc_ocs_405_2024,137,'14.Parágrafo Sexto','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
contract_source_location(doc_ocs_405_2024,137,[19]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_137,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Sexto','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
clause_of(c405_2024_item_137,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_137,doc_ocs_405_2024,paragraphs([137])).
contract_provenance_page(c405_2024_item_137,doc_ocs_405_2024,pages([19])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_137_1,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Sexto','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
clause_of(c405_2024_norm_137_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_137_1,doc_ocs_405_2024,paragraphs([137])).
contract_provenance_page(c405_2024_norm_137_1,doc_ocs_405_2024,pages([19])).
document_unit_parent(c405_2024_norm_137_1,c405_2024_item_137).
contract_legal_relation(c405_2024_norm_137_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,obtain_consent_and_inform_data_subjects,if_consent_required,general).
contract_action_target(c405_2024_norm_137_1,obtain_consent_and_inform_data_subjects,personal_data).
instance_of(lm_c405_2024_norm_137_1,duty_to_act).
instance_of(lm_c405_2024_norm_137_1,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_137_1,c405_2024_norm_137_1).
legal_moment_bearer(lm_c405_2024_norm_137_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_137_1,obtain_consent_and_inform_data_subjects).
legal_moment_condition(lm_c405_2024_norm_137_1,if_consent_required).
legal_moment_part_of_agreement(lm_c405_2024_norm_137_1,contrato_ocs_405_2024).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_137_2,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Sexto','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
clause_of(c405_2024_norm_137_2,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_137_2,doc_ocs_405_2024,paragraphs([137])).
contract_provenance_page(c405_2024_norm_137_2,doc_ocs_405_2024,pages([19])).
document_unit_parent(c405_2024_norm_137_2,c405_2024_item_137).
contract_legal_relation(c405_2024_norm_137_2,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,obtain_consent_and_inform_data_subjects,if_consent_required,general).
contract_action_target(c405_2024_norm_137_2,obtain_consent_and_inform_data_subjects,personal_data).
instance_of(lm_c405_2024_norm_137_2,duty_to_act).
instance_of(lm_c405_2024_norm_137_2,sc_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_137_2,c405_2024_norm_137_2).
legal_moment_bearer(lm_c405_2024_norm_137_2,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c405_2024_norm_137_2,obtain_consent_and_inform_data_subjects).
legal_moment_condition(lm_c405_2024_norm_137_2,if_consent_required).
legal_moment_part_of_agreement(lm_c405_2024_norm_137_2,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,138,'15.cap','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
contract_source_location(doc_ocs_405_2024,138,[19]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_138,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
clause_of(c405_2024_item_138,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_138,doc_ocs_405_2024,paragraphs([138])).
contract_provenance_page(c405_2024_item_138,doc_ocs_405_2024,pages([19])).
contract_source_unit(doc_ocs_405_2024,139,'15.cap.I.','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
contract_source_location(doc_ocs_405_2024,139,[19]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_139,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – I.','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
clause_of(c405_2024_item_139,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_139,doc_ocs_405_2024,paragraphs([139])).
contract_provenance_page(c405_2024_item_139,doc_ocs_405_2024,pages([19])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_139_1,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – I.','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
clause_of(c405_2024_norm_139_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_139_1,doc_ocs_405_2024,paragraphs([139])).
contract_provenance_page(c405_2024_norm_139_1,doc_ocs_405_2024,pages([19])).
document_unit_parent(c405_2024_norm_139_1,c405_2024_item_139).
contract_legal_relation(c405_2024_norm_139_1,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,pay_contracted_amounts,subject_to_payment_conditions,general).
contract_action_target(c405_2024_norm_139_1,pay_contracted_amounts,contract_price).
instance_of(lm_c405_2024_norm_139_1,duty_to_act).
instance_of(lm_c405_2024_norm_139_1,sc_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_139_1,c405_2024_norm_139_1).
legal_moment_bearer(lm_c405_2024_norm_139_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c405_2024_norm_139_1,pay_contracted_amounts).
legal_moment_condition(lm_c405_2024_norm_139_1,subject_to_payment_conditions).
legal_moment_part_of_agreement(lm_c405_2024_norm_139_1,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,140,'15.cap.II.','II. designar, como Gestor do Contrato, Eduardo Carneiro da Cunha, que atualmente exerce a função de Coordenador de Serviços da ATI/DESET/GINF, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
contract_source_location(doc_ocs_405_2024,140,[19]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_140,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – II.','II. designar, como Gestor do Contrato, Eduardo Carneiro da Cunha, que atualmente exerce a função de Coordenador de Serviços da ATI/DESET/GINF, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of(c405_2024_item_140,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_140,doc_ocs_405_2024,paragraphs([140])).
contract_provenance_page(c405_2024_item_140,doc_ocs_405_2024,pages([19])).
contract_source_unit(doc_ocs_405_2024,141,'15.cap.III.','III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, Carlos Frederico Liberato Lopes, Danilo Michalczuk Taveira, Gedir Fabiano de Moraes Gonçalves;').
contract_source_location(doc_ocs_405_2024,141,[19]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_141,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – III.','III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, Carlos Frederico Liberato Lopes, Danilo Michalczuk Taveira, Gedir Fabiano de Moraes Gonçalves;').
clause_of(c405_2024_item_141,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_141,doc_ocs_405_2024,paragraphs([141])).
contract_provenance_page(c405_2024_item_141,doc_ocs_405_2024,pages([19])).
contract_source_unit(doc_ocs_405_2024,142,'15.cap.IV.','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
contract_source_location(doc_ocs_405_2024,142,[19]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_142,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – IV.','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
clause_of(c405_2024_item_142,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_142,doc_ocs_405_2024,paragraphs([142])).
contract_provenance_page(c405_2024_item_142,doc_ocs_405_2024,pages([19])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_142_1,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – IV.','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
clause_of(c405_2024_norm_142_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_142_1,doc_ocs_405_2024,paragraphs([142])).
contract_provenance_page(c405_2024_norm_142_1,doc_ocs_405_2024,pages([19])).
document_unit_parent(c405_2024_norm_142_1,c405_2024_item_142).
contract_legal_relation(c405_2024_norm_142_1,permission_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,change_contract_manager,with_written_notice,general).
contract_action_target(c405_2024_norm_142_1,change_contract_manager,contract_management).
instance_of(lm_c405_2024_norm_142_1,permission_to_act).
instance_of(lm_c405_2024_norm_142_1,sc_entitlement).
legal_moment_source(lm_c405_2024_norm_142_1,c405_2024_norm_142_1).
legal_moment_bearer(lm_c405_2024_norm_142_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c405_2024_norm_142_1,change_contract_manager).
legal_moment_condition(lm_c405_2024_norm_142_1,with_written_notice).
legal_moment_part_of_agreement(lm_c405_2024_norm_142_1,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,143,'15.cap.V.','V. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato;').
contract_source_location(doc_ocs_405_2024,143,[19]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_143,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – V.','V. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato;').
clause_of(c405_2024_item_143,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_143,doc_ocs_405_2024,paragraphs([143])).
contract_provenance_page(c405_2024_item_143,doc_ocs_405_2024,pages([19])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_143_1,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – V.','V. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato;').
clause_of(c405_2024_norm_143_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_143_1,doc_ocs_405_2024,paragraphs([143])).
contract_provenance_page(c405_2024_norm_143_1,doc_ocs_405_2024,pages([19])).
document_unit_parent(c405_2024_norm_143_1,c405_2024_item_143).
contract_legal_relation(c405_2024_norm_143_1,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,designate_acceptance_committee,none,general).
contract_action_target(c405_2024_norm_143_1,designate_acceptance_committee,contract_management).
instance_of(lm_c405_2024_norm_143_1,duty_to_act).
instance_of(lm_c405_2024_norm_143_1,sc_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_143_1,c405_2024_norm_143_1).
legal_moment_bearer(lm_c405_2024_norm_143_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c405_2024_norm_143_1,designate_acceptance_committee).
legal_moment_condition(lm_c405_2024_norm_143_1,none).
legal_moment_part_of_agreement(lm_c405_2024_norm_143_1,contrato_ocs_405_2024).
legal_relation_instance(c405_2024_norm_143_1,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,designate_acceptance_committee).
contract_source_unit(doc_ocs_405_2024,144,'15.cap.VI.','VI. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
contract_source_location(doc_ocs_405_2024,144,[20]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_144,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – VI.','VI. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
clause_of(c405_2024_item_144,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_144,doc_ocs_405_2024,paragraphs([144])).
contract_provenance_page(c405_2024_item_144,doc_ocs_405_2024,pages([20])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_144_1,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – VI.','VI. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
clause_of(c405_2024_norm_144_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_144_1,doc_ocs_405_2024,paragraphs([144])).
contract_provenance_page(c405_2024_norm_144_1,doc_ocs_405_2024,pages([20])).
document_unit_parent(c405_2024_norm_144_1,c405_2024_item_144).
contract_legal_relation(c405_2024_norm_144_1,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,provide_access_to_ethics_integrity_and_security_policies,if_customer_manager_requested,general).
contract_action_target(c405_2024_norm_144_1,provide_access_to_ethics_integrity_and_security_policies,customer_policies).
instance_of(lm_c405_2024_norm_144_1,duty_to_act).
instance_of(lm_c405_2024_norm_144_1,sc_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_144_1,c405_2024_norm_144_1).
legal_moment_bearer(lm_c405_2024_norm_144_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c405_2024_norm_144_1,provide_access_to_ethics_integrity_and_security_policies).
legal_moment_condition(lm_c405_2024_norm_144_1,if_customer_manager_requested).
legal_moment_part_of_agreement(lm_c405_2024_norm_144_1,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,145,'15.cap.VII.','VII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
contract_source_location(doc_ocs_405_2024,145,[20]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_145,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – VII.','VII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
clause_of(c405_2024_item_145,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_145,doc_ocs_405_2024,paragraphs([145])).
contract_provenance_page(c405_2024_item_145,doc_ocs_405_2024,pages([20])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_145_1,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – VII.','VII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
clause_of(c405_2024_norm_145_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_145_1,doc_ocs_405_2024,paragraphs([145])).
contract_provenance_page(c405_2024_norm_145_1,doc_ocs_405_2024,pages([20])).
document_unit_parent(c405_2024_norm_145_1,c405_2024_item_145).
contract_legal_relation(c405_2024_norm_145_1,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,provide_information_needed_for_services,none,general).
contract_action_target(c405_2024_norm_145_1,provide_information_needed_for_services,contract_execution).
instance_of(lm_c405_2024_norm_145_1,duty_to_act).
instance_of(lm_c405_2024_norm_145_1,sc_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_145_1,c405_2024_norm_145_1).
legal_moment_bearer(lm_c405_2024_norm_145_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c405_2024_norm_145_1,provide_information_needed_for_services).
legal_moment_condition(lm_c405_2024_norm_145_1,none).
legal_moment_part_of_agreement(lm_c405_2024_norm_145_1,contrato_ocs_405_2024).
legal_relation_instance(c405_2024_norm_145_1,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,provide_information_needed_for_services).
contract_source_unit(doc_ocs_405_2024,146,'15.cap.VIII.','VIII. comunicar ao CONTRATADO, por escrito:').
contract_source_location(doc_ocs_405_2024,146,[20]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_146,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – VIII.','VIII. comunicar ao CONTRATADO, por escrito:').
clause_of(c405_2024_item_146,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_146,doc_ocs_405_2024,paragraphs([146])).
contract_provenance_page(c405_2024_item_146,doc_ocs_405_2024,pages([20])).
contract_source_unit(doc_ocs_405_2024,147,'15.cap.9','a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato;').
contract_source_location(doc_ocs_405_2024,147,[20]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_147,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – a)','a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato;').
clause_of(c405_2024_item_147,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_147,doc_ocs_405_2024,paragraphs([147])).
contract_provenance_page(c405_2024_item_147,doc_ocs_405_2024,pages([20])).
contract_source_unit(doc_ocs_405_2024,148,'15.cap.10','b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e').
contract_source_location(doc_ocs_405_2024,148,[20]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_148,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – b)','b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e').
clause_of(c405_2024_item_148,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_148,doc_ocs_405_2024,paragraphs([148])).
contract_provenance_page(c405_2024_item_148,doc_ocs_405_2024,pages([20])).
contract_source_unit(doc_ocs_405_2024,149,'15.cap.11','c) a aplicação de eventual penalidade, nos termos deste Contrato.').
contract_source_location(doc_ocs_405_2024,149,[20]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_149,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – c)','c) a aplicação de eventual penalidade, nos termos deste Contrato.').
clause_of(c405_2024_item_149,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_149,doc_ocs_405_2024,paragraphs([149])).
contract_provenance_page(c405_2024_item_149,doc_ocs_405_2024,pages([20])).
contract_source_unit(doc_ocs_405_2024,150,'16.cap','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
contract_source_location(doc_ocs_405_2024,150,[20]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_150,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
clause_of(c405_2024_item_150,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_150,doc_ocs_405_2024,paragraphs([150])).
contract_provenance_page(c405_2024_item_150,doc_ocs_405_2024,pages([20])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_150_1,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
clause_of(c405_2024_norm_150_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_150_1,doc_ocs_405_2024,paragraphs([150])).
contract_provenance_page(c405_2024_norm_150_1,doc_ocs_405_2024,pages([20])).
document_unit_parent(c405_2024_norm_150_1,c405_2024_item_150).
contract_legal_relation(c405_2024_norm_150_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,prove_absence_of_discrimination_and_other_sanctions,if_customer_requests,general).
contract_action_target(c405_2024_norm_150_1,prove_absence_of_discrimination_and_other_sanctions,qualification).
instance_of(lm_c405_2024_norm_150_1,duty_to_act).
instance_of(lm_c405_2024_norm_150_1,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_150_1,c405_2024_norm_150_1).
legal_moment_bearer(lm_c405_2024_norm_150_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_150_1,prove_absence_of_discrimination_and_other_sanctions).
legal_moment_condition(lm_c405_2024_norm_150_1,if_customer_requests).
legal_moment_part_of_agreement(lm_c405_2024_norm_150_1,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,151,'16.Parágrafo Primeiro','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
contract_source_location(doc_ocs_405_2024,151,[20]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_151,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA – Parágrafo Primeiro','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
clause_of(c405_2024_item_151,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_151,doc_ocs_405_2024,paragraphs([151])).
contract_provenance_page(c405_2024_item_151,doc_ocs_405_2024,pages([20])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_151_1,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA – Parágrafo Primeiro','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
clause_of(c405_2024_norm_151_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_151_1,doc_ocs_405_2024,paragraphs([151])).
contract_provenance_page(c405_2024_norm_151_1,doc_ocs_405_2024,pages([20])).
document_unit_parent(c405_2024_norm_151_1,c405_2024_item_151).
contract_legal_relation(c405_2024_norm_151_1,power,banco_nacional_de_desenvolvimento_economico_e_social_bndes,suspend_execution_pending_reparation_or_rehabilitation,if_sanction_or_conviction,general).
contract_action_target(c405_2024_norm_151_1,suspend_execution_pending_reparation_or_rehabilitation,contract_execution).
instance_of(lm_c405_2024_norm_151_1,power).
instance_of(lm_c405_2024_norm_151_1,sc_entitlement).
legal_moment_source(lm_c405_2024_norm_151_1,c405_2024_norm_151_1).
legal_moment_bearer(lm_c405_2024_norm_151_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c405_2024_norm_151_1,suspend_execution_pending_reparation_or_rehabilitation).
legal_moment_condition(lm_c405_2024_norm_151_1,if_sanction_or_conviction).
legal_moment_part_of_agreement(lm_c405_2024_norm_151_1,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,152,'16.Parágrafo Segundo','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
contract_source_location(doc_ocs_405_2024,152,[20]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_152,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA – Parágrafo Segundo','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
clause_of(c405_2024_item_152,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_152,doc_ocs_405_2024,paragraphs([152])).
contract_provenance_page(c405_2024_item_152,doc_ocs_405_2024,pages([20])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_152_1,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA – Parágrafo Segundo','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
clause_of(c405_2024_norm_152_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_152_1,doc_ocs_405_2024,paragraphs([152])).
contract_provenance_page(c405_2024_norm_152_1,doc_ocs_405_2024,pages([20])).
document_unit_parent(c405_2024_norm_152_1,c405_2024_item_152).
contract_legal_relation(c405_2024_norm_152_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_declaration_of_qualification,if_requested,general).
contract_action_target(c405_2024_norm_152_1,provide_declaration_of_qualification,qualification).
instance_of(lm_c405_2024_norm_152_1,duty_to_act).
instance_of(lm_c405_2024_norm_152_1,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_152_1,c405_2024_norm_152_1).
legal_moment_bearer(lm_c405_2024_norm_152_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_152_1,provide_declaration_of_qualification).
legal_moment_condition(lm_c405_2024_norm_152_1,if_requested).
legal_moment_part_of_agreement(lm_c405_2024_norm_152_1,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,153,'17.cap','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
contract_source_location(doc_ocs_405_2024,153,[21]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_153,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
clause_of(c405_2024_item_153,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_153,doc_ocs_405_2024,paragraphs([153])).
contract_provenance_page(c405_2024_item_153,doc_ocs_405_2024,pages([21])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_153_1,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
clause_of(c405_2024_norm_153_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_153_1,doc_ocs_405_2024,paragraphs([153])).
contract_provenance_page(c405_2024_norm_153_1,doc_ocs_405_2024,pages([21])).
document_unit_parent(c405_2024_norm_153_1,c405_2024_item_153).
contract_legal_relation(c405_2024_norm_153_1,duty_to_omit,amm_tecnologia_e_servicos_de_informatica_sa,assign_contract_or_credit_or_issue_credit_title,none,general).
contract_action_target(c405_2024_norm_153_1,assign_contract_or_credit_or_issue_credit_title,contract).
instance_of(lm_c405_2024_norm_153_1,duty_to_omit).
instance_of(lm_c405_2024_norm_153_1,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_153_1,c405_2024_norm_153_1).
legal_moment_bearer(lm_c405_2024_norm_153_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_153_1,assign_contract_or_credit_or_issue_credit_title).
legal_moment_condition(lm_c405_2024_norm_153_1,none).
legal_moment_part_of_agreement(lm_c405_2024_norm_153_1,contrato_ocs_405_2024).
legal_relation_instance(c405_2024_norm_153_1,duty_to_omit,amm_tecnologia_e_servicos_de_informatica_sa,assign_contract_or_credit_or_issue_credit_title).
contract_source_unit(doc_ocs_405_2024,154,'17.Parágrafo Primeiro','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
contract_source_location(doc_ocs_405_2024,154,[21]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_154,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, – Parágrafo Primeiro','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
clause_of(c405_2024_item_154,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_154,doc_ocs_405_2024,paragraphs([154])).
contract_provenance_page(c405_2024_item_154,doc_ocs_405_2024,pages([21])).
contract_source_unit(doc_ocs_405_2024,155,'17.Parágrafo Primeiro.I.','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
contract_source_location(doc_ocs_405_2024,155,[21]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_155,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, – Parágrafo Primeiro – I.','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
clause_of(c405_2024_item_155,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_155,doc_ocs_405_2024,paragraphs([155])).
contract_provenance_page(c405_2024_item_155,doc_ocs_405_2024,pages([21])).
contract_source_unit(doc_ocs_405_2024,156,'17.Parágrafo Primeiro.II.','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
contract_source_location(doc_ocs_405_2024,156,[21]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_156,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, – Parágrafo Primeiro – II.','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
clause_of(c405_2024_item_156,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_156,doc_ocs_405_2024,paragraphs([156])).
contract_provenance_page(c405_2024_item_156,doc_ocs_405_2024,pages([21])).
contract_source_unit(doc_ocs_405_2024,157,'17.Parágrafo Segundo','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
contract_source_location(doc_ocs_405_2024,157,[21]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_157,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, – Parágrafo Segundo','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
clause_of(c405_2024_item_157,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_157,doc_ocs_405_2024,paragraphs([157])).
contract_provenance_page(c405_2024_item_157,doc_ocs_405_2024,pages([21])).
contract_source_unit(doc_ocs_405_2024,158,'17.Parágrafo Terceiro','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
contract_source_location(doc_ocs_405_2024,158,[21]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_158,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, – Parágrafo Terceiro','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
clause_of(c405_2024_item_158,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_158,doc_ocs_405_2024,paragraphs([158])).
contract_provenance_page(c405_2024_item_158,doc_ocs_405_2024,pages([21])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_158_1,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, – Parágrafo Terceiro','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
clause_of(c405_2024_norm_158_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_158_1,doc_ocs_405_2024,paragraphs([158])).
contract_provenance_page(c405_2024_norm_158_1,doc_ocs_405_2024,pages([21])).
document_unit_parent(c405_2024_norm_158_1,c405_2024_item_158).
contract_legal_relation(c405_2024_norm_158_1,duty_to_omit,amm_tecnologia_e_servicos_de_informatica_sa,subcontract_contract_object,none,general).
contract_action_target(c405_2024_norm_158_1,subcontract_contract_object,contracted_services).
instance_of(lm_c405_2024_norm_158_1,duty_to_omit).
instance_of(lm_c405_2024_norm_158_1,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_158_1,c405_2024_norm_158_1).
legal_moment_bearer(lm_c405_2024_norm_158_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_158_1,subcontract_contract_object).
legal_moment_condition(lm_c405_2024_norm_158_1,none).
legal_moment_part_of_agreement(lm_c405_2024_norm_158_1,contrato_ocs_405_2024).
legal_relation_instance(c405_2024_norm_158_1,duty_to_omit,amm_tecnologia_e_servicos_de_informatica_sa,subcontract_contract_object).
contract_source_unit(doc_ocs_405_2024,159,'18.cap','CLÁUSULA DÉCIMA OITAVA – PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
contract_source_location(doc_ocs_405_2024,159,[21]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_159,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','CLÁUSULA DÉCIMA OITAVA – PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
clause_of(c405_2024_item_159,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_159,doc_ocs_405_2024,paragraphs([159])).
contract_provenance_page(c405_2024_item_159,doc_ocs_405_2024,pages([21])).
contract_source_unit(doc_ocs_405_2024,160,'18.cap.I.','I. advertência;').
contract_source_location(doc_ocs_405_2024,160,[21]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_160,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES – cap – I.','I. advertência;').
clause_of(c405_2024_item_160,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_160,doc_ocs_405_2024,paragraphs([160])).
contract_provenance_page(c405_2024_item_160,doc_ocs_405_2024,pages([21])).
contract_source_unit(doc_ocs_405_2024,161,'18.cap.II.','II. multa, de acordo com o Anexo I (Termo de Referência); e').
contract_source_location(doc_ocs_405_2024,161,[21]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_161,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES – cap – II.','II. multa, de acordo com o Anexo I (Termo de Referência); e').
clause_of(c405_2024_item_161,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_161,doc_ocs_405_2024,paragraphs([161])).
contract_provenance_page(c405_2024_item_161,doc_ocs_405_2024,pages([21])).
contract_source_unit(doc_ocs_405_2024,162,'18.cap.III.','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
contract_source_location(doc_ocs_405_2024,162,[21]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_162,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES – cap – III.','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
clause_of(c405_2024_item_162,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_162,doc_ocs_405_2024,paragraphs([162])).
contract_provenance_page(c405_2024_item_162,doc_ocs_405_2024,pages([21])).
contract_source_unit(doc_ocs_405_2024,163,'18.Parágrafo Primeiro','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location(doc_ocs_405_2024,163,[22]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_163,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Primeiro','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of(c405_2024_item_163,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_163,doc_ocs_405_2024,paragraphs([163])).
contract_provenance_page(c405_2024_item_163,doc_ocs_405_2024,pages([22])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_163_1,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Primeiro','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of(c405_2024_norm_163_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_163_1,doc_ocs_405_2024,paragraphs([163])).
contract_provenance_page(c405_2024_norm_163_1,doc_ocs_405_2024,pages([22])).
document_unit_parent(c405_2024_norm_163_1,c405_2024_item_163).
contract_legal_relation(c405_2024_norm_163_1,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,apply_penalties_according_to_regulation,if_penalty_applied,general).
contract_action_target(c405_2024_norm_163_1,apply_penalties_according_to_regulation,contract_execution).
instance_of(lm_c405_2024_norm_163_1,duty_to_act).
instance_of(lm_c405_2024_norm_163_1,sc_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_163_1,c405_2024_norm_163_1).
legal_moment_bearer(lm_c405_2024_norm_163_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c405_2024_norm_163_1,apply_penalties_according_to_regulation).
legal_moment_condition(lm_c405_2024_norm_163_1,if_penalty_applied).
legal_moment_part_of_agreement(lm_c405_2024_norm_163_1,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,164,'18.Parágrafo Segundo','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location(doc_ocs_405_2024,164,[22]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_164,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Segundo','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of(c405_2024_item_164,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_164,doc_ocs_405_2024,paragraphs([164])).
contract_provenance_page(c405_2024_item_164,doc_ocs_405_2024,pages([22])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_164_1,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Segundo','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of(c405_2024_norm_164_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_164_1,doc_ocs_405_2024,paragraphs([164])).
contract_provenance_page(c405_2024_norm_164_1,doc_ocs_405_2024,pages([22])).
document_unit_parent(c405_2024_norm_164_1,c405_2024_item_164).
contract_legal_relation(c405_2024_norm_164_1,permission_to_act,amm_tecnologia_e_servicos_de_informatica_sa,request_reconsideration_or_appeal,if_penalty_applied,general).
contract_action_target(c405_2024_norm_164_1,request_reconsideration_or_appeal,administrative_penalty).
instance_of(lm_c405_2024_norm_164_1,permission_to_act).
instance_of(lm_c405_2024_norm_164_1,hsp_entitlement).
legal_moment_source(lm_c405_2024_norm_164_1,c405_2024_norm_164_1).
legal_moment_bearer(lm_c405_2024_norm_164_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_164_1,request_reconsideration_or_appeal).
legal_moment_condition(lm_c405_2024_norm_164_1,if_penalty_applied).
legal_moment_part_of_agreement(lm_c405_2024_norm_164_1,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,165,'18.Parágrafo Terceiro','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
contract_source_location(doc_ocs_405_2024,165,[22]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_165,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Terceiro','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
clause_of(c405_2024_item_165,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_165,doc_ocs_405_2024,paragraphs([165])).
contract_provenance_page(c405_2024_item_165,doc_ocs_405_2024,pages([22])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_165_1,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Terceiro','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
clause_of(c405_2024_norm_165_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_165_1,doc_ocs_405_2024,paragraphs([165])).
contract_provenance_page(c405_2024_norm_165_1,doc_ocs_405_2024,pages([22])).
document_unit_parent(c405_2024_norm_165_1,c405_2024_item_165).
contract_legal_relation(c405_2024_norm_165_1,power,banco_nacional_de_desenvolvimento_economico_e_social_bndes,terminate_despite_penalty,if_termination_requirements,general).
contract_action_target(c405_2024_norm_165_1,terminate_despite_penalty,contract).
instance_of(lm_c405_2024_norm_165_1,power).
instance_of(lm_c405_2024_norm_165_1,sc_entitlement).
legal_moment_source(lm_c405_2024_norm_165_1,c405_2024_norm_165_1).
legal_moment_bearer(lm_c405_2024_norm_165_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c405_2024_norm_165_1,terminate_despite_penalty).
legal_moment_condition(lm_c405_2024_norm_165_1,if_termination_requirements).
legal_moment_part_of_agreement(lm_c405_2024_norm_165_1,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,166,'18.Parágrafo Quarto','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
contract_source_location(doc_ocs_405_2024,166,[22]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_166,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Quarto','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
clause_of(c405_2024_item_166,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_166,doc_ocs_405_2024,paragraphs([166])).
contract_provenance_page(c405_2024_item_166,doc_ocs_405_2024,pages([22])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_166_1,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Quarto','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
clause_of(c405_2024_norm_166_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_166_1,doc_ocs_405_2024,paragraphs([166])).
contract_provenance_page(c405_2024_norm_166_1,doc_ocs_405_2024,pages([22])).
document_unit_parent(c405_2024_norm_166_1,c405_2024_item_166).
contract_legal_relation(c405_2024_norm_166_1,permission_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,combine_fine_with_other_penalties,if_penalties_applied,general).
contract_action_target(c405_2024_norm_166_1,combine_fine_with_other_penalties,administrative_penalty).
instance_of(lm_c405_2024_norm_166_1,permission_to_act).
instance_of(lm_c405_2024_norm_166_1,sc_entitlement).
legal_moment_source(lm_c405_2024_norm_166_1,c405_2024_norm_166_1).
legal_moment_bearer(lm_c405_2024_norm_166_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c405_2024_norm_166_1,combine_fine_with_other_penalties).
legal_moment_condition(lm_c405_2024_norm_166_1,if_penalties_applied).
legal_moment_part_of_agreement(lm_c405_2024_norm_166_1,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,167,'18.Parágrafo Quinto','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
contract_source_location(doc_ocs_405_2024,167,[22]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_167,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Quinto','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
clause_of(c405_2024_item_167,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_167,doc_ocs_405_2024,paragraphs([167])).
contract_provenance_page(c405_2024_item_167,doc_ocs_405_2024,pages([22])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_167_1,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Quinto','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
clause_of(c405_2024_norm_167_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_167_1,doc_ocs_405_2024,paragraphs([167])).
contract_provenance_page(c405_2024_norm_167_1,doc_ocs_405_2024,pages([22])).
document_unit_parent(c405_2024_norm_167_1,c405_2024_item_167).
contract_legal_relation(c405_2024_norm_167_1,power,banco_nacional_de_desenvolvimento_economico_e_social_bndes,deduct_fines_and_losses_from_credit_or_guarantee,if_fines_or_damages,general).
contract_action_target(c405_2024_norm_167_1,deduct_fines_and_losses_from_credit_or_guarantee,contract_price).
instance_of(lm_c405_2024_norm_167_1,power).
instance_of(lm_c405_2024_norm_167_1,sc_entitlement).
legal_moment_source(lm_c405_2024_norm_167_1,c405_2024_norm_167_1).
legal_moment_bearer(lm_c405_2024_norm_167_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c405_2024_norm_167_1,deduct_fines_and_losses_from_credit_or_guarantee).
legal_moment_condition(lm_c405_2024_norm_167_1,if_fines_or_damages).
legal_moment_part_of_agreement(lm_c405_2024_norm_167_1,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,168,'18.Parágrafo Sexto','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013.').
contract_source_location(doc_ocs_405_2024,168,[22]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_168,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Sexto','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013.').
clause_of(c405_2024_item_168,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_168,doc_ocs_405_2024,paragraphs([168])).
contract_provenance_page(c405_2024_item_168,doc_ocs_405_2024,pages([22])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_168_1,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Sexto','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013.').
clause_of(c405_2024_norm_168_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_168_1,doc_ocs_405_2024,paragraphs([168])).
contract_provenance_page(c405_2024_norm_168_1,doc_ocs_405_2024,pages([22])).
document_unit_parent(c405_2024_norm_168_1,c405_2024_item_168).
contract_legal_relation(c405_2024_norm_168_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,observe_anticorruption_law,if_harmful_act,general).
contract_action_target(c405_2024_norm_168_1,observe_anticorruption_law,contract_execution).
instance_of(lm_c405_2024_norm_168_1,duty_to_act).
instance_of(lm_c405_2024_norm_168_1,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_168_1,c405_2024_norm_168_1).
legal_moment_bearer(lm_c405_2024_norm_168_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_168_1,observe_anticorruption_law).
legal_moment_condition(lm_c405_2024_norm_168_1,if_harmful_act).
legal_moment_part_of_agreement(lm_c405_2024_norm_168_1,contrato_ocs_405_2024).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_168_2,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Sexto','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013.').
clause_of(c405_2024_norm_168_2,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_168_2,doc_ocs_405_2024,paragraphs([168])).
contract_provenance_page(c405_2024_norm_168_2,doc_ocs_405_2024,pages([22])).
document_unit_parent(c405_2024_norm_168_2,c405_2024_item_168).
contract_legal_relation(c405_2024_norm_168_2,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,observe_anticorruption_law,if_harmful_act,general).
contract_action_target(c405_2024_norm_168_2,observe_anticorruption_law,contract_execution).
instance_of(lm_c405_2024_norm_168_2,duty_to_act).
instance_of(lm_c405_2024_norm_168_2,sc_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_168_2,c405_2024_norm_168_2).
legal_moment_bearer(lm_c405_2024_norm_168_2,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c405_2024_norm_168_2,observe_anticorruption_law).
legal_moment_condition(lm_c405_2024_norm_168_2,if_harmful_act).
legal_moment_part_of_agreement(lm_c405_2024_norm_168_2,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,169,'18.Parágrafo Sétimo','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
contract_source_location(doc_ocs_405_2024,169,[22]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_169,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Sétimo','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
clause_of(c405_2024_item_169,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_169,doc_ocs_405_2024,paragraphs([169])).
contract_provenance_page(c405_2024_item_169,doc_ocs_405_2024,pages([22])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_169_1,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Sétimo','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
clause_of(c405_2024_norm_169_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_169_1,doc_ocs_405_2024,paragraphs([169])).
contract_provenance_page(c405_2024_norm_169_1,doc_ocs_405_2024,pages([22])).
document_unit_parent(c405_2024_norm_169_1,c405_2024_item_169).
contract_legal_relation(c405_2024_norm_169_1,permission_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,apply_penalties_despite_conduct_adjustment_agreement,if_applicable_penalties,general).
contract_action_target(c405_2024_norm_169_1,apply_penalties_despite_conduct_adjustment_agreement,administrative_penalty).
instance_of(lm_c405_2024_norm_169_1,permission_to_act).
instance_of(lm_c405_2024_norm_169_1,sc_entitlement).
legal_moment_source(lm_c405_2024_norm_169_1,c405_2024_norm_169_1).
legal_moment_bearer(lm_c405_2024_norm_169_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c405_2024_norm_169_1,apply_penalties_despite_conduct_adjustment_agreement).
legal_moment_condition(lm_c405_2024_norm_169_1,if_applicable_penalties).
legal_moment_part_of_agreement(lm_c405_2024_norm_169_1,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,170,'18.Parágrafo Oitavo','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
contract_source_location(doc_ocs_405_2024,170,[22]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_170,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Oitavo','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
clause_of(c405_2024_item_170,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_170,doc_ocs_405_2024,paragraphs([170])).
contract_provenance_page(c405_2024_item_170,doc_ocs_405_2024,pages([22])).
contract_source_unit(doc_ocs_405_2024,171,'18.Parágrafo Oitavo.I.','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
contract_source_location(doc_ocs_405_2024,171,[22]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_171,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Oitavo – I.','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
clause_of(c405_2024_item_171,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_171,doc_ocs_405_2024,paragraphs([171])).
contract_provenance_page(c405_2024_item_171,doc_ocs_405_2024,pages([22])).
contract_source_unit(doc_ocs_405_2024,172,'18.Parágrafo Oitavo.II.','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
contract_source_location(doc_ocs_405_2024,172,[23]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_172,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Oitavo – II.','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
clause_of(c405_2024_item_172,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_172,doc_ocs_405_2024,paragraphs([172])).
contract_provenance_page(c405_2024_item_172,doc_ocs_405_2024,pages([23])).
contract_source_unit(doc_ocs_405_2024,173,'18.Parágrafo Oitavo.III.','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
contract_source_location(doc_ocs_405_2024,173,[23]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_173,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Oitavo – III.','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
clause_of(c405_2024_item_173,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_173,doc_ocs_405_2024,paragraphs([173])).
contract_provenance_page(c405_2024_item_173,doc_ocs_405_2024,pages([23])).
contract_source_unit(doc_ocs_405_2024,174,'19.cap','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
contract_source_location(doc_ocs_405_2024,174,[23]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_174,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
clause_of(c405_2024_item_174,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_174,doc_ocs_405_2024,paragraphs([174])).
contract_provenance_page(c405_2024_item_174,doc_ocs_405_2024,pages([23])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_174_1,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
clause_of(c405_2024_norm_174_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_174_1,doc_ocs_405_2024,paragraphs([174])).
contract_provenance_page(c405_2024_norm_174_1,doc_ocs_405_2024,pages([23])).
document_unit_parent(c405_2024_norm_174_1,c405_2024_item_174).
contract_legal_relation(c405_2024_norm_174_1,permission_to_act,amm_tecnologia_e_servicos_de_informatica_sa,amend_contract_by_agreement,if_legal_or_contractual_conditions,general).
contract_action_target(c405_2024_norm_174_1,amend_contract_by_agreement,contract).
instance_of(lm_c405_2024_norm_174_1,permission_to_act).
instance_of(lm_c405_2024_norm_174_1,hsp_entitlement).
legal_moment_source(lm_c405_2024_norm_174_1,c405_2024_norm_174_1).
legal_moment_bearer(lm_c405_2024_norm_174_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_174_1,amend_contract_by_agreement).
legal_moment_condition(lm_c405_2024_norm_174_1,if_legal_or_contractual_conditions).
legal_moment_part_of_agreement(lm_c405_2024_norm_174_1,contrato_ocs_405_2024).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_174_2,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
clause_of(c405_2024_norm_174_2,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_174_2,doc_ocs_405_2024,paragraphs([174])).
contract_provenance_page(c405_2024_norm_174_2,doc_ocs_405_2024,pages([23])).
document_unit_parent(c405_2024_norm_174_2,c405_2024_item_174).
contract_legal_relation(c405_2024_norm_174_2,permission_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,amend_contract_by_agreement,if_legal_or_contractual_conditions,general).
contract_action_target(c405_2024_norm_174_2,amend_contract_by_agreement,contract).
instance_of(lm_c405_2024_norm_174_2,permission_to_act).
instance_of(lm_c405_2024_norm_174_2,sc_entitlement).
legal_moment_source(lm_c405_2024_norm_174_2,c405_2024_norm_174_2).
legal_moment_bearer(lm_c405_2024_norm_174_2,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c405_2024_norm_174_2,amend_contract_by_agreement).
legal_moment_condition(lm_c405_2024_norm_174_2,if_legal_or_contractual_conditions).
legal_moment_part_of_agreement(lm_c405_2024_norm_174_2,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,175,'19.cap.I.','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
contract_source_location(doc_ocs_405_2024,175,[23]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_175,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS – cap – I.','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
clause_of(c405_2024_item_175,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_175,doc_ocs_405_2024,paragraphs([175])).
contract_provenance_page(c405_2024_item_175,doc_ocs_405_2024,pages([23])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_175_1,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS – cap – I.','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
clause_of(c405_2024_norm_175_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_175_1,doc_ocs_405_2024,paragraphs([175])).
contract_provenance_page(c405_2024_norm_175_1,doc_ocs_405_2024,pages([23])).
document_unit_parent(c405_2024_norm_175_1,c405_2024_item_175).
contract_legal_relation(c405_2024_norm_175_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,preserve_economic_financial_balance_on_amendment,if_amendment,general).
contract_action_target(c405_2024_norm_175_1,preserve_economic_financial_balance_on_amendment,contract).
instance_of(lm_c405_2024_norm_175_1,duty_to_act).
instance_of(lm_c405_2024_norm_175_1,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_175_1,c405_2024_norm_175_1).
legal_moment_bearer(lm_c405_2024_norm_175_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_175_1,preserve_economic_financial_balance_on_amendment).
legal_moment_condition(lm_c405_2024_norm_175_1,if_amendment).
legal_moment_part_of_agreement(lm_c405_2024_norm_175_1,contrato_ocs_405_2024).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_175_2,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS – cap – I.','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
clause_of(c405_2024_norm_175_2,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_175_2,doc_ocs_405_2024,paragraphs([175])).
contract_provenance_page(c405_2024_norm_175_2,doc_ocs_405_2024,pages([23])).
document_unit_parent(c405_2024_norm_175_2,c405_2024_item_175).
contract_legal_relation(c405_2024_norm_175_2,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,preserve_economic_financial_balance_on_amendment,if_amendment,general).
contract_action_target(c405_2024_norm_175_2,preserve_economic_financial_balance_on_amendment,contract).
instance_of(lm_c405_2024_norm_175_2,duty_to_act).
instance_of(lm_c405_2024_norm_175_2,sc_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_175_2,c405_2024_norm_175_2).
legal_moment_bearer(lm_c405_2024_norm_175_2,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c405_2024_norm_175_2,preserve_economic_financial_balance_on_amendment).
legal_moment_condition(lm_c405_2024_norm_175_2,if_amendment).
legal_moment_part_of_agreement(lm_c405_2024_norm_175_2,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,176,'19.cap.II.','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
contract_source_location(doc_ocs_405_2024,176,[23]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_176,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS – cap – II.','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
clause_of(c405_2024_item_176,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_176,doc_ocs_405_2024,paragraphs([176])).
contract_provenance_page(c405_2024_item_176,doc_ocs_405_2024,pages([23])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_176_1,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS – cap – II.','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
clause_of(c405_2024_norm_176_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_176_1,doc_ocs_405_2024,paragraphs([176])).
contract_provenance_page(c405_2024_norm_176_1,doc_ocs_405_2024,pages([23])).
document_unit_parent(c405_2024_norm_176_1,c405_2024_item_176).
contract_legal_relation(c405_2024_norm_176_1,duty_to_omit,amm_tecnologia_e_servicos_de_informatica_sa,modify_essential_object_or_conditions,none,general).
contract_action_target(c405_2024_norm_176_1,modify_essential_object_or_conditions,contract).
instance_of(lm_c405_2024_norm_176_1,duty_to_omit).
instance_of(lm_c405_2024_norm_176_1,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_176_1,c405_2024_norm_176_1).
legal_moment_bearer(lm_c405_2024_norm_176_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_176_1,modify_essential_object_or_conditions).
legal_moment_condition(lm_c405_2024_norm_176_1,none).
legal_moment_part_of_agreement(lm_c405_2024_norm_176_1,contrato_ocs_405_2024).
legal_relation_instance(c405_2024_norm_176_1,duty_to_omit,amm_tecnologia_e_servicos_de_informatica_sa,modify_essential_object_or_conditions).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_176_2,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS – cap – II.','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
clause_of(c405_2024_norm_176_2,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_176_2,doc_ocs_405_2024,paragraphs([176])).
contract_provenance_page(c405_2024_norm_176_2,doc_ocs_405_2024,pages([23])).
document_unit_parent(c405_2024_norm_176_2,c405_2024_item_176).
contract_legal_relation(c405_2024_norm_176_2,duty_to_omit,banco_nacional_de_desenvolvimento_economico_e_social_bndes,modify_essential_object_or_conditions,none,general).
contract_action_target(c405_2024_norm_176_2,modify_essential_object_or_conditions,contract).
instance_of(lm_c405_2024_norm_176_2,duty_to_omit).
instance_of(lm_c405_2024_norm_176_2,sc_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_176_2,c405_2024_norm_176_2).
legal_moment_bearer(lm_c405_2024_norm_176_2,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c405_2024_norm_176_2,modify_essential_object_or_conditions).
legal_moment_condition(lm_c405_2024_norm_176_2,none).
legal_moment_part_of_agreement(lm_c405_2024_norm_176_2,contrato_ocs_405_2024).
legal_relation_instance(c405_2024_norm_176_2,duty_to_omit,banco_nacional_de_desenvolvimento_economico_e_social_bndes,modify_essential_object_or_conditions).
contract_source_unit(doc_ocs_405_2024,177,'19.Parágrafo Primeiro','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
contract_source_location(doc_ocs_405_2024,177,[23]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_177,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS – Parágrafo Primeiro','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
clause_of(c405_2024_item_177,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_177,doc_ocs_405_2024,paragraphs([177])).
contract_provenance_page(c405_2024_item_177,doc_ocs_405_2024,pages([23])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_177_1,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS – Parágrafo Primeiro','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
clause_of(c405_2024_norm_177_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_177_1,doc_ocs_405_2024,paragraphs([177])).
contract_provenance_page(c405_2024_norm_177_1,doc_ocs_405_2024,pages([23])).
document_unit_parent(c405_2024_norm_177_1,c405_2024_item_177).
contract_legal_relation(c405_2024_norm_177_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,formalize_necessary_amendment,if_essential_for_execution_unless_justified_refusal,general).
contract_action_target(c405_2024_norm_177_1,formalize_necessary_amendment,contract).
instance_of(lm_c405_2024_norm_177_1,duty_to_act).
instance_of(lm_c405_2024_norm_177_1,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_177_1,c405_2024_norm_177_1).
legal_moment_bearer(lm_c405_2024_norm_177_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_177_1,formalize_necessary_amendment).
legal_moment_condition(lm_c405_2024_norm_177_1,if_essential_for_execution_unless_justified_refusal).
legal_moment_part_of_agreement(lm_c405_2024_norm_177_1,contrato_ocs_405_2024).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_177_2,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS – Parágrafo Primeiro','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
clause_of(c405_2024_norm_177_2,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_177_2,doc_ocs_405_2024,paragraphs([177])).
contract_provenance_page(c405_2024_norm_177_2,doc_ocs_405_2024,pages([23])).
document_unit_parent(c405_2024_norm_177_2,c405_2024_item_177).
contract_legal_relation(c405_2024_norm_177_2,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,formalize_necessary_amendment,if_essential_for_execution_unless_justified_refusal,general).
contract_action_target(c405_2024_norm_177_2,formalize_necessary_amendment,contract).
instance_of(lm_c405_2024_norm_177_2,duty_to_act).
instance_of(lm_c405_2024_norm_177_2,sc_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_177_2,c405_2024_norm_177_2).
legal_moment_bearer(lm_c405_2024_norm_177_2,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c405_2024_norm_177_2,formalize_necessary_amendment).
legal_moment_condition(lm_c405_2024_norm_177_2,if_essential_for_execution_unless_justified_refusal).
legal_moment_part_of_agreement(lm_c405_2024_norm_177_2,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,178,'19.Parágrafo Segundo','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
contract_source_location(doc_ocs_405_2024,178,[23]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_178,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS – Parágrafo Segundo','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
clause_of(c405_2024_item_178,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_178,doc_ocs_405_2024,paragraphs([178])).
contract_provenance_page(c405_2024_item_178,doc_ocs_405_2024,pages([23])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_178_1,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS – Parágrafo Segundo','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
clause_of(c405_2024_norm_178_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_178_1,doc_ocs_405_2024,paragraphs([178])).
contract_provenance_page(c405_2024_norm_178_1,doc_ocs_405_2024,pages([23])).
document_unit_parent(c405_2024_norm_178_1,c405_2024_item_178).
contract_legal_relation(c405_2024_norm_178_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,compensate_damage_from_unjustified_refusal,if_damage_caused_by_unjustified_refusal,general).
contract_action_target(c405_2024_norm_178_1,compensate_damage_from_unjustified_refusal,contract).
instance_of(lm_c405_2024_norm_178_1,duty_to_act).
instance_of(lm_c405_2024_norm_178_1,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_178_1,c405_2024_norm_178_1).
legal_moment_bearer(lm_c405_2024_norm_178_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_178_1,compensate_damage_from_unjustified_refusal).
legal_moment_condition(lm_c405_2024_norm_178_1,if_damage_caused_by_unjustified_refusal).
legal_moment_part_of_agreement(lm_c405_2024_norm_178_1,contrato_ocs_405_2024).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_178_2,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS – Parágrafo Segundo','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
clause_of(c405_2024_norm_178_2,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_178_2,doc_ocs_405_2024,paragraphs([178])).
contract_provenance_page(c405_2024_norm_178_2,doc_ocs_405_2024,pages([23])).
document_unit_parent(c405_2024_norm_178_2,c405_2024_item_178).
contract_legal_relation(c405_2024_norm_178_2,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,compensate_damage_from_unjustified_refusal,if_damage_caused_by_unjustified_refusal,general).
contract_action_target(c405_2024_norm_178_2,compensate_damage_from_unjustified_refusal,contract).
instance_of(lm_c405_2024_norm_178_2,duty_to_act).
instance_of(lm_c405_2024_norm_178_2,sc_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_178_2,c405_2024_norm_178_2).
legal_moment_bearer(lm_c405_2024_norm_178_2,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c405_2024_norm_178_2,compensate_damage_from_unjustified_refusal).
legal_moment_condition(lm_c405_2024_norm_178_2,if_damage_caused_by_unjustified_refusal).
legal_moment_part_of_agreement(lm_c405_2024_norm_178_2,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,179,'19.Parágrafo Terceiro','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
contract_source_location(doc_ocs_405_2024,179,[23]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_179,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS – Parágrafo Terceiro','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
clause_of(c405_2024_item_179,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_179,doc_ocs_405_2024,paragraphs([179])).
contract_provenance_page(c405_2024_item_179,doc_ocs_405_2024,pages([23])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_179_1,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS – Parágrafo Terceiro','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
clause_of(c405_2024_norm_179_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_179_1,doc_ocs_405_2024,paragraphs([179])).
contract_provenance_page(c405_2024_norm_179_1,doc_ocs_405_2024,pages([23])).
document_unit_parent(c405_2024_norm_179_1,c405_2024_item_179).
contract_legal_relation(c405_2024_norm_179_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,formalize_changes_by_addendum,if_amendment_except_permitted_alternatives,general).
contract_action_target(c405_2024_norm_179_1,formalize_changes_by_addendum,contract).
instance_of(lm_c405_2024_norm_179_1,duty_to_act).
instance_of(lm_c405_2024_norm_179_1,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_179_1,c405_2024_norm_179_1).
legal_moment_bearer(lm_c405_2024_norm_179_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_179_1,formalize_changes_by_addendum).
legal_moment_condition(lm_c405_2024_norm_179_1,if_amendment_except_permitted_alternatives).
legal_moment_part_of_agreement(lm_c405_2024_norm_179_1,contrato_ocs_405_2024).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_179_2,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS – Parágrafo Terceiro','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
clause_of(c405_2024_norm_179_2,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_179_2,doc_ocs_405_2024,paragraphs([179])).
contract_provenance_page(c405_2024_norm_179_2,doc_ocs_405_2024,pages([23])).
document_unit_parent(c405_2024_norm_179_2,c405_2024_item_179).
contract_legal_relation(c405_2024_norm_179_2,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,formalize_changes_by_addendum,if_amendment_except_permitted_alternatives,general).
contract_action_target(c405_2024_norm_179_2,formalize_changes_by_addendum,contract).
instance_of(lm_c405_2024_norm_179_2,duty_to_act).
instance_of(lm_c405_2024_norm_179_2,sc_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_179_2,c405_2024_norm_179_2).
legal_moment_bearer(lm_c405_2024_norm_179_2,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c405_2024_norm_179_2,formalize_changes_by_addendum).
legal_moment_condition(lm_c405_2024_norm_179_2,if_amendment_except_permitted_alternatives).
legal_moment_part_of_agreement(lm_c405_2024_norm_179_2,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,180,'20.cap','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
contract_source_location(doc_ocs_405_2024,180,[23]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_180,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
clause_of(c405_2024_item_180,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_180,doc_ocs_405_2024,paragraphs([180])).
contract_provenance_page(c405_2024_item_180,doc_ocs_405_2024,pages([23])).
contract_source_unit(doc_ocs_405_2024,181,'20.cap.I.','I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
contract_source_location(doc_ocs_405_2024,181,[24]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_181,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – I.','I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
clause_of(c405_2024_item_181,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_181,doc_ocs_405_2024,paragraphs([181])).
contract_provenance_page(c405_2024_item_181,doc_ocs_405_2024,pages([24])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_181_1,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – I.','I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
clause_of(c405_2024_norm_181_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_181_1,doc_ocs_405_2024,paragraphs([181])).
contract_provenance_page(c405_2024_norm_181_1,doc_ocs_405_2024,pages([24])).
document_unit_parent(c405_2024_norm_181_1,c405_2024_item_181).
contract_legal_relation(c405_2024_norm_181_1,permission_to_act,amm_tecnologia_e_servicos_de_informatica_sa,terminate_by_mutual_agreement,if_written_customer_authorization_and_notice,general).
contract_action_target(c405_2024_norm_181_1,terminate_by_mutual_agreement,contract).
instance_of(lm_c405_2024_norm_181_1,permission_to_act).
instance_of(lm_c405_2024_norm_181_1,hsp_entitlement).
legal_moment_source(lm_c405_2024_norm_181_1,c405_2024_norm_181_1).
legal_moment_bearer(lm_c405_2024_norm_181_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_181_1,terminate_by_mutual_agreement).
legal_moment_condition(lm_c405_2024_norm_181_1,if_written_customer_authorization_and_notice).
legal_moment_part_of_agreement(lm_c405_2024_norm_181_1,contrato_ocs_405_2024).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_181_2,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – I.','I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
clause_of(c405_2024_norm_181_2,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_181_2,doc_ocs_405_2024,paragraphs([181])).
contract_provenance_page(c405_2024_norm_181_2,doc_ocs_405_2024,pages([24])).
document_unit_parent(c405_2024_norm_181_2,c405_2024_item_181).
contract_legal_relation(c405_2024_norm_181_2,permission_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,terminate_by_mutual_agreement,if_written_customer_authorization_and_notice,general).
contract_action_target(c405_2024_norm_181_2,terminate_by_mutual_agreement,contract).
instance_of(lm_c405_2024_norm_181_2,permission_to_act).
instance_of(lm_c405_2024_norm_181_2,sc_entitlement).
legal_moment_source(lm_c405_2024_norm_181_2,c405_2024_norm_181_2).
legal_moment_bearer(lm_c405_2024_norm_181_2,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c405_2024_norm_181_2,terminate_by_mutual_agreement).
legal_moment_condition(lm_c405_2024_norm_181_2,if_written_customer_authorization_and_notice).
legal_moment_part_of_agreement(lm_c405_2024_norm_181_2,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,182,'20.cap.II.','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
contract_source_location(doc_ocs_405_2024,182,[24]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_182,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – II.','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
clause_of(c405_2024_item_182,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_182,doc_ocs_405_2024,paragraphs([182])).
contract_provenance_page(c405_2024_item_182,doc_ocs_405_2024,pages([24])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_182_1,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – II.','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
clause_of(c405_2024_norm_182_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_182_1,doc_ocs_405_2024,paragraphs([182])).
contract_provenance_page(c405_2024_norm_182_1,doc_ocs_405_2024,pages([24])).
document_unit_parent(c405_2024_norm_182_1,c405_2024_item_182).
contract_legal_relation(c405_2024_norm_182_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,notify_defaulting_party_and_set_reasonable_deadline,if_default_and_no_fixed_deadline,general).
contract_action_target(c405_2024_norm_182_1,notify_defaulting_party_and_set_reasonable_deadline,contract).
instance_of(lm_c405_2024_norm_182_1,duty_to_act).
instance_of(lm_c405_2024_norm_182_1,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_182_1,c405_2024_norm_182_1).
legal_moment_bearer(lm_c405_2024_norm_182_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_182_1,notify_defaulting_party_and_set_reasonable_deadline).
legal_moment_condition(lm_c405_2024_norm_182_1,if_default_and_no_fixed_deadline).
legal_moment_part_of_agreement(lm_c405_2024_norm_182_1,contrato_ocs_405_2024).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_182_2,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – II.','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
clause_of(c405_2024_norm_182_2,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_182_2,doc_ocs_405_2024,paragraphs([182])).
contract_provenance_page(c405_2024_norm_182_2,doc_ocs_405_2024,pages([24])).
document_unit_parent(c405_2024_norm_182_2,c405_2024_item_182).
contract_legal_relation(c405_2024_norm_182_2,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,notify_defaulting_party_and_set_reasonable_deadline,if_default_and_no_fixed_deadline,general).
contract_action_target(c405_2024_norm_182_2,notify_defaulting_party_and_set_reasonable_deadline,contract).
instance_of(lm_c405_2024_norm_182_2,duty_to_act).
instance_of(lm_c405_2024_norm_182_2,sc_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_182_2,c405_2024_norm_182_2).
legal_moment_bearer(lm_c405_2024_norm_182_2,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c405_2024_norm_182_2,notify_defaulting_party_and_set_reasonable_deadline).
legal_moment_condition(lm_c405_2024_norm_182_2,if_default_and_no_fixed_deadline).
legal_moment_part_of_agreement(lm_c405_2024_norm_182_2,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,183,'20.cap.III.','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
contract_source_location(doc_ocs_405_2024,183,[24]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_183,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – III.','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
clause_of(c405_2024_item_183,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_183,doc_ocs_405_2024,paragraphs([183])).
contract_provenance_page(c405_2024_item_183,doc_ocs_405_2024,pages([24])).
contract_source_unit(doc_ocs_405_2024,184,'20.cap.IV.','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
contract_source_location(doc_ocs_405_2024,184,[24]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_184,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – IV.','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
clause_of(c405_2024_item_184,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_184,doc_ocs_405_2024,paragraphs([184])).
contract_provenance_page(c405_2024_item_184,doc_ocs_405_2024,pages([24])).
contract_source_unit(doc_ocs_405_2024,185,'20.cap.V.','V. quando for decretada a falência do CONTRATADO;').
contract_source_location(doc_ocs_405_2024,185,[24]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_185,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – V.','V. quando for decretada a falência do CONTRATADO;').
clause_of(c405_2024_item_185,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_185,doc_ocs_405_2024,paragraphs([185])).
contract_provenance_page(c405_2024_item_185,doc_ocs_405_2024,pages([24])).
contract_source_unit(doc_ocs_405_2024,186,'20.cap.VI.','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
contract_source_location(doc_ocs_405_2024,186,[24]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_186,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – VI.','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
clause_of(c405_2024_item_186,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_186,doc_ocs_405_2024,paragraphs([186])).
contract_provenance_page(c405_2024_item_186,doc_ocs_405_2024,pages([24])).
contract_source_unit(doc_ocs_405_2024,187,'20.cap.VII.','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
contract_source_location(doc_ocs_405_2024,187,[24]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_187,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – VII.','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
clause_of(c405_2024_item_187,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_187,doc_ocs_405_2024,paragraphs([187])).
contract_provenance_page(c405_2024_item_187,doc_ocs_405_2024,pages([24])).
contract_source_unit(doc_ocs_405_2024,188,'20.cap.VIII.','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
contract_source_location(doc_ocs_405_2024,188,[24]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_188,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – VIII.','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
clause_of(c405_2024_item_188,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_188,doc_ocs_405_2024,paragraphs([188])).
contract_provenance_page(c405_2024_item_188,doc_ocs_405_2024,pages([24])).
contract_source_unit(doc_ocs_405_2024,189,'20.cap.IX.','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
contract_source_location(doc_ocs_405_2024,189,[24]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_189,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – IX.','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
clause_of(c405_2024_item_189,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_189,doc_ocs_405_2024,paragraphs([189])).
contract_provenance_page(c405_2024_item_189,doc_ocs_405_2024,pages([24])).
contract_source_unit(doc_ocs_405_2024,190,'20.cap.X.','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
contract_source_location(doc_ocs_405_2024,190,[24]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_190,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – X.','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
clause_of(c405_2024_item_190,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_190,doc_ocs_405_2024,paragraphs([190])).
contract_provenance_page(c405_2024_item_190,doc_ocs_405_2024,pages([24])).
contract_source_unit(doc_ocs_405_2024,191,'20.cap.XI.','XI. em razão da dissolução do CONTRATADO;').
contract_source_location(doc_ocs_405_2024,191,[24]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_191,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – XI.','XI. em razão da dissolução do CONTRATADO;').
clause_of(c405_2024_item_191,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_191,doc_ocs_405_2024,paragraphs([191])).
contract_provenance_page(c405_2024_item_191,doc_ocs_405_2024,pages([24])).
contract_source_unit(doc_ocs_405_2024,192,'20.cap.XII.','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
contract_source_location(doc_ocs_405_2024,192,[24]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_192,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – XII.','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
clause_of(c405_2024_item_192,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_192,doc_ocs_405_2024,paragraphs([192])).
contract_provenance_page(c405_2024_item_192,doc_ocs_405_2024,pages([24])).
contract_source_unit(doc_ocs_405_2024,193,'20.Parágrafo Primeiro','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
contract_source_location(doc_ocs_405_2024,193,[24]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_193,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – Parágrafo Primeiro','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
clause_of(c405_2024_item_193,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_193,doc_ocs_405_2024,paragraphs([193])).
contract_provenance_page(c405_2024_item_193,doc_ocs_405_2024,pages([24])).
contract_source_unit(doc_ocs_405_2024,194,'20.Parágrafo Segundo','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
contract_source_location(doc_ocs_405_2024,194,[24]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_194,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – Parágrafo Segundo','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
clause_of(c405_2024_item_194,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_194,doc_ocs_405_2024,paragraphs([194])).
contract_provenance_page(c405_2024_item_194,doc_ocs_405_2024,pages([24])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_194_1,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – Parágrafo Segundo','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
clause_of(c405_2024_norm_194_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_194_1,doc_ocs_405_2024,paragraphs([194])).
contract_provenance_page(c405_2024_norm_194_1,doc_ocs_405_2024,pages([24])).
document_unit_parent(c405_2024_norm_194_1,c405_2024_item_194).
contract_legal_relation(c405_2024_norm_194_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,notify_other_party_and_allow_defense_before_termination,if_termination_under_caput,general).
contract_action_target(c405_2024_norm_194_1,notify_other_party_and_allow_defense_before_termination,contract).
instance_of(lm_c405_2024_norm_194_1,duty_to_act).
instance_of(lm_c405_2024_norm_194_1,hsp_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_194_1,c405_2024_norm_194_1).
legal_moment_bearer(lm_c405_2024_norm_194_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_194_1,notify_other_party_and_allow_defense_before_termination).
legal_moment_condition(lm_c405_2024_norm_194_1,if_termination_under_caput).
legal_moment_part_of_agreement(lm_c405_2024_norm_194_1,contrato_ocs_405_2024).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_194_2,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – Parágrafo Segundo','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
clause_of(c405_2024_norm_194_2,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_194_2,doc_ocs_405_2024,paragraphs([194])).
contract_provenance_page(c405_2024_norm_194_2,doc_ocs_405_2024,pages([24])).
document_unit_parent(c405_2024_norm_194_2,c405_2024_item_194).
contract_legal_relation(c405_2024_norm_194_2,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,notify_other_party_and_allow_defense_before_termination,if_termination_under_caput,general).
contract_action_target(c405_2024_norm_194_2,notify_other_party_and_allow_defense_before_termination,contract).
instance_of(lm_c405_2024_norm_194_2,duty_to_act).
instance_of(lm_c405_2024_norm_194_2,sc_burden_or_lack).
legal_moment_source(lm_c405_2024_norm_194_2,c405_2024_norm_194_2).
legal_moment_bearer(lm_c405_2024_norm_194_2,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c405_2024_norm_194_2,notify_other_party_and_allow_defense_before_termination).
legal_moment_condition(lm_c405_2024_norm_194_2,if_termination_under_caput).
legal_moment_part_of_agreement(lm_c405_2024_norm_194_2,contrato_ocs_405_2024).
contract_source_unit(doc_ocs_405_2024,195,'21.cap','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
contract_source_location(doc_ocs_405_2024,195,[25]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_195,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
clause_of(c405_2024_item_195,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_195,doc_ocs_405_2024,paragraphs([195])).
contract_provenance_page(c405_2024_item_195,doc_ocs_405_2024,pages([25])).
contract_source_unit(doc_ocs_405_2024,196,'21.Parágrafo Primeiro','Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais').
contract_source_location(doc_ocs_405_2024,196,[25]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_196,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS – Parágrafo Primeiro','Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais').
clause_of(c405_2024_item_196,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_196,doc_ocs_405_2024,paragraphs([196])).
contract_provenance_page(c405_2024_item_196,doc_ocs_405_2024,pages([25])).
contract_source_unit(doc_ocs_405_2024,197,'21.Parágrafo Segundo','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
contract_source_location(doc_ocs_405_2024,197,[25]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_197,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS – Parágrafo Segundo','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
clause_of(c405_2024_item_197,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_197,doc_ocs_405_2024,paragraphs([197])).
contract_provenance_page(c405_2024_item_197,doc_ocs_405_2024,pages([25])).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_197_1,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS – Parágrafo Segundo','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
clause_of(c405_2024_norm_197_1,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_197_1,doc_ocs_405_2024,paragraphs([197])).
contract_provenance_page(c405_2024_norm_197_1,doc_ocs_405_2024,pages([25])).
document_unit_parent(c405_2024_norm_197_1,c405_2024_item_197).
contract_legal_relation(c405_2024_norm_197_1,right_to_action,amm_tecnologia_e_servicos_de_informatica_sa,exercise_rights_despite_prior_tolerance,none,general).
contract_action_target(c405_2024_norm_197_1,exercise_rights_despite_prior_tolerance,contract).
instance_of(lm_c405_2024_norm_197_1,right_to_action).
instance_of(lm_c405_2024_norm_197_1,hsp_entitlement).
legal_moment_source(lm_c405_2024_norm_197_1,c405_2024_norm_197_1).
legal_moment_bearer(lm_c405_2024_norm_197_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_c405_2024_norm_197_1,exercise_rights_despite_prior_tolerance).
legal_moment_condition(lm_c405_2024_norm_197_1,none).
legal_moment_part_of_agreement(lm_c405_2024_norm_197_1,contrato_ocs_405_2024).
legal_relation_instance(c405_2024_norm_197_1,right_to_action,amm_tecnologia_e_servicos_de_informatica_sa,exercise_rights_despite_prior_tolerance).
contract_clause(contrato_ocs_405_2024,c405_2024_norm_197_2,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS – Parágrafo Segundo','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
clause_of(c405_2024_norm_197_2,contrato_ocs_405_2024).
contract_provenance(c405_2024_norm_197_2,doc_ocs_405_2024,paragraphs([197])).
contract_provenance_page(c405_2024_norm_197_2,doc_ocs_405_2024,pages([25])).
document_unit_parent(c405_2024_norm_197_2,c405_2024_item_197).
contract_legal_relation(c405_2024_norm_197_2,right_to_action,banco_nacional_de_desenvolvimento_economico_e_social_bndes,exercise_rights_despite_prior_tolerance,none,general).
contract_action_target(c405_2024_norm_197_2,exercise_rights_despite_prior_tolerance,contract).
instance_of(lm_c405_2024_norm_197_2,right_to_action).
instance_of(lm_c405_2024_norm_197_2,sc_entitlement).
legal_moment_source(lm_c405_2024_norm_197_2,c405_2024_norm_197_2).
legal_moment_bearer(lm_c405_2024_norm_197_2,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c405_2024_norm_197_2,exercise_rights_despite_prior_tolerance).
legal_moment_condition(lm_c405_2024_norm_197_2,none).
legal_moment_part_of_agreement(lm_c405_2024_norm_197_2,contrato_ocs_405_2024).
legal_relation_instance(c405_2024_norm_197_2,right_to_action,banco_nacional_de_desenvolvimento_economico_e_social_bndes,exercise_rights_despite_prior_tolerance).
contract_source_unit(doc_ocs_405_2024,198,'22.cap','CLÁUSULA VIGÉSIMA SEGUNDA – FORO É competente o foro da cidade do Rio de janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento. As folhas deste contrato foram conferidas por Márcio Oliveira da Rocha, advogado do BNDES, por autorização do representante legal que o assina. _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES _____________________________________________________________________ AMM TECNOLOGIA E SERVIÇOS DE INFORMÁTICA S/A Testemunhas: __________________________________ _________________________________').
contract_source_location(doc_ocs_405_2024,198,[25]).
contract_clause(contrato_ocs_405_2024,c405_2024_item_198,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','CLÁUSULA VIGÉSIMA SEGUNDA – FORO É competente o foro da cidade do Rio de janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento. As folhas deste contrato foram conferidas por Márcio Oliveira da Rocha, advogado do BNDES, por autorização do representante legal que o assina. _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES _____________________________________________________________________ AMM TECNOLOGIA E SERVIÇOS DE INFORMÁTICA S/A Testemunhas: __________________________________ _________________________________').
clause_of(c405_2024_item_198,contrato_ocs_405_2024).
contract_provenance(c405_2024_item_198,doc_ocs_405_2024,paragraphs([198])).
contract_provenance_page(c405_2024_item_198,doc_ocs_405_2024,pages([25])).
et_document(et_ocs_405_2024,'Contrato_OCS_405_2024.pdf','5bf491d54e572b54eb1c1cecb55444d081d168ff050fb2afd8e01da5447768d8').
et_document_title(et_ocs_405_2024,'ANEXO I – TERMO DE REFERÊNCIA / ESPECIFICAÇÕES TÉCNICAS').
et_document_for_contract(et_ocs_405_2024,contrato_ocs_405_2024).
et_document_origin(et_ocs_405_2024,user_supplied_contract_pdf_annex).
et_document_pdf_pages(et_ocs_405_2024,[26,27,28,29,30,31,32,33,34,35,36]).
et_document_link(et_ocs_405_2024,contrato_ocs_405_2024,clausula_01_objeto).
et_source_item(et_ocs_405_2024,1,'preamble').
et_source_paragraph(et_ocs_405_2024,1,'ANEXO I – ESPECIFICAÇÕES TÉCNICAS').
et_source_location(et_ocs_405_2024,1,pages([26])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_1,'Anexo I – item preamble','ANEXO I – ESPECIFICAÇÕES TÉCNICAS').
clause_of(et405_2024_item_1,contrato_ocs_405_2024).
et_provenance(et405_2024_item_1,et_ocs_405_2024,paragraphs([1])).
et_provenance_page(et405_2024_item_1,et_ocs_405_2024,pages([26])).
et_specification(et_ocs_405_2024,1,contracted_object,documented_item,'ANEXO I – ESPECIFICAÇÕES TÉCNICAS').
et_source_item(et_ocs_405_2024,2,'1').
et_source_paragraph(et_ocs_405_2024,2,'1. OBJETO').
et_source_location(et_ocs_405_2024,2,pages([26])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_2,'Anexo I – item 1','1. OBJETO').
clause_of(et405_2024_item_2,contrato_ocs_405_2024).
et_provenance(et405_2024_item_2,et_ocs_405_2024,paragraphs([2])).
et_provenance_page(et405_2024_item_2,et_ocs_405_2024,pages([26])).
et_specification(et_ocs_405_2024,2,contracted_object,documented_item,'1. OBJETO').
et_source_item(et_ocs_405_2024,3,'1.1').
et_source_paragraph(et_ocs_405_2024,3,'1.1. Contratação de subscrições da plataforma de virtualização VMware por 36 (trinta e seis) meses, nas quantidades e especificações descritas na tabela a seguir: Tipo de Subscrição Unidade Quantidade VMware vSphere Foundation Núcleo 2.464 (VVF) (Core) VMware Live Recovery Add-On VM protegida 500').
et_source_location(et_ocs_405_2024,3,pages([26])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_3,'Anexo I – item 1.1','1.1. Contratação de subscrições da plataforma de virtualização VMware por 36 (trinta e seis) meses, nas quantidades e especificações descritas na tabela a seguir: Tipo de Subscrição Unidade Quantidade VMware vSphere Foundation Núcleo 2.464 (VVF) (Core) VMware Live Recovery Add-On VM protegida 500').
clause_of(et405_2024_item_3,contrato_ocs_405_2024).
et_provenance(et405_2024_item_3,et_ocs_405_2024,paragraphs([3])).
et_provenance_page(et405_2024_item_3,et_ocs_405_2024,pages([26])).
et_specification(et_ocs_405_2024,3,vmware_virtualization_subscriptions,documented_item,'1.1. Contratação de subscrições da plataforma de virtualização VMware por 36 (trinta e seis) meses, nas quantidades e especificações descritas na tabela a seguir: Tipo de Subscrição Unidade Quantidade VMware vSphere Foundation Núcleo 2.464 (VVF) (Core) VMware Live Recovery Add-On VM protegida 500').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_3_1,'Anexo I – item 1.1','1.1. Contratação de subscrições da plataforma de virtualização VMware por 36 (trinta e seis) meses, nas quantidades e especificações descritas na tabela a seguir: Tipo de Subscrição Unidade Quantidade VMware vSphere Foundation Núcleo 2.464 (VVF) (Core) VMware Live Recovery Add-On VM protegida 500').
clause_of(et405_2024_norm_3_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_3_1,et_ocs_405_2024,paragraphs([3])).
et_provenance_page(et405_2024_norm_3_1,et_ocs_405_2024,pages([26])).
document_unit_parent(et405_2024_norm_3_1,et405_2024_item_3).
et_clause_scope(et405_2024_norm_3_1,general).
et_legal_relation(et405_2024_norm_3_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_virtualization_platform_subscriptions,none,general).
et_action_target(et405_2024_norm_3_1,provide_virtualization_platform_subscriptions,vmware_virtualization_subscriptions).
instance_of(lm_et405_2024_norm_3_1,duty_to_act).
instance_of(lm_et405_2024_norm_3_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_3_1,et405_2024_norm_3_1).
legal_moment_bearer(lm_et405_2024_norm_3_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_3_1,provide_virtualization_platform_subscriptions).
legal_moment_condition(lm_et405_2024_norm_3_1,none).
legal_moment_part_of_agreement(lm_et405_2024_norm_3_1,contrato_ocs_405_2024).
legal_relation_instance(et405_2024_norm_3_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_virtualization_platform_subscriptions).
et_source_item(et_ocs_405_2024,4,'2').
et_source_paragraph(et_ocs_405_2024,4,'2. DESCRIÇÃO DO OBJETO').
et_source_location(et_ocs_405_2024,4,pages([26])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_4,'Anexo I – item 2','2. DESCRIÇÃO DO OBJETO').
clause_of(et405_2024_item_4,contrato_ocs_405_2024).
et_provenance(et405_2024_item_4,et_ocs_405_2024,paragraphs([4])).
et_provenance_page(et405_2024_item_4,et_ocs_405_2024,pages([26])).
et_specification(et_ocs_405_2024,4,contracted_object,documented_item,'2. DESCRIÇÃO DO OBJETO').
et_source_item(et_ocs_405_2024,5,'2.1').
et_source_paragraph(et_ocs_405_2024,5,'2.1. A subscrição VMware vSphere Foundation deve permitir no mínimo a utilização das funcionalidades a seguir:').
et_source_location(et_ocs_405_2024,5,pages([26])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_5,'Anexo I – item 2.1','2.1. A subscrição VMware vSphere Foundation deve permitir no mínimo a utilização das funcionalidades a seguir:').
clause_of(et405_2024_item_5,contrato_ocs_405_2024).
et_provenance(et405_2024_item_5,et_ocs_405_2024,paragraphs([5])).
et_provenance_page(et405_2024_item_5,et_ocs_405_2024,pages([26])).
et_specification(et_ocs_405_2024,5,vsphere_foundation_subscription,documented_item,'2.1. A subscrição VMware vSphere Foundation deve permitir no mínimo a utilização das funcionalidades a seguir:').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_5_1,'Anexo I – item 2.1','2.1. A subscrição VMware vSphere Foundation deve permitir no mínimo a utilização das funcionalidades a seguir:').
clause_of(et405_2024_norm_5_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_5_1,et_ocs_405_2024,paragraphs([5])).
et_provenance_page(et405_2024_norm_5_1,et_ocs_405_2024,pages([26])).
document_unit_parent(et405_2024_norm_5_1,et405_2024_item_5).
et_clause_scope(et405_2024_norm_5_1,general).
et_legal_relation(et405_2024_norm_5_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_vsphere_foundation_subscription,none,general).
et_action_target(et405_2024_norm_5_1,provide_vsphere_foundation_subscription,vsphere_foundation_subscription).
instance_of(lm_et405_2024_norm_5_1,duty_to_act).
instance_of(lm_et405_2024_norm_5_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_5_1,et405_2024_norm_5_1).
legal_moment_bearer(lm_et405_2024_norm_5_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_5_1,provide_vsphere_foundation_subscription).
legal_moment_condition(lm_et405_2024_norm_5_1,none).
legal_moment_part_of_agreement(lm_et405_2024_norm_5_1,contrato_ocs_405_2024).
legal_relation_instance(et405_2024_norm_5_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_vsphere_foundation_subscription).
et_source_item(et_ocs_405_2024,6,'2.1.1').
et_source_paragraph(et_ocs_405_2024,6,'2.1.1. Cada subscrição deve permitir, no mínimo, o correto licenciamento de um core do servidor físico independente da quantidade de memória RAM, número de placas de rede e espaço de armazenamento;').
et_source_location(et_ocs_405_2024,6,pages([26])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_6,'Anexo I – item 2.1.1','2.1.1. Cada subscrição deve permitir, no mínimo, o correto licenciamento de um core do servidor físico independente da quantidade de memória RAM, número de placas de rede e espaço de armazenamento;').
clause_of(et405_2024_item_6,contrato_ocs_405_2024).
et_provenance(et405_2024_item_6,et_ocs_405_2024,paragraphs([6])).
et_provenance_page(et405_2024_item_6,et_ocs_405_2024,pages([26])).
et_specification(et_ocs_405_2024,6,vsphere_foundation_subscription,documented_item,'2.1.1. Cada subscrição deve permitir, no mínimo, o correto licenciamento de um core do servidor físico independente da quantidade de memória RAM, número de placas de rede e espaço de armazenamento;').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_6_1,'Anexo I – item 2.1.1','2.1.1. Cada subscrição deve permitir, no mínimo, o correto licenciamento de um core do servidor físico independente da quantidade de memória RAM, número de placas de rede e espaço de armazenamento;').
clause_of(et405_2024_norm_6_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_6_1,et_ocs_405_2024,paragraphs([6])).
et_provenance_page(et405_2024_norm_6_1,et_ocs_405_2024,pages([26])).
document_unit_parent(et405_2024_norm_6_1,et405_2024_item_6).
et_clause_scope(et405_2024_norm_6_1,general).
et_legal_relation(et405_2024_norm_6_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_license_for_physical_server_core,none,general).
et_action_target(et405_2024_norm_6_1,provide_license_for_physical_server_core,vsphere_foundation_subscription).
instance_of(lm_et405_2024_norm_6_1,duty_to_act).
instance_of(lm_et405_2024_norm_6_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_6_1,et405_2024_norm_6_1).
legal_moment_bearer(lm_et405_2024_norm_6_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_6_1,provide_license_for_physical_server_core).
legal_moment_condition(lm_et405_2024_norm_6_1,none).
legal_moment_part_of_agreement(lm_et405_2024_norm_6_1,contrato_ocs_405_2024).
legal_relation_instance(et405_2024_norm_6_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_license_for_physical_server_core).
et_source_item(et_ocs_405_2024,7,'2.1.2').
et_source_paragraph(et_ocs_405_2024,7,'2.1.2. Permitir a utilização do software Aria Operations Standard em sua última versão com, no mínimo, as funcionalidades descritas a seguir:').
et_source_location(et_ocs_405_2024,7,pages([26])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_7,'Anexo I – item 2.1.2','2.1.2. Permitir a utilização do software Aria Operations Standard em sua última versão com, no mínimo, as funcionalidades descritas a seguir:').
clause_of(et405_2024_item_7,contrato_ocs_405_2024).
et_provenance(et405_2024_item_7,et_ocs_405_2024,paragraphs([7])).
et_provenance_page(et405_2024_item_7,et_ocs_405_2024,pages([26])).
et_specification(et_ocs_405_2024,7,vsphere_foundation_subscription,documented_item,'2.1.2. Permitir a utilização do software Aria Operations Standard em sua última versão com, no mínimo, as funcionalidades descritas a seguir:').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_7_1,'Anexo I – item 2.1.2','2.1.2. Permitir a utilização do software Aria Operations Standard em sua última versão com, no mínimo, as funcionalidades descritas a seguir:').
clause_of(et405_2024_norm_7_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_7_1,et_ocs_405_2024,paragraphs([7])).
et_provenance_page(et405_2024_norm_7_1,et_ocs_405_2024,pages([26])).
document_unit_parent(et405_2024_norm_7_1,et405_2024_item_7).
et_clause_scope(et405_2024_norm_7_1,general).
et_legal_relation(et405_2024_norm_7_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,include_aria_operations_standard_latest_version,none,general).
et_action_target(et405_2024_norm_7_1,include_aria_operations_standard_latest_version,vsphere_foundation_subscription).
instance_of(lm_et405_2024_norm_7_1,duty_to_act).
instance_of(lm_et405_2024_norm_7_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_7_1,et405_2024_norm_7_1).
legal_moment_bearer(lm_et405_2024_norm_7_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_7_1,include_aria_operations_standard_latest_version).
legal_moment_condition(lm_et405_2024_norm_7_1,none).
legal_moment_part_of_agreement(lm_et405_2024_norm_7_1,contrato_ocs_405_2024).
legal_relation_instance(et405_2024_norm_7_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,include_aria_operations_standard_latest_version).
et_source_item(et_ocs_405_2024,8,'2.1.2.1').
et_source_paragraph(et_ocs_405_2024,8,'2.1.2.1. Monitoração e análise de desempenho de máquinas virtuais;').
et_source_location(et_ocs_405_2024,8,pages([26])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_8,'Anexo I – item 2.1.2.1','2.1.2.1. Monitoração e análise de desempenho de máquinas virtuais;').
clause_of(et405_2024_item_8,contrato_ocs_405_2024).
et_provenance(et405_2024_item_8,et_ocs_405_2024,paragraphs([8])).
et_provenance_page(et405_2024_item_8,et_ocs_405_2024,pages([26])).
et_specification(et_ocs_405_2024,8,aria_operations_standard,documented_item,'2.1.2.1. Monitoração e análise de desempenho de máquinas virtuais;').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_8_1,'Anexo I – item 2.1.2.1','2.1.2.1. Monitoração e análise de desempenho de máquinas virtuais;').
clause_of(et405_2024_norm_8_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_8_1,et_ocs_405_2024,paragraphs([8])).
et_provenance_page(et405_2024_norm_8_1,et_ocs_405_2024,pages([26])).
document_unit_parent(et405_2024_norm_8_1,et405_2024_item_8).
et_clause_scope(et405_2024_norm_8_1,general).
et_legal_relation(et405_2024_norm_8_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_software_with_vm_performance_monitoring,none,general).
et_action_target(et405_2024_norm_8_1,provide_software_with_vm_performance_monitoring,aria_operations_standard).
instance_of(lm_et405_2024_norm_8_1,duty_to_act).
instance_of(lm_et405_2024_norm_8_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_8_1,et405_2024_norm_8_1).
legal_moment_bearer(lm_et405_2024_norm_8_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_8_1,provide_software_with_vm_performance_monitoring).
legal_moment_condition(lm_et405_2024_norm_8_1,none).
legal_moment_part_of_agreement(lm_et405_2024_norm_8_1,contrato_ocs_405_2024).
legal_relation_instance(et405_2024_norm_8_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_software_with_vm_performance_monitoring).
et_source_item(et_ocs_405_2024,9,'2.1.2.2').
et_source_paragraph(et_ocs_405_2024,9,'2.1.2.2. Relatórios de máquinas virtuais com excesso e desperdício de recursos;').
et_source_location(et_ocs_405_2024,9,pages([26])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_9,'Anexo I – item 2.1.2.2','2.1.2.2. Relatórios de máquinas virtuais com excesso e desperdício de recursos;').
clause_of(et405_2024_item_9,contrato_ocs_405_2024).
et_provenance(et405_2024_item_9,et_ocs_405_2024,paragraphs([9])).
et_provenance_page(et405_2024_item_9,et_ocs_405_2024,pages([26])).
et_specification(et_ocs_405_2024,9,aria_operations_standard,documented_item,'2.1.2.2. Relatórios de máquinas virtuais com excesso e desperdício de recursos;').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_9_1,'Anexo I – item 2.1.2.2','2.1.2.2. Relatórios de máquinas virtuais com excesso e desperdício de recursos;').
clause_of(et405_2024_norm_9_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_9_1,et_ocs_405_2024,paragraphs([9])).
et_provenance_page(et405_2024_norm_9_1,et_ocs_405_2024,pages([26])).
document_unit_parent(et405_2024_norm_9_1,et405_2024_item_9).
et_clause_scope(et405_2024_norm_9_1,general).
et_legal_relation(et405_2024_norm_9_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_software_with_vm_resource_waste_reports,none,general).
et_action_target(et405_2024_norm_9_1,provide_software_with_vm_resource_waste_reports,aria_operations_standard).
instance_of(lm_et405_2024_norm_9_1,duty_to_act).
instance_of(lm_et405_2024_norm_9_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_9_1,et405_2024_norm_9_1).
legal_moment_bearer(lm_et405_2024_norm_9_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_9_1,provide_software_with_vm_resource_waste_reports).
legal_moment_condition(lm_et405_2024_norm_9_1,none).
legal_moment_part_of_agreement(lm_et405_2024_norm_9_1,contrato_ocs_405_2024).
legal_relation_instance(et405_2024_norm_9_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_software_with_vm_resource_waste_reports).
et_source_item(et_ocs_405_2024,10,'2.1.3').
et_source_paragraph(et_ocs_405_2024,10,'2.1.3. Permitir a utilização do software Aria Operations for Logs em sua última versão com no mínimo as funcionalidades descritas a seguir:').
et_source_location(et_ocs_405_2024,10,pages([26])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_10,'Anexo I – item 2.1.3','2.1.3. Permitir a utilização do software Aria Operations for Logs em sua última versão com no mínimo as funcionalidades descritas a seguir:').
clause_of(et405_2024_item_10,contrato_ocs_405_2024).
et_provenance(et405_2024_item_10,et_ocs_405_2024,paragraphs([10])).
et_provenance_page(et405_2024_item_10,et_ocs_405_2024,pages([26])).
et_specification(et_ocs_405_2024,10,vsphere_foundation_subscription,documented_item,'2.1.3. Permitir a utilização do software Aria Operations for Logs em sua última versão com no mínimo as funcionalidades descritas a seguir:').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_10_1,'Anexo I – item 2.1.3','2.1.3. Permitir a utilização do software Aria Operations for Logs em sua última versão com no mínimo as funcionalidades descritas a seguir:').
clause_of(et405_2024_norm_10_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_10_1,et_ocs_405_2024,paragraphs([10])).
et_provenance_page(et405_2024_norm_10_1,et_ocs_405_2024,pages([26])).
document_unit_parent(et405_2024_norm_10_1,et405_2024_item_10).
et_clause_scope(et405_2024_norm_10_1,general).
et_legal_relation(et405_2024_norm_10_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,include_aria_operations_for_logs_latest_version,none,general).
et_action_target(et405_2024_norm_10_1,include_aria_operations_for_logs_latest_version,vsphere_foundation_subscription).
instance_of(lm_et405_2024_norm_10_1,duty_to_act).
instance_of(lm_et405_2024_norm_10_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_10_1,et405_2024_norm_10_1).
legal_moment_bearer(lm_et405_2024_norm_10_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_10_1,include_aria_operations_for_logs_latest_version).
legal_moment_condition(lm_et405_2024_norm_10_1,none).
legal_moment_part_of_agreement(lm_et405_2024_norm_10_1,contrato_ocs_405_2024).
legal_relation_instance(et405_2024_norm_10_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,include_aria_operations_for_logs_latest_version).
et_source_item(et_ocs_405_2024,11,'2.1.3.1').
et_source_paragraph(et_ocs_405_2024,11,'2.1.3.1. Suportar a coleta de logs do ambiente VMware e sistema operacional de máquinas com os sistemas operacionais Windows e Linux;').
et_source_location(et_ocs_405_2024,11,pages([26])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_11,'Anexo I – item 2.1.3.1','2.1.3.1. Suportar a coleta de logs do ambiente VMware e sistema operacional de máquinas com os sistemas operacionais Windows e Linux;').
clause_of(et405_2024_item_11,contrato_ocs_405_2024).
et_provenance(et405_2024_item_11,et_ocs_405_2024,paragraphs([11])).
et_provenance_page(et405_2024_item_11,et_ocs_405_2024,pages([26])).
et_specification(et_ocs_405_2024,11,aria_operations_for_logs,documented_item,'2.1.3.1. Suportar a coleta de logs do ambiente VMware e sistema operacional de máquinas com os sistemas operacionais Windows e Linux;').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_11_1,'Anexo I – item 2.1.3.1','2.1.3.1. Suportar a coleta de logs do ambiente VMware e sistema operacional de máquinas com os sistemas operacionais Windows e Linux;').
clause_of(et405_2024_norm_11_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_11_1,et_ocs_405_2024,paragraphs([11])).
et_provenance_page(et405_2024_norm_11_1,et_ocs_405_2024,pages([26])).
document_unit_parent(et405_2024_norm_11_1,et405_2024_item_11).
et_clause_scope(et405_2024_norm_11_1,general).
et_legal_relation(et405_2024_norm_11_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_software_with_vmware_and_os_log_collection,none,general).
et_action_target(et405_2024_norm_11_1,provide_software_with_vmware_and_os_log_collection,aria_operations_for_logs).
instance_of(lm_et405_2024_norm_11_1,duty_to_act).
instance_of(lm_et405_2024_norm_11_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_11_1,et405_2024_norm_11_1).
legal_moment_bearer(lm_et405_2024_norm_11_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_11_1,provide_software_with_vmware_and_os_log_collection).
legal_moment_condition(lm_et405_2024_norm_11_1,none).
legal_moment_part_of_agreement(lm_et405_2024_norm_11_1,contrato_ocs_405_2024).
legal_relation_instance(et405_2024_norm_11_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_software_with_vmware_and_os_log_collection).
et_source_item(et_ocs_405_2024,12,'2.1.3.2').
et_source_paragraph(et_ocs_405_2024,12,'2.1.3.2. Encaminhamento de logs para outras ferramentas;').
et_source_location(et_ocs_405_2024,12,pages([26])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_12,'Anexo I – item 2.1.3.2','2.1.3.2. Encaminhamento de logs para outras ferramentas;').
clause_of(et405_2024_item_12,contrato_ocs_405_2024).
et_provenance(et405_2024_item_12,et_ocs_405_2024,paragraphs([12])).
et_provenance_page(et405_2024_item_12,et_ocs_405_2024,pages([26])).
et_specification(et_ocs_405_2024,12,aria_operations_for_logs,documented_item,'2.1.3.2. Encaminhamento de logs para outras ferramentas;').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_12_1,'Anexo I – item 2.1.3.2','2.1.3.2. Encaminhamento de logs para outras ferramentas;').
clause_of(et405_2024_norm_12_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_12_1,et_ocs_405_2024,paragraphs([12])).
et_provenance_page(et405_2024_norm_12_1,et_ocs_405_2024,pages([26])).
document_unit_parent(et405_2024_norm_12_1,et405_2024_item_12).
et_clause_scope(et405_2024_norm_12_1,general).
et_legal_relation(et405_2024_norm_12_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_software_with_log_forwarding,none,general).
et_action_target(et405_2024_norm_12_1,provide_software_with_log_forwarding,aria_operations_for_logs).
instance_of(lm_et405_2024_norm_12_1,duty_to_act).
instance_of(lm_et405_2024_norm_12_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_12_1,et405_2024_norm_12_1).
legal_moment_bearer(lm_et405_2024_norm_12_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_12_1,provide_software_with_log_forwarding).
legal_moment_condition(lm_et405_2024_norm_12_1,none).
legal_moment_part_of_agreement(lm_et405_2024_norm_12_1,contrato_ocs_405_2024).
legal_relation_instance(et405_2024_norm_12_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_software_with_log_forwarding).
et_source_item(et_ocs_405_2024,13,'2.1.3.3').
et_source_paragraph(et_ocs_405_2024,13,'2.1.3.3. Criação de alertas com base em regras.').
et_source_location(et_ocs_405_2024,13,pages([26])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_13,'Anexo I – item 2.1.3.3','2.1.3.3. Criação de alertas com base em regras.').
clause_of(et405_2024_item_13,contrato_ocs_405_2024).
et_provenance(et405_2024_item_13,et_ocs_405_2024,paragraphs([13])).
et_provenance_page(et405_2024_item_13,et_ocs_405_2024,pages([26])).
et_specification(et_ocs_405_2024,13,aria_operations_for_logs,documented_item,'2.1.3.3. Criação de alertas com base em regras.').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_13_1,'Anexo I – item 2.1.3.3','2.1.3.3. Criação de alertas com base em regras.').
clause_of(et405_2024_norm_13_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_13_1,et_ocs_405_2024,paragraphs([13])).
et_provenance_page(et405_2024_norm_13_1,et_ocs_405_2024,pages([26])).
document_unit_parent(et405_2024_norm_13_1,et405_2024_item_13).
et_clause_scope(et405_2024_norm_13_1,general).
et_legal_relation(et405_2024_norm_13_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_software_with_rule_based_alerts,none,general).
et_action_target(et405_2024_norm_13_1,provide_software_with_rule_based_alerts,aria_operations_for_logs).
instance_of(lm_et405_2024_norm_13_1,duty_to_act).
instance_of(lm_et405_2024_norm_13_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_13_1,et405_2024_norm_13_1).
legal_moment_bearer(lm_et405_2024_norm_13_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_13_1,provide_software_with_rule_based_alerts).
legal_moment_condition(lm_et405_2024_norm_13_1,none).
legal_moment_part_of_agreement(lm_et405_2024_norm_13_1,contrato_ocs_405_2024).
legal_relation_instance(et405_2024_norm_13_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_software_with_rule_based_alerts).
et_source_item(et_ocs_405_2024,14,'2.1.4').
et_source_paragraph(et_ocs_405_2024,14,'2.1.4. Permitir a utilização do software vCenter Standard em sua última versão com, no mínimo, as funcionalidades descritas a seguir:').
et_source_location(et_ocs_405_2024,14,pages([26])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_14,'Anexo I – item 2.1.4','2.1.4. Permitir a utilização do software vCenter Standard em sua última versão com, no mínimo, as funcionalidades descritas a seguir:').
clause_of(et405_2024_item_14,contrato_ocs_405_2024).
et_provenance(et405_2024_item_14,et_ocs_405_2024,paragraphs([14])).
et_provenance_page(et405_2024_item_14,et_ocs_405_2024,pages([26])).
et_specification(et_ocs_405_2024,14,vsphere_foundation_subscription,documented_item,'2.1.4. Permitir a utilização do software vCenter Standard em sua última versão com, no mínimo, as funcionalidades descritas a seguir:').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_14_1,'Anexo I – item 2.1.4','2.1.4. Permitir a utilização do software vCenter Standard em sua última versão com, no mínimo, as funcionalidades descritas a seguir:').
clause_of(et405_2024_norm_14_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_14_1,et_ocs_405_2024,paragraphs([14])).
et_provenance_page(et405_2024_norm_14_1,et_ocs_405_2024,pages([26])).
document_unit_parent(et405_2024_norm_14_1,et405_2024_item_14).
et_clause_scope(et405_2024_norm_14_1,general).
et_legal_relation(et405_2024_norm_14_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,include_vcenter_standard_latest_version,none,general).
et_action_target(et405_2024_norm_14_1,include_vcenter_standard_latest_version,vsphere_foundation_subscription).
instance_of(lm_et405_2024_norm_14_1,duty_to_act).
instance_of(lm_et405_2024_norm_14_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_14_1,et405_2024_norm_14_1).
legal_moment_bearer(lm_et405_2024_norm_14_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_14_1,include_vcenter_standard_latest_version).
legal_moment_condition(lm_et405_2024_norm_14_1,none).
legal_moment_part_of_agreement(lm_et405_2024_norm_14_1,contrato_ocs_405_2024).
legal_relation_instance(et405_2024_norm_14_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,include_vcenter_standard_latest_version).
et_source_item(et_ocs_405_2024,15,'2.1.4.1').
et_source_paragraph(et_ocs_405_2024,15,'2.1.4.1. Lifecycle Manager: Controle e automatização de correções (patches) e atualizações de hospedeiros (hosts) e serviços do sistema de virtualização;').
et_source_location(et_ocs_405_2024,15,pages([26])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_15,'Anexo I – item 2.1.4.1','2.1.4.1. Lifecycle Manager: Controle e automatização de correções (patches) e atualizações de hospedeiros (hosts) e serviços do sistema de virtualização;').
clause_of(et405_2024_item_15,contrato_ocs_405_2024).
et_provenance(et405_2024_item_15,et_ocs_405_2024,paragraphs([15])).
et_provenance_page(et405_2024_item_15,et_ocs_405_2024,pages([26])).
et_specification(et_ocs_405_2024,15,vcenter_standard,documented_item,'2.1.4.1. Lifecycle Manager: Controle e automatização de correções (patches) e atualizações de hospedeiros (hosts) e serviços do sistema de virtualização;').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_15_1,'Anexo I – item 2.1.4.1','2.1.4.1. Lifecycle Manager: Controle e automatização de correções (patches) e atualizações de hospedeiros (hosts) e serviços do sistema de virtualização;').
clause_of(et405_2024_norm_15_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_15_1,et_ocs_405_2024,paragraphs([15])).
et_provenance_page(et405_2024_norm_15_1,et_ocs_405_2024,pages([26])).
document_unit_parent(et405_2024_norm_15_1,et405_2024_item_15).
et_clause_scope(et405_2024_norm_15_1,general).
et_legal_relation(et405_2024_norm_15_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_software_with_host_patch_and_update_automation,none,general).
et_action_target(et405_2024_norm_15_1,provide_software_with_host_patch_and_update_automation,vcenter_standard).
instance_of(lm_et405_2024_norm_15_1,duty_to_act).
instance_of(lm_et405_2024_norm_15_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_15_1,et405_2024_norm_15_1).
legal_moment_bearer(lm_et405_2024_norm_15_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_15_1,provide_software_with_host_patch_and_update_automation).
legal_moment_condition(lm_et405_2024_norm_15_1,none).
legal_moment_part_of_agreement(lm_et405_2024_norm_15_1,contrato_ocs_405_2024).
legal_relation_instance(et405_2024_norm_15_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_software_with_host_patch_and_update_automation).
et_source_item(et_ocs_405_2024,16,'2.1.4.2').
et_source_paragraph(et_ocs_405_2024,16,'2.1.4.2. vCenter Server Profiles: Permitir a definição de configurações que possam ser aplicadas em múltiplos vCenters;').
et_source_location(et_ocs_405_2024,16,pages([26])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_16,'Anexo I – item 2.1.4.2','2.1.4.2. vCenter Server Profiles: Permitir a definição de configurações que possam ser aplicadas em múltiplos vCenters;').
clause_of(et405_2024_item_16,contrato_ocs_405_2024).
et_provenance(et405_2024_item_16,et_ocs_405_2024,paragraphs([16])).
et_provenance_page(et405_2024_item_16,et_ocs_405_2024,pages([26])).
et_specification(et_ocs_405_2024,16,vcenter_standard,documented_item,'2.1.4.2. vCenter Server Profiles: Permitir a definição de configurações que possam ser aplicadas em múltiplos vCenters;').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_16_1,'Anexo I – item 2.1.4.2','2.1.4.2. vCenter Server Profiles: Permitir a definição de configurações que possam ser aplicadas em múltiplos vCenters;').
clause_of(et405_2024_norm_16_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_16_1,et_ocs_405_2024,paragraphs([16])).
et_provenance_page(et405_2024_norm_16_1,et_ocs_405_2024,pages([26])).
document_unit_parent(et405_2024_norm_16_1,et405_2024_item_16).
et_clause_scope(et405_2024_norm_16_1,general).
et_legal_relation(et405_2024_norm_16_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_software_with_multi_vcenter_configuration_profiles,none,general).
et_action_target(et405_2024_norm_16_1,provide_software_with_multi_vcenter_configuration_profiles,vcenter_standard).
instance_of(lm_et405_2024_norm_16_1,duty_to_act).
instance_of(lm_et405_2024_norm_16_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_16_1,et405_2024_norm_16_1).
legal_moment_bearer(lm_et405_2024_norm_16_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_16_1,provide_software_with_multi_vcenter_configuration_profiles).
legal_moment_condition(lm_et405_2024_norm_16_1,none).
legal_moment_part_of_agreement(lm_et405_2024_norm_16_1,contrato_ocs_405_2024).
legal_relation_instance(et405_2024_norm_16_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_software_with_multi_vcenter_configuration_profiles).
et_source_item(et_ocs_405_2024,17,'2.1.4.3').
et_source_paragraph(et_ocs_405_2024,17,'2.1.4.3. Content Library: Gerenciamento centralizado de templates de máquinas virtuais e imagens ISO;').
et_source_location(et_ocs_405_2024,17,pages([27])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_17,'Anexo I – item 2.1.4.3','2.1.4.3. Content Library: Gerenciamento centralizado de templates de máquinas virtuais e imagens ISO;').
clause_of(et405_2024_item_17,contrato_ocs_405_2024).
et_provenance(et405_2024_item_17,et_ocs_405_2024,paragraphs([17])).
et_provenance_page(et405_2024_item_17,et_ocs_405_2024,pages([27])).
et_specification(et_ocs_405_2024,17,vcenter_standard,documented_item,'2.1.4.3. Content Library: Gerenciamento centralizado de templates de máquinas virtuais e imagens ISO;').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_17_1,'Anexo I – item 2.1.4.3','2.1.4.3. Content Library: Gerenciamento centralizado de templates de máquinas virtuais e imagens ISO;').
clause_of(et405_2024_norm_17_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_17_1,et_ocs_405_2024,paragraphs([17])).
et_provenance_page(et405_2024_norm_17_1,et_ocs_405_2024,pages([27])).
document_unit_parent(et405_2024_norm_17_1,et405_2024_item_17).
et_clause_scope(et405_2024_norm_17_1,general).
et_legal_relation(et405_2024_norm_17_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_software_with_centralized_vm_template_and_iso_library,none,general).
et_action_target(et405_2024_norm_17_1,provide_software_with_centralized_vm_template_and_iso_library,vcenter_standard).
instance_of(lm_et405_2024_norm_17_1,duty_to_act).
instance_of(lm_et405_2024_norm_17_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_17_1,et405_2024_norm_17_1).
legal_moment_bearer(lm_et405_2024_norm_17_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_17_1,provide_software_with_centralized_vm_template_and_iso_library).
legal_moment_condition(lm_et405_2024_norm_17_1,none).
legal_moment_part_of_agreement(lm_et405_2024_norm_17_1,contrato_ocs_405_2024).
legal_relation_instance(et405_2024_norm_17_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_software_with_centralized_vm_template_and_iso_library).
et_source_item(et_ocs_405_2024,18,'2.1.5').
et_source_paragraph(et_ocs_405_2024,18,'2.1.5. Permitir a utilização do software vSphere Enterprise Plus em sua última versão com, no mínimo, as funcionalidades descritas a seguir:').
et_source_location(et_ocs_405_2024,18,pages([27])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_18,'Anexo I – item 2.1.5','2.1.5. Permitir a utilização do software vSphere Enterprise Plus em sua última versão com, no mínimo, as funcionalidades descritas a seguir:').
clause_of(et405_2024_item_18,contrato_ocs_405_2024).
et_provenance(et405_2024_item_18,et_ocs_405_2024,paragraphs([18])).
et_provenance_page(et405_2024_item_18,et_ocs_405_2024,pages([27])).
et_specification(et_ocs_405_2024,18,vsphere_foundation_subscription,documented_item,'2.1.5. Permitir a utilização do software vSphere Enterprise Plus em sua última versão com, no mínimo, as funcionalidades descritas a seguir:').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_18_1,'Anexo I – item 2.1.5','2.1.5. Permitir a utilização do software vSphere Enterprise Plus em sua última versão com, no mínimo, as funcionalidades descritas a seguir:').
clause_of(et405_2024_norm_18_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_18_1,et_ocs_405_2024,paragraphs([18])).
et_provenance_page(et405_2024_norm_18_1,et_ocs_405_2024,pages([27])).
document_unit_parent(et405_2024_norm_18_1,et405_2024_item_18).
et_clause_scope(et405_2024_norm_18_1,general).
et_legal_relation(et405_2024_norm_18_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,include_vsphere_enterprise_plus_latest_version,none,general).
et_action_target(et405_2024_norm_18_1,include_vsphere_enterprise_plus_latest_version,vsphere_foundation_subscription).
instance_of(lm_et405_2024_norm_18_1,duty_to_act).
instance_of(lm_et405_2024_norm_18_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_18_1,et405_2024_norm_18_1).
legal_moment_bearer(lm_et405_2024_norm_18_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_18_1,include_vsphere_enterprise_plus_latest_version).
legal_moment_condition(lm_et405_2024_norm_18_1,none).
legal_moment_part_of_agreement(lm_et405_2024_norm_18_1,contrato_ocs_405_2024).
legal_relation_instance(et405_2024_norm_18_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,include_vsphere_enterprise_plus_latest_version).
et_source_item(et_ocs_405_2024,19,'2.1.5.1').
et_source_paragraph(et_ocs_405_2024,19,'2.1.5.1. Distributed Switch: Chaveador (switch) virtual distribuído com configuração, administração e monitoração centralizada de todos os clusters e máquinas físicas;').
et_source_location(et_ocs_405_2024,19,pages([27])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_19,'Anexo I – item 2.1.5.1','2.1.5.1. Distributed Switch: Chaveador (switch) virtual distribuído com configuração, administração e monitoração centralizada de todos os clusters e máquinas físicas;').
clause_of(et405_2024_item_19,contrato_ocs_405_2024).
et_provenance(et405_2024_item_19,et_ocs_405_2024,paragraphs([19])).
et_provenance_page(et405_2024_item_19,et_ocs_405_2024,pages([27])).
et_specification(et_ocs_405_2024,19,vsphere_enterprise_plus,documented_item,'2.1.5.1. Distributed Switch: Chaveador (switch) virtual distribuído com configuração, administração e monitoração centralizada de todos os clusters e máquinas físicas;').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_19_1,'Anexo I – item 2.1.5.1','2.1.5.1. Distributed Switch: Chaveador (switch) virtual distribuído com configuração, administração e monitoração centralizada de todos os clusters e máquinas físicas;').
clause_of(et405_2024_norm_19_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_19_1,et_ocs_405_2024,paragraphs([19])).
et_provenance_page(et405_2024_norm_19_1,et_ocs_405_2024,pages([27])).
document_unit_parent(et405_2024_norm_19_1,et405_2024_item_19).
et_clause_scope(et405_2024_norm_19_1,general).
et_legal_relation(et405_2024_norm_19_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_software_with_distributed_virtual_switch_management,none,general).
et_action_target(et405_2024_norm_19_1,provide_software_with_distributed_virtual_switch_management,vsphere_enterprise_plus).
instance_of(lm_et405_2024_norm_19_1,duty_to_act).
instance_of(lm_et405_2024_norm_19_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_19_1,et405_2024_norm_19_1).
legal_moment_bearer(lm_et405_2024_norm_19_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_19_1,provide_software_with_distributed_virtual_switch_management).
legal_moment_condition(lm_et405_2024_norm_19_1,none).
legal_moment_part_of_agreement(lm_et405_2024_norm_19_1,contrato_ocs_405_2024).
legal_relation_instance(et405_2024_norm_19_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_software_with_distributed_virtual_switch_management).
et_source_item(et_ocs_405_2024,20,'2.1.5.2').
et_source_paragraph(et_ocs_405_2024,20,'2.1.5.2. Virtual TPM: Permitir o uso de dispositivos TPM 2.0 virtuais pelas máquinas virtuais;').
et_source_location(et_ocs_405_2024,20,pages([27])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_20,'Anexo I – item 2.1.5.2','2.1.5.2. Virtual TPM: Permitir o uso de dispositivos TPM 2.0 virtuais pelas máquinas virtuais;').
clause_of(et405_2024_item_20,contrato_ocs_405_2024).
et_provenance(et405_2024_item_20,et_ocs_405_2024,paragraphs([20])).
et_provenance_page(et405_2024_item_20,et_ocs_405_2024,pages([27])).
et_specification(et_ocs_405_2024,20,vsphere_enterprise_plus,documented_item,'2.1.5.2. Virtual TPM: Permitir o uso de dispositivos TPM 2.0 virtuais pelas máquinas virtuais;').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_20_1,'Anexo I – item 2.1.5.2','2.1.5.2. Virtual TPM: Permitir o uso de dispositivos TPM 2.0 virtuais pelas máquinas virtuais;').
clause_of(et405_2024_norm_20_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_20_1,et_ocs_405_2024,paragraphs([20])).
et_provenance_page(et405_2024_norm_20_1,et_ocs_405_2024,pages([27])).
document_unit_parent(et405_2024_norm_20_1,et405_2024_item_20).
et_clause_scope(et405_2024_norm_20_1,general).
et_legal_relation(et405_2024_norm_20_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_software_with_virtual_tpm,none,general).
et_action_target(et405_2024_norm_20_1,provide_software_with_virtual_tpm,vsphere_enterprise_plus).
instance_of(lm_et405_2024_norm_20_1,duty_to_act).
instance_of(lm_et405_2024_norm_20_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_20_1,et405_2024_norm_20_1).
legal_moment_bearer(lm_et405_2024_norm_20_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_20_1,provide_software_with_virtual_tpm).
legal_moment_condition(lm_et405_2024_norm_20_1,none).
legal_moment_part_of_agreement(lm_et405_2024_norm_20_1,contrato_ocs_405_2024).
legal_relation_instance(et405_2024_norm_20_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_software_with_virtual_tpm).
et_source_item(et_ocs_405_2024,21,'2.1.5.3').
et_source_paragraph(et_ocs_405_2024,21,'2.1.5.3. Virtual Machine Encryption: Permitir criptografia dos dados de máquinas virtuais;').
et_source_location(et_ocs_405_2024,21,pages([27])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_21,'Anexo I – item 2.1.5.3','2.1.5.3. Virtual Machine Encryption: Permitir criptografia dos dados de máquinas virtuais;').
clause_of(et405_2024_item_21,contrato_ocs_405_2024).
et_provenance(et405_2024_item_21,et_ocs_405_2024,paragraphs([21])).
et_provenance_page(et405_2024_item_21,et_ocs_405_2024,pages([27])).
et_specification(et_ocs_405_2024,21,vsphere_enterprise_plus,documented_item,'2.1.5.3. Virtual Machine Encryption: Permitir criptografia dos dados de máquinas virtuais;').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_21_1,'Anexo I – item 2.1.5.3','2.1.5.3. Virtual Machine Encryption: Permitir criptografia dos dados de máquinas virtuais;').
clause_of(et405_2024_norm_21_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_21_1,et_ocs_405_2024,paragraphs([21])).
et_provenance_page(et405_2024_norm_21_1,et_ocs_405_2024,pages([27])).
document_unit_parent(et405_2024_norm_21_1,et405_2024_item_21).
et_clause_scope(et405_2024_norm_21_1,general).
et_legal_relation(et405_2024_norm_21_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_software_with_vm_data_encryption,none,general).
et_action_target(et405_2024_norm_21_1,provide_software_with_vm_data_encryption,vsphere_enterprise_plus).
instance_of(lm_et405_2024_norm_21_1,duty_to_act).
instance_of(lm_et405_2024_norm_21_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_21_1,et405_2024_norm_21_1).
legal_moment_bearer(lm_et405_2024_norm_21_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_21_1,provide_software_with_vm_data_encryption).
legal_moment_condition(lm_et405_2024_norm_21_1,none).
legal_moment_part_of_agreement(lm_et405_2024_norm_21_1,contrato_ocs_405_2024).
legal_relation_instance(et405_2024_norm_21_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_software_with_vm_data_encryption).
et_source_item(et_ocs_405_2024,22,'2.1.5.4').
et_source_paragraph(et_ocs_405_2024,22,'2.1.5.4. High Availability: Clusters de alta disponibilidade, para falhas de hardware e software, e movimentação e reinício das máquinas virtuais para outro nó disponível, de forma automatizada;').
et_source_location(et_ocs_405_2024,22,pages([27])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_22,'Anexo I – item 2.1.5.4','2.1.5.4. High Availability: Clusters de alta disponibilidade, para falhas de hardware e software, e movimentação e reinício das máquinas virtuais para outro nó disponível, de forma automatizada;').
clause_of(et405_2024_item_22,contrato_ocs_405_2024).
et_provenance(et405_2024_item_22,et_ocs_405_2024,paragraphs([22])).
et_provenance_page(et405_2024_item_22,et_ocs_405_2024,pages([27])).
et_specification(et_ocs_405_2024,22,vsphere_enterprise_plus,documented_item,'2.1.5.4. High Availability: Clusters de alta disponibilidade, para falhas de hardware e software, e movimentação e reinício das máquinas virtuais para outro nó disponível, de forma automatizada;').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_22_1,'Anexo I – item 2.1.5.4','2.1.5.4. High Availability: Clusters de alta disponibilidade, para falhas de hardware e software, e movimentação e reinício das máquinas virtuais para outro nó disponível, de forma automatizada;').
clause_of(et405_2024_norm_22_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_22_1,et_ocs_405_2024,paragraphs([22])).
et_provenance_page(et405_2024_norm_22_1,et_ocs_405_2024,pages([27])).
document_unit_parent(et405_2024_norm_22_1,et405_2024_item_22).
et_clause_scope(et405_2024_norm_22_1,general).
et_legal_relation(et405_2024_norm_22_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_software_with_automated_cluster_failover,none,general).
et_action_target(et405_2024_norm_22_1,provide_software_with_automated_cluster_failover,vsphere_enterprise_plus).
instance_of(lm_et405_2024_norm_22_1,duty_to_act).
instance_of(lm_et405_2024_norm_22_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_22_1,et405_2024_norm_22_1).
legal_moment_bearer(lm_et405_2024_norm_22_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_22_1,provide_software_with_automated_cluster_failover).
legal_moment_condition(lm_et405_2024_norm_22_1,none).
legal_moment_part_of_agreement(lm_et405_2024_norm_22_1,contrato_ocs_405_2024).
legal_relation_instance(et405_2024_norm_22_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_software_with_automated_cluster_failover).
et_source_item(et_ocs_405_2024,23,'2.1.5.5').
et_source_paragraph(et_ocs_405_2024,23,'2.1.5.5. Fault Tolerance: Clusters de alta disponibilidade com replicação contínua das máquinas virtuais de até 8 vCPUs entre máquinas físicas, de forma a não ocorrer disrupção em caso de falhas de hardware e software, de forma automatizada;').
et_source_location(et_ocs_405_2024,23,pages([27])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_23,'Anexo I – item 2.1.5.5','2.1.5.5. Fault Tolerance: Clusters de alta disponibilidade com replicação contínua das máquinas virtuais de até 8 vCPUs entre máquinas físicas, de forma a não ocorrer disrupção em caso de falhas de hardware e software, de forma automatizada;').
clause_of(et405_2024_item_23,contrato_ocs_405_2024).
et_provenance(et405_2024_item_23,et_ocs_405_2024,paragraphs([23])).
et_provenance_page(et405_2024_item_23,et_ocs_405_2024,pages([27])).
et_specification(et_ocs_405_2024,23,vsphere_enterprise_plus,documented_item,'2.1.5.5. Fault Tolerance: Clusters de alta disponibilidade com replicação contínua das máquinas virtuais de até 8 vCPUs entre máquinas físicas, de forma a não ocorrer disrupção em caso de falhas de hardware e software, de forma automatizada;').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_23_1,'Anexo I – item 2.1.5.5','2.1.5.5. Fault Tolerance: Clusters de alta disponibilidade com replicação contínua das máquinas virtuais de até 8 vCPUs entre máquinas físicas, de forma a não ocorrer disrupção em caso de falhas de hardware e software, de forma automatizada;').
clause_of(et405_2024_norm_23_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_23_1,et_ocs_405_2024,paragraphs([23])).
et_provenance_page(et405_2024_norm_23_1,et_ocs_405_2024,pages([27])).
document_unit_parent(et405_2024_norm_23_1,et405_2024_item_23).
et_clause_scope(et405_2024_norm_23_1,general).
et_legal_relation(et405_2024_norm_23_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_software_with_continuous_vm_replication_fault_tolerance,none,general).
et_action_target(et405_2024_norm_23_1,provide_software_with_continuous_vm_replication_fault_tolerance,vsphere_enterprise_plus).
instance_of(lm_et405_2024_norm_23_1,duty_to_act).
instance_of(lm_et405_2024_norm_23_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_23_1,et405_2024_norm_23_1).
legal_moment_bearer(lm_et405_2024_norm_23_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_23_1,provide_software_with_continuous_vm_replication_fault_tolerance).
legal_moment_condition(lm_et405_2024_norm_23_1,none).
legal_moment_part_of_agreement(lm_et405_2024_norm_23_1,contrato_ocs_405_2024).
legal_relation_instance(et405_2024_norm_23_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_software_with_continuous_vm_replication_fault_tolerance).
et_source_item(et_ocs_405_2024,24,'2.1.5.6').
et_source_paragraph(et_ocs_405_2024,24,'2.1.5.6. vMotion e Storage vMotion: Movimentação online e sem disrupção de máquinas virtuais entre máquinas físicas e áreas de armazenamento de dados;').
et_source_location(et_ocs_405_2024,24,pages([27])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_24,'Anexo I – item 2.1.5.6','2.1.5.6. vMotion e Storage vMotion: Movimentação online e sem disrupção de máquinas virtuais entre máquinas físicas e áreas de armazenamento de dados;').
clause_of(et405_2024_item_24,contrato_ocs_405_2024).
et_provenance(et405_2024_item_24,et_ocs_405_2024,paragraphs([24])).
et_provenance_page(et405_2024_item_24,et_ocs_405_2024,pages([27])).
et_specification(et_ocs_405_2024,24,vsphere_enterprise_plus,documented_item,'2.1.5.6. vMotion e Storage vMotion: Movimentação online e sem disrupção de máquinas virtuais entre máquinas físicas e áreas de armazenamento de dados;').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_24_1,'Anexo I – item 2.1.5.6','2.1.5.6. vMotion e Storage vMotion: Movimentação online e sem disrupção de máquinas virtuais entre máquinas físicas e áreas de armazenamento de dados;').
clause_of(et405_2024_norm_24_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_24_1,et_ocs_405_2024,paragraphs([24])).
et_provenance_page(et405_2024_norm_24_1,et_ocs_405_2024,pages([27])).
document_unit_parent(et405_2024_norm_24_1,et405_2024_item_24).
et_clause_scope(et405_2024_norm_24_1,general).
et_legal_relation(et405_2024_norm_24_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_software_with_online_vm_migration,none,general).
et_action_target(et405_2024_norm_24_1,provide_software_with_online_vm_migration,vsphere_enterprise_plus).
instance_of(lm_et405_2024_norm_24_1,duty_to_act).
instance_of(lm_et405_2024_norm_24_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_24_1,et405_2024_norm_24_1).
legal_moment_bearer(lm_et405_2024_norm_24_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_24_1,provide_software_with_online_vm_migration).
legal_moment_condition(lm_et405_2024_norm_24_1,none).
legal_moment_part_of_agreement(lm_et405_2024_norm_24_1,contrato_ocs_405_2024).
legal_relation_instance(et405_2024_norm_24_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_software_with_online_vm_migration).
et_source_item(et_ocs_405_2024,25,'2.1.5.7').
et_source_paragraph(et_ocs_405_2024,25,'2.1.5.7. Storage APIs for Multipathing: Utilização de uma mesma área de armazenamento de dados através de vários caminhos, de forma a garantir redundância e alta disponibilidade, sem disrupção em caso de falha de um ou mais caminhos;').
et_source_location(et_ocs_405_2024,25,pages([27])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_25,'Anexo I – item 2.1.5.7','2.1.5.7. Storage APIs for Multipathing: Utilização de uma mesma área de armazenamento de dados através de vários caminhos, de forma a garantir redundância e alta disponibilidade, sem disrupção em caso de falha de um ou mais caminhos;').
clause_of(et405_2024_item_25,contrato_ocs_405_2024).
et_provenance(et405_2024_item_25,et_ocs_405_2024,paragraphs([25])).
et_provenance_page(et405_2024_item_25,et_ocs_405_2024,pages([27])).
et_specification(et_ocs_405_2024,25,vsphere_enterprise_plus,documented_item,'2.1.5.7. Storage APIs for Multipathing: Utilização de uma mesma área de armazenamento de dados através de vários caminhos, de forma a garantir redundância e alta disponibilidade, sem disrupção em caso de falha de um ou mais caminhos;').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_25_1,'Anexo I – item 2.1.5.7','2.1.5.7. Storage APIs for Multipathing: Utilização de uma mesma área de armazenamento de dados através de vários caminhos, de forma a garantir redundância e alta disponibilidade, sem disrupção em caso de falha de um ou mais caminhos;').
clause_of(et405_2024_norm_25_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_25_1,et_ocs_405_2024,paragraphs([25])).
et_provenance_page(et405_2024_norm_25_1,et_ocs_405_2024,pages([27])).
document_unit_parent(et405_2024_norm_25_1,et405_2024_item_25).
et_clause_scope(et405_2024_norm_25_1,general).
et_legal_relation(et405_2024_norm_25_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_software_with_storage_multipathing,none,general).
et_action_target(et405_2024_norm_25_1,provide_software_with_storage_multipathing,vsphere_enterprise_plus).
instance_of(lm_et405_2024_norm_25_1,duty_to_act).
instance_of(lm_et405_2024_norm_25_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_25_1,et405_2024_norm_25_1).
legal_moment_bearer(lm_et405_2024_norm_25_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_25_1,provide_software_with_storage_multipathing).
legal_moment_condition(lm_et405_2024_norm_25_1,none).
legal_moment_part_of_agreement(lm_et405_2024_norm_25_1,contrato_ocs_405_2024).
legal_relation_instance(et405_2024_norm_25_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_software_with_storage_multipathing).
et_source_item(et_ocs_405_2024,26,'2.1.5.8').
et_source_paragraph(et_ocs_405_2024,26,'2.1.5.8. Distributed Resources Scheduler (DRS) e Distributed Power Management (DPM): Movimentação online, automática e sem disrupção de máquinas virtuais entre máquinas físicas, de forma a permitir a distribuição de processamento e redução no uso de energia elétrica;').
et_source_location(et_ocs_405_2024,26,pages([27])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_26,'Anexo I – item 2.1.5.8','2.1.5.8. Distributed Resources Scheduler (DRS) e Distributed Power Management (DPM): Movimentação online, automática e sem disrupção de máquinas virtuais entre máquinas físicas, de forma a permitir a distribuição de processamento e redução no uso de energia elétrica;').
clause_of(et405_2024_item_26,contrato_ocs_405_2024).
et_provenance(et405_2024_item_26,et_ocs_405_2024,paragraphs([26])).
et_provenance_page(et405_2024_item_26,et_ocs_405_2024,pages([27])).
et_specification(et_ocs_405_2024,26,vsphere_enterprise_plus,documented_item,'2.1.5.8. Distributed Resources Scheduler (DRS) e Distributed Power Management (DPM): Movimentação online, automática e sem disrupção de máquinas virtuais entre máquinas físicas, de forma a permitir a distribuição de processamento e redução no uso de energia elétrica;').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_26_1,'Anexo I – item 2.1.5.8','2.1.5.8. Distributed Resources Scheduler (DRS) e Distributed Power Management (DPM): Movimentação online, automática e sem disrupção de máquinas virtuais entre máquinas físicas, de forma a permitir a distribuição de processamento e redução no uso de energia elétrica;').
clause_of(et405_2024_norm_26_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_26_1,et_ocs_405_2024,paragraphs([26])).
et_provenance_page(et405_2024_norm_26_1,et_ocs_405_2024,pages([27])).
document_unit_parent(et405_2024_norm_26_1,et405_2024_item_26).
et_clause_scope(et405_2024_norm_26_1,general).
et_legal_relation(et405_2024_norm_26_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_software_with_automated_processing_and_power_distribution,none,general).
et_action_target(et405_2024_norm_26_1,provide_software_with_automated_processing_and_power_distribution,vsphere_enterprise_plus).
instance_of(lm_et405_2024_norm_26_1,duty_to_act).
instance_of(lm_et405_2024_norm_26_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_26_1,et405_2024_norm_26_1).
legal_moment_bearer(lm_et405_2024_norm_26_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_26_1,provide_software_with_automated_processing_and_power_distribution).
legal_moment_condition(lm_et405_2024_norm_26_1,none).
legal_moment_part_of_agreement(lm_et405_2024_norm_26_1,contrato_ocs_405_2024).
legal_relation_instance(et405_2024_norm_26_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_software_with_automated_processing_and_power_distribution).
et_source_item(et_ocs_405_2024,27,'2.1.5.9').
et_source_paragraph(et_ocs_405_2024,27,'2.1.5.9. Storage DRS: Movimentação online, automática e sem disrupção de máquinas virtuais entre áreas de armazenamento de dados, de forma a permitir a distribuição com base em capacidade utilizada e operações leitura e escrita;').
et_source_location(et_ocs_405_2024,27,pages([27])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_27,'Anexo I – item 2.1.5.9','2.1.5.9. Storage DRS: Movimentação online, automática e sem disrupção de máquinas virtuais entre áreas de armazenamento de dados, de forma a permitir a distribuição com base em capacidade utilizada e operações leitura e escrita;').
clause_of(et405_2024_item_27,contrato_ocs_405_2024).
et_provenance(et405_2024_item_27,et_ocs_405_2024,paragraphs([27])).
et_provenance_page(et405_2024_item_27,et_ocs_405_2024,pages([27])).
et_specification(et_ocs_405_2024,27,vsphere_enterprise_plus,documented_item,'2.1.5.9. Storage DRS: Movimentação online, automática e sem disrupção de máquinas virtuais entre áreas de armazenamento de dados, de forma a permitir a distribuição com base em capacidade utilizada e operações leitura e escrita;').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_27_1,'Anexo I – item 2.1.5.9','2.1.5.9. Storage DRS: Movimentação online, automática e sem disrupção de máquinas virtuais entre áreas de armazenamento de dados, de forma a permitir a distribuição com base em capacidade utilizada e operações leitura e escrita;').
clause_of(et405_2024_norm_27_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_27_1,et_ocs_405_2024,paragraphs([27])).
et_provenance_page(et405_2024_norm_27_1,et_ocs_405_2024,pages([27])).
document_unit_parent(et405_2024_norm_27_1,et405_2024_item_27).
et_clause_scope(et405_2024_norm_27_1,general).
et_legal_relation(et405_2024_norm_27_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_software_with_automatic_storage_vm_migration,none,general).
et_action_target(et405_2024_norm_27_1,provide_software_with_automatic_storage_vm_migration,vsphere_enterprise_plus).
instance_of(lm_et405_2024_norm_27_1,duty_to_act).
instance_of(lm_et405_2024_norm_27_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_27_1,et405_2024_norm_27_1).
legal_moment_bearer(lm_et405_2024_norm_27_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_27_1,provide_software_with_automatic_storage_vm_migration).
legal_moment_condition(lm_et405_2024_norm_27_1,none).
legal_moment_part_of_agreement(lm_et405_2024_norm_27_1,contrato_ocs_405_2024).
legal_relation_instance(et405_2024_norm_27_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_software_with_automatic_storage_vm_migration).
et_source_item(et_ocs_405_2024,28,'2.1.5.10').
et_source_paragraph(et_ocs_405_2024,28,'2.1.5.10. Single Root I/O Virtualization (SR-IOV): Permitir que um adaptador PCI Express seja apresentado a múltiplas máquinas virtuais como dispositivos lógicos diferentes;').
et_source_location(et_ocs_405_2024,28,pages([27])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_28,'Anexo I – item 2.1.5.10','2.1.5.10. Single Root I/O Virtualization (SR-IOV): Permitir que um adaptador PCI Express seja apresentado a múltiplas máquinas virtuais como dispositivos lógicos diferentes;').
clause_of(et405_2024_item_28,contrato_ocs_405_2024).
et_provenance(et405_2024_item_28,et_ocs_405_2024,paragraphs([28])).
et_provenance_page(et405_2024_item_28,et_ocs_405_2024,pages([27])).
et_specification(et_ocs_405_2024,28,vsphere_enterprise_plus,documented_item,'2.1.5.10. Single Root I/O Virtualization (SR-IOV): Permitir que um adaptador PCI Express seja apresentado a múltiplas máquinas virtuais como dispositivos lógicos diferentes;').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_28_1,'Anexo I – item 2.1.5.10','2.1.5.10. Single Root I/O Virtualization (SR-IOV): Permitir que um adaptador PCI Express seja apresentado a múltiplas máquinas virtuais como dispositivos lógicos diferentes;').
clause_of(et405_2024_norm_28_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_28_1,et_ocs_405_2024,paragraphs([28])).
et_provenance_page(et405_2024_norm_28_1,et_ocs_405_2024,pages([27])).
document_unit_parent(et405_2024_norm_28_1,et405_2024_item_28).
et_clause_scope(et405_2024_norm_28_1,general).
et_legal_relation(et405_2024_norm_28_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_software_with_single_root_io_virtualization,none,general).
et_action_target(et405_2024_norm_28_1,provide_software_with_single_root_io_virtualization,vsphere_enterprise_plus).
instance_of(lm_et405_2024_norm_28_1,duty_to_act).
instance_of(lm_et405_2024_norm_28_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_28_1,et405_2024_norm_28_1).
legal_moment_bearer(lm_et405_2024_norm_28_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_28_1,provide_software_with_single_root_io_virtualization).
legal_moment_condition(lm_et405_2024_norm_28_1,none).
legal_moment_part_of_agreement(lm_et405_2024_norm_28_1,contrato_ocs_405_2024).
legal_relation_instance(et405_2024_norm_28_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_software_with_single_root_io_virtualization).
et_source_item(et_ocs_405_2024,29,'2.1.5.11').
et_source_paragraph(et_ocs_405_2024,29,'2.1.5.11. Storage I/O Control, Network I/O Control e controle de recursos: Priorização, alocação e controle no uso de recursos como CPU, memória, área de armazenamento de dados e tráfego de rede, por máquina virtual, de forma a permitir controles que impeçam a indisponibilidade de recursos devido a uso excessivo por uma ou mais máquinas virtuais;').
et_source_location(et_ocs_405_2024,29,pages([27,28])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_29,'Anexo I – item 2.1.5.11','2.1.5.11. Storage I/O Control, Network I/O Control e controle de recursos: Priorização, alocação e controle no uso de recursos como CPU, memória, área de armazenamento de dados e tráfego de rede, por máquina virtual, de forma a permitir controles que impeçam a indisponibilidade de recursos devido a uso excessivo por uma ou mais máquinas virtuais;').
clause_of(et405_2024_item_29,contrato_ocs_405_2024).
et_provenance(et405_2024_item_29,et_ocs_405_2024,paragraphs([29])).
et_provenance_page(et405_2024_item_29,et_ocs_405_2024,pages([27,28])).
et_specification(et_ocs_405_2024,29,vsphere_enterprise_plus,documented_item,'2.1.5.11. Storage I/O Control, Network I/O Control e controle de recursos: Priorização, alocação e controle no uso de recursos como CPU, memória, área de armazenamento de dados e tráfego de rede, por máquina virtual, de forma a permitir controles que impeçam a indisponibilidade de recursos devido a uso excessivo por uma ou mais máquinas virtuais;').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_29_1,'Anexo I – item 2.1.5.11','2.1.5.11. Storage I/O Control, Network I/O Control e controle de recursos: Priorização, alocação e controle no uso de recursos como CPU, memória, área de armazenamento de dados e tráfego de rede, por máquina virtual, de forma a permitir controles que impeçam a indisponibilidade de recursos devido a uso excessivo por uma ou mais máquinas virtuais;').
clause_of(et405_2024_norm_29_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_29_1,et_ocs_405_2024,paragraphs([29])).
et_provenance_page(et405_2024_norm_29_1,et_ocs_405_2024,pages([27,28])).
document_unit_parent(et405_2024_norm_29_1,et405_2024_item_29).
et_clause_scope(et405_2024_norm_29_1,general).
et_legal_relation(et405_2024_norm_29_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_software_with_per_vm_resource_control,none,general).
et_action_target(et405_2024_norm_29_1,provide_software_with_per_vm_resource_control,vsphere_enterprise_plus).
instance_of(lm_et405_2024_norm_29_1,duty_to_act).
instance_of(lm_et405_2024_norm_29_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_29_1,et405_2024_norm_29_1).
legal_moment_bearer(lm_et405_2024_norm_29_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_29_1,provide_software_with_per_vm_resource_control).
legal_moment_condition(lm_et405_2024_norm_29_1,none).
legal_moment_part_of_agreement(lm_et405_2024_norm_29_1,contrato_ocs_405_2024).
legal_relation_instance(et405_2024_norm_29_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_software_with_per_vm_resource_control).
et_source_item(et_ocs_405_2024,30,'2.2').
et_source_paragraph(et_ocs_405_2024,30,'2.2. A subscrição VMware Live Recovery Add-on deve permitir, no mínimo, a utilização das funcionalidades a seguir:').
et_source_location(et_ocs_405_2024,30,pages([28])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_30,'Anexo I – item 2.2','2.2. A subscrição VMware Live Recovery Add-on deve permitir, no mínimo, a utilização das funcionalidades a seguir:').
clause_of(et405_2024_item_30,contrato_ocs_405_2024).
et_provenance(et405_2024_item_30,et_ocs_405_2024,paragraphs([30])).
et_provenance_page(et405_2024_item_30,et_ocs_405_2024,pages([28])).
et_specification(et_ocs_405_2024,30,live_recovery_subscription,documented_item,'2.2. A subscrição VMware Live Recovery Add-on deve permitir, no mínimo, a utilização das funcionalidades a seguir:').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_30_1,'Anexo I – item 2.2','2.2. A subscrição VMware Live Recovery Add-on deve permitir, no mínimo, a utilização das funcionalidades a seguir:').
clause_of(et405_2024_norm_30_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_30_1,et_ocs_405_2024,paragraphs([30])).
et_provenance_page(et405_2024_norm_30_1,et_ocs_405_2024,pages([28])).
document_unit_parent(et405_2024_norm_30_1,et405_2024_item_30).
et_clause_scope(et405_2024_norm_30_1,general).
et_legal_relation(et405_2024_norm_30_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_live_recovery_addon_subscription,none,general).
et_action_target(et405_2024_norm_30_1,provide_live_recovery_addon_subscription,live_recovery_subscription).
instance_of(lm_et405_2024_norm_30_1,duty_to_act).
instance_of(lm_et405_2024_norm_30_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_30_1,et405_2024_norm_30_1).
legal_moment_bearer(lm_et405_2024_norm_30_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_30_1,provide_live_recovery_addon_subscription).
legal_moment_condition(lm_et405_2024_norm_30_1,none).
legal_moment_part_of_agreement(lm_et405_2024_norm_30_1,contrato_ocs_405_2024).
legal_relation_instance(et405_2024_norm_30_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_live_recovery_addon_subscription).
et_source_item(et_ocs_405_2024,31,'2.2.1').
et_source_paragraph(et_ocs_405_2024,31,'2.2.1. Permitir a criação de ilimitados planos de recuperação de máquinas virtuais;').
et_source_location(et_ocs_405_2024,31,pages([28])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_31,'Anexo I – item 2.2.1','2.2.1. Permitir a criação de ilimitados planos de recuperação de máquinas virtuais;').
clause_of(et405_2024_item_31,contrato_ocs_405_2024).
et_provenance(et405_2024_item_31,et_ocs_405_2024,paragraphs([31])).
et_provenance_page(et405_2024_item_31,et_ocs_405_2024,pages([28])).
et_specification(et_ocs_405_2024,31,live_recovery_addon,documented_item,'2.2.1. Permitir a criação de ilimitados planos de recuperação de máquinas virtuais;').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_31_1,'Anexo I – item 2.2.1','2.2.1. Permitir a criação de ilimitados planos de recuperação de máquinas virtuais;').
clause_of(et405_2024_norm_31_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_31_1,et_ocs_405_2024,paragraphs([31])).
et_provenance_page(et405_2024_norm_31_1,et_ocs_405_2024,pages([28])).
document_unit_parent(et405_2024_norm_31_1,et405_2024_item_31).
et_clause_scope(et405_2024_norm_31_1,general).
et_legal_relation(et405_2024_norm_31_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_software_with_unlimited_vm_recovery_plans,none,general).
et_action_target(et405_2024_norm_31_1,provide_software_with_unlimited_vm_recovery_plans,live_recovery_addon).
instance_of(lm_et405_2024_norm_31_1,duty_to_act).
instance_of(lm_et405_2024_norm_31_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_31_1,et405_2024_norm_31_1).
legal_moment_bearer(lm_et405_2024_norm_31_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_31_1,provide_software_with_unlimited_vm_recovery_plans).
legal_moment_condition(lm_et405_2024_norm_31_1,none).
legal_moment_part_of_agreement(lm_et405_2024_norm_31_1,contrato_ocs_405_2024).
legal_relation_instance(et405_2024_norm_31_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_software_with_unlimited_vm_recovery_plans).
et_source_item(et_ocs_405_2024,32,'2.2.2').
et_source_paragraph(et_ocs_405_2024,32,'2.2.2. Permitir a execução dos planos de recuperação em modo de teste, sem interromper o funcionamento das máquinas virtuais no site original;').
et_source_location(et_ocs_405_2024,32,pages([28])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_32,'Anexo I – item 2.2.2','2.2.2. Permitir a execução dos planos de recuperação em modo de teste, sem interromper o funcionamento das máquinas virtuais no site original;').
clause_of(et405_2024_item_32,contrato_ocs_405_2024).
et_provenance(et405_2024_item_32,et_ocs_405_2024,paragraphs([32])).
et_provenance_page(et405_2024_item_32,et_ocs_405_2024,pages([28])).
et_specification(et_ocs_405_2024,32,live_recovery_addon,documented_item,'2.2.2. Permitir a execução dos planos de recuperação em modo de teste, sem interromper o funcionamento das máquinas virtuais no site original;').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_32_1,'Anexo I – item 2.2.2','2.2.2. Permitir a execução dos planos de recuperação em modo de teste, sem interromper o funcionamento das máquinas virtuais no site original;').
clause_of(et405_2024_norm_32_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_32_1,et_ocs_405_2024,paragraphs([32])).
et_provenance_page(et405_2024_norm_32_1,et_ocs_405_2024,pages([28])).
document_unit_parent(et405_2024_norm_32_1,et405_2024_item_32).
et_clause_scope(et405_2024_norm_32_1,general).
et_legal_relation(et405_2024_norm_32_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_software_with_nondisruptive_recovery_plan_tests,none,general).
et_action_target(et405_2024_norm_32_1,provide_software_with_nondisruptive_recovery_plan_tests,live_recovery_addon).
instance_of(lm_et405_2024_norm_32_1,duty_to_act).
instance_of(lm_et405_2024_norm_32_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_32_1,et405_2024_norm_32_1).
legal_moment_bearer(lm_et405_2024_norm_32_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_32_1,provide_software_with_nondisruptive_recovery_plan_tests).
legal_moment_condition(lm_et405_2024_norm_32_1,none).
legal_moment_part_of_agreement(lm_et405_2024_norm_32_1,contrato_ocs_405_2024).
legal_relation_instance(et405_2024_norm_32_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_software_with_nondisruptive_recovery_plan_tests).
et_source_item(et_ocs_405_2024,33,'2.2.3').
et_source_paragraph(et_ocs_405_2024,33,'2.2.3. Suportar a replicação de máquinas virtuais através de rede Ethernet e replicação do subsistema de dados (Storage); e').
et_source_location(et_ocs_405_2024,33,pages([28])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_33,'Anexo I – item 2.2.3','2.2.3. Suportar a replicação de máquinas virtuais através de rede Ethernet e replicação do subsistema de dados (Storage); e').
clause_of(et405_2024_item_33,contrato_ocs_405_2024).
et_provenance(et405_2024_item_33,et_ocs_405_2024,paragraphs([33])).
et_provenance_page(et405_2024_item_33,et_ocs_405_2024,pages([28])).
et_specification(et_ocs_405_2024,33,live_recovery_addon,documented_item,'2.2.3. Suportar a replicação de máquinas virtuais através de rede Ethernet e replicação do subsistema de dados (Storage); e').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_33_1,'Anexo I – item 2.2.3','2.2.3. Suportar a replicação de máquinas virtuais através de rede Ethernet e replicação do subsistema de dados (Storage); e').
clause_of(et405_2024_norm_33_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_33_1,et_ocs_405_2024,paragraphs([33])).
et_provenance_page(et405_2024_norm_33_1,et_ocs_405_2024,pages([28])).
document_unit_parent(et405_2024_norm_33_1,et405_2024_item_33).
et_clause_scope(et405_2024_norm_33_1,general).
et_legal_relation(et405_2024_norm_33_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_software_with_ethernet_and_storage_vm_replication,none,general).
et_action_target(et405_2024_norm_33_1,provide_software_with_ethernet_and_storage_vm_replication,live_recovery_addon).
instance_of(lm_et405_2024_norm_33_1,duty_to_act).
instance_of(lm_et405_2024_norm_33_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_33_1,et405_2024_norm_33_1).
legal_moment_bearer(lm_et405_2024_norm_33_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_33_1,provide_software_with_ethernet_and_storage_vm_replication).
legal_moment_condition(lm_et405_2024_norm_33_1,none).
legal_moment_part_of_agreement(lm_et405_2024_norm_33_1,contrato_ocs_405_2024).
legal_relation_instance(et405_2024_norm_33_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_software_with_ethernet_and_storage_vm_replication).
et_source_item(et_ocs_405_2024,34,'2.2.4').
et_source_paragraph(et_ocs_405_2024,34,'2.2.4. A limitação do número de máquinas virtuais protegidas deve ser apenas por conta do número de subscrições adquiridas.').
et_source_location(et_ocs_405_2024,34,pages([28])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_34,'Anexo I – item 2.2.4','2.2.4. A limitação do número de máquinas virtuais protegidas deve ser apenas por conta do número de subscrições adquiridas.').
clause_of(et405_2024_item_34,contrato_ocs_405_2024).
et_provenance(et405_2024_item_34,et_ocs_405_2024,paragraphs([34])).
et_provenance_page(et405_2024_item_34,et_ocs_405_2024,pages([28])).
et_specification(et_ocs_405_2024,34,live_recovery_addon,documented_item,'2.2.4. A limitação do número de máquinas virtuais protegidas deve ser apenas por conta do número de subscrições adquiridas.').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_34_1,'Anexo I – item 2.2.4','2.2.4. A limitação do número de máquinas virtuais protegidas deve ser apenas por conta do número de subscrições adquiridas.').
clause_of(et405_2024_norm_34_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_34_1,et_ocs_405_2024,paragraphs([34])).
et_provenance_page(et405_2024_norm_34_1,et_ocs_405_2024,pages([28])).
document_unit_parent(et405_2024_norm_34_1,et405_2024_item_34).
et_clause_scope(et405_2024_norm_34_1,general).
et_legal_relation(et405_2024_norm_34_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,limit_protected_vm_count_only_by_subscriptions,none,general).
et_action_target(et405_2024_norm_34_1,limit_protected_vm_count_only_by_subscriptions,live_recovery_addon).
instance_of(lm_et405_2024_norm_34_1,duty_to_act).
instance_of(lm_et405_2024_norm_34_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_34_1,et405_2024_norm_34_1).
legal_moment_bearer(lm_et405_2024_norm_34_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_34_1,limit_protected_vm_count_only_by_subscriptions).
legal_moment_condition(lm_et405_2024_norm_34_1,none).
legal_moment_part_of_agreement(lm_et405_2024_norm_34_1,contrato_ocs_405_2024).
legal_relation_instance(et405_2024_norm_34_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,limit_protected_vm_count_only_by_subscriptions).
et_source_item(et_ocs_405_2024,35,'2.3').
et_source_paragraph(et_ocs_405_2024,35,'2.3. As subscrições devem ser elegíveis para o uso em Nuvem.').
et_source_location(et_ocs_405_2024,35,pages([28])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_35,'Anexo I – item 2.3','2.3. As subscrições devem ser elegíveis para o uso em Nuvem.').
clause_of(et405_2024_item_35,contrato_ocs_405_2024).
et_provenance(et405_2024_item_35,et_ocs_405_2024,paragraphs([35])).
et_provenance_page(et405_2024_item_35,et_ocs_405_2024,pages([28])).
et_specification(et_ocs_405_2024,35,vmware_virtualization_subscriptions,documented_item,'2.3. As subscrições devem ser elegíveis para o uso em Nuvem.').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_35_1,'Anexo I – item 2.3','2.3. As subscrições devem ser elegíveis para o uso em Nuvem.').
clause_of(et405_2024_norm_35_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_35_1,et_ocs_405_2024,paragraphs([35])).
et_provenance_page(et405_2024_norm_35_1,et_ocs_405_2024,pages([28])).
document_unit_parent(et405_2024_norm_35_1,et405_2024_item_35).
et_clause_scope(et405_2024_norm_35_1,general).
et_legal_relation(et405_2024_norm_35_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,ensure_cloud_eligibility_of_subscriptions,none,general).
et_action_target(et405_2024_norm_35_1,ensure_cloud_eligibility_of_subscriptions,vmware_virtualization_subscriptions).
instance_of(lm_et405_2024_norm_35_1,duty_to_act).
instance_of(lm_et405_2024_norm_35_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_35_1,et405_2024_norm_35_1).
legal_moment_bearer(lm_et405_2024_norm_35_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_35_1,ensure_cloud_eligibility_of_subscriptions).
legal_moment_condition(lm_et405_2024_norm_35_1,none).
legal_moment_part_of_agreement(lm_et405_2024_norm_35_1,contrato_ocs_405_2024).
legal_relation_instance(et405_2024_norm_35_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,ensure_cloud_eligibility_of_subscriptions).
et_source_item(et_ocs_405_2024,36,'2.4').
et_source_paragraph(et_ocs_405_2024,36,'2.4. As subscrições adquiridas devem permitir a utilização de todas as funcionalidades da solução durante toda a validade do contrato.').
et_source_location(et_ocs_405_2024,36,pages([28])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_36,'Anexo I – item 2.4','2.4. As subscrições adquiridas devem permitir a utilização de todas as funcionalidades da solução durante toda a validade do contrato.').
clause_of(et405_2024_item_36,contrato_ocs_405_2024).
et_provenance(et405_2024_item_36,et_ocs_405_2024,paragraphs([36])).
et_provenance_page(et405_2024_item_36,et_ocs_405_2024,pages([28])).
et_specification(et_ocs_405_2024,36,vmware_virtualization_subscriptions,documented_item,'2.4. As subscrições adquiridas devem permitir a utilização de todas as funcionalidades da solução durante toda a validade do contrato.').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_36_1,'Anexo I – item 2.4','2.4. As subscrições adquiridas devem permitir a utilização de todas as funcionalidades da solução durante toda a validade do contrato.').
clause_of(et405_2024_norm_36_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_36_1,et_ocs_405_2024,paragraphs([36])).
et_provenance_page(et405_2024_norm_36_1,et_ocs_405_2024,pages([28])).
document_unit_parent(et405_2024_norm_36_1,et405_2024_item_36).
et_clause_scope(et405_2024_norm_36_1,general).
et_legal_relation(et405_2024_norm_36_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,ensure_all_subscribed_functionalities_available,throughout_contract_term,general).
et_action_target(et405_2024_norm_36_1,ensure_all_subscribed_functionalities_available,vmware_virtualization_subscriptions).
instance_of(lm_et405_2024_norm_36_1,duty_to_act).
instance_of(lm_et405_2024_norm_36_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_36_1,et405_2024_norm_36_1).
legal_moment_bearer(lm_et405_2024_norm_36_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_36_1,ensure_all_subscribed_functionalities_available).
legal_moment_condition(lm_et405_2024_norm_36_1,throughout_contract_term).
legal_moment_part_of_agreement(lm_et405_2024_norm_36_1,contrato_ocs_405_2024).
et_source_item(et_ocs_405_2024,37,'2.5').
et_source_paragraph(et_ocs_405_2024,37,'2.5. Caso as condições de subscrição do produto sejam alteradas, as funcionalidades e os quantitativos definidos na tabela do subitem 1.1 não deverão ser prejudicados, devendo a CONTRATADA comunicar ao BNDES e proceder com a atualização das subscrições, preservando os direitos decorrentes da relação contratual firmada;').
et_source_location(et_ocs_405_2024,37,pages([28])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_37,'Anexo I – item 2.5','2.5. Caso as condições de subscrição do produto sejam alteradas, as funcionalidades e os quantitativos definidos na tabela do subitem 1.1 não deverão ser prejudicados, devendo a CONTRATADA comunicar ao BNDES e proceder com a atualização das subscrições, preservando os direitos decorrentes da relação contratual firmada;').
clause_of(et405_2024_item_37,contrato_ocs_405_2024).
et_provenance(et405_2024_item_37,et_ocs_405_2024,paragraphs([37])).
et_provenance_page(et405_2024_item_37,et_ocs_405_2024,pages([28])).
et_specification(et_ocs_405_2024,37,vmware_virtualization_subscriptions,documented_item,'2.5. Caso as condições de subscrição do produto sejam alteradas, as funcionalidades e os quantitativos definidos na tabela do subitem 1.1 não deverão ser prejudicados, devendo a CONTRATADA comunicar ao BNDES e proceder com a atualização das subscrições, preservando os direitos decorrentes da relação contratual firmada;').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_37_1,'Anexo I – item 2.5','2.5. Caso as condições de subscrição do produto sejam alteradas, as funcionalidades e os quantitativos definidos na tabela do subitem 1.1 não deverão ser prejudicados, devendo a CONTRATADA comunicar ao BNDES e proceder com a atualização das subscrições, preservando os direitos decorrentes da relação contratual firmada;').
clause_of(et405_2024_norm_37_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_37_1,et_ocs_405_2024,paragraphs([37])).
et_provenance_page(et405_2024_norm_37_1,et_ocs_405_2024,pages([28])).
document_unit_parent(et405_2024_norm_37_1,et405_2024_item_37).
et_clause_scope(et405_2024_norm_37_1,general).
et_legal_relation(et405_2024_norm_37_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,communicate_changes_and_update_subscriptions,if_subscription_conditions_change,general).
et_action_target(et405_2024_norm_37_1,communicate_changes_and_update_subscriptions,vmware_virtualization_subscriptions).
instance_of(lm_et405_2024_norm_37_1,duty_to_act).
instance_of(lm_et405_2024_norm_37_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_37_1,et405_2024_norm_37_1).
legal_moment_bearer(lm_et405_2024_norm_37_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_37_1,communicate_changes_and_update_subscriptions).
legal_moment_condition(lm_et405_2024_norm_37_1,if_subscription_conditions_change).
legal_moment_part_of_agreement(lm_et405_2024_norm_37_1,contrato_ocs_405_2024).
et_source_item(et_ocs_405_2024,38,'2.6').
et_source_paragraph(et_ocs_405_2024,38,'2.6. Serviço de Suporte Técnico e Atualização').
et_source_location(et_ocs_405_2024,38,pages([28])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_38,'Anexo I – item 2.6','2.6. Serviço de Suporte Técnico e Atualização').
clause_of(et405_2024_item_38,contrato_ocs_405_2024).
et_provenance(et405_2024_item_38,et_ocs_405_2024,paragraphs([38])).
et_provenance_page(et405_2024_item_38,et_ocs_405_2024,pages([28])).
et_specification(et_ocs_405_2024,38,contracted_object,documented_item,'2.6. Serviço de Suporte Técnico e Atualização').
et_source_item(et_ocs_405_2024,39,'2.6.1').
et_source_paragraph(et_ocs_405_2024,39,'2.6.1. A subscrição da plataforma de virtualização VMware deve incluir serviço de suporte técnico oficial do fabricante Broadcom e o serviço de atualização da plataforma de virtualização, bem como acesso às bases de conhecimento do produto.').
et_source_location(et_ocs_405_2024,39,pages([28])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_39,'Anexo I – item 2.6.1','2.6.1. A subscrição da plataforma de virtualização VMware deve incluir serviço de suporte técnico oficial do fabricante Broadcom e o serviço de atualização da plataforma de virtualização, bem como acesso às bases de conhecimento do produto.').
clause_of(et405_2024_item_39,contrato_ocs_405_2024).
et_provenance(et405_2024_item_39,et_ocs_405_2024,paragraphs([39])).
et_provenance_page(et405_2024_item_39,et_ocs_405_2024,pages([28])).
et_specification(et_ocs_405_2024,39,vmware_virtualization_subscriptions,documented_item,'2.6.1. A subscrição da plataforma de virtualização VMware deve incluir serviço de suporte técnico oficial do fabricante Broadcom e o serviço de atualização da plataforma de virtualização, bem como acesso às bases de conhecimento do produto.').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_39_1,'Anexo I – item 2.6.1','2.6.1. A subscrição da plataforma de virtualização VMware deve incluir serviço de suporte técnico oficial do fabricante Broadcom e o serviço de atualização da plataforma de virtualização, bem como acesso às bases de conhecimento do produto.').
clause_of(et405_2024_norm_39_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_39_1,et_ocs_405_2024,paragraphs([39])).
et_provenance_page(et405_2024_norm_39_1,et_ocs_405_2024,pages([28])).
document_unit_parent(et405_2024_norm_39_1,et405_2024_item_39).
et_clause_scope(et405_2024_norm_39_1,general).
et_legal_relation(et405_2024_norm_39_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,include_manufacturer_technical_support_and_updates,none,general).
et_action_target(et405_2024_norm_39_1,include_manufacturer_technical_support_and_updates,vmware_virtualization_subscriptions).
instance_of(lm_et405_2024_norm_39_1,duty_to_act).
instance_of(lm_et405_2024_norm_39_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_39_1,et405_2024_norm_39_1).
legal_moment_bearer(lm_et405_2024_norm_39_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_39_1,include_manufacturer_technical_support_and_updates).
legal_moment_condition(lm_et405_2024_norm_39_1,none).
legal_moment_part_of_agreement(lm_et405_2024_norm_39_1,contrato_ocs_405_2024).
legal_relation_instance(et405_2024_norm_39_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,include_manufacturer_technical_support_and_updates).
et_source_item(et_ocs_405_2024,40,'2.6.2').
et_source_paragraph(et_ocs_405_2024,40,'2.6.2. A CONTRATADA deve disponibilizar ao BNDES acesso ao site oficial do fabricante Broadcom para download das versões dos softwares inclusos nas subscrições, pacotes, atualizações e documentação, bem como o registro de atendimentos, gerenciamento das subscrições contratadas e acesso a base de conhecimento.').
et_source_location(et_ocs_405_2024,40,pages([28])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_40,'Anexo I – item 2.6.2','2.6.2. A CONTRATADA deve disponibilizar ao BNDES acesso ao site oficial do fabricante Broadcom para download das versões dos softwares inclusos nas subscrições, pacotes, atualizações e documentação, bem como o registro de atendimentos, gerenciamento das subscrições contratadas e acesso a base de conhecimento.').
clause_of(et405_2024_item_40,contrato_ocs_405_2024).
et_provenance(et405_2024_item_40,et_ocs_405_2024,paragraphs([40])).
et_provenance_page(et405_2024_item_40,et_ocs_405_2024,pages([28])).
et_specification(et_ocs_405_2024,40,manufacturer_support_portal,documented_item,'2.6.2. A CONTRATADA deve disponibilizar ao BNDES acesso ao site oficial do fabricante Broadcom para download das versões dos softwares inclusos nas subscrições, pacotes, atualizações e documentação, bem como o registro de atendimentos, gerenciamento das subscrições contratadas e acesso a base de conhecimento.').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_40_1,'Anexo I – item 2.6.2','2.6.2. A CONTRATADA deve disponibilizar ao BNDES acesso ao site oficial do fabricante Broadcom para download das versões dos softwares inclusos nas subscrições, pacotes, atualizações e documentação, bem como o registro de atendimentos, gerenciamento das subscrições contratadas e acesso a base de conhecimento.').
clause_of(et405_2024_norm_40_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_40_1,et_ocs_405_2024,paragraphs([40])).
et_provenance_page(et405_2024_norm_40_1,et_ocs_405_2024,pages([28])).
document_unit_parent(et405_2024_norm_40_1,et405_2024_item_40).
et_clause_scope(et405_2024_norm_40_1,general).
et_legal_relation(et405_2024_norm_40_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_customer_access_to_manufacturer_download_support_portal,none,general).
et_action_target(et405_2024_norm_40_1,provide_customer_access_to_manufacturer_download_support_portal,manufacturer_support_portal).
instance_of(lm_et405_2024_norm_40_1,duty_to_act).
instance_of(lm_et405_2024_norm_40_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_40_1,et405_2024_norm_40_1).
legal_moment_bearer(lm_et405_2024_norm_40_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_40_1,provide_customer_access_to_manufacturer_download_support_portal).
legal_moment_condition(lm_et405_2024_norm_40_1,none).
legal_moment_part_of_agreement(lm_et405_2024_norm_40_1,contrato_ocs_405_2024).
legal_relation_instance(et405_2024_norm_40_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_customer_access_to_manufacturer_download_support_portal).
et_source_item(et_ocs_405_2024,41,'2.6.3').
et_source_paragraph(et_ocs_405_2024,41,'2.6.3. O serviço de suporte técnico para abertura e acompanhamento dos chamados técnicos deve ser prestado em regime de 24 horas por 7 dias (24x7), inclusive em feriados e finais de semana.').
et_source_location(et_ocs_405_2024,41,pages([28])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_41,'Anexo I – item 2.6.3','2.6.3. O serviço de suporte técnico para abertura e acompanhamento dos chamados técnicos deve ser prestado em regime de 24 horas por 7 dias (24x7), inclusive em feriados e finais de semana.').
clause_of(et405_2024_item_41,contrato_ocs_405_2024).
et_provenance(et405_2024_item_41,et_ocs_405_2024,paragraphs([41])).
et_provenance_page(et405_2024_item_41,et_ocs_405_2024,pages([28])).
et_specification(et_ocs_405_2024,41,technical_support_channels,documented_item,'2.6.3. O serviço de suporte técnico para abertura e acompanhamento dos chamados técnicos deve ser prestado em regime de 24 horas por 7 dias (24x7), inclusive em feriados e finais de semana.').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_41_1,'Anexo I – item 2.6.3','2.6.3. O serviço de suporte técnico para abertura e acompanhamento dos chamados técnicos deve ser prestado em regime de 24 horas por 7 dias (24x7), inclusive em feriados e finais de semana.').
clause_of(et405_2024_norm_41_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_41_1,et_ocs_405_2024,paragraphs([41])).
et_provenance_page(et405_2024_norm_41_1,et_ocs_405_2024,pages([28])).
document_unit_parent(et405_2024_norm_41_1,et405_2024_item_41).
et_clause_scope(et405_2024_norm_41_1,general).
et_legal_relation(et405_2024_norm_41_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_technical_support_opening_and_tracking_24x7,none,general).
et_action_target(et405_2024_norm_41_1,provide_technical_support_opening_and_tracking_24x7,technical_support_channels).
instance_of(lm_et405_2024_norm_41_1,duty_to_act).
instance_of(lm_et405_2024_norm_41_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_41_1,et405_2024_norm_41_1).
legal_moment_bearer(lm_et405_2024_norm_41_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_41_1,provide_technical_support_opening_and_tracking_24x7).
legal_moment_condition(lm_et405_2024_norm_41_1,none).
legal_moment_part_of_agreement(lm_et405_2024_norm_41_1,contrato_ocs_405_2024).
legal_relation_instance(et405_2024_norm_41_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_technical_support_opening_and_tracking_24x7).
et_source_item(et_ocs_405_2024,42,'2.6.4').
et_source_paragraph(et_ocs_405_2024,42,'2.6.4. O serviço de suporte técnico compreende, no mínimo, o suporte técnico do fabricante, prestado de modo remoto por telefone através de um número de tarifação reversa (tipo 0800) disponibilizado pela CONTRATADA e através da Internet para tratar incidentes e investigações de problemas relacionados aos respectivos softwares.').
et_source_location(et_ocs_405_2024,42,pages([28])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_42,'Anexo I – item 2.6.4','2.6.4. O serviço de suporte técnico compreende, no mínimo, o suporte técnico do fabricante, prestado de modo remoto por telefone através de um número de tarifação reversa (tipo 0800) disponibilizado pela CONTRATADA e através da Internet para tratar incidentes e investigações de problemas relacionados aos respectivos softwares.').
clause_of(et405_2024_item_42,contrato_ocs_405_2024).
et_provenance(et405_2024_item_42,et_ocs_405_2024,paragraphs([42])).
et_provenance_page(et405_2024_item_42,et_ocs_405_2024,pages([28])).
et_specification(et_ocs_405_2024,42,customer_vmware_virtualization_platform,documented_item,'2.6.4. O serviço de suporte técnico compreende, no mínimo, o suporte técnico do fabricante, prestado de modo remoto por telefone através de um número de tarifação reversa (tipo 0800) disponibilizado pela CONTRATADA e através da Internet para tratar incidentes e investigações de problemas relacionados aos respectivos softwares.').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_42_1,'Anexo I – item 2.6.4','2.6.4. O serviço de suporte técnico compreende, no mínimo, o suporte técnico do fabricante, prestado de modo remoto por telefone através de um número de tarifação reversa (tipo 0800) disponibilizado pela CONTRATADA e através da Internet para tratar incidentes e investigações de problemas relacionados aos respectivos softwares.').
clause_of(et405_2024_norm_42_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_42_1,et_ocs_405_2024,paragraphs([42])).
et_provenance_page(et405_2024_norm_42_1,et_ocs_405_2024,pages([28])).
document_unit_parent(et405_2024_norm_42_1,et405_2024_item_42).
et_clause_scope(et405_2024_norm_42_1,general).
et_legal_relation(et405_2024_norm_42_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_manufacturer_remote_phone_and_internet_support,none,general).
et_action_target(et405_2024_norm_42_1,provide_manufacturer_remote_phone_and_internet_support,customer_vmware_virtualization_platform).
instance_of(lm_et405_2024_norm_42_1,duty_to_act).
instance_of(lm_et405_2024_norm_42_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_42_1,et405_2024_norm_42_1).
legal_moment_bearer(lm_et405_2024_norm_42_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_42_1,provide_manufacturer_remote_phone_and_internet_support).
legal_moment_condition(lm_et405_2024_norm_42_1,none).
legal_moment_part_of_agreement(lm_et405_2024_norm_42_1,contrato_ocs_405_2024).
legal_relation_instance(et405_2024_norm_42_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_manufacturer_remote_phone_and_internet_support).
et_source_item(et_ocs_405_2024,43,'2.6.5').
et_source_paragraph(et_ocs_405_2024,43,'2.6.5. O serviço de suporte envolverá, ainda, a prestação das seguintes atividades necessárias para garantir a operação contínua do software:').
et_source_location(et_ocs_405_2024,43,pages([28])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_43,'Anexo I – item 2.6.5','2.6.5. O serviço de suporte envolverá, ainda, a prestação das seguintes atividades necessárias para garantir a operação contínua do software:').
clause_of(et405_2024_item_43,contrato_ocs_405_2024).
et_provenance(et405_2024_item_43,et_ocs_405_2024,paragraphs([43])).
et_provenance_page(et405_2024_item_43,et_ocs_405_2024,pages([28])).
et_specification(et_ocs_405_2024,43,contracted_technical_support,documented_item,'2.6.5. O serviço de suporte envolverá, ainda, a prestação das seguintes atividades necessárias para garantir a operação contínua do software:').
et_specification(et_ocs_405_2024,43,customer_vmware_virtualization_platform,documented_item,'2.6.5. O serviço de suporte envolverá, ainda, a prestação das seguintes atividades necessárias para garantir a operação contínua do software:').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_43_1,'Anexo I – item 2.6.5','2.6.5. O serviço de suporte envolverá, ainda, a prestação das seguintes atividades necessárias para garantir a operação contínua do software:').
clause_of(et405_2024_norm_43_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_43_1,et_ocs_405_2024,paragraphs([43])).
et_provenance_page(et405_2024_norm_43_1,et_ocs_405_2024,pages([28])).
document_unit_parent(et405_2024_norm_43_1,et405_2024_item_43).
et_clause_scope(et405_2024_norm_43_1,general).
et_legal_relation(et405_2024_norm_43_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_technical_support_for_continuous_software_operation,none,general).
et_action_target(et405_2024_norm_43_1,provide_technical_support_for_continuous_software_operation,customer_vmware_virtualization_platform).
instance_of(lm_et405_2024_norm_43_1,duty_to_act).
instance_of(lm_et405_2024_norm_43_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_43_1,et405_2024_norm_43_1).
legal_moment_bearer(lm_et405_2024_norm_43_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_43_1,provide_technical_support_for_continuous_software_operation).
legal_moment_condition(lm_et405_2024_norm_43_1,none).
legal_moment_part_of_agreement(lm_et405_2024_norm_43_1,contrato_ocs_405_2024).
legal_relation_instance(et405_2024_norm_43_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_technical_support_for_continuous_software_operation).
contract_clause(contrato_ocs_405_2024,et405_2024_norm_43_2,'Anexo I – item 2.6.5','2.6.5. O serviço de suporte envolverá, ainda, a prestação das seguintes atividades necessárias para garantir a operação contínua do software:').
clause_of(et405_2024_norm_43_2,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_43_2,et_ocs_405_2024,paragraphs([43])).
et_provenance_page(et405_2024_norm_43_2,et_ocs_405_2024,pages([28])).
document_unit_parent(et405_2024_norm_43_2,et405_2024_item_43).
et_clause_scope(et405_2024_norm_43_2,general).
et_legal_relation(et405_2024_norm_43_2,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_technical_support,none,general).
et_action_target(et405_2024_norm_43_2,provide_technical_support,contracted_technical_support).
instance_of(lm_et405_2024_norm_43_2,duty_to_act).
instance_of(lm_et405_2024_norm_43_2,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_43_2,et405_2024_norm_43_2).
legal_moment_bearer(lm_et405_2024_norm_43_2,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_43_2,provide_technical_support).
legal_moment_condition(lm_et405_2024_norm_43_2,none).
legal_moment_part_of_agreement(lm_et405_2024_norm_43_2,contrato_ocs_405_2024).
legal_relation_instance(et405_2024_norm_43_2,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_technical_support).
et_source_item(et_ocs_405_2024,44,'2.6.5.1').
et_source_paragraph(et_ocs_405_2024,44,'2.6.5.1. Resolução de incidentes e problemas;').
et_source_location(et_ocs_405_2024,44,pages([28])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_44,'Anexo I – item 2.6.5.1','2.6.5.1. Resolução de incidentes e problemas;').
clause_of(et405_2024_item_44,contrato_ocs_405_2024).
et_provenance(et405_2024_item_44,et_ocs_405_2024,paragraphs([44])).
et_provenance_page(et405_2024_item_44,et_ocs_405_2024,pages([28])).
et_specification(et_ocs_405_2024,44,customer_vmware_virtualization_platform,documented_item,'2.6.5.1. Resolução de incidentes e problemas;').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_44_1,'Anexo I – item 2.6.5.1','2.6.5.1. Resolução de incidentes e problemas;').
clause_of(et405_2024_norm_44_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_44_1,et_ocs_405_2024,paragraphs([44])).
et_provenance_page(et405_2024_norm_44_1,et_ocs_405_2024,pages([28])).
document_unit_parent(et405_2024_norm_44_1,et405_2024_item_44).
et_clause_scope(et405_2024_norm_44_1,general).
et_legal_relation(et405_2024_norm_44_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,resolve_incidents_and_problems,if_incident_or_problem,general).
et_action_target(et405_2024_norm_44_1,resolve_incidents_and_problems,customer_vmware_virtualization_platform).
instance_of(lm_et405_2024_norm_44_1,duty_to_act).
instance_of(lm_et405_2024_norm_44_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_44_1,et405_2024_norm_44_1).
legal_moment_bearer(lm_et405_2024_norm_44_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_44_1,resolve_incidents_and_problems).
legal_moment_condition(lm_et405_2024_norm_44_1,if_incident_or_problem).
legal_moment_part_of_agreement(lm_et405_2024_norm_44_1,contrato_ocs_405_2024).
et_source_item(et_ocs_405_2024,45,'2.6.5.2').
et_source_paragraph(et_ocs_405_2024,45,'2.6.5.2. Resolução de problemas de desempenho;').
et_source_location(et_ocs_405_2024,45,pages([29])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_45,'Anexo I – item 2.6.5.2','2.6.5.2. Resolução de problemas de desempenho;').
clause_of(et405_2024_item_45,contrato_ocs_405_2024).
et_provenance(et405_2024_item_45,et_ocs_405_2024,paragraphs([45])).
et_provenance_page(et405_2024_item_45,et_ocs_405_2024,pages([29])).
et_specification(et_ocs_405_2024,45,customer_vmware_virtualization_platform,documented_item,'2.6.5.2. Resolução de problemas de desempenho;').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_45_1,'Anexo I – item 2.6.5.2','2.6.5.2. Resolução de problemas de desempenho;').
clause_of(et405_2024_norm_45_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_45_1,et_ocs_405_2024,paragraphs([45])).
et_provenance_page(et405_2024_norm_45_1,et_ocs_405_2024,pages([29])).
document_unit_parent(et405_2024_norm_45_1,et405_2024_item_45).
et_clause_scope(et405_2024_norm_45_1,general).
et_legal_relation(et405_2024_norm_45_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,resolve_performance_problems,if_performance_problem,general).
et_action_target(et405_2024_norm_45_1,resolve_performance_problems,customer_vmware_virtualization_platform).
instance_of(lm_et405_2024_norm_45_1,duty_to_act).
instance_of(lm_et405_2024_norm_45_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_45_1,et405_2024_norm_45_1).
legal_moment_bearer(lm_et405_2024_norm_45_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_45_1,resolve_performance_problems).
legal_moment_condition(lm_et405_2024_norm_45_1,if_performance_problem).
legal_moment_part_of_agreement(lm_et405_2024_norm_45_1,contrato_ocs_405_2024).
et_source_item(et_ocs_405_2024,46,'2.6.5.3').
et_source_paragraph(et_ocs_405_2024,46,'2.6.5.3. Resolução de problemas que limitem ou impeçam o desenvolvimento e/ou execução das aplicações do BNDES que façam uso efetivo das funcionalidades da plataforma de virtualização.').
et_source_location(et_ocs_405_2024,46,pages([29])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_46,'Anexo I – item 2.6.5.3','2.6.5.3. Resolução de problemas que limitem ou impeçam o desenvolvimento e/ou execução das aplicações do BNDES que façam uso efetivo das funcionalidades da plataforma de virtualização.').
clause_of(et405_2024_item_46,contrato_ocs_405_2024).
et_provenance(et405_2024_item_46,et_ocs_405_2024,paragraphs([46])).
et_provenance_page(et405_2024_item_46,et_ocs_405_2024,pages([29])).
et_specification(et_ocs_405_2024,46,customer_vmware_virtualization_platform,documented_item,'2.6.5.3. Resolução de problemas que limitem ou impeçam o desenvolvimento e/ou execução das aplicações do BNDES que façam uso efetivo das funcionalidades da plataforma de virtualização.').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_46_1,'Anexo I – item 2.6.5.3','2.6.5.3. Resolução de problemas que limitem ou impeçam o desenvolvimento e/ou execução das aplicações do BNDES que façam uso efetivo das funcionalidades da plataforma de virtualização.').
clause_of(et405_2024_norm_46_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_46_1,et_ocs_405_2024,paragraphs([46])).
et_provenance_page(et405_2024_norm_46_1,et_ocs_405_2024,pages([29])).
document_unit_parent(et405_2024_norm_46_1,et405_2024_item_46).
et_clause_scope(et405_2024_norm_46_1,general).
et_legal_relation(et405_2024_norm_46_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,resolve_problems_limiting_or_preventing_application_execution,if_application_development_or_execution_affected,general).
et_action_target(et405_2024_norm_46_1,resolve_problems_limiting_or_preventing_application_execution,customer_vmware_virtualization_platform).
instance_of(lm_et405_2024_norm_46_1,duty_to_act).
instance_of(lm_et405_2024_norm_46_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_46_1,et405_2024_norm_46_1).
legal_moment_bearer(lm_et405_2024_norm_46_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_46_1,resolve_problems_limiting_or_preventing_application_execution).
legal_moment_condition(lm_et405_2024_norm_46_1,if_application_development_or_execution_affected).
legal_moment_part_of_agreement(lm_et405_2024_norm_46_1,contrato_ocs_405_2024).
et_source_item(et_ocs_405_2024,47,'2.6.5.4').
et_source_paragraph(et_ocs_405_2024,47,'2.6.5.4. Esclarecimentos relativos à utilização e configuração de funcionalidades;').
et_source_location(et_ocs_405_2024,47,pages([29])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_47,'Anexo I – item 2.6.5.4','2.6.5.4. Esclarecimentos relativos à utilização e configuração de funcionalidades;').
clause_of(et405_2024_item_47,contrato_ocs_405_2024).
et_provenance(et405_2024_item_47,et_ocs_405_2024,paragraphs([47])).
et_provenance_page(et405_2024_item_47,et_ocs_405_2024,pages([29])).
et_specification(et_ocs_405_2024,47,customer_vmware_virtualization_platform,documented_item,'2.6.5.4. Esclarecimentos relativos à utilização e configuração de funcionalidades;').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_47_1,'Anexo I – item 2.6.5.4','2.6.5.4. Esclarecimentos relativos à utilização e configuração de funcionalidades;').
clause_of(et405_2024_norm_47_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_47_1,et_ocs_405_2024,paragraphs([47])).
et_provenance_page(et405_2024_norm_47_1,et_ocs_405_2024,pages([29])).
document_unit_parent(et405_2024_norm_47_1,et405_2024_item_47).
et_clause_scope(et405_2024_norm_47_1,general).
et_legal_relation(et405_2024_norm_47_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,clarify_use_and_configuration,none,general).
et_action_target(et405_2024_norm_47_1,clarify_use_and_configuration,customer_vmware_virtualization_platform).
instance_of(lm_et405_2024_norm_47_1,duty_to_act).
instance_of(lm_et405_2024_norm_47_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_47_1,et405_2024_norm_47_1).
legal_moment_bearer(lm_et405_2024_norm_47_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_47_1,clarify_use_and_configuration).
legal_moment_condition(lm_et405_2024_norm_47_1,none).
legal_moment_part_of_agreement(lm_et405_2024_norm_47_1,contrato_ocs_405_2024).
legal_relation_instance(et405_2024_norm_47_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,clarify_use_and_configuration).
et_source_item(et_ocs_405_2024,48,'2.6.5.5').
et_source_paragraph(et_ocs_405_2024,48,'2.6.5.5. Esclarecimentos relativos à subscrição do software e conformidade do ambiente do BNDES em relação às regras definidas pelo fabricante;').
et_source_location(et_ocs_405_2024,48,pages([29])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_48,'Anexo I – item 2.6.5.5','2.6.5.5. Esclarecimentos relativos à subscrição do software e conformidade do ambiente do BNDES em relação às regras definidas pelo fabricante;').
clause_of(et405_2024_item_48,contrato_ocs_405_2024).
et_provenance(et405_2024_item_48,et_ocs_405_2024,paragraphs([48])).
et_provenance_page(et405_2024_item_48,et_ocs_405_2024,pages([29])).
et_specification(et_ocs_405_2024,48,vmware_virtualization_subscriptions,documented_item,'2.6.5.5. Esclarecimentos relativos à subscrição do software e conformidade do ambiente do BNDES em relação às regras definidas pelo fabricante;').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_48_1,'Anexo I – item 2.6.5.5','2.6.5.5. Esclarecimentos relativos à subscrição do software e conformidade do ambiente do BNDES em relação às regras definidas pelo fabricante;').
clause_of(et405_2024_norm_48_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_48_1,et_ocs_405_2024,paragraphs([48])).
et_provenance_page(et405_2024_norm_48_1,et_ocs_405_2024,pages([29])).
document_unit_parent(et405_2024_norm_48_1,et405_2024_item_48).
et_clause_scope(et405_2024_norm_48_1,general).
et_legal_relation(et405_2024_norm_48_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,clarify_subscription_and_environment_compliance,none,general).
et_action_target(et405_2024_norm_48_1,clarify_subscription_and_environment_compliance,vmware_virtualization_subscriptions).
instance_of(lm_et405_2024_norm_48_1,duty_to_act).
instance_of(lm_et405_2024_norm_48_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_48_1,et405_2024_norm_48_1).
legal_moment_bearer(lm_et405_2024_norm_48_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_48_1,clarify_subscription_and_environment_compliance).
legal_moment_condition(lm_et405_2024_norm_48_1,none).
legal_moment_part_of_agreement(lm_et405_2024_norm_48_1,contrato_ocs_405_2024).
legal_relation_instance(et405_2024_norm_48_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,clarify_subscription_and_environment_compliance).
et_source_item(et_ocs_405_2024,49,'2.6.5.6').
et_source_paragraph(et_ocs_405_2024,49,'2.6.5.6. Comunicado sobre a descoberta de erros (bugs) no software, seus possíveis impactos e respectivas correções (patches);').
et_source_location(et_ocs_405_2024,49,pages([29])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_49,'Anexo I – item 2.6.5.6','2.6.5.6. Comunicado sobre a descoberta de erros (bugs) no software, seus possíveis impactos e respectivas correções (patches);').
clause_of(et405_2024_item_49,contrato_ocs_405_2024).
et_provenance(et405_2024_item_49,et_ocs_405_2024,paragraphs([49])).
et_provenance_page(et405_2024_item_49,et_ocs_405_2024,pages([29])).
et_specification(et_ocs_405_2024,49,customer_vmware_virtualization_platform,documented_item,'2.6.5.6. Comunicado sobre a descoberta de erros (bugs) no software, seus possíveis impactos e respectivas correções (patches);').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_49_1,'Anexo I – item 2.6.5.6','2.6.5.6. Comunicado sobre a descoberta de erros (bugs) no software, seus possíveis impactos e respectivas correções (patches);').
clause_of(et405_2024_norm_49_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_49_1,et_ocs_405_2024,paragraphs([49])).
et_provenance_page(et405_2024_norm_49_1,et_ocs_405_2024,pages([29])).
document_unit_parent(et405_2024_norm_49_1,et405_2024_item_49).
et_clause_scope(et405_2024_norm_49_1,general).
et_legal_relation(et405_2024_norm_49_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,communicate_software_bugs_impacts_and_patches,if_bugs_discovered,general).
et_action_target(et405_2024_norm_49_1,communicate_software_bugs_impacts_and_patches,customer_vmware_virtualization_platform).
instance_of(lm_et405_2024_norm_49_1,duty_to_act).
instance_of(lm_et405_2024_norm_49_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_49_1,et405_2024_norm_49_1).
legal_moment_bearer(lm_et405_2024_norm_49_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_49_1,communicate_software_bugs_impacts_and_patches).
legal_moment_condition(lm_et405_2024_norm_49_1,if_bugs_discovered).
legal_moment_part_of_agreement(lm_et405_2024_norm_49_1,contrato_ocs_405_2024).
et_source_item(et_ocs_405_2024,50,'2.6.6').
et_source_paragraph(et_ocs_405_2024,50,'2.6.6. O atendimento deverá ser prestado em idioma português do Brasil ou Inglês.').
et_source_location(et_ocs_405_2024,50,pages([29])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_50,'Anexo I – item 2.6.6','2.6.6. O atendimento deverá ser prestado em idioma português do Brasil ou Inglês.').
clause_of(et405_2024_item_50,contrato_ocs_405_2024).
et_provenance(et405_2024_item_50,et_ocs_405_2024,paragraphs([50])).
et_provenance_page(et405_2024_item_50,et_ocs_405_2024,pages([29])).
et_specification(et_ocs_405_2024,50,technical_support,documented_item,'2.6.6. O atendimento deverá ser prestado em idioma português do Brasil ou Inglês.').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_50_1,'Anexo I – item 2.6.6','2.6.6. O atendimento deverá ser prestado em idioma português do Brasil ou Inglês.').
clause_of(et405_2024_norm_50_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_50_1,et_ocs_405_2024,paragraphs([50])).
et_provenance_page(et405_2024_norm_50_1,et_ocs_405_2024,pages([29])).
document_unit_parent(et405_2024_norm_50_1,et405_2024_item_50).
et_clause_scope(et405_2024_norm_50_1,general).
et_legal_relation(et405_2024_norm_50_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_support_in_portuguese_or_english,none,general).
et_action_target(et405_2024_norm_50_1,provide_support_in_portuguese_or_english,technical_support).
instance_of(lm_et405_2024_norm_50_1,duty_to_act).
instance_of(lm_et405_2024_norm_50_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_50_1,et405_2024_norm_50_1).
legal_moment_bearer(lm_et405_2024_norm_50_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_50_1,provide_support_in_portuguese_or_english).
legal_moment_condition(lm_et405_2024_norm_50_1,none).
legal_moment_part_of_agreement(lm_et405_2024_norm_50_1,contrato_ocs_405_2024).
legal_relation_instance(et405_2024_norm_50_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_support_in_portuguese_or_english).
et_source_item(et_ocs_405_2024,51,'2.6.7').
et_source_paragraph(et_ocs_405_2024,51,'2.6.7. Não será permitido acesso remoto a partir de redes externas ao BNDES para a execução do serviço de suporte técnico. Entretanto, em situações excepcionais onde haja o interesse e a autorização do BNDES, poderá ser utilizado este recurso, estando este condicionado ao uso de ferramentas homologadas pelo BNDES e de controles por este estabelecidos.').
et_source_location(et_ocs_405_2024,51,pages([29])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_51,'Anexo I – item 2.6.7','2.6.7. Não será permitido acesso remoto a partir de redes externas ao BNDES para a execução do serviço de suporte técnico. Entretanto, em situações excepcionais onde haja o interesse e a autorização do BNDES, poderá ser utilizado este recurso, estando este condicionado ao uso de ferramentas homologadas pelo BNDES e de controles por este estabelecidos.').
clause_of(et405_2024_item_51,contrato_ocs_405_2024).
et_provenance(et405_2024_item_51,et_ocs_405_2024,paragraphs([51])).
et_provenance_page(et405_2024_item_51,et_ocs_405_2024,pages([29])).
et_specification(et_ocs_405_2024,51,customer_it_resources,documented_item,'2.6.7. Não será permitido acesso remoto a partir de redes externas ao BNDES para a execução do serviço de suporte técnico. Entretanto, em situações excepcionais onde haja o interesse e a autorização do BNDES, poderá ser utilizado este recurso, estando este condicionado ao uso de ferramentas homologadas pelo BNDES e de controles por este estabelecidos.').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_51_1,'Anexo I – item 2.6.7','2.6.7. Não será permitido acesso remoto a partir de redes externas ao BNDES para a execução do serviço de suporte técnico. Entretanto, em situações excepcionais onde haja o interesse e a autorização do BNDES, poderá ser utilizado este recurso, estando este condicionado ao uso de ferramentas homologadas pelo BNDES e de controles por este estabelecidos.').
clause_of(et405_2024_norm_51_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_51_1,et_ocs_405_2024,paragraphs([51])).
et_provenance_page(et405_2024_norm_51_1,et_ocs_405_2024,pages([29])).
document_unit_parent(et405_2024_norm_51_1,et405_2024_item_51).
et_clause_scope(et405_2024_norm_51_1,general).
et_legal_relation(et405_2024_norm_51_1,duty_to_omit,amm_tecnologia_e_servicos_de_informatica_sa,access_customer_environment_remotely_from_external_networks,unless_exceptional_customer_authorization_and_approved_tools_and_controls,general).
et_action_target(et405_2024_norm_51_1,access_customer_environment_remotely_from_external_networks,customer_it_resources).
instance_of(lm_et405_2024_norm_51_1,duty_to_omit).
instance_of(lm_et405_2024_norm_51_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_51_1,et405_2024_norm_51_1).
legal_moment_bearer(lm_et405_2024_norm_51_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_51_1,access_customer_environment_remotely_from_external_networks).
legal_moment_condition(lm_et405_2024_norm_51_1,unless_exceptional_customer_authorization_and_approved_tools_and_controls).
legal_moment_part_of_agreement(lm_et405_2024_norm_51_1,contrato_ocs_405_2024).
contract_clause(contrato_ocs_405_2024,et405_2024_norm_51_2,'Anexo I – item 2.6.7','2.6.7. Não será permitido acesso remoto a partir de redes externas ao BNDES para a execução do serviço de suporte técnico. Entretanto, em situações excepcionais onde haja o interesse e a autorização do BNDES, poderá ser utilizado este recurso, estando este condicionado ao uso de ferramentas homologadas pelo BNDES e de controles por este estabelecidos.').
clause_of(et405_2024_norm_51_2,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_51_2,et_ocs_405_2024,paragraphs([51])).
et_provenance_page(et405_2024_norm_51_2,et_ocs_405_2024,pages([29])).
document_unit_parent(et405_2024_norm_51_2,et405_2024_item_51).
et_clause_scope(et405_2024_norm_51_2,general).
et_legal_relation(et405_2024_norm_51_2,permission_to_act,amm_tecnologia_e_servicos_de_informatica_sa,access_customer_environment_remotely_from_external_networks,if_exceptional_customer_authorization_and_approved_tools_and_controls,general).
et_action_target(et405_2024_norm_51_2,access_customer_environment_remotely_from_external_networks,customer_it_resources).
instance_of(lm_et405_2024_norm_51_2,permission_to_act).
instance_of(lm_et405_2024_norm_51_2,hsp_entitlement).
legal_moment_source(lm_et405_2024_norm_51_2,et405_2024_norm_51_2).
legal_moment_bearer(lm_et405_2024_norm_51_2,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_51_2,access_customer_environment_remotely_from_external_networks).
legal_moment_condition(lm_et405_2024_norm_51_2,if_exceptional_customer_authorization_and_approved_tools_and_controls).
legal_moment_part_of_agreement(lm_et405_2024_norm_51_2,contrato_ocs_405_2024).
et_source_item(et_ocs_405_2024,52,'2.6.8').
et_source_paragraph(et_ocs_405_2024,52,'2.6.8. O BNDES pode efetuar um número ilimitado de chamados de suporte durante a vigência do contrato para suprir suas necessidades de utilização do software.').
et_source_location(et_ocs_405_2024,52,pages([29])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_52,'Anexo I – item 2.6.8','2.6.8. O BNDES pode efetuar um número ilimitado de chamados de suporte durante a vigência do contrato para suprir suas necessidades de utilização do software.').
clause_of(et405_2024_item_52,contrato_ocs_405_2024).
et_provenance(et405_2024_item_52,et_ocs_405_2024,paragraphs([52])).
et_provenance_page(et405_2024_item_52,et_ocs_405_2024,pages([29])).
et_specification(et_ocs_405_2024,52,technical_support,documented_item,'2.6.8. O BNDES pode efetuar um número ilimitado de chamados de suporte durante a vigência do contrato para suprir suas necessidades de utilização do software.').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_52_1,'Anexo I – item 2.6.8','2.6.8. O BNDES pode efetuar um número ilimitado de chamados de suporte durante a vigência do contrato para suprir suas necessidades de utilização do software.').
clause_of(et405_2024_norm_52_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_52_1,et_ocs_405_2024,paragraphs([52])).
et_provenance_page(et405_2024_norm_52_1,et_ocs_405_2024,pages([29])).
document_unit_parent(et405_2024_norm_52_1,et405_2024_item_52).
et_clause_scope(et405_2024_norm_52_1,general).
et_legal_relation(et405_2024_norm_52_1,right_to_action,banco_nacional_de_desenvolvimento_economico_e_social_bndes,open_unlimited_support_tickets,none,general).
et_action_target(et405_2024_norm_52_1,open_unlimited_support_tickets,technical_support).
instance_of(lm_et405_2024_norm_52_1,right_to_action).
instance_of(lm_et405_2024_norm_52_1,sc_entitlement).
legal_moment_source(lm_et405_2024_norm_52_1,et405_2024_norm_52_1).
legal_moment_bearer(lm_et405_2024_norm_52_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_et405_2024_norm_52_1,open_unlimited_support_tickets).
legal_moment_condition(lm_et405_2024_norm_52_1,none).
legal_moment_part_of_agreement(lm_et405_2024_norm_52_1,contrato_ocs_405_2024).
legal_relation_instance(et405_2024_norm_52_1,right_to_action,banco_nacional_de_desenvolvimento_economico_e_social_bndes,open_unlimited_support_tickets).
et_source_item(et_ocs_405_2024,53,'2.6.9').
et_source_paragraph(et_ocs_405_2024,53,'2.6.9. O serviço de atualização compreende, no mínimo, a disponibilização dos conjuntos de correções de software, aprimoramentos funcionais (patches e fixes), novas versões e releases dos softwares, bem como a respectiva documentação.').
et_source_location(et_ocs_405_2024,53,pages([29])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_53,'Anexo I – item 2.6.9','2.6.9. O serviço de atualização compreende, no mínimo, a disponibilização dos conjuntos de correções de software, aprimoramentos funcionais (patches e fixes), novas versões e releases dos softwares, bem como a respectiva documentação.').
clause_of(et405_2024_item_53,contrato_ocs_405_2024).
et_provenance(et405_2024_item_53,et_ocs_405_2024,paragraphs([53])).
et_provenance_page(et405_2024_item_53,et_ocs_405_2024,pages([29])).
et_specification(et_ocs_405_2024,53,customer_vmware_virtualization_platform,documented_item,'2.6.9. O serviço de atualização compreende, no mínimo, a disponibilização dos conjuntos de correções de software, aprimoramentos funcionais (patches e fixes), novas versões e releases dos softwares, bem como a respectiva documentação.').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_53_1,'Anexo I – item 2.6.9','2.6.9. O serviço de atualização compreende, no mínimo, a disponibilização dos conjuntos de correções de software, aprimoramentos funcionais (patches e fixes), novas versões e releases dos softwares, bem como a respectiva documentação.').
clause_of(et405_2024_norm_53_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_53_1,et_ocs_405_2024,paragraphs([53])).
et_provenance_page(et405_2024_norm_53_1,et_ocs_405_2024,pages([29])).
document_unit_parent(et405_2024_norm_53_1,et405_2024_item_53).
et_clause_scope(et405_2024_norm_53_1,general).
et_legal_relation(et405_2024_norm_53_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,make_software_patches_fixes_releases_and_documentation_available,none,general).
et_action_target(et405_2024_norm_53_1,make_software_patches_fixes_releases_and_documentation_available,customer_vmware_virtualization_platform).
instance_of(lm_et405_2024_norm_53_1,duty_to_act).
instance_of(lm_et405_2024_norm_53_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_53_1,et405_2024_norm_53_1).
legal_moment_bearer(lm_et405_2024_norm_53_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_53_1,make_software_patches_fixes_releases_and_documentation_available).
legal_moment_condition(lm_et405_2024_norm_53_1,none).
legal_moment_part_of_agreement(lm_et405_2024_norm_53_1,contrato_ocs_405_2024).
legal_relation_instance(et405_2024_norm_53_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,make_software_patches_fixes_releases_and_documentation_available).
et_source_item(et_ocs_405_2024,54,'3').
et_source_paragraph(et_ocs_405_2024,54,'3. VIGÊNCIA E PRAZOS E CONDIÇÕES DE ENTREGA').
et_source_location(et_ocs_405_2024,54,pages([29])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_54,'Anexo I – item 3','3. VIGÊNCIA E PRAZOS E CONDIÇÕES DE ENTREGA').
clause_of(et405_2024_item_54,contrato_ocs_405_2024).
et_provenance(et405_2024_item_54,et_ocs_405_2024,paragraphs([54])).
et_provenance_page(et405_2024_item_54,et_ocs_405_2024,pages([29])).
et_specification(et_ocs_405_2024,54,contracted_object,documented_item,'3. VIGÊNCIA E PRAZOS E CONDIÇÕES DE ENTREGA').
et_source_item(et_ocs_405_2024,55,'3.1').
et_source_paragraph(et_ocs_405_2024,55,'3.1. A CONTRADADA deverá entregar as subscrições especificadas no subitem 1.1 em até 20 (vinte) dias a partir da data de assinatura do contrato.').
et_source_location(et_ocs_405_2024,55,pages([29])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_55,'Anexo I – item 3.1','3.1. A CONTRADADA deverá entregar as subscrições especificadas no subitem 1.1 em até 20 (vinte) dias a partir da data de assinatura do contrato.').
clause_of(et405_2024_item_55,contrato_ocs_405_2024).
et_provenance(et405_2024_item_55,et_ocs_405_2024,paragraphs([55])).
et_provenance_page(et405_2024_item_55,et_ocs_405_2024,pages([29])).
et_specification(et_ocs_405_2024,55,vmware_virtualization_subscriptions,documented_item,'3.1. A CONTRADADA deverá entregar as subscrições especificadas no subitem 1.1 em até 20 (vinte) dias a partir da data de assinatura do contrato.').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_55_1,'Anexo I – item 3.1','3.1. A CONTRADADA deverá entregar as subscrições especificadas no subitem 1.1 em até 20 (vinte) dias a partir da data de assinatura do contrato.').
clause_of(et405_2024_norm_55_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_55_1,et_ocs_405_2024,paragraphs([55])).
et_provenance_page(et405_2024_norm_55_1,et_ocs_405_2024,pages([29])).
document_unit_parent(et405_2024_norm_55_1,et405_2024_item_55).
et_clause_scope(et405_2024_norm_55_1,general).
et_legal_relation(et405_2024_norm_55_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,deliver_virtualization_subscriptions,within_twenty_days_after_signature,general).
et_action_target(et405_2024_norm_55_1,deliver_virtualization_subscriptions,vmware_virtualization_subscriptions).
instance_of(lm_et405_2024_norm_55_1,duty_to_act).
instance_of(lm_et405_2024_norm_55_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_55_1,et405_2024_norm_55_1).
legal_moment_bearer(lm_et405_2024_norm_55_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_55_1,deliver_virtualization_subscriptions).
legal_moment_condition(lm_et405_2024_norm_55_1,within_twenty_days_after_signature).
legal_moment_part_of_agreement(lm_et405_2024_norm_55_1,contrato_ocs_405_2024).
et_source_item(et_ocs_405_2024,56,'3.2').
et_source_paragraph(et_ocs_405_2024,56,'3.2. Todas as subscrições de serviços de atualização e suporte e componentes do objeto deverão ser fornecidas com a documentação comprobatória do direito de utilização em nome do BNDES.').
et_source_location(et_ocs_405_2024,56,pages([29])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_56,'Anexo I – item 3.2','3.2. Todas as subscrições de serviços de atualização e suporte e componentes do objeto deverão ser fornecidas com a documentação comprobatória do direito de utilização em nome do BNDES.').
clause_of(et405_2024_item_56,contrato_ocs_405_2024).
et_provenance(et405_2024_item_56,et_ocs_405_2024,paragraphs([56])).
et_provenance_page(et405_2024_item_56,et_ocs_405_2024,pages([29])).
et_specification(et_ocs_405_2024,56,vmware_virtualization_subscriptions,documented_item,'3.2. Todas as subscrições de serviços de atualização e suporte e componentes do objeto deverão ser fornecidas com a documentação comprobatória do direito de utilização em nome do BNDES.').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_56_1,'Anexo I – item 3.2','3.2. Todas as subscrições de serviços de atualização e suporte e componentes do objeto deverão ser fornecidas com a documentação comprobatória do direito de utilização em nome do BNDES.').
clause_of(et405_2024_norm_56_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_56_1,et_ocs_405_2024,paragraphs([56])).
et_provenance_page(et405_2024_norm_56_1,et_ocs_405_2024,pages([29])).
document_unit_parent(et405_2024_norm_56_1,et405_2024_item_56).
et_clause_scope(et405_2024_norm_56_1,general).
et_legal_relation(et405_2024_norm_56_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_evidence_of_use_entitlement_in_customer_name,none,general).
et_action_target(et405_2024_norm_56_1,provide_evidence_of_use_entitlement_in_customer_name,vmware_virtualization_subscriptions).
instance_of(lm_et405_2024_norm_56_1,duty_to_act).
instance_of(lm_et405_2024_norm_56_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_56_1,et405_2024_norm_56_1).
legal_moment_bearer(lm_et405_2024_norm_56_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_56_1,provide_evidence_of_use_entitlement_in_customer_name).
legal_moment_condition(lm_et405_2024_norm_56_1,none).
legal_moment_part_of_agreement(lm_et405_2024_norm_56_1,contrato_ocs_405_2024).
legal_relation_instance(et405_2024_norm_56_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_evidence_of_use_entitlement_in_customer_name).
et_source_item(et_ocs_405_2024,57,'3.3').
et_source_paragraph(et_ocs_405_2024,57,'3.3. A CONTRATADA deverá comprovar a autenticidade das subscrições por meio de Nota Fiscal ou Guia de Importação, ficando a critério do BNDES a comprovação junto ao fabricante.').
et_source_location(et_ocs_405_2024,57,pages([29])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_57,'Anexo I – item 3.3','3.3. A CONTRATADA deverá comprovar a autenticidade das subscrições por meio de Nota Fiscal ou Guia de Importação, ficando a critério do BNDES a comprovação junto ao fabricante.').
clause_of(et405_2024_item_57,contrato_ocs_405_2024).
et_provenance(et405_2024_item_57,et_ocs_405_2024,paragraphs([57])).
et_provenance_page(et405_2024_item_57,et_ocs_405_2024,pages([29])).
et_specification(et_ocs_405_2024,57,vmware_virtualization_subscriptions,documented_item,'3.3. A CONTRATADA deverá comprovar a autenticidade das subscrições por meio de Nota Fiscal ou Guia de Importação, ficando a critério do BNDES a comprovação junto ao fabricante.').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_57_1,'Anexo I – item 3.3','3.3. A CONTRATADA deverá comprovar a autenticidade das subscrições por meio de Nota Fiscal ou Guia de Importação, ficando a critério do BNDES a comprovação junto ao fabricante.').
clause_of(et405_2024_norm_57_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_57_1,et_ocs_405_2024,paragraphs([57])).
et_provenance_page(et405_2024_norm_57_1,et_ocs_405_2024,pages([29])).
document_unit_parent(et405_2024_norm_57_1,et405_2024_item_57).
et_clause_scope(et405_2024_norm_57_1,general).
et_legal_relation(et405_2024_norm_57_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,prove_subscription_authenticity,none,general).
et_action_target(et405_2024_norm_57_1,prove_subscription_authenticity,vmware_virtualization_subscriptions).
instance_of(lm_et405_2024_norm_57_1,duty_to_act).
instance_of(lm_et405_2024_norm_57_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_57_1,et405_2024_norm_57_1).
legal_moment_bearer(lm_et405_2024_norm_57_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_57_1,prove_subscription_authenticity).
legal_moment_condition(lm_et405_2024_norm_57_1,none).
legal_moment_part_of_agreement(lm_et405_2024_norm_57_1,contrato_ocs_405_2024).
legal_relation_instance(et405_2024_norm_57_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,prove_subscription_authenticity).
contract_clause(contrato_ocs_405_2024,et405_2024_norm_57_2,'Anexo I – item 3.3','3.3. A CONTRATADA deverá comprovar a autenticidade das subscrições por meio de Nota Fiscal ou Guia de Importação, ficando a critério do BNDES a comprovação junto ao fabricante.').
clause_of(et405_2024_norm_57_2,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_57_2,et_ocs_405_2024,paragraphs([57])).
et_provenance_page(et405_2024_norm_57_2,et_ocs_405_2024,pages([29])).
document_unit_parent(et405_2024_norm_57_2,et405_2024_item_57).
et_clause_scope(et405_2024_norm_57_2,general).
et_legal_relation(et405_2024_norm_57_2,right_to_action,banco_nacional_de_desenvolvimento_economico_e_social_bndes,verify_subscription_authenticity_with_manufacturer,at_customer_discretion,general).
et_action_target(et405_2024_norm_57_2,verify_subscription_authenticity_with_manufacturer,vmware_virtualization_subscriptions).
instance_of(lm_et405_2024_norm_57_2,right_to_action).
instance_of(lm_et405_2024_norm_57_2,sc_entitlement).
legal_moment_source(lm_et405_2024_norm_57_2,et405_2024_norm_57_2).
legal_moment_bearer(lm_et405_2024_norm_57_2,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_et405_2024_norm_57_2,verify_subscription_authenticity_with_manufacturer).
legal_moment_condition(lm_et405_2024_norm_57_2,at_customer_discretion).
legal_moment_part_of_agreement(lm_et405_2024_norm_57_2,contrato_ocs_405_2024).
et_source_item(et_ocs_405_2024,58,'3.4').
et_source_paragraph(et_ocs_405_2024,58,'3.4. A Comissão de Recebimento terá o prazo de até 10 (dez) dias corridos após a ativação das subscrições, para verificação da adequação da solução aos critérios definidos nestas Especificações Técnicas, podendo solicitar ao Contratado as correções que se fizerem necessárias.').
et_source_location(et_ocs_405_2024,58,pages([29])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_58,'Anexo I – item 3.4','3.4. A Comissão de Recebimento terá o prazo de até 10 (dez) dias corridos após a ativação das subscrições, para verificação da adequação da solução aos critérios definidos nestas Especificações Técnicas, podendo solicitar ao Contratado as correções que se fizerem necessárias.').
clause_of(et405_2024_item_58,contrato_ocs_405_2024).
et_provenance(et405_2024_item_58,et_ocs_405_2024,paragraphs([58])).
et_provenance_page(et405_2024_item_58,et_ocs_405_2024,pages([29])).
et_specification(et_ocs_405_2024,58,vmware_virtualization_subscriptions,documented_item,'3.4. A Comissão de Recebimento terá o prazo de até 10 (dez) dias corridos após a ativação das subscrições, para verificação da adequação da solução aos critérios definidos nestas Especificações Técnicas, podendo solicitar ao Contratado as correções que se fizerem necessárias.').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_58_1,'Anexo I – item 3.4','3.4. A Comissão de Recebimento terá o prazo de até 10 (dez) dias corridos após a ativação das subscrições, para verificação da adequação da solução aos critérios definidos nestas Especificações Técnicas, podendo solicitar ao Contratado as correções que se fizerem necessárias.').
clause_of(et405_2024_norm_58_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_58_1,et_ocs_405_2024,paragraphs([58])).
et_provenance_page(et405_2024_norm_58_1,et_ocs_405_2024,pages([29])).
document_unit_parent(et405_2024_norm_58_1,et405_2024_item_58).
et_clause_scope(et405_2024_norm_58_1,general).
et_legal_relation(et405_2024_norm_58_1,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,verify_subscription_compliance,within_ten_calendar_days_after_activation,general).
et_action_target(et405_2024_norm_58_1,verify_subscription_compliance,vmware_virtualization_subscriptions).
instance_of(lm_et405_2024_norm_58_1,duty_to_act).
instance_of(lm_et405_2024_norm_58_1,sc_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_58_1,et405_2024_norm_58_1).
legal_moment_bearer(lm_et405_2024_norm_58_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_et405_2024_norm_58_1,verify_subscription_compliance).
legal_moment_condition(lm_et405_2024_norm_58_1,within_ten_calendar_days_after_activation).
legal_moment_part_of_agreement(lm_et405_2024_norm_58_1,contrato_ocs_405_2024).
contract_clause(contrato_ocs_405_2024,et405_2024_norm_58_2,'Anexo I – item 3.4','3.4. A Comissão de Recebimento terá o prazo de até 10 (dez) dias corridos após a ativação das subscrições, para verificação da adequação da solução aos critérios definidos nestas Especificações Técnicas, podendo solicitar ao Contratado as correções que se fizerem necessárias.').
clause_of(et405_2024_norm_58_2,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_58_2,et_ocs_405_2024,paragraphs([58])).
et_provenance_page(et405_2024_norm_58_2,et_ocs_405_2024,pages([29])).
document_unit_parent(et405_2024_norm_58_2,et405_2024_item_58).
et_clause_scope(et405_2024_norm_58_2,general).
et_legal_relation(et405_2024_norm_58_2,right_to_action,banco_nacional_de_desenvolvimento_economico_e_social_bndes,request_necessary_corrections,if_nonconformity,general).
et_action_target(et405_2024_norm_58_2,request_necessary_corrections,vmware_virtualization_subscriptions).
instance_of(lm_et405_2024_norm_58_2,right_to_action).
instance_of(lm_et405_2024_norm_58_2,sc_entitlement).
legal_moment_source(lm_et405_2024_norm_58_2,et405_2024_norm_58_2).
legal_moment_bearer(lm_et405_2024_norm_58_2,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_et405_2024_norm_58_2,request_necessary_corrections).
legal_moment_condition(lm_et405_2024_norm_58_2,if_nonconformity).
legal_moment_part_of_agreement(lm_et405_2024_norm_58_2,contrato_ocs_405_2024).
et_source_item(et_ocs_405_2024,59,'3.5').
et_source_paragraph(et_ocs_405_2024,59,'3.5. Após a verificação da conformidade das subscrições, será emitido o “Termo de Recebimento Definitivo – Primeiro Período” pelo primeiro período de 1 (um) ano referente as quantidades de subscrições solicitadas e ativadas.').
et_source_location(et_ocs_405_2024,59,pages([30])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_59,'Anexo I – item 3.5','3.5. Após a verificação da conformidade das subscrições, será emitido o “Termo de Recebimento Definitivo – Primeiro Período” pelo primeiro período de 1 (um) ano referente as quantidades de subscrições solicitadas e ativadas.').
clause_of(et405_2024_item_59,contrato_ocs_405_2024).
et_provenance(et405_2024_item_59,et_ocs_405_2024,paragraphs([59])).
et_provenance_page(et405_2024_item_59,et_ocs_405_2024,pages([30])).
et_specification(et_ocs_405_2024,59,vmware_virtualization_subscriptions,documented_item,'3.5. Após a verificação da conformidade das subscrições, será emitido o “Termo de Recebimento Definitivo – Primeiro Período” pelo primeiro período de 1 (um) ano referente as quantidades de subscrições solicitadas e ativadas.').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_59_1,'Anexo I – item 3.5','3.5. Após a verificação da conformidade das subscrições, será emitido o “Termo de Recebimento Definitivo – Primeiro Período” pelo primeiro período de 1 (um) ano referente as quantidades de subscrições solicitadas e ativadas.').
clause_of(et405_2024_norm_59_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_59_1,et_ocs_405_2024,paragraphs([59])).
et_provenance_page(et405_2024_norm_59_1,et_ocs_405_2024,pages([30])).
document_unit_parent(et405_2024_norm_59_1,et405_2024_item_59).
et_clause_scope(et405_2024_norm_59_1,general).
et_legal_relation(et405_2024_norm_59_1,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,issue_first_annual_acceptance_term,after_compliance_verification,general).
et_action_target(et405_2024_norm_59_1,issue_first_annual_acceptance_term,vmware_virtualization_subscriptions).
instance_of(lm_et405_2024_norm_59_1,duty_to_act).
instance_of(lm_et405_2024_norm_59_1,sc_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_59_1,et405_2024_norm_59_1).
legal_moment_bearer(lm_et405_2024_norm_59_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_et405_2024_norm_59_1,issue_first_annual_acceptance_term).
legal_moment_condition(lm_et405_2024_norm_59_1,after_compliance_verification).
legal_moment_part_of_agreement(lm_et405_2024_norm_59_1,contrato_ocs_405_2024).
et_source_item(et_ocs_405_2024,60,'3.6').
et_source_paragraph(et_ocs_405_2024,60,'3.6. Após 1 (um) ano da data de ativação inicial das licenças a Comissão de Recebimento irá realizar as mesmas validações detalhadas nos itens 3.2, 3.3 e 3.4 para, em caso de conformidade das subscrições, emitir o “Termo de Recebimento Definitivo – Segundo Período”.').
et_source_location(et_ocs_405_2024,60,pages([30])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_60,'Anexo I – item 3.6','3.6. Após 1 (um) ano da data de ativação inicial das licenças a Comissão de Recebimento irá realizar as mesmas validações detalhadas nos itens 3.2, 3.3 e 3.4 para, em caso de conformidade das subscrições, emitir o “Termo de Recebimento Definitivo – Segundo Período”.').
clause_of(et405_2024_item_60,contrato_ocs_405_2024).
et_provenance(et405_2024_item_60,et_ocs_405_2024,paragraphs([60])).
et_provenance_page(et405_2024_item_60,et_ocs_405_2024,pages([30])).
et_specification(et_ocs_405_2024,60,vmware_virtualization_subscriptions,documented_item,'3.6. Após 1 (um) ano da data de ativação inicial das licenças a Comissão de Recebimento irá realizar as mesmas validações detalhadas nos itens 3.2, 3.3 e 3.4 para, em caso de conformidade das subscrições, emitir o “Termo de Recebimento Definitivo – Segundo Período”.').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_60_1,'Anexo I – item 3.6','3.6. Após 1 (um) ano da data de ativação inicial das licenças a Comissão de Recebimento irá realizar as mesmas validações detalhadas nos itens 3.2, 3.3 e 3.4 para, em caso de conformidade das subscrições, emitir o “Termo de Recebimento Definitivo – Segundo Período”.').
clause_of(et405_2024_norm_60_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_60_1,et_ocs_405_2024,paragraphs([60])).
et_provenance_page(et405_2024_norm_60_1,et_ocs_405_2024,pages([30])).
document_unit_parent(et405_2024_norm_60_1,et405_2024_item_60).
et_clause_scope(et405_2024_norm_60_1,general).
et_legal_relation(et405_2024_norm_60_1,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,verify_and_issue_second_annual_acceptance_term,after_one_year_if_compliant,general).
et_action_target(et405_2024_norm_60_1,verify_and_issue_second_annual_acceptance_term,vmware_virtualization_subscriptions).
instance_of(lm_et405_2024_norm_60_1,duty_to_act).
instance_of(lm_et405_2024_norm_60_1,sc_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_60_1,et405_2024_norm_60_1).
legal_moment_bearer(lm_et405_2024_norm_60_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_et405_2024_norm_60_1,verify_and_issue_second_annual_acceptance_term).
legal_moment_condition(lm_et405_2024_norm_60_1,after_one_year_if_compliant).
legal_moment_part_of_agreement(lm_et405_2024_norm_60_1,contrato_ocs_405_2024).
et_source_item(et_ocs_405_2024,61,'3.7').
et_source_paragraph(et_ocs_405_2024,61,'3.7. Após 2 (dois) anos da data de ativação inicial das licenças a Comissão de Recebimento irá realizar as mesmas validações detalhadas nos itens 3.2, 3.3 e 3.4 para, em caso de conformidade das subscrições, emitir o “Termo de Recebimento Definitivo – Terceiro Período”.').
et_source_location(et_ocs_405_2024,61,pages([30])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_61,'Anexo I – item 3.7','3.7. Após 2 (dois) anos da data de ativação inicial das licenças a Comissão de Recebimento irá realizar as mesmas validações detalhadas nos itens 3.2, 3.3 e 3.4 para, em caso de conformidade das subscrições, emitir o “Termo de Recebimento Definitivo – Terceiro Período”.').
clause_of(et405_2024_item_61,contrato_ocs_405_2024).
et_provenance(et405_2024_item_61,et_ocs_405_2024,paragraphs([61])).
et_provenance_page(et405_2024_item_61,et_ocs_405_2024,pages([30])).
et_specification(et_ocs_405_2024,61,vmware_virtualization_subscriptions,documented_item,'3.7. Após 2 (dois) anos da data de ativação inicial das licenças a Comissão de Recebimento irá realizar as mesmas validações detalhadas nos itens 3.2, 3.3 e 3.4 para, em caso de conformidade das subscrições, emitir o “Termo de Recebimento Definitivo – Terceiro Período”.').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_61_1,'Anexo I – item 3.7','3.7. Após 2 (dois) anos da data de ativação inicial das licenças a Comissão de Recebimento irá realizar as mesmas validações detalhadas nos itens 3.2, 3.3 e 3.4 para, em caso de conformidade das subscrições, emitir o “Termo de Recebimento Definitivo – Terceiro Período”.').
clause_of(et405_2024_norm_61_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_61_1,et_ocs_405_2024,paragraphs([61])).
et_provenance_page(et405_2024_norm_61_1,et_ocs_405_2024,pages([30])).
document_unit_parent(et405_2024_norm_61_1,et405_2024_item_61).
et_clause_scope(et405_2024_norm_61_1,general).
et_legal_relation(et405_2024_norm_61_1,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,verify_and_issue_third_annual_acceptance_term,after_two_years_if_compliant,general).
et_action_target(et405_2024_norm_61_1,verify_and_issue_third_annual_acceptance_term,vmware_virtualization_subscriptions).
instance_of(lm_et405_2024_norm_61_1,duty_to_act).
instance_of(lm_et405_2024_norm_61_1,sc_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_61_1,et405_2024_norm_61_1).
legal_moment_bearer(lm_et405_2024_norm_61_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_et405_2024_norm_61_1,verify_and_issue_third_annual_acceptance_term).
legal_moment_condition(lm_et405_2024_norm_61_1,after_two_years_if_compliant).
legal_moment_part_of_agreement(lm_et405_2024_norm_61_1,contrato_ocs_405_2024).
et_source_item(et_ocs_405_2024,62,'3.8').
et_source_paragraph(et_ocs_405_2024,62,'3.8. A vigência das subscrições será de 36 (trinta e seis) meses, a contar da data de ativação das subscrições.').
et_source_location(et_ocs_405_2024,62,pages([30])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_62,'Anexo I – item 3.8','3.8. A vigência das subscrições será de 36 (trinta e seis) meses, a contar da data de ativação das subscrições.').
clause_of(et405_2024_item_62,contrato_ocs_405_2024).
et_provenance(et405_2024_item_62,et_ocs_405_2024,paragraphs([62])).
et_provenance_page(et405_2024_item_62,et_ocs_405_2024,pages([30])).
et_specification(et_ocs_405_2024,62,vmware_virtualization_subscriptions,documented_item,'3.8. A vigência das subscrições será de 36 (trinta e seis) meses, a contar da data de ativação das subscrições.').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_62_1,'Anexo I – item 3.8','3.8. A vigência das subscrições será de 36 (trinta e seis) meses, a contar da data de ativação das subscrições.').
clause_of(et405_2024_norm_62_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_62_1,et_ocs_405_2024,paragraphs([62])).
et_provenance_page(et405_2024_norm_62_1,et_ocs_405_2024,pages([30])).
document_unit_parent(et405_2024_norm_62_1,et405_2024_item_62).
et_clause_scope(et405_2024_norm_62_1,general).
et_legal_relation(et405_2024_norm_62_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,ensure_thirty_six_month_subscription_validity,from_activation,general).
et_action_target(et405_2024_norm_62_1,ensure_thirty_six_month_subscription_validity,vmware_virtualization_subscriptions).
instance_of(lm_et405_2024_norm_62_1,duty_to_act).
instance_of(lm_et405_2024_norm_62_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_62_1,et405_2024_norm_62_1).
legal_moment_bearer(lm_et405_2024_norm_62_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_62_1,ensure_thirty_six_month_subscription_validity).
legal_moment_condition(lm_et405_2024_norm_62_1,from_activation).
legal_moment_part_of_agreement(lm_et405_2024_norm_62_1,contrato_ocs_405_2024).
et_source_item(et_ocs_405_2024,63,'3.9').
et_source_paragraph(et_ocs_405_2024,63,'3.9. A vigência total do contrato será de até 37 (trinta e sete) meses, considerando: (i) até 1 (um) mês, a contar da assinatura do contrato, para a entrega e validação das subscrições e (ii) até 36 (trinta e seis) meses para o serviço de subscrição.').
et_source_location(et_ocs_405_2024,63,pages([30])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_63,'Anexo I – item 3.9','3.9. A vigência total do contrato será de até 37 (trinta e sete) meses, considerando: (i) até 1 (um) mês, a contar da assinatura do contrato, para a entrega e validação das subscrições e (ii) até 36 (trinta e seis) meses para o serviço de subscrição.').
clause_of(et405_2024_item_63,contrato_ocs_405_2024).
et_provenance(et405_2024_item_63,et_ocs_405_2024,paragraphs([63])).
et_provenance_page(et405_2024_item_63,et_ocs_405_2024,pages([30])).
et_specification(et_ocs_405_2024,63,contracted_object,documented_item,'3.9. A vigência total do contrato será de até 37 (trinta e sete) meses, considerando: (i) até 1 (um) mês, a contar da assinatura do contrato, para a entrega e validação das subscrições e (ii) até 36 (trinta e seis) meses para o serviço de subscrição.').
et_source_item(et_ocs_405_2024,64,'4').
et_source_paragraph(et_ocs_405_2024,64,'4. ACORDO DE NÍVEL DE SERVIÇO').
et_source_location(et_ocs_405_2024,64,pages([30])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_64,'Anexo I – item 4','4. ACORDO DE NÍVEL DE SERVIÇO').
clause_of(et405_2024_item_64,contrato_ocs_405_2024).
et_provenance(et405_2024_item_64,et_ocs_405_2024,paragraphs([64])).
et_provenance_page(et405_2024_item_64,et_ocs_405_2024,pages([30])).
et_specification(et_ocs_405_2024,64,contracted_object,documented_item,'4. ACORDO DE NÍVEL DE SERVIÇO').
et_source_item(et_ocs_405_2024,65,'4.1').
et_source_paragraph(et_ocs_405_2024,65,'4.1. Ao abrir um chamado, o BNDES deve classificá-lo de acordo com o seu nível de severidade, conforme apresentado na tabela a seguir: Severidade e Descrição Severidade 1 - Crítica Um problema que afeta gravemente o uso do software em um ambiente de produção (tal como a perda de dados de produção ou o não funcionamento dos sistemas de produção). A situação interrompe suas operações comerciais e não existe nenhuma solução alternativa. Severidade 2 - Alta Um problema em que o software continua funcionando, mas seu uso em um ambiente de produção está severamente reduzido. A situação está causando um alto impacto em algumas partes das suas operações comerciais e não existe nenhuma solução alternativa. Severidade e Descrição Severidade 3 - Média Um problema que envolve a perda parcial e não crítica do uso do software. O problema caracteriza-se quando há um impacto médio ou baixo nos seus negócios, mas suas atividades continuam em funcionamento, inclusive por meio do uso de uma solução alternativa. Severidade 4 - Baixa Questões de uso geral, notificações de um erro de documentação ou recomendações para um futuro aperfeiçoamento ou modificação de produto.').
et_source_location(et_ocs_405_2024,65,pages([30,31])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_65,'Anexo I – item 4.1','4.1. Ao abrir um chamado, o BNDES deve classificá-lo de acordo com o seu nível de severidade, conforme apresentado na tabela a seguir: Severidade e Descrição Severidade 1 - Crítica Um problema que afeta gravemente o uso do software em um ambiente de produção (tal como a perda de dados de produção ou o não funcionamento dos sistemas de produção). A situação interrompe suas operações comerciais e não existe nenhuma solução alternativa. Severidade 2 - Alta Um problema em que o software continua funcionando, mas seu uso em um ambiente de produção está severamente reduzido. A situação está causando um alto impacto em algumas partes das suas operações comerciais e não existe nenhuma solução alternativa. Severidade e Descrição Severidade 3 - Média Um problema que envolve a perda parcial e não crítica do uso do software. O problema caracteriza-se quando há um impacto médio ou baixo nos seus negócios, mas suas atividades continuam em funcionamento, inclusive por meio do uso de uma solução alternativa. Severidade 4 - Baixa Questões de uso geral, notificações de um erro de documentação ou recomendações para um futuro aperfeiçoamento ou modificação de produto.').
clause_of(et405_2024_item_65,contrato_ocs_405_2024).
et_provenance(et405_2024_item_65,et_ocs_405_2024,paragraphs([65])).
et_provenance_page(et405_2024_item_65,et_ocs_405_2024,pages([30,31])).
et_specification(et_ocs_405_2024,65,support_tickets,documented_item,'4.1. Ao abrir um chamado, o BNDES deve classificá-lo de acordo com o seu nível de severidade, conforme apresentado na tabela a seguir: Severidade e Descrição Severidade 1 - Crítica Um problema que afeta gravemente o uso do software em um ambiente de produção (tal como a perda de dados de produção ou o não funcionamento dos sistemas de produção). A situação interrompe suas operações comerciais e não existe nenhuma solução alternativa. Severidade 2 - Alta Um problema em que o software continua funcionando, mas seu uso em um ambiente de produção está severamente reduzido. A situação está causando um alto impacto em algumas partes das suas operações comerciais e não existe nenhuma solução alternativa. Severidade e Descrição Severidade 3 - Média Um problema que envolve a perda parcial e não crítica do uso do software. O problema caracteriza-se quando há um impacto médio ou baixo nos seus negócios, mas suas atividades continuam em funcionamento, inclusive por meio do uso de uma solução alternativa. Severidade 4 - Baixa Questões de uso geral, notificações de um erro de documentação ou recomendações para um futuro aperfeiçoamento ou modificação de produto.').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_65_1,'Anexo I – item 4.1','4.1. Ao abrir um chamado, o BNDES deve classificá-lo de acordo com o seu nível de severidade, conforme apresentado na tabela a seguir: Severidade e Descrição Severidade 1 - Crítica Um problema que afeta gravemente o uso do software em um ambiente de produção (tal como a perda de dados de produção ou o não funcionamento dos sistemas de produção). A situação interrompe suas operações comerciais e não existe nenhuma solução alternativa. Severidade 2 - Alta Um problema em que o software continua funcionando, mas seu uso em um ambiente de produção está severamente reduzido. A situação está causando um alto impacto em algumas partes das suas operações comerciais e não existe nenhuma solução alternativa. Severidade e Descrição Severidade 3 - Média Um problema que envolve a perda parcial e não crítica do uso do software. O problema caracteriza-se quando há um impacto médio ou baixo nos seus negócios, mas suas atividades continuam em funcionamento, inclusive por meio do uso de uma solução alternativa. Severidade 4 - Baixa Questões de uso geral, notificações de um erro de documentação ou recomendações para um futuro aperfeiçoamento ou modificação de produto.').
clause_of(et405_2024_norm_65_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_65_1,et_ocs_405_2024,paragraphs([65])).
et_provenance_page(et405_2024_norm_65_1,et_ocs_405_2024,pages([30,31])).
document_unit_parent(et405_2024_norm_65_1,et405_2024_item_65).
et_clause_scope(et405_2024_norm_65_1,general).
et_legal_relation(et405_2024_norm_65_1,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,classify_support_ticket_at_opening,at_ticket_opening,general).
et_action_target(et405_2024_norm_65_1,classify_support_ticket_at_opening,support_tickets).
instance_of(lm_et405_2024_norm_65_1,duty_to_act).
instance_of(lm_et405_2024_norm_65_1,sc_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_65_1,et405_2024_norm_65_1).
legal_moment_bearer(lm_et405_2024_norm_65_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_et405_2024_norm_65_1,classify_support_ticket_at_opening).
legal_moment_condition(lm_et405_2024_norm_65_1,at_ticket_opening).
legal_moment_part_of_agreement(lm_et405_2024_norm_65_1,contrato_ocs_405_2024).
et_source_item(et_ocs_405_2024,66,'4.2').
et_source_paragraph(et_ocs_405_2024,66,'4.2. A CONTRATADA deve garantir os Níveis Mínimos de Serviço definidos na tabela abaixo, que serão apurados pelo BNDES durante a prestação do serviço de Suporte técnico: Severidade Regime Tempo para início de atendimento Urgente 24x7 30 minutos Alta 9x5 4 horas Média 9x5 8 horas Baixa 9x5 12 horas').
et_source_location(et_ocs_405_2024,66,pages([31])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_66,'Anexo I – item 4.2','4.2. A CONTRATADA deve garantir os Níveis Mínimos de Serviço definidos na tabela abaixo, que serão apurados pelo BNDES durante a prestação do serviço de Suporte técnico: Severidade Regime Tempo para início de atendimento Urgente 24x7 30 minutos Alta 9x5 4 horas Média 9x5 8 horas Baixa 9x5 12 horas').
clause_of(et405_2024_item_66,contrato_ocs_405_2024).
et_provenance(et405_2024_item_66,et_ocs_405_2024,paragraphs([66])).
et_provenance_page(et405_2024_item_66,et_ocs_405_2024,pages([31])).
et_specification(et_ocs_405_2024,66,technical_support,documented_item,'4.2. A CONTRATADA deve garantir os Níveis Mínimos de Serviço definidos na tabela abaixo, que serão apurados pelo BNDES durante a prestação do serviço de Suporte técnico: Severidade Regime Tempo para início de atendimento Urgente 24x7 30 minutos Alta 9x5 4 horas Média 9x5 8 horas Baixa 9x5 12 horas').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_66_1,'Anexo I – item 4.2','4.2. A CONTRATADA deve garantir os Níveis Mínimos de Serviço definidos na tabela abaixo, que serão apurados pelo BNDES durante a prestação do serviço de Suporte técnico: Severidade Regime Tempo para início de atendimento Urgente 24x7 30 minutos Alta 9x5 4 horas Média 9x5 8 horas Baixa 9x5 12 horas').
clause_of(et405_2024_norm_66_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_66_1,et_ocs_405_2024,paragraphs([66])).
et_provenance_page(et405_2024_norm_66_1,et_ocs_405_2024,pages([31])).
document_unit_parent(et405_2024_norm_66_1,et405_2024_item_66).
et_clause_scope(et405_2024_norm_66_1,general).
et_legal_relation(et405_2024_norm_66_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,guarantee_minimum_support_service_levels,none,general).
et_action_target(et405_2024_norm_66_1,guarantee_minimum_support_service_levels,technical_support).
instance_of(lm_et405_2024_norm_66_1,duty_to_act).
instance_of(lm_et405_2024_norm_66_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_66_1,et405_2024_norm_66_1).
legal_moment_bearer(lm_et405_2024_norm_66_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_66_1,guarantee_minimum_support_service_levels).
legal_moment_condition(lm_et405_2024_norm_66_1,none).
legal_moment_part_of_agreement(lm_et405_2024_norm_66_1,contrato_ocs_405_2024).
legal_relation_instance(et405_2024_norm_66_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,guarantee_minimum_support_service_levels).
et_source_item(et_ocs_405_2024,67,'4.3').
et_source_paragraph(et_ocs_405_2024,67,'4.3. No Regime 24x7, o tempo para início do atendimento é contabilizado de forma ininterrupta, ou seja, os tempos serão computados normalmente, mesmo fora do horário comercial e em fins de semana e feriados.').
et_source_location(et_ocs_405_2024,67,pages([31])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_67,'Anexo I – item 4.3','4.3. No Regime 24x7, o tempo para início do atendimento é contabilizado de forma ininterrupta, ou seja, os tempos serão computados normalmente, mesmo fora do horário comercial e em fins de semana e feriados.').
clause_of(et405_2024_item_67,contrato_ocs_405_2024).
et_provenance(et405_2024_item_67,et_ocs_405_2024,paragraphs([67])).
et_provenance_page(et405_2024_item_67,et_ocs_405_2024,pages([31])).
et_specification(et_ocs_405_2024,67,contracted_object,documented_item,'4.3. No Regime 24x7, o tempo para início do atendimento é contabilizado de forma ininterrupta, ou seja, os tempos serão computados normalmente, mesmo fora do horário comercial e em fins de semana e feriados.').
et_source_item(et_ocs_405_2024,68,'4.4').
et_source_paragraph(et_ocs_405_2024,68,'4.4. No Regime 9x5, o tempo para início do atendimento compreende apenas o horário entre 9h e 18h, no horário de Brasília, em dias úteis. Desta forma, por exemplo, um chamado de severidade Alta aberto às 17h de uma segunda-feira, deverá ter seu atendimento iniciado até às 12h do dia seguinte.').
et_source_location(et_ocs_405_2024,68,pages([31])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_68,'Anexo I – item 4.4','4.4. No Regime 9x5, o tempo para início do atendimento compreende apenas o horário entre 9h e 18h, no horário de Brasília, em dias úteis. Desta forma, por exemplo, um chamado de severidade Alta aberto às 17h de uma segunda-feira, deverá ter seu atendimento iniciado até às 12h do dia seguinte.').
clause_of(et405_2024_item_68,contrato_ocs_405_2024).
et_provenance(et405_2024_item_68,et_ocs_405_2024,paragraphs([68])).
et_provenance_page(et405_2024_item_68,et_ocs_405_2024,pages([31])).
et_specification(et_ocs_405_2024,68,contracted_object,documented_item,'4.4. No Regime 9x5, o tempo para início do atendimento compreende apenas o horário entre 9h e 18h, no horário de Brasília, em dias úteis. Desta forma, por exemplo, um chamado de severidade Alta aberto às 17h de uma segunda-feira, deverá ter seu atendimento iniciado até às 12h do dia seguinte.').
et_source_item(et_ocs_405_2024,69,'4.5').
et_source_paragraph(et_ocs_405_2024,69,'4.5. O tempo de início do atendimento é considerado como o tempo entre a abertura do chamado pelo BNDES e a resposta de um técnico da contratada ou do fabricante, desconsiderando qualquer mensagem automática.').
et_source_location(et_ocs_405_2024,69,pages([31])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_69,'Anexo I – item 4.5','4.5. O tempo de início do atendimento é considerado como o tempo entre a abertura do chamado pelo BNDES e a resposta de um técnico da contratada ou do fabricante, desconsiderando qualquer mensagem automática.').
clause_of(et405_2024_item_69,contrato_ocs_405_2024).
et_provenance(et405_2024_item_69,et_ocs_405_2024,paragraphs([69])).
et_provenance_page(et405_2024_item_69,et_ocs_405_2024,pages([31])).
et_specification(et_ocs_405_2024,69,contracted_object,documented_item,'4.5. O tempo de início do atendimento é considerado como o tempo entre a abertura do chamado pelo BNDES e a resposta de um técnico da contratada ou do fabricante, desconsiderando qualquer mensagem automática.').
et_source_item(et_ocs_405_2024,70,'4.6').
et_source_paragraph(et_ocs_405_2024,70,'4.6. E-mails automáticos, mensagens telefônicas gravadas ou qualquer outro tipo de comunicação automática não serão contados como tempo de início de atendimento.').
et_source_location(et_ocs_405_2024,70,pages([31])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_70,'Anexo I – item 4.6','4.6. E-mails automáticos, mensagens telefônicas gravadas ou qualquer outro tipo de comunicação automática não serão contados como tempo de início de atendimento.').
clause_of(et405_2024_item_70,contrato_ocs_405_2024).
et_provenance(et405_2024_item_70,et_ocs_405_2024,paragraphs([70])).
et_provenance_page(et405_2024_item_70,et_ocs_405_2024,pages([31])).
et_specification(et_ocs_405_2024,70,support_service_levels,documented_item,'4.6. E-mails automáticos, mensagens telefônicas gravadas ou qualquer outro tipo de comunicação automática não serão contados como tempo de início de atendimento.').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_70_1,'Anexo I – item 4.6','4.6. E-mails automáticos, mensagens telefônicas gravadas ou qualquer outro tipo de comunicação automática não serão contados como tempo de início de atendimento.').
clause_of(et405_2024_norm_70_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_70_1,et_ocs_405_2024,paragraphs([70])).
et_provenance_page(et405_2024_norm_70_1,et_ocs_405_2024,pages([31])).
document_unit_parent(et405_2024_norm_70_1,et405_2024_item_70).
et_clause_scope(et405_2024_norm_70_1,general).
et_legal_relation(et405_2024_norm_70_1,duty_to_omit,banco_nacional_de_desenvolvimento_economico_e_social_bndes,count_automated_messages_as_support_response,none,general).
et_action_target(et405_2024_norm_70_1,count_automated_messages_as_support_response,support_service_levels).
instance_of(lm_et405_2024_norm_70_1,duty_to_omit).
instance_of(lm_et405_2024_norm_70_1,sc_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_70_1,et405_2024_norm_70_1).
legal_moment_bearer(lm_et405_2024_norm_70_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_et405_2024_norm_70_1,count_automated_messages_as_support_response).
legal_moment_condition(lm_et405_2024_norm_70_1,none).
legal_moment_part_of_agreement(lm_et405_2024_norm_70_1,contrato_ocs_405_2024).
legal_relation_instance(et405_2024_norm_70_1,duty_to_omit,banco_nacional_de_desenvolvimento_economico_e_social_bndes,count_automated_messages_as_support_response).
et_source_item(et_ocs_405_2024,71,'4.7').
et_source_paragraph(et_ocs_405_2024,71,'4.7. A CONTRATADA deve seguir a classificação inicial realizada pelo BNDES, devendo observar os tempos de início de atendimento anteriormente elencados.').
et_source_location(et_ocs_405_2024,71,pages([31])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_71,'Anexo I – item 4.7','4.7. A CONTRATADA deve seguir a classificação inicial realizada pelo BNDES, devendo observar os tempos de início de atendimento anteriormente elencados.').
clause_of(et405_2024_item_71,contrato_ocs_405_2024).
et_provenance(et405_2024_item_71,et_ocs_405_2024,paragraphs([71])).
et_provenance_page(et405_2024_item_71,et_ocs_405_2024,pages([31])).
et_specification(et_ocs_405_2024,71,support_tickets,documented_item,'4.7. A CONTRATADA deve seguir a classificação inicial realizada pelo BNDES, devendo observar os tempos de início de atendimento anteriormente elencados.').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_71_1,'Anexo I – item 4.7','4.7. A CONTRATADA deve seguir a classificação inicial realizada pelo BNDES, devendo observar os tempos de início de atendimento anteriormente elencados.').
clause_of(et405_2024_norm_71_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_71_1,et_ocs_405_2024,paragraphs([71])).
et_provenance_page(et405_2024_norm_71_1,et_ocs_405_2024,pages([31])).
document_unit_parent(et405_2024_norm_71_1,et405_2024_item_71).
et_clause_scope(et405_2024_norm_71_1,general).
et_legal_relation(et405_2024_norm_71_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,observe_customer_ticket_severity_response_times,if_support_incident_opened,general).
et_action_target(et405_2024_norm_71_1,observe_customer_ticket_severity_response_times,support_tickets).
instance_of(lm_et405_2024_norm_71_1,duty_to_act).
instance_of(lm_et405_2024_norm_71_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_71_1,et405_2024_norm_71_1).
legal_moment_bearer(lm_et405_2024_norm_71_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_71_1,observe_customer_ticket_severity_response_times).
legal_moment_condition(lm_et405_2024_norm_71_1,if_support_incident_opened).
legal_moment_part_of_agreement(lm_et405_2024_norm_71_1,contrato_ocs_405_2024).
et_source_item(et_ocs_405_2024,72,'4.7.1').
et_source_paragraph(et_ocs_405_2024,72,'4.7.1. No decorrer do seu ciclo de vida, ou seja, até a sua resolução, o chamado poderá sofrer reclassificação pelo BNDES quanto à sua severidade no processo de diagnóstico.').
et_source_location(et_ocs_405_2024,72,pages([32])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_72,'Anexo I – item 4.7.1','4.7.1. No decorrer do seu ciclo de vida, ou seja, até a sua resolução, o chamado poderá sofrer reclassificação pelo BNDES quanto à sua severidade no processo de diagnóstico.').
clause_of(et405_2024_item_72,contrato_ocs_405_2024).
et_provenance(et405_2024_item_72,et_ocs_405_2024,paragraphs([72])).
et_provenance_page(et405_2024_item_72,et_ocs_405_2024,pages([32])).
et_specification(et_ocs_405_2024,72,support_tickets,documented_item,'4.7.1. No decorrer do seu ciclo de vida, ou seja, até a sua resolução, o chamado poderá sofrer reclassificação pelo BNDES quanto à sua severidade no processo de diagnóstico.').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_72_1,'Anexo I – item 4.7.1','4.7.1. No decorrer do seu ciclo de vida, ou seja, até a sua resolução, o chamado poderá sofrer reclassificação pelo BNDES quanto à sua severidade no processo de diagnóstico.').
clause_of(et405_2024_norm_72_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_72_1,et_ocs_405_2024,paragraphs([72])).
et_provenance_page(et405_2024_norm_72_1,et_ocs_405_2024,pages([32])).
document_unit_parent(et405_2024_norm_72_1,et405_2024_item_72).
et_clause_scope(et405_2024_norm_72_1,general).
et_legal_relation(et405_2024_norm_72_1,right_to_action,banco_nacional_de_desenvolvimento_economico_e_social_bndes,change_support_ticket_severity,during_ticket_diagnosis,general).
et_action_target(et405_2024_norm_72_1,change_support_ticket_severity,support_tickets).
instance_of(lm_et405_2024_norm_72_1,right_to_action).
instance_of(lm_et405_2024_norm_72_1,sc_entitlement).
legal_moment_source(lm_et405_2024_norm_72_1,et405_2024_norm_72_1).
legal_moment_bearer(lm_et405_2024_norm_72_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_et405_2024_norm_72_1,change_support_ticket_severity).
legal_moment_condition(lm_et405_2024_norm_72_1,during_ticket_diagnosis).
legal_moment_part_of_agreement(lm_et405_2024_norm_72_1,contrato_ocs_405_2024).
et_source_item(et_ocs_405_2024,73,'4.7.2').
et_source_paragraph(et_ocs_405_2024,73,'4.7.2. A CONTRATADA poderá pleitear a reclassificação com base em evidências técnicas que justifiquem esta alteração, que deverão ser analisadas e aprovadas ou não pela equipe técnica do BNDES.').
et_source_location(et_ocs_405_2024,73,pages([32])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_73,'Anexo I – item 4.7.2','4.7.2. A CONTRATADA poderá pleitear a reclassificação com base em evidências técnicas que justifiquem esta alteração, que deverão ser analisadas e aprovadas ou não pela equipe técnica do BNDES.').
clause_of(et405_2024_item_73,contrato_ocs_405_2024).
et_provenance(et405_2024_item_73,et_ocs_405_2024,paragraphs([73])).
et_provenance_page(et405_2024_item_73,et_ocs_405_2024,pages([32])).
et_specification(et_ocs_405_2024,73,support_tickets,documented_item,'4.7.2. A CONTRATADA poderá pleitear a reclassificação com base em evidências técnicas que justifiquem esta alteração, que deverão ser analisadas e aprovadas ou não pela equipe técnica do BNDES.').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_73_1,'Anexo I – item 4.7.2','4.7.2. A CONTRATADA poderá pleitear a reclassificação com base em evidências técnicas que justifiquem esta alteração, que deverão ser analisadas e aprovadas ou não pela equipe técnica do BNDES.').
clause_of(et405_2024_norm_73_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_73_1,et_ocs_405_2024,paragraphs([73])).
et_provenance_page(et405_2024_norm_73_1,et_ocs_405_2024,pages([32])).
document_unit_parent(et405_2024_norm_73_1,et405_2024_item_73).
et_clause_scope(et405_2024_norm_73_1,general).
et_legal_relation(et405_2024_norm_73_1,permission_to_act,amm_tecnologia_e_servicos_de_informatica_sa,request_support_ticket_reclassification,if_technical_evidence_and_customer_review,general).
et_action_target(et405_2024_norm_73_1,request_support_ticket_reclassification,support_tickets).
instance_of(lm_et405_2024_norm_73_1,permission_to_act).
instance_of(lm_et405_2024_norm_73_1,hsp_entitlement).
legal_moment_source(lm_et405_2024_norm_73_1,et405_2024_norm_73_1).
legal_moment_bearer(lm_et405_2024_norm_73_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_73_1,request_support_ticket_reclassification).
legal_moment_condition(lm_et405_2024_norm_73_1,if_technical_evidence_and_customer_review).
legal_moment_part_of_agreement(lm_et405_2024_norm_73_1,contrato_ocs_405_2024).
et_source_item(et_ocs_405_2024,74,'5').
et_source_paragraph(et_ocs_405_2024,74,'5. CONDIÇÕES DE PAGAMENTO').
et_source_location(et_ocs_405_2024,74,pages([32])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_74,'Anexo I – item 5','5. CONDIÇÕES DE PAGAMENTO').
clause_of(et405_2024_item_74,contrato_ocs_405_2024).
et_provenance(et405_2024_item_74,et_ocs_405_2024,paragraphs([74])).
et_provenance_page(et405_2024_item_74,et_ocs_405_2024,pages([32])).
et_specification(et_ocs_405_2024,74,contracted_object,documented_item,'5. CONDIÇÕES DE PAGAMENTO').
et_source_item(et_ocs_405_2024,75,'5.1').
et_source_paragraph(et_ocs_405_2024,75,'5.1. O BNDES efetuará o pagamento referente as subscrições, conforme abaixo:').
et_source_location(et_ocs_405_2024,75,pages([32])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_75,'Anexo I – item 5.1','5.1. O BNDES efetuará o pagamento referente as subscrições, conforme abaixo:').
clause_of(et405_2024_item_75,contrato_ocs_405_2024).
et_provenance(et405_2024_item_75,et_ocs_405_2024,paragraphs([75])).
et_provenance_page(et405_2024_item_75,et_ocs_405_2024,pages([32])).
et_specification(et_ocs_405_2024,75,contracted_object,documented_item,'5.1. O BNDES efetuará o pagamento referente as subscrições, conforme abaixo:').
et_source_item(et_ocs_405_2024,76,'5.1.1').
et_source_paragraph(et_ocs_405_2024,76,'5.1.1. Após a emissão do “Termo de Recebimento Definitivo – Primeiro Período” de acordo com o item 3.5, será pago o valor de 1 (um) ano da quantidade de subscrições solicitadas;').
et_source_location(et_ocs_405_2024,76,pages([32])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_76,'Anexo I – item 5.1.1','5.1.1. Após a emissão do “Termo de Recebimento Definitivo – Primeiro Período” de acordo com o item 3.5, será pago o valor de 1 (um) ano da quantidade de subscrições solicitadas;').
clause_of(et405_2024_item_76,contrato_ocs_405_2024).
et_provenance(et405_2024_item_76,et_ocs_405_2024,paragraphs([76])).
et_provenance_page(et405_2024_item_76,et_ocs_405_2024,pages([32])).
et_specification(et_ocs_405_2024,76,subscription_payment,documented_item,'5.1.1. Após a emissão do “Termo de Recebimento Definitivo – Primeiro Período” de acordo com o item 3.5, será pago o valor de 1 (um) ano da quantidade de subscrições solicitadas;').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_76_1,'Anexo I – item 5.1.1','5.1.1. Após a emissão do “Termo de Recebimento Definitivo – Primeiro Período” de acordo com o item 3.5, será pago o valor de 1 (um) ano da quantidade de subscrições solicitadas;').
clause_of(et405_2024_norm_76_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_76_1,et_ocs_405_2024,paragraphs([76])).
et_provenance_page(et405_2024_norm_76_1,et_ocs_405_2024,pages([32])).
document_unit_parent(et405_2024_norm_76_1,et405_2024_item_76).
et_clause_scope(et405_2024_norm_76_1,general).
et_legal_relation(et405_2024_norm_76_1,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,pay_first_annual_installment,after_first_acceptance_term,general).
et_action_target(et405_2024_norm_76_1,pay_first_annual_installment,subscription_payment).
instance_of(lm_et405_2024_norm_76_1,duty_to_act).
instance_of(lm_et405_2024_norm_76_1,sc_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_76_1,et405_2024_norm_76_1).
legal_moment_bearer(lm_et405_2024_norm_76_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_et405_2024_norm_76_1,pay_first_annual_installment).
legal_moment_condition(lm_et405_2024_norm_76_1,after_first_acceptance_term).
legal_moment_part_of_agreement(lm_et405_2024_norm_76_1,contrato_ocs_405_2024).
et_source_item(et_ocs_405_2024,77,'5.1.2').
et_source_paragraph(et_ocs_405_2024,77,'5.1.2. Após a emissão do “Termo de Recebimento Definitivo – Segundo Período” de acordo com item 3.6, será pago o valor de 1 (um) ano da quantidade de subscrições solicitadas;').
et_source_location(et_ocs_405_2024,77,pages([32])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_77,'Anexo I – item 5.1.2','5.1.2. Após a emissão do “Termo de Recebimento Definitivo – Segundo Período” de acordo com item 3.6, será pago o valor de 1 (um) ano da quantidade de subscrições solicitadas;').
clause_of(et405_2024_item_77,contrato_ocs_405_2024).
et_provenance(et405_2024_item_77,et_ocs_405_2024,paragraphs([77])).
et_provenance_page(et405_2024_item_77,et_ocs_405_2024,pages([32])).
et_specification(et_ocs_405_2024,77,subscription_payment,documented_item,'5.1.2. Após a emissão do “Termo de Recebimento Definitivo – Segundo Período” de acordo com item 3.6, será pago o valor de 1 (um) ano da quantidade de subscrições solicitadas;').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_77_1,'Anexo I – item 5.1.2','5.1.2. Após a emissão do “Termo de Recebimento Definitivo – Segundo Período” de acordo com item 3.6, será pago o valor de 1 (um) ano da quantidade de subscrições solicitadas;').
clause_of(et405_2024_norm_77_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_77_1,et_ocs_405_2024,paragraphs([77])).
et_provenance_page(et405_2024_norm_77_1,et_ocs_405_2024,pages([32])).
document_unit_parent(et405_2024_norm_77_1,et405_2024_item_77).
et_clause_scope(et405_2024_norm_77_1,general).
et_legal_relation(et405_2024_norm_77_1,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,pay_second_annual_installment,after_second_acceptance_term,general).
et_action_target(et405_2024_norm_77_1,pay_second_annual_installment,subscription_payment).
instance_of(lm_et405_2024_norm_77_1,duty_to_act).
instance_of(lm_et405_2024_norm_77_1,sc_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_77_1,et405_2024_norm_77_1).
legal_moment_bearer(lm_et405_2024_norm_77_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_et405_2024_norm_77_1,pay_second_annual_installment).
legal_moment_condition(lm_et405_2024_norm_77_1,after_second_acceptance_term).
legal_moment_part_of_agreement(lm_et405_2024_norm_77_1,contrato_ocs_405_2024).
et_source_item(et_ocs_405_2024,78,'5.1.3').
et_source_paragraph(et_ocs_405_2024,78,'5.1.3. Após a emissão do “Termo de Recebimento Definitivo – Terceiro Período” de acordo com item 3.7, será pago o valor de 1 (um) ano da quantidade de subscrições solicitadas;').
et_source_location(et_ocs_405_2024,78,pages([32])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_78,'Anexo I – item 5.1.3','5.1.3. Após a emissão do “Termo de Recebimento Definitivo – Terceiro Período” de acordo com item 3.7, será pago o valor de 1 (um) ano da quantidade de subscrições solicitadas;').
clause_of(et405_2024_item_78,contrato_ocs_405_2024).
et_provenance(et405_2024_item_78,et_ocs_405_2024,paragraphs([78])).
et_provenance_page(et405_2024_item_78,et_ocs_405_2024,pages([32])).
et_specification(et_ocs_405_2024,78,subscription_payment,documented_item,'5.1.3. Após a emissão do “Termo de Recebimento Definitivo – Terceiro Período” de acordo com item 3.7, será pago o valor de 1 (um) ano da quantidade de subscrições solicitadas;').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_78_1,'Anexo I – item 5.1.3','5.1.3. Após a emissão do “Termo de Recebimento Definitivo – Terceiro Período” de acordo com item 3.7, será pago o valor de 1 (um) ano da quantidade de subscrições solicitadas;').
clause_of(et405_2024_norm_78_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_78_1,et_ocs_405_2024,paragraphs([78])).
et_provenance_page(et405_2024_norm_78_1,et_ocs_405_2024,pages([32])).
document_unit_parent(et405_2024_norm_78_1,et405_2024_item_78).
et_clause_scope(et405_2024_norm_78_1,general).
et_legal_relation(et405_2024_norm_78_1,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,pay_third_annual_installment,after_third_acceptance_term,general).
et_action_target(et405_2024_norm_78_1,pay_third_annual_installment,subscription_payment).
instance_of(lm_et405_2024_norm_78_1,duty_to_act).
instance_of(lm_et405_2024_norm_78_1,sc_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_78_1,et405_2024_norm_78_1).
legal_moment_bearer(lm_et405_2024_norm_78_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_et405_2024_norm_78_1,pay_third_annual_installment).
legal_moment_condition(lm_et405_2024_norm_78_1,after_third_acceptance_term).
legal_moment_part_of_agreement(lm_et405_2024_norm_78_1,contrato_ocs_405_2024).
et_source_item(et_ocs_405_2024,79,'5.2').
et_source_paragraph(et_ocs_405_2024,79,'5.2. O BNDES realizará pagamento apenas das subscrições ativas cujo respectivo Termo de Recebimento Definitivo tenha sido emitido.').
et_source_location(et_ocs_405_2024,79,pages([32])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_79,'Anexo I – item 5.2','5.2. O BNDES realizará pagamento apenas das subscrições ativas cujo respectivo Termo de Recebimento Definitivo tenha sido emitido.').
clause_of(et405_2024_item_79,contrato_ocs_405_2024).
et_provenance(et405_2024_item_79,et_ocs_405_2024,paragraphs([79])).
et_provenance_page(et405_2024_item_79,et_ocs_405_2024,pages([32])).
et_specification(et_ocs_405_2024,79,subscription_payment,documented_item,'5.2. O BNDES realizará pagamento apenas das subscrições ativas cujo respectivo Termo de Recebimento Definitivo tenha sido emitido.').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_79_1,'Anexo I – item 5.2','5.2. O BNDES realizará pagamento apenas das subscrições ativas cujo respectivo Termo de Recebimento Definitivo tenha sido emitido.').
clause_of(et405_2024_norm_79_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_79_1,et_ocs_405_2024,paragraphs([79])).
et_provenance_page(et405_2024_norm_79_1,et_ocs_405_2024,pages([32])).
document_unit_parent(et405_2024_norm_79_1,et405_2024_item_79).
et_clause_scope(et405_2024_norm_79_1,general).
et_legal_relation(et405_2024_norm_79_1,duty_to_omit,banco_nacional_de_desenvolvimento_economico_e_social_bndes,pay_inactive_or_unaccepted_subscriptions,none,general).
et_action_target(et405_2024_norm_79_1,pay_inactive_or_unaccepted_subscriptions,subscription_payment).
instance_of(lm_et405_2024_norm_79_1,duty_to_omit).
instance_of(lm_et405_2024_norm_79_1,sc_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_79_1,et405_2024_norm_79_1).
legal_moment_bearer(lm_et405_2024_norm_79_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_et405_2024_norm_79_1,pay_inactive_or_unaccepted_subscriptions).
legal_moment_condition(lm_et405_2024_norm_79_1,none).
legal_moment_part_of_agreement(lm_et405_2024_norm_79_1,contrato_ocs_405_2024).
legal_relation_instance(et405_2024_norm_79_1,duty_to_omit,banco_nacional_de_desenvolvimento_economico_e_social_bndes,pay_inactive_or_unaccepted_subscriptions).
et_source_item(et_ocs_405_2024,80,'6').
et_source_paragraph(et_ocs_405_2024,80,'6. AJUSTES DE PAGAMENTO').
et_source_location(et_ocs_405_2024,80,pages([32])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_80,'Anexo I – item 6','6. AJUSTES DE PAGAMENTO').
clause_of(et405_2024_item_80,contrato_ocs_405_2024).
et_provenance(et405_2024_item_80,et_ocs_405_2024,paragraphs([80])).
et_provenance_page(et405_2024_item_80,et_ocs_405_2024,pages([32])).
et_specification(et_ocs_405_2024,80,contracted_object,documented_item,'6. AJUSTES DE PAGAMENTO').
et_source_item(et_ocs_405_2024,81,'6.1').
et_source_paragraph(et_ocs_405_2024,81,'6.1. O BNDES avaliará, no momento do pagamento correspondente aos termos de recebimento definitivos dos itens 5.1.2 e 5.1.3, o cumprimento pela CONTRATADA dos níveis de serviço definidos na Seção 4 do período do último ano que se passou. O não cumprimento desses níveis ensejará aplicação de desconto à CONTRATADA, podendo atingir até 10% sobre o valor total da fatura, sendo calculados da seguinte maneira:').
et_source_location(et_ocs_405_2024,81,pages([32])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_81,'Anexo I – item 6.1','6.1. O BNDES avaliará, no momento do pagamento correspondente aos termos de recebimento definitivos dos itens 5.1.2 e 5.1.3, o cumprimento pela CONTRATADA dos níveis de serviço definidos na Seção 4 do período do último ano que se passou. O não cumprimento desses níveis ensejará aplicação de desconto à CONTRATADA, podendo atingir até 10% sobre o valor total da fatura, sendo calculados da seguinte maneira:').
clause_of(et405_2024_item_81,contrato_ocs_405_2024).
et_provenance(et405_2024_item_81,et_ocs_405_2024,paragraphs([81])).
et_provenance_page(et405_2024_item_81,et_ocs_405_2024,pages([32])).
et_specification(et_ocs_405_2024,81,subscription_payment,documented_item,'6.1. O BNDES avaliará, no momento do pagamento correspondente aos termos de recebimento definitivos dos itens 5.1.2 e 5.1.3, o cumprimento pela CONTRATADA dos níveis de serviço definidos na Seção 4 do período do último ano que se passou. O não cumprimento desses níveis ensejará aplicação de desconto à CONTRATADA, podendo atingir até 10% sobre o valor total da fatura, sendo calculados da seguinte maneira:').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_81_1,'Anexo I – item 6.1','6.1. O BNDES avaliará, no momento do pagamento correspondente aos termos de recebimento definitivos dos itens 5.1.2 e 5.1.3, o cumprimento pela CONTRATADA dos níveis de serviço definidos na Seção 4 do período do último ano que se passou. O não cumprimento desses níveis ensejará aplicação de desconto à CONTRATADA, podendo atingir até 10% sobre o valor total da fatura, sendo calculados da seguinte maneira:').
clause_of(et405_2024_norm_81_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_81_1,et_ocs_405_2024,paragraphs([81])).
et_provenance_page(et405_2024_norm_81_1,et_ocs_405_2024,pages([32])).
document_unit_parent(et405_2024_norm_81_1,et405_2024_item_81).
et_clause_scope(et405_2024_norm_81_1,general).
et_legal_relation(et405_2024_norm_81_1,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,assess_service_level_compliance,at_second_and_third_annual_payments,general).
et_action_target(et405_2024_norm_81_1,assess_service_level_compliance,subscription_payment).
instance_of(lm_et405_2024_norm_81_1,duty_to_act).
instance_of(lm_et405_2024_norm_81_1,sc_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_81_1,et405_2024_norm_81_1).
legal_moment_bearer(lm_et405_2024_norm_81_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_et405_2024_norm_81_1,assess_service_level_compliance).
legal_moment_condition(lm_et405_2024_norm_81_1,at_second_and_third_annual_payments).
legal_moment_part_of_agreement(lm_et405_2024_norm_81_1,contrato_ocs_405_2024).
contract_clause(contrato_ocs_405_2024,et405_2024_norm_81_2,'Anexo I – item 6.1','6.1. O BNDES avaliará, no momento do pagamento correspondente aos termos de recebimento definitivos dos itens 5.1.2 e 5.1.3, o cumprimento pela CONTRATADA dos níveis de serviço definidos na Seção 4 do período do último ano que se passou. O não cumprimento desses níveis ensejará aplicação de desconto à CONTRATADA, podendo atingir até 10% sobre o valor total da fatura, sendo calculados da seguinte maneira:').
clause_of(et405_2024_norm_81_2,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_81_2,et_ocs_405_2024,paragraphs([81])).
et_provenance_page(et405_2024_norm_81_2,et_ocs_405_2024,pages([32])).
document_unit_parent(et405_2024_norm_81_2,et405_2024_item_81).
et_clause_scope(et405_2024_norm_81_2,general).
et_legal_relation(et405_2024_norm_81_2,subjection,amm_tecnologia_e_servicos_de_informatica_sa,be_subject_to_service_level_payment_deductions,if_sla_breach,general).
et_action_target(et405_2024_norm_81_2,be_subject_to_service_level_payment_deductions,subscription_payment).
instance_of(lm_et405_2024_norm_81_2,subjection).
instance_of(lm_et405_2024_norm_81_2,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_81_2,et405_2024_norm_81_2).
legal_moment_bearer(lm_et405_2024_norm_81_2,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_81_2,be_subject_to_service_level_payment_deductions).
legal_moment_condition(lm_et405_2024_norm_81_2,if_sla_breach).
legal_moment_part_of_agreement(lm_et405_2024_norm_81_2,contrato_ocs_405_2024).
et_source_item(et_ocs_405_2024,82,'6.1.1').
et_source_paragraph(et_ocs_405_2024,82,'6.1.1. Para cada hora de atraso nas solicitações de Severidade crítica será aplicado desconto de 0,5% sobre o valor da fatura do ano correspondente;').
et_source_location(et_ocs_405_2024,82,pages([32])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_82,'Anexo I – item 6.1.1','6.1.1. Para cada hora de atraso nas solicitações de Severidade crítica será aplicado desconto de 0,5% sobre o valor da fatura do ano correspondente;').
clause_of(et405_2024_item_82,contrato_ocs_405_2024).
et_provenance(et405_2024_item_82,et_ocs_405_2024,paragraphs([82])).
et_provenance_page(et405_2024_item_82,et_ocs_405_2024,pages([32])).
et_specification(et_ocs_405_2024,82,contracted_object,documented_item,'6.1.1. Para cada hora de atraso nas solicitações de Severidade crítica será aplicado desconto de 0,5% sobre o valor da fatura do ano correspondente;').
et_source_item(et_ocs_405_2024,83,'6.1.2').
et_source_paragraph(et_ocs_405_2024,83,'6.1.2. Para cada hora de atraso nas solicitações de Severidade alta será aplicado desconto de 0,1% sobre o valor da fatura do ano correspondente;').
et_source_location(et_ocs_405_2024,83,pages([32])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_83,'Anexo I – item 6.1.2','6.1.2. Para cada hora de atraso nas solicitações de Severidade alta será aplicado desconto de 0,1% sobre o valor da fatura do ano correspondente;').
clause_of(et405_2024_item_83,contrato_ocs_405_2024).
et_provenance(et405_2024_item_83,et_ocs_405_2024,paragraphs([83])).
et_provenance_page(et405_2024_item_83,et_ocs_405_2024,pages([32])).
et_specification(et_ocs_405_2024,83,contracted_object,documented_item,'6.1.2. Para cada hora de atraso nas solicitações de Severidade alta será aplicado desconto de 0,1% sobre o valor da fatura do ano correspondente;').
et_source_item(et_ocs_405_2024,84,'6.1.3').
et_source_paragraph(et_ocs_405_2024,84,'6.1.3. Para cada hora comercial de atraso nas solicitações de Severidade média será aplicado desconto de 0,05% sobre o valor da fatura do ano correspondente;').
et_source_location(et_ocs_405_2024,84,pages([32])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_84,'Anexo I – item 6.1.3','6.1.3. Para cada hora comercial de atraso nas solicitações de Severidade média será aplicado desconto de 0,05% sobre o valor da fatura do ano correspondente;').
clause_of(et405_2024_item_84,contrato_ocs_405_2024).
et_provenance(et405_2024_item_84,et_ocs_405_2024,paragraphs([84])).
et_provenance_page(et405_2024_item_84,et_ocs_405_2024,pages([32])).
et_specification(et_ocs_405_2024,84,contracted_object,documented_item,'6.1.3. Para cada hora comercial de atraso nas solicitações de Severidade média será aplicado desconto de 0,05% sobre o valor da fatura do ano correspondente;').
et_source_item(et_ocs_405_2024,85,'6.1.4').
et_source_paragraph(et_ocs_405_2024,85,'6.1.4. Para cada hora comercial de atraso nas solicitações de Severidade baixa será aplicado desconto de 0,005% sobre o valor da fatura do ano correspondente;').
et_source_location(et_ocs_405_2024,85,pages([32])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_85,'Anexo I – item 6.1.4','6.1.4. Para cada hora comercial de atraso nas solicitações de Severidade baixa será aplicado desconto de 0,005% sobre o valor da fatura do ano correspondente;').
clause_of(et405_2024_item_85,contrato_ocs_405_2024).
et_provenance(et405_2024_item_85,et_ocs_405_2024,paragraphs([85])).
et_provenance_page(et405_2024_item_85,et_ocs_405_2024,pages([32])).
et_specification(et_ocs_405_2024,85,contracted_object,documented_item,'6.1.4. Para cada hora comercial de atraso nas solicitações de Severidade baixa será aplicado desconto de 0,005% sobre o valor da fatura do ano correspondente;').
et_source_item(et_ocs_405_2024,86,'6.1.5').
et_source_paragraph(et_ocs_405_2024,86,'6.1.5. Para cada solicitação, independente da Severidade, será aplicado no máximo o desconto de 2,5%.').
et_source_location(et_ocs_405_2024,86,pages([32])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_86,'Anexo I – item 6.1.5','6.1.5. Para cada solicitação, independente da Severidade, será aplicado no máximo o desconto de 2,5%.').
clause_of(et405_2024_item_86,contrato_ocs_405_2024).
et_provenance(et405_2024_item_86,et_ocs_405_2024,paragraphs([86])).
et_provenance_page(et405_2024_item_86,et_ocs_405_2024,pages([32])).
et_specification(et_ocs_405_2024,86,contracted_object,documented_item,'6.1.5. Para cada solicitação, independente da Severidade, será aplicado no máximo o desconto de 2,5%.').
et_source_item(et_ocs_405_2024,87,'6.1.6').
et_source_paragraph(et_ocs_405_2024,87,'6.1.6. O desconto, caso o atraso se constitua em fração de hora, será aplicado conforme a seguinte tabela: Intervalo (em Fração de hora a ser minutos de atraso) considerada no desconto De 0 a 15 0,25 De 16 a 30 0,50 De 31 a 45 0,75 De 46 a 60 1').
et_source_location(et_ocs_405_2024,87,pages([33])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_87,'Anexo I – item 6.1.6','6.1.6. O desconto, caso o atraso se constitua em fração de hora, será aplicado conforme a seguinte tabela: Intervalo (em Fração de hora a ser minutos de atraso) considerada no desconto De 0 a 15 0,25 De 16 a 30 0,50 De 31 a 45 0,75 De 46 a 60 1').
clause_of(et405_2024_item_87,contrato_ocs_405_2024).
et_provenance(et405_2024_item_87,et_ocs_405_2024,paragraphs([87])).
et_provenance_page(et405_2024_item_87,et_ocs_405_2024,pages([33])).
et_specification(et_ocs_405_2024,87,contracted_object,documented_item,'6.1.6. O desconto, caso o atraso se constitua em fração de hora, será aplicado conforme a seguinte tabela: Intervalo (em Fração de hora a ser minutos de atraso) considerada no desconto De 0 a 15 0,25 De 16 a 30 0,50 De 31 a 45 0,75 De 46 a 60 1').
et_source_item(et_ocs_405_2024,88,'6.2').
et_source_paragraph(et_ocs_405_2024,88,'6.2. Após o pagamento corresponde ao último termo de recebimento definitivo definido no item 5.1.3, os descumprimentos dos níveis mínimos de serviço serão passíveis única e exclusivamente de multa contratual, prevista na seção de penalidades, observado o devido processo legal.').
et_source_location(et_ocs_405_2024,88,pages([33])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_88,'Anexo I – item 6.2','6.2. Após o pagamento corresponde ao último termo de recebimento definitivo definido no item 5.1.3, os descumprimentos dos níveis mínimos de serviço serão passíveis única e exclusivamente de multa contratual, prevista na seção de penalidades, observado o devido processo legal.').
clause_of(et405_2024_item_88,contrato_ocs_405_2024).
et_provenance(et405_2024_item_88,et_ocs_405_2024,paragraphs([88])).
et_provenance_page(et405_2024_item_88,et_ocs_405_2024,pages([33])).
et_specification(et_ocs_405_2024,88,contractual_penalties,documented_item,'6.2. Após o pagamento corresponde ao último termo de recebimento definitivo definido no item 5.1.3, os descumprimentos dos níveis mínimos de serviço serão passíveis única e exclusivamente de multa contratual, prevista na seção de penalidades, observado o devido processo legal.').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_88_1,'Anexo I – item 6.2','6.2. Após o pagamento corresponde ao último termo de recebimento definitivo definido no item 5.1.3, os descumprimentos dos níveis mínimos de serviço serão passíveis única e exclusivamente de multa contratual, prevista na seção de penalidades, observado o devido processo legal.').
clause_of(et405_2024_norm_88_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_88_1,et_ocs_405_2024,paragraphs([88])).
et_provenance_page(et405_2024_norm_88_1,et_ocs_405_2024,pages([33])).
document_unit_parent(et405_2024_norm_88_1,et405_2024_item_88).
et_clause_scope(et405_2024_norm_88_1,general).
et_legal_relation(et405_2024_norm_88_1,subjection,amm_tecnologia_e_servicos_de_informatica_sa,be_subject_to_contractual_fine_only,if_sla_breach_after_final_payment,general).
et_action_target(et405_2024_norm_88_1,be_subject_to_contractual_fine_only,contractual_penalties).
instance_of(lm_et405_2024_norm_88_1,subjection).
instance_of(lm_et405_2024_norm_88_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_88_1,et405_2024_norm_88_1).
legal_moment_bearer(lm_et405_2024_norm_88_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_88_1,be_subject_to_contractual_fine_only).
legal_moment_condition(lm_et405_2024_norm_88_1,if_sla_breach_after_final_payment).
legal_moment_part_of_agreement(lm_et405_2024_norm_88_1,contrato_ocs_405_2024).
et_source_item(et_ocs_405_2024,89,'7').
et_source_paragraph(et_ocs_405_2024,89,'7. PENALIDADES').
et_source_location(et_ocs_405_2024,89,pages([33])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_89,'Anexo I – item 7','7. PENALIDADES').
clause_of(et405_2024_item_89,contrato_ocs_405_2024).
et_provenance(et405_2024_item_89,et_ocs_405_2024,paragraphs([89])).
et_provenance_page(et405_2024_item_89,et_ocs_405_2024,pages([33])).
et_specification(et_ocs_405_2024,89,contracted_object,documented_item,'7. PENALIDADES').
et_source_item(et_ocs_405_2024,90,'7.1').
et_source_paragraph(et_ocs_405_2024,90,'7.1. Em descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer obrigações contratuais e/ou legais, sem motivo justificado, a CONTRATADA ficará sujeita às seguintes penalidades:').
et_source_location(et_ocs_405_2024,90,pages([33])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_90,'Anexo I – item 7.1','7.1. Em descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer obrigações contratuais e/ou legais, sem motivo justificado, a CONTRATADA ficará sujeita às seguintes penalidades:').
clause_of(et405_2024_item_90,contrato_ocs_405_2024).
et_provenance(et405_2024_item_90,et_ocs_405_2024,paragraphs([90])).
et_provenance_page(et405_2024_item_90,et_ocs_405_2024,pages([33])).
et_specification(et_ocs_405_2024,90,contract_execution,documented_item,'7.1. Em descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer obrigações contratuais e/ou legais, sem motivo justificado, a CONTRATADA ficará sujeita às seguintes penalidades:').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_90_1,'Anexo I – item 7.1','7.1. Em descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer obrigações contratuais e/ou legais, sem motivo justificado, a CONTRATADA ficará sujeita às seguintes penalidades:').
clause_of(et405_2024_norm_90_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_90_1,et_ocs_405_2024,paragraphs([90])).
et_provenance_page(et405_2024_norm_90_1,et_ocs_405_2024,pages([33])).
document_unit_parent(et405_2024_norm_90_1,et405_2024_item_90).
et_clause_scope(et405_2024_norm_90_1,general).
et_legal_relation(et405_2024_norm_90_1,subjection,amm_tecnologia_e_servicos_de_informatica_sa,be_subject_to_contractual_penalties,if_unjustified_breach,general).
et_action_target(et405_2024_norm_90_1,be_subject_to_contractual_penalties,contract_execution).
instance_of(lm_et405_2024_norm_90_1,subjection).
instance_of(lm_et405_2024_norm_90_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_90_1,et405_2024_norm_90_1).
legal_moment_bearer(lm_et405_2024_norm_90_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_90_1,be_subject_to_contractual_penalties).
legal_moment_condition(lm_et405_2024_norm_90_1,if_unjustified_breach).
legal_moment_part_of_agreement(lm_et405_2024_norm_90_1,contrato_ocs_405_2024).
et_source_item(et_ocs_405_2024,91,'7.1.1').
et_source_paragraph(et_ocs_405_2024,91,'7.1.1. Advertência;').
et_source_location(et_ocs_405_2024,91,pages([33])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_91,'Anexo I – item 7.1.1','7.1.1. Advertência;').
clause_of(et405_2024_item_91,contrato_ocs_405_2024).
et_provenance(et405_2024_item_91,et_ocs_405_2024,paragraphs([91])).
et_provenance_page(et405_2024_item_91,et_ocs_405_2024,pages([33])).
et_specification(et_ocs_405_2024,91,contractual_penalties,documented_item,'7.1.1. Advertência;').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_91_1,'Anexo I – item 7.1.1','7.1.1. Advertência;').
clause_of(et405_2024_norm_91_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_91_1,et_ocs_405_2024,paragraphs([91])).
et_provenance_page(et405_2024_norm_91_1,et_ocs_405_2024,pages([33])).
document_unit_parent(et405_2024_norm_91_1,et405_2024_item_91).
et_clause_scope(et405_2024_norm_91_1,general).
et_legal_relation(et405_2024_norm_91_1,subjection,amm_tecnologia_e_servicos_de_informatica_sa,be_subject_to_warning,if_unjustified_breach,general).
et_action_target(et405_2024_norm_91_1,be_subject_to_warning,contractual_penalties).
instance_of(lm_et405_2024_norm_91_1,subjection).
instance_of(lm_et405_2024_norm_91_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_91_1,et405_2024_norm_91_1).
legal_moment_bearer(lm_et405_2024_norm_91_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_91_1,be_subject_to_warning).
legal_moment_condition(lm_et405_2024_norm_91_1,if_unjustified_breach).
legal_moment_part_of_agreement(lm_et405_2024_norm_91_1,contrato_ocs_405_2024).
et_source_item(et_ocs_405_2024,92,'7.1.2').
et_source_paragraph(et_ocs_405_2024,92,'7.1.2. Multa de 0,5% por dia corrido de atraso na ativação das subscrições junto ao fabricante, aplicada sobre o valor da parcela contratual descumprida, limitada a 10% do valor global do contrato;').
et_source_location(et_ocs_405_2024,92,pages([33])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_92,'Anexo I – item 7.1.2','7.1.2. Multa de 0,5% por dia corrido de atraso na ativação das subscrições junto ao fabricante, aplicada sobre o valor da parcela contratual descumprida, limitada a 10% do valor global do contrato;').
clause_of(et405_2024_item_92,contrato_ocs_405_2024).
et_provenance(et405_2024_item_92,et_ocs_405_2024,paragraphs([92])).
et_provenance_page(et405_2024_item_92,et_ocs_405_2024,pages([33])).
et_specification(et_ocs_405_2024,92,contractual_penalties,documented_item,'7.1.2. Multa de 0,5% por dia corrido de atraso na ativação das subscrições junto ao fabricante, aplicada sobre o valor da parcela contratual descumprida, limitada a 10% do valor global do contrato;').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_92_1,'Anexo I – item 7.1.2','7.1.2. Multa de 0,5% por dia corrido de atraso na ativação das subscrições junto ao fabricante, aplicada sobre o valor da parcela contratual descumprida, limitada a 10% do valor global do contrato;').
clause_of(et405_2024_norm_92_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_92_1,et_ocs_405_2024,paragraphs([92])).
et_provenance_page(et405_2024_norm_92_1,et_ocs_405_2024,pages([33])).
document_unit_parent(et405_2024_norm_92_1,et405_2024_item_92).
et_clause_scope(et405_2024_norm_92_1,general).
et_legal_relation(et405_2024_norm_92_1,subjection,amm_tecnologia_e_servicos_de_informatica_sa,be_subject_to_late_activation_fine,if_activation_late,general).
et_action_target(et405_2024_norm_92_1,be_subject_to_late_activation_fine,contractual_penalties).
instance_of(lm_et405_2024_norm_92_1,subjection).
instance_of(lm_et405_2024_norm_92_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_92_1,et405_2024_norm_92_1).
legal_moment_bearer(lm_et405_2024_norm_92_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_92_1,be_subject_to_late_activation_fine).
legal_moment_condition(lm_et405_2024_norm_92_1,if_activation_late).
legal_moment_part_of_agreement(lm_et405_2024_norm_92_1,contrato_ocs_405_2024).
et_source_item(et_ocs_405_2024,93,'7.1.3').
et_source_paragraph(et_ocs_405_2024,93,'7.1.3. Multa de até 10%, apurada de acordo com a gravidade da infração, incidente sobre o valor global do Contrato; e').
et_source_location(et_ocs_405_2024,93,pages([33])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_93,'Anexo I – item 7.1.3','7.1.3. Multa de até 10%, apurada de acordo com a gravidade da infração, incidente sobre o valor global do Contrato; e').
clause_of(et405_2024_item_93,contrato_ocs_405_2024).
et_provenance(et405_2024_item_93,et_ocs_405_2024,paragraphs([93])).
et_provenance_page(et405_2024_item_93,et_ocs_405_2024,pages([33])).
et_specification(et_ocs_405_2024,93,contractual_penalties,documented_item,'7.1.3. Multa de até 10%, apurada de acordo com a gravidade da infração, incidente sobre o valor global do Contrato; e').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_93_1,'Anexo I – item 7.1.3','7.1.3. Multa de até 10%, apurada de acordo com a gravidade da infração, incidente sobre o valor global do Contrato; e').
clause_of(et405_2024_norm_93_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_93_1,et_ocs_405_2024,paragraphs([93])).
et_provenance_page(et405_2024_norm_93_1,et_ocs_405_2024,pages([33])).
document_unit_parent(et405_2024_norm_93_1,et405_2024_item_93).
et_clause_scope(et405_2024_norm_93_1,general).
et_legal_relation(et405_2024_norm_93_1,subjection,amm_tecnologia_e_servicos_de_informatica_sa,be_subject_to_fine_up_to_ten_percent,if_contract_breach,general).
et_action_target(et405_2024_norm_93_1,be_subject_to_fine_up_to_ten_percent,contractual_penalties).
instance_of(lm_et405_2024_norm_93_1,subjection).
instance_of(lm_et405_2024_norm_93_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_93_1,et405_2024_norm_93_1).
legal_moment_bearer(lm_et405_2024_norm_93_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_93_1,be_subject_to_fine_up_to_ten_percent).
legal_moment_condition(lm_et405_2024_norm_93_1,if_contract_breach).
legal_moment_part_of_agreement(lm_et405_2024_norm_93_1,contrato_ocs_405_2024).
et_source_item(et_ocs_405_2024,94,'7.1.4').
et_source_paragraph(et_ocs_405_2024,94,'7.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a dois anos, apurado em razão da natureza e gravidade da infração cometida.').
et_source_location(et_ocs_405_2024,94,pages([33])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_94,'Anexo I – item 7.1.4','7.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a dois anos, apurado em razão da natureza e gravidade da infração cometida.').
clause_of(et405_2024_item_94,contrato_ocs_405_2024).
et_provenance(et405_2024_item_94,et_ocs_405_2024,paragraphs([94])).
et_provenance_page(et405_2024_item_94,et_ocs_405_2024,pages([33])).
et_specification(et_ocs_405_2024,94,contractual_penalties,documented_item,'7.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a dois anos, apurado em razão da natureza e gravidade da infração cometida.').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_94_1,'Anexo I – item 7.1.4','7.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a dois anos, apurado em razão da natureza e gravidade da infração cometida.').
clause_of(et405_2024_norm_94_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_94_1,et_ocs_405_2024,paragraphs([94])).
et_provenance_page(et405_2024_norm_94_1,et_ocs_405_2024,pages([33])).
document_unit_parent(et405_2024_norm_94_1,et405_2024_item_94).
et_clause_scope(et405_2024_norm_94_1,general).
et_legal_relation(et405_2024_norm_94_1,subjection,amm_tecnologia_e_servicos_de_informatica_sa,be_subject_to_temporary_procurement_suspension,if_contract_breach,general).
et_action_target(et405_2024_norm_94_1,be_subject_to_temporary_procurement_suspension,contractual_penalties).
instance_of(lm_et405_2024_norm_94_1,subjection).
instance_of(lm_et405_2024_norm_94_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_94_1,et405_2024_norm_94_1).
legal_moment_bearer(lm_et405_2024_norm_94_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_94_1,be_subject_to_temporary_procurement_suspension).
legal_moment_condition(lm_et405_2024_norm_94_1,if_contract_breach).
legal_moment_part_of_agreement(lm_et405_2024_norm_94_1,contrato_ocs_405_2024).
et_source_item(et_ocs_405_2024,95,'7.2').
et_source_paragraph(et_ocs_405_2024,95,'7.2. O valor da multa poderá ser descontado da Nota Fiscal/fatura ou de crédito existente em favor do BNDES em relação à CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei.').
et_source_location(et_ocs_405_2024,95,pages([33])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_95,'Anexo I – item 7.2','7.2. O valor da multa poderá ser descontado da Nota Fiscal/fatura ou de crédito existente em favor do BNDES em relação à CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei.').
clause_of(et405_2024_item_95,contrato_ocs_405_2024).
et_provenance(et405_2024_item_95,et_ocs_405_2024,paragraphs([95])).
et_provenance_page(et405_2024_item_95,et_ocs_405_2024,pages([33])).
et_specification(et_ocs_405_2024,95,contractual_penalties,documented_item,'7.2. O valor da multa poderá ser descontado da Nota Fiscal/fatura ou de crédito existente em favor do BNDES em relação à CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei.').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_95_1,'Anexo I – item 7.2','7.2. O valor da multa poderá ser descontado da Nota Fiscal/fatura ou de crédito existente em favor do BNDES em relação à CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei.').
clause_of(et405_2024_norm_95_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_95_1,et_ocs_405_2024,paragraphs([95])).
et_provenance_page(et405_2024_norm_95_1,et_ocs_405_2024,pages([33])).
document_unit_parent(et405_2024_norm_95_1,et405_2024_item_95).
et_clause_scope(et405_2024_norm_95_1,general).
et_legal_relation(et405_2024_norm_95_1,permission_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,deduct_fine_from_invoice_or_credit,if_fine_applied,general).
et_action_target(et405_2024_norm_95_1,deduct_fine_from_invoice_or_credit,contractual_penalties).
instance_of(lm_et405_2024_norm_95_1,permission_to_act).
instance_of(lm_et405_2024_norm_95_1,sc_entitlement).
legal_moment_source(lm_et405_2024_norm_95_1,et405_2024_norm_95_1).
legal_moment_bearer(lm_et405_2024_norm_95_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_et405_2024_norm_95_1,deduct_fine_from_invoice_or_credit).
legal_moment_condition(lm_et405_2024_norm_95_1,if_fine_applied).
legal_moment_part_of_agreement(lm_et405_2024_norm_95_1,contrato_ocs_405_2024).
et_source_item(et_ocs_405_2024,96,'7.3').
et_source_paragraph(et_ocs_405_2024,96,'7.3. Em qualquer hipótese de aplicação de sanções serão assegurados à CONTRATADA o contraditório e a ampla defesa.').
et_source_location(et_ocs_405_2024,96,pages([33])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_96,'Anexo I – item 7.3','7.3. Em qualquer hipótese de aplicação de sanções serão assegurados à CONTRATADA o contraditório e a ampla defesa.').
clause_of(et405_2024_item_96,contrato_ocs_405_2024).
et_provenance(et405_2024_item_96,et_ocs_405_2024,paragraphs([96])).
et_provenance_page(et405_2024_item_96,et_ocs_405_2024,pages([33])).
et_specification(et_ocs_405_2024,96,contractual_penalties,documented_item,'7.3. Em qualquer hipótese de aplicação de sanções serão assegurados à CONTRATADA o contraditório e a ampla defesa.').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_96_1,'Anexo I – item 7.3','7.3. Em qualquer hipótese de aplicação de sanções serão assegurados à CONTRATADA o contraditório e a ampla defesa.').
clause_of(et405_2024_norm_96_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_96_1,et_ocs_405_2024,paragraphs([96])).
et_provenance_page(et405_2024_norm_96_1,et_ocs_405_2024,pages([33])).
document_unit_parent(et405_2024_norm_96_1,et405_2024_item_96).
et_clause_scope(et405_2024_norm_96_1,general).
et_legal_relation(et405_2024_norm_96_1,right_to_action,amm_tecnologia_e_servicos_de_informatica_sa,exercise_right_to_defense_and_adversarial_proceeding,if_sanction_applied,general).
et_action_target(et405_2024_norm_96_1,exercise_right_to_defense_and_adversarial_proceeding,contractual_penalties).
instance_of(lm_et405_2024_norm_96_1,right_to_action).
instance_of(lm_et405_2024_norm_96_1,hsp_entitlement).
legal_moment_source(lm_et405_2024_norm_96_1,et405_2024_norm_96_1).
legal_moment_bearer(lm_et405_2024_norm_96_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_96_1,exercise_right_to_defense_and_adversarial_proceeding).
legal_moment_condition(lm_et405_2024_norm_96_1,if_sanction_applied).
legal_moment_part_of_agreement(lm_et405_2024_norm_96_1,contrato_ocs_405_2024).
et_source_item(et_ocs_405_2024,97,'7.4').
et_source_paragraph(et_ocs_405_2024,97,'7.4. O total das multas aplicadas não poderá exceder a 30% do valor global do contrato.').
et_source_location(et_ocs_405_2024,97,pages([33])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_97,'Anexo I – item 7.4','7.4. O total das multas aplicadas não poderá exceder a 30% do valor global do contrato.').
clause_of(et405_2024_item_97,contrato_ocs_405_2024).
et_provenance(et405_2024_item_97,et_ocs_405_2024,paragraphs([97])).
et_provenance_page(et405_2024_item_97,et_ocs_405_2024,pages([33])).
et_specification(et_ocs_405_2024,97,contractual_penalties,documented_item,'7.4. O total das multas aplicadas não poderá exceder a 30% do valor global do contrato.').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_97_1,'Anexo I – item 7.4','7.4. O total das multas aplicadas não poderá exceder a 30% do valor global do contrato.').
clause_of(et405_2024_norm_97_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_97_1,et_ocs_405_2024,paragraphs([97])).
et_provenance_page(et405_2024_norm_97_1,et_ocs_405_2024,pages([33])).
document_unit_parent(et405_2024_norm_97_1,et405_2024_item_97).
et_clause_scope(et405_2024_norm_97_1,general).
et_legal_relation(et405_2024_norm_97_1,immunity,amm_tecnologia_e_servicos_de_informatica_sa,be_protected_by_total_fine_cap,if_fines_applied,general).
et_action_target(et405_2024_norm_97_1,be_protected_by_total_fine_cap,contractual_penalties).
instance_of(lm_et405_2024_norm_97_1,immunity).
instance_of(lm_et405_2024_norm_97_1,hsp_entitlement).
legal_moment_source(lm_et405_2024_norm_97_1,et405_2024_norm_97_1).
legal_moment_bearer(lm_et405_2024_norm_97_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_97_1,be_protected_by_total_fine_cap).
legal_moment_condition(lm_et405_2024_norm_97_1,if_fines_applied).
legal_moment_part_of_agreement(lm_et405_2024_norm_97_1,contrato_ocs_405_2024).
et_source_item(et_ocs_405_2024,98,'7.5').
et_source_paragraph(et_ocs_405_2024,98,'7.5. A aplicação das sanções previstas não impede a extinção do Contrato pelo BNDES nas hipóteses legalmente previstas e conforme estabelecido naquele instrumento.').
et_source_location(et_ocs_405_2024,98,pages([34])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_98,'Anexo I – item 7.5','7.5. A aplicação das sanções previstas não impede a extinção do Contrato pelo BNDES nas hipóteses legalmente previstas e conforme estabelecido naquele instrumento.').
clause_of(et405_2024_item_98,contrato_ocs_405_2024).
et_provenance(et405_2024_item_98,et_ocs_405_2024,paragraphs([98])).
et_provenance_page(et405_2024_item_98,et_ocs_405_2024,pages([34])).
et_specification(et_ocs_405_2024,98,contract,documented_item,'7.5. A aplicação das sanções previstas não impede a extinção do Contrato pelo BNDES nas hipóteses legalmente previstas e conforme estabelecido naquele instrumento.').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_98_1,'Anexo I – item 7.5','7.5. A aplicação das sanções previstas não impede a extinção do Contrato pelo BNDES nas hipóteses legalmente previstas e conforme estabelecido naquele instrumento.').
clause_of(et405_2024_norm_98_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_98_1,et_ocs_405_2024,paragraphs([98])).
et_provenance_page(et405_2024_norm_98_1,et_ocs_405_2024,pages([34])).
document_unit_parent(et405_2024_norm_98_1,et405_2024_item_98).
et_clause_scope(et405_2024_norm_98_1,general).
et_legal_relation(et405_2024_norm_98_1,power,banco_nacional_de_desenvolvimento_economico_e_social_bndes,terminate_contract,if_legally_provided_hypothesis,general).
et_action_target(et405_2024_norm_98_1,terminate_contract,contract).
instance_of(lm_et405_2024_norm_98_1,power).
instance_of(lm_et405_2024_norm_98_1,sc_entitlement).
legal_moment_source(lm_et405_2024_norm_98_1,et405_2024_norm_98_1).
legal_moment_bearer(lm_et405_2024_norm_98_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_et405_2024_norm_98_1,terminate_contract).
legal_moment_condition(lm_et405_2024_norm_98_1,if_legally_provided_hypothesis).
legal_moment_part_of_agreement(lm_et405_2024_norm_98_1,contrato_ocs_405_2024).
et_source_item(et_ocs_405_2024,99,'8').
et_source_paragraph(et_ocs_405_2024,99,'8. REAJUSTE').
et_source_location(et_ocs_405_2024,99,pages([34])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_99,'Anexo I – item 8','8. REAJUSTE').
clause_of(et405_2024_item_99,contrato_ocs_405_2024).
et_provenance(et405_2024_item_99,et_ocs_405_2024,paragraphs([99])).
et_provenance_page(et405_2024_item_99,et_ocs_405_2024,pages([34])).
et_specification(et_ocs_405_2024,99,contracted_object,documented_item,'8. REAJUSTE').
et_source_item(et_ocs_405_2024,100,'8.1').
et_source_paragraph(et_ocs_405_2024,100,'8.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI.').
et_source_location(et_ocs_405_2024,100,pages([34])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_100,'Anexo I – item 8.1','8.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI.').
clause_of(et405_2024_item_100,contrato_ocs_405_2024).
et_provenance(et405_2024_item_100,et_ocs_405_2024,paragraphs([100])).
et_provenance_page(et405_2024_item_100,et_ocs_405_2024,pages([34])).
et_specification(et_ocs_405_2024,100,contracted_object,documented_item,'8.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI.').
et_source_item(et_ocs_405_2024,101,'9').
et_source_paragraph(et_ocs_405_2024,101,'9. DOCUMENTAÇÃO PARA ACEITAÇÃO DA PROPOSTA DE PREÇO').
et_source_location(et_ocs_405_2024,101,pages([34])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_101,'Anexo I – item 9','9. DOCUMENTAÇÃO PARA ACEITAÇÃO DA PROPOSTA DE PREÇO').
clause_of(et405_2024_item_101,contrato_ocs_405_2024).
et_provenance(et405_2024_item_101,et_ocs_405_2024,paragraphs([101])).
et_provenance_page(et405_2024_item_101,et_ocs_405_2024,pages([34])).
et_specification(et_ocs_405_2024,101,contracted_object,documented_item,'9. DOCUMENTAÇÃO PARA ACEITAÇÃO DA PROPOSTA DE PREÇO').
et_source_item(et_ocs_405_2024,102,'9.1').
et_source_paragraph(et_ocs_405_2024,102,'9.1. Os Licitantes deverão apresentar Planilha de Preços, observando o modelo a seguir, contendo valores unitários e totais. Valor Tipo de Subscrição Unidade Quantidade Anual Valor Anual Unitário VMware vSphere Núcleo (C) = 2.464 x 2.464 (A) Foundation (VVF) (Core) (A) VMware Live VM 500 (B) (D) = 500 x (B) Recovery Add-On protegida Valor Global (36 meses) 3x(C) + 3x(D)').
et_source_location(et_ocs_405_2024,102,pages([34])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_102,'Anexo I – item 9.1','9.1. Os Licitantes deverão apresentar Planilha de Preços, observando o modelo a seguir, contendo valores unitários e totais. Valor Tipo de Subscrição Unidade Quantidade Anual Valor Anual Unitário VMware vSphere Núcleo (C) = 2.464 x 2.464 (A) Foundation (VVF) (Core) (A) VMware Live VM 500 (B) (D) = 500 x (B) Recovery Add-On protegida Valor Global (36 meses) 3x(C) + 3x(D)').
clause_of(et405_2024_item_102,contrato_ocs_405_2024).
et_provenance(et405_2024_item_102,et_ocs_405_2024,paragraphs([102])).
et_provenance_page(et405_2024_item_102,et_ocs_405_2024,pages([34])).
et_specification(et_ocs_405_2024,102,contracted_object,documented_item,'9.1. Os Licitantes deverão apresentar Planilha de Preços, observando o modelo a seguir, contendo valores unitários e totais. Valor Tipo de Subscrição Unidade Quantidade Anual Valor Anual Unitário VMware vSphere Núcleo (C) = 2.464 x 2.464 (A) Foundation (VVF) (Core) (A) VMware Live VM 500 (B) (D) = 500 x (B) Recovery Add-On protegida Valor Global (36 meses) 3x(C) + 3x(D)').
et_source_item(et_ocs_405_2024,103,'9.2').
et_source_paragraph(et_ocs_405_2024,103,'9.2. Nos preços cotados devem estar incluídas todas as despesas com encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis, necessários ao integral cumprimento do objeto contratado.').
et_source_location(et_ocs_405_2024,103,pages([34])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_103,'Anexo I – item 9.2','9.2. Nos preços cotados devem estar incluídas todas as despesas com encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis, necessários ao integral cumprimento do objeto contratado.').
clause_of(et405_2024_item_103,contrato_ocs_405_2024).
et_provenance(et405_2024_item_103,et_ocs_405_2024,paragraphs([103])).
et_provenance_page(et405_2024_item_103,et_ocs_405_2024,pages([34])).
et_specification(et_ocs_405_2024,103,contracted_object,documented_item,'9.2. Nos preços cotados devem estar incluídas todas as despesas com encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis, necessários ao integral cumprimento do objeto contratado.').
et_source_item(et_ocs_405_2024,104,'9.3').
et_source_paragraph(et_ocs_405_2024,104,'9.3. Caso a LICITANTE VENCEDORA não seja o próprio fabricante da solução, deverá ser apresentada declaração da própria LICITANTE de que está autorizada pelo fabricante para comercializar as subscrições da solução integrante do objeto destas Especificações Técnicas, e de que não obteve vantagens comerciais junto ao fabricante (registro de oportunidade).').
et_source_location(et_ocs_405_2024,104,pages([34])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_104,'Anexo I – item 9.3','9.3. Caso a LICITANTE VENCEDORA não seja o próprio fabricante da solução, deverá ser apresentada declaração da própria LICITANTE de que está autorizada pelo fabricante para comercializar as subscrições da solução integrante do objeto destas Especificações Técnicas, e de que não obteve vantagens comerciais junto ao fabricante (registro de oportunidade).').
clause_of(et405_2024_item_104,contrato_ocs_405_2024).
et_provenance(et405_2024_item_104,et_ocs_405_2024,paragraphs([104])).
et_provenance_page(et405_2024_item_104,et_ocs_405_2024,pages([34])).
et_specification(et_ocs_405_2024,104,contracted_object,documented_item,'9.3. Caso a LICITANTE VENCEDORA não seja o próprio fabricante da solução, deverá ser apresentada declaração da própria LICITANTE de que está autorizada pelo fabricante para comercializar as subscrições da solução integrante do objeto destas Especificações Técnicas, e de que não obteve vantagens comerciais junto ao fabricante (registro de oportunidade).').
et_source_item(et_ocs_405_2024,105,'10').
et_source_paragraph(et_ocs_405_2024,105,'10. VALOR ESTIMADO DA LICITAÇÃO').
et_source_location(et_ocs_405_2024,105,pages([34])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_105,'Anexo I – item 10','10. VALOR ESTIMADO DA LICITAÇÃO').
clause_of(et405_2024_item_105,contrato_ocs_405_2024).
et_provenance(et405_2024_item_105,et_ocs_405_2024,paragraphs([105])).
et_provenance_page(et405_2024_item_105,et_ocs_405_2024,pages([34])).
et_specification(et_ocs_405_2024,105,contracted_object,documented_item,'10. VALOR ESTIMADO DA LICITAÇÃO').
et_source_item(et_ocs_405_2024,106,'10.1').
et_source_paragraph(et_ocs_405_2024,106,'10.1. O valor global máximo estimado para a contratação é de até R$ 8.251.173,30 (oito milhões, duzentos e cinquenta e um mil, cento e setenta e três reais e trinta centavos) para o período de 3 anos, sendo respeitados os seguintes valores unitários anuais máximos, respectivamente, para o VVF e o Live Recovery: Estimativa Contrato BNDES Valor Unitário Estimativa Quantidade Valor Anual Anual VVF R$ 768,65 2464 R$ 1.893.953,60 Live Recovery R$ 1.712,88 500 R$ 856.437,50 Total TOTAL 3 ANOS R$ 8.251.173,30').
et_source_location(et_ocs_405_2024,106,pages([34,35])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_106,'Anexo I – item 10.1','10.1. O valor global máximo estimado para a contratação é de até R$ 8.251.173,30 (oito milhões, duzentos e cinquenta e um mil, cento e setenta e três reais e trinta centavos) para o período de 3 anos, sendo respeitados os seguintes valores unitários anuais máximos, respectivamente, para o VVF e o Live Recovery: Estimativa Contrato BNDES Valor Unitário Estimativa Quantidade Valor Anual Anual VVF R$ 768,65 2464 R$ 1.893.953,60 Live Recovery R$ 1.712,88 500 R$ 856.437,50 Total TOTAL 3 ANOS R$ 8.251.173,30').
clause_of(et405_2024_item_106,contrato_ocs_405_2024).
et_provenance(et405_2024_item_106,et_ocs_405_2024,paragraphs([106])).
et_provenance_page(et405_2024_item_106,et_ocs_405_2024,pages([34,35])).
et_tender_requirement(et_ocs_405_2024,106,'10.1. O valor global máximo estimado para a contratação é de até R$ 8.251.173,30 (oito milhões, duzentos e cinquenta e um mil, cento e setenta e três reais e trinta centavos) para o período de 3 anos, sendo respeitados os seguintes valores unitários anuais máximos, respectivamente, para o VVF e o Live Recovery: Estimativa Contrato BNDES Valor Unitário Estimativa Quantidade Valor Anual Anual VVF R$ 768,65 2464 R$ 1.893.953,60 Live Recovery R$ 1.712,88 500 R$ 856.437,50 Total TOTAL 3 ANOS R$ 8.251.173,30').
et_source_item(et_ocs_405_2024,107,'11').
et_source_paragraph(et_ocs_405_2024,107,'11. GARANTIA CONTRATUAL').
et_source_location(et_ocs_405_2024,107,pages([35])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_107,'Anexo I – item 11','11. GARANTIA CONTRATUAL').
clause_of(et405_2024_item_107,contrato_ocs_405_2024).
et_provenance(et405_2024_item_107,et_ocs_405_2024,paragraphs([107])).
et_provenance_page(et405_2024_item_107,et_ocs_405_2024,pages([35])).
et_specification(et_ocs_405_2024,107,contracted_object,documented_item,'11. GARANTIA CONTRATUAL').
et_source_item(et_ocs_405_2024,108,'11.1').
et_source_paragraph(et_ocs_405_2024,108,'11.1. A LICITANTE vencedora deverá prestar garantia contratual no valor equivalente a 5% (cinco por cento) sobre o valor do Contrato, na modalidade que vier a escolher, dentre as previstas no parágrafo primeiro do artigo 70, da Lei nº 13.303/2016, no prazo máximo de até 10 (dez) dias úteis, prorrogável por igual período, a critério do BNDES, contado a partir da convocação do BNDES.').
et_source_location(et_ocs_405_2024,108,pages([35])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_108,'Anexo I – item 11.1','11.1. A LICITANTE vencedora deverá prestar garantia contratual no valor equivalente a 5% (cinco por cento) sobre o valor do Contrato, na modalidade que vier a escolher, dentre as previstas no parágrafo primeiro do artigo 70, da Lei nº 13.303/2016, no prazo máximo de até 10 (dez) dias úteis, prorrogável por igual período, a critério do BNDES, contado a partir da convocação do BNDES.').
clause_of(et405_2024_item_108,contrato_ocs_405_2024).
et_provenance(et405_2024_item_108,et_ocs_405_2024,paragraphs([108])).
et_provenance_page(et405_2024_item_108,et_ocs_405_2024,pages([35])).
et_specification(et_ocs_405_2024,108,contractual_guarantee,documented_item,'11.1. A LICITANTE vencedora deverá prestar garantia contratual no valor equivalente a 5% (cinco por cento) sobre o valor do Contrato, na modalidade que vier a escolher, dentre as previstas no parágrafo primeiro do artigo 70, da Lei nº 13.303/2016, no prazo máximo de até 10 (dez) dias úteis, prorrogável por igual período, a critério do BNDES, contado a partir da convocação do BNDES.').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_108_1,'Anexo I – item 11.1','11.1. A LICITANTE vencedora deverá prestar garantia contratual no valor equivalente a 5% (cinco por cento) sobre o valor do Contrato, na modalidade que vier a escolher, dentre as previstas no parágrafo primeiro do artigo 70, da Lei nº 13.303/2016, no prazo máximo de até 10 (dez) dias úteis, prorrogável por igual período, a critério do BNDES, contado a partir da convocação do BNDES.').
clause_of(et405_2024_norm_108_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_108_1,et_ocs_405_2024,paragraphs([108])).
et_provenance_page(et405_2024_norm_108_1,et_ocs_405_2024,pages([35])).
document_unit_parent(et405_2024_norm_108_1,et405_2024_item_108).
et_clause_scope(et405_2024_norm_108_1,general).
et_legal_relation(et405_2024_norm_108_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_contractual_guarantee,within_ten_working_days_after_summons,general).
et_action_target(et405_2024_norm_108_1,provide_contractual_guarantee,contractual_guarantee).
instance_of(lm_et405_2024_norm_108_1,duty_to_act).
instance_of(lm_et405_2024_norm_108_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_108_1,et405_2024_norm_108_1).
legal_moment_bearer(lm_et405_2024_norm_108_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_108_1,provide_contractual_guarantee).
legal_moment_condition(lm_et405_2024_norm_108_1,within_ten_working_days_after_summons).
legal_moment_part_of_agreement(lm_et405_2024_norm_108_1,contrato_ocs_405_2024).
et_source_item(et_ocs_405_2024,109,'12').
et_source_paragraph(et_ocs_405_2024,109,'12. OBRIGAÇÕES ESPECIAIS DA CONTRATADA').
et_source_location(et_ocs_405_2024,109,pages([35])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_109,'Anexo I – item 12','12. OBRIGAÇÕES ESPECIAIS DA CONTRATADA').
clause_of(et405_2024_item_109,contrato_ocs_405_2024).
et_provenance(et405_2024_item_109,et_ocs_405_2024,paragraphs([109])).
et_provenance_page(et405_2024_item_109,et_ocs_405_2024,pages([35])).
et_specification(et_ocs_405_2024,109,contracted_object,documented_item,'12. OBRIGAÇÕES ESPECIAIS DA CONTRATADA').
et_source_item(et_ocs_405_2024,110,'12.1').
et_source_paragraph(et_ocs_405_2024,110,'12.1. Além das demais obrigações estipuladas no Contrato ou estabelecidas em lei, constituem, ainda, obrigações da Contratada:').
et_source_location(et_ocs_405_2024,110,pages([35])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_110,'Anexo I – item 12.1','12.1. Além das demais obrigações estipuladas no Contrato ou estabelecidas em lei, constituem, ainda, obrigações da Contratada:').
clause_of(et405_2024_item_110,contrato_ocs_405_2024).
et_provenance(et405_2024_item_110,et_ocs_405_2024,paragraphs([110])).
et_provenance_page(et405_2024_item_110,et_ocs_405_2024,pages([35])).
et_specification(et_ocs_405_2024,110,contracted_object,documented_item,'12.1. Além das demais obrigações estipuladas no Contrato ou estabelecidas em lei, constituem, ainda, obrigações da Contratada:').
et_source_item(et_ocs_405_2024,111,'12.1.1').
et_source_paragraph(et_ocs_405_2024,111,'12.1.1. Informar, em até 10 (dez) dias úteis após a convocação do BNDES, o número de telefone com tarifação reversa (tipo 0800) para abertura de chamados referentes ao suporte técnico e atualização.').
et_source_location(et_ocs_405_2024,111,pages([35])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_111,'Anexo I – item 12.1.1','12.1.1. Informar, em até 10 (dez) dias úteis após a convocação do BNDES, o número de telefone com tarifação reversa (tipo 0800) para abertura de chamados referentes ao suporte técnico e atualização.').
clause_of(et405_2024_item_111,contrato_ocs_405_2024).
et_provenance(et405_2024_item_111,et_ocs_405_2024,paragraphs([111])).
et_provenance_page(et405_2024_item_111,et_ocs_405_2024,pages([35])).
et_specification(et_ocs_405_2024,111,technical_support_channels,documented_item,'12.1.1. Informar, em até 10 (dez) dias úteis após a convocação do BNDES, o número de telefone com tarifação reversa (tipo 0800) para abertura de chamados referentes ao suporte técnico e atualização.').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_111_1,'Anexo I – item 12.1.1','12.1.1. Informar, em até 10 (dez) dias úteis após a convocação do BNDES, o número de telefone com tarifação reversa (tipo 0800) para abertura de chamados referentes ao suporte técnico e atualização.').
clause_of(et405_2024_norm_111_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_111_1,et_ocs_405_2024,paragraphs([111])).
et_provenance_page(et405_2024_norm_111_1,et_ocs_405_2024,pages([35])).
document_unit_parent(et405_2024_norm_111_1,et405_2024_item_111).
et_clause_scope(et405_2024_norm_111_1,general).
et_legal_relation(et405_2024_norm_111_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,inform_toll_free_support_number,within_ten_working_days_after_summons,general).
et_action_target(et405_2024_norm_111_1,inform_toll_free_support_number,technical_support_channels).
instance_of(lm_et405_2024_norm_111_1,duty_to_act).
instance_of(lm_et405_2024_norm_111_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_111_1,et405_2024_norm_111_1).
legal_moment_bearer(lm_et405_2024_norm_111_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_111_1,inform_toll_free_support_number).
legal_moment_condition(lm_et405_2024_norm_111_1,within_ten_working_days_after_summons).
legal_moment_part_of_agreement(lm_et405_2024_norm_111_1,contrato_ocs_405_2024).
et_source_item(et_ocs_405_2024,112,'12.1.2').
et_source_paragraph(et_ocs_405_2024,112,'12.1.2. Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, não podendo, em qualquer hipótese, transferir a outras empresas a responsabilidade por problemas ocorridos na execução do serviço.').
et_source_location(et_ocs_405_2024,112,pages([35])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_112,'Anexo I – item 12.1.2','12.1.2. Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, não podendo, em qualquer hipótese, transferir a outras empresas a responsabilidade por problemas ocorridos na execução do serviço.').
clause_of(et405_2024_item_112,contrato_ocs_405_2024).
et_provenance(et405_2024_item_112,et_ocs_405_2024,paragraphs([112])).
et_provenance_page(et405_2024_item_112,et_ocs_405_2024,pages([35])).
et_specification(et_ocs_405_2024,112,contracted_scope,documented_item,'12.1.2. Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, não podendo, em qualquer hipótese, transferir a outras empresas a responsabilidade por problemas ocorridos na execução do serviço.').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_112_1,'Anexo I – item 12.1.2','12.1.2. Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, não podendo, em qualquer hipótese, transferir a outras empresas a responsabilidade por problemas ocorridos na execução do serviço.').
clause_of(et405_2024_norm_112_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_112_1,et_ocs_405_2024,paragraphs([112])).
et_provenance_page(et405_2024_norm_112_1,et_ocs_405_2024,pages([35])).
document_unit_parent(et405_2024_norm_112_1,et405_2024_item_112).
et_clause_scope(et405_2024_norm_112_1,general).
et_legal_relation(et405_2024_norm_112_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,assume_technical_and_administrative_responsibility,none,general).
et_action_target(et405_2024_norm_112_1,assume_technical_and_administrative_responsibility,contracted_scope).
instance_of(lm_et405_2024_norm_112_1,duty_to_act).
instance_of(lm_et405_2024_norm_112_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_112_1,et405_2024_norm_112_1).
legal_moment_bearer(lm_et405_2024_norm_112_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_112_1,assume_technical_and_administrative_responsibility).
legal_moment_condition(lm_et405_2024_norm_112_1,none).
legal_moment_part_of_agreement(lm_et405_2024_norm_112_1,contrato_ocs_405_2024).
legal_relation_instance(et405_2024_norm_112_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,assume_technical_and_administrative_responsibility).
et_source_item(et_ocs_405_2024,113,'12.1.3').
et_source_paragraph(et_ocs_405_2024,113,'12.1.3. Indicar um profissional para a função de preposto da CONTRATADA, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais, e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES.').
et_source_location(et_ocs_405_2024,113,pages([35])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_113,'Anexo I – item 12.1.3','12.1.3. Indicar um profissional para a função de preposto da CONTRATADA, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais, e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES.').
clause_of(et405_2024_item_113,contrato_ocs_405_2024).
et_provenance(et405_2024_item_113,et_ocs_405_2024,paragraphs([113])).
et_provenance_page(et405_2024_item_113,et_ocs_405_2024,pages([35])).
et_specification(et_ocs_405_2024,113,contract_management,documented_item,'12.1.3. Indicar um profissional para a função de preposto da CONTRATADA, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais, e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES.').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_113_1,'Anexo I – item 12.1.3','12.1.3. Indicar um profissional para a função de preposto da CONTRATADA, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais, e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES.').
clause_of(et405_2024_norm_113_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_113_1,et_ocs_405_2024,paragraphs([113])).
et_provenance_page(et405_2024_norm_113_1,et_ocs_405_2024,pages([35])).
document_unit_parent(et405_2024_norm_113_1,et405_2024_item_113).
et_clause_scope(et405_2024_norm_113_1,general).
et_legal_relation(et405_2024_norm_113_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,appoint_contract_representative,none,general).
et_action_target(et405_2024_norm_113_1,appoint_contract_representative,contract_management).
instance_of(lm_et405_2024_norm_113_1,duty_to_act).
instance_of(lm_et405_2024_norm_113_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_113_1,et405_2024_norm_113_1).
legal_moment_bearer(lm_et405_2024_norm_113_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_113_1,appoint_contract_representative).
legal_moment_condition(lm_et405_2024_norm_113_1,none).
legal_moment_part_of_agreement(lm_et405_2024_norm_113_1,contrato_ocs_405_2024).
legal_relation_instance(et405_2024_norm_113_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,appoint_contract_representative).
contract_clause(contrato_ocs_405_2024,et405_2024_norm_113_2,'Anexo I – item 12.1.3','12.1.3. Indicar um profissional para a função de preposto da CONTRATADA, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais, e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES.').
clause_of(et405_2024_norm_113_2,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_113_2,et_ocs_405_2024,paragraphs([113])).
et_provenance_page(et405_2024_norm_113_2,et_ocs_405_2024,pages([35])).
document_unit_parent(et405_2024_norm_113_2,et405_2024_item_113).
et_clause_scope(et405_2024_norm_113_2,general).
et_legal_relation(et405_2024_norm_113_2,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,attend_followup_meetings,if_customer_requests,general).
et_action_target(et405_2024_norm_113_2,attend_followup_meetings,contract_management).
instance_of(lm_et405_2024_norm_113_2,duty_to_act).
instance_of(lm_et405_2024_norm_113_2,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_113_2,et405_2024_norm_113_2).
legal_moment_bearer(lm_et405_2024_norm_113_2,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_113_2,attend_followup_meetings).
legal_moment_condition(lm_et405_2024_norm_113_2,if_customer_requests).
legal_moment_part_of_agreement(lm_et405_2024_norm_113_2,contrato_ocs_405_2024).
et_source_item(et_ocs_405_2024,114,'12.1.4').
et_source_paragraph(et_ocs_405_2024,114,'12.1.4. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, sendo vedada a divulgação das informações obtidas a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
et_source_location(et_ocs_405_2024,114,pages([35])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_114,'Anexo I – item 12.1.4','12.1.4. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, sendo vedada a divulgação das informações obtidas a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
clause_of(et405_2024_item_114,contrato_ocs_405_2024).
et_provenance(et405_2024_item_114,et_ocs_405_2024,paragraphs([114])).
et_provenance_page(et405_2024_item_114,et_ocs_405_2024,pages([35])).
et_specification(et_ocs_405_2024,114,nonpublic_information_obtained,documented_item,'12.1.4. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, sendo vedada a divulgação das informações obtidas a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_114_1,'Anexo I – item 12.1.4','12.1.4. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, sendo vedada a divulgação das informações obtidas a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
clause_of(et405_2024_norm_114_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_114_1,et_ocs_405_2024,paragraphs([114])).
et_provenance_page(et405_2024_norm_114_1,et_ocs_405_2024,pages([35])).
document_unit_parent(et405_2024_norm_114_1,et405_2024_item_114).
et_clause_scope(et405_2024_norm_114_1,general).
et_legal_relation(et405_2024_norm_114_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,maintain_confidentiality_of_nonpublic_information_obtained,if_information_obtained_in_contract_execution,general).
et_action_target(et405_2024_norm_114_1,maintain_confidentiality_of_nonpublic_information_obtained,nonpublic_information_obtained).
instance_of(lm_et405_2024_norm_114_1,duty_to_act).
instance_of(lm_et405_2024_norm_114_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_114_1,et405_2024_norm_114_1).
legal_moment_bearer(lm_et405_2024_norm_114_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_114_1,maintain_confidentiality_of_nonpublic_information_obtained).
legal_moment_condition(lm_et405_2024_norm_114_1,if_information_obtained_in_contract_execution).
legal_moment_part_of_agreement(lm_et405_2024_norm_114_1,contrato_ocs_405_2024).
et_source_item(et_ocs_405_2024,115,'12.1.5').
et_source_paragraph(et_ocs_405_2024,115,'12.1.5. Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade – Modelo A (Representante), cuja minuta é apresentada no Edital, assinado por seus representantes legais;').
et_source_location(et_ocs_405_2024,115,pages([36])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_115,'Anexo I – item 12.1.5','12.1.5. Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade – Modelo A (Representante), cuja minuta é apresentada no Edital, assinado por seus representantes legais;').
clause_of(et405_2024_item_115,contrato_ocs_405_2024).
et_provenance(et405_2024_item_115,et_ocs_405_2024,paragraphs([115])).
et_provenance_page(et405_2024_item_115,et_ocs_405_2024,pages([36])).
et_specification(et_ocs_405_2024,115,representative_confidentiality_term,documented_item,'12.1.5. Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade – Modelo A (Representante), cuja minuta é apresentada no Edital, assinado por seus representantes legais;').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_115_1,'Anexo I – item 12.1.5','12.1.5. Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade – Modelo A (Representante), cuja minuta é apresentada no Edital, assinado por seus representantes legais;').
clause_of(et405_2024_norm_115_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_115_1,et_ocs_405_2024,paragraphs([115])).
et_provenance_page(et405_2024_norm_115_1,et_ocs_405_2024,pages([36])).
document_unit_parent(et405_2024_norm_115_1,et405_2024_item_115).
et_clause_scope(et405_2024_norm_115_1,general).
et_legal_relation(et405_2024_norm_115_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,present_signed_representative_confidentiality_term,before_service_start,general).
et_action_target(et405_2024_norm_115_1,present_signed_representative_confidentiality_term,representative_confidentiality_term).
instance_of(lm_et405_2024_norm_115_1,duty_to_act).
instance_of(lm_et405_2024_norm_115_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_115_1,et405_2024_norm_115_1).
legal_moment_bearer(lm_et405_2024_norm_115_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_115_1,present_signed_representative_confidentiality_term).
legal_moment_condition(lm_et405_2024_norm_115_1,before_service_start).
legal_moment_part_of_agreement(lm_et405_2024_norm_115_1,contrato_ocs_405_2024).
et_source_item(et_ocs_405_2024,116,'12.1.6').
et_source_paragraph(et_ocs_405_2024,116,'12.1.6. Apresentar, antes do início da prestação dos serviços e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade – Modelo B (Profissionais), cuja minuta é apresentada no Edital, assinado pelos profissionais;').
et_source_location(et_ocs_405_2024,116,pages([36])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_116,'Anexo I – item 12.1.6','12.1.6. Apresentar, antes do início da prestação dos serviços e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade – Modelo B (Profissionais), cuja minuta é apresentada no Edital, assinado pelos profissionais;').
clause_of(et405_2024_item_116,contrato_ocs_405_2024).
et_provenance(et405_2024_item_116,et_ocs_405_2024,paragraphs([116])).
et_provenance_page(et405_2024_item_116,et_ocs_405_2024,pages([36])).
et_specification(et_ocs_405_2024,116,staff_confidentiality_terms,documented_item,'12.1.6. Apresentar, antes do início da prestação dos serviços e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade – Modelo B (Profissionais), cuja minuta é apresentada no Edital, assinado pelos profissionais;').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_116_1,'Anexo I – item 12.1.6','12.1.6. Apresentar, antes do início da prestação dos serviços e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade – Modelo B (Profissionais), cuja minuta é apresentada no Edital, assinado pelos profissionais;').
clause_of(et405_2024_norm_116_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_116_1,et_ocs_405_2024,paragraphs([116])).
et_provenance_page(et405_2024_norm_116_1,et_ocs_405_2024,pages([36])).
document_unit_parent(et405_2024_norm_116_1,et405_2024_item_116).
et_clause_scope(et405_2024_norm_116_1,general).
et_legal_relation(et405_2024_norm_116_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,present_signed_staff_confidentiality_terms,before_service_start_and_each_new_staff_member,general).
et_action_target(et405_2024_norm_116_1,present_signed_staff_confidentiality_terms,staff_confidentiality_terms).
instance_of(lm_et405_2024_norm_116_1,duty_to_act).
instance_of(lm_et405_2024_norm_116_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_116_1,et405_2024_norm_116_1).
legal_moment_bearer(lm_et405_2024_norm_116_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_116_1,present_signed_staff_confidentiality_terms).
legal_moment_condition(lm_et405_2024_norm_116_1,before_service_start_and_each_new_staff_member).
legal_moment_part_of_agreement(lm_et405_2024_norm_116_1,contrato_ocs_405_2024).
et_source_item(et_ocs_405_2024,117,'12.1.7').
et_source_paragraph(et_ocs_405_2024,117,'12.1.7. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior desta Cláusula;').
et_source_location(et_ocs_405_2024,117,pages([36])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_117,'Anexo I – item 12.1.7','12.1.7. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior desta Cláusula;').
clause_of(et405_2024_item_117,contrato_ocs_405_2024).
et_provenance(et405_2024_item_117,et_ocs_405_2024,paragraphs([117])).
et_provenance_page(et405_2024_item_117,et_ocs_405_2024,pages([36])).
et_specification(et_ocs_405_2024,117,activities_under_provider_control,documented_item,'12.1.7. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior desta Cláusula;').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_117_1,'Anexo I – item 12.1.7','12.1.7. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior desta Cláusula;').
clause_of(et405_2024_norm_117_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_117_1,et_ocs_405_2024,paragraphs([117])).
et_provenance_page(et405_2024_norm_117_1,et_ocs_405_2024,pages([36])).
document_unit_parent(et405_2024_norm_117_1,et405_2024_item_117).
et_clause_scope(et405_2024_norm_117_1,general).
et_legal_relation(et405_2024_norm_117_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,adopt_security_measures_for_confidentiality,none,general).
et_action_target(et405_2024_norm_117_1,adopt_security_measures_for_confidentiality,activities_under_provider_control).
instance_of(lm_et405_2024_norm_117_1,duty_to_act).
instance_of(lm_et405_2024_norm_117_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_117_1,et405_2024_norm_117_1).
legal_moment_bearer(lm_et405_2024_norm_117_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_117_1,adopt_security_measures_for_confidentiality).
legal_moment_condition(lm_et405_2024_norm_117_1,none).
legal_moment_part_of_agreement(lm_et405_2024_norm_117_1,contrato_ocs_405_2024).
legal_relation_instance(et405_2024_norm_117_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,adopt_security_measures_for_confidentiality).
et_source_item(et_ocs_405_2024,118,'12.1.8').
et_source_paragraph(et_ocs_405_2024,118,'12.1.8. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES;').
et_source_location(et_ocs_405_2024,118,pages([36])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_118,'Anexo I – item 12.1.8','12.1.8. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES;').
clause_of(et405_2024_item_118,contrato_ocs_405_2024).
et_provenance(et405_2024_item_118,et_ocs_405_2024,paragraphs([118])).
et_provenance_page(et405_2024_item_118,et_ocs_405_2024,pages([36])).
et_specification(et_ocs_405_2024,118,contracted_scope,documented_item,'12.1.8. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES;').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_118_1,'Anexo I – item 12.1.8','12.1.8. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES;').
clause_of(et405_2024_norm_118_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_118_1,et_ocs_405_2024,paragraphs([118])).
et_provenance_page(et405_2024_norm_118_1,et_ocs_405_2024,pages([36])).
document_unit_parent(et405_2024_norm_118_1,et405_2024_item_118).
et_clause_scope(et405_2024_norm_118_1,general).
et_legal_relation(et405_2024_norm_118_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,provide_requested_clarifications,if_requested,general).
et_action_target(et405_2024_norm_118_1,provide_requested_clarifications,contracted_scope).
instance_of(lm_et405_2024_norm_118_1,duty_to_act).
instance_of(lm_et405_2024_norm_118_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_118_1,et405_2024_norm_118_1).
legal_moment_bearer(lm_et405_2024_norm_118_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_118_1,provide_requested_clarifications).
legal_moment_condition(lm_et405_2024_norm_118_1,if_requested).
legal_moment_part_of_agreement(lm_et405_2024_norm_118_1,contrato_ocs_405_2024).
et_source_item(et_ocs_405_2024,119,'12.1.9').
et_source_paragraph(et_ocs_405_2024,119,'12.1.9. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado;').
et_source_location(et_ocs_405_2024,119,pages([36])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_119,'Anexo I – item 12.1.9','12.1.9. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado;').
clause_of(et405_2024_item_119,contrato_ocs_405_2024).
et_provenance(et405_2024_item_119,et_ocs_405_2024,paragraphs([119])).
et_provenance_page(et405_2024_item_119,et_ocs_405_2024,pages([36])).
et_specification(et_ocs_405_2024,119,contract_execution,documented_item,'12.1.9. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado;').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_119_1,'Anexo I – item 12.1.9','12.1.9. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado;').
clause_of(et405_2024_norm_119_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_119_1,et_ocs_405_2024,paragraphs([119])).
et_provenance_page(et405_2024_norm_119_1,et_ocs_405_2024,pages([36])).
document_unit_parent(et405_2024_norm_119_1,et405_2024_item_119).
et_clause_scope(et405_2024_norm_119_1,general).
et_legal_relation(et405_2024_norm_119_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,accept_customer_contract_inspection,none,general).
et_action_target(et405_2024_norm_119_1,accept_customer_contract_inspection,contract_execution).
instance_of(lm_et405_2024_norm_119_1,duty_to_act).
instance_of(lm_et405_2024_norm_119_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_119_1,et405_2024_norm_119_1).
legal_moment_bearer(lm_et405_2024_norm_119_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_119_1,accept_customer_contract_inspection).
legal_moment_condition(lm_et405_2024_norm_119_1,none).
legal_moment_part_of_agreement(lm_et405_2024_norm_119_1,contrato_ocs_405_2024).
legal_relation_instance(et405_2024_norm_119_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,accept_customer_contract_inspection).
et_source_item(et_ocs_405_2024,120,'12.1.10').
et_source_paragraph(et_ocs_405_2024,120,'12.1.10. Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto contratado. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da CONTRATADA.').
et_source_location(et_ocs_405_2024,120,pages([36])).
contract_clause(contrato_ocs_405_2024,et405_2024_item_120,'Anexo I – item 12.1.10','12.1.10. Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto contratado. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da CONTRATADA.').
clause_of(et405_2024_item_120,contrato_ocs_405_2024).
et_provenance(et405_2024_item_120,et_ocs_405_2024,paragraphs([120])).
et_provenance_page(et405_2024_item_120,et_ocs_405_2024,pages([36])).
et_specification(et_ocs_405_2024,120,contracted_services,documented_item,'12.1.10. Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto contratado. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da CONTRATADA.').
contract_clause(contrato_ocs_405_2024,et405_2024_norm_120_1,'Anexo I – item 12.1.10','12.1.10. Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto contratado. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da CONTRATADA.').
clause_of(et405_2024_norm_120_1,contrato_ocs_405_2024).
et_provenance(et405_2024_norm_120_1,et_ocs_405_2024,paragraphs([120])).
et_provenance_page(et405_2024_norm_120_1,et_ocs_405_2024,pages([36])).
document_unit_parent(et405_2024_norm_120_1,et405_2024_item_120).
et_clause_scope(et405_2024_norm_120_1,general).
et_legal_relation(et405_2024_norm_120_1,subjection,amm_tecnologia_e_servicos_de_informatica_sa,be_liable_for_proven_damage,if_provider_fault_or_intent,general).
et_action_target(et405_2024_norm_120_1,be_liable_for_proven_damage,contracted_services).
instance_of(lm_et405_2024_norm_120_1,subjection).
instance_of(lm_et405_2024_norm_120_1,hsp_burden_or_lack).
legal_moment_source(lm_et405_2024_norm_120_1,et405_2024_norm_120_1).
legal_moment_bearer(lm_et405_2024_norm_120_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_et405_2024_norm_120_1,be_liable_for_proven_damage).
legal_moment_condition(lm_et405_2024_norm_120_1,if_provider_fault_or_intent).
legal_moment_part_of_agreement(lm_et405_2024_norm_120_1,contrato_ocs_405_2024).
annex_source_unit(doc_ocs_405_2024,2,annex2_405_2024_page_37,[37],'ANEXO II – PROPOSTA').
annex_source_unit(doc_ocs_405_2024,2,annex2_405_2024_page_38,[38],'WZKWK^d KD Z / > K E K E /KE > ^ EsK>s/D EdK KEND/ K ^K / > ʹ E ^ WZ '' K > dZNE/ K EǑ ϮϳͬϮϬϮϰ DD d EK>K''/ ^ Zs/ K^ /E&KZD d/ ^ͬ ʹ EW:͗ Ϭϳ͘ϭϵϮ͘ϰϴϬͬϬϬϬϮͲϲϬ /ŶƐĐƌŝĕĆŽ ƐƚĂĚƵĂů͗ ϵϬϯϮϴϬϰϰͲϭϵ Ͳ /ŶƐĐƌŝĕĆŽ DƵŶŝĐŝƉĂů͗ ϭϬϱϵϲϳ ŶĚĞƌĞĕŽ͗ ǀĞŶŝĚĂ ůĂŵĞĚĂ ''ƌĂũĂƵ͕ ϭϮϵ ʹ ϭϮ Ǒ ĂŶĚĂƌ͕ ƐĂůĂƐ ϭϮϬϵ Ă ϭϮϭϮ Ͳ ĚŝİĐŝŽ DƵƌĂŶŽͲ ^şƟŽ ůƉŚĂǀŝůůĞ͕ ĞŶƚƌŽ /ŶĚƵƐƚƌŝĂů Ğ ŵƉƌĞƐĂƌŝĂů Ͳ &ŽŶĞ ϰϰ ϯϬϮϲͲϭϭϮϮ Ͳ W Ϭϲ͘ϰϱϰͲϬϱϬ Ͳ ĂƌƵĞƌŝ Ͳ ^ĆŽ WĂƵůŽ >ƵĐŝŽ ĂƐƐŝŶŝ ʹ ΛĂŵŵƚĞĐ͘ĐŽŵ͘ďƌ Ͳ dĞů͗ нϱϱ Z WZ ^ Ed Ed > '' > EŽŵĞ͗ ŶĚƌĠ >Ƶŝǌ ĚŽ EĂƐĐŝŵĞŶƚŽ ''ſĞƐ ĂƌŐŽ͗ ^ſĐŝŽͬƉƌŽƉƌŝĞƚĄƌŝŽ W&͗ Ͳ Z''͗ ͲŵĂŝů ŝŶƐƟƚƵĐŝŽŶĂů ΛĂŵŵƚĞĐ͘ĐŽŵ͘ďƌ ^d > /D EdK^ s/E h> K^ y h K KEdZ dh > DD d EK>K''/ ^ Zs/ K^ /E&KZD d/ ^ͬ ʹ EW:͗ Ϭϳ͘ϭϵϮ͘ϰϴϬͬϬϬϬϮͲϲϬ /ŶƐĐƌŝĕĆŽ ƐƚĂĚƵĂů͗ ϵϬϯϮϴϬϰϰͲϭϵ Ͳ /ŶƐĐƌŝĕĆŽ DƵŶŝĐŝƉĂů͗ ϭϬϱϵϲϳ ŶĚĞƌĞĕŽ͗ ǀĞŶŝĚĂ ůĂŵĞĚĂ ''ƌĂũĂƵ͕ ϭϮϵ ʹ ϭϮ Ǒ ĂŶĚĂƌ͕ ƐĂůĂƐ ϭϮϬϵ Ă ϭϮϭϮ Ͳ ĚŝİĐŝŽ DƵƌĂŶŽͲ ^şƟŽ ůƉŚĂǀŝůůĞ͕ ĞŶƚƌŽ /ŶĚƵƐƚƌŝĂů Ğ ŵƉƌĞƐĂƌŝĂů Ͳ &ŽŶĞ ϰϰ ϯϬϮϲͲϭϭϮϮ Ͳ W Ϭϲ͘ϰϱϰͲϬϱϬ Ͳ ĂƌƵĞƌŝ Ͳ ^ĆŽ WĂƵůŽ ƉƌĞƐĞŶƚĞ ƉƌŽƉŽƐƚĂ ƚĞŵ ĐŽŵŽ ŽďũĞƚŽ Ă ĂƋƵŝƐŝĕĆŽ ĚŽ ŝƚĞŵ ĂďĂŝǆŽ ĚŝƐĐƌŝŵŝŶĂĚŽ͕ Ğŵ ĐŽŶĨŽƌŵŝĚĂĚĞ ĐŽŵ ĂƐ ĞƐƉĞĐŝĮĐĂĕƁĞƐ͕ ƋƵĂŶƟĚĂĚĞƐ Ğ ĚĞŵĂŝƐ ĐŽŶĚŝĕƁĞƐ ĚĞĮŶŝĚĂƐ ŶŽ ĞĚŝƚĂů Ğ ƐĞƵƐ ĂŶĞǆŽƐ͘ /ƚĞŵ ĞƐĐƌŝĕĆŽ YƵĂŶƚ sĂůŽƌ hŶŝƚ sĂůŽƌ dŽƚĂů Ϭϭ sDǁĂƌĞ ǀ^ƉŚĞƌĞ &ŽƵŶĚĂƟŽŶ Ϯϰϲϰ EƷĐůĞŽ ; ŽƌĞͿ ZΨ ϲϰϰ͕Ϭϴ ZΨ ϭ͘ϱϴϳ͘Ϭϭϯ͕ϭϮ ;ss&Ϳ ϬϮ sDǁĂƌĞ >ŝǀĞ ZĞĐŽǀĞƌǇ ĚĚͲKŶ ϱϬϬ sD ƉƌŽƚĞŐŝĚĂ ZΨ ϭ͘ϰϯϱ͕Ϯϵ ZΨ ϳϭϳ͘ϲϰϱ͕ϬϬ sĂůŽƌ ƚŽƚĂů ĚĂ ƉƌŽƉŽƐƚĂ ;ϯϲ ŵĞƐĞƐͿ͗ ƐĞŝƐ ŵŝůŚƁĞƐ͕ ŶŽǀĞĐĞŶƚŽƐ Ğ ƚƌĞǌĞ ŵŝů͕ ŶŽǀĞĐĞŶƚŽƐ Ğ ZΨ ϲ͘ϵϭϯ͘ϵϳϰ͕ϯϲ ƐĞƚĞŶƚĂ Ğ ƋƵĂƚƌŽ ƌĞĂŝƐ Ğ ƚƌŝŶƚĂ Ğ ƐĞŝƐ ĐĞŶƚĂǀŽƐ K >ŝĐŝƚĂŶƚĞ DD d EK>K''/ ^ Zs/ K^ /E&KZD d/ ^ͬ ͕ ĚĞĐůĂƌĂ ƚĞƌ ĐŝġŶĐŝĂ Ğ ĂĐĞŝƚĂƌ ƚŽĚĂƐ ĂƐ ĞǆŝŐġŶĐŝĂƐ ĚŽ ĚŝƚĂů ĚŽ WƌĞŐĆŽ Ğŵ ƌĞĨĞƌġŶĐŝĂ͕ ďĞŵ ĐŽŵŽ ƚŽĚĂƐ ĂƐ ĐŽŶĚŝĕƁĞƐ ĚĞ ĞǆĞĐƵĕĆŽ ĚŽ ŽďũĞƚŽ͕ ƉƌŽƉŽŶĚŽ ƐƵĂ ĞǆĞĐƵĕĆŽ ƉĞůŽ ǀĂůŽƌ ŐůŽďĂů ĚĞ ZΨ ϲ͘ϵϭϯ͘ϵϳϰ͕ϯϲ ;^ĞŝƐ ŵŝůŚƁĞƐ͕ ŶŽǀĞĐĞŶƚŽƐ Ğ ƚƌĞǌĞ ŵŝů͕ ŶŽǀĞĐĞŶƚŽƐ Ğ ƐĞƚĞŶƚĂ Ğ ƋƵĂƚƌŽ ƌĞĂŝƐ Ğ ƚƌŝŶƚĂ Ğ ƐĞŝƐ ĐĞŶƚĂǀŽƐͿ͕ ŽďƐĞƌǀĂĚŽƐ ŽƐ ǀĂůŽƌĞƐ ƵŶŝƚĄƌŝŽƐ ĐŽƚĂĚŽƐ ŶĂƐ ƉůĂŶŝůŚĂƐ ĂĐŝŵĂ͘ ĞĐůĂƌĂ ĂŝŶĚĂ͕ ĐŽŶĨŽƌŵĞ ĚŝƐƉŽƐƚŽ ŶŽ ŶĞǆŽ / ĚĂ /ŶƐƚƌƵĕĆŽ EŽƌŵĂƟǀĂ ^'' ͬD ŶǑ ϬϭͬϮϬϭϵ͕ ďĂƐĞĂĚĂ ŶŽ ĐſƌĚĆŽ ŶǑ Ϯ͘ϱϲϵͬϮϬϭϴ ĚŽ WůĞŶĄƌŝŽ ĚŽ d h͕ Ă ŶĆŽ ŽĐŽƌƌġŶĐŝĂ ĚĞ ƌĞŐŝƐƚƌŽ ĚĞ ŽƉŽƌƚƵŶŝĚĂĚĞ͕ Ğŵ ĂƚĞŶĕĆŽ ă ŐĂƌĂŶƟĂ ĚŽƐ ƉƌŝŶĐşƉŝŽƐ ĚĂ ŝƐŽŶŽŵŝĂ Ğ ĚĂ ƐĞůĞĕĆŽ ĚĂ ƉƌŽƉŽƐƚĂ ŵĂŝƐ ǀĂŶƚĂũŽƐĂ͘ aa ( bi[i@I ͐ ãĺ ÍŪīĺϡ īÍıôîÍ @ŘÍĤÍūϠ ͐͑͘ ÍīÍ ͐͑͏͘ ϱ (îĖċĘèĖĺ aŪŘÍĲĺ ϱ ÍŘŪôŘĖϯ ϳ ôīϟ ϼ͐͐Ͻ ͒͐͑͘ϱ͖͖͗͒ aÍŘĖĲČÎ ϱ aÍťŘĖƏϡ Žϟ îŽĺČÍîĺ FĺŘÎèĖĺ ÍèèÍĲôīīĺ >ĖīēĺϠ ͔͔͖͏ ¾ĺĲÍ ͏͖ ϱ aÍŘĖĲČÎϯ ϳ ôīϟ ϼ͓͓Ͻ ͒͏͕͑ϱ͐͐͑͑ ôèĖċôϡ ŪÍ ĲťĽĲĖĺ [ŪıÍèħ îĺ aĺĲťôϠ ͕͘ ϳ ÍīÍ ͑͏͒ ϱ ĺÍ «ĖÍČôı ϱ ôèĖċôϯ ( ϳ ôīϟ ϼ͗͐Ͻ ͑͏͐͐ϱ͓͑͑͑ "ôıÍĖŜ ôČĖœôŜϡ >ĺŘťÍīôƏÍ и ÍīŽÍîĺŘ и «ĖťĻŘĖÍ и Ėĺ îô VÍĲôĖŘĺ и ŘÍŜĘīĖÍ и ĺŘťĺ īôČŘô и ( ſſſϟÍıı èĺıϟæŘ').
annex_source_unit(doc_ocs_405_2024,2,annex2_405_2024_page_39,[39],'').
annex_source_unit(doc_ocs_405_2024,3,annex3_405_2024_page_40,[40],'ANEXO III – MATRIZ DE RISCOS A. Riscos atinentes ao tempo da execução Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Atraso na execução do Período sem cobertura dos 01. Diligência da Contratada objeto contratual por culpa serviços de suporte e na execução contratual. da Contratada. orientação técnica e 02. O pagamento referente aplicação de penalidades. ao período de 1 ano só é efetuado após a comprovação da subscrição no sistema de licenciamento do fabricante. Fatos retardadores ou Período sem cobertura dos 01. Planejamento impeditivos da execução do serviços de suporte e empresarial. Contrato próprios do risco orientação técnica. ordinário da atividade empresarial ou da execução. Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Atraso na execução do Período sem cobertura dos 01. Cumprimento pelo objeto contratual por culpa serviços de suporte e BNDES das atividades do BNDES orientação técnica. necessárias a regular execução contratual. 02. O pagamento só é iniciado após o início da comprovação da prestação do serviço. Fatos retardadores ou Aumento do custo do 01. Revisão de preço. impeditivos da execução do produto e/ou do serviço. Contrato que não estejam').
annex_source_unit(doc_ocs_405_2024,3,annex3_405_2024_page_41,[41],'Descrição Consequência Medidas Mitigadoras na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. B. Riscos da Atividade Empresarial Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Alteração de Aumento ou diminuição do 01. Planejamento tributário. enquadramento tributário, lucro da Contratada. em razão do resultado ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária. Variação da inflação Aumento do custo do 01. Reajuste pelo ICTI. produto e/ou do serviço. Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Perda da condição de Período sem cobertura dos 01. Negociação com parceira comercial do serviços de suporte e fabricante para manter a fabricante por parte da orientação técnica. prestação do serviço. Contratada 02. Convocação do segundo colocado no certame.').
annex_source_unit(doc_ocs_405_2024,3,annex3_405_2024_page_42,[42],'C. Riscos Técnicos e Operacionais Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Impossibilidade de Problemas na operação do 01. Mapeamento de instalação de atualização software customizações e e/ou correção fornecida nos planejamento na termos dos serviços de implementação de suporte, em decorrência de melhorias do software customização realizada pelo BNDES e/ou terceiro a seu serviço D. Riscos Tributários e Fiscais Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Responsabilização do Débito ou crédito tributário 01. Ressarcimento, pela BNDES por recolhimento ou fiscal (não tributário). Contratada, ou retenção de indevido em valor menor ou pagamento e compensação maior que o necessário, ou com valores a esta devidos, ainda de ausência de da quantia despendida pelo recolhimento, quando BNDES. devido, sem que haja culpa do BNDES.').
annex_source_unit(doc_ocs_405_2024,4,annex4_405_2024_page_43,[43],'ANEXO IV – TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL AMM TECNOLOGIA E SERVIÇOS DE INFORMÁTICA S/A, com sede na Avenida Alameda Grajau, 129 – 12 º andar, salas 1209 a 1212 - Edifício Murano - Sítio Alphaville, Centro Industrial e Empresarial - Fone 44 3026-1122 - CEP 06.454-050 - Barueri - São Paulo, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 07.192.480/0002-60, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 405/2024, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso;').
annex_source_unit(doc_ocs_405_2024,4,annex4_405_2024_page_44,[44],'II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 405/2024. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 405/2024, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 405/2024, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não').
annex_source_unit(doc_ocs_405_2024,4,annex4_405_2024_page_45,[45],'utilizar qualquer informação sigilosa ou confidencial, dado pessoal a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 405/2024, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais que tiver acesso em razão de seu relacionamento com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e').
annex_source_unit(doc_ocs_405_2024,4,annex4_405_2024_page_46,[46],'b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA NONA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 405/2024. DE ACORDO, RESPONSÁVEL').
annex_source_unit(doc_ocs_405_2024,5,annex5_405_2024_page_47,[47],'ANEXO V – MINUTA DE TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS (identificação – Nome e CPF) , doravante designado simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 405/2024, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO SISTEMA BNDES; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas;').
annex_source_unit(doc_ocs_405_2024,5,annex5_405_2024_page_48,[48],'III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 405/2024. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 405/2024, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 405/2024, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial e dados pessoais a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas.').
annex_source_unit(doc_ocs_405_2024,5,annex5_405_2024_page_49,[49],'CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais a que tiver acesso em razão do Contrato OCS nº 405/2024, com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, as EMPRESAS DO SISTEMA BNDES, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação.').
annex_source_unit(doc_ocs_405_2024,5,annex5_405_2024_page_50,[50],'CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº 405/2024, e abrangem as informações presentes e futuras. DE ACORDO, Rio de Janeiro, de de ____ RESPONSÁVEL').
annex_source_unit(doc_ocs_405_2024,4,annex4_405_2024_preamble,[43],'ANEXO IV – TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL AMM TECNOLOGIA E SERVIÇOS DE INFORMÁTICA S/A, com sede na Avenida Alameda Grajau, 129 – 12 º andar, salas 1209 a 1212 - Edifício Murano - Sítio Alphaville, Centro Industrial e Empresarial - Fone 44 3026-1122 - CEP 06.454-050 - Barueri - São Paulo, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 07.192.480/0002-60, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições:').
annex_source_unit(doc_ocs_405_2024,4,annex4_405_2024_primeira,[43],'CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 405/2024, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
annex_documentary_assertion(contrato_ocs_405_2024,4,annex4_405_2024_primeira,amm_tecnologia_e_servicos_de_informatica_sa,acknowledges_contact_with_bndes_system_private_information).
contract_clause(contrato_ocs_405_2024,annex4_405_2024_norm_1_1,'Anexo IV – PRIMEIRA','CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 405/2024, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
clause_of(annex4_405_2024_norm_1_1,contrato_ocs_405_2024).
annex_provenance(annex4_405_2024_norm_1_1,doc_ocs_405_2024,4,annex4_405_2024_primeira,[43]).
annex_legal_relation(annex4_405_2024_norm_1_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,maintain_confidentiality_of_private_bndes_system_information,none,general).
annex_action_target(annex4_405_2024_norm_1_1,maintain_confidentiality_of_private_bndes_system_information,bndes_system_private_information).
instance_of(lm_annex4_405_2024_norm_1_1,duty_to_act).
instance_of(lm_annex4_405_2024_norm_1_1,hsp_burden_or_lack).
legal_moment_source(lm_annex4_405_2024_norm_1_1,annex4_405_2024_norm_1_1).
legal_moment_bearer(lm_annex4_405_2024_norm_1_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_annex4_405_2024_norm_1_1,maintain_confidentiality_of_private_bndes_system_information).
legal_moment_condition(lm_annex4_405_2024_norm_1_1,none).
legal_moment_part_of_agreement(lm_annex4_405_2024_norm_1_1,contrato_ocs_405_2024).
legal_relation_instance(annex4_405_2024_norm_1_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,maintain_confidentiality_of_private_bndes_system_information).
contract_clause(contrato_ocs_405_2024,annex4_405_2024_norm_1_2,'Anexo IV – PRIMEIRA','CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 405/2024, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
clause_of(annex4_405_2024_norm_1_2,contrato_ocs_405_2024).
annex_provenance(annex4_405_2024_norm_1_2,doc_ocs_405_2024,4,annex4_405_2024_primeira,[43]).
annex_legal_relation(annex4_405_2024_norm_1_2,duty_to_omit,amm_tecnologia_e_servicos_de_informatica_sa,disclose_private_information_without_written_authorization,none,general).
annex_action_target(annex4_405_2024_norm_1_2,disclose_private_information_without_written_authorization,bndes_system_private_information).
instance_of(lm_annex4_405_2024_norm_1_2,duty_to_omit).
instance_of(lm_annex4_405_2024_norm_1_2,hsp_burden_or_lack).
legal_moment_source(lm_annex4_405_2024_norm_1_2,annex4_405_2024_norm_1_2).
legal_moment_bearer(lm_annex4_405_2024_norm_1_2,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_annex4_405_2024_norm_1_2,disclose_private_information_without_written_authorization).
legal_moment_condition(lm_annex4_405_2024_norm_1_2,none).
legal_moment_part_of_agreement(lm_annex4_405_2024_norm_1_2,contrato_ocs_405_2024).
legal_relation_instance(annex4_405_2024_norm_1_2,duty_to_omit,amm_tecnologia_e_servicos_de_informatica_sa,disclose_private_information_without_written_authorization).
annex_source_unit(doc_ocs_405_2024,4,annex4_405_2024_segunda,[43,44],'CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 405/2024.').
annex_source_unit(doc_ocs_405_2024,4,annex4_405_2024_terceira,[44],'CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 405/2024, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos.').
contract_clause(contrato_ocs_405_2024,annex4_405_2024_norm_3_1,'Anexo IV – TERCEIRA','CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 405/2024, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos.').
clause_of(annex4_405_2024_norm_3_1,contrato_ocs_405_2024).
annex_provenance(annex4_405_2024_norm_3_1,doc_ocs_405_2024,4,annex4_405_2024_terceira,[44]).
annex_legal_relation(annex4_405_2024_norm_3_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,maintain_confidentiality_of_other_defined_confidential_information,none,general).
annex_action_target(annex4_405_2024_norm_3_1,maintain_confidentiality_of_other_defined_confidential_information,customer_confidential_information).
instance_of(lm_annex4_405_2024_norm_3_1,duty_to_act).
instance_of(lm_annex4_405_2024_norm_3_1,hsp_burden_or_lack).
legal_moment_source(lm_annex4_405_2024_norm_3_1,annex4_405_2024_norm_3_1).
legal_moment_bearer(lm_annex4_405_2024_norm_3_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_annex4_405_2024_norm_3_1,maintain_confidentiality_of_other_defined_confidential_information).
legal_moment_condition(lm_annex4_405_2024_norm_3_1,none).
legal_moment_part_of_agreement(lm_annex4_405_2024_norm_3_1,contrato_ocs_405_2024).
legal_relation_instance(annex4_405_2024_norm_3_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,maintain_confidentiality_of_other_defined_confidential_information).
contract_clause(contrato_ocs_405_2024,annex4_405_2024_norm_3_2,'Anexo IV – TERCEIRA','CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 405/2024, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos.').
clause_of(annex4_405_2024_norm_3_2,contrato_ocs_405_2024).
annex_provenance(annex4_405_2024_norm_3_2,doc_ocs_405_2024,4,annex4_405_2024_terceira,[44]).
annex_legal_relation(annex4_405_2024_norm_3_2,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,maintain_confidentiality_when_in_doubt,until_express_authorization,general).
annex_action_target(annex4_405_2024_norm_3_2,maintain_confidentiality_when_in_doubt,customer_confidential_information).
instance_of(lm_annex4_405_2024_norm_3_2,duty_to_act).
instance_of(lm_annex4_405_2024_norm_3_2,hsp_burden_or_lack).
legal_moment_source(lm_annex4_405_2024_norm_3_2,annex4_405_2024_norm_3_2).
legal_moment_bearer(lm_annex4_405_2024_norm_3_2,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_annex4_405_2024_norm_3_2,maintain_confidentiality_when_in_doubt).
legal_moment_condition(lm_annex4_405_2024_norm_3_2,until_express_authorization).
legal_moment_part_of_agreement(lm_annex4_405_2024_norm_3_2,contrato_ocs_405_2024).
annex_source_unit(doc_ocs_405_2024,4,annex4_405_2024_quarta,[44,45],'CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 405/2024, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial, dado pessoal a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 405/2024, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas.').
contract_clause(contrato_ocs_405_2024,annex4_405_2024_norm_4_1,'Anexo IV – QUARTA','CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 405/2024, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial, dado pessoal a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 405/2024, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas.').
clause_of(annex4_405_2024_norm_4_1,contrato_ocs_405_2024).
annex_provenance(annex4_405_2024_norm_4_1,doc_ocs_405_2024,4,annex4_405_2024_quarta,[44,45]).
annex_legal_relation(annex4_405_2024_norm_4_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,return_customer_material_and_personal_data,at_contract_end,general).
annex_action_target(annex4_405_2024_norm_4_1,return_customer_material_and_personal_data,customer_material_and_personal_data).
instance_of(lm_annex4_405_2024_norm_4_1,duty_to_act).
instance_of(lm_annex4_405_2024_norm_4_1,hsp_burden_or_lack).
legal_moment_source(lm_annex4_405_2024_norm_4_1,annex4_405_2024_norm_4_1).
legal_moment_bearer(lm_annex4_405_2024_norm_4_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_annex4_405_2024_norm_4_1,return_customer_material_and_personal_data).
legal_moment_condition(lm_annex4_405_2024_norm_4_1,at_contract_end).
legal_moment_part_of_agreement(lm_annex4_405_2024_norm_4_1,contrato_ocs_405_2024).
contract_clause(contrato_ocs_405_2024,annex4_405_2024_norm_4_2,'Anexo IV – QUARTA','CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 405/2024, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial, dado pessoal a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 405/2024, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas.').
clause_of(annex4_405_2024_norm_4_2,contrato_ocs_405_2024).
annex_provenance(annex4_405_2024_norm_4_2,doc_ocs_405_2024,4,annex4_405_2024_quarta,[44,45]).
annex_legal_relation(annex4_405_2024_norm_4_2,duty_to_omit,amm_tecnologia_e_servicos_de_informatica_sa,use_confidential_information_or_personal_data_after_end,if_accessed,general).
annex_action_target(annex4_405_2024_norm_4_2,use_confidential_information_or_personal_data_after_end,customer_confidential_information).
instance_of(lm_annex4_405_2024_norm_4_2,duty_to_omit).
instance_of(lm_annex4_405_2024_norm_4_2,hsp_burden_or_lack).
legal_moment_source(lm_annex4_405_2024_norm_4_2,annex4_405_2024_norm_4_2).
legal_moment_bearer(lm_annex4_405_2024_norm_4_2,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_annex4_405_2024_norm_4_2,use_confidential_information_or_personal_data_after_end).
legal_moment_condition(lm_annex4_405_2024_norm_4_2,if_accessed).
legal_moment_part_of_agreement(lm_annex4_405_2024_norm_4_2,contrato_ocs_405_2024).
contract_clause(contrato_ocs_405_2024,annex4_405_2024_norm_4_3,'Anexo IV – QUARTA','CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 405/2024, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial, dado pessoal a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 405/2024, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas.').
clause_of(annex4_405_2024_norm_4_3,contrato_ocs_405_2024).
annex_provenance(annex4_405_2024_norm_4_3,doc_ocs_405_2024,4,annex4_405_2024_quarta,[44,45]).
annex_legal_relation(annex4_405_2024_norm_4_3,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,ensure_staff_compliance_with_confidentiality_term,none,general).
annex_action_target(annex4_405_2024_norm_4_3,ensure_staff_compliance_with_confidentiality_term,provider_staff).
instance_of(lm_annex4_405_2024_norm_4_3,duty_to_act).
instance_of(lm_annex4_405_2024_norm_4_3,hsp_burden_or_lack).
legal_moment_source(lm_annex4_405_2024_norm_4_3,annex4_405_2024_norm_4_3).
legal_moment_bearer(lm_annex4_405_2024_norm_4_3,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_annex4_405_2024_norm_4_3,ensure_staff_compliance_with_confidentiality_term).
legal_moment_condition(lm_annex4_405_2024_norm_4_3,none).
legal_moment_part_of_agreement(lm_annex4_405_2024_norm_4_3,contrato_ocs_405_2024).
legal_relation_instance(annex4_405_2024_norm_4_3,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,ensure_staff_compliance_with_confidentiality_term).
annex_source_unit(doc_ocs_405_2024,4,annex4_405_2024_quinta,[45],'CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço.').
contract_clause(contrato_ocs_405_2024,annex4_405_2024_norm_5_1,'Anexo IV – QUINTA','CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço.').
clause_of(annex4_405_2024_norm_5_1,contrato_ocs_405_2024).
annex_provenance(annex4_405_2024_norm_5_1,doc_ocs_405_2024,4,annex4_405_2024_quinta,[45]).
annex_legal_relation(annex4_405_2024_norm_5_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,notify_confidentiality_rule_violation_immediately,if_violation,general).
annex_action_target(annex4_405_2024_norm_5_1,notify_confidentiality_rule_violation_immediately,customer_confidential_information).
instance_of(lm_annex4_405_2024_norm_5_1,duty_to_act).
instance_of(lm_annex4_405_2024_norm_5_1,hsp_burden_or_lack).
legal_moment_source(lm_annex4_405_2024_norm_5_1,annex4_405_2024_norm_5_1).
legal_moment_bearer(lm_annex4_405_2024_norm_5_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_annex4_405_2024_norm_5_1,notify_confidentiality_rule_violation_immediately).
legal_moment_condition(lm_annex4_405_2024_norm_5_1,if_violation).
legal_moment_part_of_agreement(lm_annex4_405_2024_norm_5_1,contrato_ocs_405_2024).
annex_source_unit(doc_ocs_405_2024,4,annex4_405_2024_sexta,[45,46],'CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais que tiver acesso em razão de seu relacionamento com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais.').
contract_clause(contrato_ocs_405_2024,annex4_405_2024_norm_6_1,'Anexo IV – SEXTA','CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais que tiver acesso em razão de seu relacionamento com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais.').
clause_of(annex4_405_2024_norm_6_1,contrato_ocs_405_2024).
annex_provenance(annex4_405_2024_norm_6_1,doc_ocs_405_2024,4,annex4_405_2024_sexta,[45,46]).
annex_legal_relation(annex4_405_2024_norm_6_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,process_personal_data_only_for_authorized_purposes_and_legal_basis,if_accessed,general).
annex_action_target(annex4_405_2024_norm_6_1,process_personal_data_only_for_authorized_purposes_and_legal_basis,personal_data).
instance_of(lm_annex4_405_2024_norm_6_1,duty_to_act).
instance_of(lm_annex4_405_2024_norm_6_1,hsp_burden_or_lack).
legal_moment_source(lm_annex4_405_2024_norm_6_1,annex4_405_2024_norm_6_1).
legal_moment_bearer(lm_annex4_405_2024_norm_6_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_annex4_405_2024_norm_6_1,process_personal_data_only_for_authorized_purposes_and_legal_basis).
legal_moment_condition(lm_annex4_405_2024_norm_6_1,if_accessed).
legal_moment_part_of_agreement(lm_annex4_405_2024_norm_6_1,contrato_ocs_405_2024).
contract_clause(contrato_ocs_405_2024,annex4_405_2024_norm_6_2,'Anexo IV – SEXTA','CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais que tiver acesso em razão de seu relacionamento com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais.').
clause_of(annex4_405_2024_norm_6_2,contrato_ocs_405_2024).
annex_provenance(annex4_405_2024_norm_6_2,doc_ocs_405_2024,4,annex4_405_2024_sexta,[45,46]).
annex_legal_relation(annex4_405_2024_norm_6_2,duty_to_omit,amm_tecnologia_e_servicos_de_informatica_sa,share_sensitive_personal_data_outside_legal_hypotheses,if_accessed_and_no_legal_basis,general).
annex_action_target(annex4_405_2024_norm_6_2,share_sensitive_personal_data_outside_legal_hypotheses,sensitive_personal_data).
instance_of(lm_annex4_405_2024_norm_6_2,duty_to_omit).
instance_of(lm_annex4_405_2024_norm_6_2,hsp_burden_or_lack).
legal_moment_source(lm_annex4_405_2024_norm_6_2,annex4_405_2024_norm_6_2).
legal_moment_bearer(lm_annex4_405_2024_norm_6_2,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_annex4_405_2024_norm_6_2,share_sensitive_personal_data_outside_legal_hypotheses).
legal_moment_condition(lm_annex4_405_2024_norm_6_2,if_accessed_and_no_legal_basis).
legal_moment_part_of_agreement(lm_annex4_405_2024_norm_6_2,contrato_ocs_405_2024).
contract_clause(contrato_ocs_405_2024,annex4_405_2024_norm_6_3,'Anexo IV – SEXTA','CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais que tiver acesso em razão de seu relacionamento com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais.').
clause_of(annex4_405_2024_norm_6_3,contrato_ocs_405_2024).
annex_provenance(annex4_405_2024_norm_6_3,doc_ocs_405_2024,4,annex4_405_2024_sexta,[45,46]).
annex_legal_relation(annex4_405_2024_norm_6_3,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,notify_personal_data_incident_promptly,if_incident,general).
annex_action_target(annex4_405_2024_norm_6_3,notify_personal_data_incident_promptly,personal_data).
instance_of(lm_annex4_405_2024_norm_6_3,duty_to_act).
instance_of(lm_annex4_405_2024_norm_6_3,hsp_burden_or_lack).
legal_moment_source(lm_annex4_405_2024_norm_6_3,annex4_405_2024_norm_6_3).
legal_moment_bearer(lm_annex4_405_2024_norm_6_3,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_annex4_405_2024_norm_6_3,notify_personal_data_incident_promptly).
legal_moment_condition(lm_annex4_405_2024_norm_6_3,if_incident).
legal_moment_part_of_agreement(lm_annex4_405_2024_norm_6_3,contrato_ocs_405_2024).
annex_source_unit(doc_ocs_405_2024,4,annex4_405_2024_setima,[46],'CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível.').
contract_clause(contrato_ocs_405_2024,annex4_405_2024_norm_7_1,'Anexo IV – SÉTIMA','CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível.').
clause_of(annex4_405_2024_norm_7_1,contrato_ocs_405_2024).
annex_provenance(annex4_405_2024_norm_7_1,doc_ocs_405_2024,4,annex4_405_2024_setima,[46]).
annex_legal_relation(annex4_405_2024_norm_7_1,subjection,amm_tecnologia_e_servicos_de_informatica_sa,be_subject_to_civil_and_criminal_responsibility,if_proven_breach_and_applicable,general).
annex_action_target(annex4_405_2024_norm_7_1,be_subject_to_civil_and_criminal_responsibility,confidentiality_term).
instance_of(lm_annex4_405_2024_norm_7_1,subjection).
instance_of(lm_annex4_405_2024_norm_7_1,hsp_burden_or_lack).
legal_moment_source(lm_annex4_405_2024_norm_7_1,annex4_405_2024_norm_7_1).
legal_moment_bearer(lm_annex4_405_2024_norm_7_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_annex4_405_2024_norm_7_1,be_subject_to_civil_and_criminal_responsibility).
legal_moment_condition(lm_annex4_405_2024_norm_7_1,if_proven_breach_and_applicable).
legal_moment_part_of_agreement(lm_annex4_405_2024_norm_7_1,contrato_ocs_405_2024).
annex_source_unit(doc_ocs_405_2024,4,annex4_405_2024_oitava,[46],'CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras.').
contract_clause(contrato_ocs_405_2024,annex4_405_2024_norm_8_1,'Anexo IV – OITAVA','CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras.').
clause_of(annex4_405_2024_norm_8_1,contrato_ocs_405_2024).
annex_provenance(annex4_405_2024_norm_8_1,doc_ocs_405_2024,4,annex4_405_2024_oitava,[46]).
annex_legal_relation(annex4_405_2024_norm_8_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,maintain_confidentiality_after_end,after_contract_end,general).
annex_action_target(annex4_405_2024_norm_8_1,maintain_confidentiality_after_end,customer_confidential_information).
instance_of(lm_annex4_405_2024_norm_8_1,duty_to_act).
instance_of(lm_annex4_405_2024_norm_8_1,hsp_burden_or_lack).
legal_moment_source(lm_annex4_405_2024_norm_8_1,annex4_405_2024_norm_8_1).
legal_moment_bearer(lm_annex4_405_2024_norm_8_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_annex4_405_2024_norm_8_1,maintain_confidentiality_after_end).
legal_moment_condition(lm_annex4_405_2024_norm_8_1,after_contract_end).
legal_moment_part_of_agreement(lm_annex4_405_2024_norm_8_1,contrato_ocs_405_2024).
annex_source_unit(doc_ocs_405_2024,4,annex4_405_2024_nona,[46],'CLÁUSULA NONA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 405/2024. DE ACORDO, RESPONSÁVEL').
contract_clause(contrato_ocs_405_2024,annex4_405_2024_norm_9_1,'Anexo IV – NONA','CLÁUSULA NONA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 405/2024. DE ACORDO, RESPONSÁVEL').
clause_of(annex4_405_2024_norm_9_1,contrato_ocs_405_2024).
annex_provenance(annex4_405_2024_norm_9_1,doc_ocs_405_2024,4,annex4_405_2024_nona,[46]).
annex_legal_relation(annex4_405_2024_norm_9_1,duty_to_act,amm_tecnologia_e_servicos_de_informatica_sa,present_individual_staff_confidentiality_acceptances,for_each_team_member,general).
annex_action_target(annex4_405_2024_norm_9_1,present_individual_staff_confidentiality_acceptances,provider_staff).
instance_of(lm_annex4_405_2024_norm_9_1,duty_to_act).
instance_of(lm_annex4_405_2024_norm_9_1,hsp_burden_or_lack).
legal_moment_source(lm_annex4_405_2024_norm_9_1,annex4_405_2024_norm_9_1).
legal_moment_bearer(lm_annex4_405_2024_norm_9_1,amm_tecnologia_e_servicos_de_informatica_sa).
legal_moment_action(lm_annex4_405_2024_norm_9_1,present_individual_staff_confidentiality_acceptances).
legal_moment_condition(lm_annex4_405_2024_norm_9_1,for_each_team_member).
legal_moment_part_of_agreement(lm_annex4_405_2024_norm_9_1,contrato_ocs_405_2024).
contract_risk_allocation(contrato_ocs_405_2024,risk_alloc_405_2024_1,execution_time,'Atraso na execução do objeto contratual por culpa da Contratada.','Período sem cobertura dos serviços de suporte e orientação técnica e aplicação de penalidades.','01. Diligência da Contratada na execução contratual. 02. O pagamento referente ao período de 1 ano só é efetuado após a comprovação da subscrição no sistema de licenciamento do fabricante.',amm_tecnologia_e_servicos_de_informatica_sa).
contract_risk_allocation_source(risk_alloc_405_2024_1,doc_ocs_405_2024,40,2).
annex_source_unit(doc_ocs_405_2024,3,annex3_405_2024_row_1,[40],'Atraso na execução do objeto contratual por culpa da Contratada. | Período sem cobertura dos serviços de suporte e orientação técnica e aplicação de penalidades. | 01. Diligência da Contratada na execução contratual. 02. O pagamento referente ao período de 1 ano só é efetuado após a comprovação da subscrição no sistema de licenciamento do fabricante. | Contratada').
contract_risk_allocation(contrato_ocs_405_2024,risk_alloc_405_2024_2,execution_time,'Fatos retardadores ou impeditivos da execução do Contrato próprios do risco ordinário da atividade empresarial ou da execução.','Período sem cobertura dos serviços de suporte e orientação técnica.','01. Planejamento empresarial.',amm_tecnologia_e_servicos_de_informatica_sa).
contract_risk_allocation_source(risk_alloc_405_2024_2,doc_ocs_405_2024,40,3).
annex_source_unit(doc_ocs_405_2024,3,annex3_405_2024_row_2,[40],'Fatos retardadores ou impeditivos da execução do Contrato próprios do risco ordinário da atividade empresarial ou da execução. | Período sem cobertura dos serviços de suporte e orientação técnica. | 01. Planejamento empresarial. | Contratada').
contract_risk_allocation(contrato_ocs_405_2024,risk_alloc_405_2024_3,execution_time,'Atraso na execução do objeto contratual por culpa do BNDES','Período sem cobertura dos serviços de suporte e orientação técnica.','01. Cumprimento pelo BNDES das atividades necessárias a regular execução contratual. 02. O pagamento só é iniciado após o início da comprovação da prestação do serviço.',banco_nacional_de_desenvolvimento_economico_e_social_bndes).
contract_risk_allocation_source(risk_alloc_405_2024_3,doc_ocs_405_2024,40,5).
annex_source_unit(doc_ocs_405_2024,3,annex3_405_2024_row_3,[40],'Atraso na execução do objeto contratual por culpa do BNDES | Período sem cobertura dos serviços de suporte e orientação técnica. | 01. Cumprimento pelo BNDES das atividades necessárias a regular execução contratual. 02. O pagamento só é iniciado após o início da comprovação da prestação do serviço. | BNDES').
contract_risk_allocation(contrato_ocs_405_2024,risk_alloc_405_2024_4,execution_time,'Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual.','Aumento do custo do produto e/ou do serviço.','01. Revisão de preço.',banco_nacional_de_desenvolvimento_economico_e_social_bndes).
contract_risk_allocation_source(risk_alloc_405_2024_4,doc_ocs_405_2024,40,6).
annex_source_unit(doc_ocs_405_2024,3,annex3_405_2024_row_4,[40,41],'Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. | Aumento do custo do produto e/ou do serviço. | 01. Revisão de preço. | BNDES').
contract_risk_allocation(contrato_ocs_405_2024,risk_alloc_405_2024_5,business_activity,'Alteração de enquadramento tributário, em razão do resultado ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária.','Aumento ou diminuição do lucro da Contratada.','01. Planejamento tributário.',amm_tecnologia_e_servicos_de_informatica_sa).
contract_risk_allocation_source(risk_alloc_405_2024_5,doc_ocs_405_2024,41,4).
annex_source_unit(doc_ocs_405_2024,3,annex3_405_2024_row_5,[41],'Alteração de enquadramento tributário, em razão do resultado ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária. | Aumento ou diminuição do lucro da Contratada. | 01. Planejamento tributário. | Contratada').
contract_risk_allocation(contrato_ocs_405_2024,risk_alloc_405_2024_6,business_activity,'Variação da inflação','Aumento do custo do produto e/ou do serviço.','01. Reajuste pelo ICTI.',amm_tecnologia_e_servicos_de_informatica_sa).
contract_risk_allocation_source(risk_alloc_405_2024_6,doc_ocs_405_2024,41,5).
annex_source_unit(doc_ocs_405_2024,3,annex3_405_2024_row_6,[41],'Variação da inflação | Aumento do custo do produto e/ou do serviço. | 01. Reajuste pelo ICTI. | Contratada').
contract_risk_allocation(contrato_ocs_405_2024,risk_alloc_405_2024_7,business_activity,'Perda da condição de parceira comercial do fabricante por parte da Contratada','Período sem cobertura dos serviços de suporte e orientação técnica.','01. Negociação com fabricante para manter a prestação do serviço. 02. Convocação do segundo colocado no certame.',banco_nacional_de_desenvolvimento_economico_e_social_bndes).
contract_risk_allocation_source(risk_alloc_405_2024_7,doc_ocs_405_2024,41,7).
annex_source_unit(doc_ocs_405_2024,3,annex3_405_2024_row_7,[41],'Perda da condição de parceira comercial do fabricante por parte da Contratada | Período sem cobertura dos serviços de suporte e orientação técnica. | 01. Negociação com fabricante para manter a prestação do serviço. 02. Convocação do segundo colocado no certame. | BNDES').
contract_risk_allocation(contrato_ocs_405_2024,risk_alloc_405_2024_8,technical_operational,'Impossibilidade de instalação de atualização e/ou correção fornecida nos termos dos serviços de suporte, em decorrência de customização realizada pelo BNDES e/ou terceiro a seu serviço','Problemas na operação do software','01. Mapeamento de customizações e planejamento na implementação de melhorias do software',banco_nacional_de_desenvolvimento_economico_e_social_bndes).
contract_risk_allocation_source(risk_alloc_405_2024_8,doc_ocs_405_2024,42,2).
annex_source_unit(doc_ocs_405_2024,3,annex3_405_2024_row_8,[42],'Impossibilidade de instalação de atualização e/ou correção fornecida nos termos dos serviços de suporte, em decorrência de customização realizada pelo BNDES e/ou terceiro a seu serviço | Problemas na operação do software | 01. Mapeamento de customizações e planejamento na implementação de melhorias do software | BNDES').
contract_risk_allocation(contrato_ocs_405_2024,risk_alloc_405_2024_9,tax_fiscal,'Responsabilização do BNDES por recolhimento indevido em valor menor ou maior que o necessário, ou ainda de ausência de recolhimento, quando devido, sem que haja culpa do BNDES.','Débito ou crédito tributário ou fiscal (não tributário).','01. Ressarcimento, pela Contratada, ou retenção de pagamento e compensação com valores a esta devidos, da quantia despendida pelo BNDES.',amm_tecnologia_e_servicos_de_informatica_sa).
contract_risk_allocation_source(risk_alloc_405_2024_9,doc_ocs_405_2024,42,4).
annex_source_unit(doc_ocs_405_2024,3,annex3_405_2024_row_9,[42],'Responsabilização do BNDES por recolhimento indevido em valor menor ou maior que o necessário, ou ainda de ausência de recolhimento, quando devido, sem que haja culpa do BNDES. | Débito ou crédito tributário ou fiscal (não tributário). | 01. Ressarcimento, pela Contratada, ou retenção de pagamento e compensação com valores a esta devidos, da quantia despendida pelo BNDES. | Contratada').
action_type(accept_customer_contract_inspection).
action_label(accept_customer_contract_inspection,'accept customer contract inspection').
action_type(access_confidential_information_without_written_authorization).
action_label(access_confidential_information_without_written_authorization,'access confidential information without written authorization').
action_type(access_customer_environment_remotely_from_external_networks).
action_label(access_customer_environment_remotely_from_external_networks,'access customer environment remotely from external networks').
action_type(act_with_integrity_and_good_faith).
action_label(act_with_integrity_and_good_faith,'act with integrity and good faith').
action_type(adopt_security_measures_for_confidentiality).
action_label(adopt_security_measures_for_confidentiality,'adopt security measures for confidentiality').
action_type(adopt_sustainable_practices).
action_label(adopt_sustainable_practices,'adopt sustainable practices').
action_type(allow_inspection_and_monitoring).
action_label(allow_inspection_and_monitoring,'allow inspection and monitoring').
action_type(amend_contract_by_agreement).
action_label(amend_contract_by_agreement,'amend contract by agreement').
action_type(analyze_price_adjustment_request).
action_label(analyze_price_adjustment_request,'analyze price adjustment request').
action_type(apply_penalties_according_to_regulation).
action_label(apply_penalties_according_to_regulation,'apply penalties according to regulation').
action_type(apply_penalties_despite_conduct_adjustment_agreement).
action_label(apply_penalties_despite_conduct_adjustment_agreement,'apply penalties despite conduct adjustment agreement').
action_type(apply_price_reduction).
action_label(apply_price_reduction,'apply price reduction').
action_type(appoint_contract_representative).
action_label(appoint_contract_representative,'appoint contract representative').
action_type(assess_service_level_compliance).
action_label(assess_service_level_compliance,'assess service level compliance').
action_type(assign_contract_or_credit_or_issue_credit_title).
action_label(assign_contract_or_credit_or_issue_credit_title,'assign contract or credit or issue credit title').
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
action_type(attach_simples_nacional_proof).
action_label(attach_simples_nacional_proof,'attach simples nacional proof').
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
action_type(be_subject_to_contractual_fine_only).
action_label(be_subject_to_contractual_fine_only,'be subject to contractual fine only').
action_type(be_subject_to_contractual_penalties).
action_label(be_subject_to_contractual_penalties,'be subject to contractual penalties').
action_type(be_subject_to_fine_up_to_ten_percent).
action_label(be_subject_to_fine_up_to_ten_percent,'be subject to fine up to ten percent').
action_type(be_subject_to_late_activation_fine).
action_label(be_subject_to_late_activation_fine,'be subject to late activation fine').
action_type(be_subject_to_service_level_payment_deductions).
action_label(be_subject_to_service_level_payment_deductions,'be subject to service level payment deductions').
action_type(be_subject_to_temporary_procurement_suspension).
action_label(be_subject_to_temporary_procurement_suspension,'be subject to temporary procurement suspension').
action_type(be_subject_to_warning).
action_label(be_subject_to_warning,'be subject to warning').
action_type(bear_costs_of_noncompliant_invoice).
action_label(bear_costs_of_noncompliant_invoice,'bear costs of noncompliant invoice').
action_type(bear_execution_costs).
action_label(bear_execution_costs,'bear execution costs').
action_type(bear_proposal_quantity_errors).
action_label(bear_proposal_quantity_errors,'bear proposal quantity errors').
action_type(change_contract_manager).
action_label(change_contract_manager,'change contract manager').
action_type(change_support_ticket_severity).
action_label(change_support_ticket_severity,'change support ticket severity').
action_type(clarify_subscription_and_environment_compliance).
action_label(clarify_subscription_and_environment_compliance,'clarify subscription and environment compliance').
action_type(clarify_use_and_configuration).
action_label(clarify_use_and_configuration,'clarify use and configuration').
action_type(classify_support_ticket_at_opening).
action_label(classify_support_ticket_at_opening,'classify support ticket at opening').
action_type(combine_fine_with_other_penalties).
action_label(combine_fine_with_other_penalties,'combine fine with other penalties').
action_type(communicate_changes_and_update_subscriptions).
action_label(communicate_changes_and_update_subscriptions,'communicate changes and update subscriptions').
action_type(communicate_software_bugs_impacts_and_patches).
action_label(communicate_software_bugs_impacts_and_patches,'communicate software bugs impacts and patches').
action_type(compensate_damage_from_unjustified_refusal).
action_label(compensate_damage_from_unjustified_refusal,'compensate damage from unjustified refusal').
action_type(comply_with_customer_instructions).
action_label(comply_with_customer_instructions,'comply with customer instructions').
action_type(comply_with_information_security_policy).
action_label(comply_with_information_security_policy,'comply with information security policy').
action_type(comply_with_invoice_tax_regulations).
action_label(comply_with_invoice_tax_regulations,'comply with invoice tax regulations').
action_type(comply_with_related_party_ethics_integrity_policies).
action_label(comply_with_related_party_ethics_integrity_policies,'comply with related party ethics integrity policies').
action_type(convene_price_reduction_negotiation).
action_label(convene_price_reduction_negotiation,'convene price reduction negotiation').
action_type(correct_or_prove_disputed_invoice).
action_label(correct_or_prove_disputed_invoice,'correct or prove disputed invoice').
action_type(count_automated_messages_as_support_response).
action_label(count_automated_messages_as_support_response,'count automated messages as support response').
action_type(deduct_duplicate_or_excess_payments).
action_label(deduct_duplicate_or_excess_payments,'deduct duplicate or excess payments').
action_type(deduct_fine_from_invoice_or_credit).
action_label(deduct_fine_from_invoice_or_credit,'deduct fine from invoice or credit').
action_type(deduct_fines_and_losses_from_credit_or_guarantee).
action_label(deduct_fines_and_losses_from_credit_or_guarantee,'deduct fines and losses from credit or guarantee').
action_type(deduct_penalties_compensation_and_legal_obligations).
action_label(deduct_penalties_compensation_and_legal_obligations,'deduct penalties compensation and legal obligations').
action_type(define_own_processing_legal_bases).
action_label(define_own_processing_legal_bases,'define own processing legal bases').
action_type(deliver_virtualization_subscriptions).
action_label(deliver_virtualization_subscriptions,'deliver virtualization subscriptions').
action_type(demand_indemnity_for_unused_volume).
action_label(demand_indemnity_for_unused_volume,'demand indemnity for unused volume').
action_type(deposit_cash_guarantee).
action_label(deposit_cash_guarantee,'deposit cash guarantee').
action_type(designate_acceptance_committee).
action_label(designate_acceptance_committee,'designate acceptance committee').
action_type(designate_contract_representative).
action_label(designate_contract_representative,'designate contract representative').
action_type(disclose_private_information_without_written_authorization).
action_label(disclose_private_information_without_written_authorization,'disclose private information without written authorization').
action_type(ensure_all_subscribed_functionalities_available).
action_label(ensure_all_subscribed_functionalities_available,'ensure all subscribed functionalities available').
action_type(ensure_cloud_eligibility_of_subscriptions).
action_label(ensure_cloud_eligibility_of_subscriptions,'ensure cloud eligibility of subscriptions').
action_type(ensure_guarantee_respects_state_owned_enterprise_contract_terms).
action_label(ensure_guarantee_respects_state_owned_enterprise_contract_terms,'ensure guarantee respects state owned enterprise contract terms').
action_type(ensure_staff_compliance_with_confidentiality_term).
action_label(ensure_staff_compliance_with_confidentiality_term,'ensure staff compliance with confidentiality term').
action_type(ensure_staff_confidentiality_adherence).
action_label(ensure_staff_confidentiality_adherence,'ensure staff confidentiality adherence').
action_type(ensure_thirty_six_month_subscription_validity).
action_label(ensure_thirty_six_month_subscription_validity,'ensure thirty six month subscription validity').
action_type(execute_services_according_to_annexes).
action_label(execute_services_according_to_annexes,'execute services according to annexes').
action_type(exercise_right_to_defense_and_adversarial_proceeding).
action_label(exercise_right_to_defense_and_adversarial_proceeding,'exercise right to defense and adversarial proceeding').
action_type(exercise_rights_despite_prior_tolerance).
action_label(exercise_rights_despite_prior_tolerance,'exercise rights despite prior tolerance').
action_type(extend_guarantee_submission_deadline).
action_label(extend_guarantee_submission_deadline,'extend guarantee submission deadline').
action_type(formalize_addendum_for_provider_allocated_risk).
action_label(formalize_addendum_for_provider_allocated_risk,'formalize addendum for provider allocated risk').
action_type(formalize_changes_by_addendum).
action_label(formalize_changes_by_addendum,'formalize changes by addendum').
action_type(formalize_necessary_amendment).
action_label(formalize_necessary_amendment,'formalize necessary amendment').
action_type(guarantee_minimum_support_service_levels).
action_label(guarantee_minimum_support_service_levels,'guarantee minimum support service levels').
action_type(include_aria_operations_for_logs_latest_version).
action_label(include_aria_operations_for_logs_latest_version,'include aria operations for logs latest version').
action_type(include_aria_operations_standard_latest_version).
action_label(include_aria_operations_standard_latest_version,'include aria operations standard latest version').
action_type(include_manufacturer_technical_support_and_updates).
action_label(include_manufacturer_technical_support_and_updates,'include manufacturer technical support and updates').
action_type(include_vcenter_standard_latest_version).
action_label(include_vcenter_standard_latest_version,'include vcenter standard latest version').
action_type(include_vsphere_enterprise_plus_latest_version).
action_label(include_vsphere_enterprise_plus_latest_version,'include vsphere enterprise plus latest version').
action_type(inform_customer_of_potential_conflict_and_mitigation).
action_label(inform_customer_of_potential_conflict_and_mitigation,'inform customer of potential conflict and mitigation').
action_type(inform_toll_free_support_number).
action_label(inform_toll_free_support_number,'inform toll free support number').
action_type(initiate_extraordinary_price_review).
action_label(initiate_extraordinary_price_review,'initiate extraordinary price review').
action_type(inspect_and_monitor_contract_execution).
action_label(inspect_and_monitor_contract_execution,'inspect and monitor contract execution').
action_type(issue_first_annual_acceptance_term).
action_label(issue_first_annual_acceptance_term,'issue first annual acceptance term').
action_type(limit_protected_vm_count_only_by_subscriptions).
action_label(limit_protected_vm_count_only_by_subscriptions,'limit protected vm count only by subscriptions').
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
action_type(maintain_economic_financial_balance).
action_label(maintain_economic_financial_balance,'maintain economic financial balance').
action_type(maintain_qualification_conditions).
action_label(maintain_qualification_conditions,'maintain qualification conditions').
action_type(make_software_patches_fixes_releases_and_documentation_available).
action_label(make_software_patches_fixes_releases_and_documentation_available,'make software patches fixes releases and documentation available').
action_type(meet_service_levels).
action_label(meet_service_levels,'meet service levels').
action_type(modify_essential_object_or_conditions).
action_label(modify_essential_object_or_conditions,'modify essential object or conditions').
action_type(notify_confidentiality_rule_violation_immediately).
action_label(notify_confidentiality_rule_violation_immediately,'notify confidentiality rule violation immediately').
action_type(notify_customer_of_anticorruption_investigation).
action_label(notify_customer_of_anticorruption_investigation,'notify customer of anticorruption investigation').
action_type(notify_defaulting_party_and_set_reasonable_deadline).
action_label(notify_defaulting_party_and_set_reasonable_deadline,'notify defaulting party and set reasonable deadline').
action_type(notify_disqualification_or_sanction).
action_label(notify_disqualification_or_sanction,'notify disqualification or sanction').
action_type(notify_guarantor_of_contract_change).
action_label(notify_guarantor_of_contract_change,'notify guarantor of contract change').
action_type(notify_other_party_and_allow_defense_before_termination).
action_label(notify_other_party_and_allow_defense_before_termination,'notify other party and allow defense before termination').
action_type(notify_personal_data_incident_promptly).
action_label(notify_personal_data_incident_promptly,'notify personal data incident promptly').
action_type(observe_anticorruption_law).
action_label(observe_anticorruption_law,'observe anticorruption law').
action_type(observe_customer_ticket_severity_response_times).
action_label(observe_customer_ticket_severity_response_times,'observe customer ticket severity response times').
action_type(observe_signed_representative_confidentiality_term).
action_label(observe_signed_representative_confidentiality_term,'observe signed representative confidentiality term').
action_type(obtain_consent_and_inform_data_subjects).
action_label(obtain_consent_and_inform_data_subjects,'obtain consent and inform data subjects').
action_type(obtain_guarantor_consent_or_replace_guarantee).
action_label(obtain_guarantor_consent_or_replace_guarantee,'obtain guarantor consent or replace guarantee').
action_type(offer_or_accept_improper_advantage).
action_label(offer_or_accept_improper_advantage,'offer or accept improper advantage').
action_type(open_unlimited_support_tickets).
action_label(open_unlimited_support_tickets,'open unlimited support tickets').
action_type(pay_after_definitive_acceptance).
action_label(pay_after_definitive_acceptance,'pay after definitive acceptance').
action_type(pay_contracted_amounts).
action_label(pay_contracted_amounts,'pay contracted amounts').
action_type(pay_contracted_price).
action_label(pay_contracted_price,'pay contracted price').
action_type(pay_default_interest).
action_label(pay_default_interest,'pay default interest').
action_type(pay_first_annual_installment).
action_label(pay_first_annual_installment,'pay first annual installment').
action_type(pay_inactive_or_unaccepted_subscriptions).
action_label(pay_inactive_or_unaccepted_subscriptions,'pay inactive or unaccepted subscriptions').
action_type(pay_invoice).
action_label(pay_invoice,'pay invoice').
action_type(pay_second_annual_installment).
action_label(pay_second_annual_installment,'pay second annual installment').
action_type(pay_taxes_and_charges).
action_label(pay_taxes_and_charges,'pay taxes and charges').
action_type(pay_third_annual_installment).
action_label(pay_third_annual_installment,'pay third annual installment').
action_type(present_individual_staff_confidentiality_acceptances).
action_label(present_individual_staff_confidentiality_acceptances,'present individual staff confidentiality acceptances').
action_type(present_signed_representative_confidentiality_term).
action_label(present_signed_representative_confidentiality_term,'present signed representative confidentiality term').
action_type(present_signed_staff_confidentiality_terms).
action_label(present_signed_staff_confidentiality_terms,'present signed staff confidentiality terms').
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
action_type(prove_absence_of_discrimination_and_other_sanctions).
action_label(prove_absence_of_discrimination_and_other_sanctions,'prove absence of discrimination and other sanctions').
action_type(prove_qualification_conditions).
action_label(prove_qualification_conditions,'prove qualification conditions').
action_type(prove_subscription_authenticity).
action_label(prove_subscription_authenticity,'prove subscription authenticity').
action_type(provide_access_to_ethics_integrity_and_security_policies).
action_label(provide_access_to_ethics_integrity_and_security_policies,'provide access to ethics integrity and security policies').
action_type(provide_contractual_guarantee).
action_label(provide_contractual_guarantee,'provide contractual guarantee').
action_type(provide_customer_access_to_manufacturer_download_support_portal).
action_label(provide_customer_access_to_manufacturer_download_support_portal,'provide customer access to manufacturer download support portal').
action_type(provide_declaration_of_qualification).
action_label(provide_declaration_of_qualification,'provide declaration of qualification').
action_type(provide_evidence_of_use_entitlement_in_customer_name).
action_label(provide_evidence_of_use_entitlement_in_customer_name,'provide evidence of use entitlement in customer name').
action_type(provide_information_needed_for_services).
action_label(provide_information_needed_for_services,'provide information needed for services').
action_type(provide_license_for_physical_server_core).
action_label(provide_license_for_physical_server_core,'provide license for physical server core').
action_type(provide_live_recovery_addon_subscription).
action_label(provide_live_recovery_addon_subscription,'provide live recovery addon subscription').
action_type(provide_manufacturer_remote_phone_and_internet_support).
action_label(provide_manufacturer_remote_phone_and_internet_support,'provide manufacturer remote phone and internet support').
action_type(provide_price_negotiation_information).
action_label(provide_price_negotiation_information,'provide price negotiation information').
action_type(provide_requested_clarifications).
action_label(provide_requested_clarifications,'provide requested clarifications').
action_type(provide_software_with_automated_cluster_failover).
action_label(provide_software_with_automated_cluster_failover,'provide software with automated cluster failover').
action_type(provide_software_with_automated_processing_and_power_distribution).
action_label(provide_software_with_automated_processing_and_power_distribution,'provide software with automated processing and power distribution').
action_type(provide_software_with_automatic_storage_vm_migration).
action_label(provide_software_with_automatic_storage_vm_migration,'provide software with automatic storage vm migration').
action_type(provide_software_with_centralized_vm_template_and_iso_library).
action_label(provide_software_with_centralized_vm_template_and_iso_library,'provide software with centralized vm template and iso library').
action_type(provide_software_with_continuous_vm_replication_fault_tolerance).
action_label(provide_software_with_continuous_vm_replication_fault_tolerance,'provide software with continuous vm replication fault tolerance').
action_type(provide_software_with_distributed_virtual_switch_management).
action_label(provide_software_with_distributed_virtual_switch_management,'provide software with distributed virtual switch management').
action_type(provide_software_with_ethernet_and_storage_vm_replication).
action_label(provide_software_with_ethernet_and_storage_vm_replication,'provide software with ethernet and storage vm replication').
action_type(provide_software_with_host_patch_and_update_automation).
action_label(provide_software_with_host_patch_and_update_automation,'provide software with host patch and update automation').
action_type(provide_software_with_log_forwarding).
action_label(provide_software_with_log_forwarding,'provide software with log forwarding').
action_type(provide_software_with_multi_vcenter_configuration_profiles).
action_label(provide_software_with_multi_vcenter_configuration_profiles,'provide software with multi vcenter configuration profiles').
action_type(provide_software_with_nondisruptive_recovery_plan_tests).
action_label(provide_software_with_nondisruptive_recovery_plan_tests,'provide software with nondisruptive recovery plan tests').
action_type(provide_software_with_online_vm_migration).
action_label(provide_software_with_online_vm_migration,'provide software with online vm migration').
action_type(provide_software_with_per_vm_resource_control).
action_label(provide_software_with_per_vm_resource_control,'provide software with per vm resource control').
action_type(provide_software_with_rule_based_alerts).
action_label(provide_software_with_rule_based_alerts,'provide software with rule based alerts').
action_type(provide_software_with_single_root_io_virtualization).
action_label(provide_software_with_single_root_io_virtualization,'provide software with single root io virtualization').
action_type(provide_software_with_storage_multipathing).
action_label(provide_software_with_storage_multipathing,'provide software with storage multipathing').
action_type(provide_software_with_unlimited_vm_recovery_plans).
action_label(provide_software_with_unlimited_vm_recovery_plans,'provide software with unlimited vm recovery plans').
action_type(provide_software_with_virtual_tpm).
action_label(provide_software_with_virtual_tpm,'provide software with virtual tpm').
action_type(provide_software_with_vm_data_encryption).
action_label(provide_software_with_vm_data_encryption,'provide software with vm data encryption').
action_type(provide_software_with_vm_performance_monitoring).
action_label(provide_software_with_vm_performance_monitoring,'provide software with vm performance monitoring').
action_type(provide_software_with_vm_resource_waste_reports).
action_label(provide_software_with_vm_resource_waste_reports,'provide software with vm resource waste reports').
action_type(provide_software_with_vmware_and_os_log_collection).
action_label(provide_software_with_vmware_and_os_log_collection,'provide software with vmware and os log collection').
action_type(provide_support_in_portuguese_or_english).
action_label(provide_support_in_portuguese_or_english,'provide support in portuguese or english').
action_type(provide_technical_support).
action_label(provide_technical_support,'provide technical support').
action_type(provide_technical_support_for_continuous_software_operation).
action_label(provide_technical_support_for_continuous_software_operation,'provide technical support for continuous software operation').
action_type(provide_technical_support_opening_and_tracking_24x7).
action_label(provide_technical_support_opening_and_tracking_24x7,'provide technical support opening and tracking 24x7').
action_type(provide_virtualization_platform_subscriptions).
action_label(provide_virtualization_platform_subscriptions,'provide virtualization platform subscriptions').
action_type(provide_vsphere_foundation_subscription).
action_label(provide_vsphere_foundation_subscription,'provide vsphere foundation subscription').
action_type(receive_contracted_object).
action_label(receive_contracted_object,'receive contracted object').
action_type(reduce_price_proportionally).
action_label(reduce_price_proportionally,'reduce price proportionally').
action_type(register_with_customer_municipal_tax_authority).
action_label(register_with_customer_municipal_tax_authority,'register with customer municipal tax authority').
action_type(reject_late_invoice_or_recover_tax_penalty).
action_label(reject_late_invoice_or_recover_tax_penalty,'reject late invoice or recover tax penalty').
action_type(remove_disqualified_workers_and_notify_customer).
action_label(remove_disqualified_workers_and_notify_customer,'remove disqualified workers and notify customer').
action_type(repair_damages).
action_label(repair_damages,'repair damages').
action_type(request_necessary_corrections).
action_label(request_necessary_corrections,'request necessary corrections').
action_type(request_proof_of_tax_regularization).
action_label(request_proof_of_tax_regularization,'request proof of tax regularization').
action_type(request_reconsideration_or_appeal).
action_label(request_reconsideration_or_appeal,'request reconsideration or appeal').
action_type(request_support_ticket_reclassification).
action_label(request_support_ticket_reclassification,'request support ticket reclassification').
action_type(resolve_incidents_and_problems).
action_label(resolve_incidents_and_problems,'resolve incidents and problems').
action_type(resolve_performance_problems).
action_label(resolve_performance_problems,'resolve performance problems').
action_type(resolve_problems_limiting_or_preventing_application_execution).
action_label(resolve_problems_limiting_or_preventing_application_execution,'resolve problems limiting or preventing application execution').
action_type(respect_price_adjustment_rules).
action_label(respect_price_adjustment_rules,'respect price adjustment rules').
action_type(return_customer_material).
action_label(return_customer_material,'return customer material').
action_type(return_customer_material_and_personal_data).
action_label(return_customer_material_and_personal_data,'return customer material and personal data').
action_type(return_invoice_or_request_correction).
action_label(return_invoice_or_request_correction,'return invoice or request correction').
action_type(share_sensitive_personal_data_outside_legal_hypotheses).
action_label(share_sensitive_personal_data_outside_legal_hypotheses,'share sensitive personal data outside legal hypotheses').
action_type(subcontract_contract_object).
action_label(subcontract_contract_object,'subcontract contract object').
action_type(submit_invoice_to_customer_protocol).
action_label(submit_invoice_to_customer_protocol,'submit invoice to customer protocol').
action_type(submit_invoice_within_fiscal_deadline).
action_label(submit_invoice_within_fiscal_deadline,'submit invoice within fiscal deadline').
action_type(supplement_or_renew_guarantee).
action_label(supplement_or_renew_guarantee,'supplement or renew guarantee').
action_type(supply_social_environmental_climate_risk_information).
action_label(supply_social_environmental_climate_risk_information,'supply social environmental climate risk information').
action_type(supply_tax_benefit_proof).
action_label(supply_tax_benefit_proof,'supply tax benefit proof').
action_type(suspend_execution_pending_reparation_or_rehabilitation).
action_label(suspend_execution_pending_reparation_or_rehabilitation,'suspend execution pending reparation or rehabilitation').
action_type(terminate_by_mutual_agreement).
action_label(terminate_by_mutual_agreement,'terminate by mutual agreement').
action_type(terminate_contract).
action_label(terminate_contract,'terminate contract').
action_type(terminate_despite_penalty).
action_label(terminate_despite_penalty,'terminate despite penalty').
action_type(update_guarantee_after_price_increase).
action_label(update_guarantee_after_price_increase,'update guarantee after price increase').
action_type(use_confidential_information_after_contract_end).
action_label(use_confidential_information_after_contract_end,'use confidential information after contract end').
action_type(use_confidential_information_or_personal_data_after_end).
action_label(use_confidential_information_or_personal_data_after_end,'use confidential information or personal data after end').
action_type(verify_and_issue_second_annual_acceptance_term).
action_label(verify_and_issue_second_annual_acceptance_term,'verify and issue second annual acceptance term').
action_type(verify_and_issue_third_annual_acceptance_term).
action_label(verify_and_issue_third_annual_acceptance_term,'verify and issue third annual acceptance term').
action_type(verify_subscription_authenticity_with_manufacturer).
action_label(verify_subscription_authenticity_with_manufacturer,'verify subscription authenticity with manufacturer').
action_type(verify_subscription_compliance).
action_label(verify_subscription_compliance,'verify subscription compliance').
% Fim do modelo. Nenhuma regra de avaliacao foi incorporada.
